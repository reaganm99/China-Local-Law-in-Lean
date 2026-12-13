import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文节选
第三十五条（节选）　船舶污染物的接收单位接收作业完毕后，应当向船舶出具书面凭证，
参照事件与行动次序核对
-/
def check_0624062ffdf0_35 : Rule :=
  ⟨"船舶污染物的接收单位接收作业完毕", .after, .duty, "向船舶出具书面凭证"⟩
theorem rule_0624062ffdf0_35 (e : Evidence) :
    review check_0624062ffdf0_35 e = present check_0624062ffdf0_35.mode ↔ matched check_0624062ffdf0_35 e :=
  present_iff check_0624062ffdf0_35 e
example : tests check_0624062ffdf0_35 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .wrongOccasion, .fulfilled] := by rfl

end LocalLaw.Supplement
