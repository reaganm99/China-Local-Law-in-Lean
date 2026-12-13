import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第六十七条（节选）　自治区人民代表大会及其常务委员会制定的地方性法规和自治区人民代表大会制定的自治条例、单行条例有以下情况之一的，自治区人民政府、自治区监察委员会、自治区高级人民法院、自治区人民检察院、自治区人民代表大会各专门委员会以及设区的市人民代表大会常务委员会可以书面向自治区人民代表大会常务委员会提出立法解释的要求：（一）地方性法规、自治条例、单行条例的规定需要进一步明确具体含义的；（二）地方性法规、自治条例、单行条例制定后出现新的情况，需要明确适用依据的。
择一事由和适用性核对
-/
def check_0c4bde179be1_67 : Rule :=
  ⟨"自治区人民代表大会及其常务委员会制定的地方性法规和自治区人民代表大会制定的自治条例、单行条例有以下情况之一的，自治区人民政府、自治区监察委员会、自治区高级人民法院、自治区人民检察院、自治区人民代表大会各专门委员会以及设区的市人民代表大会常务委员会可以书面向自治区人民代表大会常务委员会提出立法解释的要求：", .trigger, "地方性法规、自治条例、单行条例的规定需要进一步明确具体含义的", "地方性法规、自治条例、单行条例制定后出现新的情况，需要明确适用依据的", []⟩
theorem rule_0c4bde179be1_67 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_0c4bde179be1_67 s xs = hit check_0c4bde179be1_67.mode ↔
      s = .yes ∧ xs.length = count check_0c4bde179be1_67 ∧ witness check_0c4bde179be1_67.mode ∈ xs :=
  hit_iff check_0c4bde179be1_67 s xs
example : tests check_0c4bde179be1_67 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第七十八条（节选）　提请自治区人民代表大会及其常务委员会审议法规案、自治条例和单行条例案，应当同时提交以下材料：（一）法规草案文本及说明，修改法规的还应当提交修改前后对照文本，法规草案的说明应当包括制定或者修改法规的必要性、可行性和主要内容，以及起草过程中对重大分歧意见的协调处理情况；（二）立法指引；（三）法规草案征求有关方面意见的书面反馈材料；（四）立法依据等相关立法参阅材料。
逐项履行和适用性核对
-/
def check_0c4bde179be1_78 : Rule :=
  ⟨"提请自治区人民代表大会及其常务委员会审议法规案、自治条例和单行条例案，应当同时提交以下材料：", .joint, "法规草案文本及说明，修改法规的还应当提交修改前后对照文本，法规草案的说明应当包括制定或者修改法规的必要性、可行性和主要内容，以及起草过程中对重大分歧意见的协调处理情况", "立法指引", ["法规草案征求有关方面意见的书面反馈材料",
   "立法依据等相关立法参阅材料"]⟩
theorem rule_0c4bde179be1_78 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_0c4bde179be1_78 s xs = hit check_0c4bde179be1_78.mode ↔
      s = .yes ∧ xs.length = count check_0c4bde179be1_78 ∧ witness check_0c4bde179be1_78.mode ∈ xs :=
  hit_iff check_0c4bde179be1_78 s xs
example : tests check_0c4bde179be1_78 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
