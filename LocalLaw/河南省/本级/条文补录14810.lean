import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第二十二条（节选）　未成年人在学校、幼儿园期间，学校、幼儿园应当对校园实行封闭管理，
对字限定与同案行为核对
-/
def check_fdb00678f43a_22 : Rule :=
  ⟨"未成年人在学校、幼儿园期间，学校、幼儿园", false, .regarding, "校园", "实行", "封闭管理"⟩
theorem rule_fdb00678f43a_22 (e : Evidence) :
    review check_fdb00678f43a_22 e = .matched ↔ confirmed check_fdb00678f43a_22 e :=
  matched_iff check_fdb00678f43a_22 e
example : tests check_fdb00678f43a_22 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
