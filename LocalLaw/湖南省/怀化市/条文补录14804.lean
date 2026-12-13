import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《怀化市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0b20a03e3379b
原文节选
第二十二条（节选）　城乡规划确定的建设用地范围内的裸露土地，暂时不开工建设的，应当进行覆盖，
条件与行为同案核对
-/
def check_0abd37a36a3b_22 : Rule :=
  ⟨"城乡规划确定的建设用地范围内的裸露土地，暂时不开工建设", .condition, .duty, "进行覆盖"⟩
theorem rule_0abd37a36a3b_22 (e : Evidence) :
    review check_0abd37a36a3b_22 e = present check_0abd37a36a3b_22.mode ↔ matched check_0abd37a36a3b_22 e :=
  present_iff check_0abd37a36a3b_22 e
example : tests check_0abd37a36a3b_22 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
