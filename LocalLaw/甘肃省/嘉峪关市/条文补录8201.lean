import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《嘉峪关市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0ad80d444c
原文节选
第十三条（节选）　城市新建、改建、扩建的工程建设项目和开发住宅区项目，需要绿化的，应当规划绿化用地，
条件与行为同案核对
-/
def check_8abb29f24d27_13 : Rule :=
  ⟨"城市新建、改建、扩建的工程建设项目和开发住宅区项目，需要绿化", .condition, .duty, "规划绿化用地"⟩
theorem rule_8abb29f24d27_13 (e : Evidence) :
    review check_8abb29f24d27_13 e = present check_8abb29f24d27_13.mode ↔ matched check_8abb29f24d27_13 e :=
  present_iff check_8abb29f24d27_13 e
example : tests check_8abb29f24d27_13 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
