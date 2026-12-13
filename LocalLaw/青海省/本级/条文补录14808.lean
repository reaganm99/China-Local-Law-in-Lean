import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第十六条（节选）　草原承包经营权出让方应当对受让方使用流转草原的情况进行监督，
对字限定与同案行为核对
-/
def check_d4ff5d87c899_16 : Rule :=
  ⟨"草原承包经营权出让方", false, .regarding, "受让方使用流转草原的情况", "进行", "监督"⟩
theorem rule_d4ff5d87c899_16 (e : Evidence) :
    review check_d4ff5d87c899_16 e = .matched ↔ confirmed check_d4ff5d87c899_16 e :=
  matched_iff check_d4ff5d87c899_16 e
example : tests check_d4ff5d87c899_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
