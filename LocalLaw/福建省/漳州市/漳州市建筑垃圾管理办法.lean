import Std

/- 《漳州市建筑垃圾管理办法》
漳州市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d0c7fd021f
-/

namespace LocalLaw.«福建省».«漳州市».«漳州市建筑垃圾管理办法»

/- 原文
第十四条　不需要办理施工许可证的工程产生建筑垃圾，可不申请建筑垃圾处置核准，但应当按照有关规定隔离作业和投放建筑垃圾，并在施工结束后二十四小时内清理完毕，防止建筑垃圾扩散污染周围环境。
-/

/- 免施工许可证工程的处置核准例外。无需办理施工许可证的工程可以免申请处置核准，仍须按规定隔离作业和投放并在完工后二十四小时内清理完毕，防止扩散污染。 -/
def permitFreeDisposal (requiresConstructionPermit : Bool) : Prop :=
  requiresConstructionPermit = false

def permitFreeWorkRequirements (isolated depositedLawfully preventedPollution : Bool)
    (cleanupHours : Nat) : Prop :=
  isolated = true ∧ depositedLawfully = true ∧ preventedPollution = true ∧ cleanupHours ≤ 24

theorem lateCleanupFails (i d p : Bool) (hours : Nat) (late : 24 < hours) :
    ¬ permitFreeWorkRequirements i d p hours :=
  fun compliant => Nat.not_lt_of_ge compliant.2.2.2 late

example : permitFreeDisposal false ∧ permitFreeWorkRequirements true true true 24 := by
  unfold permitFreeDisposal permitFreeWorkRequirements
  decide
example : ¬ permitFreeWorkRequirements true true true 25 := by
  unfold permitFreeWorkRequirements
  decide

/- 原文
第十五条　因抢险、救灾等紧急情况需要投放建筑垃圾的，可不申请建筑垃圾处置核准，但建设单位或者施工单位应当在险情、灾情消除后及时将建筑垃圾清理完毕并报市人民政府城市管理主管部门备案。
-/

/- 紧急投放的核准例外及事后义务。因抢险救灾等紧急情况需要投放时可免申请处置核准。险情或灾情消除后，建设单位或施工单位须及时清理完毕并向市城市管理主管部门备案。 -/
def emergencyApprovalExemption (necessaryEmergencyDeposit : Bool) : Prop :=
  necessaryEmergencyDeposit = true

def emergencyAftercare (emergencyEnded clearedPromptly filedWithCityDepartment : Bool) : Prop :=
  emergencyEnded = true → clearedPromptly = true ∧ filedWithCityDepartment = true

theorem cleanupStillRequiresFiling (ended cleared filed : Bool)
    (hend : ended = true) (compliant : emergencyAftercare ended cleared filed) :
    filed = true := (compliant hend).2

example : emergencyApprovalExemption true ∧ emergencyAftercare true true true := by
  unfold emergencyApprovalExemption emergencyAftercare
  decide
example : ¬ emergencyAftercare true true false := by unfold emergencyAftercare; decide

end LocalLaw.«福建省».«漳州市».«漳州市建筑垃圾管理办法»
