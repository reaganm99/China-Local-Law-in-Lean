import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第十六条（节选）　提请市人民代表大会及其常务委员会审议法规案，应当同时提交以下材料：（一）法规草案文本及说明，修改法规的还应当提交修改前后对照文本，法规草案的说明应当包括制定或者修改法规的必要性、可行性、需要解决的问题、法规的主要内容以及起草过程中对重大分歧意见的协调处理情况；（二）立法指引；（三）法规草案征求有关方面意见的书面反馈材料；（四）立法依据等相关立法参阅资料。
逐项履行和适用性核对
-/
def check_905f717b5231_16 : Rule :=
  ⟨"提请市人民代表大会及其常务委员会审议法规案，应当同时提交以下材料：", .joint, "法规草案文本及说明，修改法规的还应当提交修改前后对照文本，法规草案的说明应当包括制定或者修改法规的必要性、可行性、需要解决的问题、法规的主要内容以及起草过程中对重大分歧意见的协调处理情况", "立法指引", ["法规草案征求有关方面意见的书面反馈材料",
   "立法依据等相关立法参阅资料"]⟩
theorem rule_905f717b5231_16 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_905f717b5231_16 s xs = hit check_905f717b5231_16.mode ↔
      s = .yes ∧ xs.length = count check_905f717b5231_16 ∧ witness check_905f717b5231_16.mode ∈ xs :=
  hit_iff check_905f717b5231_16 s xs
example : tests check_905f717b5231_16 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第五十七条（节选）　市人民代表大会及其常务委员会审议通过的地方性法规实施后有以下情况之一的，由常务委员会解释：（一）法规的规定需要进一步明确具体含义的；（二）法规制定后出现新的情况，需要明确适用依据的。
择一事由和适用性核对
-/
def check_905f717b5231_57 : Rule :=
  ⟨"市人民代表大会及其常务委员会审议通过的地方性法规实施后有以下情况之一的，由常务委员会解释：", .trigger, "法规的规定需要进一步明确具体含义的", "法规制定后出现新的情况，需要明确适用依据的", []⟩
theorem rule_905f717b5231_57 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_905f717b5231_57 s xs = hit check_905f717b5231_57.mode ↔
      s = .yes ∧ xs.length = count check_905f717b5231_57 ∧ witness check_905f717b5231_57.mode ∈ xs :=
  hit_iff check_905f717b5231_57 s xs
example : tests check_905f717b5231_57 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement
