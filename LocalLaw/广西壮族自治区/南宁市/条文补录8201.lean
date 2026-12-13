import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《南宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b2017499abbff30357
原文节选
第十五条（节选）　已建成但没有配置（建）厨余垃圾处置设施的，应当补充配置（建），
条件与行为同案核对
-/
def check_6a263c1c4962_15 : Rule :=
  ⟨"已建成但没有配置（建）厨余垃圾处置设施", .condition, .duty, "补充配置（建）"⟩
theorem rule_6a263c1c4962_15 (e : Evidence) :
    review check_6a263c1c4962_15 e = present check_6a263c1c4962_15.mode ↔ matched check_6a263c1c4962_15 e :=
  present_iff check_6a263c1c4962_15 e
example : tests check_6a263c1c4962_15 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
