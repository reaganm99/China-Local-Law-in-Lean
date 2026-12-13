import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《绍兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2
原文节选
第二十三条（节选）　市人民代表大会各专门委员会可以向常务委员会提出地方性法规案，
向字限定与同案行为核对
-/
def check_1d643f0b43b8_23 : Rule :=
  ⟨"市人民代表大会各专门委员会", true, .toward, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_1d643f0b43b8_23 (e : Evidence) :
    review check_1d643f0b43b8_23 e = .matched ↔ confirmed check_1d643f0b43b8_23 e :=
  matched_iff check_1d643f0b43b8_23 e
example : tests check_1d643f0b43b8_23 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
