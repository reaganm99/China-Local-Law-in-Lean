import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《洛阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd
原文节选
第三十八条（节选）　市、县（市、区）人民政府根据历史文化名镇、名村、街区，传统风貌区的保护规划和实际情况，可以对人口规模和结构进行调整，
对字限定与同案行为核对
-/
def check_1729a8f7a203_38 : Rule :=
  ⟨"市、县（市、区）人民政府根据历史文化名镇、名村、街区，传统风貌区的保护规划和实际情况，", true, .regarding, "人口规模和结构", "进行", "调整"⟩
theorem rule_1729a8f7a203_38 (e : Evidence) :
    review check_1729a8f7a203_38 e = .matched ↔ confirmed check_1729a8f7a203_38 e :=
  matched_iff check_1729a8f7a203_38 e
example : tests check_1729a8f7a203_38 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
