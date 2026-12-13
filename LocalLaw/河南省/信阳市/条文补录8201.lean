import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《信阳市城市道路交通安全设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301680bf7698b003b
原文节选
第二十条（节选）　使用道路停车泊位停放机动车的，不得越线停放，
条件与行为同案核对
-/
def check_946462194ae8_20 : Rule :=
  ⟨"使用道路停车泊位停放机动车", .condition, .ban, "越线停放"⟩
theorem rule_946462194ae8_20 (e : Evidence) :
    review check_946462194ae8_20 e = present check_946462194ae8_20.mode ↔ matched check_946462194ae8_20 e :=
  present_iff check_946462194ae8_20 e
example : tests check_946462194ae8_20 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .clear, .pending, .prohibited, .prohibited,
     .prohibited, .prohibited, .prohibited] := by rfl

end LocalLaw.Supplement
