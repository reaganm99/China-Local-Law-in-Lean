import Std

/- 《雅安市电动车停放充电消防安全管理若干规定》
雅安市人民代表大会常务委员会 · 索引公布日 2025-12-01，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b8a6c1b35f3
-/

namespace LocalLaw.«四川省».«雅安市».«雅安市电动车停放充电消防安全管理若干规定»

/- 原文
第七条　电动车停放、充电场所有物业服务人的，物业服务人按照相关法律、法规的规定和物业服务合同的约定，做好消防设备设施日常维护、火灾隐患巡查检查和应急处置等工作；没有物业服务人的，乡（镇）人民政府、街道办事处指导村（居）民委员会，确定消防安全管理人，明确电动车停放、充电消防安全管理责任。
-/

/- 无物业服务人时的管理人确定程序。无物业服务人时，由乡（镇）人民政府、街道办事处指导村（居）民委员会确定消防安全管理人。 -/
inductive ManagementAssignment where
  | propertyProvider
  | committeeUnderLocalGuidance

def managementAssignment (hasPropertyProvider : Bool) : ManagementAssignment :=
  if hasPropertyProvider then .propertyProvider else .committeeUnderLocalGuidance

theorem property_provider_excludes_fallback :
    managementAssignment true ≠ .committeeUnderLocalGuidance := by
  intro equivalent
  cases equivalent

example : managementAssignment false = .committeeUnderLocalGuidance := rfl
example : managementAssignment true = .propertyProvider := rfl

end LocalLaw.«四川省».«雅安市».«雅安市电动车停放充电消防安全管理若干规定»
