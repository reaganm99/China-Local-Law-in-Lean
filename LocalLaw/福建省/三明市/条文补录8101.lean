import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文节选
第二十三条（节选）　市人民代表大会会议举行前，应当将决定提请审议的法规草案及其说明、参阅资料发给代表，
将字限定与同案行为核对
-/
def check_098a6b3f1848_23 : Rule :=
  ⟨"市人民代表大会会议举行前，", false, .object, "决定提请审议的法规草案及其说明、参阅资料", "发给", "代表"⟩
theorem rule_098a6b3f1848_23 (e : Evidence) :
    review check_098a6b3f1848_23 e = .matched ↔ confirmed check_098a6b3f1848_23 e :=
  matched_iff check_098a6b3f1848_23 e
example : tests check_098a6b3f1848_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
