import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文节选
第二十八条（节选）　湘江沿岸城乡建设活动，应当维护河道自然流向和自然形态，不得改变河道自然流向。
同案履行及禁止核对
-/
def check_1c72648fcff6_28 : Rule :=
  ⟨"湘江沿岸城乡建设活动，应当", "维护河道自然流向和自然形态", "不得", "改变河道自然流向", .mustNot⟩
theorem rule_1c72648fcff6_28 (e : Evidence) :
    review check_1c72648fcff6_28 e = .met ↔ complete check_1c72648fcff6_28 e :=
  met_iff check_1c72648fcff6_28 e
example : tests check_1c72648fcff6_28 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
