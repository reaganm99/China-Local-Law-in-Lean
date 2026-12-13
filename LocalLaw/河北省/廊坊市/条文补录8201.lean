import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《廊坊市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019642c6191b6b16
原文节选
第十三条（节选）　毗邻现有教育设施或者教育设施规划用地新建、改建、扩建建筑物、构筑物及其他设施的，应当符合国家规定的间距、消防、安全和环保等要求，
条件与行为同案核对
-/
def check_e347f538f52d_13 : Rule :=
  ⟨"毗邻现有教育设施或者教育设施规划用地新建、改建、扩建建筑物、构筑物及其他设施", .condition, .duty, "符合国家规定的间距、消防、安全和环保等要求"⟩
theorem rule_e347f538f52d_13 (e : Evidence) :
    review check_e347f538f52d_13 e = present check_e347f538f52d_13.mode ↔ matched check_e347f538f52d_13 e :=
  present_iff check_e347f538f52d_13 e
example : tests check_e347f538f52d_13 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
