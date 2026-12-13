import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文节选
第十八条（节选）　业主大会议事规则可以规定业主有下列情形之一的，不得成为业主委员会委员和候补委员候选人：（一）本人及其近亲属与为本住宅小区提供服务的物业服务人有直接利害关系的；（二）有物业不当使用行为且未改正的；（三）不适宜担任业主委员会委员、候补委员的其他情形。
择一事由和适用性核对
-/
def check_e2d60c21cc54_18 : Rule :=
  ⟨"业主大会议事规则可以规定业主有下列情形之一的，不得成为业主委员会委员和候补委员候选人：", .trigger, "本人及其近亲属与为本住宅小区提供服务的物业服务人有直接利害关系的", "有物业不当使用行为且未改正的", ["不适宜担任业主委员会委员、候补委员的其他情形"]⟩
theorem rule_e2d60c21cc54_18 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_e2d60c21cc54_18 s xs = hit check_e2d60c21cc54_18.mode ↔
      s = .yes ∧ xs.length = count check_e2d60c21cc54_18 ∧ witness check_e2d60c21cc54_18.mode ∈ xs :=
  hit_iff check_e2d60c21cc54_18 s xs
example : tests check_e2d60c21cc54_18 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement
