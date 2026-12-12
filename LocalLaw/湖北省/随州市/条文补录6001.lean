import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《随州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c1db969e70039
原文节选
第十九条（节选）　设置、调整道路停车泊位，应当符合相关规定、技术要求和标准、区域道路停车总量控制要求，不得影响行人、车辆的正常通行。
同案履行及禁止核对
-/
def check_daadd49ada24_19 : Rule :=
  ⟨"设置、调整道路停车泊位，应当", "符合相关规定、技术要求和标准、区域道路停车总量控制要求", "不得", "影响行人、车辆的正常通行", .mustNot⟩
theorem rule_daadd49ada24_19 (e : Evidence) :
    review check_daadd49ada24_19 e = .met ↔ complete check_daadd49ada24_19 e :=
  met_iff check_daadd49ada24_19 e
example : tests check_daadd49ada24_19 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
