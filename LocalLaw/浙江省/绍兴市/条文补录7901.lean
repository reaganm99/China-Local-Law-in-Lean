import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《绍兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0ba561f1b52
原文节选
第二十八条（节选）　居家养老服务中心、养老机构依法享受下列优惠政策:（一）税费和用水、用电、用气、用热等方面的优惠；（二）投保综合保险的保费补助；（三）建设补助和日常运营补贴。
逐项权利行使核对
-/
def check_289913d1a614_28 : Rule :=
  ⟨"居家养老服务中心、养老机构依法享受下列优惠政策:", .right, "税费和用水、用电、用气、用热等方面的优惠", "投保综合保险的保费补助", ["建设补助和日常运营补贴"]⟩
theorem rule_289913d1a614_28 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_289913d1a614_28 s xs = hit check_289913d1a614_28.mode ↔
      s = .yes ∧ xs.length = count check_289913d1a614_28 ∧ witness check_289913d1a614_28.mode ∈ xs :=
  hit_iff check_289913d1a614_28 s xs
example : tests check_289913d1a614_28 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .exercised, .notExercised, .exercised, .exercised, .exercised, .pending, .exercised, .notExercised] := by rfl

end LocalLaw.Supplement
