import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文节选
第七条（节选）　规定本市特别重大事项的地方性法规，应当由市人民代表大会通过。
明示承办与办理环节
-/
def check_738e59bdae18_7 : Rule :=
  ⟨"规定本市特别重大事项的地方性法规，应当", false, .assembly, "市人民代表大会", .approval, "通过"⟩
theorem rule_738e59bdae18_7 (e : Evidence) :
    review check_738e59bdae18_7 e = .matched ↔ confirmed check_738e59bdae18_7 e :=
  matched_iff check_738e59bdae18_7 e
example : tests check_738e59bdae18_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
