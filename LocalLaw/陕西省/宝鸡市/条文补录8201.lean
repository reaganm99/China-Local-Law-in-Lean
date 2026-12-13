import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第四十三条（节选）　企业事业单位和其他生产经营者在生产经营活动中产生恶臭气体的，应当科学选址，
条件与行为同案核对
-/
def check_0af3265117b0_43 : Rule :=
  ⟨"企业事业单位和其他生产经营者在生产经营活动中产生恶臭气体", .condition, .duty, "科学选址"⟩
theorem rule_0af3265117b0_43 (e : Evidence) :
    review check_0af3265117b0_43 e = present check_0af3265117b0_43.mode ↔ matched check_0af3265117b0_43 e :=
  present_iff check_0af3265117b0_43 e
example : tests check_0af3265117b0_43 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
