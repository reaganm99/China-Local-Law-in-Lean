import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《唐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c109907ee24e9
原文节选
第六条（节选）　乘坐公共交通工具时，应当依次排队、先下后上，
参照事件与行动次序核对
-/
def check_0630051f09c8_6 : Rule :=
  ⟨"乘坐公共交通工具", .during, .duty, "依次排队、先下后上"⟩
theorem rule_0630051f09c8_6 (e : Evidence) :
    review check_0630051f09c8_6 e = present check_0630051f09c8_6.mode ↔ matched check_0630051f09c8_6 e :=
  present_iff check_0630051f09c8_6 e
example : tests check_0630051f09c8_6 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

end LocalLaw.Supplement
