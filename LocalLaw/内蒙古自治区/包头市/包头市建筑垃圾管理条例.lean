import Std

/- 《包头市建筑垃圾管理条例》
包头市人民代表大会常务委员会 · 索引公布日 2026-08-04，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056dae1fc34ea
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市建筑垃圾管理条例»

/- 原文
第九条　建筑垃圾应当随产随清，因施工回填或者现场利用等确需暂存建筑垃圾的，应当符合生态环境、交通安全、市容环境卫生管理规定，并不得影响周边建（构）筑物安全和居民正常生活。
-/

/- 确需暂存建筑垃圾的条件。暂存须符合三类管理规定并避免影响建筑安全和居民生活 -/
def temporaryStorageAllowed (necessary ecological traffic sanitation
    buildingsSafe residentsUnaffected : Bool) : Bool :=
  necessary && ecological && traffic && sanitation && buildingsSafe && residentsUnaffected

theorem residentDisruptionDisqualifies (necessary ecological traffic sanitation buildingsSafe : Bool) :
    temporaryStorageAllowed necessary ecological traffic sanitation buildingsSafe false = false := by
  simp [temporaryStorageAllowed]

example : temporaryStorageAllowed true true true true true true = true := by decide
example : temporaryStorageAllowed true true false true true true = false := by decide

/- 原文
第二十四条　市和旗县区人民政府市容环境卫生主管部门应当对在监督检查中发现的安全隐患，制定整治方案并限期治理；对存在的违法行为依法查处。
-/

/- 主管部门在监督检查中发现安全隐患。发现安全隐患时应制定整治方案并限期治理 -/
def hazardResponseCompliant (hazardFound planMade remediationByDeadline : Bool) : Bool :=
  !hazardFound || (planMade && remediationByDeadline)

theorem planWithoutTimelyRemediationFails :
    hazardResponseCompliant true true false = false := by decide

example : hazardResponseCompliant true true true = true := by decide
example : hazardResponseCompliant true false true = false := by decide

end LocalLaw.«内蒙古自治区».«包头市».«包头市建筑垃圾管理条例»
