import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第十二条（节选）　编制立法规划和立法计划，应当对征集的立法建议项目进行科学论证评估，
对字限定与同案行为核对
-/
def check_a43a4efdddf9_12 : Rule :=
  ⟨"编制立法规划和立法计划，", false, .regarding, "征集的立法建议项目", "进行", "科学论证评估"⟩
theorem rule_a43a4efdddf9_12 (e : Evidence) :
    review check_a43a4efdddf9_12 e = .matched ↔ confirmed check_a43a4efdddf9_12 e :=
  matched_iff check_a43a4efdddf9_12 e
example : tests check_a43a4efdddf9_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
