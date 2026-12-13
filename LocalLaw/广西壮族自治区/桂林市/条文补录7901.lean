import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第五十二条（节选）　地方性法规出现下列情形之一，市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及县级人民代表大会常务委员会可以书面申请要求常务委员会对地方性法规进行解释：（一）地方性法规的规定需要进一步明确具体含义的；（二）地方性法规制定后出现新的情况，需要明确适用依据的。
择一事由和适用性核对
-/
def check_fdd75db03942_52 : Rule :=
  ⟨"地方性法规出现下列情形之一，市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及县级人民代表大会常务委员会可以书面申请要求常务委员会对地方性法规进行解释：", .trigger, "地方性法规的规定需要进一步明确具体含义的", "地方性法规制定后出现新的情况，需要明确适用依据的", []⟩
theorem rule_fdd75db03942_52 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_fdd75db03942_52 s xs = hit check_fdd75db03942_52.mode ↔
      s = .yes ∧ xs.length = count check_fdd75db03942_52 ∧ witness check_fdd75db03942_52.mode ∈ xs :=
  hit_iff check_fdd75db03942_52 s xs
example : tests check_fdd75db03942_52 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement
