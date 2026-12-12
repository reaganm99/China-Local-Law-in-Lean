import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《滁州市琅琊山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf25506c6f65
原文节选
第二十六条（节选）　在风景名胜区内从事经营活动的单位和个人，应当在指定地点、区域和规定的经营范围内依法经营、文明经商，不得擅自摆摊设点、扩面经营、店外经营。
同案履行及禁止核对
-/
def check_a247c38206bb_26 : Rule :=
  ⟨"在风景名胜区内从事经营活动的单位和个人，应当", "在指定地点、区域和规定的经营范围内依法经营、文明经商", "不得", "擅自摆摊设点、扩面经营、店外经营", .mustNot⟩
theorem rule_a247c38206bb_26 (e : Evidence) :
    review check_a247c38206bb_26 e = .met ↔ complete check_a247c38206bb_26 e :=
  met_iff check_a247c38206bb_26 e
example : tests check_a247c38206bb_26 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
