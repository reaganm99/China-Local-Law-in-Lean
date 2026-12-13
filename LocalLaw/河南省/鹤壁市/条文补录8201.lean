import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《鹤壁市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1a4b6d94d2c
原文节选
第十二条（节选）　公益性项目需要开发利用公园地下空间的，应当依法审批，
条件与行为同案核对
-/
def check_5c0c15245c16_12 : Rule :=
  ⟨"公益性项目需要开发利用公园地下空间", .condition, .duty, "依法审批"⟩
theorem rule_5c0c15245c16_12 (e : Evidence) :
    review check_5c0c15245c16_12 e = present check_5c0c15245c16_12.mode ↔ matched check_5c0c15245c16_12 e :=
  present_iff check_5c0c15245c16_12 e
example : tests check_5c0c15245c16_12 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
