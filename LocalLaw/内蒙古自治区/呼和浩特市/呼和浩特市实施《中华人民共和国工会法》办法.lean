import Std

/- 《呼和浩特市实施《中华人民共和国工会法》办法》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2025-10-11，施行日 2025-10-11
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2865d6067a9b
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市实施《中华人民共和国工会法》办法»

/- 原文
第十条　基层工会委员会有女会员十人以上的设女职工委员会，不足十人的设女职工委员。
-/

/- 基层工会女职工组织形式。女会员达到十人设委员会，低于十人设委员 -/
inductive WomenRepresentation where
  | committee | member
  deriving DecidableEq

def womenRepresentation (womenMembers : Nat) : WomenRepresentation :=
  if 10 ≤ womenMembers then .committee else .member

theorem womenCommitteeAtTen : womenRepresentation 10 = .committee := by decide

example : womenRepresentation 9 = .member := by decide
example : womenRepresentation 11 = .committee := by decide

/- 原文
第十八条　企业、事业单位、社会组织违反职工代表大会制度和其他民主管理制度，工会有权要求纠正，保障职工依法行使民主管理的权利。
法律、法规规定的应当提交职工大会或者职工代表大会审议、通过、决定的事项，企业、事业单位、社会组织应当依法办理。
-/

/- 违反民主管理制度时的纠正权。企业、事业单位或社会组织违反职代会制度或其他民主管理制度时，工会有权要求纠正 -/
inductive OrganizationKind where
  | enterprise | publicInstitution | socialOrganization | other

def unionMayRequestCorrection (kind : OrganizationKind)
    (violatesCongressSystem violatesOtherDemocraticSystem : Bool) : Bool :=
  match kind with
  | .enterprise | .publicInstitution | .socialOrganization =>
      violatesCongressSystem || violatesOtherDemocraticSystem
  | .other => false

theorem otherSystemViolationSuffices :
    unionMayRequestCorrection .socialOrganization false true = true := rfl

example : unionMayRequestCorrection .publicInstitution true false = true := rfl
example : unionMayRequestCorrection .enterprise false false = false := rfl

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市实施《中华人民共和国工会法》办法»
