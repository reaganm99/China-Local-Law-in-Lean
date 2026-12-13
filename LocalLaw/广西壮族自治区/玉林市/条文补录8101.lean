import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《玉林市九洲江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78
原文节选
第三十六条（节选）　市、县、乡镇人民政府应当对九洲江河道开展综合整治，
对字限定与同案行为核对
-/
def check_5958eb69a7e1_36 : Rule :=
  ⟨"市、县、乡镇人民政府", false, .regarding, "九洲江河道", "开展", "综合整治"⟩
theorem rule_5958eb69a7e1_36 (e : Evidence) :
    review check_5958eb69a7e1_36 e = .matched ↔ confirmed check_5958eb69a7e1_36 e :=
  matched_iff check_5958eb69a7e1_36 e
example : tests check_5958eb69a7e1_36 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
