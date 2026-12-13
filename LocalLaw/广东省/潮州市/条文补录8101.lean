import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《潮州市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017979e0bd823b02
原文节选
第十三条（节选）　市、县（区）文化主管部门应当通过报刊、广播、电视、互联网等媒体开展畲族文化保护知识宣传，
通过字限定与同案行为核对
-/
def check_87f4c2b0d161_13 : Rule :=
  ⟨"市、县（区）文化主管部门", false, .channel, "报刊、广播、电视、互联网等媒体", "开展", "畲族文化保护知识宣传"⟩
theorem rule_87f4c2b0d161_13 (e : Evidence) :
    review check_87f4c2b0d161_13 e = .matched ↔ confirmed check_87f4c2b0d161_13 e :=
  matched_iff check_87f4c2b0d161_13 e
example : tests check_87f4c2b0d161_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole] := by rfl

end LocalLaw.Supplement
