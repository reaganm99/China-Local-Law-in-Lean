import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第二十四条（节选）　市人民代表大会各专门委员会可以向常务委员会提出地方性法规案，
向字限定与同案行为核对
-/
def check_e412f7978218_24 : Rule :=
  ⟨"市人民代表大会各专门委员会", true, .toward, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_e412f7978218_24 (e : Evidence) :
    review check_e412f7978218_24 e = .matched ↔ confirmed check_e412f7978218_24 e :=
  matched_iff check_e412f7978218_24 e
example : tests check_e412f7978218_24 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第六十一条（节选）　市人民代表大会常务委员会法制工作委员会可以对市的地方性法规有关具体问题的询问进行研究后予以答复，
对字限定与同案行为核对
-/
def check_e412f7978218_61 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作委员会", true, .regarding, "市的地方性法规有关具体问题的询问", "进行", "研究后予以答复"⟩
theorem rule_e412f7978218_61 (e : Evidence) :
    review check_e412f7978218_61 e = .matched ↔ confirmed check_e412f7978218_61 e :=
  matched_iff check_e412f7978218_61 e
example : tests check_e412f7978218_61 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
