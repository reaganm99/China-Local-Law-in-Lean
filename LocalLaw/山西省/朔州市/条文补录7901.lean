import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《朔州市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8b6e2971b3e
原文节选
第十九条（节选）　符合下列条件之一的单位，可以承揽农村自建房建筑的设计、施工、监理项目：（一）有资质的建筑设计、施工、监理单位；（二）依法成立的农房建设专业合作社、农房建设公司、农房建设监理公司、建设类劳务公司等；（三）政府购买服务的设计、监理单位。
择一事由和适用性核对
-/
def check_32cec86be6e9_19 : Rule :=
  ⟨"符合下列条件之一的单位，可以承揽农村自建房建筑的设计、施工、监理项目：", .trigger, "有资质的建筑设计、施工、监理单位", "依法成立的农房建设专业合作社、农房建设公司、农房建设监理公司、建设类劳务公司等", ["政府购买服务的设计、监理单位"]⟩
theorem rule_32cec86be6e9_19 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_32cec86be6e9_19 s xs = hit check_32cec86be6e9_19.mode ↔
      s = .yes ∧ xs.length = count check_32cec86be6e9_19 ∧ witness check_32cec86be6e9_19.mode ∈ xs :=
  hit_iff check_32cec86be6e9_19 s xs
example : tests check_32cec86be6e9_19 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement
