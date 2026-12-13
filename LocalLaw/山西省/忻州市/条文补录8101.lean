import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《忻州市法兰产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aee4f9d2410e
原文节选
第八条（节选）　相关县（市、区）人民政府应当对法兰产业发展规划实施情况开展动态监测和总结评估，
对字限定与同案行为核对
-/
def check_30a8bf37de5d_8 : Rule :=
  ⟨"相关县（市、区）人民政府", false, .regarding, "法兰产业发展规划", "实施", "情况开展动态监测和总结评估"⟩
theorem rule_30a8bf37de5d_8 (e : Evidence) :
    review check_30a8bf37de5d_8 e = .matched ↔ confirmed check_30a8bf37de5d_8 e :=
  matched_iff check_30a8bf37de5d_8 e
example : tests check_30a8bf37de5d_8 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
