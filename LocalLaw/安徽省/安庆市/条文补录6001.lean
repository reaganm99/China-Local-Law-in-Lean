import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《安庆市菱湖风景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a56da7a5c95
原文节选
第六条（节选）　风景区规划应当纳入城市总体规划，并与市国民经济和社会发展规划相协调。
同案两步履行核对
-/
def check_fd76dc0af5b4_6 : Rule :=
  ⟨"风景区规划应当", "纳入城市总体规划", "并", "与市国民经济和社会发展规划相协调", .must⟩
theorem rule_fd76dc0af5b4_6 (e : Evidence) :
    review check_fd76dc0af5b4_6 e = .met ↔ complete check_fd76dc0af5b4_6 e :=
  met_iff check_fd76dc0af5b4_6 e
example : tests check_fd76dc0af5b4_6 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
