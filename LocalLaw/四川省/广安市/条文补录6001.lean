import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《广安市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4dfc631ed5
原文节选
第二十九条（节选）　在城市道路上行驶的机动车辆应当保持外形完好、车身整洁，不得在行驶中污染环境卫生。
同案履行及禁止核对
-/
def check_74345f4028a3_29 : Rule :=
  ⟨"在城市道路上行驶的机动车辆应当", "保持外形完好、车身整洁", "不得", "在行驶中污染环境卫生", .mustNot⟩
theorem rule_74345f4028a3_29 (e : Evidence) :
    review check_74345f4028a3_29 e = .met ↔ complete check_74345f4028a3_29 e :=
  met_iff check_74345f4028a3_29 e
example : tests check_74345f4028a3_29 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
