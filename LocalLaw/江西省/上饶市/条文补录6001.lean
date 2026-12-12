import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《上饶市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ab540613e7
原文节选
第六条（节选）　已建成的噪声污染防治设施应当保持正常使用，不得擅自拆除、损毁或者闲置。
同案履行及禁止核对
-/
def check_8a2ee72a6d2a_6 : Rule :=
  ⟨"已建成的噪声污染防治设施应当", "保持正常使用", "不得", "擅自拆除、损毁或者闲置", .mustNot⟩
theorem rule_8a2ee72a6d2a_6 (e : Evidence) :
    review check_8a2ee72a6d2a_6 e = .met ↔ complete check_8a2ee72a6d2a_6 e :=
  met_iff check_8a2ee72a6d2a_6 e
example : tests check_8a2ee72a6d2a_6 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
