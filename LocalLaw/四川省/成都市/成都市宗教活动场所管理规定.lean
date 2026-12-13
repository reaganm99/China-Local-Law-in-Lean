import Std

/- 《成都市宗教活动场所管理规定》
成都市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161287350e83149
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287350e83149
-/

namespace LocalLaw.«四川省».«成都市».«成都市宗教活动场所管理规定»

/- 原文
第二十条　宗教活动场所应当建立健全消防、治安、食品安全、卫生防疫等管理制度，并接受人民政府相关部门的监督检查和指导，防止事故和灾害的发生。
-/

/- 宗教活动场所的管理和监管义务。场所建立健全条列管理制度并接受政府部门监督检查指导 -/
def religiousVenueAdministrativeOversight (religiousVenue safetyAndHygieneManagementSystems acceptsInspectionAndGuidance : Bool) : Bool :=
  religiousVenue && safetyAndHygieneManagementSystems && acceptsInspectionAndGuidance

theorem religiousVenueAdministrativeOversightBoundary :
    religiousVenueAdministrativeOversight true true true = true ∧ religiousVenueAdministrativeOversight true true false = false := by decide

example : religiousVenueAdministrativeOversight true true true = true := by decide
example : religiousVenueAdministrativeOversight true true false = false := by decide

end LocalLaw.«四川省».«成都市».«成都市宗教活动场所管理规定»
