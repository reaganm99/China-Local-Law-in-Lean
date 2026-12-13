import Std

/- 《威海市森林防火规定》
威海市人民代表大会常务委员会 · 索引公布日 2024-11-22，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7a69306605b
-/

namespace LocalLaw.«山东省».«威海市».«威海市森林防火规定»

/- 原文
第三条　市、区（县级市）人民政府应当将森林防火工作纳入国民经济和社会发展规划，并将森林防火经费纳入本级财政预算，保障森林防火工作需要。
-/

/- 市、区（县级市）政府的森林防火规划与预算。政府既须将森林防火纳入经济和社会发展规划，也须将经费纳入本级财政预算。 -/
def firePlanningAndBudget (inPlan inBudget : Bool) : Prop :=
  inPlan = true ∧ inBudget = true

theorem planningAloneDoesNotMeetBudgetDuty : ¬ firePlanningAndBudget true false := by
  unfold firePlanningAndBudget
  decide

example : firePlanningAndBudget true true := by unfold firePlanningAndBudget; decide
example : ¬ firePlanningAndBudget false true := by unfold firePlanningAndBudget; decide

/- 原文
第八条　对在森林防火工作中做出突出成绩的单位和个人，按照国家有关规定，给予表彰和奖励。
-/

/- 按国家有关规定授予表彰和奖励。单位或个人在森林防火工作中做出突出成绩的，按国家有关规定给予表彰和奖励。 -/
def recognitionApplies (outstanding underNationalRules : Bool) : Bool :=
  outstanding && underNationalRules

theorem outstandingQualifyingWorkIsRecognized {o n : Bool}
    (work : o = true) (rules : n = true) : recognitionApplies o n = true := by
  simp [recognitionApplies, work, rules]

example : recognitionApplies true true = true := by decide
example : recognitionApplies true false = false := by decide

/- 原文
第九条　森林防火工作涉及两个以上行政区域的，有关区（县级市）人民政府应当建立跨区域、跨部门的森林防火联防联治机制，实行信息共享，提升火灾综合防控能力。
-/

/- 跨行政区域森林防火协作。涉及两个以上行政区域时，有关区（县级市）政府须建立联防联治机制、实行信息共享。 -/
def jointPreventionRequired (regionCount : Nat) : Prop :=
  2 ≤ regionCount

theorem twoRegionsTriggerCoordination {regionCount : Nat}
    (count : regionCount = 2) : jointPreventionRequired regionCount := by
  simp [jointPreventionRequired, count]

example : jointPreventionRequired 3 := by unfold jointPreventionRequired; decide
example : ¬ jointPreventionRequired 1 := by unfold jointPreventionRequired; decide

/- 原文
第十四条　在常年森林防火区和森林防火期内的森林防火区，除依法批准的计划用火外，任何单位和个人不得实施下列行为：
（一）烧荒、焚烧垃圾、焚烧农作物废弃物料；
（二）燃放烟花爆竹、吸烟、野炊、生篝火、祭祀用火；
（三）投放孔明灯等空中移动火源；
（四）爆破等工程用火；
（五）其他野外用火行为。
-/

/- 防火区内焚烧垃圾的禁止条件。在常年森林防火区或处于森林防火期的森林防火区内，焚烧垃圾适用本条禁止，依法批准的计划用火除外。 -/
def wasteBurningProhibited (yearRound seasonal inSeason approvedPlan : Bool) : Bool :=
  (yearRound || (seasonal && inSeason)) && !approvedPlan

theorem yearRoundZoneProhibitsUnapprovedWasteBurning (s t : Bool) :
    wasteBurningProhibited true s t false = true := by
  simp [wasteBurningProhibited]

example : wasteBurningProhibited false true true false = true := by decide
example : wasteBurningProhibited true false false true = false := by decide

/- 原文
第十六条　森林、林木、林地的经营单位和个人，以及在森林防火区内从事其他生产经营活动的单位和个人，应当在其经营范围内履行森林防火责任，严格落实森林防火责任制，配备必要的森林防火设施和器材，经常性开展安全隐患排查，并对进入其经营和管理范围的人员进行森林防火安全教育。
-/

/- 适用经营主体的隐患排查与人员教育。适用经营主体在经营范围内经常排查安全隐患，并对进入经营和管理范围的人员进行森林防火安全教育。 -/
def operatorInspectionAndEducation (inspects educates : Bool) : Prop :=
  inspects = true ∧ educates = true

theorem operatorDutiesRequireRegularInspections {i e : Bool}
    (duties : operatorInspectionAndEducation i e) : i = true :=
  duties.1

example : operatorInspectionAndEducation true true := by unfold operatorInspectionAndEducation; decide
example : ¬ operatorInspectionAndEducation true false := by unfold operatorInspectionAndEducation; decide

/- 原文
第二十四条　对因扑救森林火灾负伤、致残或者死亡的人员，按照有关规定给予医疗、抚恤。
-/

/- 森林火灾扑救人员适用医疗、抚恤规定的事由。因扑救森林火灾负伤、致残或者死亡的人员，按有关规定给予医疗、抚恤。 -/
def fireResponseBenefitBasis (causedByResponse injury disability death : Bool) : Bool :=
  causedByResponse && (injury || disability || death)

theorem firefightingDisabilityMeetsCausalCondition (injury death : Bool) :
    fireResponseBenefitBasis true injury true death = true := by
  cases injury <;> simp [fireResponseBenefitBasis]

example : fireResponseBenefitBasis true false false true = true := by decide
example : fireResponseBenefitBasis false true false false = false := by decide

end LocalLaw.«山东省».«威海市».«威海市森林防火规定»
