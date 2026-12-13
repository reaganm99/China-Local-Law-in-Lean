import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第五十五条（节选）　接受代表辞职的，应当向原选区公告。
条件与行为同案核对
-/
def check_0c99e12c1a6d_55 : Rule :=
  ⟨"接受代表辞职", .condition, .duty, "向原选区公告"⟩
theorem rule_0c99e12c1a6d_55 (e : Evidence) :
    review check_0c99e12c1a6d_55 e = present check_0c99e12c1a6d_55.mode ↔ matched check_0c99e12c1a6d_55 e :=
  present_iff check_0c99e12c1a6d_55 e
example : tests check_0c99e12c1a6d_55 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
