import Std

/- 《大连市志愿服务条例》
大连市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127fe5de03f81
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe5de03f81
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市志愿服务条例»

/- 原文
第三十七条　利用志愿服务组织或者志愿者的名义、标志或者以开展志愿服务为由进行非法活动的，由有关部门依法追究其法律责任。
-/

/- 第三十七条法律责任触发条件。实施非法活动且借用所列志愿服务名义、标志之一，或以开展志愿服务为由的，由有关部门依法追究法律责任 -/
structure VolunteerConduct where
  illegalActivity : Bool
  organizationName : Bool
  volunteerName : Bool
  organizationMark : Bool
  volunteerMark : Bool
  servicePretext : Bool

def triggersVolunteerLiability (conduct : VolunteerConduct) : Bool :=
  conduct.illegalActivity &&
    (conduct.organizationName || conduct.volunteerName || conduct.organizationMark ||
      conduct.volunteerMark || conduct.servicePretext)

theorem volunteerLiabilityIff (conduct : VolunteerConduct) :
    triggersVolunteerLiability conduct = true ↔
      conduct.illegalActivity = true ∧
        (conduct.organizationName = true ∨ conduct.volunteerName = true ∨
          conduct.organizationMark = true ∨ conduct.volunteerMark = true ∨
          conduct.servicePretext = true) := by
  simp [triggersVolunteerLiability, or_assoc]

example : triggersVolunteerLiability ⟨true, false, false, false, false, true⟩ = true := by decide
example : triggersVolunteerLiability ⟨false, false, false, true, false, false⟩ = false := by decide
example : triggersVolunteerLiability ⟨true, false, false, false, false, false⟩ = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连市志愿服务条例»
