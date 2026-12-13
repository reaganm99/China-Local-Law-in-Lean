import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第七十条（节选）　根据维护法制统一的原则和改革发展的需要，制定机关应当对本市地方性法规、政府规章和其他规范性文件进行清理。
对字限定与同案行为核对
-/
def check_a86a5b2b49ea_70 : Rule :=
  ⟨"根据维护法制统一的原则和改革发展的需要，制定机关", false, .regarding, "本市地方性法规、政府规章和其他规范性文件", "进行", "清理"⟩
theorem rule_a86a5b2b49ea_70 (e : Evidence) :
    review check_a86a5b2b49ea_70 e = .matched ↔ confirmed check_a86a5b2b49ea_70 e :=
  matched_iff check_a86a5b2b49ea_70 e
example : tests check_a86a5b2b49ea_70 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
