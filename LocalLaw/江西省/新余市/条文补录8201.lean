import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《新余市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657accd0e90c89
原文节选
第十三条（节选）　委托有畜禽养殖废弃物综合利用和无害化处理设施及能力的第三方代为处理的，可以不自行建设综合利用和无害化处理设施。
条件与行为同案核对
-/
def check_bbfb52fcf1b7_13 : Rule :=
  ⟨"委托有畜禽养殖废弃物综合利用和无害化处理设施及能力的第三方代为处理", .condition, .option, "不自行建设综合利用和无害化处理设施"⟩
theorem rule_bbfb52fcf1b7_13 (e : Evidence) :
    review check_bbfb52fcf1b7_13 e = present check_bbfb52fcf1b7_13.mode ↔ matched check_bbfb52fcf1b7_13 e :=
  present_iff check_bbfb52fcf1b7_13 e
example : tests check_bbfb52fcf1b7_13 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
