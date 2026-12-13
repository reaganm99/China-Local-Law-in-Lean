import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第二十七条（节选）　用户应当对结算水表予以保护，
对字限定与同案行为核对
-/
def check_6c0c2b241c1d_27 : Rule :=
  ⟨"用户", false, .regarding, "结算水表", "予以", "保护"⟩
theorem rule_6c0c2b241c1d_27 (e : Evidence) :
    review check_6c0c2b241c1d_27 e = .matched ↔ confirmed check_6c0c2b241c1d_27 e :=
  matched_iff check_6c0c2b241c1d_27 e
example : tests check_6c0c2b241c1d_27 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
