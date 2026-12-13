import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第三十条（节选）　在建（构）筑物及其附属设施上设置招牌、路名牌、指路牌、门牌及交通标志牌等标识的，应当设置在适当的地点及位置，
条件与行为同案核对
-/
def check_5fbb5c80a713_30 : Rule :=
  ⟨"在建（构）筑物及其附属设施上设置招牌、路名牌、指路牌、门牌及交通标志牌等标识", .condition, .duty, "设置在适当的地点及位置"⟩
theorem rule_5fbb5c80a713_30 (e : Evidence) :
    review check_5fbb5c80a713_30 e = present check_5fbb5c80a713_30.mode ↔ matched check_5fbb5c80a713_30 e :=
  present_iff check_5fbb5c80a713_30 e
example : tests check_5fbb5c80a713_30 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
