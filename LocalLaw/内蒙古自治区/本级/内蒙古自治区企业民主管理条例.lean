import Std

/- 《内蒙古自治区企业民主管理条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2026-03-26，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad94578a1d80
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区企业民主管理条例»

/- 原文
第八条　职工有选举和被选举为职工代表大会代表的权利。
职工代表实行常任制，任期与职工代表大会届期相同，可以连选连任。职工代表与企业解除或者终止劳动关系的，其代表资格自行终止。职工代表出现缺额时，原选举单位应按规定的条件和程序及时补选。
-/

/- 代表资格与补选。劳动关系解除或终止时代表资格自行终止，有缺额时原选举单位应及时按规定补选 -/
def representativeEnds (rescinded expired : Bool) : Bool := rescinded || expired

def replacementRequired (vacancy originalUnit : Bool) : Bool := vacancy && originalUnit

def replacementMet (vacancy originalUnit held conditions procedure timely : Bool) : Bool :=
  replacementRequired vacancy originalUnit && held && conditions && procedure && timely

theorem termination_and_replacement (expired held conditions procedure timely : Bool) :
    representativeEnds true expired = true ∧
    (replacementMet true true held conditions procedure timely = true ↔
     held = true ∧ conditions = true ∧ procedure = true ∧ timely = true) := by
  simp [representativeEnds, replacementMet, replacementRequired, and_assoc]

example : representativeEnds false true = true ∧ replacementMet true true true true true true = true := by decide
example : representativeEnds false false = false ∧ replacementRequired false true = false := by decide
example : replacementRequired true false = false := by decide
example : replacementMet true true true true false true = false := by decide
example : replacementMet true true true true true false = false := by decide

/- 原文
第二十六条　企业工会与企业法定代表人或者主要负责人因民主管理事项发生争议，双方应当协商解决；协商不成的，提请地方工会或者人力资源社会保障部门协调解决。
-/

/- 民主管理争议的协调程序。企业工会与法定代表人或主要负责人的民主管理争议先协商，协商不成提请地方工会或人社部门协调 -/
inductive CoordinationBody where
  | localUnion | humanResourcesDepartment | other

def referForCoordination (unionParty coveredCounterparty democraticManagement negotiationFailed : Bool)
    (body : CoordinationBody) : Bool :=
  unionParty && coveredCounterparty && democraticManagement && negotiationFailed &&
    (match body with
    | .localUnion | .humanResourcesDepartment => true
    | .other => false)

theorem either_coordination_channel :
    referForCoordination true true true true .localUnion = true ∧
    referForCoordination true true true true .humanResourcesDepartment = true := by decide

example : referForCoordination true true true false .localUnion = false := by decide
example : referForCoordination true true true true .other = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区企业民主管理条例»
