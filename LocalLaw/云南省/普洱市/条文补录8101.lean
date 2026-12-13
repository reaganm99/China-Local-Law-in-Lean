import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《普洱市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011
原文节选
第三十条（节选）　市、县（区）财政部门应当将养老服务纳入政府购买服务指导性目录并动态调整。
将字限定与同案行为核对
-/
def check_0e62bd00764a_30 : Rule :=
  ⟨"市、县（区）财政部门", false, .object, "养老服务", "纳入", "政府购买服务指导性目录并动态调整"⟩
theorem rule_0e62bd00764a_30 (e : Evidence) :
    review check_0e62bd00764a_30 e = .matched ↔ confirmed check_0e62bd00764a_30 e :=
  matched_iff check_0e62bd00764a_30 e
example : tests check_0e62bd00764a_30 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
