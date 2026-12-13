import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
原文节选
第十条（节选）　由有关专门委员会或者常务委员会有关工作机构提出意见
原句承办机关与指定办理环节
-/
def check_0250b44c6cf1_10 : Rule :=
  ⟨"", false, .agency, "有关专门委员会或者常务委员会有关工作机构", .drafting, "提出意见"⟩
theorem rule_0250b44c6cf1_10 (e : Evidence) :
    review check_0250b44c6cf1_10 e = .matched ↔ confirmed check_0250b44c6cf1_10 e :=
  matched_iff check_0250b44c6cf1_10 e
example : tests check_0250b44c6cf1_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
