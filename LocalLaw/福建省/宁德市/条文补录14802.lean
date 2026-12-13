import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《宁德市三都澳海域环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19baa3cce0cbf
原文节选
第十五条（节选）　载运具有污染危害性货物进出三都澳海域港口的船舶，其承运人、货物所有人或者代理人应当向海事主管部门提出申请，
向字限定与同案行为核对
-/
def check_a22f20a4fa58_15 : Rule :=
  ⟨"载运具有污染危害性货物进出三都澳海域港口的船舶，其承运人、货物所有人或者代理人", false, .toward, "海事主管部门", "提出", "申请"⟩
theorem rule_a22f20a4fa58_15 (e : Evidence) :
    review check_a22f20a4fa58_15 e = .matched ↔ confirmed check_a22f20a4fa58_15 e :=
  matched_iff check_a22f20a4fa58_15 e
example : tests check_a22f20a4fa58_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
