import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《恩施土家族苗族自治州硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e00fcd44961
原文节选
第二十一条（节选）　生产经营者应当对其生产的硒产品质量负责，
对字限定与同案行为核对
-/
def check_8aceb647e993_21 : Rule :=
  ⟨"生产经营者", false, .regarding, "其生产的硒产品质量", "负责", ""⟩
theorem rule_8aceb647e993_21 (e : Evidence) :
    review check_8aceb647e993_21 e = .matched ↔ confirmed check_8aceb647e993_21 e :=
  matched_iff check_8aceb647e993_21 e
example : tests check_8aceb647e993_21 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
