import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《崇左市旅游民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2c1db852209
原文节选
第十七条（节选）　旅游民宿选址应当符合国土空间规划等相关规划要求，并避开自然灾害易发区等高风险区域。
同案两步履行核对
-/
def check_9d97705d184e_17 : Rule :=
  ⟨"旅游民宿选址应当", "符合国土空间规划等相关规划要求", "并", "避开自然灾害易发区等高风险区域", .must⟩
theorem rule_9d97705d184e_17 (e : Evidence) :
    review check_9d97705d184e_17 e = .met ↔ complete check_9d97705d184e_17 e :=
  met_iff check_9d97705d184e_17 e
example : tests check_9d97705d184e_17 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
