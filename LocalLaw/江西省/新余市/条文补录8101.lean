import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《新余市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c78be712c4
原文节选
第二十六条（节选）　卫生健康、住房城乡建设等行业主管部门应当对本行业、本领域有关单位和个人落实爱国卫生工作情况进行监督检查，
对字限定与同案行为核对
-/
def check_433548f44201_26 : Rule :=
  ⟨"卫生健康、住房城乡建设等行业主管部门", false, .regarding, "本行业、本领域有关单位和个人落实爱国卫生工作情况", "进行", "监督检查"⟩
theorem rule_433548f44201_26 (e : Evidence) :
    review check_433548f44201_26 e = .matched ↔ confirmed check_433548f44201_26 e :=
  matched_iff check_433548f44201_26 e
example : tests check_433548f44201_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
