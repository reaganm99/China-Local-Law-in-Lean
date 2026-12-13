import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《南京市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288dfc9a4456
原文节选
第十八条（节选）　地下管线发生故障确需紧急抢修的，可以先行抢修，
条件与行为同案核对
-/
def check_bb4c8abab332_18 : Rule :=
  ⟨"地下管线发生故障确需紧急抢修", .condition, .option, "先行抢修"⟩
theorem rule_bb4c8abab332_18 (e : Evidence) :
    review check_bb4c8abab332_18 e = present check_bb4c8abab332_18.mode ↔ matched check_bb4c8abab332_18 e :=
  present_iff check_bb4c8abab332_18 e
example : tests check_bb4c8abab332_18 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
