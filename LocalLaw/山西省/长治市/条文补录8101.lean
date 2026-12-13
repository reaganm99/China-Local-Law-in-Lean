import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《长治市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd4f4e00a1541
原文节选
第六条（节选）　市、县（区）人民政府应当将本条例执行情况纳入政府目标管理和绩效考核内容。
将字限定与同案行为核对
-/
def check_0262f14c67f1_6 : Rule :=
  ⟨"市、县（区）人民政府", false, .object, "本条例执行情况", "纳入", "政府目标管理和绩效考核内容"⟩
theorem rule_0262f14c67f1_6 (e : Evidence) :
    review check_0262f14c67f1_6 e = .matched ↔ confirmed check_0262f14c67f1_6 e :=
  matched_iff check_0262f14c67f1_6 e
example : tests check_0262f14c67f1_6 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
