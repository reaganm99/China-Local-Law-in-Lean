import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《怀化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165188ad14a0073
原文节选
第四十四条（节选）　常务委员会法制工作机构可以对有关地方性法规具体问题的询问进行研究，
对字限定与同案行为核对
-/
def check_11f709295a9f_44 : Rule :=
  ⟨"常务委员会法制工作机构", true, .regarding, "有关地方性法规具体问题的询问", "进行", "研究"⟩
theorem rule_11f709295a9f_44 (e : Evidence) :
    review check_11f709295a9f_44 e = .matched ↔ confirmed check_11f709295a9f_44 e :=
  matched_iff check_11f709295a9f_44 e
example : tests check_11f709295a9f_44 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
