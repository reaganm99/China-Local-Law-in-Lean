import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《平凉市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d305a1230b0c
原文节选
第四十一条（节选）　古树名木损失鉴定办法由市绿化委员会协调相关部门制定。
明示承办与办理环节
-/
def check_a498fa4a2b5b_41 : Rule :=
  ⟨"古树名木损失鉴定办法", false, .committee, "市绿化委员会", .response, "协调相关部门制定"⟩
theorem rule_a498fa4a2b5b_41 (e : Evidence) :
    review check_a498fa4a2b5b_41 e = .matched ↔ confirmed check_a498fa4a2b5b_41 e :=
  matched_iff check_a498fa4a2b5b_41 e
example : tests check_a498fa4a2b5b_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
