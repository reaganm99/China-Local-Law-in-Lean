import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《石家庄市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c
原文节选
第二十八条（节选）　实施产业园区更新改造的，应当提升园区配套服务能力，
条件与行为同案核对
-/
def check_f15c3b689913_28 : Rule :=
  ⟨"实施产业园区更新改造", .condition, .duty, "提升园区配套服务能力"⟩
theorem rule_f15c3b689913_28 (e : Evidence) :
    review check_f15c3b689913_28 e = present check_f15c3b689913_28.mode ↔ matched check_f15c3b689913_28 e :=
  present_iff check_f15c3b689913_28 e
example : tests check_f15c3b689913_28 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《石家庄市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbef5b6597a
原文节选
第三十一条（节选）　毗邻现有教育设施或者教育用地新建、改建、扩建建筑物、构筑物和其他设施的，应当符合国家规定的间距、消防、安全和环保等要求，
条件与行为同案核对
-/
def check_cf6832bcf45d_31 : Rule :=
  ⟨"毗邻现有教育设施或者教育用地新建、改建、扩建建筑物、构筑物和其他设施", .condition, .duty, "符合国家规定的间距、消防、安全和环保等要求"⟩
theorem rule_cf6832bcf45d_31 (e : Evidence) :
    review check_cf6832bcf45d_31 e = present check_cf6832bcf45d_31.mode ↔ matched check_cf6832bcf45d_31 e :=
  present_iff check_cf6832bcf45d_31 e
example : tests check_cf6832bcf45d_31 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
