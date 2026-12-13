import Std

/- 《漳州市海域养殖污染防治办法》
漳州市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047d6682e40f1
-/

namespace LocalLaw.«福建省».«漳州市».«漳州市海域养殖污染防治办法»

/- 原文
第二十六条　本办法关于县级人民政府职责的规定，适用于市属开发区（投资区）管理委员会。
-/

/- 县级人民政府职责的适用范围。县级人民政府职责规定适用于市属开发区或投资区管理委员会 -/
inductive ZoneType where
  | development | investment | other

def countyDutyExtension (underMunicipality managementCommittee : Bool) (zone : ZoneType) : Bool :=
  match zone with
  | .development | .investment => underMunicipality && managementCommittee
  | .other => false

theorem municipalInvestmentZoneCommitteeCovered :
    countyDutyExtension true true .investment = true := by decide

example : countyDutyExtension true true .development = true := by decide
example : countyDutyExtension false true .development = false := by decide

end LocalLaw.«福建省».«漳州市».«漳州市海域养殖污染防治办法»
