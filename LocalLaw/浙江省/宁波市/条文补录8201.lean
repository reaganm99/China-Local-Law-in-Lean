import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《宁波市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fa0182dc2
原文节选
第二十一条（节选）　对已答复代表正在解决或者列入工作计划、规划逐步解决的，应当继续做好办理工作，
条件与行为同案核对
-/
def check_254a9fbecb2d_21 : Rule :=
  ⟨"对已答复代表正在解决或者列入工作计划、规划逐步解决", .condition, .duty, "继续做好办理工作"⟩
theorem rule_254a9fbecb2d_21 (e : Evidence) :
    review check_254a9fbecb2d_21 e = present check_254a9fbecb2d_21.mode ↔ matched check_254a9fbecb2d_21 e :=
  present_iff check_254a9fbecb2d_21 e
example : tests check_254a9fbecb2d_21 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
