import Std

/- 《辽宁省行政执法条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2020-04-01，施行日 2020-04-01
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ede4c219076d
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省行政执法条例»

/- 原文
第十三条　宪法、法律、法规、规章是行政执法的依据。地方性法规和地方政府规章与法律、行政法规规定不一致的，以法律、行政法规为行政执法依据。地方政府规章与地方性法规规定不一致的，以地方性法规为行政执法依据。
-/

/- 地方依据冲突。地方性法规或地方政府规章与法律、行政法规规定冲突时，适用法律或行政法规。两类地方规定相互冲突时，适用地方性法规。 -/
inductive EnforcementBasis where
  | nationalLawOrRegulation | localRegulation
  deriving DecidableEq

def conflictPriority (localRegulationConflictsWithHigher localRuleConflictsWithHigher
    localRegulationConflictsWithLocalRule : Bool) : Option EnforcementBasis :=
  if localRegulationConflictsWithHigher || localRuleConflictsWithHigher then
    some .nationalLawOrRegulation
  else if localRegulationConflictsWithLocalRule then
    some .localRegulation
  else none

theorem higher_norm_controls_joint_conflicts (localRuleConflict : Bool) :
    conflictPriority true localRuleConflict true = some .nationalLawOrRegulation := by
  simp [conflictPriority]

example : conflictPriority false false true = some .localRegulation := by decide
example : conflictPriority false false false = none := by decide

/- 原文
第二十八条　省、市、县人民政府对所属部门和下级人民政府，上级人民政府部门对下级人民政府部门的行政执法活动实施监督。
-/

/- 行政执法层级监督。省、市、县人民政府监督所属部门和下级政府。上级政府部门监督下级政府部门的行政执法活动。 -/
inductive SupervisoryActor where
  | provincialMunicipalOrCountyGovernment | governmentDepartment

inductive EnforcementRelationship where
  | subordinateToGovernment | lowerGovernment | lowerGovernmentDepartment | other

def supervisesEnforcement (actor : SupervisoryActor)
    (relationship : EnforcementRelationship) : Bool :=
  match actor, relationship with
  | .provincialMunicipalOrCountyGovernment, .subordinateToGovernment
  | .provincialMunicipalOrCountyGovernment, .lowerGovernment
  | .governmentDepartment, .lowerGovernmentDepartment => true
  | _, _ => false

theorem department_supervision_requires_lower_department (relationship : EnforcementRelationship)
    (h : supervisesEnforcement .governmentDepartment relationship = true) :
    relationship = .lowerGovernmentDepartment := by
  cases relationship <;> simp_all [supervisesEnforcement]

example : supervisesEnforcement .provincialMunicipalOrCountyGovernment .lowerGovernment = true := by decide
example : supervisesEnforcement .governmentDepartment .lowerGovernment = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省行政执法条例»
