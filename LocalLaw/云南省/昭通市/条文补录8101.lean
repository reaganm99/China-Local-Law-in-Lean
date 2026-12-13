import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《昭通市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561425584c18
原文节选
第五十条（节选）　法制工作委员会可以对有关地方性法规的具体问题的询问进行研究答复，
对字限定与同案行为核对
-/
def check_c0867edde735_50 : Rule :=
  ⟨"法制工作委员会", true, .regarding, "有关地方性法规的具体问题的询问", "进行", "研究答复"⟩
theorem rule_c0867edde735_50 (e : Evidence) :
    review check_c0867edde735_50 e = .matched ↔ confirmed check_c0867edde735_50 e :=
  matched_iff check_c0867edde735_50 e
example : tests check_c0867edde735_50 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
