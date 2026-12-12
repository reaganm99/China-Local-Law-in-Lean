import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
原文节选
第七条（节选）　规定本行政区域特别重大事项的地方性法规，应当由市人民代表大会通过。
明示承办与办理环节
-/
def check_0230585ca992_7 : Rule :=
  ⟨"规定本行政区域特别重大事项的地方性法规，应当", false, .assembly, "市人民代表大会", .approval, "通过"⟩
theorem rule_0230585ca992_7 (e : Evidence) :
    review check_0230585ca992_7 e = .matched ↔ confirmed check_0230585ca992_7 e :=
  matched_iff check_0230585ca992_7 e
example : tests check_0230585ca992_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
