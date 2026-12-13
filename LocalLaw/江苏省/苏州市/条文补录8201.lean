import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《苏州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9418fd1b3853
原文节选
第三十三条（节选）　发现学生可能存在心理问题的，应当加强关爱、增进交流、合理引导，
条件与行为同案核对
-/
def check_fc0418839e1d_33 : Rule :=
  ⟨"发现学生可能存在心理问题", .condition, .duty, "加强关爱、增进交流、合理引导"⟩
theorem rule_fc0418839e1d_33 (e : Evidence) :
    review check_fc0418839e1d_33 e = present check_fc0418839e1d_33.mode ↔ matched check_fc0418839e1d_33 e :=
  present_iff check_fc0418839e1d_33 e
example : tests check_fc0418839e1d_33 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
