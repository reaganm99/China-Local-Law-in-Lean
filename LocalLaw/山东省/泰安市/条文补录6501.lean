import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《泰山风景名胜区生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad
原文节选
第四十二条（节选）　对违反本条例规定的行为，已实行相对集中行政处罚权的，由泰山景区综合行政执法机构实施行政处罚。
明示承办与办理环节
-/
def check_5d28ef99fd9b_42 : Rule :=
  ⟨"对违反本条例规定的行为，已实行相对集中行政处罚权的，", false, .agency, "泰山景区综合行政执法机构", .operation, "实施行政处罚"⟩
theorem rule_5d28ef99fd9b_42 (e : Evidence) :
    review check_5d28ef99fd9b_42 e = .matched ↔ confirmed check_5d28ef99fd9b_42 e :=
  matched_iff check_5d28ef99fd9b_42 e
example : tests check_5d28ef99fd9b_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
