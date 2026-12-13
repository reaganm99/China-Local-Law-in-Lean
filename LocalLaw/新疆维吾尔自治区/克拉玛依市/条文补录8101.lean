import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第十七条（节选）　代表团应当对市人民代表大会代表出席市人民代表大会会议的情况进行监督。
对字限定与同案行为核对
-/
def check_7867c84ff0fc_17 : Rule :=
  ⟨"代表团", false, .regarding, "市人民代表大会代表出席市人民代表大会会议的情况", "进行", "监督"⟩
theorem rule_7867c84ff0fc_17 (e : Evidence) :
    review check_7867c84ff0fc_17 e = .matched ↔ confirmed check_7867c84ff0fc_17 e :=
  matched_iff check_7867c84ff0fc_17 e
example : tests check_7867c84ff0fc_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
