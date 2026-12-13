import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《吉林省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eab1f4c04078
原文节选
第五条（节选）　城市外的古树名木保护管理工作由县级以上人民政府林业主管部门负责；
明示承办与办理环节
-/
def check_0a1b5ce57a17_5 : Rule :=
  ⟨"城市外的古树名木保护管理工作", false, .department, "县级以上人民政府林业主管部门", .operation, "负责"⟩
theorem rule_0a1b5ce57a17_5 (e : Evidence) :
    review check_0a1b5ce57a17_5 e = .matched ↔ confirmed check_0a1b5ce57a17_5 e :=
  matched_iff check_0a1b5ce57a17_5 e
example : tests check_0a1b5ce57a17_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
