import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第六十二条（节选）　法制委员会和有关的专门委员会审议法规案时，认为需要修改或者废止其他法规相关规定的，应当提出处理意见。
条件与行为同案核对
-/
def check_97292c2c5e99_62 : Rule :=
  ⟨"法制委员会和有关的专门委员会审议法规案时，认为需要修改或者废止其他法规相关规定", .condition, .duty, "提出处理意见"⟩
theorem rule_97292c2c5e99_62 (e : Evidence) :
    review check_97292c2c5e99_62 e = present check_97292c2c5e99_62.mode ↔ matched check_97292c2c5e99_62 e :=
  present_iff check_97292c2c5e99_62 e
example : tests check_97292c2c5e99_62 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
