import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《济南市城市建设档案管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b143109ea
原文节选
第十二条（节选）　城建档案管理机构应当对建设单位移交的建设工程档案进行查验，
对字限定与同案行为核对
-/
def check_5c7b1c73ca37_12 : Rule :=
  ⟨"城建档案管理机构", false, .regarding, "建设单位移交的建设工程档案", "进行", "查验"⟩
theorem rule_5c7b1c73ca37_12 (e : Evidence) :
    review check_5c7b1c73ca37_12 e = .matched ↔ confirmed check_5c7b1c73ca37_12 e :=
  matched_iff check_5c7b1c73ca37_12 e
example : tests check_5c7b1c73ca37_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
