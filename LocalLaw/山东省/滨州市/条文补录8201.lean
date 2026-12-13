import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《滨州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
原文节选
第九条（节选）　通过积水路段时，应当减速慢行，
参照事件与行动次序核对
-/
def check_381d90849260_9 : Rule :=
  ⟨"通过积水路段", .during, .duty, "减速慢行"⟩
theorem rule_381d90849260_9 (e : Evidence) :
    review check_381d90849260_9 e = present check_381d90849260_9.mode ↔ matched check_381d90849260_9 e :=
  present_iff check_381d90849260_9 e
example : tests check_381d90849260_9 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

end LocalLaw.Supplement
