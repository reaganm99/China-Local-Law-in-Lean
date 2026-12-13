import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第六十条（节选）　地方性法规有以下情况之一的，由市人民代表大会常务委员会解释：（一）地方性法规的规定需要进一步明确具体含义的；（二）地方性法规制定后出现新的情况，需要明确适用法规依据的。
择一事由和适用性核对
-/
def check_7ec78885903d_60 : Rule :=
  ⟨"地方性法规有以下情况之一的，由市人民代表大会常务委员会解释：", .trigger, "地方性法规的规定需要进一步明确具体含义的", "地方性法规制定后出现新的情况，需要明确适用法规依据的", []⟩
theorem rule_7ec78885903d_60 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_7ec78885903d_60 s xs = hit check_7ec78885903d_60.mode ↔
      s = .yes ∧ xs.length = count check_7ec78885903d_60 ∧ witness check_7ec78885903d_60.mode ∈ xs :=
  hit_iff check_7ec78885903d_60 s xs
example : tests check_7ec78885903d_60 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文节选
第二十八条（节选）　符合下列条件之一的，街道办事处（乡镇人民政府）应当会同县（市、区）物业管理行政主管部门组织成立首次业主大会会议筹备组、召开首次业主大会会议：（一）交付的专有部分面积超过建筑物总面积百分之五十的；（二）交付的房屋户数达到总户数百分之五十的；（三）自交付首位业主之日起满二年且已交付户数比例达到百分之三十的。
择一事由和适用性核对
-/
def check_834934156f6d_28 : Rule :=
  ⟨"符合下列条件之一的，街道办事处（乡镇人民政府）应当会同县（市、区）物业管理行政主管部门组织成立首次业主大会会议筹备组、召开首次业主大会会议：", .trigger, "交付的专有部分面积超过建筑物总面积百分之五十的", "交付的房屋户数达到总户数百分之五十的", ["自交付首位业主之日起满二年且已交付户数比例达到百分之三十的"]⟩
theorem rule_834934156f6d_28 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_834934156f6d_28 s xs = hit check_834934156f6d_28.mode ↔
      s = .yes ∧ xs.length = count check_834934156f6d_28 ∧ witness check_834934156f6d_28.mode ∈ xs :=
  hit_iff check_834934156f6d_28 s xs
example : tests check_834934156f6d_28 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement
