import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文节选
第五十条（节选）　市人民代表大会及其常务委员会通过的法规由常务委员会解释。
明示承办与办理环节
-/
def check_8d26e9c8970b_50 : Rule :=
  ⟨"市人民代表大会及其常务委员会通过的法规", false, .standing, "常务委员会", .response, "解释"⟩
theorem rule_8d26e9c8970b_50 (e : Evidence) :
    review check_8d26e9c8970b_50 e = .matched ↔ confirmed check_8d26e9c8970b_50 e :=
  matched_iff check_8d26e9c8970b_50 e
example : tests check_8d26e9c8970b_50 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《黄冈市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f836f32709
原文节选
第二十八条（节选）　关于革命遗址遗迹保护的有关具体事项，由市人民政府作出具体规定。
明示承办与办理环节
-/
def check_4b8fcd4debff_28 : Rule :=
  ⟨"关于革命遗址遗迹保护的有关具体事项，", false, .government, "市人民政府", .decision, "作出具体规定"⟩
theorem rule_4b8fcd4debff_28 (e : Evidence) :
    review check_4b8fcd4debff_28 e = .matched ↔ confirmed check_4b8fcd4debff_28 e :=
  matched_iff check_4b8fcd4debff_28 e
example : tests check_4b8fcd4debff_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
