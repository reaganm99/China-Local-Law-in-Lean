import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《广东省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f8502a3c2a
原文节选
第三十六条（节选）　退役费用应当用于设施和场所退役后的维护和监测等工作，不得挪作他用。
同案履行及禁止核对
-/
def check_1a1749b365d1_36 : Rule :=
  ⟨"退役费用应当", "用于设施和场所退役后的维护和监测等工作", "不得", "挪作他用", .mustNot⟩
theorem rule_1a1749b365d1_36 (e : Evidence) :
    review check_1a1749b365d1_36 e = .met ↔ complete check_1a1749b365d1_36 e :=
  met_iff check_1a1749b365d1_36 e
example : tests check_1a1749b365d1_36 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
