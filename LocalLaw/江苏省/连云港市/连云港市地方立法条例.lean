import Std

/- 《连云港市地方立法条例》
连云港市人民代表大会 · 索引公布日 2024-04-07，施行日 2024-04-15
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
-/

namespace LocalLaw.«江苏省».«连云港市».«连云港市地方立法条例»

/- 原文
第二十三条　重要地方性法规起草前，常务委员会或者市人民政府应当成立起草工作领导小组，加强对法规起草工作的组织领导，及时研究解决起草过程中遇到的重大问题，保证年度立法计划的顺利实施。
市人民政府有关部门起草的法规案中涉及两个以上部门行政管理权限或者各方面意见存在较大分歧的，市人民政府在提出法规案前应当做好协调工作。
-/

/- 市人民政府有关部门起草的地方性法规案。涉及两个以上部门行政管理权限或者各方面意见存在较大分歧的，市人民政府应在提出法规案前做好协调。 -/
def requiresGovernmentCoordination (draftedByGovernmentDepartment : Bool)
    (departmentsWithAdministrativeAuthority : Nat) (substantialDisagreement : Bool) :
    Prop :=
  draftedByGovernmentDepartment = true ∧
    (2 ≤ departmentsWithAdministrativeAuthority ∨ substantialDisagreement = true)

theorem substantial_disagreement_requires_coordination
    (departmentsWithAdministrativeAuthority : Nat) :
    requiresGovernmentCoordination true departmentsWithAdministrativeAuthority true :=
  ⟨rfl, Or.inr rfl⟩

example : requiresGovernmentCoordination true 2 false := by
  unfold requiresGovernmentCoordination
  decide
example : ¬ requiresGovernmentCoordination true 1 false := by
  unfold requiresGovernmentCoordination
  decide

/- 原文
第二十六条　交付市人民代表大会及其常务委员会全体会议表决未获得通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以按照本条例规定的程序重新提出，由主席团、主任会议决定是否列入会议议程；其中，未获得市人民代表大会通过的地方性法规案，应当提请市人民代表大会审议决定。
-/

/- 市人民代表大会或者其常务委员会全体会议表决未获通过的地方性法规案。提案人认为必须制定时，可依规定重新提出；未获市人民代表大会通过的，应当提请市人民代表大会审议决定。 -/
inductive VotingBody where
  | assembly
  | standingCommittee
  deriving DecidableEq

def resubmissionAllowed (failedAtPlenary proposerConsidersNecessary : Bool) : Bool :=
  failedAtPlenary && proposerConsidersNecessary

def resubmissionRequiresAssembly (initialBody : VotingBody)
    (failedAtPlenary proposerConsidersNecessary : Bool) : Prop :=
  resubmissionAllowed failedAtPlenary proposerConsidersNecessary = true ∧
    initialBody = .assembly

theorem assembly_rejection_routes_back_to_assembly :
    resubmissionRequiresAssembly .assembly true true :=
  ⟨rfl, rfl⟩

example : ¬ resubmissionRequiresAssembly .standingCommittee true true := by
  unfold resubmissionRequiresAssembly resubmissionAllowed
  decide
example : resubmissionAllowed true false = false := by decide
example : resubmissionAllowed true true = true := by decide

end LocalLaw.«江苏省».«连云港市».«连云港市地方立法条例»


/- 《连云港市地方立法条例》
连云港市人民代表大会 · 索引公布日 2024-04-07，施行日 2024-04-15
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
-/

namespace LocalLaw.«江苏省».«连云港市».«连云港市地方立法条例».Extra60

/- 原文
第六十条　本市制定的地方性法规、规章在本市行政区域内具有法律效力。
本市地方性法规的效力高于本市人民政府规章。
-/

/- 市地方性法规和政府规章的位阶及辖域。市地方性法规和规章在市行政区内有效，市地方性法规高于市人民政府规章 -/
def municipalRegulationPrecedence (insideMunicipalTerritory municipalLocalLegislation municipalGovernmentRule : Bool) : Bool :=
  insideMunicipalTerritory && municipalLocalLegislation && municipalGovernmentRule

theorem municipalRegulationPrecedenceBoundary :
    municipalRegulationPrecedence true true true = true ∧ municipalRegulationPrecedence true true false = false := by decide

example : municipalRegulationPrecedence true true true = true := by decide
example : municipalRegulationPrecedence true true false = false := by decide

end LocalLaw.«江苏省».«连云港市».«连云港市地方立法条例».Extra60
