import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《济宁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
原文节选
第十五条（节选）　道路绿化与道路交通设施应当相互协调，不得影响交通安全。
同案履行及禁止核对
-/
def check_ff61b9dc1ac9_15 : Rule :=
  ⟨"道路绿化与道路交通设施应当", "相互协调", "不得", "影响交通安全", .mustNot⟩
theorem rule_ff61b9dc1ac9_15 (e : Evidence) :
    review check_ff61b9dc1ac9_15 e = .met ↔ complete check_ff61b9dc1ac9_15 e :=
  met_iff check_ff61b9dc1ac9_15 e
example : tests check_ff61b9dc1ac9_15 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
