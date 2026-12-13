import Std

/- 《淄博市林木保护管理规定》
淄博市人民代表大会常务委员会 · 索引公布日 2018-09-25，施行日 2018-09-25
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08173bd004b
-/

namespace LocalLaw.«山东省».«淄博市».«淄博市林木保护管理规定»

/- 原文
第七条　国有和集体所有的林木林地，个人所有的林木和使用的林地，由区、县以上人民政府登记造册，核发林权证书，确认所有权或者使用权。
-/

/- 林权登记发证。区、县以上人民政府登记造册并核发林权证书，确认对应所有权或使用权 -/
inductive ForestRight where
  | stateOwned | collectivelyOwned | individuallyOwnedTrees | individuallyUsedLand | other

def forestRightRegistrationDue (atLeastDistrictOrCounty : Bool) (right : ForestRight) : Bool :=
  atLeastDistrictOrCounty && (match right with
    | .other => false
    | _ => true)

theorem individualForestLandUseIsRegistrable :
    forestRightRegistrationDue true .individuallyUsedLand = true := by decide

example : forestRightRegistrationDue true .collectivelyOwned = true := by decide
example : forestRightRegistrationDue false .individuallyOwnedTrees = false := by decide

end LocalLaw.«山东省».«淄博市».«淄博市林木保护管理规定»
