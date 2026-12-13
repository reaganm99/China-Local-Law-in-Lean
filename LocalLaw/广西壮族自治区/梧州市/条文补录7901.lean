import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文节选
第十五条（节选）　向市人民代表大会及其常务委员会提出法规案，应当同时提交以下材料：（一）法规草案文本及说明，修改法规的还应当提交修改前后对照文本，法规草案的说明应当包括制定或者修改法规的必要性、可行性和主要内容，以及起草过程中对重大分歧意见的协调处理情况；（二）立法指引；（三）法规草案征求有关方面意见的书面反馈材料；（四）立法依据等相关立法参阅材料。
逐项履行和适用性核对
-/
def check_611093d40eb6_15 : Rule :=
  ⟨"向市人民代表大会及其常务委员会提出法规案，应当同时提交以下材料：", .joint, "法规草案文本及说明，修改法规的还应当提交修改前后对照文本，法规草案的说明应当包括制定或者修改法规的必要性、可行性和主要内容，以及起草过程中对重大分歧意见的协调处理情况", "立法指引", ["法规草案征求有关方面意见的书面反馈材料",
   "立法依据等相关立法参阅材料"]⟩
theorem rule_611093d40eb6_15 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_611093d40eb6_15 s xs = hit check_611093d40eb6_15.mode ↔
      s = .yes ∧ xs.length = count check_611093d40eb6_15 ∧ witness check_611093d40eb6_15.mode ∈ xs :=
  hit_iff check_611093d40eb6_15 s xs
example : tests check_611093d40eb6_15 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文节选
第五十二条（节选）　地方性法规有以下情况之一的，由常务委员会解释：（一）地方性法规的规定需要进一步明确具体含义；（二）地方性法规制定后出现新的情况，需要明确适用依据的。
择一事由和适用性核对
-/
def check_611093d40eb6_52 : Rule :=
  ⟨"地方性法规有以下情况之一的，由常务委员会解释：", .trigger, "地方性法规的规定需要进一步明确具体含义", "地方性法规制定后出现新的情况，需要明确适用依据的", []⟩
theorem rule_611093d40eb6_52 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_611093d40eb6_52 s xs = hit check_611093d40eb6_52.mode ↔
      s = .yes ∧ xs.length = count check_611093d40eb6_52 ∧ witness check_611093d40eb6_52.mode ∈ xs :=
  hit_iff check_611093d40eb6_52 s xs
example : tests check_611093d40eb6_52 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement
