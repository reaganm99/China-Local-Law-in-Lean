import Std

/- 《呼和浩特市院前医疗急救服务条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2025-12-05，施行日 2025-12-30
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48cfb225681b
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市院前医疗急救服务条例»

/- 原文
第十六条　120医疗急救（指挥）中心、旗县急救分中心、急救站（点）不得擅自停业、中断提供院前医疗急救服务，不得擅自减少院前医疗急救人员。
120医疗急救（指挥）中心、旗县急救分中心、急救站（点）因故停业、中断提供院前医疗急救服务的，应当于停业、中断服务前两个月向市人民政府卫生健康主管部门报告，市人民政府卫生健康主管部门应当采取必要措施确保该区域的院前医疗急救服务不受影响。
-/

/- 因故停业或中断服务的报告期限。对条文所列机构的因故停业或服务中断，报告须至少提前两个月送达市人民政府卫生健康主管部门。 -/
def noticeMeetsDeadline (suspending interrupting : Bool)
    (monthsInAdvance : Nat) : Prop :=
  (suspending = true ∨ interrupting = true) → 2 ≤ monthsInAdvance

theorem interruptionRequiresAdvanceReport (suspending : Bool) (months : Nat)
    (complies : noticeMeetsDeadline suspending true months) : 2 ≤ months :=
  complies (Or.inr rfl)

example : noticeMeetsDeadline true false 2 := by unfold noticeMeetsDeadline; decide
example : ¬ noticeMeetsDeadline false true 1 := by unfold noticeMeetsDeadline; decide

/- 原文
第十八条　从事院前医疗急救服务的救护车应当配备三至五名随车急救人员，包括医师、护士、驾驶员；有条件的可以配备医疗救护员、担架员等辅助人员，参与急救服务工作。
急救人员开展院前医疗急救服务时，应当穿着统一院前医疗急救服装，规范服务。
-/

/- 随车人员人数与岗位配置。随车人员总数须为三至五名，并须包含医师、护士和驾驶员。 -/
def staffingMeetsRequirements (count : Nat) (physician nurse driver : Bool) :
    Prop :=
  3 ≤ count ∧ count ≤ 5 ∧ physician = true ∧ nurse = true ∧ driver = true

theorem missingDriverFailsStaffing (count : Nat) (physician nurse : Bool) :
    ¬ staffingMeetsRequirements count physician nurse false := by
  intro meets
  exact Bool.noConfusion meets.2.2.2.2

example : staffingMeetsRequirements 5 true true true := by
  unfold staffingMeetsRequirements
  decide
example : ¬ staffingMeetsRequirements 4 true true false := by
  unfold staffingMeetsRequirements
  decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市院前医疗急救服务条例»
