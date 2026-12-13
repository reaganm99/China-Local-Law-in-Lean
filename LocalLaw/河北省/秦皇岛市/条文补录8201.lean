import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文节选
第十七条（节选）　城市主次干道两侧建（构）筑物前需要设置分界设施的，应当选用通透、美观、安全的栅栏、绿篱、花坛、草坪等，
条件与行为同案核对
-/
def check_8187ee855d7d_17 : Rule :=
  ⟨"城市主次干道两侧建（构）筑物前需要设置分界设施", .condition, .duty, "选用通透、美观、安全的栅栏、绿篱、花坛、草坪等"⟩
theorem rule_8187ee855d7d_17 (e : Evidence) :
    review check_8187ee855d7d_17 e = present check_8187ee855d7d_17.mode ↔ matched check_8187ee855d7d_17 e :=
  present_iff check_8187ee855d7d_17 e
example : tests check_8187ee855d7d_17 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
