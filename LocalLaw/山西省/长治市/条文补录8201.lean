import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《长治市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd4f4e00a1541
原文节选
第二十四条（节选）　毗邻现有中小学校、幼儿园或者中小学校、幼儿园预留用地新建、改建、扩建建筑物、构筑物和其他设施的，应当符合国家规定的间距、消防、安全和环保等要求，
条件与行为同案核对
-/
def check_0262f14c67f1_24 : Rule :=
  ⟨"毗邻现有中小学校、幼儿园或者中小学校、幼儿园预留用地新建、改建、扩建建筑物、构筑物和其他设施", .condition, .duty, "符合国家规定的间距、消防、安全和环保等要求"⟩
theorem rule_0262f14c67f1_24 (e : Evidence) :
    review check_0262f14c67f1_24 e = present check_0262f14c67f1_24.mode ↔ matched check_0262f14c67f1_24 e :=
  present_iff check_0262f14c67f1_24 e
example : tests check_0262f14c67f1_24 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
