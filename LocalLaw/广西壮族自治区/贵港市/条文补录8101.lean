import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《贵港市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f410ea40154
原文节选
第十一条（节选）　城市道路施工单位，在施工过程中应当对管线、杆线等设施采取技术保护措施。
对字限定与同案行为核对
-/
def check_64044345efd6_11 : Rule :=
  ⟨"城市道路施工单位，在施工过程中", false, .regarding, "管线、杆线等设施", "采取", "技术保护措施"⟩
theorem rule_64044345efd6_11 (e : Evidence) :
    review check_64044345efd6_11 e = .matched ↔ confirmed check_64044345efd6_11 e :=
  matched_iff check_64044345efd6_11 e
example : tests check_64044345efd6_11 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
