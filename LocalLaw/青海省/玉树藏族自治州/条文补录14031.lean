import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第二十八条（节选）　在场地内堆存的，应当采取密闭式防尘网遮盖、洒水抑尘等防尘措施；
条件与行为同案核对
-/
def check_925c3ed63582_28 : Rule :=
  ⟨"在场地内堆存", .condition, .duty, "采取密闭式防尘网遮盖、洒水抑尘等防尘措施"⟩
theorem rule_925c3ed63582_28 (e : Evidence) :
    review check_925c3ed63582_28 e = present check_925c3ed63582_28.mode ↔ matched check_925c3ed63582_28 e :=
  present_iff check_925c3ed63582_28 e
example : tests check_925c3ed63582_28 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
