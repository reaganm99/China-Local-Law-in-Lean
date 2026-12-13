import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《抚顺市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6e5f43754
原文节选
第八条（节选）　父母因外出务工或者其他原因不能履行对未成年人监护职责的，应当委托有监护能力的其他成年人代为监护，
条件与行为同案核对
-/
def check_010531181eae_8 : Rule :=
  ⟨"父母因外出务工或者其他原因不能履行对未成年人监护职责", .condition, .duty, "委托有监护能力的其他成年人代为监护"⟩
theorem rule_010531181eae_8 (e : Evidence) :
    review check_010531181eae_8 e = present check_010531181eae_8.mode ↔ matched check_010531181eae_8 e :=
  present_iff check_010531181eae_8 e
example : tests check_010531181eae_8 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
