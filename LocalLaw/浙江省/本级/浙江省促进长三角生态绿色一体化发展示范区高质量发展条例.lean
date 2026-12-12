import Std

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
浙江省人民代表大会常务委员会 · 索引公布日 2025-03-28，施行日 2025-03-28
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
-/

namespace LocalLaw.«浙江省».«本级».«浙江省促进长三角生态绿色一体化发展示范区高质量发展条例»

/- 原文
第二条　本省促进示范区一体化高质量发展相关活动，适用本条例。
示范区范围包括上海市青浦区、江苏省苏州市吴江区、浙江省嘉兴市嘉善县（以下简称两区一县）。
-/

/- 示范区地理范围。示范区包括青浦区、吴江区和嘉善县。 -/
inductive District
  | qingpu | wujiang | jiashan | other
  deriving DecidableEq

def inDemonstrationArea : District → Bool
  | .qingpu | .wujiang | .jiashan => true
  | .other => false

theorem demonstrationAreaExcludesOtherPlaces (district : District) :
    inDemonstrationArea district = true ↔ district ≠ .other := by
  cases district <;> simp [inDemonstrationArea]

example : inDemonstrationArea .wujiang = true := rfl
example : inDemonstrationArea .other = false := rfl

/- 原文
第十三条　省、嘉兴市人民政府及其有关部门可以根据示范区建设实际，依法将有关管理权限授权或者委托执委会行使。
执委会可以根据示范区建设实际，提出需要授权或者委托的事项，并按照法定程序报请有权机关决定。
-/

/- 向执委会授权或委托的机关及条件。省、嘉兴市人民政府及其有关部门可根据示范区建设实际依法向执委会授权或委托有关管理权限。 -/
inductive AssigningBody
  | provincialGovernment | jiaxingGovernment
  | relevantProvincialDepartment | relevantJiaxingDepartment | other
  deriving DecidableEq

def assignmentAllowed (body : AssigningBody) (basedOnActualNeeds lawful : Bool) : Bool :=
  decide (body ≠ .other) && basedOnActualNeeds && lawful

theorem assignmentRequiresAuthorizedBodyAndBasis (body : AssigningBody)
    (basedOnActualNeeds lawful : Bool) :
    assignmentAllowed body basedOnActualNeeds lawful = true ↔
      (body ≠ .other ∧ basedOnActualNeeds = true) ∧ lawful = true := by
  simp [assignmentAllowed, Bool.and_eq_true]

example : assignmentAllowed .relevantJiaxingDepartment true true = true := rfl
example : assignmentAllowed .provincialGovernment true false = false := rfl
example : assignmentAllowed .other true true = false := rfl

end LocalLaw.«浙江省».«本级».«浙江省促进长三角生态绿色一体化发展示范区高质量发展条例»
