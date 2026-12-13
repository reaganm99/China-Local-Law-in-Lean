# 西安市地方性法规

[返回陕西省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 85 件**　共归档 85 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 4,186 / 4,186 个可计条号，其中 4,102 条涉及具体规则，另有 84 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [西安历史文化名城保护条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612)

索引公布日 2025-12-16，施行日 2026-03-01。

> 第四条　西安历史文化名城保护坚持和完善党委领导、政府负责、社会协同、公众参与的工作格局。

[第 4 条 · 历史文化名城保护工作格局 · 查看 Lean 形式化](西安历史文化名城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史文化名城保护工作格局。坚持和完善党委领导、政府负责、社会协同、公众参与。 -/
def art4WorkPattern (partyLeadership governmentResponsibility socialCoordination publicParticipation : Bool) : Bool :=
  partyLeadership && governmentResponsibility && socialCoordination && publicParticipation

theorem art4_public_participation_required (participation : Bool) :
    art4WorkPattern true true true participation = participation := by
  cases participation <;> rfl

example : art4WorkPattern true true true true = true := rfl
example : art4WorkPattern true true false true = false := rfl
```

</details>

> 第五十二条　在历史文化街区、历史文化名镇、名村核心保护范围内，拆除历史建筑以外的建筑物、构筑物或者其他设施的，应当向资源规划主管部门提出申请，由资源规划主管部门会同同级文物行政部门批准。

[第 52 条 · 历史文化街区、名镇、名村核心范围内拆除非历史建筑的建筑物、构筑物或其他设施 · 查看 Lean 形式化](西安历史文化名城保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史文化街区、名镇、名村核心范围内拆除非历史建筑的建筑物、构筑物或其他设施。向资源规划主管部门申请，并由其会同同级文物行政部门批准。 -/
def art52Compliant (inCore eligibleRemoval appliedToPlanning jointApproval : Bool) : Bool :=
  !(inCore && eligibleRemoval) || (appliedToPlanning && jointApproval)

theorem art52_planning_approval_alone_insufficient (appliedToPlanning : Bool) :
    art52Compliant true true appliedToPlanning false = false := by
  cases appliedToPlanning <;> rfl

example : art52Compliant true true true true = true := rfl
example : art52Compliant true true false true = false := rfl
```

</details>

### [西安城墙保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601956014ec65531b)

索引公布日 2024-10-30，施行日 2024-10-30。

> 第九条　西安城墙保护范围为城墙墙体、城门，城墙内侧20米以内，城墙外侧至护城河外沿的区域和东、西、南、北城门内外侧的广场、绿地。
> 西安城墙建设控制地带为城墙内侧二十米至一百米的区域，以及护城河外沿以外一百八十米以内的区域。

[第 9 条 · 城墙保护范围和建设控制地带 · 查看 Lean 形式化](西安城墙保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城墙保护范围和建设控制地带。以整厘米计量距离；以内侧距离、护城河外沿以外距离及条文列举的实体和用地区分条件。内侧二十米同时符合两段条文的文字界限。 -/
def wallProtected (wallOrGate insideToMoatOuterEdge gatePlazaOrGreen : Bool)
    (innerDistanceCm : Option Nat) : Bool :=
  wallOrGate || insideToMoatOuterEdge || gatePlazaOrGreen ||
    (innerDistanceCm.any fun cm => decide (cm ≤ 2000))

def wallConstructionControlled (innerDistanceCm beyondMoatOuterEdgeCm : Option Nat) : Bool :=
  (innerDistanceCm.any fun cm => decide (2000 ≤ cm ∧ cm ≤ 10000)) ||
    (beyondMoatOuterEdgeCm.any fun cm => decide (cm ≤ 18000))

theorem innerTwentyMetersMeetsBothBoundaries :
    wallProtected false false false (some 2000) = true ∧
      wallConstructionControlled (some 2000) none = true := by decide

example : wallProtected false false true none = true := by decide
example : wallProtected false false false (some 2001) = false := by decide
example : wallConstructionControlled none (some 18000) = true := by decide
example : wallConstructionControlled none (some 18001) = false := by decide
```

</details>

> 第十一条　确需在保护范围内架设、安装与保护城墙无关的设施、设备，进行建设工程或者爆破、钻探、挖掘作业的，应当将实施方案报西安城墙管理机构审核并依照有关法律法规经批准后方可实施。

[第 11 条 · 保护范围内确需设置与城墙保护无关的设施、设备的行政审核和批准 · 查看 Lean 形式化](西安城墙保护条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内确需设置与城墙保护无关的设施、设备的行政审核和批准。以确有需要、管理机构审核及依法批准作为所述事项实施的前置条件。 -/
def wallFacilityMayProceed (needed reviewed approved : Bool) : Bool :=
  needed && reviewed && approved

theorem wallFacilityWithoutApprovalCannotProceed (needed reviewed : Bool) :
    wallFacilityMayProceed needed reviewed false = false := by
  simp [wallFacilityMayProceed]

example : wallFacilityMayProceed true true true = true := by decide
example : wallFacilityMayProceed true false true = false := by decide
```

</details>

### [西安市不可移动文物保护条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65)

索引公布日 2021-01-18，施行日 2021-01-18。

> 第四条　不可移动文物根据其历史、艺术、科学价值，分别确定为文物保护单位和一般不可移动文物。

[第 4 条 · 不可移动文物分类 · 查看 Lean 形式化](西安市不可移动文物保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不可移动文物分类。按历史、艺术、科学价值分别确定为文物保护单位和一般不可移动文物。 -/
inductive Art4Classification where
  | protectedUnit
  | generalRelic
  deriving DecidableEq

def art4Classify (historical artistic scientific : Nat)
    (qualifies : Nat → Nat → Nat → Bool) : Art4Classification :=
  if qualifies historical artistic scientific then .protectedUnit else .generalRelic

theorem art4_positive_designation_is_protected_unit (h a s : Nat)
    (qualifies : Nat → Nat → Nat → Bool) (recognized : qualifies h a s = true) :
    art4Classify h a s qualifies = .protectedUnit := by
  simp [art4Classify, recognized]

example : art4Classify 1 2 3 (fun h a s => h + a + s == 6) = .protectedUnit := rfl
example : art4Classify 1 2 3 (fun h a s => h + a + s == 7) = .generalRelic := rfl
```

</details>

> 第十五条　在文物保护单位依法设立的文物保护机构，负责该文物保护单位的日常保护管理工作。

[第 15 条 · 文物保护单位依法设立的文物保护机构 · 查看 Lean 形式化](西安市不可移动文物保护条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文物保护单位依法设立的文物保护机构。负责其所在文物保护单位的日常保护管理。 -/
def art15Responsible (legallyEstablished : Bool) (hostUnit managedUnit : Nat) : Bool :=
  legallyEstablished && decide (hostUnit = managedUnit)

theorem art15_other_units_outside_assigned_duty (established : Bool) (host managed : Nat)
    (different : host ≠ managed) : art15Responsible established host managed = false := by
  simp [art15Responsible, different]

example : art15Responsible true 1 1 = true := rfl
example : art15Responsible true 1 2 = false := rfl
```

</details>

### [西安市中小学生人身伤害事故预防与处理条例](https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf3943a55)

索引公布日 2024-10-30，施行日 2024-10-30。

> 第一条　为积极预防、妥善处理中小学生人身伤害事故，保护中小学生和学校的合法权益，根据国家有关法律法规的规定，结合本市实际，制定本条例。

[第 1 条 · 立法目的中的事故预防与妥善处理 · 查看 Lean 形式化](西安市中小学生人身伤害事故预防与处理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的事故预防与妥善处理。将立法目的中的事故预防与妥善处理表示为布尔判定。 -/
def advancesAccidentObjectives (prevention : Bool) (properHandling : Bool) : Bool := prevention || properHandling

theorem advancesAccidentObjectives_of_condition (prevention : Bool) (properHandling : Bool) (h : prevention = true) : advancesAccidentObjectives prevention properHandling = true := by
  simp [advancesAccidentObjectives, h]

example : advancesAccidentObjectives true false = true := by decide
example : advancesAccidentObjectives false false = false := by decide
```

</details>

> 第四条　市教育行政部门是本市预防与处理学生伤害事故的行政主管部门。
> 区县教育行政部门是本辖区内预防与处理学生伤害事故的行政主管部门。

[第 4 条 · 所属辖区的教育行政主管部门 · 查看 Lean 形式化](西安市中小学生人身伤害事故预防与处理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所属辖区的教育行政主管部门。将所属辖区的教育行政主管部门表示为布尔判定。 -/
def isTerritorialEducationAuthority (educationDepartment : Bool) (withinJurisdiction : Bool) : Bool := educationDepartment && withinJurisdiction

theorem isTerritorialEducationAuthority_requires_educationDepartment (educationDepartment : Bool) (withinJurisdiction : Bool) (h : isTerritorialEducationAuthority educationDepartment withinJurisdiction = true) : educationDepartment = true := by
  simp only [isTerritorialEducationAuthority, Bool.and_eq_true] at h
  grind

example : isTerritorialEducationAuthority true true = true := by decide
example : isTerritorialEducationAuthority true false = false := by decide
```

</details>

> 第十一条　学校教职员工应当认真履行教学和工作职责，遵守教学工作要求、操作规程、职业道德和其他有关规定，不得有侮辱、歧视、殴打、体罚或者变相体罚及其他伤害学生的行为。
> 学校教职员工在组织学生参加教育教学活动时，发现学生行为具有危险性的，应当及时告诫或者制止。

[第 11 条 · 教育教学活动中发现危险行为后及时告诫或制止 · 查看 Lean 形式化](西安市中小学生人身伤害事故预防与处理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教育教学活动中发现危险行为后及时告诫或制止。将教育教学活动中发现危险行为后及时告诫或制止表示为布尔判定。 -/
def respondsToObservedDanger (warnedTimely : Bool) (stoppedTimely : Bool) : Bool := warnedTimely || stoppedTimely

theorem respondsToObservedDanger_of_condition (warnedTimely : Bool) (stoppedTimely : Bool) (h : stoppedTimely = true) : respondsToObservedDanger warnedTimely stoppedTimely = true := by
  simp [respondsToObservedDanger, h]

example : respondsToObservedDanger false true = true := by decide
example : respondsToObservedDanger false false = false := by decide
```

</details>

> 第十二条　学生应当遵守学校的规章制度和纪律，自觉接受学校的安全教育，服从学校的安全管理，避免和消除相应的危险。

[第 12 条 · 学生接受安全教育并服从安全管理 · 查看 Lean 形式化](西安市中小学生人身伤害事故预防与处理条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学生接受安全教育并服从安全管理。将学生接受安全教育并服从安全管理表示为布尔判定。 -/
def followsSchoolSafetyDuties (acceptsEducation : Bool) (followsManagement : Bool) : Bool := acceptsEducation && followsManagement

theorem followsSchoolSafetyDuties_requires_acceptsEducation (acceptsEducation : Bool) (followsManagement : Bool) (h : followsSchoolSafetyDuties acceptsEducation followsManagement = true) : acceptsEducation = true := by
  simp only [followsSchoolSafetyDuties, Bool.and_eq_true] at h
  grind

example : followsSchoolSafetyDuties true true = true := by decide
example : followsSchoolSafetyDuties true false = false := by decide
```

</details>

> 第十五条　学生伤害事故的责任，应当根据相关当事人的行为与损害后果之间的因果关系依法确定。
> 因学校、学生或者其他相关当事人的过错造成的学生伤害事故，相关当事人应当根据其行为过错程度的比例及其与损害后果之间的因果关系承担相应的责任。
> 当事人的行为是导致伤害后果发生主要原因的，承担主要责任；当事人的行为是导致伤害后果发生非主要原因的，承担次要责任；当事人的行为对伤害后果发生均无过错的，可以根据实际情况，由当事人共同分担责任。

[第 15 条 · 有过错行为与损害存在因果关系时的相应责任 · 查看 Lean 形式化](西安市中小学生人身伤害事故预防与处理条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有过错行为与损害存在因果关系时的相应责任。将有过错行为与损害存在因果关系时的相应责任表示为布尔判定。 -/
def bearsFaultBasedResponsibility (fault : Bool) (causal : Bool) : Bool := fault && causal

theorem bearsFaultBasedResponsibility_requires_fault (fault : Bool) (causal : Bool) (h : bearsFaultBasedResponsibility fault causal = true) : fault = true := by
  simp only [bearsFaultBasedResponsibility, Bool.and_eq_true] at h
  grind

example : bearsFaultBasedResponsibility true true = true := by decide
example : bearsFaultBasedResponsibility true false = false := by decide
```

</details>

> 第二十八条　学生伤害事故的赔偿范围和标准根据学生伤害事故的具体情况，依照现行有关法律法规的规定执行。

[第 28 条 · 赔偿范围和标准考虑具体事故并依法执行 · 查看 Lean 形式化](西安市中小学生人身伤害事故预防与处理条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 赔偿范围和标准考虑具体事故并依法执行。将赔偿范围和标准考虑具体事故并依法执行表示为布尔判定。 -/
def usesCompensationCriteria (considersCircumstances : Bool) (followsApplicableLaw : Bool) : Bool := considersCircumstances && followsApplicableLaw

theorem usesCompensationCriteria_requires_considersCircumstances (considersCircumstances : Bool) (followsApplicableLaw : Bool) (h : usesCompensationCriteria considersCircumstances followsApplicableLaw = true) : considersCircumstances = true := by
  simp only [usesCompensationCriteria, Bool.and_eq_true] at h
  grind

example : usesCompensationCriteria true true = true := by decide
example : usesCompensationCriteria true false = false := by decide
```

</details>

> 第三十条　因学校教职员工在履行职务中的故意或者重大过失造成的学生伤害事故，学校予以赔偿后，可以向有责任的教职员工追偿。

[第 30 条 · 学校赔偿后向因履职故意或重大过失造成事故的责任人员追偿 · 查看 Lean 形式化](西安市中小学生人身伤害事故预防与处理条例.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校赔偿后向因履职故意或重大过失造成事故的责任人员追偿。将学校赔偿后向因履职故意或重大过失造成事故的责任人员追偿表示为布尔判定。 -/
def mayRecoverAfterPayment (compensated : Bool) (causedByConduct : Bool) (intentional : Bool) (grossNegligence : Bool) : Bool := compensated && causedByConduct && (intentional || grossNegligence)

theorem mayRecoverAfterPayment_requires_compensated (compensated : Bool) (causedByConduct : Bool) (intentional : Bool) (grossNegligence : Bool) (h : mayRecoverAfterPayment compensated causedByConduct intentional grossNegligence = true) : compensated = true := by
  simp only [mayRecoverAfterPayment, Bool.and_eq_true] at h
  grind

example : mayRecoverAfterPayment true true false true = true := by decide
example : mayRecoverAfterPayment false true true false = false := by decide
```

</details>

> 第三十二条　未成年学生对学生伤害事故负有责任的，由其监护人依法承担相应的赔偿责任。

[第 32 条 · 未成年学生负有责任时由监护人承担相应赔偿责任 · 查看 Lean 形式化](西安市中小学生人身伤害事故预防与处理条例.lean#L111)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未成年学生负有责任时由监护人承担相应赔偿责任。将未成年学生负有责任时由监护人承担相应赔偿责任表示为布尔判定。 -/
def guardianCompensationApplies (minor : Bool) (responsible : Bool) : Bool := minor && responsible

theorem guardianCompensationApplies_requires_minor (minor : Bool) (responsible : Bool) (h : guardianCompensationApplies minor responsible = true) : minor = true := by
  simp only [guardianCompensationApplies, Bool.and_eq_true] at h
  grind

example : guardianCompensationApplies true true = true := by decide
example : guardianCompensationApplies true false = false := by decide
```

</details>

> 第三十四条　学校及其教职员工有下列情形之一的，由教育行政部门对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：
> （一）未按本条例规定履行职责的；
> （二）由于学校及其教职员工的过错，造成学生伤害事故的；
> （三）缓报、瞒报或者谎报学生伤害事故的；
> （四）妨碍学生伤害事故调查或者提供虚假情况的；
> （五）在预防和处理学生伤害事故中，玩忽职守、滥用职权、徇私舞弊的。

[第 34 条 · 缓报瞒报谎报事故均可触发处分程序 · 查看 Lean 形式化](西安市中小学生人身伤害事故预防与处理条例.lean#L125)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 缓报瞒报谎报事故均可触发处分程序。将缓报瞒报谎报事故均可触发处分程序表示为布尔判定。 -/
def triggersReportingDiscipline (late : Bool) (concealed : Bool) (falseReport : Bool) : Bool := late || concealed || falseReport

theorem triggersReportingDiscipline_of_condition (late : Bool) (concealed : Bool) (falseReport : Bool) (h : falseReport = true) : triggersReportingDiscipline late concealed falseReport = true := by
  simp [triggersReportingDiscipline, h]

example : triggersReportingDiscipline false false true = true := by decide
example : triggersReportingDiscipline false false false = false := by decide
```

</details>

> 第三十八条　本条例下列名称和用语的含义：
> （一）学校是指本市行政区域内的全日制小学、初级中学、高级中学、中等专业学校、中等职业学校、中等技术学校和其他中等以下教育教学机构；
> （二）学生是指在前项所列学校中就读的受教育者；
> （三）教职员工是指校长、教师以及学校的其他职工；
> （四）学校举办者是指各级人民政府、行业主管部门、企业和民办学校的出资人；
> （五）人身伤害是指肢体残疾、组织器官功能障碍及其他影响人身健康的损伤。

[第 38 条 · 本市全日制小学及初高中属于学校范围 · 查看 Lean 形式化](西安市中小学生人身伤害事故预防与处理条例.lean#L143)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本市全日制小学及初高中属于学校范围。将本市全日制小学及初高中属于学校范围表示为布尔判定。 -/
def includedSchoolType (inCity : Bool) (fullTime : Bool) (primary : Bool) (juniorSenior : Bool) : Bool := inCity && fullTime && (primary || juniorSenior)

theorem includedSchoolType_requires_inCity (inCity : Bool) (fullTime : Bool) (primary : Bool) (juniorSenior : Bool) (h : includedSchoolType inCity fullTime primary juniorSenior = true) : inCity = true := by
  simp only [includedSchoolType, Bool.and_eq_true] at h
  grind

example : includedSchoolType true true false true = true := by decide
example : includedSchoolType true false true false = false := by decide
```

</details>

> 第三十九条　学前教育机构中的学龄前儿童，少年宫、少年儿童活动中心、少年业余体校等校外教育机构中的学生伤害事故的预防与处理，参照本条例执行。

[第 39 条 · 学前机构学龄前儿童与校外教育机构学生事故参照适用 · 查看 Lean 形式化](西安市中小学生人身伤害事故预防与处理条例.lean#L162)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学前机构学龄前儿童与校外教育机构学生事故参照适用。将学前机构学龄前儿童与校外教育机构学生事故参照适用表示为布尔判定。 -/
def appliesByReference (preschoolChildInInstitution : Bool) (studentInExternalInstitution : Bool) : Bool := preschoolChildInInstitution || studentInExternalInstitution

theorem appliesByReference_of_condition (preschoolChildInInstitution : Bool) (studentInExternalInstitution : Bool) (h : studentInExternalInstitution = true) : appliesByReference preschoolChildInInstitution studentInExternalInstitution = true := by
  simp [appliesByReference, h]

example : appliesByReference false true = true := by decide
example : appliesByReference false false = false := by decide
```

</details>

### [西安市中等职业技术教育条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601944f1cf4092a00)

索引公布日 2024-10-30，施行日 2024-10-30。

> 第二条　本市行政区域内的中等职业教育机构、用人单位和有关机关、团体、单位及个人，均应遵守本条例。

[第 2 条 · 地域和主体适用范围 · 查看 Lean 形式化](西安市中等职业技术教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域和主体适用范围。本市行政区域内中职机构、用人单位及有关机关、团体、单位和个人适用 -/
def article2Rule (inCity coveredSubject : Bool) : Bool := inCity && coveredSubject

theorem article2Criterion (covered : Bool) : article2Rule false covered = false := rfl

example : article2Rule true true = true := by decide
example : article2Rule false true = false := by decide
```

</details>

> 第三条　本条例所称中等职业教育是指：
> （一）在初级中等普通教育基础上实施的高中阶段的职业教育，包括：中等专业学校、技工学校、职业中等专业学校和职业高级中学教育；
> （二）职业培训机构的中级职业培训。

[第 3 条 · 中等职业教育的构成 · 查看 Lean 形式化](西安市中等职业技术教育条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中等职业教育的构成。初中基础上的高中阶段职业教育或职业培训机构的中级职业培训 -/
def article3Rule (juniorFoundation seniorVocational vocationalTrainingInstitution intermediateTraining : Bool) : Bool :=
  (juniorFoundation && seniorVocational) || (vocationalTrainingInstitution && intermediateTraining)

theorem article3Criterion (training : Bool) : article3Rule true true training false = true := rfl

example : article3Rule false false true true = true := by decide
example : article3Rule true false true false = false := by decide
```

</details>

> 第十四条　职业中等专业学校招收初中毕业生，学制三年；招收高中毕业生，学制二年。
> 职业高级中学、技工学校招收初中毕业生，学制二至三年；招收高中毕业生，学制一至二年。
> 职业培训机构的学制由办学单位自定。

[第 14 条 · 两类学校的学制 · 查看 Lean 形式化](西安市中等职业技术教育条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两类学校的学制。职业中专招收初中毕业生为三年，高中毕业生为两年。职高和技校招收初中毕业生为两至三年，高中毕业生为一至两年 -/
def article14Rule (specializedSchool juniorGraduate : Bool) (years : Nat) : Bool :=
  let minimum := if specializedSchool then (if juniorGraduate then 3 else 2) else (if juniorGraduate then 2 else 1)
  let maximum := if juniorGraduate then 3 else 2
  decide (minimum ≤ years ∧ years ≤ maximum)

theorem article14Criterion : article14Rule true true 3 = true := rfl

example : article14Rule false false 1 = true := by decide
example : article14Rule true false 1 = false := by decide
```

</details>

> 第十五条　中等职业教育机构，实行校长负责制，依法享有专业设置、教师聘任、经费使用等办学自主权。

[第 15 条 · 中职机构的办学制度 · 查看 Lean 形式化](西安市中等职业技术教育条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中职机构的办学制度。校长负责制与依法享有的专业设置、教师聘任和经费使用自主权 -/
def article15Rule (principalResponsibility programAutonomy hiringAutonomy budgetAutonomy : Bool) : Bool :=
  principalResponsibility && programAutonomy && hiringAutonomy && budgetAutonomy

theorem article15Criterion (program hiring budget : Bool) : article15Rule false program hiring budget = false := rfl

example : article15Rule true true true true = true := by decide
example : article15Rule true true false true = false := by decide
```

</details>

> 第二十六条　中等职业教育机构要按照国家教学大纲和课程计划组织教学。教学要面向社会实际需要，加强基础教学，突出实践性教学环节，强化职业技能训练，增强教学内容的实用性和适应性。

[第 26 条 · 组织教学的国家文件依据 · 查看 Lean 形式化](西安市中等职业技术教育条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组织教学的国家文件依据。应按照国家教学大纲及课程计划组织教学 -/
def article26Rule (followsSyllabus followsCoursePlan : Bool) : Bool := followsSyllabus && followsCoursePlan

theorem article26Criterion (syllabus : Bool) : article26Rule syllabus false = false := by cases syllabus <;> decide

example : article26Rule true true = true := by decide
example : article26Rule false true = false := by decide
```

</details>

> 第三十三条　中等职业教育机构的学生修业期满，经考试合格的，发给毕（结）业证书。
> 中等职业教育机构的学生（员），经职业资格鉴定机构考试、考核，合格者发给相应的职业资格证书。
> 毕（结）业证书和职业资格证书是中等职业教育机构毕（结）业生就业资格的凭证。

[第 33 条 · 两类证书的颁发条件 · 查看 Lean 形式化](西安市中等职业技术教育条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两类证书的颁发条件。毕结业证要求修业期满并考试合格，职业资格证要求职业资格鉴定机构考试考核合格 -/
def article33Rule (qualificationCertificate completedStudies passedSchoolExam passedQualificationAssessment : Bool) : Bool :=
  if qualificationCertificate then passedQualificationAssessment else completedStudies && passedSchoolExam

theorem article33Criterion (completed passed assessment : Bool) : article33Rule true completed passed assessment = assessment := rfl

example : article33Rule false true true false = true := by decide
example : article33Rule true true true false = false := by decide
```

</details>

> 第三十四条　中等职业教育机构毕（结）业生的就业，面向社会，实行双向选择、自主择业。

[第 34 条 · 毕业生就业方式 · 查看 Lean 形式化](西安市中等职业技术教育条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 毕业生就业方式。毕业结业生就业面向社会，并采用双向选择和自主择业 -/
def article34Rule (openMarket mutualSelection independentChoice : Bool) : Bool :=
  openMarket && mutualSelection && independentChoice

theorem article34Criterion (openMarket selection : Bool) : article34Rule openMarket selection false = false := by cases openMarket <;> cases selection <;> decide

example : article34Rule true true true = true := by decide
example : article34Rule true false true = false := by decide
```

</details>

> 第三十九条　违反本条例规定，对未经考试考核或者考试考核不合格的学生颁发学历证书、培训证书和职业资格证书的，由教育行政部门或者人力资源和社会保障行政部门或者其他有关行政主管部门宣布证书无效，并责令收回证书；有违法所得的，没收违法所得。

[第 39 条 · 违规发证的撤销及没收 · 查看 Lean 形式化](西安市中等职业技术教育条例.lean#L108)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违规发证的撤销及没收。违规向未经考核或考核未通过者发证，应宣布无效、责令收回，有违法所得时没收 -/
def article39Rule (issued coveredCertificate assessed passed unlawfulProceeds confiscation : Bool) : Bool :=
  issued && coveredCertificate && !(assessed && passed) && (!confiscation || unlawfulProceeds)

theorem article39Criterion (proceeds confiscation : Bool) : article39Rule true true true true proceeds confiscation = false := rfl

example : article39Rule true true false false false false = true := by decide
example : article39Rule true true true false false true = false := by decide
```

</details>

### [西安市公共汽车客运条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05)

2024年8月14日市人大常委会通过修改决定，9月27日省人大常委会批准，10月30日公布第二次修正文本。

> 第六十条　交通运输主管部门和运营企业应当建立投诉受理制度，公布受理方式。受理投诉、举报后，应当及时调查、处理，并在接到投诉、举报之日起十个工作日内将处理结果告知投诉、举报人。对不属于职责范围内的事项，及时移送有关部门，并将移交情况告知投诉、举报人。

[第 60 条 · 第二句 · 查看 Lean 形式化](西安市公共汽车客运条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 只考虑属于本单位职责且已受理的事项。起点是接到投诉或举报之日。
lag 和 afterAcceptance 分别为接到至受理、受理至告知所用的工作日，
由外部按同一日历和计日规则拆分，分界日不重复计入。未判断调查处理是否及时。 -/
def withinNoticeLimit (lag afterAcceptance : Nat) : Prop :=
  lag + afterAcceptance ≤ 10

theorem remainingWindow (lag afterAcceptance : Nat) (h : lag ≤ 10) :
    withinNoticeLimit lag afterAcceptance ↔ afterAcceptance ≤ 10 - lag := by
  unfold withinNoticeLimit
  omega

example : withinNoticeLimit 3 7 ∧ ¬ withinNoticeLimit 3 8 := by
  simp [withinNoticeLimit]
```

</details>

### [西安市公园条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c)

索引公布日 2021-01-18，施行日 2021-01-18。

> 第二十三条　承担防灾避险功能的公园，根据灾害类型、承担的主要功能以及相应的规划建设要求，建设应急避护场所和设施，并设置显著的指示标志。

[第 23 条 · 防灾公园应急避护义务 · 查看 Lean 形式化](西安市公园条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防灾公园应急避护义务。有防灾避险功能的公园依规划建避护场所设施并设置显著指示标识 -/
def disasterRefugeParkProvision (parkWithDisasterRefugeDuty meetsPlanningRequirements refugeProvision prominentDirectionalSigns : Bool) : Bool :=
  parkWithDisasterRefugeDuty && meetsPlanningRequirements && refugeProvision && prominentDirectionalSigns

theorem disasterRefugeParkProvisionBoundary :
    disasterRefugeParkProvision true true true true = true ∧ disasterRefugeParkProvision true true true false = false := by decide

example : disasterRefugeParkProvision true true true true = true := by decide
example : disasterRefugeParkProvision true true true false = false := by decide
```

</details>

### [西安市出租汽车管理条例](https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283)

索引公布日 2024-07-05，施行日 2024-07-05。

> 第十五条　中标人凭中标确认书，办理车辆牌照、道路运输经营许可证和出租汽车道路运输证等相关营运手续。

[第 15 条 · 中标确认书办理营运手续 · 查看 Lean 形式化](西安市出租汽车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中标确认书办理营运手续。中标人凭确认书办理车辆牌照及所列运输营运许可证件 -/
def taxiBidConfirmationProcedure (winningBidder bidConfirmationDocument vehicleRegistration roadTransportBusinessPermit taxiTransportCertificate : Bool) : Bool :=
  winningBidder && bidConfirmationDocument && (vehicleRegistration || roadTransportBusinessPermit || taxiTransportCertificate)

theorem taxiBidConfirmationProcedureBoundary :
    taxiBidConfirmationProcedure true true true true true = true ∧ taxiBidConfirmationProcedure true false true true true = false := by decide

example : taxiBidConfirmationProcedure true true true true true = true := by decide
example : taxiBidConfirmationProcedure true false true true true = false := by decide
```

</details>

### [西安市古树名木保护条例](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796f22df7e09)

索引公布日 2017-05-09，施行日 2017-05-09。

> 第六条　古树名木的所有人及其他单位和个人都有保护古树名木及其保护设施的义务，对损毁古树名木及其保护设施的行为有权制止、检举和控告。

[第 6 条 · 古树名木及保护设施 · 查看 Lean 形式化](西安市古树名木保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古树名木及保护设施。所有人及其他单位和个人均负有保护义务，并可制止、检举、控告损毁行为。 -/
inductive Art6Actor where
  | owner
  | otherOrganization
  | otherIndividual
  | outsideScope

def art6ProtectionDuty (actor : Art6Actor) (treeOrProtectionFacility : Bool) : Bool :=
  treeOrProtectionFacility && (match actor with | .outsideScope => false | _ => true)

def art6MayInterveneReportOrAccuse (actor : Art6Actor) (treeOrProtectionFacility damage : Bool) : Bool :=
  art6ProtectionDuty actor treeOrProtectionFacility && damage

theorem art6_other_individuals_have_protection_duty (covered : Bool) :
    art6ProtectionDuty .otherIndividual covered = covered := by
  cases covered <;> rfl

example : art6MayInterveneReportOrAccuse .otherOrganization true true = true := rfl
example : art6MayInterveneReportOrAccuse .owner true false = false := rfl
```

</details>

> 第十四条　养护责任人应当做好松土、浇水、施肥和防治病虫害等养护工作，并在古树名木保护行政管理部门的指导下采取措施，防止严重自然灾害对古树名木造成损害。

[第 14 条 · 古树名木养护责任人 · 查看 Lean 形式化](西安市古树名木保护条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古树名木养护责任人。做好松土、浇水、施肥和病虫害防治等养护工作，并在主管部门指导下采取防灾措施。 -/
def art14DutiesMet (loosened watered fertilized pestControl otherCare guided disasterMeasures : Bool) : Bool :=
  loosened && watered && fertilized && pestControl && otherCare && guided && disasterMeasures

theorem art14_maintenance_does_not_replace_guidance (measures : Bool) :
    art14DutiesMet true true true true true false measures = false := by
  cases measures <;> rfl

example : art14DutiesMet true true true true true true true = true := rfl
example : art14DutiesMet true true true true true true false = false := rfl
```

</details>

### [西安市周丰镐、秦阿房宫、汉长安城和唐大明宫遗址保护管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ffa476af922c4)

索引公布日 2021-01-18，施行日 2021-01-18。

> 第三条　遗址保护范围和建设控制地带，按照省人民政府划定并公布的区域执行。

[第 3 条 · 遗址保护范围、建设控制地带 · 查看 Lean 形式化](西安市周丰镐、秦阿房宫、汉长安城和唐大明宫遗址保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 遗址保护范围、建设控制地带。依省人民政府划定并公布的区域执行。 -/
def art3EffectiveBoundary (provincialDesignation provincialPublication : Bool) : Bool :=
  provincialDesignation && provincialPublication

theorem art3_requires_designation_and_publication (p d : Bool) :
    art3EffectiveBoundary p d = true ↔ p = true ∧ d = true := by
  cases p <;> cases d <;> decide

example : art3EffectiveBoundary true true = true := rfl
example : art3EffectiveBoundary true false = false := rfl
```

</details>

> 第十三条　在遗址保护范围内，不得进行挖沙、取土、挖建池塘和法律、法规禁止的其他行为。

[第 13 条 · 遗址保护范围内的禁止行为 · 查看 Lean 形式化](西安市周丰镐、秦阿房宫、汉长安城和唐大明宫遗址保护管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 遗址保护范围内的禁止行为。范围内禁止挖沙、取土、挖建池塘及其他法定禁止行为。 -/
def art13Prohibited (inProtectedArea sand soil pond otherwiseProhibited : Bool) : Bool :=
  inProtectedArea && (sand || soil || pond || otherwiseProhibited)

theorem art13_pond_prohibition_requires_protected_area (inside : Bool) :
    art13Prohibited inside false false true false = inside := by
  cases inside <;> rfl

example : art13Prohibited true false false false true = true := rfl
example : art13Prohibited false true false false false = false := rfl
```

</details>

> 第二十七条　依照本条例所处的罚款，全额上缴同级财政，用于遗址保护。

[第 27 条 · 依本条例所处罚款 · 查看 Lean 形式化](西安市周丰镐、秦阿房宫、汉长安城和唐大明宫遗址保护管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依本条例所处罚款。全额上缴同级财政，用于遗址保护。 -/
def art27Compliant (fine remitted : Nat) (sameLevel forSiteProtection : Bool) : Bool :=
  decide (remitted = fine) && sameLevel && forSiteProtection

theorem art27_partial_remittance_fails (fine remitted : Nat) (a b : Bool)
    (h : remitted < fine) : art27Compliant fine remitted a b = false := by
  simp [art27Compliant, Nat.ne_of_lt h]

example : art27Compliant 100 100 true true = true := rfl
example : art27Compliant 100 100 true false = false := rfl
```

</details>

### [西安市城乡建设档案管理条例](https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263)

索引公布日 2017-05-09，施行日 2017-05-09。

> 第十六条　新城区、碑林区、莲湖区、雁塔区、未央区、灞桥区和市级相关部门形成的勘测规划档案、文物古迹保护档案和建设基础资料档案，向市城建档案馆报送。
> 阎良区、临潼区、长安区、高陵区、鄠邑区和市辖县相关部门形成的勘测规划档案、文物古迹保护档案和建设基础资料档案，向所在区、县城建档案馆报送。

[第 16 条 · 勘测文保及建设档案报送机关 · 查看 Lean 形式化](西安市城乡建设档案管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 勘测文保及建设档案报送机关。市级部门及一组区报市馆，其余所列区县报各自城建档案馆 -/
def constructionArchiveSubmissionDestination (listedConstructionArchive cityDepartmentsOrFirstDistrictGroup sentToCityArchive secondDistrictGroupOrCounty sentToOwnLocalArchive : Bool) : Bool :=
  listedConstructionArchive && ((cityDepartmentsOrFirstDistrictGroup && sentToCityArchive) || (secondDistrictGroupOrCounty && sentToOwnLocalArchive))

theorem constructionArchiveSubmissionDestinationBoundary :
    constructionArchiveSubmissionDestination true true true true true = true ∧ constructionArchiveSubmissionDestination false true true true true = false := by decide

example : constructionArchiveSubmissionDestination true true true true true = true := by decide
example : constructionArchiveSubmissionDestination false true true true true = false := by decide
```

</details>

### [西安市城乡规划条例](https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301)

索引公布日 2017-05-09，施行日 2017-05-09。

> 第二十八条　地下空间的开发和利用应遵循统筹安排、综合开发、合理利用的原则，在符合城市规划、保证公共安全、留足地面避难场所的前提下，优先满足防灾减灾、人民防空、地下交通、地下管网等基础设施的需要。

[第 28 条 · 地下空间开发利用原则 · 查看 Lean 形式化](西安市城乡规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地下空间开发利用原则。统筹安排、综合合理开发，符合城市规划、公共安全与避难空间要求，优先满足条文明列基础设施。 -/
def xianUndergroundDevelopment (undergroundDevelopmentOrUtilization coordinatedIntegratedReasonableUse followsUrbanPlanning ensuresPublicSafety adequateGroundShelterSpace prioritizesListedInfrastructure : Bool) : Bool :=
  !(undergroundDevelopmentOrUtilization) || (coordinatedIntegratedReasonableUse && followsUrbanPlanning && ensuresPublicSafety && adequateGroundShelterSpace && prioritizesListedInfrastructure)
theorem xianUndergroundDevelopmentRequired (coordinatedIntegratedReasonableUse followsUrbanPlanning ensuresPublicSafety adequateGroundShelterSpace prioritizesListedInfrastructure : Bool) :
    xianUndergroundDevelopment true coordinatedIntegratedReasonableUse followsUrbanPlanning ensuresPublicSafety adequateGroundShelterSpace prioritizesListedInfrastructure = true ↔ coordinatedIntegratedReasonableUse = true ∧ followsUrbanPlanning = true ∧ ensuresPublicSafety = true ∧ adequateGroundShelterSpace = true ∧ prioritizesListedInfrastructure = true := by
  simp [xianUndergroundDevelopment, Bool.and_eq_true, and_assoc]
example : xianUndergroundDevelopment true true true true true true = true := by decide
example : xianUndergroundDevelopment true false true true true true = false := by decide
```

</details>

### [西安市城市管理综合行政执法条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863d5025e1041)

索引公布日 2021-01-18，施行日 2021-01-18。

> 第二条　本条例适用于本市的城市管理综合行政执法（以下简称城管执法）工作。

[第 2 条 · 适用地域与执法类型 · 查看 Lean 形式化](西安市城市管理综合行政执法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用地域与执法类型。适用于西安市的城市管理综合行政执法工作 -/
def article2Rule (inCity urbanManagementEnforcement : Bool) : Bool := inCity && urbanManagementEnforcement

theorem article2Criterion (covered : Bool) : article2Rule false covered = false := rfl

example : article2Rule true true = true := by decide
example : article2Rule true false = false := by decide
```

</details>

> 第十一条　已相对集中行使的行政处罚权，原行政管理部门不再行使；仍行使已相对集中的行政处罚权的，作出的行政处罚决定无效。
> 行政管理部门不因行政处罚权的相对集中而改变其他行政管理及监督职责。

[第 11 条 · 原部门的处罚决定无效条件 · 查看 Lean 形式化](西安市城市管理综合行政执法条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 原部门的处罚决定无效条件。原行政管理部门仍行使已经相对集中的处罚权时，其处罚决定无效 -/
def article11Rule (concentrated priorDepartmentExercised : Bool) : Bool := concentrated && priorDepartmentExercised

theorem article11Criterion (exercised : Bool) : article11Rule false exercised = false := rfl

example : article11Rule true true = true := by decide
example : article11Rule true false = false := by decide
```

</details>

> 第二十七条　当事人逾期不履行行政处罚决定的，城管执法部门可依法强制执行或者申请人民法院强制执行。

[第 27 条 · 逾期不履行行政处罚后的执行途径 · 查看 Lean 形式化](西安市城市管理综合行政执法条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 逾期不履行行政处罚后的执行途径。逾期未履行的，城管执法部门可依法自行强制执行或者申请法院执行 -/
def article27Rule (overdueNoncompliance lawfulAgencyEnforcement lawfulCourtApplication : Bool) : Bool :=
  overdueNoncompliance && (lawfulAgencyEnforcement || lawfulCourtApplication)

theorem article27Criterion (agency court : Bool) : article27Rule false agency court = false := rfl

example : article27Rule true false true = true := by decide
example : article27Rule true false false = false := by decide
```

</details>

### [西安市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db)

索引公布日 2025-12-16，施行日 2025-12-16。

> 第七条　鼓励和支持绿化科学技术的研究开发和转化应用，选育、引进适应本市自然条件、节水耐旱及兼顾冬季绿化美化效果的新优植物品种，推广生物防治病虫害技术，增强城市绿化的科学性和观赏性。

[第 7 条 · 绿化科学技术研究开发和转化应用 · 查看 Lean 形式化](西安市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 绿化科学技术研究开发和转化应用。对绿化科学技术的研究开发与转化应用予以鼓励和支持。 -/
inductive TechnologyActivity where
  | researchDevelopment
  | conversionApplication
  | unrelated

def encouragedAndSupported (urbanGreeningTechnology : Bool) (activity : TechnologyActivity) : Bool :=
  urbanGreeningTechnology && match activity with
    | .researchDevelopment | .conversionApplication => true
    | .unrelated => false

theorem greenTechnologyApplicationCovered :
    encouragedAndSupported true .conversionApplication = true := rfl

example : encouragedAndSupported true .researchDevelopment = true := rfl
example : encouragedAndSupported false .conversionApplication = false := rfl
```

</details>

### [西安市城市饮用水源污染防治管理条例](https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970646cb240b)

索引公布日 2024-07-05，施行日 2024-07-05。

> 第六条　城市饮用水地下水源保护区根据水源地所处的位置、水文、地质条件、水体特征、开采方式、污染源的分布和污染物运移特征等进行划定。

[第 6 条 · 城市饮用水地下水源保护区的划定 · 查看 Lean 形式化](西安市城市饮用水源污染防治管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市饮用水地下水源保护区的划定。划定时须考虑条文列举的各项条件，所列因素可以与其他相关因素一并考虑。 -/
def listedFactorsConsidered (location hydrology geology waterBody extraction sourceDistribution pollutantMovement : Bool) : Bool :=
  location && hydrology && geology && waterBody && extraction && sourceDistribution && pollutantMovement

theorem delineationNeedsPollutantMovement (location hydrology geology waterBody extraction sourceDistribution : Bool) :
    listedFactorsConsidered location hydrology geology waterBody extraction sourceDistribution false = false := by
  simp [listedFactorsConsidered]

example : listedFactorsConsidered true true true true true true true = true := by decide
example : listedFactorsConsidered true true false true true true true = false := by decide
```

</details>

### [西安市外商投资企业和私人投资企业工会条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ae6e21a1)

国家库快照版本 4028abcc61277793016127e2ae6e21a1。

> 第十四条　企业工会代表职工与企业签订集体合同，协助职工与企业签订个人劳动合同，并监督劳动合同的执行。

[第 14 条 · 企业工会签约代表协助及监督 · 查看 Lean 形式化](西安市外商投资企业和私人投资企业工会条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业工会签约代表协助及监督。工会代表职工签集体合同，协助签个人合同并监督合同执行 -/
def enterpriseUnionLaborContracts (enterpriseUnion representsEmployeesInCollectiveContract assistsIndividualContract overseesLaborContract : Bool) : Bool :=
  enterpriseUnion && (representsEmployeesInCollectiveContract || assistsIndividualContract || overseesLaborContract)

theorem enterpriseUnionLaborContractsBoundary :
    enterpriseUnionLaborContracts true true true true = true ∧ enterpriseUnionLaborContracts false true true true = false := by decide

example : enterpriseUnionLaborContracts true true true true = true := by decide
example : enterpriseUnionLaborContracts false true true true = false := by decide
```

</details>

> 第十六条　企业工会参与企业有关职工利益制度的制定和修改。

[第 16 条 · 工会对职工利益制度的参与 · 查看 Lean 形式化](西安市外商投资企业和私人投资企业工会条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工会对职工利益制度的参与。企业工会参与与职工利益相关制度制定和修改 -/
def employeeInterestPolicyParticipation (enterpriseUnion affectsEmployeeInterests adoption amendment : Bool) : Bool :=
  enterpriseUnion && affectsEmployeeInterests && (adoption || amendment)

theorem employeeInterestPolicyParticipationBoundary :
    employeeInterestPolicyParticipation true true true true = true ∧ employeeInterestPolicyParticipation true false true true = false := by decide

example : employeeInterestPolicyParticipation true true true true = true := by decide
example : employeeInterestPolicyParticipation true false true true = false := by decide
```

</details>

### [西安市开发区条例](https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fda6f0e4c2395)

索引公布日 2017-05-09，施行日 2017-05-09。

> 第七条　投资者在开发区投资的资产、收益等财产权利以及其他合法权益，受法律、法规和本条例的保护。

[第 7 条 · 开发区投资者合法权益 · 查看 Lean 形式化](西安市开发区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发区投资者合法权益。对开发区投资者的资产、收益等财产权利和其他合法权益适用条文规定的保护。 -/
inductive InvestorInterest where
  | investmentAsset
  | investmentReturn
  | otherPropertyRight
  | otherLawfulInterest
  | outsideListedScope

def protectedInterest (developmentZoneInvestor : Bool) (interest : InvestorInterest) : Bool :=
  developmentZoneInvestor && match interest with
    | .investmentAsset | .investmentReturn | .otherPropertyRight | .otherLawfulInterest => true
    | .outsideListedScope => false

theorem investmentReturnsCovered : protectedInterest true .investmentReturn = true := rfl

example : protectedInterest true .otherLawfulInterest = true := rfl
example : protectedInterest false .investmentAsset = false := rfl
```

</details>

### [西安市改革创新促进条例](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796b75db7dc9)

索引公布日 2017-05-09，施行日 2017-05-09。

> 第十条　公立非营利机构和人民团体在改革创新工作中履行下列职责；
> （一）配合有关主管部门制定改革创新配套方案；
> （二）组织实施与本单位工作有关的改革创新方案，并及时将实施情况反馈有关单位；
> （三）参加有关主管部门组织的改革创新工作的协调机构、议事机构，并承担相关工作；
> （四）研究并及时回复有关单位提出的改革创新方面的意见。

[第 10 条 · 公立非营利机构和人民团体的改革创新职责 · 查看 Lean 形式化](西安市改革创新促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公立非营利机构和人民团体的改革创新职责。对配合制定方案、组织实施与及时反馈、参加协调及议事机构并承担工作、研究与及时回复分别设条件。 -/
def publicOrganizationInnovationDuties
    (cooperates implements timelyFeedback participates undertakes studies timelyReply : Bool) : Bool :=
  cooperates && implements && timelyFeedback && participates && undertakes && studies && timelyReply

theorem innovationDutiesRequireTimelyReply
    (cooperates implements timelyFeedback participates undertakes studies : Bool) :
    publicOrganizationInnovationDuties cooperates implements timelyFeedback participates
      undertakes studies false = false := by
  simp [publicOrganizationInnovationDuties]

example : publicOrganizationInnovationDuties true true true true true true true = true := by decide
example : publicOrganizationInnovationDuties true true false true true true true = false := by decide
```

</details>

> 第十一条　国家机关、开发区管理委员会、公立非营利机构和人民团体的主要负责人为本单位改革创新工作的直接负责人。

[第 11 条 · 本单位改革创新工作的直接负责人 · 查看 Lean 形式化](西安市改革创新促进条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本单位改革创新工作的直接负责人。以单位是否属于条文列举的四类及人员是否为主要负责人为认定条件。 -/
inductive InnovationOrganization where
  | stateOrgan
  | developmentZoneCommittee
  | publicNonprofit
  | peoplesOrganization
  | other

def directlyResponsibleForInnovation (org : InnovationOrganization) (principal : Bool) : Bool :=
  match org with
  | .stateOrgan | .developmentZoneCommittee | .publicNonprofit | .peoplesOrganization => principal
  | .other => false

theorem innovationDirectResponsibilityRequiresPrincipal (org : InnovationOrganization) :
    directlyResponsibleForInnovation org false = false := by
  cases org <;> rfl

example : directlyResponsibleForInnovation .developmentZoneCommittee true = true := by decide
example : directlyResponsibleForInnovation .other true = false := by decide
```

</details>

### [西安市机动车和非道路移动机械排气污染防治条例](https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7)

索引公布日 2024-10-30，施行日 2024-10-30。

> 第十一条　本市机动车和非道路移动机械的污染物排放及其防治执行国家标准、国家和本省有关规定。

[第 11 条 · 排放防治适用国家和省规范 · 查看 Lean 形式化](西安市机动车和非道路移动机械排气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 排放防治适用国家和省规范。市内机动车及非道路移动机械污染物排放防治适用国家标准和国家省有关规定 -/
def emissionsStandardsApply (withinCity motorVehicle nonRoadMobileMachinery emissionOrControl : Bool) : Bool :=
  withinCity && (motorVehicle || nonRoadMobileMachinery) && emissionOrControl

theorem emissionsStandardsApplyBoundary :
    emissionsStandardsApply true true true true = true ∧ emissionsStandardsApply true true true false = false := by decide

example : emissionsStandardsApply true true true true = true := by decide
example : emissionsStandardsApply true true true false = false := by decide
```

</details>

> 第二十四条　公安机关交通管理部门对未达到本市执行的污染物排放标准或者未进行环保信息公开的机动车，不予办理注册登记。
> 公安机关交通管理部门对未经定期排放检验或者经检验不合格的机动车，不予办理转入登记。
> 免予安全技术检验的车辆，不进行排放检验。

[第 24 条 · 机动车注册登记禁限 · 查看 Lean 形式化](西安市机动车和非道路移动机械排气污染防治条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机动车注册登记禁限。未达到本市执行排放标准或未环保信息公开，公安交管部门不办理注册登记 -/
def emissionsNewRegistrationBar (trafficAuthority motorVehicle newRegistration emissionsStandardMet environmentalDisclosure : Bool) : Bool :=
  trafficAuthority && motorVehicle && newRegistration && (!emissionsStandardMet || !environmentalDisclosure)

theorem emissionsNewRegistrationBarBoundary :
    emissionsNewRegistrationBar true true true true false = true ∧ emissionsNewRegistrationBar true true true true true = false := by decide

example : emissionsNewRegistrationBar true true true true false = true := by decide
example : emissionsNewRegistrationBar true true true true true = false := by decide
```

</details>

### [西安市档案管理条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d662aa72c93)

索引公布日 2025-12-16，施行日 2025-12-16。

> 第十三条　各单位及其工作人员在职务活动中形成的属于应当归档的各类文件材料，由文书部门或者业务部门收集齐全，规范整理，定期归档，集中管理。

[第 13 条 · 职务文件材料归档职责 · 查看 Lean 形式化](西安市档案管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职务文件材料归档职责。文书或业务部门齐集和整理应归档职务材料，定期归档并集中管理 -/
def workRecordsArchiving (createdInOfficialWork recordsSubjectToArchiving documentDepartment operationalDepartment completeCollection regularArchiving centralizedCustody : Bool) : Bool :=
  createdInOfficialWork && recordsSubjectToArchiving && (documentDepartment || operationalDepartment) && completeCollection && regularArchiving && centralizedCustody

theorem workRecordsArchivingBoundary :
    workRecordsArchiving true true true true true true true = true ∧ workRecordsArchiving true true true true true true false = false := by decide

example : workRecordsArchiving true true true true true true true = true := by decide
example : workRecordsArchiving true true true true true true false = false := by decide
```

</details>

### [西安市水环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e)

索引公布日 2024-07-05，施行日 2024-07-05。

> 第三十九条　学校、科研院所、企业等单位的实验室、检验室、化验室和医疗机构产生的含有毒有害污染物的废水、含病原体的污水应当按照有关危险废物的规定单独收集，进行安全处置，禁止直接排入城镇排水管网。

[第 39 条 · 特定废水的直接排入管网禁令 · 查看 Lean 形式化](西安市水环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特定废水的直接排入管网禁令。列明单位实验场所和医疗机构产生条示废水，应按危废有关规定收处，禁止直接入城镇管网 -/
def regulatedLaboratoryWastewaterDischargeBan (listedLaboratoryOrMedicalUnit coveredWastewater directDischargeToUrbanDrainageNetwork : Bool) : Bool :=
  listedLaboratoryOrMedicalUnit && coveredWastewater && directDischargeToUrbanDrainageNetwork

theorem regulatedLaboratoryWastewaterDischargeBanBoundary :
    regulatedLaboratoryWastewaterDischargeBan true true true = true ∧ regulatedLaboratoryWastewaterDischargeBan true true false = false := by decide

example : regulatedLaboratoryWastewaterDischargeBan true true true = true := by decide
example : regulatedLaboratoryWastewaterDischargeBan true true false = false := by decide
```

</details>

### [西安市湿地保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d)

索引公布日 2024-07-05，施行日 2024-07-05。

> 第一条　为了加强湿地的保护与管理，维护湿地生态功能和生物多样性，保障生态安全，促进生态文明建设，实现人与自然和谐共生，根据《中华人民共和国湿地保护法》《陕西省湿地保护条例》和有关法律法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的中的加强湿地保护与管理 · 查看 Lean 形式化](西安市湿地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的加强湿地保护与管理。将立法目的中的加强湿地保护与管理表示为布尔判定。 -/
def advancesWetlandPurpose (strengthensProtection : Bool) (strengthensManagement : Bool) : Bool := strengthensProtection || strengthensManagement

theorem advancesWetlandPurpose_of_condition (strengthensProtection : Bool) (strengthensManagement : Bool) (h : strengthensManagement = true) : advancesWetlandPurpose strengthensProtection strengthensManagement = true := by
  simp [advancesWetlandPurpose, h]

example : advancesWetlandPurpose false true = true := by decide
example : advancesWetlandPurpose false false = false := by decide
```

</details>

> 第三条　本条例所称湿地，是指具有显著生态功能的自然或者人工的、常年或者季节性积水地带、水域，但是水田以及用于养殖的人工的水域和滩涂除外。
> 本条例所称湿地资源，是指湿地及依附湿地栖息、繁衍、生存的野生生物资源。

[第 3 条 · 湿地定义中排除水田及养殖用人工水域和滩涂 · 查看 Lean 形式化](西安市湿地保护条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湿地定义中排除水田及养殖用人工水域和滩涂。将湿地定义中排除水田及养殖用人工水域和滩涂表示为布尔判定。 -/
def qualifiesAsWetland (significantEcologicalFunction : Bool) (standingWater : Bool) (paddy : Bool) (artificialAquaculture : Bool) : Bool := significantEcologicalFunction && standingWater && !paddy && !artificialAquaculture

theorem qualifiesAsWetland_requires_significantEcologicalFunction (significantEcologicalFunction : Bool) (standingWater : Bool) (paddy : Bool) (artificialAquaculture : Bool) (h : qualifiesAsWetland significantEcologicalFunction standingWater paddy artificialAquaculture = true) : significantEcologicalFunction = true := by
  simp only [qualifiesAsWetland, Bool.and_eq_true] at h
  grind

example : qualifiesAsWetland true true false false = true := by decide
example : qualifiesAsWetland true true true false = false := by decide
```

</details>

> 第十八条　湿地保护规划确定的禁止开发建设区域内，除水资源保护利用、防洪工程建设维护管理及防洪抢险外，不得从事与湿地保护无关的开发建设活动。
> 湿地保护规划确定的限制开发建设区域内的开发建设活动，应当以保护湿地和生物多样性为主，不得从事其他开发建设活动。

[第 18 条 · 禁建区域内与湿地保护无关开发建设的禁令及例外 · 查看 Lean 形式化](西安市湿地保护条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁建区域内与湿地保护无关开发建设的禁令及例外。将禁建区域内与湿地保护无关开发建设的禁令及例外表示为布尔判定。 -/
def prohibitsUnrelatedDevelopment (prohibitedZone : Bool) (unrelated : Bool) (waterResources : Bool) (floodWorks : Bool) (emergencyFloodResponse : Bool) : Bool := prohibitedZone && unrelated && !(waterResources || floodWorks || emergencyFloodResponse)

theorem prohibitsUnrelatedDevelopment_requires_prohibitedZone (prohibitedZone : Bool) (unrelated : Bool) (waterResources : Bool) (floodWorks : Bool) (emergencyFloodResponse : Bool) (h : prohibitsUnrelatedDevelopment prohibitedZone unrelated waterResources floodWorks emergencyFloodResponse = true) : prohibitedZone = true := by
  simp only [prohibitsUnrelatedDevelopment, Bool.and_eq_true] at h
  grind

example : prohibitsUnrelatedDevelopment true true false false false = true := by decide
example : prohibitsUnrelatedDevelopment true true false false true = false := by decide
```

</details>

> 第二十六条　湿地公园建设应当严格按照湿地公园规划进行，维护湿地区域生物多样性及湿地生态系统结构与功能的完整性，与湿地自然景观相协调，不得破坏、污染湿地。
> 在河道、水库及其他水工程管理范围内建设湿地公园的，应当征得水行政主管部门同意，其工程设施应当符合水资源保护、水源地保护、防洪及排污口设置要求和标准，不得危害堤防安全，影响行洪畅通和水源安全。

[第 26 条 · 在水工程管理范围内建设湿地公园须征得水行政主管部门同意 · 查看 Lean 形式化](西安市湿地保护条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 在水工程管理范围内建设湿地公园须征得水行政主管部门同意。将在水工程管理范围内建设湿地公园须征得水行政主管部门同意表示为布尔判定。 -/
def needsWaterAuthorityConsent (buildsWetlandPark : Bool) (inWaterWorksManagementArea : Bool) : Bool := buildsWetlandPark && inWaterWorksManagementArea

theorem needsWaterAuthorityConsent_requires_buildsWetlandPark (buildsWetlandPark : Bool) (inWaterWorksManagementArea : Bool) (h : needsWaterAuthorityConsent buildsWetlandPark inWaterWorksManagementArea = true) : buildsWetlandPark = true := by
  simp only [needsWaterAuthorityConsent, Bool.and_eq_true] at h
  grind

example : needsWaterAuthorityConsent true true = true := by decide
example : needsWaterAuthorityConsent true false = false := by decide
```

</details>

> 第三十一条　恢复或者建设湿地，应当符合湿地保护的相关标准和技术规范，建设生态保护带、隔离带，加强水土保持。防洪、抗旱、水系治理等涉及湿地的工程应当兼顾湿地生态功能，最大限度地减少对野生生物生息繁衍场所的影响和损害。
> 恢复或者建设湿地，应当种植适宜本地环境生长的湿地植物，根据野生动物活动特点和规律，建设野生动物繁殖、栖息环境。

[第 31 条 · 恢复或建设湿地须符合保护标准及技术规范 · 查看 Lean 形式化](西安市湿地保护条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 恢复或建设湿地须符合保护标准及技术规范。将恢复或建设湿地须符合保护标准及技术规范表示为布尔判定。 -/
def requiresWetlandStandards (restoration : Bool) (construction : Bool) : Bool := restoration || construction

theorem requiresWetlandStandards_of_condition (restoration : Bool) (construction : Bool) (h : construction = true) : requiresWetlandStandards restoration construction = true := by
  simp [requiresWetlandStandards, h]

example : requiresWetlandStandards false true = true := by decide
example : requiresWetlandStandards false false = false := by decide
```

</details>

> 第三十六条　湿地利用应当符合湿地保护规划，与湿地资源的承载能力和环境容量相适应，科学、节约、可持续地利用湿地资源，不得破坏野生生物的生存环境、改变湿地生态系统的基本功能、超出资源的再生能力或者给野生生物物种造成永久性损害。

[第 36 条 · 湿地利用须符合湿地保护规划并与承载能力和环境容量相适应 · 查看 Lean 形式化](西安市湿地保护条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湿地利用须符合湿地保护规划并与承载能力和环境容量相适应。将湿地利用须符合湿地保护规划并与承载能力和环境容量相适应表示为布尔判定。 -/
def meetsWetlandUsePlanningCriteria (matchesPlan : Bool) (withinResourceCapacity : Bool) (withinEnvironmentCapacity : Bool) : Bool := matchesPlan && withinResourceCapacity && withinEnvironmentCapacity

theorem meetsWetlandUsePlanningCriteria_requires_matchesPlan (matchesPlan : Bool) (withinResourceCapacity : Bool) (withinEnvironmentCapacity : Bool) (h : meetsWetlandUsePlanningCriteria matchesPlan withinResourceCapacity withinEnvironmentCapacity = true) : matchesPlan = true := by
  simp only [meetsWetlandUsePlanningCriteria, Bool.and_eq_true] at h
  grind

example : meetsWetlandUsePlanningCriteria true true true = true := by decide
example : meetsWetlandUsePlanningCriteria true true false = false := by decide
```

</details>

### [西安市灞河重点区域风貌管控条例](https://flk.npc.gov.cn/detail?id=ff808181927f0931019448dbf4f4086c)

索引公布日 2024-10-30，施行日 2024-10-30。

> 第十条　灞河重点区域内的滨水岸线突出文化、自然、休闲功能，以公园绿地为主，形成开放舒适的滨水绿色廊道。

[第 10 条 · 灞河滨水岸线的规划功能 · 查看 Lean 形式化](西安市灞河重点区域风貌管控条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 灞河滨水岸线的规划功能。重点区岸线突出文化自然和休闲，以公园绿地为主形成开放绿色廊道 -/
def baRiverWaterfrontPlanning (waterfrontInKeyArea culturalNaturalRecreationalFunctions parkGreenSpacePrimary openGreenCorridor : Bool) : Bool :=
  waterfrontInKeyArea && culturalNaturalRecreationalFunctions && parkGreenSpacePrimary && openGreenCorridor

theorem baRiverWaterfrontPlanningBoundary :
    baRiverWaterfrontPlanning true true true true = true ∧ baRiverWaterfrontPlanning true true true false = false := by decide

example : baRiverWaterfrontPlanning true true true true = true := by decide
example : baRiverWaterfrontPlanning true true true false = false := by decide
```

</details>

> 第二十二条　违反本条例的行为，资源规划主管部门、城管部门及相关部门依照《中华人民共和国城乡规划法》等有关法律法规的规定处罚。

[第 22 条 · 违法处罚的主管部门及法源 · 查看 Lean 形式化](西安市灞河重点区域风貌管控条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法处罚的主管部门及法源。违反条例由资源规划、城管等有权部门依相关法律法规处罚 -/
def waterfrontPenaltyAuthority (violationOfRegulation competentDepartment statutoryPenaltyAuthority : Bool) : Bool :=
  violationOfRegulation && competentDepartment && statutoryPenaltyAuthority

theorem waterfrontPenaltyAuthorityBoundary :
    waterfrontPenaltyAuthority true true true = true ∧ waterfrontPenaltyAuthority true true false = false := by decide

example : waterfrontPenaltyAuthority true true true = true := by decide
example : waterfrontPenaltyAuthority true true false = false := by decide
```

</details>

### [西安市燃气管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c)

索引公布日 2024-10-30，施行日 2024-10-30。

> 第三十二条　管道燃气经营企业对其供气范围内的市政燃气设施、建筑区划内业主专有部分以外的燃气设施，承担运行、维护、抢修和更新改造的责任。

[第 32 条 · 供气并管理市政和共有管道设施 · 查看 Lean 形式化](西安市燃气管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供气并管理市政和共有管道设施。燃气企业对供气范围市政设施和建筑区划业主专有部分之外设施承担法定运行维护更新职责 -/
def gasNetworkOperatorDuty (pipedGasOperator withinSupplyArea municipalGasFacility buildingAreaFacility exclusiveOwnerPart : Bool) : Bool :=
  pipedGasOperator && withinSupplyArea && (municipalGasFacility || (buildingAreaFacility && !exclusiveOwnerPart))

theorem gasNetworkOperatorDutyBoundary :
    gasNetworkOperatorDuty true true true true true = true ∧ gasNetworkOperatorDuty true true false true true = false := by decide

example : gasNetworkOperatorDuty true true true true true = true := by decide
example : gasNetworkOperatorDuty true true false true true = false := by decide
```

</details>

### [西安市特种行业治安管理条例](https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e4347f0c87f4e)

索引公布日 2025-12-16，施行日 2025-12-16。

> 第七条　任何单位和个人发现违反特种行业治安管理规定的行为，有权向公安机关举报，公安机关接到举报后应当及时处理。

[第 7 条 · 举报权及公安机关处理义务 · 查看 Lean 形式化](西安市特种行业治安管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报权及公安机关处理义务。单位和个人发现违反规定的行为可以向公安机关举报，公安机关收到举报后负有及时处理义务。 -/
inductive Reporter where
  | unit
  | individual

def reportingRight (reporter : Reporter) (discoveredViolation : Bool) : Bool :=
  match reporter with
  | .unit | .individual => discoveredViolation

def timelyHandlingRequired (receivedReport : Bool) : Prop :=
  receivedReport = true

theorem individualReportAndHandlingDuty :
    reportingRight .individual true = true ∧ timelyHandlingRequired true :=
  ⟨rfl, rfl⟩

example : reportingRight .unit true = true := rfl
example : ¬ timelyHandlingRequired false := by simp [timelyHandlingRequired]
```

</details>

> 第二十一条　典当业经营者收当、续当、赎当实行查验登记和保管制度，如实登记承接物品的名称、数量、规格等信息，并实时向公安机关特种行业治安管理信息系统传输。
> 典当业经营者不得收当国家明令禁止流通的财物。

[第 21 条 · 典当经营中的登记管理与收当限制 · 查看 Lean 形式化](西安市特种行业治安管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 典当经营中的登记管理与收当限制。典当经营者在收当、续当、赎当时须落实查验登记和保管制度，并如实记录物品信息。国家明令禁止流通的财物不得收当。 -/
inductive PawnActivity where
  | intake
  | renewal
  | redemption
  | other

def verificationRecordAndCustodyRequired (pawnOperator : Bool) (activity : PawnActivity) : Bool :=
  pawnOperator && match activity with
    | .intake | .renewal | .redemption => true
    | .other => false

def intakeProhibited (pawnOperator circulationExpresslyProhibited : Bool) : Bool :=
  pawnOperator && circulationExpresslyProhibited

theorem intakeDutiesAndCirculationBan :
    verificationRecordAndCustodyRequired true .intake = true ∧ intakeProhibited true true = true :=
  ⟨rfl, rfl⟩

example : verificationRecordAndCustodyRequired true .renewal = true := rfl
example : verificationRecordAndCustodyRequired true .other = false := rfl
example : intakeProhibited true false = false := rfl
```

</details>

> 第二十九条　公安机关开展治安检查和查办案件，应当避免干扰经营者正常经营活动，依法保护个人隐私、商业信誉和商业秘密。

[第 29 条 · 公安机关检查及查办案件中的经营与权益保护 · 查看 Lean 形式化](西安市特种行业治安管理条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公安机关检查及查办案件中的经营与权益保护。公安机关开展治安检查和查办案件时，应避免干扰正常经营活动，并依法保护个人隐私、商业信誉和商业秘密。 -/
inductive PoliceActivity where
  | publicOrderInspection
  | caseHandling
  | other

def operatorProtectionsRequired (publicSecurityOrgan : Bool) (activity : PoliceActivity) : Bool :=
  publicSecurityOrgan && match activity with
    | .publicOrderInspection | .caseHandling => true
    | .other => false

theorem caseHandlingTriggersProtections :
    operatorProtectionsRequired true .caseHandling = true := rfl

example : operatorProtectionsRequired true .publicOrderInspection = true := rfl
example : operatorProtectionsRequired true .other = false := rfl
```

</details>

### [西安市献血条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760194e49b188531a3)

索引公布日 2025-01-07，施行日 2025-03-01。

> 第一条　为了保证医疗临床用血需要和安全，推动无偿献血事业发展，发扬人道主义精神，弘扬社会主义核心价值观，根据《中华人民共和国献血法》《陕西省实施〈中华人民共和国献血法〉办法》等有关法律法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的中的推动无偿献血和发扬人道主义精神 · 查看 Lean 形式化](西安市献血条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的推动无偿献血和发扬人道主义精神。将立法目的中的推动无偿献血和发扬人道主义精神表示为布尔判定。 -/
def advancesVoluntaryDonationPurpose (promotesVoluntaryDonation : Bool) (promotesHumanitarianism : Bool) : Bool := promotesVoluntaryDonation || promotesHumanitarianism

theorem advancesVoluntaryDonationPurpose_of_condition (promotesVoluntaryDonation : Bool) (promotesHumanitarianism : Bool) (h : promotesVoluntaryDonation = true) : advancesVoluntaryDonationPurpose promotesVoluntaryDonation promotesHumanitarianism = true := by
  simp [advancesVoluntaryDonationPurpose, h]

example : advancesVoluntaryDonationPurpose true false = true := by decide
example : advancesVoluntaryDonationPurpose false false = false := by decide
```

</details>

> 第五条　卫生健康行政部门是献血工作的行政主管部门，负责监督管理献血工作。
> 资源规划、财政、人社、城管、公安、交通、教育、文化旅游、民政、数据等有关部门，应当按照各自职责做好献血相关工作。

[第 5 条 · 卫生健康行政部门负责监督管理献血工作 · 查看 Lean 形式化](西安市献血条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 卫生健康行政部门负责监督管理献血工作。将卫生健康行政部门负责监督管理献血工作表示为布尔判定。 -/
def overseesDonationAdministration (isHealthAuthority : Bool) (donationAdministration : Bool) : Bool := isHealthAuthority && donationAdministration

theorem overseesDonationAdministration_requires_isHealthAuthority (isHealthAuthority : Bool) (donationAdministration : Bool) (h : overseesDonationAdministration isHealthAuthority donationAdministration = true) : isHealthAuthority = true := by
  simp only [overseesDonationAdministration, Bool.and_eq_true] at h
  grind

example : overseesDonationAdministration true true = true := by decide
example : overseesDonationAdministration false true = false := by decide
```

</details>

> 第十三条　血站是依法设立的采集、提供临床用血的公益性机构，应当遵守法律、法规、规章及有关规定，并做好下列工作：
> （一）按照规定的标准和技术规范采血、供血，保证血液质量；
> （二）为献血者提供安全、卫生、便利的条件，并依法保护献血者个人信息；
> （三）向社会公布采血、用血信息和血液库存预警信息；
> （四）为单位、社区组织的献血活动提供服务。

[第 13 条 · 血站依法保护献血者个人信息 · 查看 Lean 形式化](西安市献血条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 血站依法保护献血者个人信息。将血站依法保护献血者个人信息表示为布尔判定。 -/
def hasDonorPrivacyDuty (isBloodStation : Bool) (holdsDonorInformation : Bool) : Bool := isBloodStation && holdsDonorInformation

theorem hasDonorPrivacyDuty_requires_isBloodStation (isBloodStation : Bool) (holdsDonorInformation : Bool) (h : hasDonorPrivacyDuty isBloodStation holdsDonorInformation = true) : isBloodStation = true := by
  simp only [hasDonorPrivacyDuty, Bool.and_eq_true] at h
  grind

example : hasDonorPrivacyDuty true true = true := by decide
example : hasDonorPrivacyDuty false true = false := by decide
```

</details>

> 第十八条　在本市献血者自献血之日起，五年内临床用血的，按照献血量五倍免费用血；五年后临床用血的，按照献血量等量免费用血；献血累计一千毫升以上者，本人终身无限量免费用血。
> 献血者的配偶、父母、子女、兄弟姐妹、祖父母、外祖父母、孙子女、外孙子女五年内临床用血的，按照献血量等量免费用血；献血量累计一千毫升以上的，终身合计按照献血量等量免费用血。
> 除临床急救用血外，前两款所列人员在同等条件下，医疗机构应当优先保障其合计按照献血量等量用血。

[第 18 条 · 在本市献血者本人累计献血达到一千毫升时的终身待遇资格 · 查看 Lean 形式化](西安市献血条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 在本市献血者本人累计献血达到一千毫升时的终身待遇资格。将在本市献血者本人累计献血达到一千毫升时的终身待遇资格表示为布尔判定。 -/
def qualifiesForLifetimeBenefit (donatedLocally : Bool) (atLeastOneThousand : Bool) : Bool := donatedLocally && atLeastOneThousand

theorem qualifiesForLifetimeBenefit_requires_donatedLocally (donatedLocally : Bool) (atLeastOneThousand : Bool) (h : qualifiesForLifetimeBenefit donatedLocally atLeastOneThousand = true) : donatedLocally = true := by
  simp only [qualifiesForLifetimeBenefit, Bool.and_eq_true] at h
  grind

example : qualifiesForLifetimeBenefit true true = true := by decide
example : qualifiesForLifetimeBenefit true false = false := by decide
```

</details>

> 第十九条　献血者及其配偶、父母、子女、兄弟姐妹、祖父母、外祖父母、孙子女、外孙子女在本市临床用血后，凭《无偿献血证》、本人合法有效的身份证明、与献血者有家庭成员关系的有效证明，在具备条件的用血医疗机构直接核销用血费用；无法直接核销或者在本市以外用血的，凭以上证明和医疗机构出具的用血单据等，到颁发《无偿献血证》的采供血机构核销用血费用。

[第 19 条 · 无法直接核销或在市外用血时到发证机构办理核销 · 查看 Lean 形式化](西安市献血条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无法直接核销或在市外用血时到发证机构办理核销。将无法直接核销或在市外用血时到发证机构办理核销表示为布尔判定。 -/
def usesIssuingAgencyRoute (cannotSettleDirectly : Bool) (usedOutsideCity : Bool) : Bool := cannotSettleDirectly || usedOutsideCity

theorem usesIssuingAgencyRoute_of_condition (cannotSettleDirectly : Bool) (usedOutsideCity : Bool) (h : usedOutsideCity = true) : usesIssuingAgencyRoute cannotSettleDirectly usedOutsideCity = true := by
  simp [usesIssuingAgencyRoute, h]

example : usesIssuingAgencyRoute false true = true := by decide
example : usesIssuingAgencyRoute false false = false := by decide
```

</details>

> 第二十三条　违反本条例第十四条第三款、第十五条第二款规定，占用或者拆除献血屋（点）、阻止流动采血车在指定地点停靠、干扰和妨碍流动采血车正常工作，构成违反治安管理行为的，依法给予治安管理处罚。

[第 23 条 · 占用献血屋构成违反治安管理行为时依法给予治安管理处罚 · 查看 Lean 形式化](西安市献血条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 占用献血屋构成违反治安管理行为时依法给予治安管理处罚。将占用献血屋构成违反治安管理行为时依法给予治安管理处罚表示为布尔判定。 -/
def triggersPublicOrderPenalty (occupiesStation : Bool) (contraryToReferencedProvision : Bool) (publicOrderViolation : Bool) : Bool := occupiesStation && contraryToReferencedProvision && publicOrderViolation

theorem triggersPublicOrderPenalty_requires_occupiesStation (occupiesStation : Bool) (contraryToReferencedProvision : Bool) (publicOrderViolation : Bool) (h : triggersPublicOrderPenalty occupiesStation contraryToReferencedProvision publicOrderViolation = true) : occupiesStation = true := by
  simp only [triggersPublicOrderPenalty, Bool.and_eq_true] at h
  grind

example : triggersPublicOrderPenalty true true true = true := by decide
example : triggersPublicOrderPenalty true true false = false := by decide
```

</details>

> 第二十五条　违反本条例规定的其他行为，由卫生健康行政部门及其他相关部门依照《中华人民共和国献血法》《陕西省实施〈中华人民共和国献血法〉办法》及有关法律、法规的规定予以处罚。

[第 25 条 · 条例所列其他违法行为适用依法处罚的兜底规定 · 查看 Lean 形式化](西安市献血条例.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例所列其他违法行为适用依法处罚的兜底规定。将条例所列其他违法行为适用依法处罚的兜底规定表示为布尔判定。 -/
def usesResidualPenaltyProvision (violatesOrdinance : Bool) (otherViolation : Bool) : Bool := violatesOrdinance && otherViolation

theorem usesResidualPenaltyProvision_requires_violatesOrdinance (violatesOrdinance : Bool) (otherViolation : Bool) (h : usesResidualPenaltyProvision violatesOrdinance otherViolation = true) : violatesOrdinance = true := by
  simp only [usesResidualPenaltyProvision, Bool.and_eq_true] at h
  grind

example : usesResidualPenaltyProvision true true = true := by decide
example : usesResidualPenaltyProvision true false = false := by decide
```

</details>

> 第二十七条　香港和澳门特别行政区居民、台湾地区居民、华侨和外籍人员凭有效身份证件在本市献血的，本人及其配偶、父母、子女、兄弟姐妹、祖父母、外祖父母、孙子女、外孙子女在本市医疗机构临床用血，参照本条例享受优待。

[第 27 条 · 条文所列人员持有效证件在本市献血且本人在本市医疗机构用血时参照享受优待 · 查看 Lean 形式化](西安市献血条例.lean#L114)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列人员持有效证件在本市献血且本人在本市医疗机构用血时参照享受优待。将条文所列人员持有效证件在本市献血且本人在本市医疗机构用血时参照享受优待表示为布尔判定。 -/
def qualifiesForReferencedDonorBenefit (listedResident : Bool) (validId : Bool) (localDonation : Bool) (localHospitalUse : Bool) : Bool := listedResident && validId && localDonation && localHospitalUse

theorem qualifiesForReferencedDonorBenefit_requires_listedResident (listedResident : Bool) (validId : Bool) (localDonation : Bool) (localHospitalUse : Bool) (h : qualifiesForReferencedDonorBenefit listedResident validId localDonation localHospitalUse = true) : listedResident = true := by
  simp only [qualifiesForReferencedDonorBenefit, Bool.and_eq_true] at h
  grind

example : qualifiesForReferencedDonorBenefit true true true true = true := by decide
example : qualifiesForReferencedDonorBenefit true false true true = false := by decide
```

</details>

### [西安市社会急救医疗条例](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79a312d05b0d)

索引公布日 2017-05-09，施行日 2017-05-09。

> 第一条　为发展社会急救医疗事业，规范社会急救医疗秩序，及时有效抢救急、危、重伤病员，根据有关法律、法规规定，结合本市实际，制定本条例。

[第 1 条 · 立法目的中的事业发展与秩序规范 · 查看 Lean 形式化](西安市社会急救医疗条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的事业发展与秩序规范。将立法目的中的事业发展与秩序规范表示为布尔判定。 -/
def advancesEmergencyServicePurpose (developsService : Bool) (regulatesService : Bool) : Bool := developsService || regulatesService

theorem advancesEmergencyServicePurpose_of_condition (developsService : Bool) (regulatesService : Bool) (h : regulatesService = true) : advancesEmergencyServicePurpose developsService regulatesService = true := by
  simp [advancesEmergencyServicePurpose, h]

example : advancesEmergencyServicePurpose false true = true := by decide
example : advancesEmergencyServicePurpose false false = false := by decide
```

</details>

> 第二条　本条例所称社会急救医疗，是指对急、危、重伤病员在事发现场和转送途中的院前紧急医疗救护。

[第 2 条 · 院前紧急医疗救护的事发现场或转送途中这一阶段 · 查看 Lean 形式化](西安市社会急救医疗条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 院前紧急医疗救护的事发现场或转送途中这一阶段。将院前紧急医疗救护的事发现场或转送途中这一阶段表示为布尔判定。 -/
def isPrehospitalServiceStage (atIncidentScene : Bool) (duringTransport : Bool) : Bool := atIncidentScene || duringTransport

theorem isPrehospitalServiceStage_of_condition (atIncidentScene : Bool) (duringTransport : Bool) (h : duringTransport = true) : isPrehospitalServiceStage atIncidentScene duringTransport = true := by
  simp [isPrehospitalServiceStage, h]

example : isPrehospitalServiceStage false true = true := by decide
example : isPrehospitalServiceStage false false = false := by decide
```

</details>

> 第三条　本市行政区域内的社会急救医疗活动适用本条例。

[第 3 条 · 条例适用于本市行政区域内的社会急救医疗活动 · 查看 Lean 形式化](西安市社会急救医疗条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例适用于本市行政区域内的社会急救医疗活动。将条例适用于本市行政区域内的社会急救医疗活动表示为布尔判定。 -/
def ordinanceApplies (inCity : Bool) (emergencyMedicalService : Bool) : Bool := inCity && emergencyMedicalService

theorem ordinanceApplies_requires_inCity (inCity : Bool) (emergencyMedicalService : Bool) (h : ordinanceApplies inCity emergencyMedicalService = true) : inCity = true := by
  simp only [ordinanceApplies, Bool.and_eq_true] at h
  grind

example : ordinanceApplies true true = true := by decide
example : ordinanceApplies false true = false := by decide
```

</details>

> 第四条　社会急救医疗遵循统一调度指挥，坚持就急、就地、就近医疗救护和尊重伤病员意愿的原则。

[第 4 条 · 统一调度指挥和尊重伤病员意愿的原则 · 查看 Lean 形式化](西安市社会急救医疗条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 统一调度指挥和尊重伤病员意愿的原则。将统一调度指挥和尊重伤病员意愿的原则表示为布尔判定。 -/
def followsSelectedEmergencyPrinciples (unifiedDispatch : Bool) (respectsPatientWishes : Bool) : Bool := unifiedDispatch && respectsPatientWishes

theorem followsSelectedEmergencyPrinciples_requires_unifiedDispatch (unifiedDispatch : Bool) (respectsPatientWishes : Bool) (h : followsSelectedEmergencyPrinciples unifiedDispatch respectsPatientWishes = true) : unifiedDispatch = true := by
  simp only [followsSelectedEmergencyPrinciples, Bool.and_eq_true] at h
  grind

example : followsSelectedEmergencyPrinciples true true = true := by decide
example : followsSelectedEmergencyPrinciples true false = false := by decide
```

</details>

> 第七条　西安市社会急救医疗网络包括：
> （一）西安市急救指挥中心；
> （二）西安急救中心；
> （三）急救站；
> （四）其他专业性、群众性救助组织；
> （五）接诊医疗机构。

[第 7 条 · 急救指挥中心急救中心或急救站属于网络组成部分 · 查看 Lean 形式化](西安市社会急救医疗条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 急救指挥中心急救中心或急救站属于网络组成部分。将急救指挥中心急救中心或急救站属于网络组成部分表示为布尔判定。 -/
def includedCoordinationInstitution (commandCenter : Bool) (emergencyCenter : Bool) (emergencyStation : Bool) : Bool := commandCenter || emergencyCenter || emergencyStation

theorem includedCoordinationInstitution_of_condition (commandCenter : Bool) (emergencyCenter : Bool) (emergencyStation : Bool) (h : emergencyStation = true) : includedCoordinationInstitution commandCenter emergencyCenter emergencyStation = true := by
  simp [includedCoordinationInstitution, h]

example : includedCoordinationInstitution false false true = true := by decide
example : includedCoordinationInstitution false false false = false := by decide
```

</details>

> 第八条　西安市急救指挥中心是市人民政府设置的急救指挥机构，负责对重大灾害性、突发性事件救助的统一指挥。

[第 8 条 · 指挥中心统一指挥重大灾害性或突发性事件救助 · 查看 Lean 形式化](西安市社会急救医疗条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 指挥中心统一指挥重大灾害性或突发性事件救助。将指挥中心统一指挥重大灾害性或突发性事件救助表示为布尔判定。 -/
def coveredByUnifiedCommand (majorDisaster : Bool) (majorSuddenIncident : Bool) : Bool := majorDisaster || majorSuddenIncident

theorem coveredByUnifiedCommand_of_condition (majorDisaster : Bool) (majorSuddenIncident : Bool) (h : majorSuddenIncident = true) : coveredByUnifiedCommand majorDisaster majorSuddenIncident = true := by
  simp [coveredByUnifiedCommand, h]

example : coveredByUnifiedCommand false true = true := by decide
example : coveredByUnifiedCommand false false = false := by decide
```

</details>

> 第九条　西安急救中心是市卫生计生行政部门设置的院前急救医疗专业机构，负责对各急救站的统一调度和业务管理。

[第 9 条 · 西安急救中心对急救站统一调度并作业务管理 · 查看 Lean 形式化](西安市社会急救医疗条例.lean#L96)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 西安急救中心对急救站统一调度并作业务管理。将西安急救中心对急救站统一调度并作业务管理表示为布尔判定。 -/
def isStationManagementFunction (unifiedDispatch : Bool) (operationalManagement : Bool) : Bool := unifiedDispatch || operationalManagement

theorem isStationManagementFunction_of_condition (unifiedDispatch : Bool) (operationalManagement : Bool) (h : operationalManagement = true) : isStationManagementFunction unifiedDispatch operationalManagement = true := by
  simp [isStationManagementFunction, h]

example : isStationManagementFunction false true = true := by decide
example : isStationManagementFunction false false = false := by decide
```

</details>

> 第十二条　接诊医疗机构是经卫生计生行政部门确认的医院，负责接收由急救中心转送的急、危、重伤病员。

[第 12 条 · 接诊医疗机构须经卫生计生行政部门确认 · 查看 Lean 形式化](西安市社会急救医疗条例.lean#L109)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 接诊医疗机构须经卫生计生行政部门确认。将接诊医疗机构须经卫生计生行政部门确认表示为布尔判定。 -/
def isConfirmedReceivingHospital (hospital : Bool) (authorityConfirmed : Bool) : Bool := hospital && authorityConfirmed

theorem isConfirmedReceivingHospital_requires_hospital (hospital : Bool) (authorityConfirmed : Bool) (h : isConfirmedReceivingHospital hospital authorityConfirmed = true) : hospital = true := by
  simp only [isConfirmedReceivingHospital, Bool.and_eq_true] at h
  grind

example : isConfirmedReceivingHospital true true = true := by decide
example : isConfirmedReceivingHospital true false = false := by decide
```

</details>

> 第十四条　急救人员到达现场后应当按急救医疗规范要求及时实施救护，需要转送接诊医院治疗的，应向伤病员或其亲属说明情况，并征得伤病员或其亲属的同意。伤病员不能表达意愿，其亲属又不在事发现场的，由急救人员直接转送接诊医院治疗。

[第 14 条 · 需要转送时通常说明情况并征得伤病员或亲属同意 · 查看 Lean 形式化](西安市社会急救医疗条例.lean#L123)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 需要转送时通常说明情况并征得伤病员或亲属同意。将需要转送时通常说明情况并征得伤病员或亲属同意表示为布尔判定。 -/
def requiresTransferConsentProcedure (needsTransfer : Bool) (patientCanExpress : Bool) (relativePresent : Bool) : Bool := needsTransfer && (patientCanExpress || relativePresent)

theorem requiresTransferConsentProcedure_requires_needsTransfer (needsTransfer : Bool) (patientCanExpress : Bool) (relativePresent : Bool) (h : requiresTransferConsentProcedure needsTransfer patientCanExpress relativePresent = true) : needsTransfer = true := by
  simp only [requiresTransferConsentProcedure, Bool.and_eq_true] at h
  grind

example : requiresTransferConsentProcedure true false true = true := by decide
example : requiresTransferConsentProcedure true false false = false := by decide
```

</details>

> 第十六条　任何人发现需要急救的伤病员，有义务立即拨打"120"专线电话，向急救中心呼救。医务人员发现急、危、重伤病员，有义务予以急救。

[第 16 条 · 发现需要急救者时立即向急救中心电话呼救的义务 · 查看 Lean 形式化](西安市社会急救医疗条例.lean#L137)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发现需要急救者时立即向急救中心电话呼救的义务。将发现需要急救者时立即向急救中心电话呼救的义务表示为布尔判定。 -/
def requiresImmediateCall (foundPatient : Bool) (needsEmergencyHelp : Bool) : Bool := foundPatient && needsEmergencyHelp

theorem requiresImmediateCall_requires_foundPatient (foundPatient : Bool) (needsEmergencyHelp : Bool) (h : requiresImmediateCall foundPatient needsEmergencyHelp = true) : foundPatient = true := by
  simp only [requiresImmediateCall, Bool.and_eq_true] at h
  grind

example : requiresImmediateCall true true = true := by decide
example : requiresImmediateCall true false = false := by decide
```

</details>

> 第十八条　急救站应当严格按照物价部门核定的标准收取急救医疗费用。

[第 18 条 · 急救站收费遵循物价部门核定标准 · 查看 Lean 形式化](西安市社会急救医疗条例.lean#L151)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 急救站收费遵循物价部门核定标准。将急救站收费遵循物价部门核定标准表示为布尔判定。 -/
def usesApprovedFeeStandard (emergencyStation : Bool) (approvedRate : Bool) : Bool := emergencyStation && approvedRate

theorem usesApprovedFeeStandard_requires_emergencyStation (emergencyStation : Bool) (approvedRate : Bool) (h : usesApprovedFeeStandard emergencyStation approvedRate = true) : emergencyStation = true := by
  simp only [usesApprovedFeeStandard, Bool.and_eq_true] at h
  grind

example : usesApprovedFeeStandard true true = true := by decide
example : usesApprovedFeeStandard true false = false := by decide
```

</details>

> 第二十条　急救中心、急救站应当符合下列条件：
> （一）按照规定配备具有执业资格的医师和护士；
> （二）按规定配置急救医疗药品、器械、设备，并及时保养、维修和更新；
> （三）按规定和需求配备救护车。救护车应当设置符合要求的通讯设备、急救设施，安装、使用统一的灯具、警报器和急救医疗标记；
> （四）建立健全有关制度。急救中心应当按规定配备急救指挥车。

[第 20 条 · 急救中心或急救站须建立健全有关制度 · 查看 Lean 形式化](西安市社会急救医疗条例.lean#L165)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 急救中心或急救站须建立健全有关制度。将急救中心或急救站须建立健全有关制度表示为布尔判定。 -/
def requiresInstitutionalRules (emergencyCenter : Bool) (emergencyStation : Bool) : Bool := emergencyCenter || emergencyStation

theorem requiresInstitutionalRules_of_condition (emergencyCenter : Bool) (emergencyStation : Bool) (h : emergencyStation = true) : requiresInstitutionalRules emergencyCenter emergencyStation = true := by
  simp [requiresInstitutionalRules, h]

example : requiresInstitutionalRules false true = true := by decide
example : requiresInstitutionalRules false false = false := by decide
```

</details>

> 第二十一条　有关部门应当按规定为社会急救医疗工作提供以下保障：
> （一）电信部门应当保障"120"通信网络畅通，并及时向急救中心提供所需的信息、资料和技术服务；
> （二）公安交通管理部门应当对执行急救任务的救护车辆优先放行，在确保安全的情况下允许通过禁行路段；
> （三）公路交通管理部门应当对执行急救任务的救护车辆免收过路、过桥费。

[第 21 条 · 执行急救任务的救护车辆免收过路过桥费 · 查看 Lean 形式化](西安市社会急救医疗条例.lean#L182)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 执行急救任务的救护车辆免收过路过桥费。将执行急救任务的救护车辆免收过路过桥费表示为布尔判定。 -/
def exemptFromRoadBridgeTolls (ambulance : Bool) (onEmergencyAssignment : Bool) : Bool := ambulance && onEmergencyAssignment

theorem exemptFromRoadBridgeTolls_requires_ambulance (ambulance : Bool) (onEmergencyAssignment : Bool) (h : exemptFromRoadBridgeTolls ambulance onEmergencyAssignment = true) : ambulance = true := by
  simp only [exemptFromRoadBridgeTolls, Bool.and_eq_true] at h
  grind

example : exemptFromRoadBridgeTolls true true = true := by decide
example : exemptFromRoadBridgeTolls true false = false := by decide
```

</details>

> 第二十五条　对在社会急救医疗工作中成绩显著的单位、个人，市、区、县卫生计生行政部门应当给予表彰、奖励。

[第 25 条 · 在社会急救医疗工作中成绩显著的单位或个人应获表彰奖励 · 查看 Lean 形式化](西安市社会急救医疗条例.lean#L199)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 在社会急救医疗工作中成绩显著的单位或个人应获表彰奖励。将在社会急救医疗工作中成绩显著的单位或个人应获表彰奖励表示为布尔判定。 -/
def qualifiesForRecognition (unit : Bool) (individual : Bool) (outstandingService : Bool) : Bool := (unit || individual) && outstandingService

theorem qualifiesForRecognition_requires_outstandingService (unit : Bool) (individual : Bool) (outstandingService : Bool) (h : qualifiesForRecognition unit individual outstandingService = true) : outstandingService = true := by
  simp only [qualifiesForRecognition, Bool.and_eq_true] at h
  grind

example : qualifiesForRecognition false true true = true := by decide
example : qualifiesForRecognition true false false = false := by decide
```

</details>

> 第二十六条　急救中心、急救站违反本条例规定，有下列行为之一的，由市或者区、县卫生计生行政部门责令限期改正；逾期不改正的，由其所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员给予行政处分：
> （一）不执行二十四小时应诊制的；
> （二）5分钟内未派出救护人员和救护车的；
> （三）未按规定配置、保养、维修社会急救医疗器械、设备的；
> （四）未按规定做好急救医疗资料的登记、汇总、统计、保管和上报工作的。

[第 26 条 · 急救中心或急救站被责令限期改正且逾期未改正时触发处分程序 · 查看 Lean 形式化](西安市社会急救医疗条例.lean#L213)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 急救中心或急救站被责令限期改正且逾期未改正时触发处分程序。将急救中心或急救站被责令限期改正且逾期未改正时触发处分程序表示为布尔判定。 -/
def triggersOverdueCorrectionDiscipline (correctionOrdered : Bool) (overdue : Bool) (stillUncorrected : Bool) : Bool := correctionOrdered && overdue && stillUncorrected

theorem triggersOverdueCorrectionDiscipline_requires_correctionOrdered (correctionOrdered : Bool) (overdue : Bool) (stillUncorrected : Bool) (h : triggersOverdueCorrectionDiscipline correctionOrdered overdue stillUncorrected = true) : correctionOrdered = true := by
  simp only [triggersOverdueCorrectionDiscipline, Bool.and_eq_true] at h
  grind

example : triggersOverdueCorrectionDiscipline true true true = true := by decide
example : triggersOverdueCorrectionDiscipline true true false = false := by decide
```

</details>

### [西安市科技创新促进条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9)

索引公布日 2025-08-18，施行日 2026-01-01。

> 第十四条　支持在本市建设国家实验室、全国重点实验室、省级实验室，根据产业创新发展需求，统筹建设市级实验室体系，建立和完善高效、协同、开放的实验室体系。

[第 14 条 · 实验室体系的建设支持 · 查看 Lean 形式化](西安市科技创新促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 实验室体系的建设支持。支持各级列举实验室，依产业创新需求统筹建设市级实验室体系 -/
def xianResearchInstitutionSupport (withinXian nationalLaboratory keyNationalLaboratory provincialLaboratory municipalNetwork industryNeedsConsidered : Bool) : Bool :=
  withinXian && (nationalLaboratory || keyNationalLaboratory || provincialLaboratory || (municipalNetwork && industryNeedsConsidered))

theorem xianResearchInstitutionSupportBoundary :
    xianResearchInstitutionSupport true true true true true true = true ∧ xianResearchInstitutionSupport false true true true true true = false := by decide

example : xianResearchInstitutionSupport true true true true true true = true := by decide
example : xianResearchInstitutionSupport false true true true true true = false := by decide
```

</details>

### [西安市秦岭生态环境保护条例](https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281)

索引公布日 2024-07-05，施行日 2024-07-05。

> 第十三条　秦岭范围内的国家公园，自然保护区，风景名胜区、地质公园、森林公园、湿地公园等自然公园，水产种质资源保护区、野生植物原生境保护区（点）、野生动物重要栖息地以及饮用水水源保护区、植物园、动物园、水利风景区、国有林场、文物保护单位等的管理机构，按照其职责做好管理范围内的生态环境保护工作。

[第 13 条 · 秦岭各类保护管理机构的责任 · 查看 Lean 形式化](西安市秦岭生态环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 秦岭各类保护管理机构的责任。秦岭范围内保护区等所列管理机构在职责和管理范围内承担生态环境保护 -/
def qinlingProtectedSiteStewardship (qinlingArea listedManagementBody withinManagedScope dutyInMandate : Bool) : Bool :=
  qinlingArea && listedManagementBody && withinManagedScope && dutyInMandate

theorem qinlingProtectedSiteStewardshipBoundary :
    qinlingProtectedSiteStewardship true true true true = true ∧ qinlingProtectedSiteStewardship true true true false = false := by decide

example : qinlingProtectedSiteStewardship true true true true = true := by decide
example : qinlingProtectedSiteStewardship true true true false = false := by decide
```

</details>

### [西安市统计管理条例](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79affda20685)

索引公布日 2017-05-09，施行日 2017-05-09。

> 第七条　市、区、县人民政府所属部门的统计机构或统计负责人，负责本部门及所属单位统计工作的组织、协调、管理、监督，统计业务受同级人民政府统计机构指导。

[第 7 条 · 部门统计机构或统计负责人在本部门及所属单位的统计职责 · 查看 Lean 形式化](西安市统计管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 部门统计机构或统计负责人在本部门及所属单位的统计职责。将条文所列职责作为各自独立的条件。指导条件指同级人民政府统计机构进行统计业务指导。 -/
def statisticalDutiesArt7 (organized coordinated managed supervised guided : Bool) : Bool :=
  organized && coordinated && managed && supervised && guided

theorem statisticalDutiesArt7_requiresOrganization (organized coordinated managed supervised guided : Bool)
    (h : statisticalDutiesArt7 organized coordinated managed supervised guided = true) : organized = true := by
  cases organized <;> simp [statisticalDutiesArt7] at h ⊢

example : statisticalDutiesArt7 true true true true true = true := by decide
example : statisticalDutiesArt7 true true true true false = false := by decide
```

</details>

> 第八条　高新技术产业、经济等各类开发区的统计机构或专职统计员负责组织、领导、协调本开发区内的统计工作。

[第 8 条 · 开发区统计机构或专职统计员在本开发区内的统计职责 · 查看 Lean 形式化](西安市统计管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发区统计机构或专职统计员在本开发区内的统计职责。将条文所列职责作为各自独立的条件。 -/
def statisticalDutiesArt8 (organized led coordinated : Bool) : Bool :=
  organized && led && coordinated

theorem statisticalDutiesArt8_requiresOrganization (organized led coordinated : Bool)
    (h : statisticalDutiesArt8 organized led coordinated = true) : organized = true := by
  cases organized <;> simp [statisticalDutiesArt8] at h ⊢

example : statisticalDutiesArt8 true true true = true := by decide
example : statisticalDutiesArt8 true false true = false := by decide
```

</details>

> 第九条　镇人民政府和街道办事处的统计工作站（办）或专职统计员负责组织、领导、协调、管理本镇和街道办事处的统计工作。

[第 9 条 · 镇、街道统计工作站（办）或专职统计员在本镇或街道办事处的统计职责 · 查看 Lean 形式化](西安市统计管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 镇、街道统计工作站（办）或专职统计员在本镇或街道办事处的统计职责。将条文所列职责作为各自独立的条件。 -/
def statisticalDutiesArt9 (organized led coordinated managed : Bool) : Bool :=
  organized && led && coordinated && managed

theorem statisticalDutiesArt9_requiresOrganization (organized led coordinated managed : Bool)
    (h : statisticalDutiesArt9 organized led coordinated managed = true) : organized = true := by
  cases organized <;> simp [statisticalDutiesArt9] at h ⊢

example : statisticalDutiesArt9 true true true true = true := by decide
example : statisticalDutiesArt9 true true true false = false := by decide
```

</details>

> 第十条　企业事业组织的统计机构或统计负责人，负责本单位统计工作的组织、协调、管理、监督。

[第 10 条 · 企业事业组织统计机构或统计负责人在本单位的统计职责 · 查看 Lean 形式化](西安市统计管理条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业事业组织统计机构或统计负责人在本单位的统计职责。将条文所列职责作为各自独立的条件。 -/
def statisticalDutiesArt10 (organized coordinated managed supervised : Bool) : Bool :=
  organized && coordinated && managed && supervised

theorem statisticalDutiesArt10_requiresOrganization (organized coordinated managed supervised : Bool)
    (h : statisticalDutiesArt10 organized coordinated managed supervised = true) : organized = true := by
  cases organized <;> simp [statisticalDutiesArt10] at h ⊢

example : statisticalDutiesArt10 true true true true = true := by decide
example : statisticalDutiesArt10 true true false true = false := by decide
```

</details>

### [西安市蔬菜基地管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ca43766b58)

索引公布日 2024-10-30，施行日 2024-10-30。

> 第九条　蔬菜基地分为两级：生产条件好、产量高、经城市总体规划和土地利用总体规划划定的长期保留的菜田，为一级蔬菜基地；生产条件较好、产量较高、经城市总体规划和土地利用总体规划划定的在规划期内严格控制征占的菜田，为二级蔬菜基地。

[第 9 条 · 蔬菜基地分级 · 查看 Lean 形式化](西安市蔬菜基地管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 蔬菜基地分级。以条文规定的生产条件、产量、两项总体规划的划定及保留或征占控制状态判定各级条件。 -/
def firstGradeVegetableBase
    (goodConditions highYield cityPlan landPlan longTermRetention : Bool) : Bool :=
  goodConditions && highYield && cityPlan && landPlan && longTermRetention

def secondGradeVegetableBase
    (fairlyGoodConditions fairlyHighYield cityPlan landPlan strictOccupationControl : Bool) : Bool :=
  fairlyGoodConditions && fairlyHighYield && cityPlan && landPlan && strictOccupationControl

theorem vegetableBaseRequiresBothPlans (cityPlan landPlan : Bool)
    (h : (cityPlan && landPlan) = false) :
    firstGradeVegetableBase true true cityPlan landPlan true = false ∧
      secondGradeVegetableBase true true cityPlan landPlan true = false := by
  cases cityPlan <;> cases landPlan <;> simp_all [firstGradeVegetableBase, secondGradeVegetableBase]

example : firstGradeVegetableBase true true true true true = true := by decide
example : firstGradeVegetableBase true true true true false = false := by decide
example : secondGradeVegetableBase true true true true true = true := by decide
example : secondGradeVegetableBase true true false true true = false := by decide
```

</details>

### [西安市销售燃放烟花爆竹安全管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284916dd081a)

国家库快照版本 4028abcc612777930161284916dd081a。

> 第一条　为加强销售、燃放烟花爆竹的安全管理，保障国家、集体财产和公民人身、财产安全，减少环境污染，维护社会秩序，根据国务院《烟花爆竹安全管理条例》及有关法律法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的中的安全保障 · 查看 Lean 形式化](西安市销售燃放烟花爆竹安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的安全保障。保障国家、集体财产以及公民人身和财产安全 -/
def article1Rule (publicAssets collectiveAssets personalSafety privateAssets : Bool) : Bool :=
  publicAssets && collectiveAssets && personalSafety && privateAssets

theorem article1Criterion (state collective property : Bool) : article1Rule state collective false property = false := by cases state <;> cases collective <;> cases property <;> decide

example : article1Rule true true true true = true := by decide
example : article1Rule true true false true = false := by decide
```

</details>

> 第四条　本市行政区域内的国家机关、学校、幼儿园、医院、疗养院、影剧院、博物馆、图书馆、商场、机场、车站、文物保护单位、风景名胜区、林地、贮木场、仓库、加油站、煤气站、液化气站、天然气站等重点消防单位的场地及周边安全距离以内区域，为禁止销售、燃放烟花爆竹的区域。
> 前款以外的新城、碑林、莲湖、雁塔、灞桥、未央、长安等
> 行政区内的城市建成区，为限制销售、燃放烟花爆竹的区域。
> 阎良区、临潼区及市辖县限制销售、燃放烟花爆竹的区域，由区县人民政府划定并公告。

[第 4 条 · 限制区域划定和公告 · 查看 Lean 形式化](西安市销售燃放烟花爆竹安全管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限制区域划定和公告。阎良、临潼及市辖县的限制区域由区县人民政府划定并公告 -/
def article4Rule (designatedByGovernment announced : Bool) : Bool :=
  designatedByGovernment && announced

theorem article4Criterion (designated : Bool) : article4Rule designated false = false := by cases designated <;> decide

example : article4Rule true true = true := by decide
example : article4Rule true false = false := by decide
```

</details>

> 第五条　禁止销售、燃放烟花爆竹的区域，任何单位和个人不得销售、燃放烟花爆竹。

[第 5 条 · 禁止区域的销售禁令 · 查看 Lean 形式化](西安市销售燃放烟花爆竹安全管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止区域的销售禁令。已认定为禁止区域内不得销售 -/
def article5Rule (prohibitedArea sale : Bool) : Bool :=
  prohibitedArea && sale

theorem article5Criterion : article5Rule true true = true := rfl

example : article5Rule true true = true := by decide
example : article5Rule false true = false := by decide
```

</details>

> 第六条　烟花爆竹销售的时间为农历除夕前十日至农历正月十五期间，其他时间禁止销售。
> 限制销售、燃放烟花爆竹的区域，农历除夕至农历正月十五期间可以燃放烟花爆竹，其他时间禁止燃放。

[第 6 条 · 销售期间 · 查看 Lean 形式化](西安市销售燃放烟花爆竹安全管理条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 销售期间。以除夕前十日为销售窗口起点，以正月十五为终点，两个边界均含 -/
def article6Rule (atOrAfterStart atOrBeforeEnd : Bool) : Bool :=
  atOrAfterStart && atOrBeforeEnd

theorem article6Criterion (start : Bool) : article6Rule start false = false := by cases start <;> decide

example : article6Rule true true = true := by decide
example : article6Rule true false = false := by decide
```

</details>

> 第七条　燃放烟花爆竹，不得向行人、车辆、建筑物、构筑物和人群密集场所投掷，不得影响交通秩序。
> 禁止在居住区的楼道、阳台燃放烟花爆竹。

[第 7 条 · 交通秩序 · 查看 Lean 形式化](西安市销售燃放烟花爆竹安全管理条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交通秩序。燃放不得影响交通秩序 -/
def article7Rule (discharge trafficDisruption : Bool) : Bool :=
  discharge && trafficDisruption

theorem article7Criterion (discharge : Bool) : article7Rule discharge false = false := by cases discharge <;> decide

example : article7Rule true true = true := by decide
example : article7Rule true false = false := by decide
```

</details>

> 第八条　举行焰火晚会以及其他大型焰火燃放活动的，主办单位应当向公安机关提出申请，领取《焰火燃放许可证》，并按照许可证规定的时间、地点、环境、活动性质、规模以及燃放烟花爆竹的种类、规格、数量、燃放安全规程和经许可的燃放作业方案进行。

[第 8 条 · 大型活动申请与领证 · 查看 Lean 形式化](西安市销售燃放烟花爆竹安全管理条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大型活动申请与领证。大型焰火活动主办单位向公安机关申请并领取许可证 -/
def article8Rule (appliedToPolice permitReceived : Bool) : Bool :=
  appliedToPolice && permitReceived

theorem article8Criterion (applied : Bool) : article8Rule applied false = false := by cases applied <;> decide

example : article8Rule true true = true := by decide
example : article8Rule true false = false := by decide
```

</details>

> 第九条　烟花爆竹由市供销合作联社实行统一归口经营。烟花爆竹批发业务由市供销合作联社所属的日杂公司统一经营。

[第 9 条 · 统一经营主体 · 查看 Lean 形式化](西安市销售燃放烟花爆竹安全管理条例.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 统一经营主体。归口经营由市供销合作联社承担，批发由其所属日杂公司承担 -/
def article9Rule (federationAdministers affiliatedCompanyWholesales : Bool) : Bool :=
  federationAdministers && affiliatedCompanyWholesales

theorem article9Criterion (administers : Bool) : article9Rule administers false = false := by cases administers <;> decide

example : article9Rule true true = true := by decide
example : article9Rule true false = false := by decide
```

</details>

> 第十条　从事烟花爆竹零售经营者的经营布点，由市安全生产监督管理部门会同市供销合作联社、市公安机关和市工商行政
> 管理部门按有关规定统一布设。
> 从事烟花爆竹零售的经营者，应当取得市安全生产监督管理部门核发的烟花爆竹经营许可证，并持烟花爆竹经营许可证到工商行政管理部门办理登记手续后，方可从事烟花爆竹经营活动。

[第 10 条 · 零售许可与登记 · 查看 Lean 形式化](西安市销售燃放烟花爆竹安全管理条例.lean#L107)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 零售许可与登记。零售经营以取得市安全生产监督管理部门核发的许可证并持证完成工商登记为前提 -/
def article10Rule (licensed registeredWithPermit : Bool) : Bool :=
  licensed && registeredWithPermit

theorem article10Criterion (licensed : Bool) : article10Rule licensed false = false := by cases licensed <;> decide

example : article10Rule true true = true := by decide
example : article10Rule true false = false := by decide
```

</details>

> 第十一条　本市允许销售、燃放烟花爆竹的品种，由市公安机关会同市供销合作联社按照国家有关规定确定。各种灵敏度高、危险性较大的品种禁止销售、燃放。

[第 11 条 · 准许品种的确定程序 · 查看 Lean 形式化](西安市销售燃放烟花爆竹安全管理条例.lean#L122)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 准许品种的确定程序。市公安机关会同市供销合作联社依国家有关规定确定准许品种 -/
def article11Rule (policeDetermination federationParticipation nationalRulesObserved : Bool) : Bool :=
  policeDetermination && federationParticipation && nationalRulesObserved

theorem article11Criterion (police rules : Bool) : article11Rule police false rules = false := by cases police <;> cases rules <;> decide

example : article11Rule true true true = true := by decide
example : article11Rule true false true = false := by decide
```

</details>

> 第十二条　生产、储存、采购、运输烟花爆竹应当遵守国务院《烟花爆竹安全管理条例》的规定。

[第 12 条 · 转介适用范围 · 查看 Lean 形式化](西安市销售燃放烟花爆竹安全管理条例.lean#L135)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 转介适用范围。生产、储存、采购、运输四类活动适用国务院条例的规定 -/
def article12Rule (production storage procurement transport : Bool) : Bool :=
  production || storage || procurement || transport

theorem article12Criterion (production storage transport : Bool) : article12Rule production storage true transport = true := by cases production <;> cases storage <;> cases transport <;> decide

example : article12Rule false false true false = true := by decide
example : article12Rule false false false false = false := by decide
```

</details>

> 第十八条　安全生产监督、公安等有关行政管理部门受理举报后，有关工作人员未尽职责查处的，对直接负责的主管人员和其他直接责任人员给予行政处分。

[第 18 条 · 受理举报后的行政处分 · 查看 Lean 形式化](西安市销售燃放烟花爆竹安全管理条例.lean#L148)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 受理举报后的行政处分。受理后未尽查处职责时，对直接负责主管人员和其他直接责任人员给予处分 -/
def article18Rule (complaintAccepted neglectedInvestigation directlyResponsible : Bool) : Bool :=
  complaintAccepted && neglectedInvestigation && directlyResponsible

theorem article18Criterion (accepted neglected : Bool) : article18Rule accepted neglected false = false := by cases accepted <;> cases neglected <;> decide

example : article18Rule true true true = true := by decide
example : article18Rule true true false = false := by decide
```

</details>

> 第十九条　当事人对行政处罚决定不服的，可依法申请行政复议或者提起行政诉讼。

[第 19 条 · 行政处罚救济 · 查看 Lean 形式化](西安市销售燃放烟花爆竹安全管理条例.lean#L161)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚救济。对行政处罚决定不服，可依法申请复议或提起行政诉讼 -/
def article19Rule (contestsPenalty lawfulReview lawfulLitigation : Bool) : Bool :=
  contestsPenalty && (lawfulReview || lawfulLitigation)

theorem article19Criterion (review litigation : Bool) : article19Rule false review litigation = false := rfl

example : article19Rule true false true = true := by decide
example : article19Rule true false false = false := by decide
```

</details>

### [西安市集中供热条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8)

索引公布日 2021-01-18，施行日 2021-01-18。

> 第十六条　城市基础设施配套费中的集中供热管网建设资金，专项用于集中供热管网的建设。

[第 16 条 · 集中供热管网专项资金用途 · 查看 Lean 形式化](西安市集中供热条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集中供热管网专项资金用途。城市基础设施配套费中管网建设资金专用于集中供热管网建设 -/
def heatingNetworkEarmarkedFunds (earmarkedHeatingFunds fromUrbanSupportingFee spentOnCentralHeatingNetworkConstruction : Bool) : Bool :=
  earmarkedHeatingFunds && fromUrbanSupportingFee && spentOnCentralHeatingNetworkConstruction

theorem heatingNetworkEarmarkedFundsBoundary :
    heatingNetworkEarmarkedFunds true true true = true ∧ heatingNetworkEarmarkedFunds true true false = false := by decide

example : heatingNetworkEarmarkedFunds true true true = true := by decide
example : heatingNetworkEarmarkedFunds true true false = false := by decide
```

</details>

> 第五十五条　供热企业和供热设施管理单位根据安全生产需要，对其负责的供热设施组织安全评价。

[第 55 条 · 供热主体组织安全评价 · 查看 Lean 形式化](西安市集中供热条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供热主体组织安全评价。供热企业或设施管理单位按安全生产需要组织自己负责设施的安全评价 -/
def heatingSafetyAssessmentDuty (heatingEnterprise facilityManager withinManagedHeatingFacilities safetyProductionNeed : Bool) : Bool :=
  (heatingEnterprise || facilityManager) && withinManagedHeatingFacilities && safetyProductionNeed

theorem heatingSafetyAssessmentDutyBoundary :
    heatingSafetyAssessmentDuty true true true true = true ∧ heatingSafetyAssessmentDuty true true true false = false := by decide

example : heatingSafetyAssessmentDuty true true true true = true := by decide
example : heatingSafetyAssessmentDuty true true true false = false := by decide
```

</details>

### [西安市预防和制止家庭暴力条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba1772b49)

国家库快照版本 4028abcc61277793016127eba1772b49。

> 第一条　为了加强和规范预防和制止家庭暴力工作，保护家庭成员的合法权益，建立平等、和睦的家庭关系，促进社会和谐、文明进步，根据有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 家庭关系的立法目的 · 查看 Lean 形式化](西安市预防和制止家庭暴力条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 家庭关系的立法目的。以建立平等、和睦的家庭关系为目的之一 -/
def article1Rule (equal harmonious : Bool) : Bool :=
  equal && harmonious

theorem article1Criterion (equal : Bool) : article1Rule equal false = false := by cases equal <;> decide

example : article1Rule true true = true := by decide
example : article1Rule true false = false := by decide
```

</details>

> 第三条　本条例所称的家庭暴力，是指行为人以殴打、捆绑、残害、强行限制人身自由或者其他手段，给其家庭成员的身体、精神等方面造成一定伤害后果的行为。
> 本条例所称的预防和制止家庭暴力，是指为防止家庭暴力行为的发生所进行的活动。

[第 3 条 · 家庭暴力的伤害结果条件 · 查看 Lean 形式化](西安市预防和制止家庭暴力条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 家庭暴力的伤害结果条件。行为给其家庭成员造成一定身体或精神等伤害是定义所需的结果 -/
def article3Rule (familyMember physicalHarm mentalHarm otherHarm : Bool) : Bool :=
  familyMember && (physicalHarm || mentalHarm || otherHarm)

theorem article3Criterion (physical mental other : Bool) : article3Rule false physical mental other = false := rfl

example : article3Rule true false true false = true := by decide
example : article3Rule false true true true = false := by decide
```

</details>

> 第七条　预防和制止家庭暴力是全社会的共同责任。
> 任何组织和个人都有劝阻、制止或者向有关部门控告和举报家庭暴力行为的权利和义务。

[第 7 条 · 组织及个人的权利义务所涵盖的行为 · 查看 Lean 形式化](西安市预防和制止家庭暴力条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组织及个人的权利义务所涵盖的行为。共同责任涵盖劝阻、制止或向有关部门控告和举报 -/
def article7Rule (dissuasion intervention complaint report : Bool) : Bool :=
  dissuasion || intervention || complaint || report

theorem article7Criterion (intervention complaint report : Bool) : article7Rule true intervention complaint report = true := rfl

example : article7Rule false false false true = true := by decide
example : article7Rule false false false false = false := by decide
```

</details>

> 第十三条　医疗机构对家庭暴力受害人应当及时治疗，做好诊疗记录，出具诊断证明。

[第 13 条 · 医疗机构的书面记录义务 · 查看 Lean 形式化](西安市预防和制止家庭暴力条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 医疗机构的书面记录义务。对受害人做好诊疗记录并出具诊断证明 -/
def article13Rule (recordsKept certificateIssued : Bool) : Bool :=
  recordsKept && certificateIssued

theorem article13Criterion (recorded : Bool) : article13Rule recorded false = false := by cases recorded <;> decide

example : article13Rule true true = true := by decide
example : article13Rule true false = false := by decide
```

</details>

> 第十四条　中小学、幼儿园应当为遭受家庭暴力的未成年人提供帮助和保护，必要时向公安机关报案。

[第 14 条 · 学校和幼儿园报案 · 查看 Lean 形式化](西安市预防和制止家庭暴力条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校和幼儿园报案。未成年受害人在有必要时由中小学或幼儿园向公安机关报案 -/
def article14Rule (schoolOrKindergarten minorVictim reportingNecessary : Bool) : Bool :=
  schoolOrKindergarten && minorVictim && reportingNecessary

theorem article14Criterion (school minor : Bool) : article14Rule school minor false = false := by cases school <;> cases minor <;> decide

example : article14Rule true true true = true := by decide
example : article14Rule true true false = false := by decide
```

</details>

> 第十八条　各级司法行政部门、法律援助机构应当为经济困难无力诉讼的家庭暴力受害人，提供法律服务和法律援助。

[第 18 条 · 法律服务和法律援助对象 · 查看 Lean 形式化](西安市预防和制止家庭暴力条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法律服务和法律援助对象。受害人经济困难且无力诉讼的，由司法行政部门、法律援助机构提供服务和援助 -/
def article18Rule (victim financialHardship unableToLitigate : Bool) : Bool :=
  victim && financialHardship && unableToLitigate

theorem article18Criterion (victim unable : Bool) : article18Rule victim false unable = false := by cases victim <;> cases unable <;> decide

example : article18Rule true true true = true := by decide
example : article18Rule true false true = false := by decide
```

</details>

> 第二十条　家庭暴力施暴人所在单位接到受害人投诉后，应当对施暴人进行批评教育，责令改正，并视情节轻重给予相应处理。

[第 20 条 · 施暴人单位收到投诉后的固定措施 · 查看 Lean 形式化](西安市预防和制止家庭暴力条例.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施暴人单位收到投诉后的固定措施。受到害人投诉后，单位必须批评教育并责令改正 -/
def article20Rule (criticismAndEducation correctionOrdered : Bool) : Bool :=
  criticismAndEducation && correctionOrdered

theorem article20Criterion (educated : Bool) : article20Rule educated false = false := by cases educated <;> decide

example : article20Rule true true = true := by decide
example : article20Rule true false = false := by decide
```

</details>

> 第二十一条　社区居民委员会、村民委员会和家庭暴力施暴人所在单位，对家庭暴力受害人提出的请求，不及时处理，又不向有关部门反映的，对直接责任人给予批评教育，责令改正。

[第 21 条 · 对直接责任人员的处理条件 · 查看 Lean 形式化](西安市预防和制止家庭暴力条例.lean#L104)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 对直接责任人员的处理条件。规定单位对受害人请求既未及时处理也未上报时，直接责任人受到批评教育并被责令改正 -/
def article21Rule (coveredEntity victimRequest timelyHandling reported directlyResponsible : Bool) : Bool :=
  coveredEntity && victimRequest && !timelyHandling && !reported && directlyResponsible

theorem article21Criterion (responsible : Bool) : article21Rule true true false true responsible = false := rfl

example : article21Rule true true false false true = true := by decide
example : article21Rule true true false true true = false := by decide
```

</details>

> 第二十二条　有法定职责制止和处理家庭暴力行为的机关和组织，接到举报、报案和控告后，不及时制止和处理，导致矛盾激化，造成严重后果的，依法追究有关责任人的法律责任。

[第 22 条 · 有关责任人的法律责任条件 · 查看 Lean 形式化](西安市预防和制止家庭暴力条例.lean#L117)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关责任人的法律责任条件。有职责机关组织收到举报、报案或控告后未及时履职，导致矛盾激化并造成严重后果时依法追责 -/
def article22Rule (statutoryDuty receivedNotice untimelyResponse escalated seriousConsequence : Bool) : Bool :=
  statutoryDuty && receivedNotice && untimelyResponse && escalated && seriousConsequence

theorem article22Criterion : article22Rule true true true true false = false := rfl

example : article22Rule true true true true true = true := by decide
example : article22Rule true true true true false = false := by decide
```

</details>

### [西安市黑河引水系统保护条例](https://flk.npc.gov.cn/detail?id=ff8081819150415e019193468c0a42d6)

索引公布日 2024-07-05，施行日 2024-07-05。

> 第十二条　水库大坝保护区域内，禁止从事爆破、打井、采石、采矿、挖砂、取土、修建墓地等危害大坝安全的活动。

[第 12 条 · 大坝保护区的危害活动禁令 · 查看 Lean 形式化](西安市黑河引水系统保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大坝保护区的危害活动禁令。水库大坝保护区域内禁止危害大坝安全的活动 -/
def damProtectedZoneHazardProhibited (insideDamProtectionArea activityThreatensDamSafety : Bool) : Bool :=
  insideDamProtectionArea && activityThreatensDamSafety

theorem damProtectedZoneHazardProhibitedBoundary :
    damProtectedZoneHazardProhibited true true = true ∧ damProtectedZoneHazardProhibited true false = false := by decide

example : damProtectedZoneHazardProhibited true true = true := by decide
example : damProtectedZoneHazardProhibited true false = false := by decide
```

</details>

### [西安市知识产权保护和促进条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec90118c71ce)

索引公布日 2026-10-19。

> 第三十一条　本条例自2026年12月1日起施行。

[第 31 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [西安历史文化名城保护条例](原文/西安历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612) | 82 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [4](西安历史文化名城保护条例.lean#L11) · [第 5 条 · 鼓励事项](条文补录1501.lean#L12) · [第 6 条 · 直接负责事项](条文补录801.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L207) · [第 8 条 · 义务](行为规范001.lean#L211) · [第 9 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 10 条 · 鼓励事项](条文补录1501.lean#L26) · [第 11 条 · 鼓励事项](条文补录1501.lean#L40) · [第 12 条 · 层级履行核对](条文补录4701.lean#L13) · [第 13 条 · 并列措施记录核对](条文补录11101.lean#L12) · [第 14 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 15 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 16 条 · 义务](行为规范001.lean#L215) · [第 17 条 · 清单义务适用](条文补录2001.lean#L13) · [第 18 条 · 清单义务适用](条文补录2001.lean#L27) · [第 19 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 20 条 · 清单义务适用](条文补录2001.lean#L41) · [第 21 条 · 义务](行为规范001.lean#L219) · [第 22 条 · 义务](行为规范001.lean#L223) · [第 23 条 · 期限余量](数值规则.lean#L11) · [第 24 条 · 禁止](行为规范001.lean#L227) · [第 25 条 · 条件许可行为](条文补录901.lean#L12) · [第 26 条 · 分项义务](条文补录301.lean#L14) · [第 27 条 · 分项义务](条文补录301.lean#L38) · [第 28 条 · 规划方案核对](条文补录1401.lean#L13) · [第 29 条 · 依规办理核对](条文补录3801.lean#L12) · [第 30 条 · 组织活动](条文补录1701.lean#L12) · [第 31 条 · 分句条件义务](条文补录601.lean#L14) · [第 32 条 · 清单义务适用](条文补录2001.lean#L55) · [第 33 条 · 清单义务适用](条文补录2001.lean#L69) · [第 34 条 · 清单义务适用](条文补录2001.lean#L83) · [第 35 条 · 清单义务适用](条文补录2001.lean#L97) · [第 36 条 · 条件义务](条文补录401.lean#L15) · [第 37 条 · 数量上限](条文补录101.lean#L13) · [第 38 条 · 数量上限](条文补录101.lean#L29) · [第 39 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 41 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 42 条 · 义务](行为规范001.lean#L231) · [第 43 条 · 义务](行为规范001.lean#L235) · [第 44 条 · 义务](行为规范001.lean#L239) · [第 45 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L11) · [第 46 条 · 条件义务](条文补录401.lean#L28) · [第 47 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 48 条 · 义务和义务分句分别核对](条文补录10301.lean#L12) · [第 49 条 · 首项核对明列禁止](条文补录17501.lean#L12) · [第 50 条 · 规划方案核对](条文补录1401.lean#L26) · [第 51 条 · 分项义务](条文补录301.lean#L56) · [52](西安历史文化名城保护条例.lean#L26) · [第 53 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 54 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [第 55 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [第 56 条 · 会同办理](条文补录1201.lean#L13) · [第 57 条 · 义务](行为规范001.lean#L243) · [第 58 条 · 加强工作](条文补录1701.lean#L25) · [第 59 条 · 普遍禁止](条文补录701.lean#L14) · [第 60 条 · 义务](行为规范001.lean#L247) · [第 61 条 · 义务](行为规范001.lean#L251) · [第 62 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 63 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 64 条 · 加强工作](条文补录1701.lean#L38) · [第 65 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 66 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 67 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 68 条 · 支持事项](条文补录1501.lean#L68) · [第 69 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 70 条 · 主体许可行为](条文补录901.lean#L25) · [第 71 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 72 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 73 条 · 鼓励事项](条文补录1501.lean#L82) · [第 74 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 75 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 76 条 · 罚款区间](条文补录001.lean#L14) · [第 77 条 · 罚款区间](条文补录001.lean#L28) · [第 78 条 · 相邻行为分别核对可选行为与义务](条文补录17701.lean#L12) · [第 79 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 80 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 81 条 · 授权范围和办理记录](条文补录10901.lean#L12) · [第 82 条 · 何时开始施行](条文补录001.lean#L41) |
| [西安城墙保护条例](原文/西安城墙保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601956014ec65531b) | 31 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 4 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L258) · [9](西安城墙保护条例.lean#L11) · [第 10 条 · 禁止行为](条文补录001.lean#L54) · [11](西安城墙保护条例.lean#L35) · [第 12 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 13 条 · 办理程度核对](条文补录2501.lean#L26) · [第 14 条 · 义务](行为规范001.lean#L262) · [第 15 条 · 义务](行为规范001.lean#L266) · [第 16 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 17 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 18 条 · 禁止](行为规范001.lean#L270) · [第 19 条 · 义务](行为规范001.lean#L274) · [第 20 条 · 义务](行为规范001.lean#L278) · [第 21 条 · 义务](行为规范001.lean#L282) · [第 22 条 · 义务](行为规范001.lean#L286) · [第 23 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 24 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 25 条 · 罚款区间](条文补录001.lean#L75) · [第 26 条 · 罚款区间](数值规则.lean#L26) · [第 27 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 28 条 · 阶段义务](条文补录501.lean#L41) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 30 条 · 参照依据与可比性记录](条文补录13501.lean#L10) · [第 31 条 · 何时开始施行](条文补录14201.lean#L14) |
| [西安市不可移动文物保护条例](原文/西安市不可移动文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65) | 56 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [4](西安市不可移动文物保护条例.lean#L11) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 6 条 · 办理程度核对](条文补录2501.lean#L39) · [第 7 条 · 义务](行为规范001.lean#L293) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 9 条 · 制定编制主体](条文补录2201.lean#L12) · [第 10 条 · 分类列举的正向归入](条文补录21201.lean#L12) · [第 11 条 · 并列义务](条文补录401.lean#L41) · [第 12 条 · 及时办理](条文补录1201.lean#L39) · [第 13 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 14 条 · 条件义务](条文补录401.lean#L54) · [15](西安市不可移动文物保护条例.lean#L33) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 17 条 · 会同办理许可核对](条文补录4401.lean#L12) · [第 18 条 · 事前履责分支核对](条文补录3701.lean#L12) · [第 19 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 20 条 · 健全或完善事项](条文补录1601.lean#L12) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 22 条 · 义务](行为规范001.lean#L297) · [第 23 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 24 条 · 登记备案要求](条文补录2401.lean#L11) · [第 25 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 26 条 · 工作日数余量](条文补录001.lean#L92) · [第 27 条 · 擅自行为限制](条文补录1301.lean#L39) · [第 28 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L9) · [第 29 条 · 条件义务](条文补录401.lean#L67) · [第 30 条 · 阶段义务](条文补录501.lean#L54) · [第 31 条 · 义务](行为规范001.lean#L301) · [第 32 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 33 条 · 前件和对应事项之事后办理](条文补录19501.lean#L8) · [第 34 条 · 组织实施主体](条文补录2201.lean#L25) · [第 35 条 · 工作日数余量](条文补录001.lean#L105) · [第 36 条 · 日数余量](条文补录001.lean#L120) · [第 37 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 38 条 · 分句条件义务](条文补录601.lean#L40) · [第 39 条 · 条件义务](条文补录401.lean#L80) · [第 40 条 · 义务](行为规范001.lean#L305) · [第 41 条 · 明示前提的承办核对](条文补录10601.lean#L29) · [第 42 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 43 条 · 备案报送与收件事实](条文补录11601.lean#L13) · [第 44 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 45 条 · 并列行为核对](条文补录2301.lean#L12) · [第 46 条 · 条件义务](条文补录401.lean#L93) · [第 47 条 · 许可条件与依据](条文补录2101.lean#L25) · [第 48 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 50 条 · 罚款区间](数值规则.lean#L39) · [第 51 条 · 罚款区间](条文补录001.lean#L134) · [第 52 条 · 罚款区间](条文补录001.lean#L147) · [第 53 条 · 有外部责任规定时转引](条文补录10501.lean#L50) · [第 54 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 55 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 56 条 · 何时开始施行](条文补录14201.lean#L28) |
| [西安市中小学生人身伤害事故预防与处理条例](原文/西安市中小学生人身伤害事故预防与处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf3943a55) | 40 | [1](西安市中小学生人身伤害事故预防与处理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L77) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [4](西安市中小学生人身伤害事故预防与处理条例.lean#L24) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 7 条 · 并列行为核对](条文补录2301.lean#L26) · [第 8 条 · 并列四项任务](条文补录1101.lean#L13) · [第 9 条 · 职责分工事项](条文补录801.lean#L26) · [第 10 条 · 分项义务](条文补录301.lean#L93) · [11](西安市中小学生人身伤害事故预防与处理条例.lean#L39) · [12](西安市中小学生人身伤害事故预防与处理条例.lean#L53) · [第 13 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [15](西安市中小学生人身伤害事故预防与处理条例.lean#L67) · [第 16 条 · 任一情形](条文补录001.lean#L160) · [第 17 条 · 任一情形](条文补录001.lean#L185) · [第 18 条 · 任一情形](条文补录001.lean#L203) · [第 19 条 · 任一情形](条文补录001.lean#L221) · [第 20 条 · 及时办理](条文补录1201.lean#L52) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 22 条 · 分句条件义务](条文补录601.lean#L66) · [第 23 条 · 逐项可选行为核对](条文补录7901.lean#L30) · [第 24 条 · 日数余量](条文补录001.lean#L239) · [第 25 条 · 报告报送要求](条文补录2401.lean#L24) · [第 26 条 · 阶段禁止](条文补录501.lean#L67) · [第 27 条 · 许可条件与依据](条文补录2101.lean#L38) · [28](西安市中小学生人身伤害事故预防与处理条例.lean#L83) · [第 29 条 · 条件授权分支核对](条文补录3701.lean#L26) · [30](西安市中小学生人身伤害事故预防与处理条例.lean#L97) · [第 31 条 · 条件许可行为](条文补录901.lean#L38) · [32](西安市中小学生人身伤害事故预防与处理条例.lean#L111) · [第 33 条 · 义务](行为规范001.lean#L312) · [34](西安市中小学生人身伤害事故预防与处理条例.lean#L125) · [第 35 条 · 罚款区间](数值规则.lean#L52) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L39) · [38](西安市中小学生人身伤害事故预防与处理条例.lean#L143) · [39](西安市中小学生人身伤害事故预防与处理条例.lean#L162) · [第 40 条 · 何时开始施行](条文补录14401.lean#L14) |
| [西安市中等职业技术教育条例](原文/西安市中等职业技术教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601944f1cf4092a00) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [2](西安市中等职业技术教育条例.lean#L11) · [3](西安市中等职业技术教育条例.lean#L23) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 7 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 9 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 10 条 · 办理管理主体](条文补录2201.lean#L38) · [第 11 条 · 规定要求核对](条文补录1401.lean#L39) · [第 12 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 13 条 · 组织实施主体](条文补录2201.lean#L51) · [14](西安市中等职业技术教育条例.lean#L38) · [15](西安市中等职业技术教育条例.lean#L55) · [第 16 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 19 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 20 条 · 为字限定与同案行为核对](条文补录8101.lean#L11) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 23 条 · 鼓励事项](条文补录1501.lean#L96) · [第 24 条 · 并列两项任务](条文补录1101.lean#L26) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L12) · [26](西安市中等职业技术教育条例.lean#L68) · [第 27 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 28 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 30 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 31 条 · 义务](行为规范001.lean#L12) · [第 32 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [33](西安市中等职业技术教育条例.lean#L80) · [34](西安市中等职业技术教育条例.lean#L95) · [第 35 条 · 并列行为核对](条文补录2301.lean#L40) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 37 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L30) · [第 38 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [39](西安市中等职业技术教育条例.lean#L108) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 41 条 · 何时开始施行](条文补录14201.lean#L42) |
| [西安市公共汽车客运条例](原文/西安市公共汽车客运条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05) | 73 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L297) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 6 条 · 直接负责事项](条文补录801.lean#L56) · [第 7 条 · 实际情况和需要核对](条文补录7401.lean#L71) · [第 8 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 9 条 · 条件义务](条文补录401.lean#L132) · [第 10 条 · 衔接关系核对](条文补录2701.lean#L64) · [第 11 条 · 条件义务](条文补录401.lean#L145) · [第 12 条 · 可选办理方式](条文补录3101.lean#L68) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 14 条 · 事前履责分支核对](条文补录3701.lean#L68) · [第 15 条 · 分句条件义务](条文补录601.lean#L170) · [第 16 条 · 阶段义务](条文补录501.lean#L93) · [第 17 条 · 义务](行为规范001.lean#L438) · [第 18 条 · 义务](行为规范001.lean#L442) · [第 19 条 · 义务](行为规范001.lean#L446) · [第 20 条 · 禁止](行为规范001.lean#L450) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 22 条 · 必经手续要求](条文补录3501.lean#L41) · [第 23 条 · 义务](行为规范001.lean#L454) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 25 条 · 直接负责事项](条文补录801.lean#L71) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 27 条 · 全部条件](条文补录001.lean#L466) · [第 28 条 · 日数余量](条文补录001.lean#L485) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 30 条 · 日数余量](条文补录001.lean#L500) · [第 31 条 · 义务与禁止](条文补录601.lean#L196) · [第 32 条 · 任一情形](条文补录001.lean#L513) · [第 33 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 34 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 35 条 · 义务](行为规范001.lean#L458) · [第 36 条 · 义务](行为规范001.lean#L462) · [第 37 条 · 分项义务](条文补录301.lean#L313) · [第 38 条 · 分项义务](条文补录301.lean#L334) · [第 39 条 · 按引导语核对前两项义务](条文补录16301.lean#L96) · [第 40 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 41 条 · 分项义务](条文补录301.lean#L357) · [第 42 条 · 分项义务](条文补录301.lean#L382) · [第 43 条 · 及时办理](条文补录1201.lean#L78) · [第 44 条 · 义务](行为规范001.lean#L466) · [第 45 条 · 义务](行为规范001.lean#L470) · [第 46 条 · 义务](行为规范001.lean#L474) · [第 47 条 · 任一情形](条文补录001.lean#L531) · [第 48 条 · 条件许可行为](条文补录901.lean#L168) · [第 49 条 · 义务](行为规范001.lean#L478) · [第 50 条 · 分句条件义务](条文补录601.lean#L209) · [第 51 条 · 禁止行为](条文补录001.lean#L548) · [第 52 条 · 条件义务](条文补录401.lean#L158) · [第 53 条 · 义务](行为规范001.lean#L482) · [第 54 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 55 条 · 并列两项任务](条文补录1101.lean#L52) · [第 56 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L46) · [第 57 条 · 义务](行为规范001.lean#L486) · [第 58 条 · 义务](行为规范001.lean#L490) · [第 59 条 · 义务](行为规范001.lean#L494) · [60](西安市公共汽车客运条例.lean#L11) · [第 61 条 · 罚款区间](条文补录001.lean#L565) · [第 62 条 · 罚款区间](条文补录001.lean#L578) · [第 63 条 · 罚款区间](条文补录001.lean#L591) · [第 64 条 · 罚款区间](条文补录001.lean#L604) · [第 65 条 · 罚款区间](条文补录001.lean#L620) · [第 66 条 · 罚款上限](条文补录101.lean#L99) · [第 67 条 · 任一情形](条文补录001.lean#L636) · [第 68 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 69 条 · 罚款区间](条文补录001.lean#L654) · [第 70 条 · 罚款上限](条文补录101.lean#L110) · [第 71 条 · 有外部责任规定时转引](条文补录10501.lean#L107) · [第 72 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 73 条 · 何时开始施行](条文补录14201.lean#L121) |
| [西安市公园条例](原文/西安市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 3 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 7 条 · 社会公开](条文补录1201.lean#L91) · [第 8 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L501) · [第 10 条 · 鼓励事项](条文补录1501.lean#L152) · [第 11 条 · 义务](行为规范001.lean#L505) · [第 12 条 · 并列原则分项复核](条文补录5901.lean#L71) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 14 条 · 公示公开要求](条文补录2401.lean#L50) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 16 条 · 分项义务](条文补录301.lean#L405) · [第 17 条 · 条件禁止](条文补录401.lean#L171) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 19 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L222) · [23](西安市公园条例.lean#L11) · [第 24 条 · 规定要求核对](条文补录1401.lean#L78) · [第 25 条 · 两项禁止](条文补录601.lean#L235) · [第 26 条 · 条件义务](条文补录401.lean#L184) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 28 条 · 条件义务](条文补录401.lean#L197) · [第 29 条 · 职责主体与前置条件](条文补录19601.lean#L7) · [第 30 条 · 分项义务](条文补录301.lean#L426) · [第 31 条 · 前件合读与选择办理](条文补录15301.lean#L83) · [第 32 条 · 提前量](条文补录101.lean#L121) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 34 条 · 同句分段核对义务与义务](条文补录13001.lean#L30) · [第 35 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 36 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 37 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 38 条 · 普遍禁止](条文补录701.lean#L27) · [第 39 条 · 制定编制主体](条文补录2201.lean#L77) · [第 40 条 · 条件下的两项义务](条文补录601.lean#L248) · [第 41 条 · 两项禁止](条文补录601.lean#L261) · [第 42 条 · 义务](行为规范001.lean#L509) · [第 43 条 · 分项义务](条文补录301.lean#L450) · [第 44 条 · 义务](行为规范001.lean#L513) · [第 45 条 · 条件下的两项义务](条文补录601.lean#L274) · [第 46 条 · 义务](行为规范001.lean#L517) · [第 47 条 · 条件义务](条文补录401.lean#L210) · [第 48 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 49 条 · 义务](行为规范001.lean#L521) · [第 50 条 · 并列时效核对](条文补录2301.lean#L110) · [第 51 条 · 义务](行为规范001.lean#L525) · [第 52 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 53 条 · 罚款区间](条文补录001.lean#L668) · [第 54 条 · 罚款区间](条文补录001.lean#L681) · [第 55 条 · 罚款区间](数值规则.lean#L118) · [第 56 条 · 限期指令核对](条文补录2601.lean#L40) · [第 57 条 · 条件权利行使](条文补录901.lean#L181) · [第 58 条 · 罚款区间](条文补录001.lean#L694) · [第 59 条 · 罚款区间](条文补录001.lean#L707) · [第 60 条 · 可选行为及其限定核对](条文补录7601.lean#L188) · [第 61 条 · 另有规定援引核对](条文补录8001.lean#L71) · [第 62 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L65) · [第 63 条 · 通知告知要求](条文补录2401.lean#L63) · [第 64 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 65 条 · 何时开始施行](条文补录14201.lean#L135) |
| [西安市出租汽车管理条例](原文/西安市出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L491) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 4 条 · 并列措施记录核对](条文补录11101.lean#L29) · [第 5 条 · 义务](行为规范001.lean#L599) · [第 6 条 · 义务](行为规范001.lean#L603) · [第 7 条 · 义务](行为规范001.lean#L607) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 9 条 · 加强工作](条文补录1701.lean#L77) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 11 条 · 并列原则核对](条文补录1401.lean#L91) · [第 12 条 · 全部条件](条文补录001.lean#L720) · [第 13 条 · 义务限定核对·用途限定](条文补录10001.lean#L54) · [第 14 条 · 日数提前量核对](条文补录3201.lean#L26) · [15](西安市出租汽车管理条例.lean#L11) · [第 16 条 · 期限余量](数值规则.lean#L152) · [第 17 条 · 条件义务](条文补录401.lean#L223) · [第 18 条 · 任一情形](条文补录001.lean#L738) · [第 19 条 · 禁止行为与对象同案核对](条文补录7601.lean#L204) · [第 20 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 21 条 · 全部条件](条文补录001.lean#L756) · [第 22 条 · 全部条件](条文补录001.lean#L772) · [第 23 条 · 全部条件](条文补录001.lean#L789) · [第 24 条 · 全部条件](条文补录001.lean#L807) · [第 25 条 · 义务](行为规范001.lean#L611) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 27 条 · 提前量](条文补录101.lean#L148) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 30 条 · 分项义务](条文补录301.lean#L507) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 32 条 · 分项义务](条文补录301.lean#L531) · [第 33 条 · 任一情形](条文补录001.lean#L825) · [第 34 条 · 单独分句中的选择办理](条文补录16401.lean#L29) · [第 35 条 · 条件下的两项义务](条文补录601.lean#L287) · [第 36 条 · 分项义务](条文补录301.lean#L555) · [第 37 条 · 任一情形](条文补录001.lean#L843) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 39 条 · 义务](行为规范001.lean#L615) · [第 40 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 41 条 · 义务](行为规范001.lean#L619) · [第 42 条 · 义务](行为规范001.lean#L623) · [第 43 条 · 日数余量](条文补录001.lean#L859) · [第 44 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L62) · [第 45 条 · 条件许可行为](条文补录901.lean#L207) · [第 46 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 47 条 · 义务](行为规范001.lean#L627) · [第 48 条 · 义务](行为规范001.lean#L631) · [第 49 条 · 罚款区间](条文补录001.lean#L874) · [第 50 条 · 倍数罚款](条文补录101.lean#L159) · [第 51 条 · 罚款区间](条文补录001.lean#L888) · [第 52 条 · 罚款区间](条文补录001.lean#L901) · [第 53 条 · 任一情形](条文补录001.lean#L917) · [第 54 条 · 任一情形](条文补录001.lean#L938) · [第 55 条 · 任一情形](条文补录001.lean#L956) · [第 56 条 · 任一情形](条文补录001.lean#L972) · [第 57 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 59 条 · 阶段义务](条文补录501.lean#L106) · [第 60 条 · 任一情形](条文补录001.lean#L987) · [第 61 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 62 条 · 何时开始施行](条文补录14201.lean#L163) |
| [西安市古树名木保护条例](原文/西安市古树名木保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796f22df7e09) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 3 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 4 条 · 并列义务](条文补录401.lean#L249) · [第 5 条 · 职责分工事项](条文补录801.lean#L86) · [6](西安市古树名木保护条例.lean#L11) · [第 7 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L27) · [第 8 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L661) · [第 10 条 · 鼓励事项](条文补录1501.lean#L208) · [第 11 条 · 义务](行为规范001.lean#L665) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 13 条 · 条件义务](条文补录401.lean#L262) · [14](西安市古树名木保护条例.lean#L35) · [第 15 条 · 工作日数余量](条文补录001.lean#L1015) · [第 16 条 · 条件禁止](条文补录401.lean#L275) · [第 17 条 · 义务](行为规范001.lean#L669) · [第 18 条 · 主体许可行为](条文补录901.lean#L220) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L313) · [第 20 条 · 逐项禁令核对](条文补录4301.lean#L44) · [第 21 条 · 依规办理核对](条文补录3801.lean#L54) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 23 条 · 条件义务](条文补录401.lean#L288) · [第 24 条 · 责令事项核对](条文补录2601.lean#L68) · [第 25 条 · 罚款区间](条文补录001.lean#L1028) · [第 26 条 · 罚款区间](条文补录001.lean#L1041) · [第 27 条 · 罚款区间](数值规则.lean#L180) · [第 28 条 · 追责前提及认定核对](条文补录13701.lean#L65) · [第 29 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L79) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 31 条 · 制定编制主体](条文补录2201.lean#L90) · [第 32 条 · 何时开始施行](条文补录14201.lean#L194) |
| [西安市周丰镐、秦阿房宫、汉长安城和唐大明宫遗址保护管理条例](原文/西安市周丰镐、秦阿房宫、汉长安城和唐大明宫遗址保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ffa476af922c4) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L68) · [3](西安市周丰镐、秦阿房宫、汉长安城和唐大明宫遗址保护管理条例.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L676) · [第 5 条 · 并列主体义务核对](条文补录5401.lean#L39) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 7 条 · 直接负责事项](条文补录801.lean#L101) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 9 条 · 各级预算列入核对](条文补录12101.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L680) · [第 11 条 · 并列行为核对](条文补录2301.lean#L152) · [第 12 条 · 条件义务](条文补录401.lean#L301) · [13](西安市周丰镐、秦阿房宫、汉长安城和唐大明宫遗址保护管理条例.lean#L26) · [第 14 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 16 条 · 及时办理](条文补录1201.lean#L130) · [第 17 条 · 禁止行为与对象同案核对](条文补录7601.lean#L220) · [第 18 条 · 擅自行为限制](条文补录1301.lean#L130) · [第 19 条 · 分句条件义务](条文补录601.lean#L326) · [第 20 条 · 义务](行为规范001.lean#L684) · [第 21 条 · 任一情形](条文补录001.lean#L1056) · [第 22 条 · 任一情形](条文补录001.lean#L1075) · [第 23 条 · 罚款区间](数值规则.lean#L193) · [第 24 条 · 两类引用要求核对](条文补录5201.lean#L72) · [第 25 条 · 追责前提及认定核对](条文补录13701.lean#L83) · [第 26 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [27](西安市周丰镐、秦阿房宫、汉长安城和唐大明宫遗址保护管理条例.lean#L41) · [第 28 条 · 司法机关追究分支](条文补录1001.lean#L312) · [第 29 条 · 司法机关追究分支](条文补录1001.lean#L325) · [第 30 条 · 何时开始施行](条文补录14201.lean#L208) |
| [西安市城乡建设档案管理条例](原文/西安市城乡建设档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域和事项](条文补录301.lean#L628) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L259) · [第 6 条 · 直接负责事项](条文补录801.lean#L146) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L129) · [第 8 条 · 单类引用要求核对](条文补录5201.lean#L87) · [第 9 条 · 分类列举的正向归入](条文补录21201.lean#L78) · [第 10 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 12 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L272) · [第 15 条 · 列举前两项分别核对](条文补录6101.lean#L62) · [16](西安市城乡建设档案管理条例.lean#L11) · [第 17 条 · 分项义务](条文补录301.lean#L644) · [第 18 条 · 报告报送要求](条文补录2401.lean#L115) · [第 19 条 · 义务](行为规范001.lean#L733) · [第 20 条 · 及时办理](条文补录1201.lean#L182) · [第 21 条 · 阶段义务](条文补录501.lean#L145) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L404) · [第 23 条 · 阶段义务](条文补录501.lean#L158) · [第 24 条 · 条件义务](条文补录401.lean#L353) · [第 25 条 · 阶段义务](条文补录501.lean#L171) · [第 26 条 · 指定主体实际经办的核对](条文补录13901.lean#L146) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L417) · [第 28 条 · 条件义务](条文补录401.lean#L366) · [第 29 条 · 及时办理](条文补录1201.lean#L195) · [第 30 条 · 周期办理](条文补录1201.lean#L208) · [第 31 条 · 可选办理方式](条文补录3101.lean#L208) · [第 32 条 · 建立与健全事项](条文补录1601.lean#L285) · [第 33 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 34 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 35 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 36 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 37 条 · 义务](行为规范001.lean#L737) · [第 38 条 · 遵照依据核对](条文补录2701.lean#L168) · [第 39 条 · 同句分段核对可选行为与义务](条文补录13001.lean#L48) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 41 条 · 罚款区间](数值规则.lean#L232) · [第 42 条 · 责令事项核对](条文补录2601.lean#L82) · [第 43 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 44 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 45 条 · 罚款区间](条文补录001.lean#L1122) · [第 46 条 · 处分对象与直接责任核对](条文补录8701.lean#L43) · [第 47 条 · 条件许可行为](条文补录901.lean#L259) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L390) · [第 49 条 · 何时开始施行](条文补录14201.lean#L270) |
| [西安市城乡规划条例](原文/西安市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301) | 80 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L82) · [第 3 条 · 清单义务适用](条文补录2001.lean#L195) · [第 4 条 · 直接负责事项](条文补录801.lean#L161) · [第 5 条 · 层级履行核对](条文补录4701.lean#L28) · [第 6 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 7 条 · 义务](行为规范001.lean#L744) · [第 8 条 · 日数余量](条文补录001.lean#L1135) · [第 9 条 · 明示办理依据和办理记录](条文补录10901.lean#L80) · [第 10 条 · 组织实施主体](条文补录2201.lean#L155) · [第 11 条 · 法律法规转致](条文补录1001.lean#L403) · [第 12 条 · 阶段义务](条文补录501.lean#L184) · [第 13 条 · 根据实际情况办理](条文补录1801.lean#L64) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 15 条 · 义务](行为规范001.lean#L748) · [第 16 条 · 数量下限](条文补录101.lean#L226) · [第 17 条 · 义务](行为规范001.lean#L752) · [第 18 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 19 条 · 条件义务](条文补录401.lean#L379) · [第 20 条 · 任一情形](条文补录001.lean#L1151) · [第 21 条 · 日数余量](条文补录001.lean#L1168) · [第 22 条 · 期限余量](数值规则.lean#L245) · [第 23 条 · 按项核对办理要求](条文补录9301.lean#L148) · [第 24 条 · 分句条件义务](条文补录601.lean#L430) · [第 25 条 · 分句条件义务](条文补录601.lean#L443) · [第 26 条 · 清单义务适用](条文补录2001.lean#L209) · [第 27 条 · 工作日数余量](条文补录001.lean#L1181) · [28](西安市城乡规划条例.lean#L11) · [第 29 条 · 条件义务](条文补录401.lean#L392) · [第 30 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L28) · [第 31 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 32 条 · 数量上限](条文补录101.lean#L237) · [第 33 条 · 条件履责分支核对](条文补录3701.lean#L110) · [第 34 条 · 任一情形](条文补录001.lean#L1194) · [第 35 条 · 按项核对办理要求](条文补录9301.lean#L165) · [第 36 条 · 按项核对办理规定](条文补录9301.lean#L182) · [第 37 条 · 向特定机关报告或申请](条文补录29201.lean#L8) · [第 38 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 39 条 · 办理程度核对](条文补录2501.lean#L208) · [第 40 条 · 按项核对办理要求](条文补录9301.lean#L199) · [第 41 条 · 工作日数余量](条文补录001.lean#L1216) · [第 42 条 · 数量上限](条文补录101.lean#L249) · [第 43 条 · 义务](行为规范001.lean#L756) · [第 44 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L8) · [第 45 条 · 条件义务](条文补录401.lean#L405) · [第 46 条 · 条件义务](条文补录401.lean#L418) · [第 47 条 · 义务限定核对·依据或标准](条文补录10001.lean#L117) · [第 48 条 · 规划方案核对](条文补录1401.lean#L104) · [第 49 条 · 登记备案要求](条文补录2401.lean#L128) · [第 50 条 · 同句分段核对禁止与禁止](条文补录13001.lean#L66) · [第 51 条 · 禁止行为与对象同案核对](条文补录7601.lean#L252) · [第 52 条 · 直接负责事项](条文补录801.lean#L176) · [第 53 条 · 分项义务](条文补录301.lean#L664) · [第 54 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 55 条 · 义务](行为规范001.lean#L760) · [第 56 条 · 报告报送要求](条文补录2401.lean#L141) · [第 57 条 · 义务](行为规范001.lean#L764) · [第 58 条 · 责令事项及前提核对](条文补录13701.lean#L101) · [第 59 条 · 义务与禁止](条文补录601.lean#L456) · [第 60 条 · 阶段义务](条文补录501.lean#L197) · [第 61 条 · 及时办理](条文补录1201.lean#L221) · [第 62 条 · 义务](行为规范001.lean#L768) · [第 63 条 · 任一情形](条文补录001.lean#L1229) · [第 64 条 · 任一情形](条文补录001.lean#L1245) · [第 65 条 · 任一情形](条文补录001.lean#L1263) · [第 66 条 · 倍数罚款](条文补录101.lean#L260) · [第 67 条 · 罚款区间](条文补录001.lean#L1284) · [第 68 条 · 责令事项核对](条文补录2601.lean#L96) · [第 69 条 · 任一情形](条文补录001.lean#L1297) · [第 70 条 · 罚款区间](条文补录001.lean#L1313) · [第 71 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L96) · [第 72 条 · 机关承办候选逐项核对](条文补录6601.lean#L58) · [第 73 条 · 条件许可行为](条文补录901.lean#L272) · [第 74 条 · 责令事项核对](条文补录2601.lean#L110) · [第 75 条 · 数量下限](条文补录101.lean#L278) · [第 76 条 · 条件义务](条文补录401.lean#L431) · [第 77 条 · 刑事责任分支](条文补录1001.lean#L416) · [第 78 条 · 条件授权分支核对](条文补录3701.lean#L124) · [第 79 条 · 条内完整释义与用语一致性](条文补录19401.lean#L34) · [第 80 条 · 何时开始施行](条文补录14201.lean#L284) |
| [西安市城市管理综合行政执法条例](原文/西安市城市管理综合行政执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863d5025e1041) | 42 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [2](西安市城市管理综合行政执法条例.lean#L11) · [第 3 条 · 两项禁止](条文补录601.lean#L573) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L180) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 6 条 · 加强工作](条文补录1701.lean#L142) · [第 7 条 · 并列两项任务](条文补录1101.lean#L221) · [第 8 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 9 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 10 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L148) · [11](西安市城市管理综合行政执法条例.lean#L23) · [第 12 条 · 条件义务](条文补录401.lean#L665) · [第 13 条 · 义务](行为规范001.lean#L897) · [第 14 条 · 并列两项任务](条文补录1101.lean#L234) · [第 15 条 · 数量下限](条文补录101.lean#L345) · [第 16 条 · 清单许可适用](条文补录2001.lean#L265) · [第 17 条 · 日数余量](条文补录001.lean#L1864) · [第 18 条 · 条件义务](条文补录401.lean#L678) · [第 19 条 · 列举情形之一](条文补录301.lean#L870) · [第 20 条 · 条件义务](条文补录401.lean#L691) · [第 21 条 · 日数余量](条文补录001.lean#L1878) · [第 22 条 · 条件许可行为](条文补录901.lean#L337) · [第 23 条 · 条件义务](条文补录401.lean#L704) · [第 24 条 · 分句条件义务](条文补录601.lean#L586) · [第 25 条 · 日数余量](条文补录001.lean#L1893) · [第 26 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [27](西安市城市管理综合行政执法条例.lean#L36) · [第 28 条 · 听取职责核对](条文补录2801.lean#L156) · [第 29 条 · 并列两项任务](条文补录1101.lean#L247) · [第 30 条 · 义务](行为规范001.lean#L901) · [第 31 条 · 可选行为记录](条文补录9901.lean#L88) · [第 32 条 · 条件履责分支核对](条文补录3701.lean#L208) · [第 33 条 · 期限余量](数值规则.lean#L344) · [第 34 条 · 条件履责分支核对](条文补录3701.lean#L222) · [第 35 条 · 条件义务](条文补录401.lean#L717) · [第 36 条 · 义务](行为规范001.lean#L905) · [第 37 条 · 义务](行为规范001.lean#L909) · [第 38 条 · 列举行为处分核对](条文补录3401.lean#L40) · [第 39 条 · 条件履责分支核对](条文补录3701.lean#L236) · [第 40 条 · 处分对象与直接责任核对](条文补录8701.lean#L59) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L520) · [第 42 条 · 何时开始施行](条文补录14201.lean#L357) |
| [西安市城市绿化条例](原文/西安市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 地域和事项](条文补录301.lean#L890) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 并列两项任务](条文补录1101.lean#L260) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L234) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L169) · [7](西安市城市绿化条例.lean#L11) · [第 8 条 · 鼓励事项](条文补录1501.lean#L278) · [第 9 条 · 义务](行为规范001.lean#L916) · [第 10 条 · 明确事项核对](条文补录3001.lean#L25) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L165) · [第 12 条 · 条件义务](条文补录401.lean#L730) · [第 13 条 · 擅自行为限制](条文补录1301.lean#L299) · [第 14 条 · 数量下限](条文补录101.lean#L356) · [第 15 条 · 当时履责分支核对](条文补录3701.lean#L250) · [第 16 条 · 事后履责分支核对](条文补录3701.lean#L264) · [第 17 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 18 条 · 义务](行为规范001.lean#L920) · [第 19 条 · 阶段义务](条文补录501.lean#L288) · [第 20 条 · 并列行为核对](条文补录2301.lean#L194) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [第 22 条 · 行动与明示依据核对](条文补录2501.lean#L247) · [第 23 条 · 标准规范核对](条文补录1401.lean#L195) · [第 24 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L182) · [第 25 条 · 义务](行为规范001.lean#L924) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 27 条 · 禁止](行为规范001.lean#L928) · [第 28 条 · 禁止](行为规范001.lean#L932) · [第 29 条 · 及时办理](条文补录1201.lean#L416) · [第 30 条 · 日数余量](条文补录001.lean#L1906) · [第 31 条 · 禁止行为](条文补录001.lean#L1921) · [第 32 条 · 禁止](行为规范001.lean#L936) · [第 33 条 · 公示公开要求](条文补录2401.lean#L154) · [第 34 条 · 条件义务](条文补录401.lean#L743) · [第 35 条 · 期间履责分支核对](条文补录3701.lean#L278) · [第 36 条 · 义务](行为规范001.lean#L940) · [第 37 条 · 义务](行为规范001.lean#L944) · [第 38 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [第 39 条 · 建立与健全事项](条文补录1601.lean#L337) · [第 40 条 · 建立或设立事项](条文补录1601.lean#L350) · [第 41 条 · 罚款区间](条文补录001.lean#L1941) · [第 42 条 · 限期指令核对](条文补录2601.lean#L138) · [第 43 条 · 罚款区间](数值规则.lean#L357) · [第 44 条 · 罚款区间](条文补录001.lean#L1958) · [第 45 条 · 罚款区间](条文补录001.lean#L1971) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L533) · [第 47 条 · 阶段义务](条文补录501.lean#L301) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L546) · [第 49 条 · 有外部责任规定时转引](条文补录10501.lean#L240) · [第 50 条 · 本法规术语与完整定义的双向比对](条文补录15001.lean#L12) · [第 51 条 · 明列依据与办理记录核对](条文补录7401.lean#L161) · [第 52 条 · 何时开始施行](条文补录14201.lean#L371) |
| [西安市城市饮用水源污染防治管理条例](原文/西安市城市饮用水源污染防治管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970646cb240b) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L117) · [第 3 条 · 义务](行为规范001.lean#L1002) · [第 4 条 · 直接负责事项](条文补录801.lean#L266) · [第 5 条 · 并列主体义务核对](条文补录5401.lean#L53) · [6](西安市城市饮用水源污染防治管理条例.lean#L11) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L331) · [第 8 条 · 所据情况和办理记录](条文补录10901.lean#L97) · [第 9 条 · 制定编制主体](条文补录2201.lean#L220) · [第 10 条 · 禁止行为](条文补录001.lean#L2102) · [第 11 条 · 禁止行为](条文补录001.lean#L2124) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L347) · [第 13 条 · 明示办理依据和办理记录](条文补录10901.lean#L114) · [第 14 条 · 禁止行为](条文补录001.lean#L2142) · [第 15 条 · 禁止行为](条文补录001.lean#L2162) · [第 16 条 · 禁止行为](条文补录001.lean#L2181) · [第 17 条 · 义务](行为规范001.lean#L1006) · [第 18 条 · 分工和事项分别核对](条文补录6801.lean#L55) · [第 19 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 20 条 · 分工和事项分别核对](条文补录6801.lean#L70) · [第 21 条 · 明示办理依据和办理记录](条文补录10901.lean#L131) · [第 22 条 · 明列依据与办理记录核对](条文补录7401.lean#L176) · [第 23 条 · 义务](行为规范001.lean#L1010) · [第 24 条 · 分句前提与独立义务核查](条文补录19701.lean#L28) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 26 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 27 条 · 履行方式限定核对](条文补录6201.lean#L26) · [第 28 条 · 标准规范核对](条文补录1401.lean#L247) · [第 29 条 · 事前手续条件分支](条文补录3501.lean#L111) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L625) · [第 31 条 · 罚款区间](条文补录001.lean#L2200) · [第 32 条 · 罚款区间](条文补录001.lean#L2213) · [第 33 条 · 罚款区间](条文补录001.lean#L2226) · [第 34 条 · 罚款区间](数值规则.lean#L384) · [第 35 条 · 罚款区间](条文补录001.lean#L2239) · [第 36 条 · 罚款区间](条文补录001.lean#L2252) · [第 37 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L137) · [第 38 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L155) · [第 39 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L28) · [第 40 条 · 条件许可行为](条文补录901.lean#L363) · [第 41 条 · 履职行为行政处分核对](条文补录3401.lean#L54) · [第 42 条 · 何时开始施行](条文补录14201.lean#L399) |
| [西安市外商投资企业和私人投资企业工会条例](原文/西安市外商投资企业和私人投资企业工会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ae6e21a1) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L48) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L102) · [第 4 条 · 义务](行为规范001.lean#L38) · [第 5 条 · 前件和对应事项之事实前提](条文补录19501.lean#L62) · [第 6 条 · 并列行动分别核对](条文补录6001.lean#L100) · [第 7 条 · 可选委托、授权及邀请](条文补录3101.lean#L236) · [第 8 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L66) · [第 9 条 · 可选行为记录](条文补录9901.lean#L107) · [第 10 条 · 分句条件义务](条文补录601.lean#L638) · [第 11 条 · 禁止行为与对象同案核对](条文补录7601.lean#L348) · [第 12 条 · 可选事项正反记录核对](条文补录9701.lean#L272) · [第 13 条 · 指定主体实际经办的核对](条文补录13901.lean#L214) · [14](西安市外商投资企业和私人投资企业工会条例.lean#L11) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [16](西安市外商投资企业和私人投资企业工会条例.lean#L25) · [第 17 条 · 分句明示机构与承办事项](条文补录16201.lean#L46) · [第 18 条 · 可选决策程序](条文补录3101.lean#L250) · [第 19 条 · 依法许可事项核对](条文补录5501.lean#L26) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L164) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L292) · [第 23 条 · 支持职责核对](条文补录2801.lean#L182) · [第 24 条 · 义务履行逐份记录核对](条文补录9101.lean#L120) · [第 25 条 · 协同职责核对](条文补录2801.lean#L195) · [第 26 条 · 协助职责核对](条文补录2801.lean#L208) · [第 27 条 · 义务](行为规范001.lean#L42) · [第 28 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L45) · [第 29 条 · 明列依据与办理记录核对](条文补录7401.lean#L191) · [第 30 条 · 前件和对应事项之事实前提](条文补录19501.lean#L80) · [第 31 条 · 层级履行核对](条文补录4701.lean#L43) · [第 32 条 · 按引导语核对前两项的归属](条文补录16301.lean#L181) · [第 33 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 34 条 · 转引依据与办理记录](条文补录13501.lean#L58) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 36 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L216) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L611) · [第 38 条 · 参照执行与事项核对](条文补录8501.lean#L81) · [第 39 条 · 何时开始施行](条文补录14201.lean#L416) |
| [西安市开发区条例](原文/西安市开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fda6f0e4c2395) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L476) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L156) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L109) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L316) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L491) · [7](西安市开发区条例.lean#L11) · [第 8 条 · 义务](行为规范002.lean#L175) · [第 9 条 · 分项义务](条文补录301.lean#L1139) · [第 10 条 · 清单职权适用](条文补录2001.lean#L293) · [第 11 条 · 制定编制主体](条文补录2201.lean#L259) · [第 12 条 · 义务](行为规范002.lean#L179) · [第 13 条 · 义务](行为规范002.lean#L183) · [第 14 条 · 期限余量](数值规则.lean#L490) · [第 15 条 · 义务履行逐份记录核对](条文补录9101.lean#L138) · [第 16 条 · 条件义务](条文补录401.lean#L1120) · [第 17 条 · 明列依据与办理记录核对](条文补录7401.lean#L221) · [第 18 条 · 完整前件与指定办理分支](条文补录13201.lean#L45) · [第 19 条 · 明列事项的承办核对](条文补录10601.lean#L114) · [第 20 条 · 为字限定与同案行为核对](条文补录8101.lean#L56) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 24 条 · 指定主体实际经办的核对](条文补录13901.lean#L333) · [第 25 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L26) · [第 26 条 · 制度建立和完善分项核对](条文补录7201.lean#L101) · [第 27 条 · 条件与规范方向核对](条文补录7001.lean#L86) · [第 28 条 · 转引依据与办理记录](条文补录13501.lean#L74) · [第 29 条 · 何时开始施行](条文补录14201.lean#L517) |
| [西安市改革创新促进条例](原文/西安市改革创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796b75db7dc9) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L521) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L101) · [第 3 条 · 规定要求核对](条文补录1401.lean#L377) · [第 4 条 · 鼓励与支持事项](条文补录1501.lean#L320) · [第 5 条 · 特定人义务与承担记录](条文补录21401.lean#L43) · [第 6 条 · 直接负责事项](条文补录801.lean#L431) · [第 7 条 · 分项义务](条文补录301.lean#L1215) · [第 8 条 · 分项义务](条文补录301.lean#L1239) · [第 9 条 · 分项义务](条文补录301.lean#L1258) · [10](西安市改革创新促进条例.lean#L11) · [11](西安市改革创新促进条例.lean#L33) · [第 12 条 · 可选程序对象核对](条文补录2901.lean#L68) · [第 13 条 · 并列行为核对](条文补录2301.lean#L306) · [第 14 条 · 条件义务](条文补录401.lean#L1159) · [第 15 条 · 分句条件义务](条文补录601.lean#L859) · [第 16 条 · 阶段义务](条文补录501.lean#L444) · [第 17 条 · 任一情形](条文补录002.lean#L554) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L392) · [第 19 条 · 条件义务](条文补录401.lean#L1172) · [第 20 条 · 制定编制主体](条文补录2201.lean#L285) · [第 21 条 · 加强工作](条文补录1701.lean#L168) · [第 22 条 · 阶段义务](条文补录501.lean#L457) · [第 23 条 · 列举情形择一核对](条文补录4201.lean#L123) · [第 24 条 · 前件和对应事项之事实前提](条文补录19501.lean#L116) · [第 25 条 · 另有规定援引核对](条文补录8001.lean#L116) · [第 26 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L48) · [第 27 条 · 同版术语与属类核对](条文补录10801.lean#L63) · [第 28 条 · 可选组织及规划](条文补录3101.lean#L292) · [第 29 条 · 何时开始施行](条文补录14201.lean#L573) |
| [西安市机动车和非道路移动机械排气污染防治条例](原文/西安市机动车和非道路移动机械排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L581) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L207) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L116) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L145) · [第 5 条 · 义务](行为规范002.lean#L374) · [第 6 条 · 义务](行为规范002.lean#L378) · [第 7 条 · 直接负责事项](条文补录801.lean#L491) · [第 8 条 · 并列三项任务](条文补录1101.lean#L429) · [第 9 条 · 鼓励事项](条文补录1501.lean#L446) · [第 10 条 · 并列义务](条文补录401.lean#L1250) · [11](西安市机动车和非道路移动机械排气污染防治条例.lean#L11) · [第 12 条 · 并列行为核对](条文补录2301.lean#L376) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L728) · [第 14 条 · 同案履行及禁止核对](条文补录6001.lean#L250) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L741) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L754) · [第 17 条 · 普遍禁止](条文补录701.lean#L196) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L233) · [第 19 条 · 义务](行为规范002.lean#L382) · [第 20 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L25) · [第 21 条 · 行动优先性核对](条文补录2501.lean#L416) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L246) · [第 23 条 · 首项明确行为的履行义务](条文补录18401.lean#L79) · [24](西安市机动车和非道路移动机械排气污染防治条例.lean#L25) · [第 25 条 · 前件和对应事项之事实前提](条文补录19501.lean#L152) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L767) · [第 27 条 · 适用语境与履行义务](条文补录13801.lean#L164) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L924) · [第 29 条 · 期限余量](数值规则.lean#L588) · [第 30 条 · 义务](行为规范002.lean#L386) · [第 31 条 · 分项义务](条文补录301.lean#L1421) · [第 32 条 · 许可条件与依据](条文补录2101.lean#L181) · [第 33 条 · 条件义务](条文补录401.lean#L1263) · [第 34 条 · 日数余量](条文补录002.lean#L784) · [第 35 条 · 按项核对办理要求](条文补录9301.lean#L352) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L780) · [第 37 条 · 及时办理](条文补录1201.lean#L637) · [第 38 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L42) · [第 39 条 · 督促职责核对](条文补录2801.lean#L286) · [第 40 条 · 前件合读与禁止行为](条文补录15301.lean#L407) · [第 41 条 · 并列行为核对](条文补录2301.lean#L390) · [第 42 条 · 条件义务](条文补录401.lean#L1276) · [第 43 条 · 并列行为核对](条文补录2301.lean#L404) · [第 44 条 · 层级权限核对](条文补录4701.lean#L58) · [第 45 条 · 义务](行为规范002.lean#L390) · [第 46 条 · 义务](行为规范002.lean#L394) · [第 47 条 · 责令事项核对](条文补录2601.lean#L250) · [第 48 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L191) · [第 49 条 · 罚款区间](条文补录002.lean#L799) · [第 50 条 · 罚款区间](条文补录002.lean#L812) · [第 51 条 · 责令事项核对](条文补录2601.lean#L264) · [第 52 条 · 责令事项核对](条文补录2601.lean#L278) · [第 53 条 · 罚款区间](条文补录002.lean#L825) · [第 54 条 · 同版引条前件](条文补录10201.lean#L84) · [第 55 条 · 罚款区间](条文补录002.lean#L838) · [第 56 条 · 罚款区间](条文补录002.lean#L851) · [第 57 条 · 单独分句中的履行义务](条文补录16401.lean#L209) · [第 58 条 · 有外部责任规定时转引](条文补录10501.lean#L411) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L819) · [第 60 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L318) · [第 61 条 · 指定主体实际经办的核对](条文补录13901.lean#L418) · [第 62 条 · 何时开始施行](条文补录14201.lean#L629) |
| [西安市档案管理条例](原文/西安市档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d662aa72c93) | 45 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L192) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L66) · [第 3 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L102) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L251) · [第 5 条 · 机构定位的正向归入](条文补录21201.lean#L100) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L649) · [第 7 条 · 义务](行为规范001.lean#L49) · [第 8 条 · 列举前两项归类核对](条文补录6101.lean#L113) · [第 9 条 · 列举前两项归类核对](条文补录6101.lean#L130) · [第 10 条 · 同一办理主体的机构身份与职责记录](条文补录17601.lean#L28) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L147) · [第 12 条 · 义务](行为规范001.lean#L53) · [13](西安市档案管理条例.lean#L11) · [第 14 条 · 按项核对办理要求](条文补录9301.lean#L386) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L335) · [第 16 条 · 按项核对办理要求](条文补录9301.lean#L403) · [第 17 条 · 列举情形择一核对](条文补录4201.lean#L137) · [第 18 条 · 阶段义务](条文补录501.lean#L522) · [第 19 条 · 条件义务](条文补录401.lean#L1315) · [第 20 条 · 分项义务](条文补录301.lean#L1440) · [第 21 条 · 阶段义务](条文补录501.lean#L535) · [第 22 条 · 义务](行为规范001.lean#L57) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L523) · [第 24 条 · 义务](行为规范001.lean#L61) · [第 25 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L352) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L443) · [第 27 条 · 按引导语核对前两项的归属](条文补录16301.lean#L351) · [第 28 条 · 周期办理](条文补录1201.lean#L663) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L819) · [第 30 条 · 分项义务](条文补录301.lean#L1458) · [第 31 条 · 遵照依据核对](条文补录2701.lean#L363) · [第 32 条 · 可选办理方式](条文补录3101.lean#L320) · [第 33 条 · 并列禁止记录核对](条文补录10101.lean#L192) · [第 34 条 · 条件许可行为](条文补录901.lean#L480) · [第 35 条 · 加强工作力度核对](条文补录2801.lean#L325) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L662) · [第 37 条 · 两类引用要求核对](条文补录5201.lean#L162) · [第 38 条 · 列举行为择一核对](条文补录4201.lean#L151) · [第 39 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L209) · [第 40 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L45) · [第 41 条 · 阶段义务](条文补录501.lean#L548) · [第 42 条 · 阶段义务](条文补录501.lean#L561) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L884) · [第 44 条 · 有外部责任规定时转引](条文补录10501.lean#L449) · [第 45 条 · 何时开始施行](条文补录14201.lean#L657) |
| [西安市水环境保护条例](原文/西安市水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e) | 74 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L611) · [第 2 条 · 地域和事项](条文补录301.lean#L1510) · [第 3 条 · 原则适用核对](条文补录3801.lean#L110) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L714) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L126) · [第 6 条 · 制度运行与推行核对](条文补录7201.lean#L146) · [第 7 条 · 制度运行与推行核对](条文补录7201.lean#L161) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L976) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L145) · [第 10 条 · 并列三项任务](条文补录1101.lean#L533) · [第 11 条 · 并列主体义务核对](条文补录5401.lean#L67) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L272) · [第 13 条 · 前件合读与禁止行为](条文补录15301.lean#L479) · [第 14 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L498) · [第 16 条 · 同案两步履行核对](条文补录6001.lean#L265) · [第 17 条 · 工作措施与目标分列核对](条文补录10401.lean#L164) · [第 18 条 · 义务](行为规范002.lean#L474) · [第 19 条 · 义务](行为规范002.lean#L478) · [第 20 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L164) · [第 21 条 · 适用语境与选择办理](条文补录13801.lean#L198) · [第 22 条 · 适用语境与履行义务](条文补录13801.lean#L215) · [第 23 条 · 同案两步履行核对](条文补录6001.lean#L280) · [第 24 条 · 义务](行为规范002.lean#L482) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L989) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L285) · [第 27 条 · 组织实施主体](条文补录2201.lean#L298) · [第 28 条 · 可选申请及提议](条文补录3101.lean#L334) · [第 29 条 · 依明示要求办理](条文补录1801.lean#L298) · [第 30 条 · 单独分句中的禁止行为](条文补录16401.lean#L245) · [第 31 条 · 义务](行为规范002.lean#L486) · [第 32 条 · 并列行为核对](条文补录2301.lean#L432) · [第 33 条 · 义务](行为规范002.lean#L490) · [第 34 条 · 统筹职责核对](条文补录2801.lean#L351) · [第 35 条 · 并列行为核对](条文补录2301.lean#L446) · [第 36 条 · 并列行动分别核对](条文补录6001.lean#L295) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L845) · [第 38 条 · 普遍禁止](条文补录701.lean#L222) · [39](西安市水环境保护条例.lean#L11) · [第 40 条 · 义务](行为规范002.lean#L494) · [第 41 条 · 义务与禁止](条文补录601.lean#L1002) · [第 42 条 · 阶段义务](条文补录501.lean#L587) · [第 43 条 · 条件义务](条文补录401.lean#L1328) · [第 44 条 · 义务](行为规范002.lean#L498) · [第 45 条 · 标准规范核对](条文补录1401.lean#L520) · [第 46 条 · 组织职责核对](条文补录2801.lean#L364) · [第 47 条 · 前一环节结束后的事项时序](条文补录11201.lean#L66) · [第 48 条 · 义务](行为规范002.lean#L502) · [第 49 条 · 正向行为及其限定核对](条文补录7601.lean#L684) · [第 50 条 · 明示途径核对](条文补录2701.lean#L389) · [第 51 条 · 会同办理](条文补录1201.lean#L689) · [第 52 条 · 当时履责分支核对](条文补录3701.lean#L432) · [第 53 条 · 禁止行为与对象同案核对](条文补录15003.lean#L12) · [第 54 条 · 加强工作](条文补录1701.lean#L259) · [第 55 条 · 前件合读与履行义务](条文补录15301.lean#L497) · [第 56 条 · 加强工作](条文补录1701.lean#L272) · [第 57 条 · 分句条件义务](条文补录601.lean#L1015) · [第 58 条 · 制度建设动作核对](条文补录7201.lean#L176) · [第 59 条 · 罚款区间](条文补录002.lean#L1069) · [第 60 条 · 责令停止事项核对](条文补录8901.lean#L41) · [第 61 条 · 罚款区间](条文补录002.lean#L1086) · [第 62 条 · 罚款区间](条文补录002.lean#L1102) · [第 63 条 · 罚款区间](数值规则.lean#L659) · [第 64 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 65 条 · 罚款上限](条文补录101.lean#L547) · [第 66 条 · 罚款区间](条文补录002.lean#L1116) · [第 67 条 · 罚款区间](条文补录002.lean#L1129) · [第 68 条 · 罚款区间](条文补录002.lean#L1143) · [第 69 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L181) · [第 70 条 · 前件和对应事项之事实前提](条文补录19501.lean#L170) · [第 71 条 · 有外部责任规定时转引](条文补录10501.lean#L487) · [第 72 条 · 指定主体实际经办的核对](条文补录13901.lean#L469) · [第 73 条 · 文内指定范围与直接适用](条文补录21301.lean#L11) · [第 74 条 · 何时开始施行](条文补录14201.lean#L699) |
| [西安市湿地保护条例](原文/西安市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d) | 60 | [1](西安市湿地保护条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L1611) · [3](西安市湿地保护条例.lean#L24) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L296) · [第 5 条 · 直接负责事项](条文补录801.lean#L566) · [第 6 条 · 行动合法性核对](条文补录2501.lean#L468) · [第 7 条 · 并列两项任务](条文补录1101.lean#L546) · [第 8 条 · 义务](行为规范002.lean#L520) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L727) · [第 10 条 · 两项措施逐项核对](条文补录10401.lean#L183) · [第 11 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L57) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L716) · [第 13 条 · 义务](行为规范002.lean#L524) · [第 14 条 · 条件义务](条文补录401.lean#L1380) · [第 15 条 · 分项义务](条文补录301.lean#L1627) · [第 16 条 · 条件义务](条文补录401.lean#L1393) · [第 17 条 · 义务与禁止](条文补录601.lean#L1028) · [18](西安市湿地保护条例.lean#L39) · [第 19 条 · 健全或完善事项](条文补录1601.lean#L740) · [第 20 条 · 适用语境与履行义务](条文补录13801.lean#L232) · [第 21 条 · 义务](行为规范002.lean#L528) · [第 22 条 · 明示途径核对](条文补录2701.lean#L402) · [第 23 条 · 两类引用要求核对](条文补录5201.lean#L192) · [第 24 条 · 可选行为记录](条文补录9901.lean#L164) · [第 25 条 · 按明文援引核对办理](条文补录9401.lean#L164) · [26](西安市湿地保护条例.lean#L54) · [第 27 条 · 普遍禁止](条文补录701.lean#L248) · [第 28 条 · 组织实施主体](条文补录2201.lean#L324) · [第 29 条 · 义务](行为规范002.lean#L532) · [第 30 条 · 并列行为核对](条文补录2301.lean#L460) · [31](西安市湿地保护条例.lean#L69) · [第 32 条 · 同一记录办理事项核对](条文补录6701.lean#L555) · [第 33 条 · 分句条件义务](条文补录601.lean#L1041) · [第 34 条 · 禁止行为](条文补录002.lean#L1238) · [第 35 条 · 分句条件义务](条文补录601.lean#L1054) · [36](西安市湿地保护条例.lean#L83) · [第 37 条 · 义务限定核对·依据或标准](条文补录10001.lean#L222) · [第 38 条 · 并列三项任务](条文补录1101.lean#L559) · [第 39 条 · 义务](行为规范002.lean#L536) · [第 40 条 · 阶段义务](条文补录501.lean#L600) · [第 41 条 · 未办手续禁止分支](条文补录3501.lean#L125) · [第 42 条 · 分句条件义务](条文补录601.lean#L1067) · [第 43 条 · 数量上限](条文补录101.lean#L558) · [第 44 条 · 建立与健全事项](条文补录1601.lean#L753) · [第 45 条 · 并列两项任务](条文补录1101.lean#L572) · [第 46 条 · 工作日数余量](条文补录002.lean#L1260) · [第 47 条 · 登记备案要求](条文补录2401.lean#L219) · [第 48 条 · 分项义务](条文补录301.lean#L1646) · [第 49 条 · 分项义务](条文补录301.lean#L1668) · [第 50 条 · 罚款区间](条文补录002.lean#L1274) · [第 51 条 · 罚款区间](数值规则.lean#L700) · [第 52 条 · 任一情形](条文补录002.lean#L1287) · [第 53 条 · 罚款区间](条文补录002.lean#L1306) · [第 54 条 · 罚款区间](条文补录002.lean#L1319) · [第 55 条 · 罚款区间](条文补录002.lean#L1332) · [第 56 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 57 条 · 列举行为处分核对](条文补录3401.lean#L96) · [第 58 条 · 有外部责任规定时转引](条文补录10501.lean#L506) · [第 59 条 · 指定主体实际经办的核对](条文补录13901.lean#L503) · [第 60 条 · 何时开始施行](条文补录14201.lean#L744) |
| [西安市灞河重点区域风貌管控条例](原文/西安市灞河重点区域风貌管控条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019448dbf4f4086c) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L641) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L151) · [第 3 条 · 列明范围的单向归入](条文补录19401.lean#L88) · [第 4 条 · 并列原则核对](条文补录1401.lean#L546) · [第 5 条 · 义务](行为规范001.lean#L68) · [第 6 条 · 对字限定与同案行为核对](条文补录8101.lean#L86) · [第 7 条 · 义务](行为规范001.lean#L72) · [第 8 条 · 数量上限](条文补录101.lean#L571) · [第 9 条 · 并列行为核对](条文补录2301.lean#L474) · [10](西安市灞河重点区域风貌管控条例.lean#L11) · [第 11 条 · 规定要求核对](条文补录1401.lean#L559) · [第 12 条 · 分句前提与独立义务核查](条文补录19701.lean#L62) · [第 13 条 · 鼓励事项](条文补录1501.lean#L530) · [第 14 条 · 转引依据与办理记录](条文补录13501.lean#L106) · [第 15 条 · 适用语境与履行义务](条文补录13801.lean#L249) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L713) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L732) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L748) · [第 19 条 · 明确事项核对](条文补录3001.lean#L103) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L766) · [第 21 条 · 及时办理](条文补录1201.lean#L702) · [22](西安市灞河重点区域风貌管控条例.lean#L25) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L923) · [第 24 条 · 何时开始施行](条文补录14201.lean#L758) |
| [西安市燃气管理条例](原文/西安市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L656) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L165) · [第 3 条 · 释义及其明列示例核对](条文补录9201.lean#L146) · [第 4 条 · 直接负责事项](条文补录801.lean#L581) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L311) · [第 6 条 · 并列三项任务](条文补录1101.lean#L585) · [第 7 条 · 义务](行为规范002.lean#L543) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L311) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L452) · [第 10 条 · 批准或同意等前提](条文补录501.lean#L613) · [第 11 条 · 并列行为核对](条文补录2301.lean#L488) · [第 12 条 · 日数余量](条文补录002.lean#L1345) · [第 13 条 · 义务](行为规范002.lean#L547) · [第 14 条 · 两条可选路径核对](条文补录5301.lean#L25) · [第 15 条 · 制度运行与推行核对](条文补录7201.lean#L191) · [第 16 条 · 办理管理主体](条文补录2201.lean#L337) · [第 17 条 · 全部条件](条文补录002.lean#L1359) · [第 18 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L386) · [第 19 条 · 全部条件](条文补录002.lean#L1379) · [第 20 条 · 期限余量](数值规则.lean#L713) · [第 21 条 · 分项禁止](条文补录301.lean#L1690) · [第 22 条 · 义务](行为规范002.lean#L551) · [第 23 条 · 义务](行为规范002.lean#L555) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L1080) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L1093) · [第 26 条 · 事前手续条件分支](条文补录3501.lean#L139) · [第 27 条 · 遵照依据核对](条文补录2701.lean#L415) · [第 28 条 · 并列义务](条文补录401.lean#L1406) · [第 29 条 · 义务](行为规范002.lean#L559) · [第 30 条 · 义务](行为规范002.lean#L563) · [第 31 条 · 日数余量](条文补录002.lean#L1398) · [32](西安市燃气管理条例.lean#L11) · [第 33 条 · 建立与健全事项](条文补录1601.lean#L779) · [第 34 条 · 条件义务](条文补录401.lean#L1419) · [第 35 条 · 依指定依据办理](条文补录1201.lean#L715) · [第 36 条 · 首项明确行为的履行义务](条文补录18401.lean#L96) · [第 37 条 · 义务](行为规范002.lean#L567) · [第 38 条 · 义务](行为规范002.lean#L571) · [第 39 条 · 义务](行为规范002.lean#L575) · [第 40 条 · 建立与健全事项](条文补录1601.lean#L792) · [第 41 条 · 禁止行为](条文补录002.lean#L1413) · [第 42 条 · 条件履责分支核对](条文补录3701.lean#L446) · [第 43 条 · 并列两项任务](条文补录1101.lean#L598) · [第 44 条 · 遵照依据核对](条文补录2701.lean#L428) · [第 45 条 · 并列三项任务](条文补录1101.lean#L611) · [第 46 条 · 指定主体实际经办的核对](条文补录13901.lean#L520) · [第 47 条 · 义务](行为规范002.lean#L579) · [第 48 条 · 义务与禁止](条文补录601.lean#L1106) · [第 49 条 · 同一记录办理事项核对](条文补录6701.lean#L571) · [第 50 条 · 阶段义务](条文补录501.lean#L626) · [第 51 条 · 罚款区间](条文补录002.lean#L1436) · [第 52 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L263) · [第 53 条 · 罚款上限](条文补录101.lean#L583) · [第 54 条 · 罚款区间](条文补录002.lean#L1450) · [第 55 条 · 罚款区间](条文补录002.lean#L1463) · [第 56 条 · 罚款区间](条文补录002.lean#L1477) · [第 57 条 · 罚款区间](条文补录002.lean#L1491) · [第 58 条 · 罚款区间](条文补录002.lean#L1504) · [第 59 条 · 罚款区间](条文补录002.lean#L1517) · [第 60 条 · 罚款区间](条文补录002.lean#L1531) · [第 61 条 · 刑事责任分支](条文补录1001.lean#L936) · [第 62 条 · 阶段义务](条文补录501.lean#L639) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L949) · [第 64 条 · 按引导语核对前两项的归属](条文补录16301.lean#L402) · [第 65 条 · 何时开始施行](条文补录14201.lean#L772) |
| [西安市特种行业治安管理条例](原文/西安市特种行业治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e4347f0c87f4e) | 44 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L47) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L181) · [第 4 条 · 村居委员会职责](条文补录701.lean#L261) · [第 5 条 · 义务](行为规范002.lean#L621) · [第 6 条 · 单项政策用词核对](条文补录15002.lean#L10) · [7](西安市特种行业治安管理条例.lean#L11) · [第 8 条 · 义务](行为规范002.lean#L625) · [第 9 条 · 按引导语核对前两项义务](条文补录16301.lean#L453) · [第 10 条 · 工作日数余量](条文补录002.lean#L1907) · [第 11 条 · 工作日数余量](条文补录002.lean#L1920) · [第 12 条 · 工作日数余量](条文补录002.lean#L1933) · [第 13 条 · 期限余量](数值规则.lean#L740) · [第 14 条 · 工作日数余量](条文补录002.lean#L1953) · [第 15 条 · 首项明确行为的履行义务](条文补录18401.lean#L113) · [第 16 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L79) · [第 17 条 · 分句条件义务](条文补录601.lean#L1171) · [第 18 条 · 条件义务](条文补录401.lean#L1510) · [第 19 条 · 数量下限](条文补录101.lean#L609) · [第 20 条 · 分项义务](条文补录301.lean#L1906) · [21](西安市特种行业治安管理条例.lean#L34) · [第 22 条 · 工作日数余量](条文补录002.lean#L1967) · [第 23 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L11) · [第 24 条 · 首项明确行为的履行义务](条文补录18401.lean#L130) · [第 25 条 · 分项义务](条文补录301.lean#L1924) · [第 26 条 · 按引导语核对前两项的归属](条文补录16301.lean#L470) · [第 27 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L96) · [第 28 条 · 数量下限](条文补录101.lean#L622) · [29](西安市特种行业治安管理条例.lean#L62) · [第 30 条 · 行动与明示依据核对](条文补录2501.lean#L481) · [第 31 条 · 义务](行为规范002.lean#L629) · [第 32 条 · 条件义务](条文补录401.lean#L1523) · [第 33 条 · 禁止行为](条文补录002.lean#L1983) · [第 34 条 · 事项与原文指定办理方](条文补录18801.lean#L45) · [第 35 条 · 罚款区间](条文补录002.lean#L2001) · [第 36 条 · 罚款区间](条文补录002.lean#L2014) · [第 37 条 · 罚款区间](条文补录002.lean#L2027) · [第 38 条 · 罚款上限](条文补录101.lean#L634) · [第 39 条 · 罚款区间](条文补录002.lean#L2042) · [第 40 条 · 罚款区间](条文补录002.lean#L2057) · [第 41 条 · 有外部责任规定时转引](条文补录10501.lean#L525) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L1001) · [第 43 条 · 单类引用要求核对](条文补录5201.lean#L207) · [第 44 条 · 何时开始施行](条文补录14401.lean#L28) |
| [西安市献血条例](原文/西安市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760194e49b188531a3) | 28 | [1](西安市献血条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L1944) · [第 3 条 · 鼓励事项](条文补录1501.lean#L544) · [第 4 条 · 村居委员会职责](条文补录701.lean#L274) · [5](西安市献血条例.lean#L24) · [第 6 条 · 并列两项任务](条文补录1101.lean#L650) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L844) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L603) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L780) · [第 10 条 · 及时办理](条文补录1201.lean#L728) · [第 11 条 · 条件许可行为](条文补录901.lean#L519) · [第 12 条 · 主体许可行为](条文补录901.lean#L532) · [13](西安市献血条例.lean#L39) · [第 14 条 · 义务](行为规范002.lean#L636) · [第 15 条 · 义务](行为规范002.lean#L640) · [第 16 条 · 义务](行为规范002.lean#L644) · [第 17 条 · 鼓励事项](条文补录1501.lean#L558) · [18](西安市献血条例.lean#L57) · [19](西安市献血条例.lean#L73) · [第 20 条 · 单项政策用词核对](条文补录14810.lean#L10) · [第 21 条 · 责令改正事项核对](条文补录8901.lean#L86) · [第 22 条 · 处理依据转引核对](条文补录13701.lean#L173) · [23](西安市献血条例.lean#L86) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L1014) · [25](西安市献血条例.lean#L100) · [第 26 条 · 指定主体实际经办的核对](条文补录13901.lean#L537) · [27](西安市献血条例.lean#L114) · [第 28 条 · 何时开始施行](条文补录002.lean#L2071) |
| [西安市社会急救医疗条例](原文/西安市社会急救医疗条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79a312d05b0d) | 31 | [1](西安市社会急救医疗条例.lean#L11) · [2](西安市社会急救医疗条例.lean#L24) · [3](西安市社会急救医疗条例.lean#L37) · [4](西安市社会急救医疗条例.lean#L51) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L935) · [第 6 条 · 职责分工事项](条文补录801.lean#L626) · [7](西安市社会急救医疗条例.lean#L65) · [8](西安市社会急救医疗条例.lean#L83) · [9](西安市社会急救医疗条例.lean#L96) · [第 10 条 · 决定审批主体](条文补录2201.lean#L363) · [第 11 条 · 行动与明示依据核对](条文补录2501.lean#L507) · [12](西安市社会急救医疗条例.lean#L109) · [第 13 条 · 阶段义务](条文补录501.lean#L15) · [14](西安市社会急救医疗条例.lean#L123) · [第 15 条 · 行动与明示依据核对](条文补录2501.lean#L520) · [16](西安市社会急救医疗条例.lean#L137) · [第 17 条 · 阶段义务](条文补录501.lean#L28) · [18](西安市社会急救医疗条例.lean#L151) · [第 19 条 · 规定要求核对](条文补录1401.lean#L585) · [20](西安市社会急救医疗条例.lean#L165) · [21](西安市社会急救医疗条例.lean#L182) · [第 22 条 · 明示主体的整句履行义务](条文补录14901.lean#L130) · [第 23 条 · 制定编制主体](条文补录2201.lean#L376) · [第 24 条 · 开展活动](条文补录1701.lean#L311) · [25](西安市社会急救医疗条例.lean#L199) · [26](西安市社会急救医疗条例.lean#L213) · [第 27 条 · 列举行为择一核对](条文补录4201.lean#L179) · [第 28 条 · 列举行为择一核对](条文补录4201.lean#L193) · [第 29 条 · 司法机关追究分支](条文补录1001.lean#L1040) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L1053) · [第 31 条 · 何时开始施行](条文补录14401.lean#L42) |
| [西安市科技创新促进条例](原文/西安市科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L731) · [第 2 条 · 地域和事项](条文补录302.lean#L31) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L828) · [第 4 条 · 职责分工事项](条文补录801.lean#L641) · [第 5 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L811) · [第 7 条 · 并列三项任务](条文补录1101.lean#L741) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 9 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L145) · [第 10 条 · 义务](行为规范001.lean#L79) · [第 11 条 · 义务](行为规范001.lean#L83) · [第 12 条 · 义务](行为规范001.lean#L87) · [第 13 条 · 会同办理](条文补录1201.lean#L780) · [14](西安市科技创新促进条例.lean#L11) · [第 15 条 · 指定主体实际经办的核对](条文补录13901.lean#L571) · [第 16 条 · 前件合读与选择办理](条文补录15301.lean#L587) · [第 17 条 · 并列两项任务](条文补录1101.lean#L754) · [第 18 条 · 会同机构与办理环节](条文补录7501.lean#L41) · [第 19 条 · 同一事项的多项并列要求](条文补录31901.lean#L8) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L233) · [第 21 条 · 工作措施与目标分列核对](条文补录10401.lean#L221) · [第 22 条 · 义务](行为规范001.lean#L91) · [第 23 条 · 义务](行为规范001.lean#L95) · [第 24 条 · 两类引用要求核对](条文补录5201.lean#L237) · [第 25 条 · 工作措施与目标分列核对](条文补录10401.lean#L240) · [第 26 条 · 社会公开](条文补录1201.lean#L793) · [第 27 条 · 政策表述与资格](条文补录1901.lean#L825) · [第 28 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L183) · [第 29 条 · 可选行为记录](条文补录9901.lean#L183) · [第 30 条 · 前件合读与选择办理](条文补录15301.lean#L605) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L839) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L853) · [第 33 条 · 健全或完善事项](条文补录1601.lean#L948) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L844) · [第 35 条 · 义务履行逐份记录核对](条文补录9101.lean#L228) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L867) · [第 37 条 · 义务](行为规范001.lean#L99) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L881) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L895) · [第 40 条 · 正向行为及其限定核对](条文补录7601.lean#L860) · [第 41 条 · 鼓励事项](条文补录1501.lean#L628) · [第 42 条 · 鼓励事项](条文补录1501.lean#L642) · [第 43 条 · 工作措施与目标分列核对](条文补录10401.lean#L259) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L909) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L923) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L937) · [第 47 条 · 制度建立和完善分项核对](条文补录7201.lean#L206) · [第 48 条 · 并列两项任务](条文补录1101.lean#L767) · [第 49 条 · 建立或设立事项](条文补录1601.lean#L961) · [第 50 条 · 工作措施与目标分列核对](条文补录10401.lean#L278) · [第 51 条 · 义务](行为规范001.lean#L103) · [第 52 条 · 许可条件与完整事项](条文补录2101.lean#L246) · [第 53 条 · 许可条件与完整事项](条文补录2101.lean#L259) · [第 54 条 · 并列三项任务](条文补录1101.lean#L780) · [第 55 条 · 明列依据与办理记录核对](条文补录14801.lean#L11) · [第 56 条 · 义务](行为规范001.lean#L107) · [第 57 条 · 义务](行为规范001.lean#L111) · [第 58 条 · 制度建立和完善分项核对](条文补录7201.lean#L221) · [第 59 条 · 义务](行为规范001.lean#L115) · [第 60 条 · 应为事项正反记录核对](条文补录9701.lean#L532) · [第 61 条 · 刑事责任分支](条文补录1001.lean#L1066) · [第 62 条 · 有外部责任规定时转引](条文补录10501.lean#L563) · [第 63 条 · 授权范围和办理记录](条文补录10901.lean#L182) · [第 64 条 · 何时开始施行](条文补录14201.lean#L814) |
| [西安市秦岭生态环境保护条例](原文/西安市秦岭生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281) | 99 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L746) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L252) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L202) · [第 4 条 · 直接负责事项](条文补录801.lean#L656) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L145) · [第 6 条 · 制度运行与推行核对](条文补录7201.lean#L236) · [第 7 条 · 支持事项](条文补录1501.lean#L656) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L951) · [第 9 条 · 列明手段与对应事项核对](条文补录9001.lean#L41) · [第 10 条 · 义务](行为规范002.lean#L792) · [第 11 条 · 分项义务](条文补录302.lean#L47) · [第 12 条 · 职责分工事项](条文补录801.lean#L671) · [13](西安市秦岭生态环境保护条例.lean#L11) · [第 14 条 · 义务](行为规范002.lean#L796) · [第 15 条 · 义务](行为规范002.lean#L800) · [第 16 条 · 加强工作](条文补录1701.lean#L324) · [第 17 条 · 加强工作力度核对](条文补录2801.lean#L403) · [第 18 条 · 义务](行为规范002.lean#L804) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L923) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L454) · [第 21 条 · 纳入或列入事项](条文补录1601.lean#L974) · [第 22 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L164) · [第 23 条 · 并列义务](条文补录401.lean#L1653) · [第 24 条 · 逐年办理](条文补录1201.lean#L806) · [第 25 条 · 适用语境与履行义务](条文补录13801.lean#L266) · [第 26 条 · 义务](行为规范002.lean#L808) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L534) · [第 28 条 · 义务](行为规范002.lean#L812) · [第 29 条 · 条件义务](条文补录401.lean#L1666) · [第 30 条 · 规划方案核对](条文补录1401.lean#L598) · [第 31 条 · 依明示要求办理](条文补录1801.lean#L376) · [第 32 条 · 行动合法性核对](条文补录2501.lean#L533) · [第 33 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L454) · [第 34 条 · 按引导语核对前两项的归属](条文补录16301.lean#L572) · [第 35 条 · 主语或事项与履行记录](条文补录10701.lean#L552) · [第 36 条 · 清单禁止适用](条文补录2001.lean#L391) · [第 37 条 · 禁止事项明示除外核对](条文补录8601.lean#L83) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L623) · [第 39 条 · 义务和选项分句分别核对](条文补录10301.lean#L76) · [第 40 条 · 办理程度核对](条文补录2501.lean#L546) · [第 41 条 · 义务](行为规范002.lean#L816) · [第 42 条 · 义务](行为规范002.lean#L820) · [第 43 条 · 明示依据与义务适用事项](条文补录25501.lean#L25) · [第 44 条 · 并列三项任务](条文补录1101.lean#L793) · [第 45 条 · 直接禁止行为](条文补录1301.lean#L936) · [第 46 条 · 义务](行为规范002.lean#L824) · [第 47 条 · 禁止行为与对象同案核对](条文补录7601.lean#L876) · [第 48 条 · 义务](行为规范002.lean#L828) · [第 49 条 · 依明示要求办理](条文补录1801.lean#L389) · [第 50 条 · 并列两项任务](条文补录1101.lean#L806) · [第 51 条 · 单独分句中的履行义务](条文补录16401.lean#L281) · [第 52 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L29) · [第 53 条 · 义务](行为规范002.lean#L832) · [第 54 条 · 明示义务主体与共同条件](条文补录27201.lean#L51) · [第 55 条 · 并列四项任务](条文补录1101.lean#L819) · [第 56 条 · 义务](行为规范002.lean#L836) · [第 57 条 · 分句条件义务](条文补录601.lean#L1288) · [第 58 条 · 明示承办与办理环节](条文补录6501.lean#L202) · [第 59 条 · 规划方案核对](条文补录1401.lean#L611) · [第 60 条 · 义务](行为规范002.lean#L840) · [第 61 条 · 义务履行逐份记录核对](条文补录9101.lean#L246) · [第 62 条 · 普遍禁止](条文补录701.lean#L313) · [第 63 条 · 各级职责](条文补录701.lean#L326) · [第 64 条 · 条件履责分支核对](条文补录3701.lean#L530) · [第 65 条 · 依明示要求办理](条文补录1801.lean#L402) · [第 66 条 · 明示办理依据核对](条文补录6301.lean#L122) · [第 67 条 · 主语或事项与履行记录](条文补录10701.lean#L570) · [第 68 条 · 报批后两项程序核对](条文补录4501.lean#L38) · [第 69 条 · 条件与规范方向核对](条文补录7001.lean#L236) · [第 70 条 · 办理程度核对](条文补录2501.lean#L559) · [第 71 条 · 义务履行逐份记录核对](条文补录9101.lean#L264) · [第 72 条 · 行动优先性核对](条文补录2501.lean#L572) · [第 73 条 · 同案履行及禁止核对](条文补录6001.lean#L310) · [第 74 条 · 分句条件义务](条文补录601.lean#L1301) · [第 75 条 · 义务](行为规范002.lean#L844) · [第 76 条 · 办理管理主体](条文补录2201.lean#L389) · [第 77 条 · 制定编制主体](条文补录2201.lean#L402) · [第 78 条 · 政策表述与事项](条文补录1901.lean#L965) · [第 79 条 · 健全或完善事项](条文补录1601.lean#L987) · [第 80 条 · 提前量](条文补录101.lean#L685) · [第 81 条 · 禁止行为](条文补录002.lean#L2271) · [第 82 条 · 工作措施与目标分列核对](条文补录14809.lean#L12) · [第 83 条 · 义务](行为规范002.lean#L848) · [第 84 条 · 义务](行为规范002.lean#L852) · [第 85 条 · 义务](行为规范002.lean#L856) · [第 86 条 · 政策表述与事项](条文补录1901.lean#L979) · [第 87 条 · 普遍禁止](条文补录701.lean#L339) · [第 88 条 · 任一情形](条文补录002.lean#L2290) · [第 89 条 · 罚款区间](条文补录002.lean#L2308) · [第 90 条 · 罚款区间](条文补录002.lean#L2323) · [第 91 条 · 罚款区间](条文补录002.lean#L2336) · [第 92 条 · 罚款区间](数值规则.lean#L779) · [第 93 条 · 单独分句中的履行义务](条文补录16401.lean#L299) · [第 94 条 · 列举情形择一核对](条文补录4201.lean#L207) · [第 95 条 · 有外部责任规定时转引](条文补录10501.lean#L582) · [第 96 条 · 刑事责任分支](条文补录1001.lean#L1079) · [第 97 条 · 指定主体实际经办的核对](条文补录13901.lean#L588) · [第 98 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L283) · [第 99 条 · 何时开始施行](条文补录14201.lean#L828) |
| [西安市统计管理条例](原文/西安市统计管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79affda20685) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L791) · [第 2 条 · 并列禁止记录核对](条文补录10101.lean#L232) · [第 3 条 · 按分工核对职责与配合记录](条文补录12601.lean#L59) · [第 4 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L246) · [第 5 条 · 并列主体权利核对](条文补录5401.lean#L81) · [第 6 条 · 同一办理主体的机构身份与职责记录](条文补录17601.lean#L46) · [7](西安市统计管理条例.lean#L11) · [8](西安市统计管理条例.lean#L26) · [9](西安市统计管理条例.lean#L41) · [10](西安市统计管理条例.lean#L56) · [第 11 条 · 义务](行为规范002.lean#L863) · [第 12 条 · 义务履行逐份记录核对](条文补录9101.lean#L282) · [第 13 条 · 可选办理依据核对](条文补录6301.lean#L138) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L480) · [第 15 条 · 单类引用要求核对](条文补录5201.lean#L282) · [第 16 条 · 分项义务](条文补录302.lean#L110) · [第 17 条 · 单字义务词与前件与履行记录](条文补录18301.lean#L264) · [第 18 条 · 衔接关系核对](条文补录2701.lean#L493) · [第 19 条 · 适用语境与行使权利](条文补录13801.lean#L283) · [第 20 条 · 单独分句中的禁止行为](条文补录16401.lean#L317) · [第 21 条 · 单独分句中的履行义务](条文补录16401.lean#L335) · [第 22 条 · 同案两步履行核对](条文补录6001.lean#L325) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L962) · [第 24 条 · 普遍禁止](条文补录701.lean#L352) · [第 25 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L282) · [第 26 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L300) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L641) · [第 28 条 · 明列依据与办理记录核对](条文补录7401.lean#L356) · [第 29 条 · 明示公职主体的承办范围](条文补录23601.lean#L10) · [第 30 条 · 单字义务词与办理场合与履行记录](条文补录18301.lean#L318) · [第 31 条 · 日数余量](条文补录002.lean#L2364) · [第 32 条 · 文书及材料核对](条文补录3001.lean#L116) · [第 33 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L336) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L1118) · [第 35 条 · 罚款区间](条文补录002.lean#L2378) · [第 36 条 · 罚款区间](数值规则.lean#L809) · [第 37 条 · 单独分句中的履行义务](条文补录16401.lean#L353) · [第 38 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L300) · [第 39 条 · 明示前提的承办核对](条文补录10601.lean#L148) · [第 40 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L281) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L1131) · [第 42 条 · 何时开始施行](条文补录14201.lean#L873) |
| [西安市蔬菜基地管理条例](原文/西安市蔬菜基地管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ca43766b58) | 28 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L47) · [第 2 条 · 义务限定核对·依据或标准](条文补录10001.lean#L285) · [第 3 条 · 义务](行为规范002.lean#L897) · [第 4 条 · 直接负责事项](条文补录801.lean#L716) · [第 5 条 · 并列主体义务核对](条文补录5401.lean#L95) · [第 6 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L87) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L415) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L401) · [9](西安市蔬菜基地管理条例.lean#L11) · [第 10 条 · 并列行为核对](条文补录2301.lean#L530) · [第 11 条 · 并列三项任务](条文补录1101.lean#L923) · [第 12 条 · 义务](行为规范002.lean#L901) · [第 13 条 · 义务](行为规范002.lean#L905) · [第 14 条 · 禁止](行为规范002.lean#L909) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L651) · [第 16 条 · 按明文援引核对办理](条文补录9401.lean#L259) · [第 17 条 · 条件下的义务与禁止](条文补录601.lean#L1340) · [第 18 条 · 与字限定与同案行为核对](条文补录8101.lean#L131) · [第 19 条 · 禁止事项正反记录核对](条文补录9701.lean#L552) · [第 20 条 · 禁止行为](条文补录002.lean#L2406) · [第 21 条 · 同版引条前件](条文补录10201.lean#L102) · [第 22 条 · 责令事项及前提核对](条文补录13701.lean#L263) · [第 23 条 · 明列前提下的处理依据转引核对](条文补录17101.lean#L11) · [第 24 条 · 明示承办与办理环节](条文补录6501.lean#L218) · [第 25 条 · 列举行为处分核对](条文补录3401.lean#L124) · [第 26 条 · 分句前提与独立义务核查](条文补录19701.lean#L79) · [第 27 条 · 司法机关追究分支](条文补录1001.lean#L1157) · [第 28 条 · 何时开始施行](条文补录14201.lean#L921) |
| [西安市销售燃放烟花爆竹安全管理条例](原文/西安市销售燃放烟花爆竹安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284916dd081a) | 20 | [1](西安市销售燃放烟花爆竹安全管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录302.lean#L298) · [第 3 条 · 直接负责事项](条文补录801.lean#L746) · [4](西安市销售燃放烟花爆竹安全管理条例.lean#L24) · [5](西安市销售燃放烟花爆竹安全管理条例.lean#L40) · [6](西安市销售燃放烟花爆竹安全管理条例.lean#L53) · [7](西安市销售燃放烟花爆竹安全管理条例.lean#L67) · [8](西安市销售燃放烟花爆竹安全管理条例.lean#L81) · [9](西安市销售燃放烟花爆竹安全管理条例.lean#L94) · [10](西安市销售燃放烟花爆竹安全管理条例.lean#L107) · [11](西安市销售燃放烟花爆竹安全管理条例.lean#L122) · [12](西安市销售燃放烟花爆竹安全管理条例.lean#L135) · [第 13 条 · 适用语境与履行义务](条文补录13801.lean#L317) · [第 14 条 · 罚款区间](条文补录002.lean#L2500) · [第 15 条 · 罚款区间](条文补录003.lean#L14) · [第 16 条 · 罚款区间](数值规则.lean#L850) · [第 17 条 · 刑事责任分支](条文补录1001.lean#L1196) · [18](西安市销售燃放烟花爆竹安全管理条例.lean#L148) · [19](西安市销售燃放烟花爆竹安全管理条例.lean#L161) · [第 20 条 · 何时开始施行](条文补录14401.lean#L56) |
| [西安市集中供热条例](原文/西安市集中供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8) | 80 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L246) · [第 2 条 · 地域和事项](条文补录302.lean#L351) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L146) · [第 4 条 · 并列原则核对](条文补录1401.lean#L637) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L75) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L1026) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L993) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L202) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L1039) · [第 10 条 · 条件义务](条文补录402.lean#L28) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L924) · [第 12 条 · 阶段义务](条文补录501.lean#L808) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L1405) · [第 14 条 · 条件与规范方向核对](条文补录7001.lean#L266) · [第 15 条 · 分句条件义务](条文补录601.lean#L1418) · [16](西安市集中供热条例.lean#L11) · [第 17 条 · 工作日数余量](条文补录003.lean#L163) · [第 18 条 · 单类引用要求核对](条文补录5201.lean#L312) · [第 19 条 · 标准规范核对](条文补录1401.lean#L650) · [第 20 条 · 日数余量](条文补录003.lean#L177) · [第 21 条 · 制度运行与推行核对](条文补录7201.lean#L281) · [第 22 条 · 办理管理主体](条文补录2201.lean#L454) · [第 23 条 · 全部条件](条文补录003.lean#L192) · [第 24 条 · 义务](行为规范002.lean#L981) · [第 25 条 · 办理管理主体](条文补录2201.lean#L467) · [第 26 条 · 与字限定与同案行为核对](条文补录8101.lean#L146) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L572) · [第 28 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L327) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L285) · [第 30 条 · 义务和义务分句分别核对](条文补录10301.lean#L92) · [第 31 条 · 提前量](条文补录101.lean#L799) · [第 32 条 · 义务](行为规范002.lean#L985) · [第 33 条 · 条件许可行为](条文补录901.lean#L610) · [第 34 条 · 分句条件义务](条文补录601.lean#L1431) · [第 35 条 · 并列行为核对](条文补录2301.lean#L544) · [第 36 条 · 明列事项的承办核对](条文补录10601.lean#L165) · [第 37 条 · 义务](行为规范002.lean#L989) · [第 38 条 · 立即办理](条文补录1201.lean#L910) · [第 39 条 · 义务](行为规范002.lean#L993) · [第 40 条 · 条件义务](条文补录402.lean#L41) · [第 41 条 · 工作日数余量](条文补录003.lean#L212) · [第 42 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L77) · [第 43 条 · 工作日数余量](条文补录003.lean#L226) · [第 44 条 · 阶段义务](条文补录501.lean#L821) · [第 45 条 · 工作日数余量](条文补录003.lean#L239) · [第 46 条 · 事项发生阶段核对](条文补录7001.lean#L281) · [第 47 条 · 逐项禁令核对](条文补录4301.lean#L108) · [第 48 条 · 义务限定核对·依据或标准](条文补录10001.lean#L348) · [第 49 条 · 条件义务](条文补录402.lean#L54) · [第 50 条 · 任一情形](条文补录003.lean#L253) · [第 51 条 · 明列经办方与办理记录](条文补录12401.lean#L87) · [第 52 条 · 义务](行为规范002.lean#L997) · [第 53 条 · 正向行为及其限定核对](条文补录7601.lean#L940) · [第 54 条 · 义务](行为规范002.lean#L1001) · [55](西安市集中供热条例.lean#L25) · [第 56 条 · 义务](行为规范002.lean#L1005) · [第 57 条 · 首项核对明列禁止](条文补录17501.lean#L96) · [第 58 条 · 阶段义务](条文补录501.lean#L834) · [第 59 条 · 义务](行为规范002.lean#L1009) · [第 60 条 · 并列两项任务](条文补录1101.lean#L962) · [第 61 条 · 义务](行为规范002.lean#L1013) · [第 62 条 · 义务](行为规范002.lean#L1017) · [第 63 条 · 工作日数余量](条文补录003.lean#L269) · [第 64 条 · 分项义务](条文补录302.lean#L367) · [第 65 条 · 分项义务](条文补录302.lean#L388) · [第 66 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L488) · [第 67 条 · 罚款区间](数值规则.lean#L876) · [第 68 条 · 罚款区间](条文补录003.lean#L282) · [第 69 条 · 罚款区间](条文补录003.lean#L300) · [第 70 条 · 罚款区间](条文补录003.lean#L313) · [第 71 条 · 罚款区间](条文补录003.lean#L326) · [第 72 条 · 罚款区间](条文补录003.lean#L339) · [第 73 条 · 罚款区间](条文补录003.lean#L352) · [第 74 条 · 罚款区间](条文补录003.lean#L365) · [第 75 条 · 组织实施主体](条文补录2201.lean#L480) · [第 76 条 · 单独分句中的履行义务](条文补录16401.lean#L443) · [第 77 条 · 刑事责任分支](条文补录1001.lean#L1222) · [第 78 条 · 另有规定援引核对](条文补录8001.lean#L146) · [第 79 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L505) · [第 80 条 · 何时开始施行](条文补录14201.lean#L966) |
| [西安市预防和制止家庭暴力条例](原文/西安市预防和制止家庭暴力条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba1772b49) | 23 | [1](西安市预防和制止家庭暴力条例.lean#L11) · [第 2 条 · 地域和事项](条文补录302.lean#L408) · [3](西安市预防和制止家庭暴力条例.lean#L24) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L1053) · [第 5 条 · 加强工作](条文补录1701.lean#L389) · [第 6 条 · 直接负责事项](条文补录801.lean#L776) · [7](西安市预防和制止家庭暴力条例.lean#L38) · [第 8 条 · 分项义务](条文补录302.lean#L424) · [第 9 条 · 分项义务](条文补录302.lean#L442) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L468) · [第 11 条 · 义务与禁止](条文补录601.lean#L1444) · [第 12 条 · 分句条件义务](条文补录601.lean#L1457) · [13](西安市预防和制止家庭暴力条例.lean#L52) · [14](西安市预防和制止家庭暴力条例.lean#L65) · [第 15 条 · 义务](行为规范001.lean#L200) · [第 16 条 · 分项义务](条文补录302.lean#L460) · [第 17 条 · 条件义务](条文补录402.lean#L80) · [18](西安市预防和制止家庭暴力条例.lean#L78) · [第 19 条 · 鼓励事项](条文补录1501.lean#L712) · [20](西安市预防和制止家庭暴力条例.lean#L91) · [21](西安市预防和制止家庭暴力条例.lean#L104) · [22](西安市预防和制止家庭暴力条例.lean#L117) · [第 23 条 · 何时开始施行](条文补录14401.lean#L70) |
| [西安市黑河引水系统保护条例](原文/西安市黑河引水系统保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e019193468c0a42d6) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L881) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L210) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L221) · [第 4 条 · 按分工核对职责与协同记录](条文补录12601.lean#L91) · [第 5 条 · 义务](行为规范002.lean#L1039) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L86) · [第 7 条 · 列明范围的单向归入](条文补录19401.lean#L110) · [第 8 条 · 列举事项的分项归属](条文补录12801.lean#L114) · [第 9 条 · 禁止行为](条文补录003.lean#L422) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L1066) · [第 11 条 · 对字限定与同案行为核对](条文补录8101.lean#L161) · [12](西安市黑河引水系统保护条例.lean#L11) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L1079) · [第 14 条 · 必经手续要求](条文补录3501.lean#L153) · [第 15 条 · 及时办理](条文补录1201.lean#L936) · [第 16 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L113) · [第 17 条 · 禁止行为](条文补录003.lean#L441) · [第 18 条 · 清单禁止适用](条文补录2001.lean#L447) · [第 19 条 · 清单禁止适用](条文补录2001.lean#L461) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L1092) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L1105) · [第 22 条 · 明列依据与办理记录核对](条文补录7401.lean#L431) · [第 23 条 · 列举前两项归类核对](条文补录6101.lean#L266) · [第 24 条 · 义务](行为规范002.lean#L1043) · [第 25 条 · 义务](行为规范002.lean#L1047) · [第 26 条 · 明示依据与义务适用事项](条文补录25501.lean#L57) · [第 27 条 · 罚款区间](条文补录003.lean#L463) · [第 28 条 · 罚款区间](数值规则.lean#L902) · [第 29 条 · 罚款区间](条文补录003.lean#L476) · [第 30 条 · 罚款区间](条文补录003.lean#L489) · [第 31 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L353) · [第 32 条 · 罚款区间](条文补录003.lean#L502) · [第 33 条 · 罚款区间](条文补录003.lean#L515) · [第 34 条 · 单独分句中的履行义务](条文补录16401.lean#L461) · [第 35 条 · 司法机关追究分支](条文补录1001.lean#L1235) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L1248) · [第 37 条 · 何时开始施行](条文补录14201.lean#L997) |
| [西安市企业民主管理条例](原文/西安市企业民主管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 义务](行为规范001.lean#L319) · [第 4 条 · 支持职责核对](条文补录2801.lean#L26) · [第 5 条 · 机构身份与职责记录](条文补录13401.lean#L28) · [第 6 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 7 条 · 义务](行为规范001.lean#L323) · [第 8 条 · 义务](行为规范001.lean#L327) · [第 9 条 · 机构定位的正向归入](条文补录21201.lean#L34) · [第 10 条 · 数量上限](条文补录101.lean#L44) · [第 11 条 · 义务](行为规范001.lean#L331) · [第 12 条 · 可选行为记录](条文补录9901.lean#L12) · [第 13 条 · 过半数](条文补录101.lean#L56) · [第 14 条 · 逐项权利核对](条文补录4301.lean#L12) · [第 15 条 · 分项义务](条文补录301.lean#L119) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 17 条 · 权利行使正反记录核对](条文补录9701.lean#L72) · [第 18 条 · 比例下限](条文补录101.lean#L71) · [第 19 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 20 条 · 过半数](条文补录101.lean#L86) · [第 21 条 · 清单职权适用](条文补录2001.lean#L111) · [第 22 条 · 清单职权适用](条文补录2001.lean#L125) · [第 23 条 · 清单职权适用](条文补录2001.lean#L139) · [第 24 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 25 条 · 分项义务](条文补录301.lean#L139) · [第 26 条 · 可选组织及规划](条文补录3101.lean#L26) · [第 27 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 28 条 · 义务](行为规范001.lean#L335) · [第 29 条 · 清单义务适用](条文补录2001.lean#L153) · [第 30 条 · 清单许可适用](条文补录2001.lean#L167) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 32 条 · 可选申请及提议](条文补录3101.lean#L40) · [第 33 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 34 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 35 条 · 按项核对可选方式](条文补录9301.lean#L12) · [第 36 条 · 日数余量](条文补录001.lean#L253) · [第 37 条 · 分句条件义务](条文补录601.lean#L79) · [第 38 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 39 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 40 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 41 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 42 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 43 条 · 同句分段核对义务与可选行为](条文补录13001.lean#L12) · [第 44 条 · 比例要求的包含式下限](条文补录11701.lean#L11) · [第 45 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 46 条 · 并列行为核对](条文补录2301.lean#L54) · [第 47 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 48 条 · 罚款区间](数值规则.lean#L66) · [第 49 条 · 责令事项核对](条文补录2601.lean#L12) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 51 条 · 阶段义务](条文补录501.lean#L80) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 54 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 55 条 · 何时开始施行](条文补录14201.lean#L59) |
| [西安市会展业促进条例](原文/西安市会展业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def527b018e54c1a5b37c7a) | 47 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 同版术语与属类核对](条文补录10801.lean#L29) · [第 3 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 4 条 · 并列原则核对](条文补录1401.lean#L52) · [第 5 条 · 义务](行为规范001.lean#L342) · [第 6 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L27) · [第 7 条 · 义务](行为规范001.lean#L346) · [第 8 条 · 义务](行为规范001.lean#L350) · [第 9 条 · 条件许可行为](条文补录901.lean#L51) · [第 10 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 12 条 · 义务](行为规范001.lean#L354) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 15 条 · 义务](行为规范001.lean#L358) · [第 16 条 · 义务](行为规范001.lean#L362) · [第 17 条 · 义务](行为规范001.lean#L366) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 19 条 · 义务](行为规范001.lean#L370) · [第 20 条 · 结合情形核对](条文补录2701.lean#L51) · [第 21 条 · 义务](行为规范001.lean#L374) · [第 22 条 · 支持事项](条文补录1501.lean#L110) · [第 23 条 · 鼓励事项](条文补录1501.lean#L124) · [第 24 条 · 义务](行为规范001.lean#L378) · [第 25 条 · 鼓励事项](条文补录1501.lean#L138) · [第 26 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 27 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 28 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 30 条 · 禁止行为与对象同案核对](条文补录7601.lean#L92) · [第 31 条 · 参照事件与行动次序核对](条文补录8201.lean#L11) · [第 32 条 · 义务](行为规范001.lean#L382) · [第 33 条 · 义务](行为规范001.lean#L386) · [第 34 条 · 办理管理主体](条文补录2201.lean#L64) · [第 35 条 · 全部条件](条文补录001.lean#L266) · [第 36 条 · 禁止行为](条文补录001.lean#L283) · [第 37 条 · 标准规范核对](条文补录1401.lean#L65) · [第 38 条 · 义务](行为规范001.lean#L390) · [第 39 条 · 并列行为核对](条文补录2301.lean#L68) · [第 40 条 · 义务](行为规范001.lean#L394) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 42 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 44 条 · 有外部责任规定时转引](条文补录10501.lean#L69) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 46 条 · 授权范围和办理记录](条文补录10901.lean#L29) · [第 47 条 · 何时开始施行](条文补录001.lean#L302) |
| [西安市住房公积金管理条例](原文/西安市住房公积金管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L163) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 机构定位的正向归入](条文补录21201.lean#L56) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 6 条 · 并列主体权利核对](条文补录5401.lean#L25) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 8 条 · 分项义务](条文补录301.lean#L179) · [第 9 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 10 条 · 分项义务](条文补录301.lean#L207) · [第 11 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 12 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L29) · [第 13 条 · 行动与明示依据核对](条文补录2501.lean#L91) · [第 14 条 · 日数余量](条文补录001.lean#L315) · [第 15 条 · 期限余量](数值规则.lean#L79) · [第 16 条 · 分句条件义务](条文补录601.lean#L92) · [第 17 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 18 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 19 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 20 条 · 义务与禁止](条文补录601.lean#L105) · [第 21 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L11) · [第 22 条 · 条件义务](条文补录401.lean#L106) · [第 23 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 24 条 · 可选行为记录](条文补录9901.lean#L31) · [第 25 条 · 必经手续要求](条文补录3501.lean#L27) · [第 26 条 · 工作日数余量](条文补录001.lean#L329) · [第 27 条 · 工作日数余量](条文补录001.lean#L343) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 30 条 · 单类引用要求核对](条文补录5201.lean#L42) · [第 31 条 · 义务](行为规范001.lean#L401) · [第 32 条 · 义务](行为规范001.lean#L405) · [第 33 条 · 义务限定核对·所涉对象](条文补录10001.lean#L12) · [第 34 条 · 义务](行为规范001.lean#L409) · [第 35 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L33) · [第 36 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 37 条 · 周期办理](条文补录1201.lean#L65) · [第 38 条 · 并列公开核对](条文补录2301.lean#L82) · [第 39 条 · 条件许可行为](条文补录901.lean#L64) · [第 40 条 · 办理程度核对](条文补录2501.lean#L104) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 42 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L45) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 44 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 45 条 · 罚款区间](条文补录001.lean#L357) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 47 条 · 条件许可行为](条文补录901.lean#L77) · [第 48 条 · 通知告知要求](条文补录2401.lean#L37) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 50 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 51 条 · 何时开始施行](条文补录14201.lean#L73) |
| [西安市体育经营活动管理条例](原文/西安市体育经营活动管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79add58a5ca3) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 两类引用要求核对](条文补录5201.lean#L57) · [第 3 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L12) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 5 条 · 职责分工事项](条文补录801.lean#L41) · [第 6 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [第 7 条 · 全部条件](条文补录001.lean#L372) · [第 8 条 · 分句条件义务](条文补录601.lean#L131) · [第 9 条 · 义务](行为规范001.lean#L416) · [第 10 条 · 禁止](行为规范001.lean#L420) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 12 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 13 条 · 义务和禁令分句分别核对](条文补录10301.lean#L28) · [第 14 条 · 加强工作](条文补录1701.lean#L51) · [第 15 条 · 单项禁止记录核对](条文补录10101.lean#L52) · [第 16 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L29) · [第 17 条 · 分项义务](条文补录301.lean#L238) · [第 18 条 · 义务](行为规范001.lean#L424) · [第 19 条 · 逐项权利行使核对](条文补录7901.lean#L47) · [第 20 条 · 逐项可选行为核对](条文补录7901.lean#L65) · [第 21 条 · 分项义务](条文补录301.lean#L259) · [第 22 条 · 罚款区间](条文补录001.lean#L390) · [第 23 条 · 罚款区间](数值规则.lean#L92) · [第 24 条 · 条件权利行使](条文补录901.lean#L90) · [第 25 条 · 条件许可行为](条文补录901.lean#L103) · [第 26 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 27 条 · 司法机关追究分支](条文补录1001.lean#L195) · [第 28 条 · 何时开始施行](条文补录14201.lean#L87) |
| [西安市保护消费者合法权益条例](原文/西安市保护消费者合法权益条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L40) · [第 3 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 4 条 · 并列两项任务](条文补录1101.lean#L39) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 6 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L9) · [第 7 条 · 条件权利行使](条文补录901.lean#L116) · [第 8 条 · 主体权利行使](条文补录901.lean#L129) · [第 9 条 · 条件权利行使](条文补录901.lean#L142) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 11 条 · 义务与禁止](条文补录601.lean#L144) · [第 12 条 · 单字义务词与办理场合与履行记录](条文补录18301.lean#L30) · [第 13 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L79) · [第 14 条 · 任一情形](条文补录001.lean#L403) · [第 15 条 · 分项义务](条文补录301.lean#L278) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 17 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 18 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 19 条 · 义务与禁止](条文补录601.lean#L157) · [第 20 条 · 禁止行为](条文补录001.lean#L421) · [第 21 条 · 日数余量](条文补录001.lean#L438) · [第 22 条 · 赔偿和致损归属核对](条文补录13701.lean#L29) · [第 23 条 · 条件义务](条文补录401.lean#L119) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 25 条 · 行动合法性核对](条文补录2501.lean#L117) · [第 26 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 27 条 · 主体许可行为](条文补录901.lean#L155) · [第 28 条 · 义务](行为规范001.lean#L431) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 30 条 · 可选组织及规划](条文补录3101.lean#L54) · [第 31 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L8) · [第 32 条 · 日数余量](条文补录001.lean#L452) · [第 33 条 · 期限余量](数值规则.lean#L105) · [第 34 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 35 条 · 并列行为核对](条文补录2301.lean#L96) · [第 36 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 37 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 38 条 · 法律法规转致](条文补录1001.lean#L208) · [第 39 条 · 同版引条前件](条文补录10201.lean#L12) · [第 40 条 · 责令事项核对](条文补录2601.lean#L26) · [第 41 条 · 有外部责任规定时转引](条文补录10501.lean#L88) · [第 42 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 44 条 · 参照执行与事项核对](条文补录8501.lean#L39) · [第 45 条 · 何时开始施行](条文补录14201.lean#L104) |
| [西安市养老服务促进条例](原文/西安市养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78) | 76 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L475) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 6 条 · 村居委员会职责](条文补录701.lean#L40) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 8 条 · 办理程度核对](条文补录2501.lean#L130) · [第 9 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L532) · [第 11 条 · 义务](行为规范001.lean#L536) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 14 条 · 无偿办理](条文补录1201.lean#L104) · [第 15 条 · 制定文件](条文补录1601.lean#L116) · [第 16 条 · 义务](行为规范001.lean#L540) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 18 条 · 推动职责核对](条文补录2801.lean#L52) · [第 19 条 · 禁止](行为规范001.lean#L544) · [第 20 条 · 同版术语与属类核对](条文补录10801.lean#L46) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 22 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 23 条 · 加强工作](条文补录1701.lean#L64) · [第 24 条 · 并列两项任务](条文补录1101.lean#L65) · [第 25 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 26 条 · 村居委员会职责](条文补录701.lean#L53) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 30 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 31 条 · 义务](行为规范001.lean#L548) · [第 32 条 · 义务](行为规范001.lean#L552) · [第 33 条 · 义务](行为规范001.lean#L556) · [第 34 条 · 可选行为记录](条文补录9901.lean#L50) · [第 35 条 · 义务](行为规范001.lean#L560) · [第 36 条 · 义务](行为规范001.lean#L564) · [第 37 条 · 公示公开要求](条文补录2401.lean#L76) · [第 38 条 · 义务](行为规范001.lean#L568) · [第 39 条 · 义务](行为规范001.lean#L572) · [第 40 条 · 并列行为核对](条文补录2301.lean#L124) · [第 41 条 · 可选行为逐份记录核对](条文补录9101.lean#L66) · [第 42 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 43 条 · 推进职责核对](条文补录2801.lean#L65) · [第 44 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 45 条 · 鼓励与支持事项](条文补录1501.lean#L166) · [第 46 条 · 明示主体的整句选择办理](条文补录14901.lean#L62) · [第 47 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 48 条 · 同一办理主体的机构身份与职责记录](条文补录17601.lean#L10) · [第 49 条 · 义务](行为规范001.lean#L576) · [第 50 条 · 办理程度核对](条文补录2501.lean#L143) · [第 51 条 · 比例下限](条文补录101.lean#L135) · [第 52 条 · 并列两项任务](条文补录1101.lean#L78) · [第 53 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 54 条 · 义务](行为规范001.lean#L580) · [第 55 条 · 建立与健全事项](条文补录1601.lean#L155) · [第 56 条 · 遵照依据核对](条文补录2701.lean#L103) · [第 57 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 58 条 · 主体许可行为](条文补录901.lean#L194) · [第 59 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 60 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 61 条 · 并列三项任务](条文补录1101.lean#L91) · [第 62 条 · 并列两项任务](条文补录1101.lean#L104) · [第 63 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L69) · [第 64 条 · 并列三项任务](条文补录1101.lean#L117) · [第 65 条 · 义务](行为规范001.lean#L584) · [第 66 条 · 义务](行为规范001.lean#L588) · [第 67 条 · 义务](行为规范001.lean#L592) · [第 68 条 · 依指定依据办理](条文补录1201.lean#L117) · [第 69 条 · 机关承办候选逐项核对](条文补录6601.lean#L42) · [第 70 条 · 罚款区间](数值规则.lean#L131) · [第 71 条 · 处罚条件及认定核对](条文补录13701.lean#L47) · [第 72 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 73 条 · 另有规定援引核对](条文补录8001.lean#L86) · [第 74 条 · 本法规术语与完整定义的双向比对](条文补录14805.lean#L12) · [第 75 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 76 条 · 何时开始施行](条文补录14201.lean#L149) |
| [西安市反餐饮浪费条例](原文/西安市反餐饮浪费条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024faf01860bb8e4aa3e61) | 37 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L574) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 4 条 · 鼓励与支持事项](条文补录1501.lean#L180) · [第 5 条 · 并列六项任务](条文补录1101.lean#L130) · [第 6 条 · 义务](行为规范001.lean#L638) · [第 7 条 · 义务](行为规范001.lean#L642) · [第 8 条 · 义务](行为规范001.lean#L646) · [第 9 条 · 并列三项任务](条文补录1101.lean#L143) · [第 10 条 · 各级职责](条文补录701.lean#L66) · [第 11 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 12 条 · 鼓励事项](条文补录1501.lean#L194) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 14 条 · 办理程度核对](条文补录2501.lean#L156) · [第 15 条 · 清单义务适用](条文补录2001.lean#L181) · [第 16 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 17 条 · 按项核对政策支持](条文补录9301.lean#L46) · [第 18 条 · 条件义务](条文补录401.lean#L236) · [第 19 条 · 义务](行为规范001.lean#L650) · [第 20 条 · 按项核对政策支持](条文补录9301.lean#L63) · [第 21 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 22 条 · 并列行为核对](条文补录2301.lean#L138) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 25 条 · 义务](行为规范001.lean#L654) · [第 26 条 · 分句条件义务](条文补录601.lean#L300) · [第 27 条 · 建立与健全事项](条文补录1601.lean#L207) · [第 28 条 · 行动合法性核对](条文补录2501.lean#L169) · [第 29 条 · 普遍禁止](条文补录701.lean#L79) · [第 30 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 31 条 · 罚款区间](数值规则.lean#L166) · [第 32 条 · 责令事项核对](条文补录2601.lean#L54) · [第 33 条 · 罚款区间](条文补录001.lean#L1002) · [第 34 条 · 有外部责任规定时转引](条文补录10501.lean#L126) · [第 35 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 36 条 · 指定主体实际经办的核对](条文补录13901.lean#L112) · [第 37 条 · 何时开始施行](条文补录14201.lean#L177) |
| [西安市土地储备条例](原文/西安市土地储备条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa47d2eb1a7e) | 24 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L72) · [第 3 条 · 职责分工事项](条文补录801.lean#L116) · [第 4 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 5 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 6 条 · 明示前提的承办核对](条文补录10601.lean#L63) · [第 7 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 8 条 · 按项核对办理规定](条文补录9301.lean#L97) · [第 9 条 · 已有规定转致核对](条文补录3301.lean#L12) · [第 10 条 · 办理管理主体](条文补录2201.lean#L103) · [第 11 条 · 义务](行为规范001.lean#L691) · [第 12 条 · 义务](行为规范001.lean#L695) · [第 13 条 · 义务限定核对·行为方式](条文补录10001.lean#L75) · [第 14 条 · 按项核对办理规定](条文补录9301.lean#L114) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L233) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 18 条 · 监督主体与受监督对象](条文补录23201.lean#L8) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 20 条 · 罚款区间](数值规则.lean#L206) · [第 21 条 · 阶段义务](条文补录501.lean#L119) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L351) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 24 条 · 何时开始施行](条文补录14201.lean#L225) |
| [西安市地下水条例](原文/西安市地下水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d40d5fa282b) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L590) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 4 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L246) · [第 6 条 · 分工和明示地域核对](条文补录6801.lean#L10) · [第 7 条 · 组织开展活动](条文补录1701.lean#L90) · [第 8 条 · 鼓励职责核对](条文补录2801.lean#L78) · [第 9 条 · 并列两项任务](条文补录1101.lean#L156) · [第 10 条 · 公示公开要求](条文补录2401.lean#L89) · [第 11 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 12 条 · 适应关系核对](条文补录2701.lean#L116) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 14 条 · 授权范围和办理记录](条文补录10901.lean#L46) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 16 条 · 义务](行为规范001.lean#L19) · [第 17 条 · 分句条件义务](条文补录601.lean#L339) · [第 18 条 · 义务](行为规范001.lean#L23) · [第 19 条 · 及时办理](条文补录1201.lean#L143) · [第 20 条 · 并列禁止记录核对](条文补录10101.lean#L72) · [第 21 条 · 义务与禁止](条文补录601.lean#L352) · [第 22 条 · 分项义务](条文补录301.lean#L607) · [第 23 条 · 加强工作](条文补录1701.lean#L103) · [第 24 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [第 25 条 · 义务](行为规范001.lean#L27) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L365) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 28 条 · 首项核对明列禁止](条文补录17501.lean#L33) · [第 29 条 · 义务](行为规范001.lean#L31) · [第 30 条 · 周期办理](条文补录1201.lean#L156) · [第 31 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L377) · [第 33 条 · 有外部责任规定时转引](条文补录10501.lean#L145) · [第 34 条 · 授权范围和办理记录](条文补录10901.lean#L63) · [第 35 条 · 何时开始施行](条文补录14201.lean#L239) |
| [西安市地方立法条例](原文/西安市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f) | 88 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 明列依据与办理记录核对](条文补录7401.lean#L101) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 5 条 · 并列两项任务](条文补录1101.lean#L169) · [第 6 条 · 许可条件与依据](条文补录2101.lean#L90) · [第 7 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 8 条 · 按项核对地方立法事项](条文补录9301.lean#L131) · [第 9 条 · 可选决策程序](条文补录3101.lean#L82) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 11 条 · 办理程度核对](条文补录2501.lean#L182) · [第 12 条 · 办理管理主体](条文补录2201.lean#L116) · [第 13 条 · 义务](行为规范001.lean#L702) · [第 14 条 · 可选办理依据核对](条文补录6301.lean#L10) · [第 15 条 · 行动时效性核对](条文补录2501.lean#L195) · [第 16 条 · 组织开展职责核对](条文补录2801.lean#L91) · [第 17 条 · 分句条件义务](条文补录601.lean#L378) · [第 18 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 20 条 · 可选委托、授权及邀请](条文补录3101.lean#L96) · [第 21 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 22 条 · 派员职责核对](条文补录2801.lean#L104) · [第 23 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 25 条 · 可选议事与提交程序](条文补录3101.lean#L110) · [第 26 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L124) · [第 28 条 · 过半数](条文补录101.lean#L173) · [第 29 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 30 条 · 条件义务](条文补录401.lean#L314) · [第 31 条 · 日数提前量核对](条文补录3201.lean#L54) · [第 32 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L96) · [第 33 条 · 可选议事与提交程序](条文补录3101.lean#L138) · [第 34 条 · 可选事项正反记录核对](条文补录9701.lean#L152) · [第 35 条 · 可选行为记录](条文补录9901.lean#L69) · [第 36 条 · 可选委托、授权及邀请](条文补录3101.lean#L152) · [第 37 条 · 派员职责核对](条文补录2801.lean#L117) · [第 38 条 · 条件义务](条文补录401.lean#L327) · [第 39 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 40 条 · 阶段义务](条文补录501.lean#L132) · [第 41 条 · 报告报送要求](条文补录2401.lean#L102) · [第 42 条 · 数量下限](条文补录101.lean#L186) · [第 43 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 44 条 · 事前授权分支核对](条文补录3701.lean#L96) · [第 45 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 46 条 · 过半数](条文补录101.lean#L198) · [第 47 条 · 可选决策程序](条文补录3101.lean#L166) · [第 48 条 · 可选办理方式](条文补录3101.lean#L180) · [第 49 条 · 条件下的两项义务](条文补录601.lean#L391) · [第 50 条 · 可选申请及提议](条文补录3101.lean#L194) · [第 51 条 · 及时办理](条文补录1201.lean#L169) · [第 52 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 53 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 54 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 55 条 · 决定审批主体](条文补录2201.lean#L129) · [第 56 条 · 转引依据与办理记录](条文补录13501.lean#L42) · [第 57 条 · 过半数](条文补录101.lean#L213) · [第 58 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 59 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 60 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 61 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 62 条 · 条件义务](条文补录401.lean#L340) · [第 63 条 · 必经手续要求](条文补录3501.lean#L55) · [第 64 条 · 直接负责事项](条文补录801.lean#L131) · [第 65 条 · 义务](行为规范001.lean#L706) · [第 66 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 67 条 · 主体许可行为](条文补录901.lean#L233) · [第 68 条 · 义务](行为规范001.lean#L710) · [第 69 条 · 义务](行为规范001.lean#L714) · [第 70 条 · 义务](行为规范001.lean#L718) · [第 71 条 · 单项禁止记录核对](条文补录10101.lean#L92) · [第 72 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 73 条 · 衔接关系核对](条文补录2701.lean#L142) · [第 74 条 · 制定编制主体](条文补录2201.lean#L142) · [第 75 条 · 本市两类规范的地域范围](条文补录29301.lean#L8) · [第 76 条 · 本市法规与规章的效力位阶](条文补录29301.lean#L23) · [第 77 条 · 但书及除外情形与一般规则](条文补录23301.lean#L8) · [第 78 条 · 期限余量](数值规则.lean#L219) · [第 79 条 · 日数余量](条文补录001.lean#L1091) · [第 80 条 · 任一情形](条文补录001.lean#L1104) · [第 81 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 82 条 · 同一记录办理事项核对](条文补录6701.lean#L235) · [第 83 条 · 条件许可行为](条文补录901.lean#L246) · [第 84 条 · 遵照依据核对](条文补录2701.lean#L155) · [第 85 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 86 条 · 义务](行为规范001.lean#L722) · [第 87 条 · 义务](行为规范001.lean#L726) · [第 88 条 · 何时开始施行](条文补录14201.lean#L253) |
| [西安市城市供水用水条例](原文/西安市城市供水用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L87) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 4 条 · 直接负责事项](条文补录801.lean#L191) · [第 5 条 · 义务](行为规范001.lean#L775) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L298) · [第 7 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 8 条 · 鼓励事项](条文补录1501.lean#L222) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 10 条 · 在字限定与同案行为核对](条文补录8101.lean#L26) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 12 条 · 可选办理方式](条文补录3101.lean#L222) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L138) · [第 14 条 · 条件义务](条文补录401.lean#L444) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 16 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 17 条 · 条件禁止](条文补录401.lean#L457) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L469) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 20 条 · 义务](行为规范001.lean#L779) · [第 21 条 · 办理管理主体](条文补录2201.lean#L168) · [第 22 条 · 禁止](行为规范001.lean#L783) · [第 23 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 24 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L9) · [第 25 条 · 单项禁止记录核对](条文补录10101.lean#L112) · [第 26 条 · 全部条件](条文补录001.lean#L1326) · [第 27 条 · 明示必要前提与行为顺序](条文补录23301.lean#L24) · [第 28 条 · 行动与明示依据核对](条文补录2501.lean#L221) · [第 29 条 · 立即办理](条文补录1201.lean#L234) · [第 30 条 · 义务](行为规范001.lean#L787) · [第 31 条 · 义务和禁令分句分别核对](条文补录10301.lean#L44) · [第 32 条 · 阶段义务](条文补录501.lean#L210) · [第 33 条 · 义务](行为规范001.lean#L791) · [第 34 条 · 义务](行为规范001.lean#L795) · [第 35 条 · 明示前提的承办核对](条文补录10601.lean#L80) · [第 36 条 · 条件义务](条文补录401.lean#L470) · [第 37 条 · 分项义务](条文补录301.lean#L689) · [第 38 条 · 逐项履行和适用性核对](条文补录7901.lean#L82) · [第 39 条 · 条件义务](条文补录401.lean#L483) · [第 40 条 · 并列行为核对](条文补录2301.lean#L166) · [第 41 条 · 条件许可行为](条文补录901.lean#L285) · [第 42 条 · 明列事项的承办核对](条文补录10601.lean#L97) · [第 43 条 · 及时办理](条文补录1201.lean#L247) · [第 44 条 · 数量下限](条文补录101.lean#L289) · [第 45 条 · 单独分句中的禁止行为](条文补录16401.lean#L47) · [第 46 条 · 并列行为核对](条文补录2301.lean#L180) · [第 47 条 · 条件义务](条文补录401.lean#L496) · [第 48 条 · 罚款区间](数值规则.lean#L265) · [第 49 条 · 任一情形](条文补录001.lean#L1348) · [第 50 条 · 罚款区间](条文补录001.lean#L1364) · [第 51 条 · 罚款区间](条文补录001.lean#L1380) · [第 52 条 · 罚款区间](条文补录001.lean#L1398) · [第 53 条 · 有外部责任规定时转引](条文补录10501.lean#L164) · [第 54 条 · 阶段义务](条文补录501.lean#L223) · [第 55 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L10) · [第 56 条 · 何时开始施行](条文补录14201.lean#L298) |
| [西安市城市地下综合管廊条例](原文/西安市城市地下综合管廊条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79d566f8545c) | 40 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域和事项](条文补录301.lean#L710) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L117) · [第 5 条 · 并列三项任务](条文补录1101.lean#L182) · [第 6 条 · 直接负责事项](条文补录801.lean#L206) · [第 7 条 · 加强工作](条文补录1701.lean#L116) · [第 8 条 · 鼓励事项](条文补录1501.lean#L236) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 10 条 · 义务](行为规范001.lean#L802) · [第 11 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L216) · [第 14 条 · 明列依据与办理记录核对](条文补录7401.lean#L116) · [第 15 条 · 协调关系核对](条文补录2701.lean#L181) · [第 16 条 · 条件与行为同案核对](条文补录8201.lean#L26) · [第 17 条 · 义务](行为规范001.lean#L806) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L251) · [第 19 条 · 期限余量](数值规则.lean#L278) · [第 20 条 · 义务](行为规范001.lean#L810) · [第 21 条 · 分句条件义务](条文补录601.lean#L482) · [第 22 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 23 条 · 义务](行为规范001.lean#L814) · [第 24 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 25 条 · 条件许可行为](条文补录901.lean#L298) · [第 26 条 · 分项义务](条文补录301.lean#L726) · [第 27 条 · 分项义务](条文补录301.lean#L747) · [第 28 条 · 经准许或通过后的事项时序](条文补录11201.lean#L30) · [第 29 条 · 义务](行为规范001.lean#L818) · [第 30 条 · 立即办理](条文补录1201.lean#L260) · [第 31 条 · 禁止行为](条文补录001.lean#L1418) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 33 条 · 立即办理](条文补录1201.lean#L273) · [第 34 条 · 责令事项核对](条文补录2601.lean#L124) · [第 35 条 · 罚款区间](条文补录001.lean#L1437) · [第 36 条 · 罚款区间](条文补录001.lean#L1450) · [第 37 条 · 有外部责任规定时转引](条文补录10501.lean#L183) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L429) · [第 39 条 · 指定主体实际经办的核对](条文补录13901.lean#L163) · [第 40 条 · 何时开始施行](条文补录001.lean#L1467) |
| [西安市城市市容和环境卫生管理条例](原文/西安市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L221) · [第 5 条 · 义务](行为规范001.lean#L825) · [第 6 条 · 义务](行为规范001.lean#L829) · [第 7 条 · 义务](行为规范001.lean#L833) · [第 8 条 · 适用语境与行使权利](条文补录13801.lean#L62) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 11 条 · 义务](行为规范001.lean#L837) · [第 12 条 · 标准规范核对](条文补录1401.lean#L130) · [第 13 条 · 普遍义务](条文补录701.lean#L92) · [第 14 条 · 禁止](行为规范001.lean#L841) · [第 15 条 · 条件义务](条文补录401.lean#L509) · [第 16 条 · 条件义务](条文补录401.lean#L522) · [第 17 条 · 必经手续要求](条文补录3501.lean#L69) · [第 18 条 · 条件义务](条文补录401.lean#L535) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 20 条 · 规定要求核对](条文补录1401.lean#L143) · [第 21 条 · 及时办理](条文补录1201.lean#L286) · [第 22 条 · 鼓励事项](条文补录1501.lean#L250) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 24 条 · 义务](行为规范001.lean#L845) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 26 条 · 按项核对办理规定](条文补录9301.lean#L233) · [第 27 条 · 义务](行为规范001.lean#L849) · [第 28 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L8) · [第 29 条 · 明示办理依据核对](条文补录6301.lean#L42) · [第 30 条 · 办理管理主体](条文补录2201.lean#L181) · [第 31 条 · 按明文援引核对办理](条文补录9401.lean#L107) · [第 32 条 · 普遍禁止](条文补录701.lean#L105) · [第 33 条 · 义务](行为规范001.lean#L853) · [第 34 条 · 对应履行行为与禁止行为](条文补录9501.lean#L33) · [第 35 条 · 条件义务](条文补录401.lean#L548) · [第 36 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [第 37 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L9) · [第 38 条 · 同一记录办理事项核对](条文补录6701.lean#L267) · [第 39 条 · 标准规范核对](条文补录1401.lean#L156) · [第 40 条 · 主语或事项与履行记录](条文补录10701.lean#L210) · [第 41 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 42 条 · 同一记录办理事项核对](条文补录6701.lean#L283) · [第 43 条 · 分项义务](条文补录301.lean#L769) · [第 44 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 45 条 · 条件禁止](条文补录401.lean#L561) · [第 46 条 · 禁止](行为规范001.lean#L857) · [第 47 条 · 义务](行为规范001.lean#L861) · [第 48 条 · 罚款区间](条文补录001.lean#L1480) · [第 49 条 · 任一情形](条文补录001.lean#L1498) · [第 50 条 · 罚款区间](条文补录001.lean#L1514) · [第 51 条 · 任一情形](条文补录001.lean#L1536) · [第 52 条 · 罚款区间](数值规则.lean#L292) · [第 53 条 · 任一情形](条文补录001.lean#L1557) · [第 54 条 · 罚款上限](条文补录101.lean#L301) · [第 55 条 · 罚款区间](条文补录001.lean#L1572) · [第 56 条 · 罚款区间](条文补录001.lean#L1587) · [第 57 条 · 完整引文语境下的选择办理](条文补录17801.lean#L29) · [第 58 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L24) · [第 59 条 · 分项义务](条文补录301.lean#L794) · [第 60 条 · 单独分句中的履行义务](条文补录16401.lean#L65) · [第 61 条 · 有外部责任规定时转引](条文补录10501.lean#L202) · [第 62 条 · 司法机关追究分支](条文补录1001.lean#L442) · [第 63 条 · 司法机关追究分支](条文补录1001.lean#L455) · [第 64 条 · 何时开始施行](条文补录14201.lean#L312) |
| [西安市城市房屋使用安全管理条例](原文/西安市城市房屋使用安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L102) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L30) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L116) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L311) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 7 条 · 义务](行为规范001.lean#L868) · [第 8 条 · 并列三项任务](条文补录1101.lean#L195) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 10 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L48) · [第 11 条 · 清单义务适用](条文补录2001.lean#L223) · [第 12 条 · 明列依据与办理记录核对](条文补录7401.lean#L131) · [第 13 条 · 首项明确行为的选择办理](条文补录18401.lean#L45) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L152) · [第 15 条 · 明列依据与办理记录核对](条文补录7401.lean#L146) · [第 16 条 · 及时办理](条文补录1201.lean#L299) · [第 17 条 · 禁止行为](条文补录001.lean#L1600) · [第 18 条 · 分句条件义务](条文补录601.lean#L495) · [第 19 条 · 阶段义务](条文补录501.lean#L236) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L508) · [第 22 条 · 及时办理](条文补录1201.lean#L312) · [第 23 条 · 条内完整释义与用语一致性](条文补录19401.lean#L52) · [第 24 条 · 单类引用要求核对](条文补录5201.lean#L102) · [第 25 条 · 任一情形](条文补录001.lean#L1622) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 27 条 · 条件义务](条文补录401.lean#L574) · [第 28 条 · 同案两步履行核对](条文补录6001.lean#L70) · [第 29 条 · 清单义务适用](条文补录2001.lean#L237) · [第 30 条 · 工作日数余量](条文补录001.lean#L1638) · [第 31 条 · 期限余量](数值规则.lean#L305) · [第 32 条 · 立即办理](条文补录1201.lean#L325) · [第 33 条 · 日数余量](条文补录001.lean#L1652) · [第 34 条 · 分句条件义务](条文补录601.lean#L521) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 36 条 · 阶段禁止](条文补录501.lean#L249) · [第 37 条 · 条件义务](条文补录401.lean#L587) · [第 38 条 · 条件下的义务与禁止](条文补录601.lean#L534) · [第 39 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 40 条 · 条件履责分支核对](条文补录3701.lean#L166) · [第 41 条 · 分句条件义务](条文补录601.lean#L547) · [第 42 条 · 建立与健全事项](条文补录1601.lean#L324) · [第 43 条 · 清单义务适用](条文补录2001.lean#L251) · [第 44 条 · 按引导语核对前两项义务](条文补录16301.lean#L147) · [第 45 条 · 义务](行为规范001.lean#L872) · [第 46 条 · 义务](行为规范001.lean#L876) · [第 47 条 · 条件义务](条文补录401.lean#L600) · [第 48 条 · 条件义务](条文补录401.lean#L613) · [第 49 条 · 条件履责分支核对](条文补录3701.lean#L180) · [第 50 条 · 及时办理](条文补录1201.lean#L338) · [第 51 条 · 罚款区间](条文补录001.lean#L1665) · [第 52 条 · 罚款区间](条文补录001.lean#L1679) · [第 53 条 · 罚款区间](条文补录001.lean#L1692) · [第 54 条 · 罚款区间](条文补录001.lean#L1705) · [第 55 条 · 罚款区间](条文补录001.lean#L1718) · [第 56 条 · 阶段义务](条文补录501.lean#L262) · [第 57 条 · 有外部责任规定时转引](条文补录10501.lean#L221) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L468) · [第 59 条 · 何时开始施行](条文补录14201.lean#L329) |
| [西安市城市房屋租赁条例](原文/西安市城市房屋租赁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f794a88c443da) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 另有规定援引核对](条文补录8001.lean#L101) · [第 4 条 · 规定要求核对](条文补录1401.lean#L169) · [第 5 条 · 职责分工事项](条文补录801.lean#L236) · [第 6 条 · 日数余量](条文补录001.lean#L1731) · [第 7 条 · 分项义务](条文补录301.lean#L812) · [第 8 条 · 任一情形](条文补录001.lean#L1746) · [第 9 条 · 期限余量](数值规则.lean#L318) · [第 10 条 · 义务](行为规范001.lean#L883) · [第 11 条 · 同案两步履行核对](条文补录6001.lean#L85) · [第 12 条 · 签署事项核对](条文补录3001.lean#L12) · [第 13 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 14 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 15 条 · 分句条件义务](条文补录601.lean#L560) · [第 16 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [第 17 条 · 列举情形之一](条文补录301.lean#L835) · [第 18 条 · 条件义务](条文补录401.lean#L626) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L194) · [第 20 条 · 未办手续禁止分支](条文补录3501.lean#L83) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L299) · [第 22 条 · 提前量](条文补录101.lean#L312) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L194) · [第 24 条 · 未办手续禁止分支](条文补录3501.lean#L97) · [第 25 条 · 擅自行为限制](条文补录1301.lean#L247) · [第 26 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 27 条 · 条件许可行为](条文补录901.lean#L311) · [第 28 条 · 按时办理](条文补录1201.lean#L351) · [第 29 条 · 明示办理依据核对](条文补录6301.lean#L58) · [第 30 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L56) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 32 条 · 禁止事项明示除外核对](条文补录8601.lean#L29) · [第 33 条 · 前一环节结束后的事项时序](条文补录11201.lean#L48) · [第 34 条 · 按明文援引核对办理](条文补录9401.lean#L126) · [第 35 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L101) · [第 36 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L119) · [第 37 条 · 条件许可行为](条文补录901.lean#L324) · [第 38 条 · 两类引用要求核对](条文补录5201.lean#L117) · [第 39 条 · 司法机关追究分支](条文补录1001.lean#L481) · [第 40 条 · 司法机关追究分支](条文补录1001.lean#L494) · [第 41 条 · 转引依据与办理记录](条文补录14202.lean#L10) |
| [西安市城市污水处理和再生水利用条例](原文/西安市城市污水处理和再生水利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 地域和事项](条文补录301.lean#L854) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 5 条 · 并列原则核对](条文补录1401.lean#L182) · [第 6 条 · 并列两项任务](条文补录1101.lean#L208) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 9 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L42) · [第 10 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 11 条 · 制定编制主体](条文补录2201.lean#L194) · [第 12 条 · 数量下限](条文补录101.lean#L323) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 14 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 15 条 · 条件义务](条文补录401.lean#L639) · [第 16 条 · 按项核对办理要求](条文补录9301.lean#L250) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L228) · [第 18 条 · 适应关系核对](条文补录2701.lean#L207) · [第 19 条 · 送交审议或审核与办理记录](条文补录11601.lean#L30) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [第 22 条 · 鼓励事项](条文补录1501.lean#L264) · [第 23 条 · 明示办理依据核对](条文补录6301.lean#L74) · [第 24 条 · 及时办理](条文补录1201.lean#L364) · [第 25 条 · 职责分工事项](条文补录801.lean#L251) · [第 26 条 · 义务](行为规范001.lean#L890) · [第 27 条 · 条件义务](条文补录401.lean#L652) · [第 28 条 · 单项政策用词核对](条文补录6401.lean#L48) · [第 29 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 30 条 · 周期办理](条文补录1201.lean#L377) · [第 31 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L131) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 33 条 · 提前量](条文补录101.lean#L334) · [第 34 条 · 加强工作](条文补录1701.lean#L129) · [第 35 条 · 在字限定与同案行为核对](条文补录8101.lean#L41) · [第 36 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 37 条 · 禁止行为](条文补录001.lean#L1766) · [第 38 条 · 会同办理](条文补录1201.lean#L390) · [第 39 条 · 立即办理](条文补录1201.lean#L403) · [第 40 条 · 罚款区间](条文补录001.lean#L1784) · [第 41 条 · 罚款区间](条文补录001.lean#L1799) · [第 42 条 · 罚款区间](数值规则.lean#L331) · [第 43 条 · 罚款区间](条文补录001.lean#L1812) · [第 44 条 · 罚款区间](条文补录001.lean#L1825) · [第 45 条 · 罚款区间](条文补录001.lean#L1838) · [第 46 条 · 罚款区间](条文补录001.lean#L1851) · [第 47 条 · 阶段义务](条文补录501.lean#L275) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L507) · [第 49 条 · 何时开始施行](条文补录14201.lean#L343) |
| [西安市城市轨道交通条例](原文/西安市城市轨道交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554) | 72 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 地域和事项](条文补录301.lean#L906) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 4 条 · 并列原则核对](条文补录1401.lean#L208) · [第 5 条 · 义务](行为规范001.lean#L951) · [第 6 条 · 阶段义务](条文补录501.lean#L314) · [第 7 条 · 并列三项任务](条文补录1101.lean#L273) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 9 条 · 会同分工核对](条文补录4401.lean#L28) · [第 10 条 · 义务](行为规范001.lean#L955) · [第 11 条 · 分句条件义务](条文补录601.lean#L599) · [第 12 条 · 并列原则核对](条文补录1401.lean#L221) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L363) · [第 14 条 · 义务](行为规范001.lean#L959) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L292) · [第 16 条 · 条件义务](条文补录401.lean#L756) · [第 17 条 · 两类引用要求核对](条文补录5201.lean#L132) · [第 18 条 · 条件义务](条文补录401.lean#L769) · [第 19 条 · 义务](行为规范001.lean#L963) · [第 20 条 · 办理管理主体](条文补录2201.lean#L207) · [第 21 条 · 会同办理](条文补录1201.lean#L429) · [第 22 条 · 按项核对办理要求](条文补录9301.lean#L267) · [第 23 条 · 义务](行为规范001.lean#L967) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [第 25 条 · 规划方案核对](条文补录1401.lean#L234) · [第 26 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L199) · [第 27 条 · 单项禁止记录核对](条文补录10101.lean#L132) · [第 28 条 · 工作日数余量](条文补录001.lean#L1991) · [第 29 条 · 阶段义务](条文补录501.lean#L327) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L612) · [第 31 条 · 条件义务](条文补录401.lean#L782) · [第 32 条 · 条件履责分支核对](条文补录3701.lean#L306) · [第 33 条 · 禁止行为与对象同案核对](条文补录7601.lean#L300) · [第 34 条 · 禁止行为](条文补录001.lean#L2011) · [第 35 条 · 义务](行为规范001.lean#L971) · [第 36 条 · 义务](行为规范001.lean#L975) · [第 37 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 38 条 · 义务](行为规范001.lean#L979) · [第 39 条 · 正向行为及其限定核对](条文补录7601.lean#L316) · [第 40 条 · 义务](行为规范001.lean#L983) · [第 41 条 · 条件义务](条文补录401.lean#L795) · [第 42 条 · 阶段禁止](条文补录501.lean#L340) · [第 43 条 · 义务](行为规范001.lean#L987) · [第 44 条 · 禁止行为](条文补录001.lean#L2030) · [第 45 条 · 按项核对明列禁止](条文补录9301.lean#L284) · [第 46 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 47 条 · 期限余量](数值规则.lean#L370) · [第 48 条 · 指定主体实际经办的核对](条文补录13901.lean#L197) · [第 49 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 50 条 · 同一记录办理事项核对](条文补录6701.lean#L315) · [第 51 条 · 义务](行为规范001.lean#L991) · [第 52 条 · 义务](行为规范001.lean#L995) · [第 53 条 · 遵照依据核对](条文补录2701.lean#L220) · [第 54 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 55 条 · 条件义务](条文补录401.lean#L808) · [第 56 条 · 正向行为及其限定核对](条文补录7601.lean#L332) · [第 57 条 · 及时办理](条文补录1201.lean#L442) · [第 58 条 · 责令停止事项核对](条文补录8901.lean#L11) · [第 59 条 · 责令事项核对](条文补录2601.lean#L152) · [第 60 条 · 罚款区间](条文补录001.lean#L2055) · [第 61 条 · 责令停止事项核对](条文补录8901.lean#L26) · [第 62 条 · 刑事责任分支](条文补录1001.lean#L559) · [第 63 条 · 罚款区间](条文补录001.lean#L2068) · [第 64 条 · 同版引条前件](条文补录10201.lean#L30) · [第 65 条 · 罚款区间](条文补录001.lean#L2089) · [第 66 条 · 刑事责任分支](条文补录1001.lean#L572) · [第 67 条 · 条件义务](条文补录401.lean#L821) · [第 68 条 · 刑事责任分支](条文补录1001.lean#L585) · [第 69 条 · 条件许可行为](条文补录901.lean#L350) · [第 70 条 · 刑事责任分支](条文补录1001.lean#L598) · [第 71 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L84) · [第 72 条 · 何时开始施行](条文补录14201.lean#L385) |
| [西安市大气污染防治条例](原文/西安市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b) | 82 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L132) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L246) · [第 4 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L231) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L376) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L363) · [第 8 条 · 并列两项任务](条文补录1101.lean#L286) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L379) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 11 条 · 义务](行为规范001.lean#L1017) · [第 12 条 · 义务](行为规范001.lean#L1021) · [第 13 条 · 义务](行为规范001.lean#L1025) · [第 14 条 · 并列行为核对](条文补录2301.lean#L208) · [第 15 条 · 并列行为核对](条文补录2301.lean#L222) · [第 16 条 · 完整前件与可选分支](条文补录13201.lean#L11) · [第 17 条 · 并列义务](条文补录401.lean#L834) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 19 条 · 阶段义务](条文补录501.lean#L353) · [第 20 条 · 分句条件义务](条文补录601.lean#L651) · [第 21 条 · 制定编制主体](条文补录2201.lean#L233) · [第 22 条 · 如实提供](条文补录1201.lean#L455) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 24 条 · 对应履行行为与禁止行为](条文补录14806.lean#L12) · [第 25 条 · 可选办理方式](条文补录3101.lean#L264) · [第 26 条 · 义务](行为规范001.lean#L1029) · [第 27 条 · 依指定依据办理](条文补录1201.lean#L468) · [第 28 条 · 义务](行为规范001.lean#L1033) · [第 29 条 · 标准规范核对](条文补录1401.lean#L260) · [第 30 条 · 义务](行为规范001.lean#L1037) · [第 31 条 · 义务](行为规范001.lean#L1041) · [第 32 条 · 纳入或列入事项](条文补录1601.lean#L389) · [第 33 条 · 义务](行为规范001.lean#L1045) · [第 34 条 · 按引导语核对前两项的归属](条文补录16301.lean#L198) · [第 35 条 · 义务](行为规范001.lean#L1049) · [第 36 条 · 义务](行为规范001.lean#L1053) · [第 37 条 · 义务](行为规范001.lean#L1057) · [第 38 条 · 并列四项任务](条文补录1101.lean#L299) · [第 39 条 · 并列义务](条文补录401.lean#L847) · [第 40 条 · 义务](行为规范001.lean#L1061) · [第 41 条 · 编制文件](条文补录1601.lean#L402) · [第 42 条 · 义务](行为规范001.lean#L1065) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 44 条 · 并列四项任务](条文补录1101.lean#L312) · [第 45 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 46 条 · 同一记录办理事项核对](条文补录6701.lean#L395) · [第 47 条 · 分句条件义务](条文补录601.lean#L664) · [第 48 条 · 义务](行为规范001.lean#L1069) · [第 49 条 · 遵照依据核对](条文补录2701.lean#L233) · [第 50 条 · 义务](行为规范001.lean#L1073) · [第 51 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 52 条 · 及时办理](条文补录1201.lean#L481) · [第 53 条 · 同一记录可选事项核对](条文补录6701.lean#L411) · [第 54 条 · 阶段义务](条文补录501.lean#L366) · [第 55 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 56 条 · 完整引文语境下的履行义务](条文补录17801.lean#L47) · [第 57 条 · 义务](行为规范001.lean#L1077) · [第 58 条 · 分句前提与独立禁止事项核查](条文补录19701.lean#L45) · [第 59 条 · 义务](行为规范001.lean#L1081) · [第 60 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 61 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 62 条 · 义务](行为规范001.lean#L1085) · [第 63 条 · 根据实际情况办理](条文补录1801.lean#L168) · [第 64 条 · 义务](行为规范001.lean#L1089) · [第 65 条 · 罚款区间](条文补录001.lean#L2265) · [第 66 条 · 罚款区间](条文补录001.lean#L2281) · [第 67 条 · 罚款区间](条文补录001.lean#L2294) · [第 68 条 · 罚款区间](条文补录001.lean#L2310) · [第 69 条 · 罚款区间](条文补录001.lean#L2323) · [第 70 条 · 罚款区间](条文补录001.lean#L2336) · [第 71 条 · 罚款区间](数值规则.lean#L397) · [第 72 条 · 罚款区间](条文补录001.lean#L2349) · [第 73 条 · 罚款区间](条文补录001.lean#L2362) · [第 74 条 · 罚款区间](条文补录001.lean#L2375) · [第 75 条 · 罚款区间](条文补录001.lean#L2388) · [第 76 条 · 罚款区间](条文补录001.lean#L2401) · [第 77 条 · 有外部责任规定时转引](条文补录10501.lean#L259) · [第 78 条 · 任一情形](条文补录001.lean#L2414) · [第 79 条 · 单独分句中的履行义务](条文补录16401.lean#L83) · [第 80 条 · 可选程序对象核对](条文补录2901.lean#L54) · [第 81 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 82 条 · 何时开始施行](条文补录14201.lean#L433) |
| [西安市居民住宅区消防安全规定](原文/西安市居民住宅区消防安全规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cf4cb8fd265be) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 地域和事项](条文补录301.lean#L922) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 并列义务](条文补录401.lean#L860) · [第 6 条 · 行动合法性核对](条文补录2501.lean#L260) · [第 7 条 · 义务](行为规范001.lean#L1096) · [第 8 条 · 社会公开](条文补录1201.lean#L494) · [第 9 条 · 按引导语核对前两项义务](条文补录16301.lean#L215) · [第 10 条 · 条件义务](条文补录401.lean#L873) · [第 11 条 · 数量下限](条文补录101.lean#L376) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 13 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 14 条 · 根据实际情况办理](条文补录1801.lean#L181) · [第 15 条 · 督促职责核对](条文补录2801.lean#L221) · [第 16 条 · 村居委员会职责](条文补录701.lean#L118) · [第 17 条 · 分句条件义务](条文补录601.lean#L677) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 19 条 · 分句条件义务](条文补录601.lean#L690) · [第 20 条 · 前件和对应事项之事实前提](条文补录19501.lean#L98) · [第 21 条 · 工作日数余量](条文补录001.lean#L2430) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 23 条 · 并列三项任务](条文补录1101.lean#L325) · [第 24 条 · 义务](行为规范001.lean#L1100) · [第 25 条 · 分项禁止](条文补录301.lean#L939) · [第 26 条 · 罚款区间](数值规则.lean#L410) · [第 27 条 · 责令事项核对](条文补录2601.lean#L166) · [第 28 条 · 有外部责任规定时转引](条文补录10501.lean#L278) · [第 29 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L120) · [第 30 条 · 分句明示机构与承办事项](条文补录16201.lean#L64) · [第 31 条 · 何时开始施行](条文补录001.lean#L2444) |
| [西安市工业节能条例](原文/西安市工业节能条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818345fb92018359fee54f40f6) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L147) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L138) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L131) · [第 5 条 · 加强工作](条文补录1701.lean#L155) · [第 6 条 · 直接负责事项](条文补录801.lean#L281) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 8 条 · 鼓励事项](条文补录1501.lean#L292) · [第 9 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 10 条 · 义务](行为规范002.lean#L12) · [第 11 条 · 义务](行为规范002.lean#L16) · [第 12 条 · 义务](行为规范002.lean#L20) · [第 13 条 · 义务](行为规范002.lean#L24) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L364) · [第 15 条 · 禁止](行为规范002.lean#L28) · [第 16 条 · 义务](行为规范002.lean#L32) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 18 条 · 制度运行与推行核对](条文补录7201.lean#L71) · [第 19 条 · 义务](行为规范002.lean#L36) · [第 20 条 · 义务](行为规范002.lean#L40) · [第 21 条 · 义务](行为规范002.lean#L44) · [第 22 条 · 义务](行为规范002.lean#L48) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 25 条 · 义务](行为规范002.lean#L52) · [第 26 条 · 义务](行为规范002.lean#L56) · [第 27 条 · 义务](行为规范002.lean#L60) · [第 28 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L233) · [第 29 条 · 指定主体共同办理的核对](条文补录13901.lean#L248) · [第 30 条 · 义务](行为规范002.lean#L64) · [第 31 条 · 明示办理依据和办理记录](条文补录10901.lean#L148) · [第 32 条 · 分项义务](条文补录301.lean#L970) · [第 33 条 · 列举前两项归类核对](条文补录6101.lean#L79) · [第 34 条 · 义务](行为规范002.lean#L68) · [第 35 条 · 禁止事项明示除外核对](条文补录8601.lean#L47) · [第 36 条 · 义务](行为规范002.lean#L72) · [第 37 条 · 可选委托、授权及邀请](条文补录3101.lean#L278) · [第 38 条 · 工作日数余量](条文补录001.lean#L2457) · [第 39 条 · 任一情形](条文补录001.lean#L2471) · [第 40 条 · 提前量](条文补录101.lean#L399) · [第 41 条 · 日数余量](条文补录001.lean#L2491) · [第 42 条 · 义务](行为规范002.lean#L76) · [第 43 条 · 应为事项正反记录核对](条文补录9701.lean#L312) · [第 44 条 · 同一记录办理事项核对](条文补录6701.lean#L427) · [第 45 条 · 义务](行为规范002.lean#L80) · [第 46 条 · 任一情形](条文补录001.lean#L2505) · [第 47 条 · 罚款区间](数值规则.lean#L423) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L624) · [第 49 条 · 指定主体实际经办的核对](条文补录13901.lean#L265) · [第 50 条 · 何时开始施行](条文补录14201.lean#L447) |
| [西安市市政工程设施管理条例](原文/西安市市政工程设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760) | 66 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 地域和事项](条文补录301.lean#L990) · [第 3 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 4 条 · 主体许可行为](条文补录901.lean#L376) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L146) · [第 6 条 · 办理管理主体](条文补录2201.lean#L246) · [第 7 条 · 并列两项任务](条文补录1101.lean#L338) · [第 8 条 · 并列两项任务](条文补录1101.lean#L351) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L332) · [第 10 条 · 义务](行为规范002.lean#L87) · [第 11 条 · 并列行为核对](条文补录2301.lean#L236) · [第 12 条 · 协调关系核对](条文补录2701.lean#L246) · [第 13 条 · 并列行为核对](条文补录2301.lean#L250) · [第 14 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 15 条 · 标准规范核对](条文补录1401.lean#L273) · [第 16 条 · 履行时间限定核对](条文补录6201.lean#L42) · [第 17 条 · 登记备案要求](条文补录2401.lean#L167) · [第 18 条 · 同案履行及禁止核对](条文补录6001.lean#L115) · [第 19 条 · 条件义务](条文补录401.lean#L886) · [第 20 条 · 禁止](行为规范002.lean#L91) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L703) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L380) · [第 23 条 · 条件义务](条文补录401.lean#L899) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L716) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 26 条 · 条件义务](条文补录401.lean#L912) · [第 27 条 · 分句条件义务](条文补录601.lean#L729) · [第 28 条 · 条件义务](条文补录401.lean#L925) · [第 29 条 · 同句分段核对义务与义务](条文补录14808.lean#L12) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L468) · [第 31 条 · 擅自行为禁止核对](条文补录6901.lean#L25) · [第 32 条 · 禁止行为](条文补录001.lean#L2523) · [第 33 条 · 并列行为核对](条文补录2301.lean#L264) · [第 34 条 · 明列依据与办理记录核对](条文补录7401.lean#L206) · [第 35 条 · 统筹职责核对](条文补录2801.lean#L234) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L494) · [第 38 条 · 遵照依据核对](条文补录2701.lean#L259) · [第 39 条 · 当时履责分支核对](条文补录3701.lean#L320) · [第 40 条 · 条件下的两项义务](条文补录601.lean#L742) · [第 41 条 · 条件义务](条文补录401.lean#L938) · [第 42 条 · 事后履责分支核对](条文补录3701.lean#L334) · [第 43 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L84) · [第 44 条 · 义务](行为规范002.lean#L95) · [第 45 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L232) · [第 46 条 · 两项禁止](条文补录601.lean#L755) · [第 47 条 · 主语或事项与履行记录](条文补录10701.lean#L264) · [第 48 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [第 49 条 · 同案两步履行核对](条文补录6001.lean#L130) · [第 50 条 · 条件下的两项义务](条文补录601.lean#L768) · [第 51 条 · 许可条件与完整事项](条文补录2101.lean#L155) · [第 52 条 · 条件义务](条文补录401.lean#L951) · [第 53 条 · 禁止行为](条文补录001.lean#L2541) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L637) · [第 55 条 · 罚款区间](条文补录001.lean#L2560) · [第 56 条 · 罚款区间](条文补录001.lean#L2573) · [第 57 条 · 罚款区间](条文补录001.lean#L2586) · [第 58 条 · 罚款区间](条文补录001.lean#L2606) · [第 59 条 · 罚款区间](数值规则.lean#L436) · [第 60 条 · 罚款区间](条文补录001.lean#L2619) · [第 61 条 · 罚款区间](条文补录001.lean#L2632) · [第 62 条 · 罚款区间](条文补录001.lean#L2646) · [第 63 条 · 处理依据转引核对](条文补录13701.lean#L119) · [第 64 条 · 单独分句中的履行义务](条文补录16401.lean#L101) · [第 65 条 · 刑事责任分支](条文补录1001.lean#L650) · [第 66 条 · 何时开始施行](条文补录14201.lean#L461) |
| [西安市建筑垃圾管理条例](原文/西安市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa) | 68 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L446) · [第 2 条 · 地域和事项](条文补录301.lean#L1006) · [第 3 条 · 职责分工事项](条文补录801.lean#L296) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L161) · [第 5 条 · 义务](行为规范002.lean#L102) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 7 条 · 普遍禁止](条文补录701.lean#L131) · [第 8 条 · 按引导语核对前两项义务](条文补录16301.lean#L249) · [第 9 条 · 同案履行及禁止核对](条文补录6001.lean#L145) · [第 10 条 · 分项义务](条文补录301.lean#L1023) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L282) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L443) · [第 13 条 · 条件义务](条文补录401.lean#L964) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L507) · [第 15 条 · 建立与健全事项](条文补录1601.lean#L415) · [第 16 条 · 制度运行与推行核对](条文补录7201.lean#L86) · [第 17 条 · 清单义务适用](条文补录2001.lean#L279) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L507) · [第 19 条 · 分项义务](条文补录301.lean#L1044) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L300) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L520) · [第 22 条 · 条件义务](条文补录401.lean#L977) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L533) · [第 24 条 · 会同办理](条文补录1201.lean#L520) · [第 25 条 · 义务](行为规范002.lean#L106) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L546) · [第 27 条 · 按项核对办理要求](条文补录9301.lean#L301) · [第 28 条 · 事后履责分支核对](条文补录3701.lean#L348) · [第 29 条 · 列举禁令的行为命中](条文补录12801.lean#L29) · [第 30 条 · 擅自行为限制](条文补录1301.lean#L559) · [第 31 条 · 纳入或列入事项](条文补录1601.lean#L428) · [第 32 条 · 履行方式限定核对](条文补录6201.lean#L58) · [第 33 条 · 行动优先性核对](条文补录2501.lean#L273) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 35 条 · 行动优先性核对](条文补录2501.lean#L286) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L572) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L585) · [第 38 条 · 期限余量](数值规则.lean#L449) · [第 39 条 · 任一情形](条文补录001.lean#L2660) · [第 40 条 · 任一情形](条文补录002.lean#L14) · [第 41 条 · 条件义务](条文补录401.lean#L990) · [第 42 条 · 数量上限](条文补录101.lean#L411) · [第 43 条 · 义务](行为规范002.lean#L110) · [第 44 条 · 适用语境与选择办理](条文补录13801.lean#L113) · [第 45 条 · 直接负责事项](条文补录801.lean#L311) · [第 46 条 · 义务](行为规范002.lean#L114) · [第 47 条 · 义务](行为规范002.lean#L118) · [第 48 条 · 义务](行为规范002.lean#L122) · [第 49 条 · 条件义务](条文补录401.lean#L1003) · [第 50 条 · 义务](行为规范002.lean#L126) · [第 51 条 · 明示主体的整句履行义务](条文补录14901.lean#L79) · [第 52 条 · 罚款区间](条文补录002.lean#L30) · [第 53 条 · 罚款区间](条文补录002.lean#L43) · [第 54 条 · 罚款区间](条文补录002.lean#L57) · [第 55 条 · 罚款区间](条文补录002.lean#L70) · [第 56 条 · 罚款区间](条文补录002.lean#L83) · [第 57 条 · 罚款区间](条文补录002.lean#L96) · [第 58 条 · 罚款区间](条文补录002.lean#L109) · [第 59 条 · 罚款区间](条文补录002.lean#L123) · [第 60 条 · 罚款区间](条文补录002.lean#L137) · [第 61 条 · 限期指令核对](条文补录2601.lean#L180) · [第 62 条 · 倍数罚款](条文补录101.lean#L423) · [第 63 条 · 责令事项核对](条文补录2601.lean#L194) · [第 64 条 · 阶段义务](条文补录501.lean#L379) · [第 65 条 · 刑事责任分支](条文补录1001.lean#L663) · [第 66 条 · 处理依据转引核对](条文补录13701.lean#L137) · [第 67 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 68 条 · 何时开始施行](条文补录14201.lean#L475) |
| [西安市建筑装饰装修条例](原文/西安市建筑装饰装修条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e) | 65 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L102) · [第 2 条 · 地域和事项](条文补录301.lean#L1064) · [第 3 条 · 释义及其明列示例核对](条文补录9201.lean#L71) · [第 4 条 · 直接负责事项](条文补录801.lean#L326) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L176) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L396) · [第 7 条 · 义务](行为规范002.lean#L133) · [第 8 条 · 条件义务](条文补录401.lean#L1016) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L781) · [第 10 条 · 标准规范核对](条文补录1401.lean#L286) · [第 11 条 · 义务](行为规范002.lean#L137) · [第 12 条 · 触发事实下的义务记录](条文补录12301.lean#L30) · [第 13 条 · 并列行动分别核对](条文补录6001.lean#L160) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L459) · [第 15 条 · 条件义务](条文补录401.lean#L1029) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L194) · [第 17 条 · 分项义务](条文补录301.lean#L1080) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L352) · [第 19 条 · 单独分句中的禁止行为](条文补录16401.lean#L119) · [第 20 条 · 条件义务](条文补录401.lean#L1042) · [第 21 条 · 条件义务](条文补录401.lean#L1055) · [第 22 条 · 义务](行为规范002.lean#L141) · [第 23 条 · 义务](行为规范002.lean#L145) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L598) · [第 25 条 · 义务](行为规范002.lean#L149) · [第 26 条 · 义务](行为规范002.lean#L153) · [第 27 条 · 同案两步履行核对](条文补录6001.lean#L175) · [第 28 条 · 期限余量](数值规则.lean#L462) · [第 29 条 · 条件禁止](条文补录401.lean#L1068) · [第 30 条 · 日数余量](条文补录002.lean#L152) · [第 31 条 · 正向行为及其限定核对](条文补录7601.lean#L412) · [第 32 条 · 禁止](行为规范002.lean#L157) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L475) · [第 34 条 · 并列行动分别核对](条文补录6001.lean#L190) · [第 35 条 · 条件履责分支核对](条文补录3701.lean#L362) · [第 36 条 · 分句条件义务](条文补录601.lean#L794) · [第 37 条 · 禁止行为](条文补录002.lean#L165) · [第 38 条 · 阶段义务](条文补录501.lean#L392) · [第 39 条 · 禁止行为](条文补录002.lean#L183) · [第 40 条 · 规定要求核对](条文补录1401.lean#L299) · [第 41 条 · 阶段义务](条文补录501.lean#L405) · [第 42 条 · 阶段义务](条文补录501.lean#L418) · [第 43 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 44 条 · 直接禁止行为](条文补录1301.lean#L611) · [第 45 条 · 条件禁止](条文补录401.lean#L1081) · [第 46 条 · 公示公开要求](条文补录2401.lean#L180) · [第 47 条 · 鼓励事项](条文补录1501.lean#L306) · [第 48 条 · 分句明示机构与承办事项](条文补录16201.lean#L82) · [第 49 条 · 分项义务](条文补录301.lean#L1103) · [第 50 条 · 义务](行为规范002.lean#L161) · [第 51 条 · 指定主体实际经办的核对](条文补录13901.lean#L282) · [第 52 条 · 工作日数余量](条文补录002.lean#L200) · [第 53 条 · 倍数罚款](条文补录101.lean#L437) · [第 54 条 · 罚款区间](条文补录002.lean#L213) · [第 55 条 · 罚款区间](条文补录002.lean#L228) · [第 56 条 · 责令事项核对](条文补录2601.lean#L208) · [第 57 条 · 列举行为择一核对](条文补录4201.lean#L67) · [第 58 条 · 列举行为择一核对](条文补录4201.lean#L81) · [第 59 条 · 单独分句中的履行义务](条文补录16401.lean#L137) · [第 60 条 · 有外部责任规定时转引](条文补录10501.lean#L297) · [第 61 条 · 刑事责任分支](条文补录1001.lean#L676) · [第 62 条 · 刑事责任分支](条文补录1001.lean#L689) · [第 63 条 · 指定主体实际经办的核对](条文补录13901.lean#L299) · [第 64 条 · 独立分句的排除适用与事项核对](条文补录16801.lean#L11) · [第 65 条 · 何时开始施行](条文补录14201.lean#L489) |
| [西安市建设工程勘察设计管理条例](原文/西安市建设工程勘察设计管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L461) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L86) · [第 3 条 · 地域和事项](条文补录301.lean#L1123) · [第 4 条 · 并列原则核对](条文补录1401.lean#L312) · [第 5 条 · 直接负责事项](条文补录801.lean#L341) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L71) · [第 7 条 · 同案两步履行核对](条文补录6001.lean#L205) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L624) · [第 9 条 · 分句条件禁止](条文补录601.lean#L807) · [第 10 条 · 条件义务](条文补录401.lean#L1094) · [第 11 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L318) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L250) · [第 14 条 · 全部条件](条文补录002.lean#L241) · [第 15 条 · 按明文援引核对办理](条文补录9401.lean#L145) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L637) · [第 17 条 · 当时履责分支核对](条文补录3701.lean#L376) · [第 18 条 · 行为限制对象与共同例外](条文补录27201.lean#L9) · [第 19 条 · 擅自行为禁止核对](条文补录6901.lean#L40) · [第 20 条 · 签署事项核对](条文补录3001.lean#L38) · [第 21 条 · 规定要求核对](条文补录1401.lean#L325) · [第 22 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L267) · [第 23 条 · 义务和义务分句分别核对](条文补录10301.lean#L60) · [第 24 条 · 规定要求核对](条文补录1401.lean#L338) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L336) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L353) · [第 27 条 · 义务](行为规范002.lean#L168) · [第 28 条 · 条件义务](条文补录401.lean#L1107) · [第 29 条 · 机构身份与应办事项记录](条文补录13401.lean#L46) · [第 30 条 · 倍数罚款](条文补录101.lean#L453) · [第 31 条 · 倍数罚款](条文补录101.lean#L467) · [第 32 条 · 罚款区间](条文补录002.lean#L258) · [第 33 条 · 责令事项及前提核对](条文补录13701.lean#L155) · [第 34 条 · 可选行为记录](条文补录9901.lean#L126) · [第 35 条 · 罚款区间](条文补录002.lean#L271) · [第 36 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L173) · [第 37 条 · 任一情形](条文补录002.lean#L284) · [第 38 条 · 任一情形](条文补录002.lean#L300) · [第 39 条 · 罚款区间](数值规则.lean#L477) · [第 40 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 41 条 · 单独分句中的履行义务](条文补录16401.lean#L155) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L702) · [第 43 条 · 排除适用与事项核对](条文补录8501.lean#L95) · [第 44 条 · 何时开始施行](条文补录14201.lean#L503) |
| [西安市户外广告设置管理条例](原文/西安市户外广告设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L491) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L86) · [第 3 条 · 地域和管理活动扩展核对](条文补录5001.lean#L162) · [第 4 条 · 并列原则核对](条文补录1401.lean#L351) · [第 5 条 · 主体许可行为](条文补录901.lean#L389) · [第 6 条 · 义务](行为规范002.lean#L190) · [第 7 条 · 义务](行为规范002.lean#L194) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L272) · [第 9 条 · 分项义务](条文补录301.lean#L1158) · [第 10 条 · 分句条件义务](条文补录601.lean#L820) · [第 11 条 · 明示途径核对](条文补录2701.lean#L285) · [第 12 条 · 任一情形](条文补录002.lean#L316) · [第 13 条 · 逐项禁令核对](条文补录4301.lean#L60) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L650) · [第 15 条 · 明列依据与办理记录核对](条文补录7401.lean#L236) · [第 16 条 · 禁止行为与对象同案核对](条文补录7601.lean#L428) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L444) · [第 18 条 · 制度运行与推行核对](条文补录7201.lean#L116) · [第 19 条 · 通过字限定与同案行为核对](条文补录8101.lean#L71) · [第 20 条 · 逐项要求的履行记录](条文补录12801.lean#L46) · [第 21 条 · 按项核对办理要求](条文补录9301.lean#L318) · [第 22 条 · 工作日数余量](条文补录002.lean#L340) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L390) · [第 24 条 · 普遍禁止](条文补录701.lean#L144) · [第 25 条 · 数量上限](条文补录101.lean#L481) · [第 26 条 · 义务事项明示除外核对](条文补录8601.lean#L65) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L833) · [第 28 条 · 主语或事项与履行记录](条文补录10701.lean#L354) · [第 29 条 · 条件与规范方向核对](条文补录7001.lean#L101) · [第 30 条 · 规定要求核对](条文补录1401.lean#L364) · [第 31 条 · 义务](行为规范002.lean#L198) · [第 32 条 · 期限余量](数值规则.lean#L504) · [第 33 条 · 并列行为核对](条文补录2301.lean#L278) · [第 34 条 · 并列行为核对](条文补录2301.lean#L292) · [第 35 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L138) · [第 36 条 · 公示公开要求](条文补录2401.lean#L193) · [第 37 条 · 适用语境与履行义务](条文补录13801.lean#L130) · [第 38 条 · 及时办理](条文补录1201.lean#L533) · [第 39 条 · 事项发生阶段核对](条文补录7001.lean#L116) · [第 40 条 · 工作日数余量](条文补录002.lean#L356) · [第 41 条 · 日数余量](条文补录002.lean#L369) · [第 42 条 · 提前量](条文补录101.lean#L495) · [第 43 条 · 清单义务适用](条文补录2001.lean#L307) · [第 44 条 · 按引导语核对前两项义务](条文补录16301.lean#L266) · [第 45 条 · 建立或设立事项](条文补录1601.lean#L441) · [第 46 条 · 列举前两项分别核对](条文补录6101.lean#L96) · [第 47 条 · 工作日数余量](条文补录002.lean#L383) · [第 48 条 · 清单许可适用](条文补录2001.lean#L321) · [第 49 条 · 罚款区间](条文补录002.lean#L398) · [第 50 条 · 罚款区间](条文补录002.lean#L412) · [第 51 条 · 罚款区间](条文补录002.lean#L425) · [第 52 条 · 罚款区间](条文补录002.lean#L438) · [第 53 条 · 罚款区间](条文补录002.lean#L451) · [第 54 条 · 罚款区间](条文补录002.lean#L469) · [第 55 条 · 罚款区间](条文补录002.lean#L482) · [第 56 条 · 有外部责任规定时转引](条文补录10501.lean#L316) · [第 57 条 · 阶段义务](条文补录501.lean#L431) · [第 58 条 · 列举情形择一核对](条文补录4201.lean#L95) · [第 59 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L174) · [第 60 条 · 制定编制主体](条文补录2201.lean#L272) · [第 61 条 · 何时开始施行](条文补录14201.lean#L531) |
| [西安市扬尘污染防治条例](原文/西安市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L506) · [第 2 条 · 地域和事项](条文补录301.lean#L1177) · [第 3 条 · 条内完整释义与用语一致性](条文补录19401.lean#L70) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L191) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L454) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L85) · [第 7 条 · 制定文件](条文补录1601.lean#L467) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 9 条 · 明确事项核对](条文补录3001.lean#L51) · [第 10 条 · 明确事项核对](条文补录3001.lean#L64) · [第 11 条 · 同案两步履行核对](条文补录6001.lean#L220) · [第 12 条 · 义务](行为规范002.lean#L205) · [第 13 条 · 按引导语核对前两项义务](条文补录16301.lean#L283) · [第 14 条 · 纳入或列入事项](条文补录1601.lean#L480) · [第 15 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L39) · [第 16 条 · 明列依据与办理记录核对](条文补录7401.lean#L251) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L460) · [第 18 条 · 直接负责事项](条文补录801.lean#L356) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L476) · [第 20 条 · 条件义务](条文补录401.lean#L1133) · [第 21 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L113) · [第 22 条 · 直接负责事项](条文补录801.lean#L371) · [第 23 条 · 清单义务适用](条文补录2001.lean#L335) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L846) · [第 25 条 · 职责主体与前置条件](条文补录19601.lean#L29) · [第 26 条 · 直接负责事项](条文补录801.lean#L386) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L492) · [第 28 条 · 办理程度核对](条文补录2501.lean#L299) · [第 29 条 · 分工和事项分别核对](条文补录6801.lean#L100) · [第 30 条 · 条件义务](条文补录401.lean#L1146) · [第 31 条 · 按引导语核对前两项的归属](条文补录16301.lean#L300) · [第 32 条 · 逐项履行和适用性核对](条文补录7901.lean#L98) · [第 33 条 · 直接负责事项](条文补录801.lean#L401) · [第 34 条 · 主语或事项与履行记录](条文补录10701.lean#L372) · [第 35 条 · 分项义务](条文补录301.lean#L1193) · [第 36 条 · 办理程度核对](条文补录2501.lean#L312) · [第 37 条 · 直接负责事项](条文补录801.lean#L416) · [第 38 条 · 正向行为及其限定核对](条文补录7601.lean#L508) · [第 39 条 · 制定文件](条文补录1601.lean#L493) · [第 40 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L284) · [第 41 条 · 义务](行为规范002.lean#L209) · [第 42 条 · 义务](行为规范002.lean#L213) · [第 43 条 · 义务](行为规范002.lean#L217) · [第 44 条 · 义务](行为规范002.lean#L221) · [第 45 条 · 义务](行为规范002.lean#L225) · [第 46 条 · 罚款区间](条文补录002.lean#L495) · [第 47 条 · 罚款区间](条文补录002.lean#L512) · [第 48 条 · 罚款区间](条文补录002.lean#L528) · [第 49 条 · 罚款区间](条文补录002.lean#L541) · [第 50 条 · 罚款区间](数值规则.lean#L518) · [第 51 条 · 有外部责任规定时转引](条文补录10501.lean#L335) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L715) · [第 53 条 · 何时开始施行](条文补录14201.lean#L545) |
| [西安市授予荣誉市民称号规定](原文/西安市授予荣誉市民称号规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79a98dc352fd) | 10 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L120) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L123) · [第 3 条 · 列举条件择一核对](条文补录4201.lean#L109) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L372) · [第 5 条 · 期限余量](数值规则.lean#L531) · [第 6 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 7 条 · 清单许可适用](条文补录2001.lean#L349) · [第 8 条 · 义务](行为规范002.lean#L232) · [第 9 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L130) · [第 10 条 · 何时开始施行](条文补录14201.lean#L559) |
| [西安市散装水泥管理条例](原文/西安市散装水泥管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79a12cc1041b) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L536) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L101) · [第 3 条 · 地域和事项](条文补录301.lean#L1279) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L350) · [第 5 条 · 义务](行为规范002.lean#L239) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L506) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 8 条 · 义务](行为规范002.lean#L243) · [第 9 条 · 单项禁止记录核对](条文补录10101.lean#L152) · [第 10 条 · 完整引文语境下的履行义务](条文补录17801.lean#L65) · [第 11 条 · 条件义务](条文补录401.lean#L1185) · [第 12 条 · 义务履行逐份记录核对](条文补录9101.lean#L156) · [第 13 条 · 明示途径核对](条文补录2701.lean#L298) · [第 14 条 · 如实提供](条文补录1201.lean#L546) · [第 15 条 · 义务](行为规范002.lean#L247) · [第 16 条 · 分句条件义务](条文补录601.lean#L872) · [第 17 条 · 任一情形](条文补录002.lean#L570) · [第 18 条 · 罚款区间](数值规则.lean#L549) · [第 19 条 · 同版引款前件](条文补录10201.lean#L48) · [第 20 条 · 罚款区间](条文补录002.lean#L585) · [第 21 条 · 条件与规范方向核对](条文补录7001.lean#L131) · [第 22 条 · 条件许可行为](条文补录901.lean#L402) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L728) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L741) · [第 25 条 · 何时开始施行](条文补录14201.lean#L587) |
| [西安市敬老优待规定](原文/西安市敬老优待规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ec85e8346faa) | 17 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L138) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L177) · [第 3 条 · 及时办理](条文补录1201.lean#L559) · [第 4 条 · 村居委员会职责](条文补录701.lean#L157) · [第 5 条 · 开展活动](条文补录1701.lean#L181) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L266) · [第 7 条 · 义务](行为规范002.lean#L254) · [第 8 条 · 并列行为核对](条文补录2301.lean#L320) · [第 9 条 · 鼓励事项](条文补录1501.lean#L334) · [第 10 条 · 标准规范核对](条文补录1401.lean#L390) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 13 条 · 鼓励事项](条文补录1501.lean#L348) · [第 14 条 · 规定要求核对](条文补录1401.lean#L403) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L412) · [第 16 条 · 责令事项核对](条文补录2601.lean#L222) · [第 17 条 · 何时开始施行](条文补录002.lean#L599) |
| [西安市文明行为促进条例](原文/西安市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04) | 56 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L156) · [第 2 条 · 地域和事项](条文补录301.lean#L1295) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L206) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L519) · [第 5 条 · 直接负责事项](条文补录801.lean#L446) · [第 6 条 · 村居委员会职责](条文补录701.lean#L170) · [第 7 条 · 办理程度核对](条文补录2501.lean#L325) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L390) · [第 9 条 · 义务](行为规范002.lean#L261) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L301) · [第 11 条 · 按引导语核对前两项义务](条文补录16301.lean#L317) · [第 12 条 · 逐项履行和适用性核对](条文补录7901.lean#L114) · [第 13 条 · 分句条件义务](条文补录601.lean#L885) · [第 14 条 · 按项核对办理要求](条文补录9301.lean#L335) · [第 15 条 · 逐项履行和适用性核对](条文补录7901.lean#L134) · [第 16 条 · 义务](行为规范002.lean#L265) · [第 17 条 · 并列分句核对义务与禁止](条文补录16501.lean#L12) · [第 18 条 · 义务](行为规范002.lean#L269) · [第 19 条 · 条件许可行为](条文补录901.lean#L415) · [第 20 条 · 及时办理](条文补录1201.lean#L572) · [第 21 条 · 条件许可行为](条文补录901.lean#L428) · [第 22 条 · 适用语境与履行义务](条文补录13801.lean#L147) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 24 条 · 鼓励与支持事项](条文补录1501.lean#L362) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 26 条 · 鼓励事项](条文补录1501.lean#L376) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L517) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L531) · [第 29 条 · 并列两项任务](条文补录1101.lean#L364) · [第 30 条 · 办理依据核对](条文补录3801.lean#L96) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L532) · [第 32 条 · 义务](行为规范002.lean#L273) · [第 33 条 · 根据实际情况办理](条文补录1801.lean#L207) · [第 34 条 · 义务](行为规范002.lean#L277) · [第 35 条 · 义务](行为规范002.lean#L281) · [第 36 条 · 明示途径核对](条文补录2701.lean#L311) · [第 37 条 · 明示途径核对](条文补录2701.lean#L324) · [第 38 条 · 制定文件](条文补录1601.lean#L545) · [第 39 条 · 正向行为及其限定核对](条文补录7601.lean#L524) · [第 40 条 · 阶段义务](条文补录501.lean#L470) · [第 41 条 · 义务](行为规范002.lean#L285) · [第 42 条 · 建立与健全事项](条文补录1601.lean#L558) · [第 43 条 · 行动合法性核对](条文补录2501.lean#L338) · [第 44 条 · 义务](行为规范002.lean#L289) · [第 45 条 · 分句条件义务](条文补录601.lean#L898) · [第 46 条 · 可选委托、授权及邀请](条文补录3101.lean#L306) · [第 47 条 · 阶段义务](条文补录501.lean#L483) · [第 48 条 · 条件权利行使](条文补录901.lean#L441) · [第 49 条 · 同一记录办理事项核对](条文补录6701.lean#L507) · [第 50 条 · 列举情形之一](条文补录301.lean#L1311) · [第 51 条 · 有外部责任规定时转引](条文补录10501.lean#L354) · [第 52 条 · 前件合读与选择办理](条文补录15301.lean#L371) · [第 53 条 · 办理事项与权限核对](条文补录9801.lean#L66) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L754) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L767) · [第 56 条 · 何时开始施行](条文补录002.lean#L612) |
| [西安市旅游条例](原文/西安市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb) | 78 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L551) · [第 2 条 · 地域和事项](条文补录301.lean#L1340) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L571) · [第 5 条 · 职责分工事项](条文补录801.lean#L461) · [第 6 条 · 协助职责核对](条文补录2801.lean#L247) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L367) · [第 8 条 · 根据实际情况办理](条文补录1801.lean#L220) · [第 9 条 · 义务](行为规范002.lean#L296) · [第 10 条 · 衔接关系核对](条文补录2701.lean#L337) · [第 11 条 · 及时办理](条文补录1201.lean#L585) · [第 12 条 · 义务](行为规范002.lean#L300) · [第 13 条 · 规定要求核对](条文补录1401.lean#L416) · [第 14 条 · 条件义务](条文补录401.lean#L1198) · [第 15 条 · 禁止行为与对象同案核对](条文补录14811.lean#L12) · [第 16 条 · 义务](行为规范002.lean#L304) · [第 17 条 · 并列三项任务](条文补录1101.lean#L377) · [第 18 条 · 鼓励事项](条文补录1501.lean#L390) · [第 19 条 · 义务](行为规范002.lean#L308) · [第 20 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 21 条 · 义务履行逐份记录核对](条文补录9101.lean#L174) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L545) · [第 23 条 · 义务](行为规范002.lean#L312) · [第 24 条 · 义务](行为规范002.lean#L316) · [第 25 条 · 鼓励事项](条文补录1501.lean#L404) · [第 26 条 · 并列三项任务](条文补录1101.lean#L390) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L559) · [第 28 条 · 义务](行为规范002.lean#L320) · [第 29 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L31) · [第 30 条 · 主语或事项与履行记录](条文补录14803.lean#L12) · [第 31 条 · 实际情况和需要核对](条文补录7401.lean#L281) · [第 32 条 · 鼓励事项](条文补录1501.lean#L418) · [第 33 条 · 并列四项任务](条文补录1101.lean#L403) · [第 34 条 · 会同办理](条文补录1201.lean#L598) · [第 35 条 · 条件禁令分支核对](条文补录3701.lean#L404) · [第 36 条 · 条件义务](条文补录401.lean#L1211) · [第 37 条 · 明确事项核对](条文补录3001.lean#L77) · [第 38 条 · 制度运行与推行核对](条文补录7201.lean#L131) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L573) · [第 40 条 · 单类引用要求核对](条文补录5201.lean#L147) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L663) · [第 42 条 · 标准规范核对](条文补录1401.lean#L429) · [第 43 条 · 义务](行为规范002.lean#L324) · [第 44 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L587) · [第 46 条 · 并列行为核对](条文补录2301.lean#L334) · [第 47 条 · 禁止行为](条文补录002.lean#L625) · [第 48 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 49 条 · 直接禁止行为](条文补录1301.lean#L676) · [第 50 条 · 直接禁止行为](条文补录1301.lean#L689) · [第 51 条 · 加强工作力度核对](条文补录2801.lean#L260) · [第 52 条 · 制定文件](条文补录1601.lean#L584) · [第 53 条 · 义务](行为规范002.lean#L328) · [第 54 条 · 直接禁止行为](条文补录1301.lean#L702) · [第 55 条 · 条件义务](条文补录401.lean#L1224) · [第 56 条 · 加强工作力度核对](条文补录2801.lean#L273) · [第 57 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 58 条 · 义务](行为规范002.lean#L332) · [第 59 条 · 义务](行为规范002.lean#L336) · [第 60 条 · 公示公开要求](条文补录2401.lean#L206) · [第 61 条 · 并列行为核对](条文补录2301.lean#L348) · [第 62 条 · 及时办理](条文补录1201.lean#L611) · [第 63 条 · 依指定依据办理](条文补录1201.lean#L624) · [第 64 条 · 并列三项任务](条文补录1101.lean#L416) · [第 65 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L54) · [第 66 条 · 义务](行为规范002.lean#L340) · [第 67 条 · 义务](行为规范002.lean#L344) · [第 68 条 · 义务](行为规范002.lean#L348) · [第 69 条 · 政策表述与事项](条文补录1901.lean#L601) · [第 70 条 · 行动合法性核对](条文补录2501.lean#L351) · [第 71 条 · 罚款区间](条文补录002.lean#L643) · [第 72 条 · 责令事项核对](条文补录2601.lean#L236) · [第 73 条 · 罚款区间](条文补录002.lean#L656) · [第 74 条 · 罚款区间](条文补录002.lean#L669) · [第 75 条 · 罚款区间](数值规则.lean#L562) · [第 76 条 · 刑事责任分支](条文补录1001.lean#L780) · [第 77 条 · 有外部责任规定时转引](条文补录10501.lean#L373) · [第 78 条 · 何时开始施行](条文补录14201.lean#L601) |
| [西安市机动车停车条例](原文/西安市机动车停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9) | 68 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L566) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L192) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L192) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L221) · [第 5 条 · 分工和明示地域核对](条文补录6801.lean#L115) · [第 6 条 · 职责分工事项](条文补录801.lean#L476) · [第 7 条 · 义务](行为规范002.lean#L355) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L615) · [第 9 条 · 鼓励事项](条文补录1501.lean#L432) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L408) · [第 11 条 · 义务](行为规范002.lean#L359) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L540) · [第 13 条 · 纳入或列入事项](条文补录1601.lean#L597) · [第 14 条 · 义务](行为规范002.lean#L363) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L911) · [第 16 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [第 18 条 · 行动合法性核对](条文补录2501.lean#L364) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L556) · [第 20 条 · 单项政策用词核对](条文补录6401.lean#L67) · [第 21 条 · 法律法规转致](条文补录1001.lean#L793) · [第 22 条 · 单独分句中的选择办理](条文补录16401.lean#L173) · [第 23 条 · 可选行为及其限定核对](条文补录7601.lean#L572) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L168) · [第 25 条 · 办理程度核对](条文补录2501.lean#L377) · [第 26 条 · 普遍禁止](条文补录701.lean#L183) · [第 27 条 · 分项义务](条文补录301.lean#L1356) · [第 28 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L334) · [第 29 条 · 任一情形](条文补录002.lean#L683) · [第 30 条 · 条件许可行为](条文补录901.lean#L454) · [第 31 条 · 列举的两种以上主体身份](条文补录31801.lean#L8) · [第 32 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L147) · [第 33 条 · 条件义务](条文补录401.lean#L1237) · [第 34 条 · 行动合法性核对](条文补录2501.lean#L390) · [第 35 条 · 日数余量](条文补录002.lean#L701) · [第 36 条 · 期限余量](数值规则.lean#L575) · [第 37 条 · 同案两步履行核对](条文补录6001.lean#L235) · [第 38 条 · 行动与明示依据核对](条文补录2501.lean#L403) · [第 39 条 · 纳入或列入事项](条文补录1601.lean#L610) · [第 40 条 · 指定主体实际经办的核对](条文补录13901.lean#L384) · [第 41 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L126) · [第 42 条 · 主体许可行为](条文补录901.lean#L467) · [第 43 条 · 单独分句中的履行义务](条文补录16401.lean#L191) · [第 44 条 · 并列禁止记录核对](条文补录10101.lean#L172) · [第 45 条 · 禁止行为与对象同案核对](条文补录7601.lean#L588) · [第 46 条 · 分项义务](条文补录301.lean#L1376) · [第 47 条 · 并列行为核对](条文补录2301.lean#L362) · [第 48 条 · 明示主体的整句履行义务](条文补录14901.lean#L96) · [第 49 条 · 并列原则分项复核](条文补录5901.lean#L236) · [第 50 条 · 依法履行事项核对](条文补录5501.lean#L40) · [第 51 条 · 分项义务](条文补录301.lean#L1398) · [第 52 条 · 直接禁止行为](条文补录1301.lean#L715) · [第 53 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L159) · [第 54 条 · 对应履行行为与禁止行为](条文补录9501.lean#L54) · [第 55 条 · 办理场合下的禁令记录](条文补录14804.lean#L13) · [第 56 条 · 明示办理依据核对](条文补录6301.lean#L90) · [第 57 条 · 禁止](行为规范002.lean#L367) · [第 58 条 · 同版引条前件](条文补录10201.lean#L66) · [第 59 条 · 罚款区间](条文补录002.lean#L719) · [第 60 条 · 罚款区间](条文补录002.lean#L732) · [第 61 条 · 罚款区间](条文补录002.lean#L745) · [第 62 条 · 罚款区间](条文补录002.lean#L758) · [第 63 条 · 前件和对应事项之事实前提](条文补录19501.lean#L134) · [第 64 条 · 罚款区间](条文补录002.lean#L771) · [第 65 条 · 有外部责任规定时转引](条文补录10501.lean#L392) · [第 66 条 · 刑事责任分支](条文补录1001.lean#L806) · [第 67 条 · 指定主体实际经办的核对](条文补录13901.lean#L401) · [第 68 条 · 何时开始施行](条文补录14201.lean#L615) |
| [西安市村镇建设条例](原文/西安市村镇建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L596) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L222) · [第 3 条 · 并列原则核对](条文补录1401.lean#L442) · [第 4 条 · 直接负责事项](条文补录801.lean#L506) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L435) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L629) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L259) · [第 8 条 · 规划方案核对](条文补录1401.lean#L455) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L426) · [第 10 条 · 义务](行为规范002.lean#L401) · [第 11 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L48) · [第 12 条 · 制定文件](条文补录1601.lean#L623) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L444) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L462) · [第 15 条 · 条件义务](条文补录401.lean#L1289) · [第 16 条 · 编制文件](条文补录1601.lean#L636) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L643) · [第 18 条 · 加强工作](条文补录1701.lean#L194) · [第 19 条 · 鼓励事项](条文补录1501.lean#L460) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L604) · [第 21 条 · 擅自行为禁止核对](条文补录6901.lean#L55) · [第 22 条 · 逐项履行和适用性核对](条文补录7901.lean#L152) · [第 23 条 · 期限余量](数值规则.lean#L601) · [第 24 条 · 阶段义务](条文补录501.lean#L496) · [第 25 条 · 义务](行为规范002.lean#L405) · [第 26 条 · 明示办理依据核对](条文补录6301.lean#L106) · [第 27 条 · 数量上限](条文补录101.lean#L508) · [第 28 条 · 及时办理](条文补录1201.lean#L650) · [第 29 条 · 按项核对办理要求](条文补录9301.lean#L369) · [第 30 条 · 加强工作力度核对](条文补录2801.lean#L299) · [第 31 条 · 义务](行为规范002.lean#L409) · [第 32 条 · 条件义务](条文补录401.lean#L1302) · [第 33 条 · 遵照依据核对](条文补录2701.lean#L350) · [第 34 条 · 数量上限](条文补录101.lean#L520) · [第 35 条 · 主语或事项与履行记录](条文补录10701.lean#L480) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L620) · [第 37 条 · 可选行为记录](条文补录9901.lean#L145) · [第 38 条 · 义务](行为规范002.lean#L413) · [第 39 条 · 加强工作](条文补录1701.lean#L207) · [第 40 条 · 村居委员会职责](条文补录701.lean#L209) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L793) · [第 42 条 · 鼓励事项](条文补录1501.lean#L474) · [第 43 条 · 组织职责核对](条文补录2801.lean#L312) · [第 44 条 · 禁止行为](条文补录002.lean#L864) · [第 45 条 · 责令事项核对](条文补录2601.lean#L292) · [第 46 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 47 条 · 倍数罚款](条文补录101.lean#L533) · [第 48 条 · 责令事项核对](条文补录2601.lean#L306) · [第 49 条 · 罚款区间](条文补录002.lean#L881) · [第 50 条 · 罚款区间](条文补录002.lean#L894) · [第 51 条 · 地方分句所引依据的类别与衔接方式](条文补录30501.lean#L8) · [第 52 条 · 阶段义务](条文补录501.lean#L509) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L832) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L845) · [第 55 条 · 有外部责任规定时转引](条文补录10501.lean#L430) · [第 56 条 · 何时开始施行](条文补录14201.lean#L643) |
| [西安市查处摩托车和非机动车非法载客若干规定](原文/西安市查处摩托车和非机动车非法载客若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176096748fa3b07) | 10 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L174) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L237) · [第 3 条 · 直接禁止行为](条文补录1301.lean#L806) · [第 4 条 · 罚款区间](数值规则.lean#L615) · [第 5 条 · 日数余量](条文补录002.lean#L907) · [第 6 条 · 指定承办关系与权限](条文补录21501.lean#L9) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L425) · [第 8 条 · 刑事责任分支](条文补录1001.lean#L858) · [第 9 条 · 刑事责任分支](条文补录1001.lean#L871) · [第 10 条 · 何时开始施行](条文补录002.lean#L921) |
| [西安市民用建筑节能条例](原文/西安市民用建筑节能条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e) | 62 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L210) · [第 2 条 · 地域和事项](条文补录301.lean#L1478) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L116) · [第 4 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L43) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L675) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L688) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L657) · [第 8 条 · 义务](行为规范002.lean#L420) · [第 9 条 · 标准规范核对](条文补录1401.lean#L468) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L369) · [第 11 条 · 并列两项任务](条文补录1101.lean#L442) · [第 12 条 · 单项政策用词核对](条文补录6401.lean#L86) · [第 13 条 · 并列三项任务](条文补录1101.lean#L455) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L671) · [第 15 条 · 义务](行为规范002.lean#L424) · [第 16 条 · 阶段义务](条文补录501.lean#L574) · [第 17 条 · 义务](行为规范002.lean#L428) · [第 18 条 · 义务](行为规范002.lean#L432) · [第 19 条 · 明确事项核对](条文补录3001.lean#L90) · [第 20 条 · 义务](行为规范002.lean#L436) · [第 21 条 · 义务](行为规范002.lean#L440) · [第 22 条 · 义务](行为规范002.lean#L444) · [第 23 条 · 条件下的义务与禁止](条文补录601.lean#L937) · [第 24 条 · 义务](行为规范002.lean#L448) · [第 25 条 · 鼓励事项](条文补录1501.lean#L488) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L950) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L539) · [第 28 条 · 并列原则核对](条文补录1401.lean#L481) · [第 29 条 · 义务限定核对·依据或标准](条文补录10001.lean#L180) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L636) · [第 31 条 · 正向行为及其限定核对](条文补录7601.lean#L652) · [第 32 条 · 并列行为核对](条文补录2301.lean#L418) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L832) · [第 34 条 · 办理程度核对](条文补录2501.lean#L429) · [第 35 条 · 并列三项任务](条文补录1101.lean#L468) · [第 36 条 · 按项核对办理要求](条文补录9301.lean#L420) · [第 37 条 · 行动与明示依据核对](条文补录2501.lean#L442) · [第 38 条 · 标准规范核对](条文补录1401.lean#L494) · [第 39 条 · 遵照依据核对](条文补录2701.lean#L376) · [第 40 条 · 明列依据与办理记录核对](条文补录7401.lean#L296) · [第 41 条 · 建立或设立事项](条文补录1601.lean#L701) · [第 42 条 · 义务](行为规范002.lean#L452) · [第 43 条 · 鼓励事项](条文补录1501.lean#L502) · [第 44 条 · 义务限定核对·行为方式](条文补录10001.lean#L201) · [第 45 条 · 鼓励事项](条文补录1501.lean#L516) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L685) · [第 47 条 · 并列四项任务](条文补录1101.lean#L481) · [第 48 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L30) · [第 49 条 · 适用语境与履行义务](条文补录13801.lean#L181) · [第 50 条 · 正向行为及其限定核对](条文补录7601.lean#L668) · [第 51 条 · 罚款区间](条文补录002.lean#L934) · [第 52 条 · 条件与规范方向核对](条文补录7001.lean#L146) · [第 53 条 · 罚款区间](条文补录002.lean#L951) · [第 54 条 · 罚款区间](条文补录002.lean#L968) · [第 55 条 · 罚款区间](条文补录002.lean#L981) · [第 56 条 · 罚款区间](数值规则.lean#L633) · [第 57 条 · 罚款区间](条文补录002.lean#L994) · [第 58 条 · 罚款区间](条文补录002.lean#L1008) · [第 59 条 · 列举行为处分核对](条文补录3401.lean#L68) · [第 60 条 · 有外部责任规定时转引](条文补录10501.lean#L468) · [第 61 条 · 单独分句中的履行义务](条文补录16401.lean#L227) · [第 62 条 · 何时开始施行](条文补录14201.lean#L671) |
| [西安市气象灾害防御条例](原文/西安市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f793025803d8c) | 37 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L29) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L84) · [第 3 条 · 地域和事项](条文补录301.lean#L1494) · [第 4 条 · 加强工作](条文补录1701.lean#L220) · [第 5 条 · 直接负责事项](条文补录801.lean#L521) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L100) · [第 7 条 · 多项原则分项复核](条文补录5901.lean#L266) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L699) · [第 9 条 · 指定主体实际经办的核对](条文补录13901.lean#L452) · [第 10 条 · 清单义务适用](条文补录2001.lean#L363) · [第 11 条 · 规划方案核对](条文补录1401.lean#L507) · [第 12 条 · 加强工作](条文补录1701.lean#L233) · [第 13 条 · 层级履行核对](条文补录4701.lean#L73) · [第 14 条 · 当时履责分支核对](条文补录3701.lean#L418) · [第 15 条 · 行动与明示依据核对](条文补录2501.lean#L455) · [第 16 条 · 义务](行为规范002.lean#L459) · [第 17 条 · 加强工作力度核对](条文补录2801.lean#L338) · [第 18 条 · 及时办理](条文补录1201.lean#L676) · [第 19 条 · 义务](行为规范002.lean#L463) · [第 20 条 · 并列两项任务](条文补录1101.lean#L494) · [第 21 条 · 任一情形](条文补录002.lean#L1021) · [第 22 条 · 并列五项任务](条文补录1101.lean#L507) · [第 23 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L62) · [第 24 条 · 组织活动](条文补录1701.lean#L246) · [第 25 条 · 并列两项任务](条文补录1101.lean#L520) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L461) · [第 27 条 · 分句条件义务](条文补录601.lean#L963) · [第 28 条 · 义务](行为规范002.lean#L467) · [第 29 条 · 罚款区间](数值规则.lean#L646) · [第 30 条 · 罚款区间](条文补录002.lean#L1039) · [第 31 条 · 依法办理主体核对](条文补录5501.lean#L54) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L897) · [第 33 条 · 罚款区间](条文补录002.lean#L1052) · [第 34 条 · 条件与规范方向核对](条文补录7001.lean#L161) · [第 35 条 · 条件许可行为](条文补录901.lean#L493) · [第 36 条 · 履职行为行政处分核对](条文补录3401.lean#L82) · [第 37 条 · 何时开始施行](条文补录14201.lean#L685) |
| [西安市流动人口计划生育条例](原文/西安市流动人口计划生育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6fa847231a) | 36 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L131) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L137) · [第 4 条 · 并列原则核对](条文补录1401.lean#L533) · [第 5 条 · 指定主体共同办理的核对](条文补录13901.lean#L486) · [第 6 条 · 并列义务](条文补录401.lean#L1341) · [第 7 条 · 职责分工事项](条文补录801.lean#L536) · [第 8 条 · 办理管理主体](条文补录2201.lean#L311) · [第 9 条 · 分项义务](条文补录301.lean#L1526) · [第 10 条 · 分项义务](条文补录301.lean#L1547) · [第 11 条 · 分项义务](条文补录301.lean#L1570) · [第 12 条 · 村居委员会职责](条文补录701.lean#L235) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L368) · [第 14 条 · 分项义务](条文补录301.lean#L1592) · [第 15 条 · 义务](行为规范002.lean#L509) · [第 16 条 · 日数余量](条文补录002.lean#L1156) · [第 17 条 · 期限余量](数值规则.lean#L674) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L432) · [第 19 条 · 按引导语核对前两项的归属](条文补录16301.lean#L385) · [第 20 条 · 条件义务](条文补录401.lean#L1354) · [第 21 条 · 日数余量](条文补录002.lean#L1169) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L700) · [第 23 条 · 日数余量](条文补录002.lean#L1182) · [第 24 条 · 日数余量](条文补录002.lean#L1195) · [第 25 条 · 条件义务](条文补录401.lean#L1367) · [第 26 条 · 同句分段核对义务与义务](条文补录14808.lean#L30) · [第 27 条 · 明列依据与办理记录核对](条文补录7401.lean#L311) · [第 28 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L60) · [第 29 条 · 义务](行为规范002.lean#L513) · [第 30 条 · 任一情形](条文补录002.lean#L1208) · [第 31 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L227) · [第 32 条 · 条件与规范方向核对](条文补录7001.lean#L176) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 34 条 · 司法机关追究分支](条文补录1001.lean#L910) · [第 35 条 · 转引依据与办理记录](条文补录13501.lean#L90) · [第 36 条 · 何时开始施行](条文补录14201.lean#L713) |
| [西安市涉案物品价格鉴证条例](原文/西安市涉案物品价格鉴证条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79a53ee8521e) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L626) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L102) · [第 3 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L198) · [第 4 条 · 直接负责事项](条文补录801.lean#L551) · [第 5 条 · 单类引用要求核对](条文补录5201.lean#L177) · [第 6 条 · 多项原则分项复核](条文补录5901.lean#L281) · [第 7 条 · 单字义务词与前件与履行记录](条文补录18301.lean#L120) · [第 8 条 · 逐项履行和适用性核对](条文补录7901.lean#L170) · [第 9 条 · 前件和对应事项之事后办理](条文补录19501.lean#L188) · [第 10 条 · 列举情形择一核对](条文补录4201.lean#L165) · [第 11 条 · 单独分句中的禁止行为](条文补录16401.lean#L263) · [第 12 条 · 实际情况和需要核对](条文补录7401.lean#L326) · [第 13 条 · 另有规定分支的适用入口](条文补录30501.lean#L30) · [第 14 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L138) · [第 15 条 · 期限余量](数值规则.lean#L687) · [第 16 条 · 工作日数余量](条文补录002.lean#L1225) · [第 17 条 · 前件和对应事项之事实前提](条文补录19501.lean#L206) · [第 18 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L156) · [第 19 条 · 明列依据与办理记录核对](条文补录7401.lean#L341) · [第 20 条 · 明列经办方与办理记录](条文补录12401.lean#L42) · [第 21 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L245) · [第 22 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L215) · [第 23 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L232) · [第 24 条 · 义务履行逐份记录核对](条文补录9101.lean#L192) · [第 25 条 · 何时开始施行](条文补录14201.lean#L727) |
| [西安市物业管理条例](原文/西安市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c) | 116 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L671) · [第 2 条 · 地域和事项](条文补录301.lean#L1720) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L131) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L164) · [第 5 条 · 职责分工事项](条文补录801.lean#L596) · [第 6 条 · 义务](行为规范002.lean#L586) · [第 7 条 · 义务](行为规范002.lean#L590) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L727) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L194) · [第 10 条 · 日数余量](条文补录002.lean#L1545) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L437) · [第 12 条 · 日数余量](条文补录002.lean#L1562) · [第 13 条 · 分项义务](条文补录301.lean#L1736) · [第 14 条 · 日数余量](条文补录002.lean#L1579) · [第 15 条 · 条件与规范方向核对](条文补录7001.lean#L191) · [第 16 条 · 可选行为及其限定核对](条文补录7601.lean#L764) · [第 17 条 · 条件义务](条文补录401.lean#L1432) · [第 18 条 · 分句条件义务](条文补录601.lean#L1119) · [第 19 条 · 书面办理要求核对](条文补录5801.lean#L10) · [第 20 条 · 条件许可行为](条文补录901.lean#L506) · [第 21 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 22 条 · 可选手段及所属事项核对](条文补录9001.lean#L26) · [第 23 条 · 明列事项的承办核对](条文补录10601.lean#L131) · [第 24 条 · 期限余量](数值规则.lean#L726) · [第 25 条 · 日数余量](条文补录002.lean#L1593) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L805) · [第 27 条 · 分项义务](条文补录301.lean#L1758) · [第 28 条 · 禁止行为](条文补录002.lean#L1611) · [第 29 条 · 日数余量](条文补录002.lean#L1631) · [第 30 条 · 按项核对办理要求](条文补录9301.lean#L454) · [第 31 条 · 条件义务](条文补录401.lean#L1445) · [第 32 条 · 日数余量](条文补录002.lean#L1645) · [第 33 条 · 任一情形](条文补录002.lean#L1660) · [第 34 条 · 比例下限](条文补录101.lean#L594) · [第 35 条 · 日数余量](条文补录002.lean#L1676) · [第 36 条 · 日数余量](条文补录002.lean#L1690) · [第 37 条 · 公示公开要求](条文补录2401.lean#L232) · [第 38 条 · 建立或设立事项](条文补录1601.lean#L818) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L858) · [第 40 条 · 并列三项任务](条文补录1101.lean#L624) · [第 41 条 · 工作日数余量](条文补录002.lean#L1704) · [第 42 条 · 分工和事项分别核对](条文补录6801.lean#L130) · [第 43 条 · 日数余量](条文补录002.lean#L1718) · [第 44 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L403) · [第 45 条 · 业主参与及过半同意](条文补录201.lean#L44) · [第 46 条 · 条件禁止](条文补录401.lean#L1458) · [第 47 条 · 按项核对办理要求](条文补录9301.lean#L471) · [第 48 条 · 列举前两项归类核对](条文补录6101.lean#L164) · [第 49 条 · 日数余量](条文补录002.lean#L1732) · [第 50 条 · 日数余量](条文补录002.lean#L1746) · [第 51 条 · 前件合读与选择办理](条文补录15301.lean#L515) · [第 52 条 · 条件履责分支核对](条文补录3701.lean#L460) · [第 53 条 · 逐项履行核对](条文补录4301.lean#L76) · [第 54 条 · 条件禁止](条文补录401.lean#L1471) · [第 55 条 · 日数余量](条文补录002.lean#L1761) · [第 56 条 · 日数余量](条文补录002.lean#L1775) · [第 57 条 · 任一情形](条文补录002.lean#L1793) · [第 58 条 · 条件与规范方向核对](条文补录7001.lean#L206) · [第 59 条 · 阶段禁止](条文补录501.lean#L652) · [第 60 条 · 日数余量](条文补录002.lean#L1810) · [第 61 条 · 阶段义务](条文补录501.lean#L665) · [第 62 条 · 分项义务](条文补录301.lean#L1785) · [第 63 条 · 两项禁止](条文补录601.lean#L1132) · [第 64 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L48) · [第 65 条 · 条件下的两项义务](条文补录601.lean#L1145) · [第 66 条 · 义务](行为规范002.lean#L594) · [第 67 条 · 前件合读与履行义务](条文补录15301.lean#L533) · [第 68 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 69 条 · 条件履责分支核对](条文补录3701.lean#L474) · [第 70 条 · 两项禁止](条文补录601.lean#L1158) · [第 71 条 · 日数余量](条文补录002.lean#L1823) · [第 72 条 · 条件义务](条文补录401.lean#L1484) · [第 73 条 · 依明示要求办理](条文补录1801.lean#L324) · [第 74 条 · 同一记录办理事项核对](条文补录6701.lean#L587) · [第 75 条 · 可选申请及提议](条文补录3101.lean#L348) · [第 76 条 · 按引导语核对前两项的归属](条文补录16301.lean#L419) · [第 77 条 · 义务](行为规范002.lean#L598) · [第 78 条 · 对应履行行为与禁止行为](条文补录9501.lean#L75) · [第 79 条 · 分项禁止](条文补录301.lean#L1812) · [第 80 条 · 阶段义务](条文补录501.lean#L678) · [第 81 条 · 禁止事项正反记录核对](条文补录9701.lean#L472) · [第 82 条 · 条件义务](条文补录401.lean#L1497) · [第 83 条 · 按明文援引核对办理](条文补录9401.lean#L183) · [第 84 条 · 义务](行为规范002.lean#L602) · [第 85 条 · 直接禁止行为](条文补录1301.lean#L871) · [第 86 条 · 义务](行为规范002.lean#L606) · [第 87 条 · 对字限定与同案行为核对](条文补录8101.lean#L101) · [第 88 条 · 应为事项正反记录核对](条文补录9701.lean#L492) · [第 89 条 · 条件与规范方向核对](条文补录7001.lean#L221) · [第 90 条 · 阶段义务](条文补录501.lean#L691) · [第 91 条 · 事后履责分支核对](条文补录3701.lean#L488) · [第 92 条 · 义务](行为规范002.lean#L610) · [第 93 条 · 建立与健全事项](条文补录1601.lean#L831) · [第 94 条 · 并列四项任务](条文补录1101.lean#L637) · [第 95 条 · 分项义务](条文补录301.lean#L1838) · [第 96 条 · 分项义务](条文补录301.lean#L1859) · [第 97 条 · 分项义务](条文补录301.lean#L1883) · [第 98 条 · 义务](行为规范002.lean#L614) · [第 99 条 · 按引导语核对前两项的归属](条文补录16301.lean#L436) · [第 100 条 · 工作日数余量](条文补录002.lean#L1837) · [第 101 条 · 处分对象与直接责任核对](条文补录8701.lean#L75) · [第 102 条 · 罚款区间](条文补录002.lean#L1852) · [第 103 条 · 责令限期改正事项核对](条文补录8901.lean#L56) · [第 104 条 · 罚款区间](条文补录002.lean#L1868) · [第 105 条 · 机关承办候选逐项核对](条文补录6601.lean#L74) · [第 106 条 · 罚款区间](条文补录002.lean#L1881) · [第 107 条 · 责令限期改正事项核对](条文补录8901.lean#L71) · [第 108 条 · 罚款区间](条文补录002.lean#L1894) · [第 109 条 · 刑事责任分支](条文补录1001.lean#L962) · [第 110 条 · 明示承办与办理环节](条文补录6501.lean#L186) · [第 111 条 · 阶段义务](条文补录501.lean#L704) · [第 112 条 · 刑事责任分支](条文补录1001.lean#L975) · [第 113 条 · 刑事责任分支](条文补录1001.lean#L988) · [第 114 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L420) · [第 115 条 · 参照执行与事项核对](条文补录8501.lean#L179) · [第 116 条 · 何时开始施行](条文补录14201.lean#L786) |
| [西安市环境噪声污染防治条例](原文/西安市环境噪声污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L686) · [第 2 条 · 地域和事项](条文补录301.lean#L1960) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L512) · [第 4 条 · 指定主体实际经办的核对](条文补录14807.lean#L10) · [第 5 条 · 村居委员会职责](条文补录701.lean#L287) · [第 6 条 · 分句条件义务](条文补录601.lean#L1184) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L741) · [第 8 条 · 义务](行为规范002.lean#L651) · [第 9 条 · 义务](行为规范002.lean#L655) · [第 10 条 · 义务](行为规范002.lean#L659) · [第 11 条 · 分句条件义务](条文补录601.lean#L1197) · [第 12 条 · 义务](行为规范002.lean#L663) · [第 13 条 · 明示途径核对](条文补录2701.lean#L441) · [第 14 条 · 分句条件义务](条文补录601.lean#L1210) · [第 15 条 · 阶段禁止](条文补录501.lean#L717) · [第 16 条 · 禁止行为与对象同案核对](条文补录7601.lean#L796) · [第 17 条 · 分句条件义务](条文补录601.lean#L1223) · [第 18 条 · 并列行为核对](条文补录2301.lean#L502) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L884) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L502) · [第 21 条 · 义务限定核对·依据或标准](条文补录10001.lean#L243) · [第 22 条 · 明示义务主体与共同条件](条文补录27201.lean#L30) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L516) · [第 24 条 · 条件义务](条文补录401.lean#L1536) · [第 25 条 · 制定文件](条文补录1601.lean#L857) · [第 26 条 · 义务](行为规范002.lean#L667) · [第 27 条 · 按引导语核对前两项的归属](条文补录16301.lean#L487) · [第 28 条 · 提前量](条文补录101.lean#L645) · [第 29 条 · 义务](行为规范002.lean#L671) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L1236) · [第 31 条 · 加强工作](条文补录1701.lean#L285) · [第 32 条 · 条件义务](条文补录401.lean#L1549) · [第 33 条 · 组织职责核对](条文补录2801.lean#L377) · [第 34 条 · 标准规范核对](条文补录1401.lean#L572) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L897) · [第 36 条 · 条件义务](条文补录401.lean#L1562) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L619) · [第 38 条 · 条件义务](条文补录401.lean#L1575) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L910) · [第 40 条 · 建立与健全事项](条文补录1601.lean#L870) · [第 41 条 · 义务](行为规范002.lean#L675) · [第 42 条 · 义务](行为规范002.lean#L679) · [第 43 条 · 义务](行为规范002.lean#L683) · [第 44 条 · 条件下的两项义务](条文补录601.lean#L1249) · [第 45 条 · 条件下的两项义务](条文补录601.lean#L1262) · [第 46 条 · 前件合读与履行义务](条文补录15301.lean#L551) · [第 47 条 · 工作日数余量](条文补录002.lean#L2084) · [第 48 条 · 罚款区间](条文补录002.lean#L2100) · [第 49 条 · 按引导语核对前两项的归属](条文补录16301.lean#L504) · [第 50 条 · 按引导语核对前两项的归属](条文补录16301.lean#L521) · [第 51 条 · 罚款区间](条文补录002.lean#L2120) · [第 52 条 · 罚款区间](数值规则.lean#L753) · [第 53 条 · 罚款区间](条文补录002.lean#L2134) · [第 54 条 · 责令事项及前提核对](条文补录13701.lean#L191) · [第 55 条 · 按引导语核对前两项的归属](条文补录16301.lean#L538) · [第 56 条 · 按引导语核对前两项的归属](条文补录16301.lean#L555) · [第 57 条 · 何时开始施行](条文补录14201.lean#L800) |
| [西安市生活垃圾分类管理条例](原文/西安市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd) | 81 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L701) · [第 2 条 · 地域和事项](条文补录301.lean#L1976) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L120) · [第 4 条 · 明列经办方与办理记录](条文补录12401.lean#L57) · [第 5 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 6 条 · 并列两项任务](条文补录1101.lean#L663) · [第 7 条 · 职责分工事项](条文补录801.lean#L611) · [第 8 条 · 义务](行为规范002.lean#L690) · [第 9 条 · 行动与明示依据核对](条文补录2501.lean#L494) · [第 10 条 · 制定编制主体](条文补录2201.lean#L350) · [第 11 条 · 组织开展职责核对](条文补录2801.lean#L390) · [第 12 条 · 将字限定与同案行为核对](条文补录8101.lean#L116) · [第 13 条 · 鼓励事项](条文补录1501.lean#L572) · [第 14 条 · 义务](行为规范002.lean#L694) · [第 15 条 · 义务](行为规范002.lean#L698) · [第 16 条 · 义务](行为规范002.lean#L702) · [第 17 条 · 禁止行为与对象同案核对](条文补录7601.lean#L812) · [第 18 条 · 条件义务](条文补录401.lean#L1588) · [第 19 条 · 义务](行为规范002.lean#L706) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L1275) · [第 21 条 · 义务](行为规范002.lean#L710) · [第 22 条 · 义务](行为规范002.lean#L714) · [第 23 条 · 工作措施与目标分列核对](条文补录10401.lean#L202) · [第 24 条 · 分项义务](条文补录301.lean#L1992) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L516) · [第 26 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L437) · [第 27 条 · 单类引用要求核对](条文补录5201.lean#L222) · [第 28 条 · 按项核对办理要求](条文补录9301.lean#L488) · [第 29 条 · 分项义务](条文补录301.lean#L2016) · [第 30 条 · 条件禁止](条文补录401.lean#L1601) · [第 31 条 · 依明示要求办理](条文补录1801.lean#L337) · [第 32 条 · 数量上限](条文补录101.lean#L658) · [第 33 条 · 义务限定核对·处置对象](条文补录10001.lean#L264) · [第 34 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L249) · [第 35 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L266) · [第 36 条 · 前件合读与禁止行为](条文补录15301.lean#L569) · [第 37 条 · 分项义务](条文补录301.lean#L2038) · [第 38 条 · 提前量](条文补录101.lean#L673) · [第 39 条 · 条件义务](条文补录401.lean#L1614) · [第 40 条 · 义务履行逐份记录核对](条文补录9101.lean#L210) · [第 41 条 · 义务](行为规范002.lean#L718) · [第 42 条 · 许可条件与依据](条文补录2101.lean#L207) · [第 43 条 · 按明文援引核对办理](条文补录9401.lean#L202) · [第 44 条 · 鼓励事项](条文补录1501.lean#L586) · [第 45 条 · 并列两项任务](条文补录1101.lean#L676) · [第 46 条 · 依指定依据办理](条文补录1201.lean#L741) · [第 47 条 · 依明示要求办理](条文补录1801.lean#L350) · [第 48 条 · 并列义务](条文补录401.lean#L1627) · [第 49 条 · 条件义务](条文补录401.lean#L1640) · [第 50 条 · 依指定依据办理](条文补录1201.lean#L754) · [第 51 条 · 鼓励事项](条文补录1501.lean#L600) · [第 52 条 · 义务](行为规范002.lean#L722) · [第 53 条 · 加强工作](条文补录1701.lean#L298) · [第 54 条 · 许可条件与方式](条文补录2101.lean#L220) · [第 55 条 · 政策表述与事项](条文补录1901.lean#L755) · [第 56 条 · 纳入或列入事项](条文补录1601.lean#L883) · [第 57 条 · 义务](行为规范002.lean#L726) · [第 58 条 · 建立与健全事项](条文补录1601.lean#L896) · [第 59 条 · 村居委员会职责](条文补录701.lean#L300) · [第 60 条 · 纳入或列入事项](条文补录1601.lean#L909) · [第 61 条 · 并列两项任务](条文补录1101.lean#L689) · [第 62 条 · 义务](行为规范002.lean#L730) · [第 63 条 · 义务](行为规范002.lean#L734) · [第 64 条 · 并列两项任务](条文补录1101.lean#L702) · [第 65 条 · 及时办理](条文补录1201.lean#L767) · [第 66 条 · 罚款区间](数值规则.lean#L766) · [第 67 条 · 罚款区间](条文补录002.lean#L2147) · [第 68 条 · 罚款区间](条文补录002.lean#L2168) · [第 69 条 · 事项与原文指定办理方](条文补录18801.lean#L62) · [第 70 条 · 罚款区间](条文补录002.lean#L2181) · [第 71 条 · 罚款区间](条文补录002.lean#L2199) · [第 72 条 · 罚款区间](条文补录002.lean#L2219) · [第 73 条 · 罚款区间](条文补录002.lean#L2232) · [第 74 条 · 罚款区间](条文补录002.lean#L2245) · [第 75 条 · 罚款区间](条文补录002.lean#L2258) · [第 76 条 · 阶段义务](条文补录501.lean#L730) · [第 77 条 · 刑事责任分支](条文补录1001.lean#L1027) · [第 78 条 · 另有规定援引核对](条文补录8001.lean#L131) · [第 79 条 · 地方分句所引依据的类别与衔接方式](条文补录30501.lean#L52) · [第 80 条 · 指定主体实际经办的核对](条文补录13901.lean#L554) · [第 81 条 · 何时开始施行](条文补录18101.lean#L14) |
| [西安市知识产权保护和促进条例](原文/西安市知识产权保护和促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec90118c71ce) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L716) · [第 2 条 · 地域和事项](条文补录302.lean#L14) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L326) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L922) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录14802.lean#L11) · [第 6 条 · 鼓励事项](条文补录1501.lean#L614) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L769) · [第 8 条 · 义务](行为规范002.lean#L741) · [第 9 条 · 并列四项任务](条文补录1101.lean#L715) · [第 10 条 · 义务](行为规范002.lean#L745) · [第 11 条 · 义务](行为规范002.lean#L749) · [第 12 条 · 义务](行为规范002.lean#L753) · [第 13 条 · 并列四项任务](条文补录1101.lean#L728) · [第 14 条 · 义务](行为规范002.lean#L757) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L363) · [第 16 条 · 义务](行为规范002.lean#L761) · [第 17 条 · 义务](行为规范002.lean#L765) · [第 18 条 · 义务](行为规范002.lean#L769) · [第 19 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L783) · [第 21 条 · 明示主体的整句履行义务](条文补录14901.lean#L113) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L797) · [第 23 条 · 主体许可行为](条文补录901.lean#L545) · [第 24 条 · 义务](行为规范002.lean#L773) · [第 25 条 · 清单义务适用](条文补录2001.lean#L377) · [第 26 条 · 义务](行为规范002.lean#L777) · [第 27 条 · 义务](行为规范002.lean#L781) · [第 28 条 · 义务](行为规范002.lean#L785) · [第 29 条 · 有外部责任规定时转引](条文补录10501.lean#L544) · [第 30 条 · 授权范围和办理记录](条文补录10901.lean#L165) · [31](施行日期.lean#L1) |
| [西安市税收保障条例](原文/西安市税收保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e224572110) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L761) · [第 2 条 · 地域和事项](条文补录302.lean#L72) · [第 3 条 · 层级履行核对](条文补录4701.lean#L88) · [第 4 条 · 并列三项任务](条文补录1101.lean#L832) · [第 5 条 · 直接负责事项](条文补录801.lean#L686) · [第 6 条 · 适应关系核对](条文补录2701.lean#L467) · [第 7 条 · 义务](行为规范001.lean#L122) · [第 8 条 · 义务](行为规范001.lean#L126) · [第 9 条 · 义务](行为规范001.lean#L130) · [第 10 条 · 并列义务](条文补录401.lean#L1679) · [第 11 条 · 加强工作](条文补录1701.lean#L337) · [第 12 条 · 义务](行为规范001.lean#L134) · [第 13 条 · 会同分工核对](条文补录4401.lean#L44) · [第 14 条 · 首项核对办理要求](条文补录17501.lean#L54) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L949) · [第 16 条 · 分项义务](条文补录302.lean#L88) · [第 17 条 · 阶段义务](条文补录501.lean#L743) · [第 18 条 · 条件义务](条文补录401.lean#L1692) · [第 19 条 · 义务](行为规范001.lean#L138) · [第 20 条 · 义务](行为规范001.lean#L142) · [第 21 条 · 义务](行为规范001.lean#L146) · [第 22 条 · 义务](行为规范001.lean#L150) · [第 23 条 · 义务](行为规范001.lean#L154) · [第 24 条 · 义务](行为规范001.lean#L158) · [第 25 条 · 办理管理主体](条文补录2201.lean#L415) · [第 26 条 · 分句条件义务](条文补录601.lean#L1314) · [第 27 条 · 义务](行为规范001.lean#L162) · [第 28 条 · 条件义务](条文补录401.lean#L1705) · [第 29 条 · 责令限期改正事项核对](条文补录8901.lean#L101) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L1092) · [第 31 条 · 处理依据转引核对](条文补录13701.lean#L209) · [第 32 条 · 何时开始施行](条文补录14201.lean#L842) |
| [西安市经纪人条例](原文/西安市经纪人条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7997aea755e9) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L776) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L138) · [第 3 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L174) · [第 4 条 · 单项禁止记录核对](条文补录10101.lean#L212) · [第 5 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 6 条 · 指定事件之后的办理记录](条文补录13601.lean#L26) · [第 7 条 · 数量下限](条文补录101.lean#L697) · [第 8 条 · 逐项履行和适用性核对](条文补录7901.lean#L187) · [第 9 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L192) · [第 10 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L210) · [第 11 条 · 单字义务词与前件与履行记录](条文补录18301.lean#L228) · [第 12 条 · 单类引用要求核对](条文补录5201.lean#L252) · [第 13 条 · 逐项权利核对](条文补录4301.lean#L92) · [第 14 条 · 清单义务适用](条文补录2001.lean#L405) · [第 15 条 · 清单禁止适用](条文补录2001.lean#L419) · [第 16 条 · 逐项履行和适用性核对](条文补录7901.lean#L204) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L588) · [第 18 条 · 单类引用要求核对](条文补录5201.lean#L267) · [第 19 条 · 指定主体实际经办的核对](条文补录13901.lean#L605) · [第 20 条 · 可选组织及规划](条文补录3101.lean#L362) · [第 21 条 · 罚款区间](数值规则.lean#L792) · [第 22 条 · 罚款区间](条文补录002.lean#L2349) · [第 23 条 · 处理依据转引核对](条文补录13701.lean#L227) · [第 24 条 · 条件许可行为](条文补录901.lean#L558) · [第 25 条 · 司法机关追究分支](条文补录1001.lean#L1105) · [第 26 条 · 何时开始施行](条文补录14201.lean#L856) |
| [西安市股份合作制企业条例](原文/西安市股份合作制企业条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fdf1c9c) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L806) · [第 2 条 · 同版术语与属类核对](条文补录10801.lean#L80) · [第 3 条 · 清单义务适用](条文补录2001.lean#L433) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L622) · [第 5 条 · 地域和事项](条文补录302.lean#L128) · [第 6 条 · 义务](行为规范001.lean#L169) · [第 7 条 · 数量下限](条文补录101.lean#L713) · [第 8 条 · 条件义务](条文补录401.lean#L1718) · [第 9 条 · 明列依据与办理记录核对](条文补录7401.lean#L371) · [第 10 条 · 分项义务](条文补录302.lean#L144) · [第 11 条 · 义务](行为规范001.lean#L173) · [第 12 条 · 单类引用要求核对](条文补录5201.lean#L297) · [第 13 条 · 制定编制主体](条文补录2201.lean#L428) · [第 14 条 · 按明文援引核对办理](条文补录9401.lean#L221) · [第 15 条 · 单独分句中的禁止行为](条文补录16401.lean#L371) · [第 16 条 · 分类列举的正向归入](条文补录21201.lean#L122) · [第 17 条 · 义务](行为规范001.lean#L177) · [第 18 条 · 可选行为记录](条文补录9901.lean#L202) · [第 19 条 · 列举前两项归类核对](条文补录6101.lean#L198) · [第 20 条 · 指定主体实际经办的核对](条文补录13901.lean#L639) · [第 21 条 · 列举前两项归类核对](条文补录6101.lean#L215) · [第 22 条 · 同案两步履行核对](条文补录6001.lean#L340) · [第 23 条 · 列举前两项归类核对](条文补录6101.lean#L232) · [第 24 条 · 列举事项的分项归属](条文补录12801.lean#L63) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L975) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L635) · [第 27 条 · 义务](行为规范001.lean#L181) · [第 28 条 · 义务](行为规范001.lean#L185) · [第 29 条 · 义务](行为规范001.lean#L189) · [第 30 条 · 义务](行为规范001.lean#L193) · [第 31 条 · 明列经办方与办理记录](条文补录12401.lean#L72) · [第 32 条 · 可选行为记录](条文补录9901.lean#L221) · [第 33 条 · 办理事项与权限核对](条文补录9801.lean#L84) · [第 34 条 · 明列依据与办理记录核对](条文补录7401.lean#L386) · [第 35 条 · 当时履责分支核对](条文补录3701.lean#L544) · [第 36 条 · 行动合法性核对](条文补录2501.lean#L585) · [第 37 条 · 前件合读与禁止行为](条文补录15301.lean#L659) · [第 38 条 · 社会公开](条文补录1201.lean#L819) · [第 39 条 · 列举行为择一核对](条文补录4201.lean#L221) · [第 40 条 · 处分对象与直接责任核对](条文补录8701.lean#L91) · [第 41 条 · 责令改正事项核对](条文补录8901.lean#L116) · [第 42 条 · 责令事项及前提核对](条文补录13701.lean#L245) · [第 43 条 · 履职行为处分核对](条文补录3401.lean#L110) · [第 44 条 · 按明文援引核对办理](条文补录9401.lean#L240) · [第 45 条 · 何时开始施行](条文补录14201.lean#L890) |
| [西安市节约用水条例](原文/西安市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L821) · [第 2 条 · 地域和事项](条文补录302.lean#L172) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L341) · [第 4 条 · 制度运行与推行核对](条文补录7201.lean#L251) · [第 5 条 · 加强工作](条文补录1701.lean#L350) · [第 6 条 · 直接负责事项](条文补录801.lean#L701) · [第 7 条 · 村居委员会职责](条文补录701.lean#L365) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L300) · [第 9 条 · 并列两项任务](条文补录1101.lean#L845) · [第 10 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L72) · [第 11 条 · 明确事项核对](条文补录3001.lean#L129) · [第 12 条 · 并列行为核对](条文补录2301.lean#L516) · [第 13 条 · 义务](行为规范002.lean#L870) · [第 14 条 · 条件许可行为](条文补录901.lean#L571) · [第 15 条 · 配合职责核对](条文补录2801.lean#L416) · [第 16 条 · 义务](行为规范002.lean#L874) · [第 17 条 · 及时办理](条文补录1201.lean#L832) · [第 18 条 · 会同办理义务核对](条文补录4401.lean#L60) · [第 19 条 · 义务](行为规范002.lean#L878) · [第 20 条 · 两项禁止](条文补录601.lean#L1327) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L988) · [第 22 条 · 社会公开](条文补录1201.lean#L845) · [第 23 条 · 配合职责核对](条文补录2801.lean#L429) · [第 24 条 · 依指定依据办理](条文补录1201.lean#L858) · [第 25 条 · 制定文件](条文补录1601.lean#L1000) · [第 26 条 · 组织职责核对](条文补录2801.lean#L442) · [第 27 条 · 并列三项任务](条文补录1101.lean#L858) · [第 28 条 · 标准规范核对](条文补录1401.lean#L624) · [第 29 条 · 并列三项任务](条文补录1101.lean#L871) · [第 30 条 · 义务](行为规范002.lean#L882) · [第 31 条 · 及时办理](条文补录1201.lean#L871) · [第 32 条 · 办理程度核对](条文补录2501.lean#L598) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L892) · [第 34 条 · 行动优先性核对](条文补录2501.lean#L611) · [第 35 条 · 并列四项任务](条文补录1101.lean#L884) · [第 36 条 · 义务](行为规范002.lean#L886) · [第 37 条 · 加强工作](条文补录1701.lean#L363) · [第 38 条 · 并列两项任务](条文补录1101.lean#L897) · [第 39 条 · 统筹职责核对](条文补录2801.lean#L455) · [第 40 条 · 并列三项任务](条文补录1101.lean#L910) · [第 41 条 · 条件授权分支核对](条文补录3701.lean#L558) · [第 42 条 · 义务](行为规范002.lean#L890) · [第 43 条 · 罚款区间](数值规则.lean#L823) · [第 44 条 · 罚款区间](条文补录002.lean#L2393) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L1144) · [第 46 条 · 单独分句中的履行义务](条文补录16401.lean#L389) · [第 47 条 · 责任转致核对](条文补录3301.lean#L54) · [第 48 条 · 授权范围和办理记录](条文补录10901.lean#L199) · [第 49 条 · 何时开始施行](条文补录14201.lean#L907) |
| [西安市行政审批中介服务规定](原文/西安市行政审批中介服务规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900c0c797972cd) | 18 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L836) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L156) · [第 3 条 · 地域与主事项核对](条文补录5001.lean#L267) · [第 4 条 · 分句条件禁止](条文补录601.lean#L1353) · [第 5 条 · 义务](行为规范002.lean#L916) · [第 6 条 · 明示途径核对](条文补录2701.lean#L506) · [第 7 条 · 行使条件与完整事项](条文补录2101.lean#L272) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L1001) · [第 9 条 · 义务](行为规范002.lean#L920) · [第 10 条 · 义务限定核对·接收方](条文补录10001.lean#L306) · [第 11 条 · 另有规定转致核对](条文补录3301.lean#L68) · [第 12 条 · 义务履行逐份记录核对](条文补录9101.lean#L318) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L519) · [第 14 条 · 制度运行与推行核对](条文补录7201.lean#L266) · [第 15 条 · 义务](行为规范002.lean#L924) · [第 16 条 · 义务](行为规范002.lean#L928) · [第 17 条 · 授权范围和办理记录](条文补录10901.lean#L216) · [第 18 条 · 何时开始施行](条文补录002.lean#L2422) |
| [西安市道路交通安全条例](原文/西安市道路交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L851) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L124) · [第 3 条 · 义务](行为规范002.lean#L935) · [第 4 条 · 直接负责事项](条文补录801.lean#L731) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L1013) · [第 6 条 · 义务](行为规范002.lean#L939) · [第 7 条 · 条件义务](条文补录401.lean#L1731) · [第 8 条 · 阶段义务](条文补录501.lean#L756) · [第 9 条 · 日数余量](条文补录002.lean#L2435) · [第 10 条 · 义务](行为规范002.lean#L943) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L1014) · [第 12 条 · 两项禁止](条文补录601.lean#L1366) · [第 13 条 · 按项核对明列禁止](条文补录9301.lean#L505) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L667) · [第 15 条 · 义务](行为规范002.lean#L947) · [第 16 条 · 提前量](条文补录101.lean#L730) · [第 17 条 · 前件合读与选择办理](条文补录15301.lean#L677) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L695) · [第 19 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 20 条 · 须事先取得同意](条文补录1301.lean#L1027) · [第 21 条 · 期限余量](数值规则.lean#L836) · [第 22 条 · 事项与原文指定办理方](条文补录18801.lean#L79) · [第 23 条 · 分句条件义务](条文补录601.lean#L1379) · [第 24 条 · 主体许可行为](条文补录901.lean#L584) · [第 25 条 · 首项明确行为的履行义务](条文补录18401.lean#L147) · [第 26 条 · 阶段义务](条文补录501.lean#L769) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L713) · [第 28 条 · 鼓励事项](条文补录1501.lean#L670) · [第 29 条 · 分项义务](条文补录302.lean#L188) · [第 30 条 · 阶段义务](条文补录501.lean#L782) · [第 31 条 · 适用语境与选择办理](条文补录13801.lean#L300) · [第 32 条 · 分项义务](条文补录302.lean#L216) · [第 33 条 · 数量下限](条文补录101.lean#L741) · [第 34 条 · 条件义务](条文补录401.lean#L1744) · [第 35 条 · 分项义务](条文补录302.lean#L235) · [第 36 条 · 对应履行行为与禁止行为](条文补录9501.lean#L96) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L1040) · [第 38 条 · 年满周岁](条文补录101.lean#L757) · [第 39 条 · 分项义务](条文补录302.lean#L253) · [第 40 条 · 分项义务](条文补录302.lean#L275) · [第 41 条 · 明示主体的整句履行义务](条文补录14901.lean#L147) · [第 42 条 · 并列两项任务](条文补录1101.lean#L936) · [第 43 条 · 义务](行为规范002.lean#L951) · [第 44 条 · 加强工作](条文补录1701.lean#L376) · [第 45 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L354) · [第 46 条 · 遵照依据核对](条文补录2701.lean#L532) · [第 47 条 · 条件义务](条文补录401.lean#L1757) · [第 48 条 · 前件合读与履行义务](条文补录15301.lean#L731) · [第 49 条 · 阶段义务](条文补录501.lean#L795) · [第 50 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L10) · [第 51 条 · 同一地方版本的明示违款条件](条文补录29101.lean#L12) · [第 52 条 · 罚款区间](条文补录002.lean#L2448) · [第 53 条 · 罚款区间](条文补录002.lean#L2461) · [第 54 条 · 罚款区间](条文补录002.lean#L2474) · [第 55 条 · 处罚条件及认定核对](条文补录13701.lean#L281) · [第 56 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L299) · [第 57 条 · 事项与原文指定办理方](条文补录18801.lean#L96) · [第 58 条 · 指定单位办理及其前提](条文补录23601.lean#L32) · [第 59 条 · 同版引条前件](条文补录10201.lean#L120) · [第 60 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L317) · [第 61 条 · 罚款区间](条文补录002.lean#L2487) · [第 62 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L335) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L1170) · [第 64 条 · 条件许可行为](条文补录901.lean#L597) · [第 65 条 · 刑事责任分支](条文补录1001.lean#L1183) · [第 66 条 · 明列依据与办理记录核对](条文补录7401.lean#L416) · [第 67 条 · 何时开始施行](条文补录14201.lean#L938) |
| [西安市限制养犬条例](原文/西安市限制养犬条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58) | 62 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L228) · [第 2 条 · 地域和事项](条文补录302.lean#L314) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L221) · [第 4 条 · 并列两项任务](条文补录1101.lean#L949) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L749) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L767) · [第 7 条 · 鼓励事项](条文补录1501.lean#L684) · [第 8 条 · 并列义务](条文补录401.lean#L1770) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L297) · [第 10 条 · 单独分句中的禁止行为](条文补录16401.lean#L407) · [第 11 条 · 条件义务](条文补录401.lean#L1783) · [第 12 条 · 适用语境与禁止行为](条文补录13801.lean#L334) · [第 13 条 · 首项核对列明范围](条文补录17501.lean#L75) · [第 14 条 · 原列首项的适用要件与按项核对列明范围](条文补录21901.lean#L12) · [第 15 条 · 工作日数余量](条文补录003.lean#L30) · [第 16 条 · 日数余量](条文补录003.lean#L43) · [第 17 条 · 条件与规范方向核对](条文补录7001.lean#L251) · [第 18 条 · 义务](行为规范002.lean#L958) · [第 19 条 · 义务](行为规范002.lean#L962) · [第 20 条 · 制定编制主体](条文补录2201.lean#L441) · [第 21 条 · 明示义务主体与共同条件](条文补录27201.lean#L72) · [第 22 条 · 义务](行为规范002.lean#L966) · [第 23 条 · 立即办理](条文补录1201.lean#L884) · [第 24 条 · 明确适用的标准或规范](条文补录25501.lean#L41) · [第 25 条 · 条件下的义务与禁止](条文补录601.lean#L1392) · [第 26 条 · 义务](行为规范002.lean#L970) · [第 27 条 · 数量上限](条文补录101.lean#L781) · [第 28 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L471) · [第 29 条 · 条件义务](条文补录401.lean#L1796) · [第 30 条 · 条件义务](条文补录401.lean#L1809) · [第 31 条 · 立即办理](条文补录1201.lean#L897) · [第 32 条 · 鼓励事项](条文补录1501.lean#L698) · [第 33 条 · 分项义务](条文补录302.lean#L330) · [第 34 条 · 明示主体的整句履行义务](条文补录14901.lean#L164) · [第 35 条 · 义务](行为规范002.lean#L974) · [第 36 条 · 行使选择权的主体范围](条文补录27201.lean#L93) · [第 37 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L183) · [第 38 条 · 条件义务](条文补录401.lean#L1822) · [第 39 条 · 期限余量](数值规则.lean#L863) · [第 40 条 · 前件合读与选择办理](条文补录15301.lean#L785) · [第 41 条 · 正向行为及其限定核对](条文补录7601.lean#L908) · [第 42 条 · 前件合读与履行义务](条文补录15301.lean#L803) · [第 43 条 · 条件义务](条文补录402.lean#L15) · [第 44 条 · 单独分句中的禁止行为](条文补录16401.lean#L425) · [第 45 条 · 列举行为择一核对](条文补录4201.lean#L235) · [第 46 条 · 罚款区间](条文补录003.lean#L57) · [第 47 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L317) · [第 48 条 · 罚款区间](条文补录003.lean#L70) · [第 49 条 · 罚款区间](条文补录003.lean#L83) · [第 50 条 · 同一地方版本的明示违条条件](条文补录29101.lean#L30) · [第 51 条 · 罚款区间](条文补录003.lean#L96) · [第 52 条 · 罚款区间](条文补录003.lean#L111) · [第 53 条 · 罚款区间](条文补录003.lean#L124) · [第 54 条 · 罚款区间](条文补录003.lean#L137) · [第 55 条 · 明示承办与办理环节](条文补录6501.lean#L234) · [第 56 条 · 罚款区间](条文补录003.lean#L150) · [第 57 条 · 有外部责任规定时转引](条文补录10501.lean#L601) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L1209) · [第 59 条 · 依法许可事项核对](条文补录5501.lean#L68) · [第 60 条 · 按引导语核对前两项的归属](条文补录16301.lean#L589) · [第 61 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L26) · [第 62 条 · 何时开始施行](条文补录14201.lean#L952) |
| [西安市预算审查监督条例](原文/西安市预算审查监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79b95a3e53c9) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L866) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L193) · [第 3 条 · 直接负责事项](条文补录801.lean#L761) · [第 4 条 · 明示办理依据和办理记录](条文补录10901.lean#L233) · [第 5 条 · 单项禁止记录核对](条文补录10101.lean#L252) · [第 6 条 · 并列原则核对](条文补录1401.lean#L663) · [第 7 条 · 列举事项的分项归属](条文补录12801.lean#L80) · [第 8 条 · 按项核对办理要求](条文补录9301.lean#L522) · [第 9 条 · 阶段义务](条文补录501.lean#L847) · [第 10 条 · 可选申请及提议](条文补录3101.lean#L376) · [第 11 条 · 日数余量](条文补录003.lean#L378) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L545) · [第 13 条 · 日数余量](条文补录003.lean#L392) · [第 14 条 · 列举前两项归类核对](条文补录6101.lean#L249) · [第 15 条 · 主体许可行为](条文补录901.lean#L623) · [第 16 条 · 可选组织及规划](条文补录3101.lean#L390) · [第 17 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L221) · [第 18 条 · 按项核对办理要求](条文补录9301.lean#L539) · [第 19 条 · 义务](行为规范002.lean#L1024) · [第 20 条 · 并列义务](条文补录402.lean#L67) · [第 21 条 · 编制文件](条文补录1601.lean#L1052) · [第 22 条 · 及时办理](条文补录1201.lean#L923) · [第 23 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L46) · [第 24 条 · 指定主体实际经办的核对](条文补录13901.lean#L656) · [第 25 条 · 义务](行为规范002.lean#L1028) · [第 26 条 · 义务](行为规范002.lean#L1032) · [第 27 条 · 义务履行逐份记录核对](条文补录9101.lean#L336) · [第 28 条 · 列举事项的分项归属](条文补录12801.lean#L97) · [第 29 条 · 本地机关的归属和特定职务](条文补录31401.lean#L9) · [第 30 条 · 期限余量](数值规则.lean#L889) · [第 31 条 · 任一情形](条文补录003.lean#L405) · [第 32 条 · 前件和对应事项之事实前提](条文补录19501.lean#L224) · [第 33 条 · 两类引用要求核对](条文补录5201.lean#L327) · [第 34 条 · 参照执行与事项核对](条文补录8501.lean#L207) · [第 35 条 · 何时开始施行](条文补录14201.lean#L980) |
