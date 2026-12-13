import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《南昌市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876abe03498
原文节选
第三十六条（节选）　提出质询案的常务委员会组成人员的过半数对受质询的机关的答复不满意的，可以提出要求，
条件与行为同案核对
-/
def check_07f4f70e32f7_36 : Rule :=
  ⟨"提出质询案的常务委员会组成人员的过半数对受质询的机关的答复不满意", .condition, .option, "提出要求"⟩
theorem rule_07f4f70e32f7_36 (e : Evidence) :
    review check_07f4f70e32f7_36 e = present check_07f4f70e32f7_36.mode ↔ matched check_07f4f70e32f7_36 e :=
  present_iff check_07f4f70e32f7_36 e
example : tests check_07f4f70e32f7_36 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
