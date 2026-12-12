import Std

/- 《淮安市永久性绿地保护条例》
淮安市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084394fc4230d
-/

namespace LocalLaw.«江苏省».«淮安市».«淮安市永久性绿地保护条例»

/- 原文
第八条　永久性绿地一经确定公布，市、县人民政府应当在绿地区域设置显著标识，注明永久性绿地名称、界址、决定单位、决定时间、管理责任单位等内容。
-/

/- 永久性绿地标识。确定公布后，市、县政府应当在绿地区域设置显著标识，注明名称、界址、决定单位及时间、管理责任单位等 -/
def article8SignDutyMet (published onSiteConspicuous greenSpaceName boundaries
    decidingAuthority decisionDate responsibleManager : Bool) : Bool :=
  !published || (onSiteConspicuous && greenSpaceName && boundaries &&
    decidingAuthority && decisionDate && responsibleManager)

theorem designatedGreenSpaceSignRequiresManager (responsibleManager : Bool) :
    article8SignDutyMet true true true true true true responsibleManager = true ↔
      responsibleManager = true := by
  simp [article8SignDutyMet]

example : article8SignDutyMet true true true true true true true = true := by decide

example : article8SignDutyMet true true true true true true false = false := by decide

/- 原文
第十六条　对经市、县人民代表大会常务委员会审议批准调整范围和用途的永久性绿地，实行占补平衡的补偿制度。
市、县人民政府应当在调整范围和用途的永久性绿地半径一公里范围内，按“面积不减、品质不降”的原则新建绿地予以补偿，并在一年内完成建设。
-/

/- 经常委会批准调整范围和用途后的新建绿地补偿。市、县人民政府应在原绿地半径一公里范围内新建补偿绿地，达到面积不减、品质不降，并在一年内完成 -/
def article16CompensationDutyMet (approvedAdjustment newlyBuilt qualityMaintained
    completedWithinYear : Bool) (distanceMeters oldArea newArea : Nat) : Bool :=
  !approvedAdjustment || (newlyBuilt && decide (distanceMeters ≤ 1000) &&
    decide (oldArea ≤ newArea) && qualityMaintained && completedWithinYear)

theorem compensationRequiresRadiusAndArea (distanceMeters oldArea newArea : Nat) :
    article16CompensationDutyMet true true true true distanceMeters oldArea newArea = true ↔
      distanceMeters ≤ 1000 ∧ oldArea ≤ newArea := by
  simp [article16CompensationDutyMet, Bool.and_eq_true]

example : article16CompensationDutyMet true true true true 1000 200 200 = true := by decide

example : article16CompensationDutyMet true true true true 1001 200 200 = false := by decide

example : article16CompensationDutyMet true true true true 1000 200 199 = false := by decide

end LocalLaw.«江苏省».«淮安市».«淮安市永久性绿地保护条例»
