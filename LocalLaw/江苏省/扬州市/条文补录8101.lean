import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第十二条（节选）　常务委员会应当在每届第一年度制定立法规划；
在字限定与同案行为核对
-/
def check_3416fc61315e_12 : Rule :=
  ⟨"常务委员会", false, .setting, "每届第一年度", "制定", "立法规划"⟩
theorem rule_3416fc61315e_12 (e : Evidence) :
    review check_3416fc61315e_12 e = .matched ↔ confirmed check_3416fc61315e_12 e :=
  matched_iff check_3416fc61315e_12 e
example : tests check_3416fc61315e_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

end LocalLaw.Supplement
