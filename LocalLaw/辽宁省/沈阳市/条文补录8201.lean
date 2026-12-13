import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《沈阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128070b0248cd
原文节选
第三十二条（节选）　排水户需要向城市排水管网接设户管的，应当保持排水设施完好，
条件与行为同案核对
-/
def check_e391dbe112de_32 : Rule :=
  ⟨"排水户需要向城市排水管网接设户管", .condition, .duty, "保持排水设施完好"⟩
theorem rule_e391dbe112de_32 (e : Evidence) :
    review check_e391dbe112de_32 e = present check_e391dbe112de_32.mode ↔ matched check_e391dbe112de_32 e :=
  present_iff check_e391dbe112de_32 e
example : tests check_e391dbe112de_32 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《沈阳市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c58442608cf
原文节选
第十二条（节选）　停车场因客观条件限制无法补建的，应当择地另建或者采取其他措施予以补救，
条件与行为同案核对
-/
def check_2429ea763ce3_12 : Rule :=
  ⟨"停车场因客观条件限制无法补建", .condition, .duty, "择地另建或者采取其他措施予以补救"⟩
theorem rule_2429ea763ce3_12 (e : Evidence) :
    review check_2429ea763ce3_12 e = present check_2429ea763ce3_12.mode ↔ matched check_2429ea763ce3_12 e :=
  present_iff check_2429ea763ce3_12 e
example : tests check_2429ea763ce3_12 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
