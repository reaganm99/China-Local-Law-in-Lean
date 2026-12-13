import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《海东市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864d83b4040738
原文节选
第三十条（节选）　在管廊安全保护区与既有管线保护区重叠区域内需要施工作业的，应当相互避让，
条件与行为同案核对
-/
def check_b49acdd4bc7e_30 : Rule :=
  ⟨"在管廊安全保护区与既有管线保护区重叠区域内需要施工作业", .condition, .duty, "相互避让"⟩
theorem rule_b49acdd4bc7e_30 (e : Evidence) :
    review check_b49acdd4bc7e_30 e = present check_b49acdd4bc7e_30.mode ↔ matched check_b49acdd4bc7e_30 e :=
  present_iff check_b49acdd4bc7e_30 e
example : tests check_b49acdd4bc7e_30 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
