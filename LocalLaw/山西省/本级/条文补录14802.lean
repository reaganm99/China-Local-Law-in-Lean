import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《山西省见义勇为人员保护和奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077786494b
原文节选
第五条（节选）　本条例由县级以上人民政府组织实施。
明示承办与办理环节
-/
def check_bc1593e02c5e_5 : Rule :=
  ⟨"本条例", false, .government, "县级以上人民政府", .operation, "组织实施"⟩
theorem rule_bc1593e02c5e_5 (e : Evidence) :
    review check_bc1593e02c5e_5 e = .matched ↔ confirmed check_bc1593e02c5e_5 e :=
  matched_iff check_bc1593e02c5e_5 e
example : tests check_bc1593e02c5e_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
