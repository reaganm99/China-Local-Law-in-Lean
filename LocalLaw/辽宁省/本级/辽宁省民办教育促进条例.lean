import Std

/- 《辽宁省民办教育促进条例》
辽宁省人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161285443b413c7
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285443b413c7
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省民办教育促进条例»

/- 原文
第二十八条　新建、扩建民办学校，其建设用地应当纳入当地城乡建设规划，对于捐资举办的民办学校和出资人不要求取得合理回报的民办学校，经有批准权的人民政府批准，可以划拨方式提供国有土地使用权。
-/

/- 建设用地划拨。新建、扩建民办学校的建设用地应纳入规划。符合捐资举办或出资人不要求合理回报之一的学校，经有批准权的政府批准，可以获得划拨。 -/
def mayAllocatePrivateSchoolLand
    (newOrExpanded donated noReasonableReturn authorizedApproval : Bool) : Bool :=
  newOrExpanded && (donated || noReasonableReturn) && authorizedApproval

theorem allocation_requires_approval (project donated noReturn : Bool) :
    mayAllocatePrivateSchoolLand project donated noReturn false = false := by
  simp [mayAllocatePrivateSchoolLand]

example : mayAllocatePrivateSchoolLand true false true true = true := by decide
example : mayAllocatePrivateSchoolLand true false false true = false := by decide

/- 原文
第三十二条　民办学校违反有关规定，利用广告作虚假宣传的，由工商行政管理部门、教育行政部门、人力资源社会保障部门依据各自职责，予以处理。
-/

/- 虚假广告处理。民办学校违反规定利用广告作虚假宣传时，列明部门在各自职责内处理。 -/
inductive AdvertisingAuthority where
  | commerce | education | humanResources | other

def mayHandleSchoolAdvertising (authority : AdvertisingAuthority)
    (privateSchool unlawfulFalseAdvertising withinResponsibility : Bool) : Bool :=
  match authority with
  | .commerce | .education | .humanResources =>
      privateSchool && unlawfulFalseAdvertising && withinResponsibility
  | .other => false

theorem advertising_action_requires_responsibility
    (authority : AdvertisingAuthority) (privateSchool unlawfulFalseAdvertising : Bool) :
    mayHandleSchoolAdvertising authority privateSchool unlawfulFalseAdvertising false = false := by
  cases authority <;> simp [mayHandleSchoolAdvertising]

example : mayHandleSchoolAdvertising .education true true true = true := by decide
example : mayHandleSchoolAdvertising .other true true true = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省民办教育促进条例»
