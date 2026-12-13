import Std

/- 《绵阳市物业管理条例》
绵阳市人民代表大会常务委员会 · 索引公布日 2023-04-03，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79
-/

namespace LocalLaw.«四川省».«绵阳市».«绵阳市物业管理条例»

/- 原文
第三十八条　街道办事处（乡镇人民政府）组织、指导老旧小区业主设立业主大会、选举产生业主委员会，依法选聘物业服务人或者决定自行管理。
-/

/- 老旧小区业主组织与物业管理。街道办事处或乡镇人民政府组织、指导设立业主大会、选举业主委员会，依法选聘物业服务人或决定自行管理。 -/
def oldCommunityProcedure (assembly committee lawfulSelection selfManagementDecision : Bool) : Bool :=
  assembly && committee && (lawfulSelection || selfManagementDecision)

theorem managementChoiceAfterOwnerOrganization (lawfulSelection selfManagementDecision : Bool) :
    oldCommunityProcedure true true lawfulSelection selfManagementDecision = true ↔
      lawfulSelection = true ∨ selfManagementDecision = true := by
  cases lawfulSelection <;> cases selfManagementDecision <;> decide

example : oldCommunityProcedure true true false true = true := by decide
example : oldCommunityProcedure true true false false = false := by decide

end LocalLaw.«四川省».«绵阳市».«绵阳市物业管理条例»
