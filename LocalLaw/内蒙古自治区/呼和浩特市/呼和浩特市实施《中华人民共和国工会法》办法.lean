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


/- 《呼和浩特市实施《中华人民共和国工会法》办法》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2025-10-11，施行日 2025-10-11
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2865d6067a9b
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市实施《中华人民共和国工会法》办法».Extra16

/- 原文
第十六条　根据政府委托，工会与有关部门共同做好劳动模范和先进生产（工作）者的评选、表彰、培养和管理工作。
-/

/- 工会受托协作。政府委托后工会与有关部门合作评选、表彰、培养和管理劳模及先进生产工作者。 -/
def unionHonorsAdministration (governmentEntrusted modelWorkerOrAdvancedWorker coordinatesWithOtherDepartments participatesInSelection participatesInRecognition participatesInDevelopment participatesInManagement : Bool) : Bool :=
  !(governmentEntrusted && modelWorkerOrAdvancedWorker) || (coordinatesWithOtherDepartments && participatesInSelection && participatesInRecognition && participatesInDevelopment && participatesInManagement)
theorem unionHonorsAdministrationRequired (coordinatesWithOtherDepartments participatesInSelection participatesInRecognition participatesInDevelopment participatesInManagement : Bool) :
    unionHonorsAdministration true true coordinatesWithOtherDepartments participatesInSelection participatesInRecognition participatesInDevelopment participatesInManagement = true ↔ coordinatesWithOtherDepartments = true ∧ participatesInSelection = true ∧ participatesInRecognition = true ∧ participatesInDevelopment = true ∧ participatesInManagement = true := by
  simp [unionHonorsAdministration, Bool.and_eq_true, and_assoc]
example : unionHonorsAdministration true true true true true true true = true := by decide
example : unionHonorsAdministration true true false true true true true = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市实施《中华人民共和国工会法》办法».Extra16
