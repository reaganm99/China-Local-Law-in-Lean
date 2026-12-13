import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第二十二条（节选）　提请市人民代表大会及其常务委员会审议法规案，应当同时提交以下材料：（一）法规草案文本及说明，修改法规的还应当提交修改前后对照文本，法规草案的说明应当包括制定或者修改法规的必要性、可行性和主要内容，以及起草过程中对重大分歧意见的协调处理情况；（二）立法指引；（三）法规草案征求有关方面意见的书面反馈材料；（四）立法依据等相关立法参阅材料。
逐项履行和适用性核对
-/
def check_a34a827487c2_22 : Rule :=
  ⟨"提请市人民代表大会及其常务委员会审议法规案，应当同时提交以下材料：", .joint, "法规草案文本及说明，修改法规的还应当提交修改前后对照文本，法规草案的说明应当包括制定或者修改法规的必要性、可行性和主要内容，以及起草过程中对重大分歧意见的协调处理情况", "立法指引", ["法规草案征求有关方面意见的书面反馈材料",
   "立法依据等相关立法参阅材料"]⟩
theorem rule_a34a827487c2_22 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_a34a827487c2_22 s xs = hit check_a34a827487c2_22.mode ↔
      s = .yes ∧ xs.length = count check_a34a827487c2_22 ∧ witness check_a34a827487c2_22.mode ∈ xs :=
  hit_iff check_a34a827487c2_22 s xs
example : tests check_a34a827487c2_22 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
