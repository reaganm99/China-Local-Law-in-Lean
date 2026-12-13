import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《铜仁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191969c7a4d16fe
原文节选
第十四条（节选）　街道办事处、乡镇人民政府应当对选举业主委员会给予指导和协助。
对字限定与同案行为核对
-/
def check_adebd5adb14a_14 : Rule :=
  ⟨"街道办事处、乡镇人民政府", false, .regarding, "选举业主委员会", "给予", "指导和协助"⟩
theorem rule_adebd5adb14a_14 (e : Evidence) :
    review check_adebd5adb14a_14 e = .matched ↔ confirmed check_adebd5adb14a_14 e :=
  matched_iff check_adebd5adb14a_14 e
example : tests check_adebd5adb14a_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
