import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《恩施土家族苗族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767457bf6d2d
原文节选
第五十二条（节选）　州人民代表大会通过的自治条例、单行条例、地方性法规和常务委员会通过的地方性法规，由常务委员会解释。
明示承办与办理环节
-/
def check_e974b325f56d_52 : Rule :=
  ⟨"州人民代表大会通过的自治条例、单行条例、地方性法规和常务委员会通过的地方性法规，", false, .standing, "常务委员会", .response, "解释"⟩
theorem rule_e974b325f56d_52 (e : Evidence) :
    review check_e974b325f56d_52 e = .matched ↔ confirmed check_e974b325f56d_52 e :=
  matched_iff check_e974b325f56d_52 e
example : tests check_e974b325f56d_52 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
