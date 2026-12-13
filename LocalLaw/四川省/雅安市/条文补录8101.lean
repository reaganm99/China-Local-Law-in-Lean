import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《雅安市新村聚居点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e90f271f8
原文节选
第三十五条（节选）　市县两级人民代表大会及其常务委员会、乡镇人民代表大会应当将新村聚居点管理工作作为监督的重要内容，
将字限定与同案行为核对
-/
def check_4242d7f52e37_35 : Rule :=
  ⟨"市县两级人民代表大会及其常务委员会、乡镇人民代表大会", false, .object, "新村聚居点管理工作", "作为", "监督的重要内容"⟩
theorem rule_4242d7f52e37_35 (e : Evidence) :
    review check_4242d7f52e37_35 e = .matched ↔ confirmed check_4242d7f52e37_35 e :=
  matched_iff check_4242d7f52e37_35 e
example : tests check_4242d7f52e37_35 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
