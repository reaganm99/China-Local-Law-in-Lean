import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《临沧市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2e6591221
原文节选
第十七条（节选）　古茶树利用应当尊重古茶树所有者的意愿，维护古茶树所有者和经营者的合法权益。
并列行动分别核对
-/
def check_b9e8f28ef4ae_17 : Rule :=
  ⟨"古茶树利用应当", "尊重古茶树所有者的意愿", "", "维护古茶树所有者和经营者的合法权益", .must⟩
theorem rule_b9e8f28ef4ae_17 (e : Evidence) :
    review check_b9e8f28ef4ae_17 e = .met ↔ complete check_b9e8f28ef4ae_17 e :=
  met_iff check_b9e8f28ef4ae_17 e
example : tests check_b9e8f28ef4ae_17 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
