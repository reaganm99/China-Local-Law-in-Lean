import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
原文节选
第二十条（节选）　市人民代表大会会议期间，大会主席团、市人民代表大会常务委员会、市人民政府、市人民代表大会专门委员会、市人民代表大会一个代表团或者代表十人以上联名，可以向市人民代表大会提出法规案。
向字限定与同案行为核对
-/
def check_a7ab5fc4ae73_20 : Rule :=
  ⟨"市人民代表大会会议期间，大会主席团、市人民代表大会常务委员会、市人民政府、市人民代表大会专门委员会、市人民代表大会一个代表团或者代表十人以上联名，", true, .toward, "市人民代表大会", "提出", "法规案"⟩
theorem rule_a7ab5fc4ae73_20 (e : Evidence) :
    review check_a7ab5fc4ae73_20 e = .matched ↔ confirmed check_a7ab5fc4ae73_20 e :=
  matched_iff check_a7ab5fc4ae73_20 e
example : tests check_a7ab5fc4ae73_20 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
