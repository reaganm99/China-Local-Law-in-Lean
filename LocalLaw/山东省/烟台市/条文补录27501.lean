import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第六十一条（节选）　由市人民代表大会常务委员会解释
原句承办机关与指定办理环节
-/
def check_77fa3048e858_61 : Rule :=
  ⟨"", false, .standing, "市人民代表大会常务委员会", .response, "解释"⟩
theorem rule_77fa3048e858_61 (e : Evidence) :
    review check_77fa3048e858_61 e = .matched ↔ confirmed check_77fa3048e858_61 e :=
  matched_iff check_77fa3048e858_61 e
example : tests check_77fa3048e858_61 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
