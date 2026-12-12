import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《嘉兴市全民健身服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881e4f3ff04ff8
原文节选
第二十一条（节选）　全民健身活动的组织者和承办者，应当履行安全保障义务，保障全民健身活动安全。
并列行动分别核对
-/
def check_fa5b38d0eb39_21 : Rule :=
  ⟨"全民健身活动的组织者和承办者，应当", "履行安全保障义务", "", "保障全民健身活动安全", .must⟩
theorem rule_fa5b38d0eb39_21 (e : Evidence) :
    review check_fa5b38d0eb39_21 e = .met ↔ complete check_fa5b38d0eb39_21 e :=
  met_iff check_fa5b38d0eb39_21 e
example : tests check_fa5b38d0eb39_21 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
