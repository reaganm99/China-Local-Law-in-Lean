import Std

/- 《莆田市山体保护条例》
莆田市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558751c72748
-/

namespace LocalLaw.«福建省».«莆田市».«莆田市山体保护条例»

/- 原文
第三十二条　本条例关于县（区）人民政府职责的规定，适用于湄洲岛国家旅游度假区管理委员会。
-/

/- 职责适用。湄洲岛国家旅游度假区管理委员会适用条例关于县（区）人民政府职责的规定 -/
inductive Authority where
  | countyOrDistrictGovernment | meizhouResortCommittee | other
  deriving DecidableEq

inductive Provision where
  | countyOrDistrictGovernmentDuty | other
  deriving DecidableEq

def coveredByCountyDutyRule (authority : Authority) (provision : Provision) : Prop :=
  provision = .countyOrDistrictGovernmentDuty ∧
    (authority = .countyOrDistrictGovernment ∨ authority = .meizhouResortCommittee)

theorem meizhouCommitteeCountyDutyScope (provision : Provision) :
    coveredByCountyDutyRule .meizhouResortCommittee provision ↔
      provision = .countyOrDistrictGovernmentDuty := by
  simp [coveredByCountyDutyRule]

example : coveredByCountyDutyRule .meizhouResortCommittee .countyOrDistrictGovernmentDuty := by
  simp [coveredByCountyDutyRule]

example : ¬ coveredByCountyDutyRule .meizhouResortCommittee .other := by
  simp [coveredByCountyDutyRule]

end LocalLaw.«福建省».«莆田市».«莆田市山体保护条例»
