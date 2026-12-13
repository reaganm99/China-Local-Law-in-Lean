import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文节选
第四十九条（节选）　城市管理执法人员在执行职务时，应当宣传法律法规，
参照事件与行动次序核对
-/
def check_48202f8019e7_49 : Rule :=
  ⟨"城市管理执法人员在执行职务", .during, .duty, "宣传法律法规"⟩
theorem rule_48202f8019e7_49 (e : Evidence) :
    review check_48202f8019e7_49 e = present check_48202f8019e7_49.mode ↔ matched check_48202f8019e7_49 e :=
  present_iff check_48202f8019e7_49 e
example : tests check_48202f8019e7_49 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

end LocalLaw.Supplement
