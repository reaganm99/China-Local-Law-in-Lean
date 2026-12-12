import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《凉山彝族自治州立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa
原文节选
第五十一条（节选）　代表大会及其常务委员会通过的自治条例和单行条例、地方性法规，经省人民代表大会常务委员会批准后，由常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_c870e5fa9ef4_51 : Rule :=
  ⟨"代表大会及其常务委员会通过的自治条例和单行条例、地方性法规，经省人民代表大会常务委员会批准后，", false, .standing, "常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_c870e5fa9ef4_51 (e : Evidence) :
    review check_c870e5fa9ef4_51 e = .matched ↔ confirmed check_c870e5fa9ef4_51 e :=
  matched_iff check_c870e5fa9ef4_51 e
example : tests check_c870e5fa9ef4_51 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

end LocalLaw.Supplement
