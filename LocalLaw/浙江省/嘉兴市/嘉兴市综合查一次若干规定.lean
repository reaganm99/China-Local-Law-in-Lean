import Std

/- 《嘉兴市综合查一次若干规定》
嘉兴市人民代表大会常务委员会 · 索引公布日 2024-10-11，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a8980cf46ca
-/

namespace LocalLaw.«浙江省».«嘉兴市».«嘉兴市综合查一次若干规定»

/- 原文
第十一条　综合查一次检查发现问题的，依照法定程序处理。对检查发现的涉及行业性、区域性严重违法行为或者重大危险隐患，由牵头部门及时通报同级相关部门和属地人民政府。
-/

/- 第十一条第二句的牵头部门通报。涉及行业性或区域性的严重违法行为，或者重大危险隐患，触发牵头部门及时通报同级相关部门和属地人民政府 -/
def jointInspectionNotificationDuty (industryWide regional severeViolation majorHazard : Bool)
    (timelyPeerDepartments timelyLocalGovernment : Prop) : Prop :=
  (((industryWide = true ∨ regional = true) ∧ severeViolation = true) ∨ majorHazard = true) →
    timelyPeerDepartments ∧ timelyLocalGovernment

theorem majorHazardRequiresBothNotifications
    {industryWide regional severeViolation : Bool} {peerDepartments localGovernment : Prop}
    (fulfilled : jointInspectionNotificationDuty industryWide regional severeViolation true
      peerDepartments localGovernment) :
    peerDepartments ∧ localGovernment :=
  fulfilled (Or.inr rfl)

example : jointInspectionNotificationDuty true false true false True True := by
  intro _
  exact ⟨True.intro, True.intro⟩

example : ¬ jointInspectionNotificationDuty false false false true True False := by
  intro fulfilled
  exact (majorHazardRequiresBothNotifications fulfilled).2

end LocalLaw.«浙江省».«嘉兴市».«嘉兴市综合查一次若干规定»
