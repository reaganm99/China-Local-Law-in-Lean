import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
原文节选
第十六条（节选）　一个代表团或代表十人以上联名，可以向市人民代表大会提出法规案，
向字限定与同案行为核对
-/
def check_0230585ca992_16 : Rule :=
  ⟨"一个代表团或代表十人以上联名，", true, .toward, "市人民代表大会", "提出", "法规案"⟩
theorem rule_0230585ca992_16 (e : Evidence) :
    review check_0230585ca992_16 e = .matched ↔ confirmed check_0230585ca992_16 e :=
  matched_iff check_0230585ca992_16 e
example : tests check_0230585ca992_16 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
