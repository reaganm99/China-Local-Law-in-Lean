import Std

/- 《信阳市城乡社区治理促进条例》
信阳市人民代表大会常务委员会 · 索引公布日 2024-12-20，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
-/

namespace LocalLaw.«河南省».«信阳市».«信阳市城乡社区治理促进条例»

/- 原文
第十六条　市、县、区人民政府和街道办事处、乡镇人民政府应当加强社会治安设施建设与维护，完善社会治安防控体系，推进“一站式”矛盾纠纷多元化解平台建设，提高城乡社区平安建设水平。
-/

/- 一站式矛盾纠纷多元化解平台建设的责任主体。市、县、区人民政府和街道办事处、乡镇人民政府负有推进平台建设的责任。 -/
inductive DisputePlatformActor where
  | cityGovernment | countyGovernment | districtGovernment
  | subdistrictOffice | townshipGovernment | other

def advancesDisputePlatform : DisputePlatformActor → Bool
  | .other => false
  | _ => true

theorem subdistrict_has_dispute_platform_duty :
    advancesDisputePlatform .subdistrictOffice = true := rfl

example : advancesDisputePlatform .townshipGovernment = true := by decide
example : advancesDisputePlatform .other = false := by decide

end LocalLaw.«河南省».«信阳市».«信阳市城乡社区治理促进条例»
