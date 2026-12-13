import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
原文节选
第四十三条（节选）　法规有以下情况之一的，由常务委员会解释：（一）法规的规定需要进一步明确具体含义的；（二）法规制定后出现新的情况，需要明确适用法规依据的。
择一事由和适用性核对
-/
def check_0230585ca992_43 : Rule :=
  ⟨"法规有以下情况之一的，由常务委员会解释：", .trigger, "法规的规定需要进一步明确具体含义的", "法规制定后出现新的情况，需要明确适用法规依据的", []⟩
theorem rule_0230585ca992_43 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_0230585ca992_43 s xs = hit check_0230585ca992_43.mode ↔
      s = .yes ∧ xs.length = count check_0230585ca992_43 ∧ witness check_0230585ca992_43.mode ∈ xs :=
  hit_iff check_0230585ca992_43 s xs
example : tests check_0230585ca992_43 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文节选
第三十一条（节选）　业主委员会委员应当为本物业管理区域的自然人业主或者单位业主授权的自然人代表，并符合下列条件：（一）具有完全民事行为能力；（二）遵纪守法、热心公益事业、责任心强、具有一定组织能力；（三）法律、法规规定的其他条件。
逐项履行和适用性核对
-/
def check_e18d872fbe8c_31 : Rule :=
  ⟨"业主委员会委员应当为本物业管理区域的自然人业主或者单位业主授权的自然人代表，并符合下列条件：", .joint, "具有完全民事行为能力", "遵纪守法、热心公益事业、责任心强、具有一定组织能力", ["法律、法规规定的其他条件"]⟩
theorem rule_e18d872fbe8c_31 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_e18d872fbe8c_31 s xs = hit check_e18d872fbe8c_31.mode ↔
      s = .yes ∧ xs.length = count check_e18d872fbe8c_31 ∧ witness check_e18d872fbe8c_31.mode ∈ xs :=
  hit_iff check_e18d872fbe8c_31 s xs
example : tests check_e18d872fbe8c_31 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
