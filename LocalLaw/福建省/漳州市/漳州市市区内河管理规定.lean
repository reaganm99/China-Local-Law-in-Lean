import Std

/- 《漳州市市区内河管理规定》
漳州市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047ce0a150f22
-/

namespace LocalLaw.«福建省».«漳州市».«漳州市市区内河管理规定»

/- 原文
第九条　市区内河管理实行河（湖）长制，落实市区内河管理保护地方主体责任，建立健全部门联动综合治理长效机制。
-/

/- 市区内河管理机制。实行河（湖）长制，落实地方主体责任并建立健全部门联动综合治理长效机制 -/
def urbanRiverManagement (riverOrLakeChiefSystem localPrimaryResponsibility
    permanentJointGovernance : Bool) : Bool :=
  riverOrLakeChiefSystem && localPrimaryResponsibility && permanentJointGovernance

theorem coordinationMechanismRequired :
    urbanRiverManagement true true false = false := by decide

example : urbanRiverManagement true true true = true := by decide
example : urbanRiverManagement true false true = false := by decide

end LocalLaw.«福建省».«漳州市».«漳州市市区内河管理规定»
