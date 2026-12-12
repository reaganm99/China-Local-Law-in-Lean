import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《莆田市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05583652f349e
原文节选
第二十五条（节选）　污水应当统一收集、集中处理，实行雨污分流。
并列行动分别核对
-/
def check_eed03bb2e2ef_25 : Rule :=
  ⟨"污水应当", "统一收集、集中处理", "", "实行雨污分流", .must⟩
theorem rule_eed03bb2e2ef_25 (e : Evidence) :
    review check_eed03bb2e2ef_25 e = .met ↔ complete check_eed03bb2e2ef_25 e :=
  met_iff check_eed03bb2e2ef_25 e
example : tests check_eed03bb2e2ef_25 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《莆田市湄洲岛保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73d9948907e4
原文节选
第二十二条（节选）　湄洲岛管委会应当规划建设公墓或者骨灰楼堂，不得向岛外非湄洲岛籍贯的人员提供墓位。
同案履行及禁止核对
-/
def check_684a47b083b5_22 : Rule :=
  ⟨"湄洲岛管委会应当", "规划建设公墓或者骨灰楼堂", "不得", "向岛外非湄洲岛籍贯的人员提供墓位", .mustNot⟩
theorem rule_684a47b083b5_22 (e : Evidence) :
    review check_684a47b083b5_22 e = .met ↔ complete check_684a47b083b5_22 e :=
  met_iff check_684a47b083b5_22 e
example : tests check_684a47b083b5_22 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
