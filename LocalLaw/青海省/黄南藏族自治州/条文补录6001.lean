import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《黄南藏族自治州不可降解一次性塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189438497ca3005
原文节选
第九条（节选）　新闻媒体应当开展不可降解一次性塑料制品污染防治的公益宣传，加强舆论引导和监督。
并列行动分别核对
-/
def check_1eb94c265baf_9 : Rule :=
  ⟨"新闻媒体应当", "开展不可降解一次性塑料制品污染防治的公益宣传", "", "加强舆论引导和监督", .must⟩
theorem rule_1eb94c265baf_9 (e : Evidence) :
    review check_1eb94c265baf_9 e = .met ↔ complete check_1eb94c265baf_9 e :=
  met_iff check_1eb94c265baf_9 e
example : tests check_1eb94c265baf_9 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
