import Std

/- 《商丘市中小学校幼儿园规划建设条例》
商丘市人民代表大会常务委员会 · 索引公布日 2023-12-26，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1697e0d22706
-/

namespace LocalLaw.«河南省».«商丘市».«商丘市中小学校幼儿园规划建设条例»

/- 原文
第四十一条　商丘市城乡一体化示范区管委会根据市人民政府的授权，依照本条例做好本辖区内中小学校、幼儿园规划建设的相关工作。
-/

/- 商丘市城乡一体化示范区管委会在本辖区内的学校和幼儿园规划建设职责。市人民政府授权后，管委会依照本条例办理其辖区内中小学校、幼儿园的规划建设相关工作。 -/
inductive FacilityKind where
  | primaryOrSecondarySchool
  | kindergarten
  deriving DecidableEq

def facilitiesForPlanningAndConstruction
    (authorizedByCityGovernment inDemonstrationZone : Bool) : List FacilityKind :=
  if authorizedByCityGovernment && inDemonstrationZone then
    [.primaryOrSecondarySchool, .kindergarten]
  else []

theorem schoolPlanningDutyRequiresAuthorizationAndJurisdiction
    (authorizedByCityGovernment inDemonstrationZone : Bool) (facility : FacilityKind) :
    facility ∈ facilitiesForPlanningAndConstruction
      authorizedByCityGovernment inDemonstrationZone ↔
      authorizedByCityGovernment = true ∧ inDemonstrationZone = true := by
  cases authorizedByCityGovernment <;> cases inDemonstrationZone <;> cases facility <;>
    decide

example : FacilityKind.kindergarten ∈ facilitiesForPlanningAndConstruction true true := by
  decide
example : FacilityKind.primaryOrSecondarySchool ∈
    facilitiesForPlanningAndConstruction true true := by decide
example : FacilityKind.kindergarten ∉ facilitiesForPlanningAndConstruction false true := by
  decide
example : FacilityKind.primaryOrSecondarySchool ∉
    facilitiesForPlanningAndConstruction true false := by decide

end LocalLaw.«河南省».«商丘市».«商丘市中小学校幼儿园规划建设条例»
