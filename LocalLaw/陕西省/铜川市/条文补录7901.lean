import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第四十三条（节选）　市地方性法规有以下情况之一的，由市人民代表大会常务委员会解释：（一）法规的规定需要进一步明确具体含义的；（二）法规制定后出现新的情况，需要明确适用地方性法规依据的。
择一事由和适用性核对
-/
def check_75f8636c416e_43 : Rule :=
  ⟨"市地方性法规有以下情况之一的，由市人民代表大会常务委员会解释：", .trigger, "法规的规定需要进一步明确具体含义的", "法规制定后出现新的情况，需要明确适用地方性法规依据的", []⟩
theorem rule_75f8636c416e_43 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_75f8636c416e_43 s xs = hit check_75f8636c416e_43.mode ↔
      s = .yes ∧ xs.length = count check_75f8636c416e_43 ∧ witness check_75f8636c416e_43.mode ∈ xs :=
  hit_iff check_75f8636c416e_43 s xs
example : tests check_75f8636c416e_43 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《铜川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176095bb87d3266
原文节选
第十五条（节选）　行人应当遵照交通规则通行，并自觉遵守下列规定：（一）不得乱穿马路，不得跨越、倚坐道路隔离设施；（二）遇有车辆让行应当快速、安全通过；（三）不得在人行横道滞留或者浏览手机。
逐项履行和适用性核对
-/
def check_f20c5e627f87_15 : Rule :=
  ⟨"行人应当遵照交通规则通行，并自觉遵守下列规定：", .joint, "不得乱穿马路，不得跨越、倚坐道路隔离设施", "遇有车辆让行应当快速、安全通过", ["不得在人行横道滞留或者浏览手机"]⟩
theorem rule_f20c5e627f87_15 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_f20c5e627f87_15 s xs = hit check_f20c5e627f87_15.mode ↔
      s = .yes ∧ xs.length = count check_f20c5e627f87_15 ∧ witness check_f20c5e627f87_15.mode ∈ xs :=
  hit_iff check_f20c5e627f87_15 s xs
example : tests check_f20c5e627f87_15 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
