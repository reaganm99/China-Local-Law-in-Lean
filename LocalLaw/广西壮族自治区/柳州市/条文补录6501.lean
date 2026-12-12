import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《柳州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182107ef99b27b8
原文节选
第二十六条（节选）　具体办法由价格主管部门另行制定，
明示承办与办理环节
-/
def check_892e1d1ea7c3_26 : Rule :=
  ⟨"具体办法", false, .department, "价格主管部门", .drafting, "另行制定"⟩
theorem rule_892e1d1ea7c3_26 (e : Evidence) :
    review check_892e1d1ea7c3_26 e = .matched ↔ confirmed check_892e1d1ea7c3_26 e :=
  matched_iff check_892e1d1ea7c3_26 e
example : tests check_892e1d1ea7c3_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
