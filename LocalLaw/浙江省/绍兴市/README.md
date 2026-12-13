# 绍兴市地方性法规

[返回浙江省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 22 件**　共归档 22 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 819 / 819 个可计条号，其中 797 条涉及具体规则，另有 22 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [绍兴会稽山古香榧群保护规定](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685ad068de0f91)

索引公布日 2018-12-18，施行日 2019-03-01。

> 第三条　市和柯桥区、诸暨市、嵊州市人民政府按照各自职责负责本辖区内古香榧群保护工作，并将其纳入国民经济和社会发展规划，保护所需经费列入本级年度财政预算。
> 市和柯桥区、诸暨市、嵊州市林业行政主管部门负责做好本辖区内古香榧群的保护、管理、研究和利用等具体工作，其他行政主管部门应当按照各自职责和本规定共同做好古香榧群的保护工作。
> 古香榧群所在地的乡（镇）人民政府应当落实专人做好本辖区内的古香榧群保护工作。

[第 3 条 · 第三条第一款 · 查看 Lean 形式化](绍兴会稽山古香榧群保护规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三条第一款。市及列举的区、市人民政府按各自职责保护本辖区古香榧群，纳入发展规划并将经费列入本级年度财政预算 -/
def ProtectionPlanning (protectsUnderDuties inDevelopmentPlan inOwnAnnualBudget : Bool) : Prop :=
  protectsUnderDuties = true ∧ inDevelopmentPlan = true ∧ inOwnAnnualBudget = true

theorem planningWithoutBudgetIsInsufficient : ¬ ProtectionPlanning true true false := by
  unfold ProtectionPlanning
  decide

example : ProtectionPlanning true true true := by unfold ProtectionPlanning; decide
example : ¬ ProtectionPlanning true false true := by unfold ProtectionPlanning; decide
```

</details>

> 第十二条　古榧树的所有权人为养护人。所有权、经营权分离的，应当约定养护人；没有约定或者约定不明的，经营权人为养护人。
> 柯桥区、诸暨市、嵊州市人民政府在设立古榧树保护标志时，应当同时将养护责任书面告知古榧树所有权人以及其他养护人。

[第 12 条 · 第十二条第一款 · 查看 Lean 形式化](绍兴会稽山古香榧群保护规定.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十二条第一款。权利未分离时由所有权人养护；权利分离时按明确约定确定，未约定或约定不明时由经营权人养护 -/
def ancientTreeCaregiver (owner operator : Nat) (rightsSeparated : Bool)
    (clearAgreement : Option Nat) : Nat :=
  if rightsSeparated then clearAgreement.getD operator else owner

theorem operatorIsFallbackCaregiver (owner operator : Nat) :
    ancientTreeCaregiver owner operator true none = operator :=
  rfl

example : ancientTreeCaregiver 1 2 true (some 3) = 3 := rfl
example : ancientTreeCaregiver 1 2 false none = 1 := rfl
example : ancientTreeCaregiver 1 2 true none ≠ 1 := by decide
```

</details>

### [绍兴古城保护利用条例](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685adc47650fea)

索引公布日 2018-11-15，施行日 2019-01-01。

> 第七条　市人民政府设立古城保护利用专家咨询委员会。编制古城保护相关规划和保护名录、实施改造利用等重大事项应当听取专家咨询委员会意见或者委托其进行评估论证。

[第 7 条 · 古城保护利用重大事项的专家咨询程序 · 查看 Lean 形式化](绍兴古城保护利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古城保护利用重大事项的专家咨询程序。编制相关规划、保护名录、实施改造利用等重大事项须听取专家咨询委员会意见或者委托其进行评估论证。 -/
def expertConsultationMet (majorMatter opinionsHeard assessmentEntrusted : Bool) : Bool :=
  !majorMatter || (opinionsHeard || assessmentEntrusted)

theorem expertAssessmentSuffices (majorMatter opinionsHeard : Bool) :
    expertConsultationMet majorMatter opinionsHeard true = true := by
  simp [expertConsultationMet]

example : expertConsultationMet true true false = true := by decide
example : expertConsultationMet true false false = false := by decide
```

</details>

> 第二十二条　除依法批准的基础设施和公共服务设施建设外，不得在府山、塔山、蕺山等山体范围内进行与古城保护无关的生产和开发活动，不得侵占、破坏山体，不得擅自砍伐林木，不得倾倒、堆放污染物。

[第 22 条 · 古城山体活动限制 · 查看 Lean 形式化](绍兴古城保护利用条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古城山体活动限制。在所列山体范围内，禁止与古城保护无关的生产开发，但依法批准的基础设施或公共服务设施建设除外。禁止侵占破坏、擅伐林木及倾倒堆放污染物。 -/
def hillActivityProhibited (inHill unrelatedDevelopment approved facility encroachmentOrDamage unauthorizedFelling pollutionDeposit : Bool) : Bool :=
  inHill && ((unrelatedDevelopment && !(approved && facility)) || encroachmentOrDamage || unauthorizedFelling || pollutionDeposit)

theorem damageStillProhibited (felling deposit : Bool) : hillActivityProhibited true true true true true felling deposit = true := by
  rfl

example : hillActivityProhibited true true false true false false false = true := by decide
example : hillActivityProhibited true true true true false false false = false := by decide
```

</details>

> 第二十五条　列入保护名录的传统民居，其所有权人、使用人应当合法、安全使用传统民居，维护传统民居完好，防止传统民居毁损，不得擅自拆卸、转让构件。
> 列入保护名录的传统民居需修缮的，所有权人应当及时修缮，所有权人和使用人就修缮另有约定的从其约定。越城区人民政府可以与公有传统民居使用人、非公有传统民居所有权人签订协议，对传统民居的保护义务和享受补助等事项作出约定。补助办法由越城区人民政府另行制定。

[第 25 条 · 第二款列入保护名录的传统民居的修缮责任 · 查看 Lean 形式化](绍兴古城保护利用条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款列入保护名录的传统民居的修缮责任。列入保护名录的传统民居需要修缮时，默认由所有权人及时修缮，所有权人与使用人另有约定的从其约定。 -/
inductive RepairArrangement where
  | outsideScope
  | ownerRepairsPromptly
  | followAgreement
  deriving DecidableEq

def repairArrangement (listed needsRepair hasAgreement : Bool) : RepairArrangement :=
  if listed && needsRepair then
    if hasAgreement then .followAgreement else .ownerRepairsPromptly
  else .outsideScope

theorem repairAgreementGoverns :
    repairArrangement true true true = .followAgreement := by decide

example : repairArrangement true true false = .ownerRepairsPromptly := by decide
example : repairArrangement false true true = .outsideScope := by decide
example : repairArrangement true false false = .outsideScope := by decide
```

</details>

### [绍兴市“枫桥经验”传承发展条例](https://flk.npc.gov.cn/detail?id=ff8081818364d903018419b538f741b5)

索引公布日 2022-10-10，施行日 2022-11-01。

> 第一条　为了传承发展"枫桥经验"，在高质量发展中推进共同富裕和市域现代化，根据有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](绍兴市“枫桥经验”传承发展条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。传承发展枫桥经验，并在高质量发展中推进共同富裕和市域现代化。 -/
structure FengqiaoObjectives where
  developsFengqiaoExperience : Bool
  highQualityDevelopment : Bool
  advancesCommonProsperity : Bool
  advancesMunicipalModernization : Bool

def meetsStatedObjectives (objectives : FengqiaoObjectives) : Bool :=
  objectives.highQualityDevelopment && objectives.developsFengqiaoExperience &&
    objectives.advancesCommonProsperity && objectives.advancesMunicipalModernization

theorem listedPurposes (objectives : FengqiaoObjectives) :
    meetsStatedObjectives objectives = true →
      objectives.advancesCommonProsperity = true ∧ objectives.advancesMunicipalModernization = true := by
  simp only [meetsStatedObjectives, Bool.and_eq_true]
  intro h
  exact ⟨h.1.2, h.2⟩

example : meetsStatedObjectives ⟨true, true, true, true⟩ = true := by decide
example : meetsStatedObjectives ⟨true, true, false, true⟩ = false := by decide
```

</details>

> 第二条　本市行政区域内"枫桥经验"传承发展及其相关工作，适用本条例。

[第 2 条 · 地域与事项范围 · 查看 Lean 形式化](绍兴市“枫桥经验”传承发展条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域与事项范围。市域内的传承发展工作或者相关工作适用本条例。 -/
def coveredWork (inCity development related : Bool) : Bool :=
  inCity && (development || related)

theorem outsideCityNotCovered (development related : Bool) : coveredWork false development related = false := by
  rfl

example : coveredWork true false true = true := by decide
example : coveredWork false true true = false := by decide
```

</details>

> 第三条　本条例所称"枫桥经验"，是指源于二十世纪六十年代初由诸暨枫桥干部群众创造的化解矛盾的工作方法，其内涵是坚持和贯彻党的群众路线，在党的领导下，充分发动群众、组织群众、依靠群众解决群众自己的事情，做到小事不出村、大事不出镇、矛盾不上交。
> 传承发展"枫桥经验"，应当结合本地历史文化传统、经济社会发展实际，守正创新，与时俱进，坚持和发展新时代"枫桥经验"，践行以人民为中心的发展思想，贯彻全过程人民民主理念，做到系统治理、依法治理、综合治理、源头治理，推进基层社会治理现代化。

[第 3 条 · 地方适应与治理原则 · 查看 Lean 形式化](绍兴市“枫桥经验”传承发展条例.lean#L104)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方适应与治理原则。传承发展应结合当地历史文化传统及经济社会实际，并实行系统、依法、综合、源头治理。 -/
def governancePrinciples (localCulture localConditions systemic lawful integrated atSource : Bool) : Bool :=
  localCulture && localConditions && systemic && lawful && integrated && atSource

theorem lawfulGovernanceRequired (culture conditions systemic integrated source : Bool) : governancePrinciples culture conditions systemic false integrated source = false := by
  cases culture <;> cases conditions <;> cases systemic <;> rfl

example : governancePrinciples true true true true true true = true := by decide
example : governancePrinciples true true true false true true = false := by decide
```

</details>

> 第四条　市、县（市、区）"枫桥经验"传承发展领导机构组织协调、指导推动"枫桥经验"传承发展工作，做好下列工作：
> （一）编制规划和制定工作计划，研究"枫桥经验"传承发展重大问题；
> （二）组织开展理论研究、文化交流和宣传教育；
> （三）组织开展考核评估、品牌建设和表彰奖励工作；
> （四）其他"枫桥经验"传承发展相关工作。
> "枫桥经验"传承发展领导机构各成员单位按照职责开展相关工作，其办事机构负责日常工作。

[第 4 条 · 工作职责 · 查看 Lean 形式化](绍兴市“枫桥经验”传承发展条例.lean#L119)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作职责。领导机构负责统筹及所列工作，成员单位按职责落实，办事机构负责日常工作。 -/
inductive FengqiaoRole where
  | leadership | memberUnit | office

inductive FengqiaoWork where
  | coordination | planningAndMajorIssues | researchCultureAndEducation
  | evaluationBrandingAndAwards | otherRelatedWork | dailyOperations

def responsibleForWork (role : FengqiaoRole) (work : FengqiaoWork) (withinDuties : Bool) : Bool :=
  match role, work with
  | .leadership, .coordination | .leadership, .planningAndMajorIssues
  | .leadership, .researchCultureAndEducation | .leadership, .evaluationBrandingAndAwards
  | .leadership, .otherRelatedWork => true
  | .memberUnit, _ => withinDuties
  | .office, .dailyOperations => true
  | _, _ => false

theorem dailyAndAssignedWork (withinDuties : Bool) :
    responsibleForWork .office .dailyOperations withinDuties = true ∧
      responsibleForWork .memberUnit .coordination false = false := by
  exact ⟨rfl, rfl⟩

example : responsibleForWork .leadership .evaluationBrandingAndAwards false = true := by decide
example : responsibleForWork .office .evaluationBrandingAndAwards true = false := by decide
```

</details>

> 第五条　市、县（市、区）人民政府应当将"枫桥经验"传承发展纳入国民经济和社会发展规划纲要，完善工作落实机制，建立基层创新激励制度，并将相关经费列入同级财政预算。
> 乡镇人民政府、街道办事处按照职责做好辖区内"枫桥经验"传承发展工作。
> 村（居）民委员会协助乡镇人民政府、街道办事处开展"枫桥经验"传承发展工作。

[第 5 条 · 市与县（市、区）人民政府的工作和财政安排 · 查看 Lean 形式化](绍兴市“枫桥经验”传承发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市与县（市、区）人民政府的工作和财政安排。市与县（市、区）人民政府应同时纳入规划纲要、完善落实机制、建立创新激励制度和列入同级预算。 -/
def article5MunicipalCountyMeasures (includedInPlan implementationImproved
    incentivesEstablished fundedInSameLevelBudget : Bool) : Bool :=
  includedInPlan && implementationImproved && incentivesEstablished && fundedInSameLevelBudget

theorem article5_budget_required (fundedInSameLevelBudget : Bool) :
    article5MunicipalCountyMeasures true true true fundedInSameLevelBudget =
      fundedInSameLevelBudget := rfl

example : article5MunicipalCountyMeasures true true true true = true := rfl
example : article5MunicipalCountyMeasures true true true false = false := rfl
example : article5MunicipalCountyMeasures true false true true = false := rfl
```

</details>

> 第六条　鼓励、支持、引导公民、法人以及其他组织依法有序参与"枫桥经验"传承发展工作。

[第 6 条 · 社会参与 · 查看 Lean 形式化](绍兴市“枫桥经验”传承发展条例.lean#L153)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会参与。依法且有序参与的公民、法人和其他组织属于鼓励、支持、引导范围。 -/
def encouragedParticipation (citizen legalPerson otherOrganization lawful orderly : Bool) : Bool :=
  (citizen || legalPerson || otherOrganization) && lawful && orderly

theorem orderlyParticipationRequired (citizen legalPerson otherOrganization lawful : Bool) : encouragedParticipation citizen legalPerson otherOrganization lawful false = false := by
  unfold encouragedParticipation; cases ((citizen || legalPerson || otherOrganization) && lawful) <;> rfl

example : encouragedParticipation false true false true true = true := by decide
example : encouragedParticipation true false false false true = false := by decide
```

</details>

> 第二十条　党校、干部教育培训机构应当将"枫桥经验"纳入主体班次教学计划，组织开展教学活动。
> 高等学校、中小学校应当组织开展传承发展"枫桥经验"相关活动，赓续优秀传统文化。

[第 20 条 · 教育培训机构和学校的不同义务 · 查看 Lean 形式化](绍兴市“枫桥经验”传承发展条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教育培训机构和学校的不同义务。党校及干部教育培训机构须纳入主体班次教学计划并组织教学，高校及中小学校须组织相关传承发展活动。 -/
inductive Article20Institution where
  | partySchoolOrCadreTraining
  | higherOrPrimarySecondarySchool

def article20EducationDutiesMet (institution : Article20Institution)
    (inPrimaryClassPlan teachingOrganized relatedActivitiesOrganized : Bool) : Bool :=
  match institution with
  | .partySchoolOrCadreTraining => inPrimaryClassPlan && teachingOrganized
  | .higherOrPrimarySecondarySchool => relatedActivitiesOrganized

theorem article20_primary_class_plan_required
    (inPrimaryClassPlan relatedActivitiesOrganized : Bool) :
    article20EducationDutiesMet .partySchoolOrCadreTraining
      inPrimaryClassPlan true relatedActivitiesOrganized = inPrimaryClassPlan := by
  cases inPrimaryClassPlan <;> rfl

example : article20EducationDutiesMet .higherOrPrimarySecondarySchool false false true = true := rfl
example : article20EducationDutiesMet .partySchoolOrCadreTraining false true true = false := rfl
```

</details>

> 第二十二条　鼓励各类文化团体、文艺工作者、文化场所经营单位开展"枫桥经验"主题文艺作品创作、展演展映等活动。

[第 22 条 · 文化活动 · 查看 Lean 形式化](绍兴市“枫桥经验”传承发展条例.lean#L167)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文化活动。鼓励文化团体、文艺工作者和文化场所经营单位开展枫桥经验主题创作及展演展映等活动。 -/
def encouragedCulture (group artist venue themed relevantActivity : Bool) : Bool :=
  (group || artist || venue) && themed && relevantActivity

theorem themeRequired (group artist venue activity : Bool) : encouragedCulture group artist venue false activity = false := by
  unfold encouragedCulture; cases (group || artist || venue) <;> rfl

example : encouragedCulture false true false true true = true := by decide
example : encouragedCulture true false false false true = false := by decide
```

</details>

> 第二十四条　每年11月为"枫桥经验"宣传月。

[第 24 条 · 宣传月 · 查看 Lean 形式化](绍兴市“枫桥经验”传承发展条例.lean#L181)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宣传月。每年十一月为枫桥经验宣传月。 -/
def campaignMonth (month : Nat) : Bool :=
  month == 11

theorem campaignMonthExactlyNovember (month : Nat) : campaignMonth month = true ↔ month = 11 := by
  simp [campaignMonth]

example : campaignMonth 11 = true := by decide
example : campaignMonth 10 = false := by decide
```

</details>

### [绍兴市人才发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001)

索引公布日 2024-04-07，施行日 2024-05-01。

> 第十七条　市、县（市、区）人民政府推进实验室、共建研究院、新型研发机构等科创平台高质量发展，鼓励民营人才创业园、人才飞地等建设，支持高等院校、职业学校、科研院所和企业事业单位等用人单位建设院士专家工作站、博士后工作站、博士创新站、企业研发中心、实训基地等平台。

[第 17 条 · 平台发展与建设 · 查看 Lean 形式化](绍兴市人才发展促进条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 平台发展与建设。市、县级政府推进科创平台发展，鼓励民营人才创业园及人才飞地建设，支持用人单位建设人才和研发平台。 -/
def talentPlatformMeasure (government employer sciencePlatform privateTalentPark talentEnclave employerPlatform : Bool) : Nat → Bool :=
  fun measure => government && ((measure == 0 && sciencePlatform) || (measure == 1 && (privateTalentPark || talentEnclave)) || (measure == 2 && employer && employerPlatform))

theorem employerPlatformSupported : talentPlatformMeasure true true false false false true 2 = true := by
  decide

example : talentPlatformMeasure true false false false true false 1 = true := by decide
example : talentPlatformMeasure true false false false false true 2 = false := by decide
```

</details>

> 第二十八条　加强青年人才引进培养，支持符合条件的青年人才参与重大政策咨询、重大项目论证、重大科技计划项目、重点工程建设、标准制定。
> 市、县（市、区）人民政府实施的各类人才计划、工程应当安排一定比例名额，用于支持青年人才引进培养。

[第 28 条 · 青年人才引进培养名额 · 查看 Lean 形式化](绍兴市人才发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 青年人才引进培养名额。市、县（市、区）人民政府的人才计划、工程，应安排一定比例的青年人才引进培养名额。以正数名额是该要求的必要条件建模，其他比例要求单独输入。 -/
def youthSlotRuleMet (municipalOrCountyTalentPlanOrProject : Bool) (youthSlots : Nat)
    (meetsRequiredShare : Bool) : Bool :=
  !municipalOrCountyTalentPlanOrProject || (decide (0 < youthSlots) && meetsRequiredShare)

theorem covered_program_cannot_use_zero_slots (meetsRequiredShare : Bool) :
    youthSlotRuleMet true 0 meetsRequiredShare = false := by
  simp [youthSlotRuleMet]

example : youthSlotRuleMet true 2 true = true := by decide
example : youthSlotRuleMet true 2 false = false := by decide
example : youthSlotRuleMet false 0 false = true := by decide
```

</details>

> 第四十七条　建立人才工作容错免责制度，对财政支持的人才项目，未取得预期成效，用人单位、人才计划入选人才或者团队尽到诚信和勤勉义务的，可以按照有关规定免予追责；主管部门和责任人员履职尽责，决策符合规定条件、标准和程序，未为本人、他人或者单位谋取私利的，可以按照有关规定免予追责。

[第 47 条 · 人才项目容错免责条件 · 查看 Lean 形式化](绍兴市人才发展促进条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人才项目容错免责条件。财政支持的人才项目未取得预期成效时，用人单位、入选人才或团队须尽到诚信和勤勉义务方可按规定免予追责。主管部门和责任人员一侧以履职尽责、决策符合条件标准程序且未谋取私利为条件。 -/
def participantMayBeExempt (fiscallySupported missedExpectedResults honest diligent : Bool) : Bool :=
  fiscallySupported && missedExpectedResults && honest && diligent

def officialMayBeExempt (dutiesFulfilled conditionsMet standardsMet procedureFollowed privateGain : Bool) : Bool :=
  dutiesFulfilled && conditionsMet && standardsMet && procedureFollowed && !privateGain

theorem private_gain_blocks_official_exemption (dutiesFulfilled conditionsMet standardsMet procedureFollowed : Bool) :
    officialMayBeExempt dutiesFulfilled conditionsMet standardsMet procedureFollowed true = false := by
  simp [officialMayBeExempt]

example : participantMayBeExempt true true true true = true := by decide
example : participantMayBeExempt true true true false = false := by decide
example : officialMayBeExempt true true true true false = true := by decide
example : officialMayBeExempt true true true false false = false := by decide
```

</details>

### [绍兴市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2)

索引公布日 2016-04-13。

> 第二十七条　列入常务委员会会议议程的地方性法规案，除特殊情况外，常务委员会办公室应当在常务委员会会议举行的五日前，将地方性法规草案及有关材料发给常务委员会组成人员。

[第 27 条 · 第二十七条 · 查看 Lean 形式化](绍兴市制定地方性法规条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十七条。列入常务委员会会议议程且无特殊情况时，常务委员会办公室应在会议五日前向常务委员会组成人员发送草案和有关材料。 -/
def ordinaryCirculationDeadlineApplies (onAgenda specialCircumstances : Bool) : Bool :=
  onAgenda && !specialCircumstances

def satisfiesOrdinaryCirculationDeadline (onAgenda specialCircumstances : Bool)
    (daysBeforeMeeting : Nat) : Prop :=
  ordinaryCirculationDeadlineApplies onAgenda specialCircumstances = true →
    5 ≤ daysBeforeMeeting

theorem fourDaysFallsShortOfOrdinaryDeadline :
    ¬ satisfiesOrdinaryCirculationDeadline true false 4 := by
  intro compliant
  have enoughDays : 5 ≤ 4 := compliant rfl
  exact (by decide : ¬ 5 ≤ 4) enoughDays

example : satisfiesOrdinaryCirculationDeadline true false 5 := by
  intro _
  decide
example : ordinaryCirculationDeadlineApplies true true = false := by decide
example : ordinaryCirculationDeadlineApplies false false = false := by decide
```

</details>

> 第二十九条　地方性法规案的调整事项比较单一或者只作部分修改，且各方面意见比较一致的，经常务委员会主任会议决定，可以经过一次常务委员会会议审议后交付表决。
> 实行一次审议的地方性法规案，在常务委员会全体会议上听取提案人的说明和法制委员会关于地方性法规草案审议结果的报告，由分组会议进行审议。提案人为法制委员会的，在全体会议上不再听取法制委员会关于地方性法规草案审议结果的报告。

[第 29 条 · 第一款 · 查看 Lean 形式化](绍兴市制定地方性法规条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。调整事项比较单一或只作部分修改，且各方面意见比较一致的，经主任会议决定，可以一次审议后交付表决。 -/
def mayVoteAfterOneConsideration
    (narrowScope partialAmendment opinionsAgree directorsDecided : Bool) : Bool :=
  (narrowScope || partialAmendment) && opinionsAgree && directorsDecided

theorem singleConsiderationRequiresDecision (narrowScope partialAmendment opinionsAgree : Bool) :
    mayVoteAfterOneConsideration narrowScope partialAmendment opinionsAgree false = false := by
  simp [mayVoteAfterOneConsideration]

example : mayVoteAfterOneConsideration false true true true = true := by decide
example : mayVoteAfterOneConsideration true false false true = false := by decide
example : mayVoteAfterOneConsideration true false true false = false := by decide
```

</details>

### [绍兴市名人文化资源保护利用条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a13f3b020637d)

索引公布日 2025-10-09，施行日 2025-11-01。

> 第十五条　名人文化资源实行保护责任人制度。保护责任人按照下列规定确定：
> （一）国家所有的，其管理人或者使用人为保护责任人；
> （二）集体所有的，该集体组织或者使用人为保护责任人；
> （三）私人所有的，其所有人或者使用人为保护责任人；
> （四）权属不明确的，所在地乡镇人民政府、街道办事处为保护责任人或者县（市、区）人民政府指定的专门机构为保护责任人。
> 鼓励符合条件的单位和个人，通过与名人文化资源保护利用有关部门或者名人文化资源所有人、管理人、使用人依法签订保护协议的方式，履行名人文化资源保护责任。

[第 15 条 · 按权属确定法定保护责任人 · 查看 Lean 形式化](绍兴市名人文化资源保护利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 按权属确定法定保护责任人。按国家、集体、私人所有和权属不明确四种情形确定责任人 -/
inductive ResourceTitle where
  | state | collective | privateOwner | unclear

inductive ResponsibleRole where
  | manager | user | collectiveOrganization | owner
  | localTownship | localSubdistrict | countyAppointedAgency
  deriving DecidableEq

def qualifiesAsResponsible (title : ResourceTitle) (role : ResponsibleRole) : Prop :=
  match title with
  | .state => role = .manager ∨ role = .user
  | .collective => role = .collectiveOrganization ∨ role = .user
  | .privateOwner => role = .owner ∨ role = .user
  | .unclear => role = .localTownship ∨ role = .localSubdistrict ∨ role = .countyAppointedAgency

theorem unclearTitleRequiresSpecifiedRole {role : ResponsibleRole}
    (h : qualifiesAsResponsible .unclear role) :
    role = .localTownship ∨ role = .localSubdistrict ∨ role = .countyAppointedAgency :=
  h

example : qualifiesAsResponsible .collective .collectiveOrganization := by
  unfold qualifiesAsResponsible
  decide
example : ¬ qualifiesAsResponsible .unclear .user := by
  unfold qualifiesAsResponsible
  decide
```

</details>

> 第十七条　名人文化资源属于私人所有的，市、县（市、区）人民政府根据名人文化资源保护需要，在自愿、平等协商基础上，可以通过购买、产权置换、接受捐赠等方式取得名人文化资源所有权，或者通过合理补偿、租赁等方式取得名人文化资源使用权。

[第 17 条 · 政府协议取得私人资源的列举方式 · 查看 Lean 形式化](绍兴市名人文化资源保护利用条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府协议取得私人资源的列举方式。按条文列举方式区分所有权与使用权，并要求保护需要及自愿平等协商 -/
inductive AcquisitionMethod where
  | purchase | exchange | donation | reasonableCompensation | lease

inductive ResourceRight where
  | ownership | use
  deriving DecidableEq

def rightByMethod (method : AcquisitionMethod) : ResourceRight :=
  match method with
  | .purchase | .exchange | .donation => .ownership
  | .reasonableCompensation | .lease => .use

def canAcquire (cityOrCounty privateResource protectionNeed voluntary equalNegotiation : Bool)
    (method : AcquisitionMethod) (right : ResourceRight) : Prop :=
  cityOrCounty = true ∧ privateResource = true ∧ protectionNeed = true ∧
    voluntary = true ∧ equalNegotiation = true ∧ rightByMethod method = right

theorem leaseProvidesUseRight {cityOrCounty privateResource protectionNeed voluntary
    equalNegotiation : Bool} {right : ResourceRight}
    (h : canAcquire cityOrCounty privateResource protectionNeed voluntary equalNegotiation
      .lease right) : right = .use :=
  h.2.2.2.2.2.symm

example : canAcquire true true true true true .purchase .ownership := by
  unfold canAcquire rightByMethod
  decide
example : ¬ canAcquire true true true false true .lease .use := by
  unfold canAcquire rightByMethod
  decide
```

</details>

### [绍兴市城市轨道交通管理条例](https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de1783ca80f51)

索引公布日 2021-12-08，施行日 2022-01-01。

> 第二十八条　城市轨道交通票价依法实行政府定价。
> 市场监督管理部门应当对城市轨道交通票价、票价优惠政策等执行情况进行监督检查。
> 现役军人、消防救援人员、残疾人、老年人、未成年人等特殊群体，按照规定享受乘车优惠。

[第 28 条 · 第三款的乘车优惠 · 查看 Lean 形式化](绍兴市城市轨道交通管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款的乘车优惠。对属于规定所涵盖的特殊群体且满足适用规定条件的情形建模 -/
def article28DiscountApplies (coveredSpecialGroup meetsApplicableTerms : Bool) : Bool :=
  coveredSpecialGroup && meetsApplicableTerms

theorem article28_discount_if_conditions_met (coveredSpecialGroup meetsApplicableTerms : Bool)
    (covered : coveredSpecialGroup = true) (terms : meetsApplicableTerms = true) :
    article28DiscountApplies coveredSpecialGroup meetsApplicableTerms = true := by
  simp [article28DiscountApplies, covered, terms]

example : article28DiscountApplies true true = true := rfl
example : article28DiscountApplies true false = false := rfl
```

</details>

> 第三十六条　禁止下列影响或者可能影响城市轨道交通公共秩序、公共场所容貌和公共环境卫生的行为：
> （一）擅自在车站内摆摊设点；
> （二）在车站或者列车内兜售商品或者派发广告单等物品；
> （三）在车站或者列车内随地吐痰、便溺，乱扔果皮、纸屑、包装物等废弃物；
> （四）在列车内进食（婴儿、病人除外）；
> （五）在车站、列车或者其他城市轨道交通设施上任意涂写、刻画、张贴、悬挂物品等；
> （六）在车站或者列车内躺卧、乞讨、卖艺及歌舞表演，大声喧哗、吵闹，使用电子设备时外放声音等；
> （七）在车站或者列车内骑行平衡车、电动车（不包括残疾人助力车）、自行车，使用滑板、溜冰鞋等；
> （八）其他影响城市轨道交通公共秩序、公共场所容貌、公共环境卫生的行为。

[第 36 条 · 第一款第四项的列车内进食 · 查看 Lean 形式化](绍兴市城市轨道交通管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第四项的列车内进食。列车内进食属于该项禁止行为，婴儿和病人分别构成例外 -/
def article36EatingProhibited (onTrain eating infant patient : Bool) : Bool :=
  onTrain && eating && !infant && !patient

theorem article36_patient_exception (infant : Bool) :
    article36EatingProhibited true true infant true = false := by
  cases infant <;> rfl

example : article36EatingProhibited true true false false = true := rfl
example : article36EatingProhibited true true true false = false := rfl
example : article36EatingProhibited false true false false = false := rfl
```

</details>

### [绍兴市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b37cbc33373)

索引公布日 2026-08-10，施行日 2026-08-15。

> 第八条　禁止新建、扩建严重污染大气的项目，严格控制污染大气的产业发展。
> 市和区、县（市）人民政府应当引导和支持印染、化工、制药等行业转型升级、绿色改造、集聚提质。

[第 8 条 · 严重污染大气的项目 · 查看 Lean 形式化](绍兴市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 严重污染大气的项目。禁止新建或者扩建严重污染大气的项目 -/
def severeProjectProhibited (severeAirPollution newlyBuilt expanded : Bool) : Bool :=
  severeAirPollution && (newlyBuilt || expanded)

theorem severeNewAndExpansionProjectsProhibited :
    severeProjectProhibited true true false = true ∧
      severeProjectProhibited true false true = true := ⟨rfl, rfl⟩

example : severeProjectProhibited true false true = true := rfl
example : severeProjectProhibited false true false = false := rfl
example : severeProjectProhibited true false false = false := rfl
```

</details>

> 第二十五条　城市保洁应当逐步提高机械化清扫比率，推行低尘作业方式，合理安排洒水或者喷雾频次。
> 新建、扩建、改建或者大修城市道路，应当采用不起尘的材料铺设路面。
> 绿化带、隔离栏、垃圾桶应当定期清洁；绿化带、行道树池的裸露地面应当实施绿化或者铺装。

[第 25 条 · 城市道路铺设材料 · 查看 Lean 形式化](绍兴市大气污染防治条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市道路铺设材料。新建、扩建、改建或者大修城市道路，应采用不起尘材料铺设路面 -/
def dustFreePavingMaterialRequired
    (urbanRoad newlyBuilt expanded reconstructed majorRepair : Bool) : Bool :=
  urbanRoad && (newlyBuilt || expanded || reconstructed || majorRepair)

theorem majorUrbanRoadRepairRequiresLowDustMaterial :
    dustFreePavingMaterialRequired true false false false true = true := rfl

example : dustFreePavingMaterialRequired true false false true false = true := rfl
example : dustFreePavingMaterialRequired false false false false true = false := rfl
example : dustFreePavingMaterialRequired true false false false false = false := rfl
```

</details>

### [绍兴市大运河世界文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff8080816e885374016e9207a4d07437)

索引公布日 2019-10-10，施行日 2020-01-01。

> 第十六条　在大运河世界文化遗产核心区、缓冲区内进行工程建设的，应当符合市大运河世界文化遗产保护规划要求。
> 在大运河世界文化遗产核心区内，除符合保护规划要求并经依法批准实施的文物保护、环境保护、防洪排涝、水工设施、游船码头、跨河桥梁等工程以及历史文化街区的基础设施和公共服务设施建设、居民住宅修缮外，任何单位或者个人不得进行其他工程建设或者爆破、钻探、挖掘等作业。
> 对大运河世界文化遗产核心区内符合农村建房条件的农户，区人民政府可以制定具体措施通过依法调剂、置换等方式在核心区外予以安置。

[第 16 条 · 核心区工程建设 · 查看 Lean 形式化](绍兴市大运河世界文化遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核心区工程建设。核心区工程建设须符合保护规划，并属于条文允许依法批准实施的工程类别。 -/
def coreConstructionAllowed (fitsProtectionPlan lawfullyApproved
    fallsWithinException : Bool) : Prop :=
  fitsProtectionPlan = true ∧ lawfullyApproved = true ∧ fallsWithinException = true

theorem outsideExceptionPrecludesCoreConstruction (fitsProtectionPlan lawfullyApproved : Bool) :
    ¬ coreConstructionAllowed fitsProtectionPlan lawfullyApproved false := by
  simp [coreConstructionAllowed]

example : coreConstructionAllowed true true true := by
  unfold coreConstructionAllowed
  decide

example : ¬ coreConstructionAllowed true false true := by
  unfold coreConstructionAllowed
  decide
```

</details>

### [绍兴市居家养老服务条例](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0ba561f1b52)

索引公布日 2021-10-12，施行日 2021-12-01。

> 第四条　乡镇人民政府、街道办事处负责辖区内居家养老服务工作，履行下列职责:
> （一）落实政府购买居家养老社会服务、经费补贴等政策措施；
> （二）建设、运营、维护、管理居家养老服务设施；
> 3.  指导村（居）民委员会和社会组织参与居家养老服务；
> 4.  协助养老服务指导中心做好居家养老服务需求评估、服务质量评估和检查等工作；
> （五）依法应当履行的其他职责。

[第 4 条 · 乡镇人民政府和街道办事处的养老服务设施职责 · 查看 Lean 形式化](绍兴市居家养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡镇人民政府和街道办事处的养老服务设施职责。本条第二项将建设、运营、维护和管理均列入职责。 -/
def facilityDutiesMet (construction operation maintenance management : Bool) : Bool :=
  construction && operation && maintenance && management

theorem facility_duties_require_maintenance (construction operation management : Bool) :
    facilityDutiesMet construction operation false management = false := by
  simp [facilityDutiesMet]

example : facilityDutiesMet true true true true = true := by decide
example : facilityDutiesMet true true false true = false := by decide
```

</details>

> 第六条　全社会应当广泛开展尊老、爱老、敬老、助老宣传教育，树立良好社会风尚。鼓励公民、法人和其他组织以投资、捐赠、捐助、志愿服务等方式支持居家养老服务工作。

[第 6 条 · 条文列举的社会力量支持居家养老服务方式 · 查看 Lean 形式化](绍兴市居家养老服务条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文列举的社会力量支持居家养老服务方式。本条明确列举投资、捐赠、捐助、志愿服务等方式支持居家养老服务。模型识别列举的方式。 -/
def includesListedSupport (investment donation contribution volunteering : Bool) : Bool :=
  investment || donation || contribution || volunteering

theorem volunteering_is_listed_without_funding :
    includesListedSupport false false false true = true := by decide

example : includesListedSupport false true false false = true := by decide
example : includesListedSupport false false false false = false := by decide
```

</details>

### [绍兴市市容和环境卫生管理规定](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b38189b0f90)

索引公布日 2026-08-10，施行日 2026-08-15。

> 第四条　本规定的行政处罚以及与行政处罚相关的行政强制等职权，除本规定有特别规定的外，依法由综合行政执法部门实施。

[第 4 条 · 第四条综合行政执法部门的一般管辖 · 查看 Lean 形式化](绍兴市市容和环境卫生管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四条综合行政执法部门的一般管辖。本规定的行政处罚及其相关行政强制等职权，除本规定另有特别规定，依法由综合行政执法部门实施 -/
inductive EnforcementPower where
  | penaltyUnderProvisions
  | coercionRelatedToPenalty
  | other

def article4GeneralAssignment (power : EnforcementPower) (specialProvision : Bool) : Bool :=
  match power with
  | .penaltyUnderProvisions | .coercionRelatedToPenalty => !specialProvision
  | .other => false

theorem generalEnforcementAssignment (power : EnforcementPower) (specialProvision : Bool) :
    article4GeneralAssignment power specialProvision = true ↔
      (power = .penaltyUnderProvisions ∨ power = .coercionRelatedToPenalty) ∧
        specialProvision = false := by
  cases power <;> cases specialProvision <;> simp [article4GeneralAssignment]

example : article4GeneralAssignment .penaltyUnderProvisions false = true := by decide
example : article4GeneralAssignment .coercionRelatedToPenalty false = true := by decide
example : article4GeneralAssignment .coercionRelatedToPenalty true = false := by decide
example : article4GeneralAssignment .other false = false := by decide
```

</details>

### [绍兴市文明行为促进条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f18c17287)

索引公布日 2017-10-31，施行日 2017-12-01。

> 第十四条　公民应当遵守乡风文明行为规范：
> （一）移风易俗，摒弃陋习，抵制低俗，文明过节，安全祭扫，不搞封建迷信活动，不违反规定燃放烟花爆竹；
> （二）婚丧嫁娶不噪声扰民，不影响他人正常生活；
> （三）绿色消费，节约使用资源，不铺张浪费；
> （四）保护绍兴水乡风貌，保持河道、湖泊等水体干净整洁，不违反规定洗涤、游泳、养殖和捕捞，不在河岸堆放杂物、乱搭乱建。

[第 14 条 · 乡风文明义务 · 查看 Lean 形式化](绍兴市文明行为促进条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡风文明义务。婚丧活动不得扰民或妨碍正常生活，应绿色节约消费并维护水体和河岸环境。 -/
structure RuralConduct where
  customsImproved : Bool
  avoidsVulgarity : Bool
  civilizedFestivals : Bool
  safeMemorialVisits : Bool
  avoidsSuperstition : Bool
  compliesWithFireworkRules : Bool
  noiseDisturbs : Bool
  lifeDisrupted : Bool
  greenConsumption : Bool
  resourceSaving : Bool
  avoidsWaste : Bool
  protectsWaterTownLandscape : Bool
  waterKeptClean : Bool
  compliesWithWaterUseRules : Bool
  riverbankClear : Bool
  avoidsUnauthorizedConstruction : Bool

def ruralConduct (conduct : RuralConduct) : Bool :=
  !conduct.noiseDisturbs && !conduct.lifeDisrupted && conduct.customsImproved &&
    conduct.avoidsVulgarity && conduct.civilizedFestivals && conduct.safeMemorialVisits &&
    conduct.avoidsSuperstition && conduct.compliesWithFireworkRules && conduct.greenConsumption &&
    conduct.resourceSaving && conduct.avoidsWaste && conduct.protectsWaterTownLandscape &&
    conduct.waterKeptClean && conduct.compliesWithWaterUseRules && conduct.riverbankClear &&
    conduct.avoidsUnauthorizedConstruction

theorem noiseDisturbanceFails (conduct : RuralConduct) :
    ruralConduct { conduct with noiseDisturbs := true } = false := by
  rfl

example : ruralConduct ⟨true, true, true, true, true, true, false, false, true, true, true, true, true, true, true, true⟩ = true := by decide
example : ruralConduct ⟨true, true, true, true, true, true, false, true, true, true, true, true, true, true, true, true⟩ = false := by decide
```

</details>

> 第十七条　鼓励无偿献血及捐献造血干细胞、遗体、人体器官的行为。
> 无偿献血的个人及其配偶和直系亲属可以在血液使用方面依法获得优先、优惠待遇。

[第 17 条 · 待遇主体资格 · 查看 Lean 形式化](绍兴市文明行为促进条例.lean#L113)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 待遇主体资格。无偿献血者及其配偶、直系亲属可以依法获得用血优先和优惠待遇。 -/
def bloodBenefitEligible (unpaidDonor self spouse directRelative legalConditions : Bool) : Bool :=
  unpaidDonor && (self || spouse || directRelative) && legalConditions

theorem legalConditionsRequired (donor self spouse relative : Bool) : bloodBenefitEligible donor self spouse relative false = false := by
  unfold bloodBenefitEligible; cases (donor && (self || spouse || relative)) <;> rfl

example : bloodBenefitEligible true false true false true = true := by decide
example : bloodBenefitEligible true false false false true = false := by decide
```

</details>

> 第三十五条　违反本条例第七条第二项规定，随地便溺的，可以由综合行政执法部门处五十元罚款。

[第 35 条 · 随地便溺的可处罚幅度 · 查看 Lean 形式化](绍兴市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 随地便溺的可处罚幅度。行为违反第七条第二项且属于随地便溺时，综合行政执法部门可以处五十元罚款。 -/
def art35FinePermitted (violatesArt7Item2 publicRelief : Bool) (yuan : Nat) : Prop :=
  violatesArt7Item2 = true ∧ publicRelief = true ∧ yuan = 50

theorem art35_fixed_fine (yuan : Nat) :
    art35FinePermitted true true yuan ↔ yuan = 50 := by
  simp [art35FinePermitted]

example : art35FinePermitted true true 50 := by
  unfold art35FinePermitted
  decide

example : ¬ art35FinePermitted true false 50 := by
  unfold art35FinePermitted
  decide

example : ¬ art35FinePermitted true true 51 := by
  unfold art35FinePermitted
  decide
```

</details>

> 第四十二条　因违反本条例规定，应当受到罚款处罚的，违法行为人可以向行政主管部门自愿申请参加与文明行为促进工作相关的社会服务，行政主管部门可以根据违法行为和社会服务岗位设置的实际情况，安排其参加相应的社会服务；违法行为人参加并完成相应的社会服务，经相关行政主管部门认定的，可以依法从轻、减轻或者不予罚款处罚。
> 社会服务的具体实施办法，由市人民政府另行制定。

[第 42 条 · 完成相关社会服务后的罚款处理 · 查看 Lean 形式化](绍兴市文明行为促进条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 完成相关社会服务后的罚款处理。本条例规定应受罚款处罚的违法行为人参加并完成相关社会服务，经相关行政主管部门认定的，可以依法从轻、减轻或者不予罚款。 -/
def art42FineAdjustmentPermitted
    (liableToFine participated completed recognized : Bool) : Prop :=
  liableToFine = true ∧ participated = true ∧ completed = true ∧ recognized = true

theorem art42_recognition_required (recognized : Bool) :
    art42FineAdjustmentPermitted true true true recognized ↔ recognized = true := by
  simp [art42FineAdjustmentPermitted]

example : art42FineAdjustmentPermitted true true true true := by
  unfold art42FineAdjustmentPermitted
  decide

example : ¬ art42FineAdjustmentPermitted true true false true := by
  unfold art42FineAdjustmentPermitted
  decide

example : ¬ art42FineAdjustmentPermitted true true true false := by
  unfold art42FineAdjustmentPermitted
  decide
```

</details>

### [绍兴市村庄规划建设条例](https://flk.npc.gov.cn/detail?id=ff808081752661b101752af6319004ce)

索引公布日 2020-08-18，施行日 2020-09-01。

> 第八条　村庄规划编制应当先行综合评估村庄人口变化、区位条件、自然环境、聚落特征、建筑风貌、历史文化、产业特色和发展趋势等要素，符合市、县（市）国土空间总体规划和村庄布局规划，落实生态保护红线和永久基本农田保护红线，遵循国家和省有关村庄规划编制规范。

[第 8 条 · 村庄规划编制的并行要求 · 查看 Lean 形式化](绍兴市村庄规划建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村庄规划编制的并行要求。分别建模先行综合评估、规划符合性、两类保护红线和编制规范 -/
def villagePlanRequirements
    (priorAssessment spatialPlan layoutPlan ecologicalLine farmlandLine standards : Bool) : Bool :=
  priorAssessment && spatialPlan && layoutPlan && ecologicalLine && farmlandLine && standards

theorem farmlandRedLineRequired (assessment spatial layout ecology standards : Bool) :
    villagePlanRequirements assessment spatial layout ecology false standards = false := by
  simp [villagePlanRequirements]

example : villagePlanRequirements true true true true true true = true := by decide
example : villagePlanRequirements true true false true true true = false := by decide
```

</details>

> 第二十一条　进村主要道路应当按照公路或者市政道路工程技术标准进行建设和改造，逐步改善村庄出行条件。
> 村庄主要道路应当布局合理，确保人员车辆进出畅通，硬化路面并同步建设排水设施。村庄道路两侧的建筑物应当与道路保持合理距离。
> 村民委员会应当根据村庄规划要求组织建设公共停车场或者设置停车泊位。

[第 21 条 · 村庄主要道路的建设要求 · 查看 Lean 形式化](绍兴市村庄规划建设条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村庄主要道路的建设要求。检查布局合理、通行畅通、路面硬化与同步建设排水设施 -/
def mainVillageRoadRequirements
    (reasonableLayout unobstructedTravel paved concurrentDrainage : Bool) : Bool :=
  reasonableLayout && unobstructedTravel && paved && concurrentDrainage

theorem drainageMustBeBuiltConcurrently (layout travel paved : Bool) :
    mainVillageRoadRequirements layout travel paved false = false := by
  simp [mainVillageRoadRequirements]

example : mainVillageRoadRequirements true true true true = true := by decide
example : mainVillageRoadRequirements true false true true = false := by decide
```

</details>

### [绍兴市水资源保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3841970f91)

索引公布日 2026-08-10，施行日 2026-08-15。

> 第十三条　市、县（市）人民政府应当按照不同水域特点和确保饮用水安全的要求，依法提出划定一定面积的水域、陆域作为饮用水水源保护区的方案，报省人民政府批准。
> 市、县（市）人民政府应当按照分级保护的要求在饮用水水源保护区的边界设立明确的地理界标和明显的警示标志。
> 在饮用水水源一级保护区内，已经建成的与供水设施和保护水源无关的建设项目，由生态环境行政主管部门提出拆除或者关闭方案，报有权限的人民政府依法责令限期拆除或者关闭。
> 在饮用水水源一级保护区内，除法律、法规规定的禁止行为外，还禁止烧烤、洗澡、使用洗涤剂洗涤或者其他可能污染水域的行为。

[第 13 条 · 第三款已建成建设项目的处置条件 · 查看 Lean 形式化](绍兴市水资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款已建成建设项目的处置条件。将一级保护区、已经建成以及项目与供水设施和水源保护均无关作为启动该款处置程序的条件 -/
def needsRemovalOrClosureProposal (inPrimaryZone alreadyBuilt
    relatesToSupplyFacilities relatesToSourceProtection : Bool) : Bool :=
  inPrimaryZone && alreadyBuilt && !relatesToSupplyFacilities && !relatesToSourceProtection

theorem sourceProtectionProjectOutsideDisposalRule (inPrimaryZone alreadyBuilt
    relatesToSupplyFacilities : Bool) :
    needsRemovalOrClosureProposal inPrimaryZone alreadyBuilt relatesToSupplyFacilities true =
      false := by
  cases inPrimaryZone <;> cases alreadyBuilt <;> cases relatesToSupplyFacilities <;> rfl

example : needsRemovalOrClosureProposal true true false false = true := rfl
example : needsRemovalOrClosureProposal true false false false = false := rfl
example : needsRemovalOrClosureProposal true true true false = false := rfl
```

</details>

> 第十六条　在江河、湖泊、水库及其管理范围内禁止下列行为：
> （一）向水体或者岸坡倾倒、抛撒、堆放、排放、掩埋工业废物、建筑垃圾、泥浆、渣土、生活垃圾、动物尸体等废弃物；
> （二）未经批准新建、扩建、改建排污口，排放未经处理达标的污染物，或者私设暗管偷排污染物；
> （三）法律、法规禁止的其他行为。
> 重点江河、湖泊、水库及其管理范围内除前款禁止的行为外，还禁止下列行为：
> （一）新建、扩建排放生产性污染物的工业类建设项目；
> （二）新建、扩建规模化畜禽养殖场、养殖小区；
> （三）在水域内洗砂，使用饲料、肥料和药物等进行投饵式水产养殖。
> 重点江河、湖泊、水库及其管理范围由市和县（市、区）人民政府依法划定，并向社会公告。

[第 16 条 · 第二款第一项工业类项目 · 查看 Lean 形式化](绍兴市水资源保护条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款第一项工业类项目。在重点江河、湖泊、水库及其管理范围内禁止新建、扩建排放生产性污染物的工业类建设项目 -/
inductive ProjectChange where
  | build
  | expand
  | renovate

def industrialProjectProhibited (inKeyWaterScope industrial emitsProductionPollutants : Bool)
    (change : ProjectChange) : Bool :=
  match change with
  | .build | .expand => inKeyWaterScope && industrial && emitsProductionPollutants
  | .renovate => false

theorem pollutantEmittingIndustrialExpansionProhibited (inKeyWaterScope industrial : Bool) :
    industrialProjectProhibited inKeyWaterScope industrial true .expand =
      (inKeyWaterScope && industrial) := by
  cases inKeyWaterScope <;> cases industrial <;> rfl

example : industrialProjectProhibited true true true .build = true := rfl
example : industrialProjectProhibited true true false .expand = false := rfl
example : industrialProjectProhibited false true true .expand = false := rfl
```

</details>

### [绍兴市浙东唐诗之路文化资源保护和利用条例](https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ea0a731477a)

索引公布日 2023-04-24，施行日 2023-05-01。

> 第四条　市、县（市、区）人民政府对本行政区域内的浙东唐诗之路文化资源保护利用负责，统筹制定保护利用政策，协调解决保护利用重大问题，保障保护利用所需经费，将浙东唐诗之路文化资源保护利用工作纳入国民经济和社会发展规划纲要。
> 乡镇人民政府、街道办事处做好浙东唐诗之路文化资源保护利用相关工作，村（居）民委员会予以协助。

[第 4 条 · 市县政府的本辖区保护利用工作 · 查看 Lean 形式化](绍兴市浙东唐诗之路文化资源保护和利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市县政府的本辖区保护利用工作。市、县（市、区）政府对本行政区域内相关资源负责，统筹政策、协调重大问题、保障经费并将工作纳入发展规划纲要 -/
structure ProtectionUseWork where
  coordinatesPolicy : Bool
  addressesMajorIssues : Bool
  securesFunding : Bool
  includedInDevelopmentOutline : Bool

def fulfillsLocalGovernmentWork (work : ProtectionUseWork) : Bool :=
  work.coordinatesPolicy && work.addressesMajorIssues && work.securesFunding &&
    work.includedInDevelopmentOutline

theorem fundingAloneDoesNotFulfillDuties (work : ProtectionUseWork)
    (outsideOutline : work.includedInDevelopmentOutline = false) :
    fulfillsLocalGovernmentWork work = false := by
  simp [fulfillsLocalGovernmentWork, outsideOutline]

example : fulfillsLocalGovernmentWork ⟨true, true, true, true⟩ = true := by decide
example : fulfillsLocalGovernmentWork ⟨false, false, true, false⟩ = false := by decide
```

</details>

> 第十九条　市、县（市、区）人民政府鼓励和支持单位、个人依法将利用浙东唐诗之路文化资源形成的成果注册商标、申报地理标志、登记著作权。

[第 19 条 · 文化资源利用成果的知识产权支持范围 · 查看 Lean 形式化](绍兴市浙东唐诗之路文化资源保护和利用条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文化资源利用成果的知识产权支持范围。市、县（市、区）人民政府鼓励和支持单位、个人对利用相关文化资源形成的成果依法注册商标、申报地理标志或登记著作权 -/
inductive IPAction where
  | registerTrademark | applyForGeographicalIndication | registerCopyright | other
  deriving DecidableEq

def coveredIPAction (fromProtectedCulturalResources lawful : Bool) (action : IPAction) : Bool :=
  fromProtectedCulturalResources && lawful &&
    match action with
    | .registerTrademark | .applyForGeographicalIndication | .registerCopyright => true
    | .other => false

theorem lawfulCopyrightRegistrationWithinScope (fromResources lawful : Bool) :
    coveredIPAction fromResources lawful .registerCopyright = (fromResources && lawful) := by
  simp [coveredIPAction]

example : coveredIPAction true true .applyForGeographicalIndication = true := by decide
example : coveredIPAction false true .registerTrademark = false := by decide
example : coveredIPAction true true .other = false := by decide
```

</details>

### [绍兴市物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa)

索引公布日 2026-03-31，施行日 2026-03-31。

> 第十七条　业主委员会未产生的，街道办事处、乡镇人民政府应当按照规定组建物业管理委员会，由其代为履行业主委员会职责，推动产生业主委员会。
> 业主委员会产生后，物业管理委员会自业主委员会备案之日起停止履行职责。

[第 17 条 · 物业管理委员会的组建与停止履职 · 查看 Lean 形式化](绍兴市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业管理委员会的组建与停止履职。业主委员会未产生时组建物业管理委员会，业主委员会产生后从备案之日起停止履职 -/
def mustFormManagementCommittee (ownersCommitteeFormed : Bool) : Bool :=
  !ownersCommitteeFormed

def dutiesEndOnDay (ownersCommitteeFormed : Bool) (filingDay : Option Nat)
    (day : Nat) : Bool :=
  ownersCommitteeFormed && (filingDay.any (fun filed => decide (filed ≤ day)))

theorem beforeFilingDoesNotEndDuties (filingDay day : Nat) (prior : day < filingDay) :
    dutiesEndOnDay true (some filingDay) day = false := by
  have notReached : ¬ filingDay ≤ day := Nat.not_le_of_lt prior
  simp [dutiesEndOnDay, notReached]

example : mustFormManagementCommittee false = true := by decide
example : dutiesEndOnDay true (some 10) 10 = true := by decide
example : dutiesEndOnDay true (some 10) 9 = false := by decide
example : dutiesEndOnDay true none 10 = false := by decide
```

</details>

> 第二十八条　前期物业服务合同约定期限尚未届满，但业主大会已按规定选聘物业服务人的，自业主委员会与新选聘的物业服务人签订的物业服务合同生效之日起，该前期物业服务合同终止。

[第 28 条 · 全文 · 查看 Lean 形式化](绍兴市物业管理条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。前期合同未到期且业主大会按规定选聘新的服务人时，前期合同自业委会签订的新合同生效之日起终止。 -/
def priorContractTerminated28
    (priorTermStillRunning lawfulSelection committeeSignedWithSelectedProvider : Bool)
    (newEffectiveDay today : Nat) : Bool :=
  priorTermStillRunning && lawfulSelection && committeeSignedWithSelectedProvider &&
    decide (newEffectiveDay ≤ today)

theorem terminatesOnNewEffectiveDate28 : priorContractTerminated28 true true true 10 10 = true := by decide
example : priorContractTerminated28 true true true 10 11 = true := by decide
example : priorContractTerminated28 true true true 10 9 = false := by decide
example : priorContractTerminated28 true true false 10 10 = false := by decide
```

</details>

> 第三十九条　已竣工但尚未出售或者尚未交付给买受人的物业，其物业费由建设单位全额交纳。已交付使用的物业，其物业费由业主承担。业主应当按照物业服务合同约定按时支付物业费，不得以房屋空置、开发建设存在遗留问题、未接受或者无需接受相关物业服务等为由拒绝支付。

[第 39 条 · 建设单位全额交纳物业费的条件 · 查看 Lean 形式化](绍兴市物业管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设单位全额交纳物业费的条件。已竣工的物业尚未出售或者尚未交付买受人的，物业费由建设单位全额交纳 -/
def developerPaysFullFee (completed sold deliveredToBuyer : Bool) : Bool :=
  completed && (!sold || !deliveredToBuyer)

theorem saleWithoutDeliveryStillRequiresFullPayment (deliveredToBuyer : Bool) :
    developerPaysFullFee true true deliveredToBuyer = true ↔ deliveredToBuyer = false := by
  cases deliveredToBuyer <;> decide

example : developerPaysFullFee true true false = true := by decide
example : developerPaysFullFee true true true = false := by decide
example : developerPaysFullFee false false false = false := by decide
```

</details>

### [绍兴市电梯安全管理规定](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c6a0e4e5300)

索引公布日 2023-11-30，施行日 2024-01-01。

> 第八条　电梯所有权人应当承担电梯修理、改造、更新、维护保养、检验、检测、日常运行、保险等相关费用。合同另有约定的，从其约定。
> 电梯所有权人已缴纳物业专项维修资金的，可以在物业专项维修资金中电梯所有权人的分账户列支由其承担的电梯修理、改造、更新以及电梯运行智能化装置、机房环境温度控制设备等费用。
> 经业主共同决定，利用住宅电梯投放商业广告的收入可以优先用于电梯维护保养、修理和保险等支出。
> 推行电梯安全责任保险，鼓励保险机构创新电梯安全综合保险产品，提供风险管理服务。
> 县（市、区）人民政府可以根据本行政区域老旧住宅电梯安全管理的需要，探索建立老旧住宅电梯安全评估及修理、改造、更新等经费筹措补助机制，为其筹措资金提供必要支持。

[第 8 条 · 第二款电梯所有权人分账户列支 · 查看 Lean 形式化](绍兴市电梯安全管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款电梯所有权人分账户列支。按本款列支须已缴纳物业专项维修资金，且费用由该所有权人承担并属于本款规定范围 -/
def mayDrawFromElevatorSubaccount (paid ownerBears coveredExpense : Bool) : Bool :=
  paid && ownerBears && coveredExpense

theorem ineligibleExpenseCannotUseSubaccount (paid ownerBears : Bool) :
    mayDrawFromElevatorSubaccount paid ownerBears false = false := by
  simp [mayDrawFromElevatorSubaccount]

example : mayDrawFromElevatorSubaccount true true true = true := rfl
example : mayDrawFromElevatorSubaccount false true true = false := rfl
```

</details>

> 第十六条　电梯维护保养单位对维护保养质量负责，并遵守下列规定：
> （一）严格执行安全技术规范和相关标准等要求，保证其维护保养的电梯安全技术性能；
> （二）确保维护保养人员具有相应资格，在维护保养现场落实安全防护措施，保证作业安全；
> （三）公开维护保养项目、内容、时间、责任人以及执行标准、质量目标等信息；
> （四）监督维护保养人员严格落实工作质量要求，定期对各维护保养人员的工作质量进行现场检查，确保维护保养记录完整、真实并经电梯使用单位确认；
> （五）发现故障或者接到故障通知后，应当及时排除电梯故障，故障难以当场排除的，书面通知电梯使用单位，并采取安全防护措施；
> （六）做好应急救援和故障处置记录，如实记载应急救援和故障处置等情况，记录至少保存四年；
> （七）规范设置救援点，配备应急救援人员、装备和二十四小时应急救援电话，服从电梯应急救援处置平台指挥调度，保证抵达救援现场时间不超过三十分钟，并及时反馈救援情况；
> （八）在维护保养过程中，发现电梯存在严重事故隐患，或者发现使用未经检验、检测以及检验不合格、检测存在较严重不符合安全要求的电梯的，及时向所在地的县（市、区）市场监督管理部门报告；
> （九）更换的电梯零部件应当具有产品质量合格证明，安全保护装置应当具有型式试验证明；
> （十）不得采用技术手段限制、干扰电梯正常使用，不得取消电梯安全保护功能，影响电梯安全运行；
> （十一）未经电梯使用单位书面同意，不得转包、分包或者变相转包、分包维护保养业务；
> （十二）法律、法规、安全技术规范和相关标准等规定的其他义务。

[第 16 条 · 第十一项维护保养业务转包或分包 · 查看 Lean 形式化](绍兴市电梯安全管理规定.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十一项维护保养业务转包或分包。转包、分包及其变相形式未经电梯使用单位书面同意均被禁止 -/
inductive MaintenanceArrangement where
  | direct | transfer | subcontract | disguisedTransfer | disguisedSubcontract

def prohibitedByConsentRule (arrangement : MaintenanceArrangement)
    (writtenConsent : Bool) : Bool :=
  match arrangement with
  | .direct => false
  | .transfer | .subcontract | .disguisedTransfer | .disguisedSubcontract =>
      !writtenConsent

theorem disguisedSubcontractWithoutConsentProhibited :
    prohibitedByConsentRule .disguisedSubcontract false = true := rfl

example : prohibitedByConsentRule .transfer false = true := rfl
example : prohibitedByConsentRule .subcontract true = false := rfl
```

</details>

### [绍兴市知识产权保护和促进条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b914dc8c14388)

索引公布日 2025-12-02，施行日 2026-01-01。

> 第八条　本市坚持和发展新时代“枫桥经验”，构建知识产权严格保护、协同保护、快速保护、同等保护、智慧保护的工作机制，推动建立行政保护、司法保护、社会保护、自我保护相结合的知识产权保护体系。

[第 8 条 · 知识产权保护体系的建设方向 · 查看 Lean 形式化](绍兴市知识产权保护和促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 知识产权保护体系的建设方向。核对行政、司法、社会和自我保护是否均已纳入；这里只表达条文的体系覆盖目标 -/
def coversProtectionTypes (administrative judicial social selfProtection : Bool) : Bool :=
  administrative && judicial && social && selfProtection

theorem missingSocialProtectionLeavesGap (administrative judicial selfProtection : Bool) :
    coversProtectionTypes administrative judicial false selfProtection = false := by
  simp [coversProtectionTypes]

example : coversProtectionTypes true true true true = true := rfl
example : coversProtectionTypes true true true false = false := rfl
```

</details>

> 第十四条　市场主体、高等院校、科研机构等应当加强知识产权创造、运用和保护，依法明确知识产权归属，落实知识产权管理规范。
> 支持市场主体、高等院校、科研机构、行业协会等围绕本市重点产业领域成立产业知识产权联盟，开展专利池构建、技术标准制定、侵权协同防御等工作，提高知识产权保护能力。
> 鼓励和支持市场主体、高等院校、科研机构根据自身行业和技术特点依法对其具有商业价值的技术信息、经营信息等建立商业秘密管理制度，明确保密内容、保密范围、涉密人员、保密要求和泄密责任，采取约定保密义务、签订竞业限制协议和加强秘密载体管控等方式，保护商业秘密。
> 市场主体向行政机关、依法具有管理公共事务职能的组织提供的资料、信息中涉及商业秘密的，应当予以显著标识或者书面说明，并可以提出明确的保密要求；商业秘密不属于必须提供内容的，可以采取隐藏或者删除涉密信息、对涉密信息进行模糊化处理等隐密措施。

[第 14 条 · 向行政机关等主体提交商业秘密的标识与说明 · 查看 Lean 形式化](绍兴市知识产权保护和促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 向行政机关等主体提交商业秘密的标识与说明。就市场主体向行政机关或依法具有管理公共事务职能的组织提交涉密信息的情形，核对显著标识或书面说明；仅对非必交的涉密内容核对隐密措施的许可 -/
def disclosureNoticeSatisfied (containsTradeSecret conspicuousMark writtenNotice : Bool) : Bool :=
  !containsTradeSecret || conspicuousMark || writtenNotice

def mayConcealSecret (containsTradeSecret mandatory : Bool) : Bool :=
  containsTradeSecret && !mandatory

theorem mandatorySecretCannotUseConcealmentPermission (containsTradeSecret : Bool) :
    mayConcealSecret containsTradeSecret true = false := by
  simp [mayConcealSecret]

example : disclosureNoticeSatisfied true false true = true := rfl
example : disclosureNoticeSatisfied true false false = false := rfl
example : mayConcealSecret true false = true := rfl
example : mayConcealSecret true true = false := rfl
```

</details>

> 第二十三条　鼓励和支持植物新品种选育、种质资源保育和育种材料创新。支持育种单位和个人申请植物新品种权，探索实质性派生品种保护制度，促进植物新品种转化与推广，提升植物新品种创新和保护水平。

[第 23 条 · 第二句申请支持 · 查看 Lean 形式化](绍兴市知识产权保护和促进条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二句申请支持。支持育种单位和个人申请植物新品种权。 -/
def plantRightApplicationSupported23 (breedingOrganization individualBreeder plantVarietyRight : Bool) : Bool :=
  (breedingOrganization || individualBreeder) && plantVarietyRight
theorem individualPlantRightSupport23 : plantRightApplicationSupported23 false true true = true := rfl
example : plantRightApplicationSupported23 true false true = true := rfl
example : plantRightApplicationSupported23 true false false = false := rfl
example : plantRightApplicationSupported23 false false true = false := rfl
```

</details>

> 第三十三条　本条例自2026年1月1日起施行。

[第 33 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260101 day

theorem boundary : ¬ started 20251231 ∧ started 20260101 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [绍兴市越剧保护传承发展条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f1a0d49b4353)

索引公布日 2024-12-03，施行日 2025-01-01。

> 第八条　每年3月27日所在周为越剧宣传周。

[第 8 条 · 年度越剧宣传周 · 查看 Lean 形式化](绍兴市越剧保护传承发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度越剧宣传周。以日历周为输入，把含3月27日的一周指定为宣传周。 -/
def publicityWeek (march27Week candidateWeek : Nat) : Bool :=
  candidateWeek == march27Week

theorem weekAfterMarch27WeekExcluded (march27Week : Nat) :
    publicityWeek march27Week (march27Week + 1) = false := by
  simp [publicityWeek]

example : publicityWeek 13 13 = true := by decide
example : publicityWeek 13 12 = false := by decide
```

</details>

> 第十条　越剧保护传承对象，包括下列具有历史、文学、美学、艺术价值的越剧传统文化表现形式以及相关的实物、场所：
> （一）越剧声腔音乐和曲谱，越剧剧目和剧本，越剧表演艺术，与越剧相关的方言、传统习俗和艺术样式；
> （二）与越剧相关的行头、道具、乐器等制作技艺，以及场所设施；
> （三）与越剧相关的其他需要保护传承的对象。

[第 10 条 · 越剧保护传承对象 · 查看 Lean 形式化](绍兴市越剧保护传承发展条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 越剧保护传承对象。越剧传统文化表现形式、相关实物场所等依条文列项，并纳入价值条件；兜底项另要求确有保护传承需要。 -/
inductive YueOperaObject where
  | traditionalExpression | craftOrVenue | otherRelated

def preservationObject (kind : YueOperaObject) (hasListedValue needsProtection : Bool) : Bool :=
  hasListedValue &&
    match kind with
    | .traditionalExpression | .craftOrVenue => true
    | .otherRelated => needsProtection

theorem residualObjectRequiresProtectionNeed (hasListedValue : Bool) :
    preservationObject .otherRelated hasListedValue false = false := by
  simp [preservationObject]

example : preservationObject .traditionalExpression true false = true := by decide
example : preservationObject .craftOrVenue false true = false := by decide
example : preservationObject .otherRelated true true = true := by decide
```

</details>

### [绍兴市道路交通安全管理若干规定](https://sxrd.sx.gov.cn/art/2020/10/9/art_1488387_58869199.html)

2020年7月30日市人大常委会通过，2020年9月24日省人大常委会批准。

> 第十三条　驾驶机动车不得有下列行为：
> （一）在车身放置、粘贴凸出车身外廓，影响道路交通安全的物品；
> （二）有吸烟、饮食、以手持方式使用电子设备等妨碍安全行驶的行为；
> （三）在有方向指示信号灯并设置待行区的交叉路口，未按照提示信号依次进入待行区；
> （四）非准许的车辆在公交专用时段内驶入公交专用车道。
> 驾驶家庭乘用车搭乘四周岁以下或者身高低于1米的儿童，应当使用儿童安全座椅。
> 违反本条第一款第一项规定的，由公安机关交通管理部门处警告或者二十元以上二百元以下罚款。
> 违反本条第一款第二项规定的，由公安机关交通管理部门处五十元罚款。
> 违反本条第一款第三项规定的，由公安机关交通管理部门处一百五十元罚款。
> 违反本条第一款第四项规定的，由公安机关交通管理部门处一百元罚款。

[第 13 条 · 第二款 · 查看 Lean 形式化](绍兴市道路交通安全管理若干规定.lean#L14)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def seatRequired (ageCondition : Prop) (heightMm : Nat) : Prop :=
  ageCondition ∨ heightMm < 1000

theorem heightBoundary (ageCondition : Prop) (heightMm : Nat) :
    (seatRequired ageCondition 1000 ↔ ageCondition) ∧
    (heightMm < 1000 → seatRequired ageCondition heightMm) := by
  constructor
  · simp [seatRequired]
  · exact Or.inr

example : seatRequired False 999 := Or.inr (by decide)
example : seatRequired True 1000 := Or.inl trivial
example : ¬ seatRequired False 1000 := by simp [seatRequired]
```

</details>

### [绍兴老字号保护与发展条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965795959156c3)

索引公布日 2025-04-02，施行日 2025-05-01。

> 第二十八条　市商务主管部门应当会同相关部门，定期对绍兴老字号开展复核，发现不符合绍兴老字号认定条件的，可以作出取消绍兴老字号称号、收回证书以及牌匾的决定，并向社会公布。

[第 28 条 · 定期复核及取消决定的公开 · 查看 Lean 形式化](绍兴老字号保护与发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定期复核及取消决定的公开。市商务主管部门会同相关部门定期复核，对发现不符合认定条件者可以取消称号并收回证书和牌匾，作出决定后向社会公布 -/
structure BrandReview where
  isShaoxingBrand : Bool
  nonconformityFound : Bool
  cancellationDecided : Bool

def periodicJointReviewRequired (review : BrandReview) : Bool :=
  review.isShaoxingBrand

def mayCancelAndRecover (review : BrandReview) : Bool :=
  review.isShaoxingBrand && review.nonconformityFound

def mustPublishCancellation (review : BrandReview) : Bool :=
  mayCancelAndRecover review && review.cancellationDecided

theorem jointReviewFindingAllowsDecision (decided : Bool) :
    mayCancelAndRecover ⟨true, true, decided⟩ = true ∧
    mustPublishCancellation ⟨true, true, decided⟩ = decided := by
  cases decided <;> exact ⟨rfl, rfl⟩

example : mustPublishCancellation ⟨true, true, true⟩ = true := rfl
example : mustPublishCancellation ⟨true, true, false⟩ = false := rfl
example : mayCancelAndRecover ⟨true, false, false⟩ = false := rfl
```

</details>

> 第三十四条　本市行政区域内中华老字号、浙江老字号的保护与发展，可以参照本条例相关规定执行。

[第 34 条 · 中华老字号和浙江老字号的参照适用 · 查看 Lean 形式化](绍兴老字号保护与发展条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中华老字号和浙江老字号的参照适用。位于绍兴市行政区域内的中华老字号或浙江老字号，在保护与发展事项上可以参照相关规定 -/
inductive BrandDesignation where
  | chinese | zhejiang | other

inductive BrandMatter where
  | protection | development | other

def mayReferToOrdinance (inShaoxing : Bool) (brand : BrandDesignation)
    (matter : BrandMatter) : Bool :=
  match brand, matter with
  | .chinese, .protection | .chinese, .development
  | .zhejiang, .protection | .zhejiang, .development => inShaoxing
  | _, _ => false

theorem localRecognizedBrandsMayRefer (inShaoxing : Bool) :
    mayReferToOrdinance inShaoxing .chinese .protection = inShaoxing ∧
    mayReferToOrdinance inShaoxing .chinese .development = inShaoxing ∧
    mayReferToOrdinance inShaoxing .zhejiang .protection = inShaoxing ∧
    mayReferToOrdinance inShaoxing .zhejiang .development = inShaoxing :=
  ⟨rfl, rfl, rfl, rfl⟩

example : mayReferToOrdinance true .zhejiang .development = true := rfl
example : mayReferToOrdinance false .chinese .protection = false := rfl
example : mayReferToOrdinance true .zhejiang .other = false := rfl
```

</details>

### [绍兴黄酒保护和发展条例](https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ef7dcd04bbd)

索引公布日 2021-08-09，施行日 2021-10-01。

> 第十四条　从事绍兴黄酒生产经营活动，禁止下列行为:
> （一）在地理标志产品绍兴酒酿制中添加工业酶制剂的；
> （二）冒用或者伪造地理标志专用标志的；
> （三）未经许可在产品包装上使用与证明商标相同或近似的商标的；
> （四）违反食品标识管理规定，以虚标酒龄、冒用绍兴黄酒酿制技艺等方式欺骗、误导消费者的；
> （五）其他违反法律、法规的行为。

[第 14 条 · 第三项包装商标 · 查看 Lean 形式化](绍兴黄酒保护和发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项包装商标。绍兴黄酒生产经营活动中，禁止未经许可在产品包装上使用与证明商标相同或近似的商标 -/
def packagingMarkProhibited
    (inShaoxingWineBusiness onPackaging licensed identical similar : Bool) : Bool :=
  inShaoxingWineBusiness && onPackaging && !licensed && (identical || similar)

theorem unlicensedPackagingMarkProhibited (identical similar : Bool) :
    packagingMarkProhibited true true false identical similar =
      (identical || similar) := by
  cases identical <;> cases similar <;> decide

example : packagingMarkProhibited true true false false true = true := by decide
example : packagingMarkProhibited true true true true false = false := by decide
example : packagingMarkProhibited true false false true false = false := by decide
```

</details>

> 第二十五条　市场监督管理部门对地理标志产品绍兴酒的产地范围、产品名称、产品质量特色、产品的标准符合性、专用标志使用等方面进行日常监督管理。
> 获准使用地理标志专用标志的绍兴黄酒生产企业，有以下情形之一的，市场监督管理部门应当依法提请停止其专用标志使用资格，并予以公告:
> （一）未按照相应标准、管理规范组织生产的；
> （二）存在制假、售假等重大违法行为的；
> （三）企业因解散、宣告破产等情形终止的；
> （四）两年内未在受保护的地理标志产品上使用专用标志的；
> （五）其他依法应当停止其使用资格的情形。

[第 25 条 · 第二款提请停止资格并公告 · 查看 Lean 形式化](绍兴黄酒保护和发展条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款提请停止资格并公告。获准使用专用标志的绍兴黄酒生产企业满足五类触发情形中任一项时，市场监督管理部门应当依法提请停止资格并公告 -/
def mustRequestStopAndAnnounce
    (authorizedProducer noncompliantProduction seriousViolation enterpriseEnded
      unusedWithinTwoYears otherStatutoryGround : Bool) : Bool :=
  authorizedProducer &&
    (noncompliantProduction || seriousViolation || enterpriseEnded ||
      unusedWithinTwoYears || otherStatutoryGround)

theorem twoYearNonuseSufficesForRequestAndNotice :
    mustRequestStopAndAnnounce true false false false true false = true := by
  decide

example : mustRequestStopAndAnnounce true false false true false false = true := by decide
example : mustRequestStopAndAnnounce true false false false false false = false := by decide
example : mustRequestStopAndAnnounce false false false false true false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [绍兴会稽山古香榧群保护规定](原文/绍兴会稽山古香榧群保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685ad068de0f91) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [3](绍兴会稽山古香榧群保护规定.lean#L11) · [第 4 条 · 可选办理方式](条文补录3101.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L12) · [第 6 条 · 明示途径核对](条文补录2701.lean#L12) · [第 7 条 · 罚款区间](条文补录001.lean#L14) · [第 8 条 · 罚款区间](条文补录001.lean#L32) · [第 9 条 · 罚款区间](条文补录001.lean#L51) · [第 10 条 · 并列公开核对](条文补录2301.lean#L12) · [第 11 条 · 罚款区间](条文补录001.lean#L65) · [12](绍兴会稽山古香榧群保护规定.lean#L28) · [第 13 条 · 义务](行为规范001.lean#L16) · [第 14 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 15 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 16 条 · 加强工作](条文补录1701.lean#L12) · [第 17 条 · 期限余量](数值规则.lean#L11) · [第 18 条 · 并列三项任务](条文补录1101.lean#L13) · [第 19 条 · 明示义务主体与共同条件](条文补录27201.lean#L30) · [第 20 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 21 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 22 条 · 支持事项](条文补录1501.lean#L12) · [第 23 条 · 任一情形](条文补录001.lean#L79) · [第 24 条 · 责任转致核对](条文补录3301.lean#L12) · [第 25 条 · 何时开始施行](条文补录14201.lean#L14) |
| [绍兴古城保护利用条例](原文/绍兴古城保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685adc47650fea) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 条件义务](条文补录401.lean#L15) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 6 条 · 办理管理主体](条文补录2201.lean#L12) · [7](绍兴古城保护利用条例.lean#L11) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L23) · [第 10 条 · 义务](行为规范001.lean#L27) · [第 11 条 · 组织开展活动](条文补录1701.lean#L25) · [第 12 条 · 逐年活动日期核对](条文补录11301.lean#L11) · [第 13 条 · 义务](行为规范001.lean#L31) · [第 14 条 · 衔接关系核对](条文补录2701.lean#L25) · [第 15 条 · 义务](行为规范001.lean#L35) · [第 16 条 · 阶段义务](条文补录501.lean#L15) · [第 17 条 · 义务](行为规范001.lean#L39) · [第 18 条 · 并列行为核对](条文补录2301.lean#L26) · [第 19 条 · 禁止行为](条文补录001.lean#L96) · [第 20 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [22](绍兴古城保护利用条例.lean#L60) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 24 条 · 制定编制主体](条文补录2201.lean#L25) · [25](绍兴古城保护利用条例.lean#L26) · [第 26 条 · 义务](行为规范001.lean#L43) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 28 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 29 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 31 条 · 条件义务](条文补录401.lean#L28) · [第 32 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 33 条 · 统筹职责核对](条文补录2801.lean#L13) · [第 34 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 35 条 · 鼓励事项](条文补录1501.lean#L26) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 37 条 · 按项核对政策支持](条文补录9301.lean#L12) · [第 38 条 · 主体许可行为](条文补录901.lean#L12) · [第 39 条 · 逐年办理](条文补录1201.lean#L13) · [第 40 条 · 数量下限](条文补录101.lean#L13) · [第 41 条 · 义务](行为规范001.lean#L47) · [第 42 条 · 义务](行为规范001.lean#L51) · [第 43 条 · 责任转致核对](条文补录3301.lean#L26) · [第 44 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 45 条 · 罚款区间](数值规则.lean#L25) · [第 46 条 · 罚款区间](条文补录001.lean#L114) · [第 47 条 · 罚款区间](条文补录001.lean#L127) · [第 48 条 · 何时开始施行](条文补录14201.lean#L28) |
| [绍兴市“枫桥经验”传承发展条例](原文/绍兴市“枫桥经验”传承发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d903018419b538f741b5) | 26 | [1](绍兴市“枫桥经验”传承发展条例.lean#L65) · [2](绍兴市“枫桥经验”传承发展条例.lean#L90) · [3](绍兴市“枫桥经验”传承发展条例.lean#L104) · [4](绍兴市“枫桥经验”传承发展条例.lean#L119) · [5](绍兴市“枫桥经验”传承发展条例.lean#L11) · [6](绍兴市“枫桥经验”传承发展条例.lean#L153) · [第 7 条 · 义务](行为规范001.lean#L58) · [第 8 条 · 义务](行为规范001.lean#L62) · [第 9 条 · 明示义务主体与共同条件](条文补录27201.lean#L51) · [第 10 条 · 义务](行为规范001.lean#L66) · [第 11 条 · 义务](行为规范001.lean#L70) · [第 12 条 · 义务](行为规范001.lean#L74) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 14 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 15 条 · 义务](行为规范001.lean#L78) · [第 16 条 · 义务](行为规范001.lean#L82) · [第 17 条 · 义务](行为规范001.lean#L86) · [第 18 条 · 明示义务主体与共同条件](条文补录27201.lean#L72) · [第 19 条 · 明示义务主体与共同条件](条文补录27201.lean#L93) · [20](绍兴市“枫桥经验”传承发展条例.lean#L30) · [第 21 条 · 明示义务主体与共同条件](条文补录27201.lean#L114) · [22](绍兴市“枫桥经验”传承发展条例.lean#L167) · [第 23 条 · 明示义务主体与共同条件](条文补录27201.lean#L135) · [24](绍兴市“枫桥经验”传承发展条例.lean#L181) · [第 25 条 · 及时办理](条文补录1201.lean#L26) · [第 26 条 · 何时开始施行](条文补录001.lean#L143) |
| [绍兴市人才发展促进条例](原文/绍兴市人才发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001) | 48 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 职责分工事项](条文补录801.lean#L11) · [第 6 条 · 层级履行核对](条文补录4701.lean#L13) · [第 7 条 · 并列两项任务](条文补录1101.lean#L26) · [第 8 条 · 义务](行为规范001.lean#L93) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 10 条 · 周期办理](条文补录1201.lean#L39) · [第 11 条 · 加强工作](条文补录1701.lean#L38) · [第 12 条 · 逐年活动所在周核对](条文补录11301.lean#L26) · [第 13 条 · 健全或完善事项](条文补录1601.lean#L25) · [第 14 条 · 编制文件](条文补录1601.lean#L38) · [第 15 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 16 条 · 并列两项任务](条文补录1101.lean#L39) · [17](绍兴市人才发展促进条例.lean#L59) · [第 18 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 19 条 · 并列三项任务](条文补录1101.lean#L52) · [第 20 条 · 并列两项任务](条文补录1101.lean#L65) · [第 21 条 · 层级履行核对](条文补录4701.lean#L28) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 23 条 · 加强工作](条文补录1701.lean#L51) · [第 24 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 25 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 26 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 27 条 · 并列三项任务](条文补录1101.lean#L78) · [28](绍兴市人才发展促进条例.lean#L11) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 30 条 · 条件许可行为](条文补录901.lean#L25) · [第 31 条 · 主体许可行为](条文补录901.lean#L38) · [第 32 条 · 鼓励和支持措施的记录](条文补录21101.lean#L12) · [第 33 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 34 条 · 主体许可行为](条文补录901.lean#L51) · [第 35 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 36 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 38 条 · 并列三项任务](条文补录1101.lean#L91) · [第 39 条 · 健全或完善事项](条文补录1601.lean#L90) · [第 40 条 · 两项措施逐项核对](条文补录10401.lean#L88) · [第 41 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 42 条 · 并列两项任务](条文补录1101.lean#L104) · [第 43 条 · 单独分句中的选择办理](条文补录16401.lean#L11) · [第 44 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 45 条 · 并列四项任务](条文补录1101.lean#L117) · [第 46 条 · 建立与健全事项](条文补录1601.lean#L116) · [47](绍兴市人才发展促进条例.lean#L29) · [第 48 条 · 何时开始施行](条文补录001.lean#L156) |
| [绍兴市制定地方性法规条例](原文/绍兴市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L100) · [第 6 条 · 条件义务](条文补录401.lean#L41) · [第 7 条 · 条件义务](条文补录401.lean#L54) · [第 8 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 10 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 11 条 · 条件义务](条文补录401.lean#L67) · [第 12 条 · 邀请职责核对](条文补录2801.lean#L26) · [第 13 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 14 条 · 派员职责核对](条文补录2801.lean#L39) · [第 15 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 16 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 17 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 18 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 19 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 20 条 · 过半数](条文补录101.lean#L24) · [第 21 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 22 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 23 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 24 条 · 条件许可行为](条文补录901.lean#L64) · [第 25 条 · 条件义务](条文补录401.lean#L80) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [27](绍兴市制定地方性法规条例.lean#L11) · [第 28 条 · 会议议程入口核对](条文补录5101.lean#L40) · [29](绍兴市制定地方性法规条例.lean#L36) · [第 30 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 31 条 · 派员职责核对](条文补录2801.lean#L52) · [第 32 条 · 邀请职责核对](条文补录2801.lean#L65) · [第 33 条 · 数量下限](条文补录101.lean#L37) · [第 34 条 · 报告报送要求](条文补录2401.lean#L11) · [第 35 条 · 按项核对可选方式](条文补录9301.lean#L29) · [第 36 条 · 条件义务](条文补录401.lean#L93) · [第 37 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 38 条 · 过半数](条文补录101.lean#L50) · [第 39 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 40 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 41 条 · 可选办理方式](条文补录3101.lean#L68) · [第 42 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 43 条 · 报告报送要求](条文补录2401.lean#L24) · [第 44 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 45 条 · 及时办理](条文补录1201.lean#L52) · [第 46 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 47 条 · 期限余量](数值规则.lean#L38) · [第 48 条 · 清单义务适用](条文补录2001.lean#L13) · [第 49 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 50 条 · 条件义务](条文补录401.lean#L106) · [第 51 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 52 条 · 主体许可行为](条文补录901.lean#L77) · [第 53 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 54 条 · 义务](行为规范001.lean#L104) · [第 55 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 56 条 · 决定审批主体](条文补录2201.lean#L38) · [第 57 条 · 何时开始施行](条文补录14201.lean#L42) |
| [绍兴市名人文化资源保护利用条例](原文/绍兴市名人文化资源保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a13f3b020637d) | 33 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L40) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 层级职责核对](条文补录4701.lean#L43) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 并列两项任务](条文补录1101.lean#L130) · [第 8 条 · 专家库的设立记录](条文补录12001.lean#L12) · [第 9 条 · 制定编制主体](条文补录2201.lean#L51) · [第 10 条 · 鼓励事项](条文补录1501.lean#L40) · [第 11 条 · 义务](行为规范001.lean#L111) · [第 12 条 · 普遍禁止](条文补录701.lean#L14) · [第 13 条 · 并列行为核对](条文补录2301.lean#L40) · [第 14 条 · 阶段义务](条文补录501.lean#L28) · [15](绍兴市名人文化资源保护利用条例.lean#L11) · [第 16 条 · 清单职责适用](条文补录2001.lean#L27) · [17](绍兴市名人文化资源保护利用条例.lean#L48) · [第 18 条 · 两项禁止](条文补录601.lean#L27) · [第 19 条 · 支持事项](条文补录1501.lean#L54) · [第 20 条 · 层级履行核对](条文补录4701.lean#L58) · [第 21 条 · 义务](行为规范001.lean#L115) · [第 22 条 · 并列两项任务](条文补录1101.lean#L143) · [第 23 条 · 义务](行为规范001.lean#L119) · [第 24 条 · 鼓励事项](条文补录1501.lean#L68) · [第 25 条 · 并列四项任务](条文补录1101.lean#L156) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 27 条 · 并列三项任务](条文补录1101.lean#L169) · [第 28 条 · 并列两项任务](条文补录1101.lean#L182) · [第 29 条 · 加强工作](条文补录1701.lean#L64) · [第 30 条 · 阶段义务](条文补录501.lean#L41) · [第 31 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L11) · [第 32 条 · 罚款区间](数值规则.lean#L51) · [第 33 条 · 何时开始施行](条文补录001.lean#L169) |
| [绍兴市城市轨道交通管理条例](原文/绍兴市城市轨道交通管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de1783ca80f51) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L31) · [第 3 条 · 职责分工事项](条文补录801.lean#L41) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 5 条 · 制定编制主体](条文补录2201.lean#L64) · [第 6 条 · 义务](行为规范001.lean#L126) · [第 7 条 · 义务](行为规范001.lean#L130) · [第 8 条 · 协调关系核对](条文补录2701.lean#L51) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 10 条 · 标准规范核对](条文补录1401.lean#L26) · [第 11 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 12 条 · 义务](行为规范001.lean#L134) · [第 13 条 · 义务与禁止](条文补录601.lean#L40) · [第 14 条 · 制定文件](条文补录1601.lean#L129) · [第 15 条 · 条件义务](条文补录401.lean#L119) · [第 16 条 · 阶段义务](条文补录501.lean#L54) · [第 17 条 · 机构职责及分工核对](条文补录8401.lean#L11) · [第 18 条 · 义务](行为规范001.lean#L138) · [第 19 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 20 条 · 前件合读与禁止行为](条文补录15301.lean#L47) · [第 21 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 22 条 · 条件义务](条文补录401.lean#L132) · [第 23 条 · 周期办理](条文补录1201.lean#L65) · [第 24 条 · 义务](行为规范001.lean#L142) · [第 25 条 · 义务](行为规范001.lean#L146) · [第 26 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 27 条 · 清单义务适用](条文补录2001.lean#L41) · [28](绍兴市城市轨道交通管理条例.lean#L11) · [第 29 条 · 义务](行为规范001.lean#L150) · [第 30 条 · 条件义务](条文补录401.lean#L145) · [第 31 条 · 条件义务](条文补录401.lean#L158) · [第 32 条 · 义务](行为规范001.lean#L154) · [第 33 条 · 义务](行为规范001.lean#L158) · [第 34 条 · 分项禁止](条文补录301.lean#L47) · [第 35 条 · 禁止行为](条文补录001.lean#L182) · [36](绍兴市城市轨道交通管理条例.lean#L29) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 38 条 · 加强工作](条文补录1701.lean#L77) · [第 39 条 · 义务](行为规范001.lean#L162) · [第 40 条 · 数量下限](条文补录101.lean#L65) · [第 41 条 · 并列四项任务](条文补录1101.lean#L195) · [第 42 条 · 加强工作](条文补录1701.lean#L90) · [第 43 条 · 并列行为核对](条文补录2301.lean#L54) · [第 44 条 · 义务](行为规范001.lean#L166) · [第 45 条 · 责任转致核对](条文补录3301.lean#L54) · [第 46 条 · 罚款区间](条文补录001.lean#L200) · [第 47 条 · 罚款区间](数值规则.lean#L64) · [第 48 条 · 罚款区间](条文补录001.lean#L218) · [第 49 条 · 罚款区间](条文补录001.lean#L233) · [第 50 条 · 任一情形](条文补录001.lean#L251) · [第 51 条 · 罚款区间](条文补录001.lean#L267) · [第 52 条 · 罚款区间](条文补录001.lean#L280) · [第 53 条 · 何时开始施行](条文补录001.lean#L295) |
| [绍兴市大气污染防治条例](原文/绍兴市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b37cbc33373) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L77) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 4 条 · 义务](行为规范001.lean#L173) · [第 5 条 · 义务](行为规范001.lean#L177) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 7 条 · 及时办理](条文补录1201.lean#L78) · [8](绍兴市大气污染防治条例.lean#L11) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 10 条 · 数量下限](条文补录101.lean#L77) · [第 11 条 · 义务](行为规范001.lean#L181) · [第 12 条 · 工作日数余量](条文补录001.lean#L308) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 14 条 · 并列行为核对](条文补录2301.lean#L68) · [第 15 条 · 并列两项任务](条文补录1101.lean#L208) · [第 16 条 · 机构身份与可选事项记录](条文补录13401.lean#L10) · [第 17 条 · 办理程度核对](条文补录2501.lean#L26) · [第 18 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 19 条 · 制定文件](条文补录1601.lean#L142) · [第 20 条 · 义务](行为规范001.lean#L185) · [第 21 条 · 分句条件义务](条文补录601.lean#L53) · [第 22 条 · 义务](行为规范001.lean#L189) · [第 23 条 · 分句条件义务](条文补录601.lean#L66) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L79) · [25](绍兴市大气污染防治条例.lean#L28) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 27 条 · 条件义务](条文补录401.lean#L171) · [第 28 条 · 分句前提与独立选择许可核查](条文补录19701.lean#L11) · [第 29 条 · 明示义务主体与共同条件](条文补录27201.lean#L156) · [第 30 条 · 制定文件](条文补录1601.lean#L155) · [第 31 条 · 义务](行为规范001.lean#L193) · [第 32 条 · 责任转致核对](条文补录3301.lean#L68) · [第 33 条 · 罚款区间](条文补录001.lean#L323) · [第 34 条 · 罚款区间](数值规则.lean#L77) · [第 35 条 · 罚款区间](条文补录001.lean#L336) · [第 36 条 · 罚款区间](条文补录001.lean#L349) · [第 37 条 · 罚款区间](条文补录001.lean#L362) · [第 38 条 · 同句分段核对可选行为与义务](条文补录13001.lean#L12) · [第 39 条 · 何时开始施行](条文补录14201.lean#L59) |
| [绍兴市大运河世界文化遗产保护条例](原文/绍兴市大运河世界文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816e885374016e9207a4d07437) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L93) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 组织活动](条文补录1701.lean#L103) · [第 5 条 · 职责分工事项](条文补录801.lean#L56) · [第 6 条 · 义务](行为规范001.lean#L200) · [第 7 条 · 规划方案核对](条文补录1401.lean#L52) · [第 8 条 · 义务](行为规范001.lean#L204) · [第 9 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 10 条 · 义务](行为规范001.lean#L208) · [第 11 条 · 分句条件义务](条文补录601.lean#L92) · [第 12 条 · 分句条件义务](条文补录601.lean#L105) · [第 13 条 · 义务](行为规范001.lean#L212) · [第 14 条 · 义务](行为规范001.lean#L216) · [第 15 条 · 阶段义务](条文补录501.lean#L67) · [16](绍兴市大运河世界文化遗产保护条例.lean#L11) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 18 条 · 协调关系核对](条文补录2701.lean#L90) · [第 19 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 20 条 · 符合要求核对](条文补录3801.lean#L12) · [第 21 条 · 禁止行为](条文补录001.lean#L376) · [第 22 条 · 规定要求核对](条文补录1401.lean#L65) · [第 23 条 · 层级履行核对](条文补录4701.lean#L73) · [第 24 条 · 并列四项任务](条文补录1101.lean#L221) · [第 25 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 26 条 · 责任转致核对](条文补录3301.lean#L82) · [第 27 条 · 任一情形](条文补录001.lean#L393) · [第 28 条 · 罚款区间](数值规则.lean#L90) · [第 29 条 · 罚款区间](条文补录001.lean#L410) · [第 30 条 · 何时开始施行](条文补录14201.lean#L73) |
| [绍兴市居家养老服务条例](原文/绍兴市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0ba561f1b52) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L113) · [第 3 条 · 加强工作](条文补录1701.lean#L116) · [4](绍兴市居家养老服务条例.lean#L11) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [6](绍兴市居家养老服务条例.lean#L31) · [第 7 条 · 衔接关系核对](条文补录2701.lean#L103) · [第 8 条 · 义务](行为规范001.lean#L223) · [第 9 条 · 分句条件义务](条文补录601.lean#L118) · [第 10 条 · 义务](行为规范001.lean#L227) · [第 11 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 12 条 · 分句条件义务](条文补录601.lean#L131) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 17 条 · 分句条件禁止](条文补录601.lean#L144) · [第 18 条 · 条件许可行为](条文补录901.lean#L90) · [第 19 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 20 条 · 并列两项任务](条文补录1101.lean#L234) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 22 条 · 层级履行核对](条文补录4701.lean#L88) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L116) · [第 24 条 · 并列两项任务](条文补录1101.lean#L247) · [第 25 条 · 并列三项任务](条文补录1101.lean#L260) · [第 26 条 · 数量下限](条文补录101.lean#L88) · [第 27 条 · 健全或完善事项](条文补录1601.lean#L168) · [第 28 条 · 逐项权利行使核对](条文补录7901.lean#L12) · [第 29 条 · 支持职责核对](条文补录2801.lean#L91) · [第 30 条 · 并列四项任务](条文补录1101.lean#L273) · [第 31 条 · 义务](行为规范001.lean#L231) · [第 32 条 · 义务](行为规范001.lean#L235) · [第 33 条 · 层级履行核对](条文补录4701.lean#L103) · [第 34 条 · 并列三项任务](条文补录1101.lean#L286) · [第 35 条 · 会同办理](条文补录1201.lean#L91) · [第 36 条 · 责任转致核对](条文补录3301.lean#L96) · [第 37 条 · 罚款区间](数值规则.lean#L103) · [第 38 条 · 罚款区间](条文补录001.lean#L425) · [第 39 条 · 何时开始施行](条文补录001.lean#L438) |
| [绍兴市市容和环境卫生管理规定](原文/绍兴市市容和环境卫生管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b38189b0f90) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L130) · [第 3 条 · 层级职责核对](条文补录4701.lean#L118) · [4](绍兴市市容和环境卫生管理规定.lean#L11) · [第 5 条 · 及时办理](条文补录1201.lean#L104) · [第 6 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 7 条 · 罚款区间](条文补录001.lean#L451) · [第 8 条 · 并列义务](条文补录401.lean#L184) · [第 9 条 · 罚款区间](条文补录001.lean#L470) · [第 10 条 · 罚款区间](条文补录001.lean#L485) · [第 11 条 · 罚款区间](条文补录001.lean#L499) · [第 12 条 · 罚款区间](条文补录001.lean#L514) · [第 13 条 · 罚款区间](条文补录001.lean#L529) · [第 14 条 · 罚款区间](条文补录001.lean#L545) · [第 15 条 · 罚款区间](条文补录001.lean#L560) · [第 16 条 · 罚款区间](数值规则.lean#L116) · [第 17 条 · 罚款区间](条文补录001.lean#L574) · [第 18 条 · 罚款区间](条文补录001.lean#L589) · [第 19 条 · 罚款上限](条文补录101.lean#L99) · [第 20 条 · 罚款区间](条文补录001.lean#L603) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 22 条 · 罚款区间](条文补录001.lean#L618) · [第 23 条 · 罚款区间](条文补录001.lean#L632) · [第 24 条 · 罚款区间](条文补录001.lean#L646) · [第 25 条 · 建立与健全事项](条文补录1601.lean#L181) · [第 26 条 · 职责分工事项](条文补录801.lean#L71) · [第 27 条 · 罚款区间](条文补录001.lean#L660) · [第 28 条 · 责任转致核对](条文补录3301.lean#L110) · [第 29 条 · 何时开始施行](条文补录14201.lean#L87) |
| [绍兴市文明行为促进条例](原文/绍兴市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f18c17287) | 43 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L146) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L26) · [第 5 条 · 职责分工事项](条文补录801.lean#L86) · [第 6 条 · 义务](行为规范001.lean#L242) · [第 7 条 · 列举前两项分别核对](条文补录6101.lean#L45) · [第 8 条 · 列举前两项分别核对](条文补录6101.lean#L62) · [第 9 条 · 列举前两项分别核对](条文补录6101.lean#L79) · [第 10 条 · 列举前两项分别核对](条文补录6101.lean#L96) · [第 11 条 · 条件下的义务与禁止](条文补录601.lean#L157) · [第 12 条 · 列举前两项分别核对](条文补录6101.lean#L113) · [第 13 条 · 列举前两项分别核对](条文补录6101.lean#L130) · [14](绍兴市文明行为促进条例.lean#L71) · [第 15 条 · 并列行为核对](条文补录2301.lean#L82) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L83) · [17](绍兴市文明行为促进条例.lean#L113) · [第 18 条 · 并列两项任务](条文补录1101.lean#L299) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 22 条 · 推进职责核对](条文补录2801.lean#L104) · [第 23 条 · 加强工作](条文补录1701.lean#L129) · [第 24 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 25 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 26 条 · 推进职责核对](条文补录2801.lean#L117) · [第 27 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 29 条 · 鼓励事项](条文补录1501.lean#L96) · [第 30 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 32 条 · 条件权利行使](条文补录901.lean#L103) · [第 33 条 · 并列三项任务](条文补录1101.lean#L312) · [第 34 条 · 责任转致核对](条文补录3301.lean#L124) · [35](绍兴市文明行为促进条例.lean#L11) · [第 36 条 · 罚款区间](条文补录001.lean#L674) · [第 37 条 · 罚款区间](条文补录001.lean#L687) · [第 38 条 · 罚款区间](数值规则.lean#L130) · [第 39 条 · 罚款区间](条文补录001.lean#L701) · [第 40 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 41 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [42](绍兴市文明行为促进条例.lean#L35) · [第 43 条 · 何时开始施行](条文补录001.lean#L714) |
| [绍兴市村庄规划建设条例](原文/绍兴市村庄规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752661b101752af6319004ce) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L138) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L101) · [第 5 条 · 义务](行为规范001.lean#L249) · [第 6 条 · 义务](行为规范001.lean#L253) · [第 7 条 · 条件义务](条文补录401.lean#L197) · [8](绍兴市村庄规划建设条例.lean#L11) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 10 条 · 数量下限](条文补录101.lean#L111) · [第 11 条 · 日数余量](条文补录001.lean#L727) · [第 12 条 · 阶段禁止](条文补录501.lean#L80) · [第 13 条 · 并列行为核对](条文补录2301.lean#L96) · [第 14 条 · 普遍禁止](条文补录701.lean#L53) · [第 15 条 · 规划方案核对](条文补录1401.lean#L78) · [第 16 条 · 办理程度核对](条文补录2501.lean#L78) · [第 17 条 · 条件义务](条文补录401.lean#L210) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 19 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 20 条 · 乡镇和街道职责](条文补录701.lean#L79) · [21](绍兴市村庄规划建设条例.lean#L27) · [第 22 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 23 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 24 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 25 条 · 分句条件义务](条文补录601.lean#L170) · [第 26 条 · 周期办理](条文补录1201.lean#L117) · [第 27 条 · 协调关系核对](条文补录2701.lean#L129) · [第 28 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 29 条 · 规划方案核对](条文补录1401.lean#L91) · [第 30 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 31 条 · 工作日数余量](条文补录001.lean#L740) · [第 32 条 · 可选办理方式](条文补录3101.lean#L82) · [第 33 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 34 条 · 期限余量](数值规则.lean#L143) · [第 35 条 · 义务](行为规范001.lean#L257) · [第 36 条 · 层级履行核对](条文补录4701.lean#L133) · [第 37 条 · 责任转致核对](条文补录3301.lean#L152) · [第 38 条 · 任一情形](条文补录001.lean#L756) · [第 39 条 · 罚款区间](条文补录001.lean#L773) · [第 40 条 · 条件许可行为](条文补录901.lean#L116) · [第 41 条 · 何时开始施行](条文补录001.lean#L786) |
| [绍兴市水资源保护条例](原文/绍兴市水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3841970f91) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L162) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 5 条 · 依规办理核对](条文补录3801.lean#L26) · [第 6 条 · 并列三项任务](条文补录1101.lean#L325) · [第 7 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 8 条 · 办理程度核对](条文补录2501.lean#L91) · [第 9 条 · 列举情形之一](条文补录301.lean#L178) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 11 条 · 阶段义务](条文补录501.lean#L93) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L38) · [13](绍兴市水资源保护条例.lean#L11) · [第 14 条 · 周期办理](条文补录1201.lean#L130) · [第 15 条 · 建立与健全事项](条文补录1601.lean#L220) · [16](绍兴市水资源保护条例.lean#L33) · [第 17 条 · 层级权限核对](条文补录4701.lean#L148) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 19 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 20 条 · 分句条件义务](条文补录601.lean#L196) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 22 条 · 遵照依据核对](条文补录2701.lean#L155) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L168) · [第 24 条 · 并列两项任务](条文补录1101.lean#L338) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 26 条 · 并列四项任务](条文补录1101.lean#L351) · [第 27 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 28 条 · 及时办理](条文补录1201.lean#L143) · [第 29 条 · 义务](行为规范001.lean#L264) · [第 30 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 31 条 · 列举情形之一](条文补录301.lean#L202) · [第 32 条 · 责任转致核对](条文补录3301.lean#L166) · [第 33 条 · 罚款区间](数值规则.lean#L158) · [第 34 条 · 罚款区间](条文补录001.lean#L799) · [第 35 条 · 罚款上限](条文补录101.lean#L126) · [第 36 条 · 罚款区间](条文补录001.lean#L812) · [第 37 条 · 罚款区间](条文补录001.lean#L825) · [第 38 条 · 倍数罚款](条文补录101.lean#L137) · [第 39 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 40 条 · 何时开始施行](条文补录14201.lean#L101) |
| [绍兴市浙东唐诗之路文化资源保护和利用条例](原文/绍兴市浙东唐诗之路文化资源保护和利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ea0a731477a) | 32 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L221) · [第 3 条 · 并列原则核对](条文补录1401.lean#L104) · [4](绍兴市浙东唐诗之路文化资源保护和利用条例.lean#L11) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 办理程度核对](条文补录2501.lean#L104) · [第 7 条 · 委员会的设立记录](条文补录12001.lean#L27) · [第 8 条 · 主体权利行使](条文补录901.lean#L129) · [第 9 条 · 建立与健全事项](条文补录1601.lean#L246) · [第 10 条 · 条件下的义务与禁止](条文补录601.lean#L209) · [第 11 条 · 登记备案要求](条文补录2401.lean#L37) · [第 12 条 · 义务](行为规范001.lean#L271) · [第 13 条 · 义务](行为规范001.lean#L275) · [第 14 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 15 条 · 加强工作](条文补录1701.lean#L142) · [第 16 条 · 加强工作](条文补录1701.lean#L155) · [第 17 条 · 义务](行为规范001.lean#L279) · [第 18 条 · 立即办理](条文补录1201.lean#L156) · [19](绍兴市浙东唐诗之路文化资源保护和利用条例.lean#L35) · [第 20 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 21 条 · 统筹推进职责核对](条文补录2801.lean#L130) · [第 22 条 · 加强工作](条文补录1701.lean#L168) · [第 23 条 · 加强工作](条文补录1701.lean#L181) · [第 24 条 · 并列三项任务](条文补录1101.lean#L364) · [第 25 条 · 推进职责核对](条文补录2801.lean#L143) · [第 26 条 · 加强工作力度核对](条文补录2801.lean#L156) · [第 27 条 · 并列四项任务](条文补录1101.lean#L377) · [第 28 条 · 加强工作](条文补录1701.lean#L194) · [第 29 条 · 责任转致核对](条文补录3301.lean#L180) · [第 30 条 · 罚款区间](数值规则.lean#L171) · [第 31 条 · 罚款区间](条文补录001.lean#L839) · [第 32 条 · 何时开始施行](条文补录001.lean#L852) |
| [绍兴市物业管理条例](原文/绍兴市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L239) · [第 3 条 · 遵照依据核对](条文补录2701.lean#L181) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L259) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 6 条 · 义务](行为规范001.lean#L286) · [第 7 条 · 义务](行为规范001.lean#L290) · [第 8 条 · 并列义务](条文补录401.lean#L223) · [第 9 条 · 数量下限](条文补录101.lean#L151) · [第 10 条 · 可选行为及其限定核对](条文补录7601.lean#L60) · [第 11 条 · 日数余量](条文补录001.lean#L865) · [第 12 条 · 日数余量](条文补录001.lean#L881) · [第 13 条 · 清单义务适用](条文补录2001.lean#L55) · [第 14 条 · 规定要求核对](条文补录1401.lean#L117) · [第 15 条 · 公示公开要求](条文补录2401.lean#L50) · [第 16 条 · 期限余量](数值规则.lean#L184) · [17](绍兴市物业管理条例.lean#L11) · [第 18 条 · 日数余量](条文补录001.lean#L895) · [第 19 条 · 可选决策程序](条文补录3101.lean#L96) · [第 20 条 · 日数余量](条文补录001.lean#L917) · [第 21 条 · 清单义务适用](条文补录2001.lean#L69) · [第 22 条 · 日数余量](条文补录001.lean#L931) · [第 23 条 · 禁止行为](条文补录001.lean#L947) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 25 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 26 条 · 义务](行为规范001.lean#L294) · [第 27 条 · 阶段禁止](条文补录501.lean#L106) · [28](绍兴市物业管理条例.lean#L60) · [第 29 条 · 分句条件义务](条文补录601.lean#L222) · [第 30 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 31 条 · 日数余量](条文补录001.lean#L970) · [第 32 条 · 并列义务](条文补录401.lean#L236) · [第 33 条 · 条件义务](条文补录401.lean#L249) · [第 34 条 · 禁止行为](条文补录001.lean#L985) · [第 35 条 · 提前量](条文补录101.lean#L162) · [第 36 条 · 条件义务](条文补录401.lean#L262) · [第 37 条 · 条件义务](条文补录401.lean#L275) · [第 38 条 · 义务](行为规范001.lean#L298) · [39](绍兴市物业管理条例.lean#L34) · [第 40 条 · 义务](行为规范001.lean#L302) · [第 41 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 42 条 · 并列三项任务](条文补录1101.lean#L390) · [第 43 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 44 条 · 分句条件义务](条文补录601.lean#L235) · [第 45 条 · 规定要求核对](条文补录1401.lean#L130) · [第 46 条 · 条件授权分支核对](条文补录3701.lean#L54) · [第 47 条 · 适用语境与选择办理](条文补录13801.lean#L62) · [第 48 条 · 及时办理](条文补录1201.lean#L169) · [第 49 条 · 条件义务](条文补录401.lean#L288) · [第 50 条 · 分句条件义务](条文补录601.lean#L248) · [第 51 条 · 首项核对办理要求](条文补录17501.lean#L33) · [第 52 条 · 责任转致核对](条文补录3301.lean#L194) · [第 53 条 · 罚款区间](条文补录001.lean#L1003) · [第 54 条 · 罚款区间](条文补录001.lean#L1019) · [第 55 条 · 罚款区间](条文补录001.lean#L1032) · [第 56 条 · 罚款区间](条文补录001.lean#L1051) · [第 57 条 · 罚款区间](条文补录001.lean#L1064) · [第 58 条 · 何时开始施行](条文补录14201.lean#L115) |
| [绍兴市电梯安全管理规定](原文/绍兴市电梯安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c6a0e4e5300) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L255) · [第 3 条 · 加强工作](条文补录1701.lean#L207) · [第 4 条 · 直接负责事项](条文补录801.lean#L131) · [第 5 条 · 义务](行为规范001.lean#L309) · [第 6 条 · 并列行为核对](条文补录2301.lean#L110) · [第 7 条 · 义务](行为规范001.lean#L313) · [8](绍兴市电梯安全管理规定.lean#L11) · [第 9 条 · 列举情形之一](条文补录301.lean#L272) · [第 10 条 · 义务](行为规范001.lean#L317) · [第 11 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 12 条 · 清单义务适用](条文补录2001.lean#L83) · [第 13 条 · 清单义务适用](条文补录2001.lean#L97) · [第 14 条 · 分项义务](条文补录301.lean#L294) · [第 15 条 · 禁止行为](条文补录001.lean#L1078) · [16](绍兴市电梯安全管理规定.lean#L30) · [第 17 条 · 工作日数余量](条文补录001.lean#L1100) · [第 18 条 · 任一情形](条文补录001.lean#L1114) · [第 19 条 · 责任转致核对](条文补录3301.lean#L208) · [第 20 条 · 罚款区间](条文补录001.lean#L1132) · [第 21 条 · 罚款区间](数值规则.lean#L198) · [第 22 条 · 罚款区间](条文补录001.lean#L1145) · [第 23 条 · 罚款区间](条文补录001.lean#L1158) · [第 24 条 · 罚款区间](条文补录001.lean#L1172) · [第 25 条 · 任一情形](条文补录001.lean#L1185) · [第 26 条 · 何时开始施行](条文补录001.lean#L1200) |
| [绍兴市知识产权保护和促进条例](原文/绍兴市知识产权保护和促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b914dc8c14388) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L313) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 建立与健全事项](条文补录1601.lean#L272) · [第 5 条 · 职责分工事项](条文补录801.lean#L146) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L169) · [第 7 条 · 加强工作](条文补录1701.lean#L220) · [8](绍兴市知识产权保护和促进条例.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L324) · [第 10 条 · 义务](行为规范001.lean#L328) · [第 11 条 · 并列三项任务](条文补录1101.lean#L403) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 13 条 · 并列两项任务](条文补录1101.lean#L416) · [14](绍兴市知识产权保护和促进条例.lean#L26) · [第 15 条 · 并列两项任务](条文补录1101.lean#L429) · [第 16 条 · 义务](行为规范001.lean#L332) · [第 17 条 · 推动职责核对](条文补录2801.lean#L182) · [第 18 条 · 会同办理](条文补录1201.lean#L182) · [第 19 条 · 并列三项任务](条文补录1101.lean#L442) · [第 20 条 · 并列三项任务](条文补录1101.lean#L455) · [第 21 条 · 并列两项任务](条文补录1101.lean#L468) · [第 22 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [23](绍兴市知识产权保护和促进条例.lean#L59) · [第 24 条 · 并列三项任务](条文补录1101.lean#L481) · [第 25 条 · 义务](行为规范001.lean#L336) · [第 26 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 28 条 · 并列三项任务](条文补录1101.lean#L494) · [第 29 条 · 支持职责核对](条文补录2801.lean#L195) · [第 30 条 · 义务](行为规范001.lean#L340) · [第 31 条 · 义务](行为规范001.lean#L344) · [第 32 条 · 建立与健全事项](条文补录1601.lean#L285) · [33](施行日期.lean#L1) |
| [绍兴市越剧保护传承发展条例](原文/绍兴市越剧保护传承发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f1a0d49b4353) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和事项](条文补录301.lean#L330) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 4 条 · 层级履行核对](条文补录4701.lean#L163) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 义务](行为规范001.lean#L351) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L139) · [8](绍兴市越剧保护传承发展条例.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L355) · [10](绍兴市越剧保护传承发展条例.lean#L26) · [第 11 条 · 义务](行为规范001.lean#L359) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L298) · [第 13 条 · 义务](行为规范001.lean#L363) · [第 14 条 · 政策表述与资格](条文补录1901.lean#L153) · [第 15 条 · 并列四项任务](条文补录1101.lean#L507) · [第 16 条 · 推动职责核对](条文补录2801.lean#L208) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 18 条 · 主体许可行为](条文补录901.lean#L142) · [第 19 条 · 并列三项任务](条文补录1101.lean#L520) · [第 20 条 · 义务](行为规范001.lean#L367) · [第 21 条 · 推动职责核对](条文补录2801.lean#L221) · [第 22 条 · 加强工作](条文补录1701.lean#L233) · [第 23 条 · 并列四项任务](条文补录1101.lean#L533) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L311) · [第 25 条 · 义务](行为规范001.lean#L371) · [第 26 条 · 并列两项任务](条文补录1101.lean#L546) · [第 27 条 · 鼓励事项](条文补录1501.lean#L124) · [第 28 条 · 义务](行为规范001.lean#L375) · [第 29 条 · 责任转致核对](条文补录3301.lean#L222) · [第 30 条 · 完整前件与指定办理分支](条文补录13201.lean#L28) · [第 31 条 · 文内指定范围与参照适用](条文补录21301.lean#L11) · [第 32 条 · 何时开始施行](条文补录001.lean#L1213) |
| [绍兴市道路交通安全管理若干规定](原文/绍兴市道路交通安全管理若干规定.md) | [法源](https://sxrd.sx.gov.cn/art/2020/10/9/art_1488387_58869199.html) | 20 | [第 1 条 · 地方制定条款中的本地实际](条文补录48101.lean#L25) · [第 2 条 · 地域和事项](条文补录48101.lean#L55) · [第 3 条 · 按引导语核对前两项的归属](条文补录48101.lean#L81) · [第 4 条 · 会同办理](条文补录48101.lean#L110) · [第 5 条 · 前件合读与履行义务](条文补录48101.lean#L133) · [第 6 条 · 条件下的两项义务](条文补录48101.lean#L164) · [第 7 条 · 条件义务](条文补录48101.lean#L191) · [第 8 条 · 罚款区间](条文补录48101.lean#L229) · [第 9 条 · 根据实际情况办理](条文补录48101.lean#L272) · [第 10 条 · 罚款区间](条文补录48101.lean#L245) · [第 11 条 · 条件义务](条文补录48101.lean#L204) · [第 12 条 · 逐项履行和适用性核对](条文补录48101.lean#L296) · [13](绍兴市道路交通安全管理若干规定.lean#L14) · [第 14 条 · 分句条件义务](条文补录48101.lean#L327) · [第 15 条 · 连续编号分项核对·列举禁令的行为命中](条文补录48101.lean#L351) · [第 16 条 · 建立或设立事项](条文补录48101.lean#L379) · [第 17 条 · 明示主体的整句履行义务](条文补录48101.lean#L402) · [第 18 条 · 前件合读与选择办理](条文补录48101.lean#L429) · [第 19 条 · 责任转致核对](条文补录48101.lean#L458) · [第 20 条 · 何时开始施行](条文补录48101.lean#L484) |
| [绍兴老字号保护与发展条例](原文/绍兴老字号保护与发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965795959156c3) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 直接负责事项](条文补录801.lean#L176) · [第 5 条 · 会同办理](条文补录1201.lean#L195) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 8 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 9 条 · 全部条件](条文补录001.lean#L1226) · [第 10 条 · 全部条件](条文补录001.lean#L1243) · [第 11 条 · 日数余量](条文补录001.lean#L1261) · [第 12 条 · 义务](行为规范001.lean#L382) · [第 13 条 · 条件许可行为](条文补录901.lean#L155) · [第 14 条 · 按项核对列明范围](条文补录9301.lean#L63) · [第 15 条 · 引导职责核对](条文补录2801.lean#L234) · [第 16 条 · 义务](行为规范001.lean#L386) · [第 17 条 · 条件义务](条文补录401.lean#L301) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 20 条 · 并列三项任务](条文补录1101.lean#L559) · [第 21 条 · 鼓励事项](条文补录1501.lean#L138) · [第 22 条 · 义务](行为规范001.lean#L390) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 24 条 · 并列两项任务](条文补录1101.lean#L572) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 26 条 · 义务](行为规范001.lean#L394) · [第 27 条 · 工作措施与目标分列核对](条文补录10401.lean#L126) · [28](绍兴老字号保护与发展条例.lean#L11) · [第 29 条 · 期限余量](数值规则.lean#L211) · [第 30 条 · 条件许可行为](条文补录901.lean#L168) · [第 31 条 · 列举情形之一](条文补录301.lean#L347) · [第 32 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 33 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [34](绍兴老字号保护与发展条例.lean#L39) · [第 35 条 · 何时开始施行](条文补录001.lean#L1276) |
| [绍兴黄酒保护和发展条例](原文/绍兴黄酒保护和发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ef7dcd04bbd) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 义务](行为规范001.lean#L401) · [第 4 条 · 义务](行为规范001.lean#L405) · [第 5 条 · 义务](行为规范001.lean#L409) · [第 6 条 · 并列行为核对](条文补录2301.lean#L124) · [第 7 条 · 义务](行为规范001.lean#L413) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 9 条 · 并列行为核对](条文补录2301.lean#L138) · [第 10 条 · 条件义务](条文补录401.lean#L314) · [第 11 条 · 义务](行为规范001.lean#L417) · [第 12 条 · 义务](行为规范001.lean#L421) · [第 13 条 · 义务](行为规范001.lean#L425) · [14](绍兴黄酒保护和发展条例.lean#L11) · [第 15 条 · 明示义务主体与共同条件](条文补录27201.lean#L177) · [第 16 条 · 义务](行为规范001.lean#L429) · [第 17 条 · 并列四项任务](条文补录1101.lean#L585) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 20 条 · 加强工作](条文补录1701.lean#L246) · [第 21 条 · 组织开展职责核对](条文补录2801.lean#L247) · [第 22 条 · 支持职责核对](条文补录2801.lean#L260) · [第 23 条 · 行动合法性核对](条文补录2501.lean#L117) · [第 24 条 · 义务](行为规范001.lean#L433) · [25](绍兴黄酒保护和发展条例.lean#L34) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L324) · [第 27 条 · 义务](行为规范001.lean#L437) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 29 条 · 责任转致核对](条文补录3301.lean#L236) · [第 30 条 · 倍数罚款](条文补录101.lean#L174) · [第 31 条 · 责令事项核对](条文补录2601.lean#L12) · [第 32 条 · 何时开始施行](条文补录001.lean#L1289) |
