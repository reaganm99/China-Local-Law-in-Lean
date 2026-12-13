import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《柳州市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdc99ca30c68
原文节选
第二十六条（节选）　市、县（区）人民政府应当对职业学校和产教融合型企业引进高端人才（团队）给予相应政策支持，
对字限定与同案行为核对
-/
def check_e7f245f3fbe7_26 : Rule :=
  ⟨"市、县（区）人民政府", false, .regarding, "职业学校和产教融合型企业引进高端人才（团队）", "给予", "相应政策支持"⟩
theorem rule_e7f245f3fbe7_26 (e : Evidence) :
    review check_e7f245f3fbe7_26 e = .matched ↔ confirmed check_e7f245f3fbe7_26 e :=
  matched_iff check_e7f245f3fbe7_26 e
example : tests check_e7f245f3fbe7_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
