import Std

/- 《泉州市华侨历史遗存保护条例》
泉州市人民代表大会常务委员会 · 索引公布日 2024-10-10，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b72540397ff6
-/

namespace LocalLaw.«福建省».«泉州市».«泉州市华侨历史遗存保护条例»

/- 原文
第二十三条　市、县（市、区）华侨历史遗存管理部门对华侨历史遗存保护状况适时开展检查，发现问题及时督促整改。
-/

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

end LocalLaw.«福建省».«泉州市».«泉州市华侨历史遗存保护条例»
