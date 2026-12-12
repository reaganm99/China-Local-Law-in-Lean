import Std

/- 《黑龙江省民族乡条例》
黑龙江省人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161288e39064492
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e39064492
-/

namespace LocalLaw.«黑龙江省».«本级».«黑龙江省民族乡条例»

/- 原文
第二条　民族乡以一个或两个以上少数民族聚居区为基础建立。\
建立民族乡，少数民族人口比例一般应占全乡总人口的百分之三十以上，特殊情况可低于这个比例。建立民族乡应按有关规定履行审批手续。民族乡的名称，按照地方名称、民族名称、行政地位的顺序组成。\
-/

/- 建立民族乡的聚居区基础、人口比例和审批。至少一个少数民族聚居区为基础，少数民族比例通常达到30%，特殊情况可低于30%，且仍须履行审批手续。 -/
def ethnicTownshipConditions (areas minorityPopulation totalPopulation : Nat)
    (special approved : Bool) : Prop :=
  0 < areas ∧ 0 < totalPopulation ∧ minorityPopulation ≤ totalPopulation ∧
    (30 * totalPopulation ≤ 100 * minorityPopulation ∨ special = true) ∧ approved = true

theorem ethnicTownshipNeedsApproval (areas minorityPopulation totalPopulation : Nat)
    (special approved : Bool)
    (h : ethnicTownshipConditions areas minorityPopulation totalPopulation special approved) :
    approved = true := h.2.2.2.2

example : ethnicTownshipConditions 1 29 100 true true := by
  unfold ethnicTownshipConditions
  decide

example : ¬ ethnicTownshipConditions 1 29 100 false true := by
  unfold ethnicTownshipConditions
  decide

example : ¬ ethnicTownshipConditions 1 30 100 true false := by
  unfold ethnicTownshipConditions
  decide

/- 原文
第十条　民族乡人民政府设乡长、副乡长。民族乡乡长应由建立民族乡的少数民族公民担任，副乡长中应至少有一名建乡民族的公民担任。\
-/

/- 民族乡人民政府乡长和副乡长人选。乡长应为建乡民族公民，副乡长中至少有一名建乡民族公民。 -/
def ethnicTownshipLeadership (headFromFoundingEthnicity : Bool)
    (deputiesFromFoundingEthnicity : List Bool) : Bool :=
  headFromFoundingEthnicity && deputiesFromFoundingEthnicity.any id

theorem emptyDeputiesDoNotQualify (headFromFoundingEthnicity : Bool) :
    ethnicTownshipLeadership headFromFoundingEthnicity [] = false := by
  cases headFromFoundingEthnicity <;> rfl

example : ethnicTownshipLeadership true [false, true] = true := rfl

example : ethnicTownshipLeadership false [true] = false := rfl

example : ethnicTownshipLeadership true [false, false] = false := rfl

/- 原文
第十一条　民族乡的编制，应略多于同等规模的一般乡。\
民族乡人民政府工作人员中，少数民族应占百分之三十以上，特殊情况经批准可低于百分之三十。\
-/

/- 民族乡人民政府工作人员中少数民族比例。少数民族比例达到30%即可满足该比例要求；低于30%须有特殊情况并经批准。 -/
def ethnicTownshipStaffRatio (minorityStaff totalStaff : Nat)
    (special approved : Bool) : Prop :=
  0 < totalStaff ∧ minorityStaff ≤ totalStaff ∧
    (30 * totalStaff ≤ 100 * minorityStaff ∨ (special = true ∧ approved = true))

theorem unapprovedStaffingNeedsThreshold (minorityStaff totalStaff : Nat) (special : Bool)
    (h : ethnicTownshipStaffRatio minorityStaff totalStaff special false) :
    30 * totalStaff ≤ 100 * minorityStaff := by
  rcases h.2.2 with meets | ⟨_, approval⟩
  · exact meets
  · contradiction

example : ethnicTownshipStaffRatio 3 10 false false := by
  unfold ethnicTownshipStaffRatio
  decide

example : ethnicTownshipStaffRatio 2 10 true true := by
  unfold ethnicTownshipStaffRatio
  decide

example : ¬ ethnicTownshipStaffRatio 2 10 true false := by
  unfold ethnicTownshipStaffRatio
  decide

end LocalLaw.«黑龙江省».«本级».«黑龙江省民族乡条例»
