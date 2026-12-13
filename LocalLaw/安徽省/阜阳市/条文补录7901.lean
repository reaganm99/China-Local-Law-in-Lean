import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《阜阳市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9610d28bf
原文节选
第二十八条（节选）　市人民代表大会及其常务委员会制定的法规有以下情况之一的，市人民政府、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及县（市、区）人民代表大会常务委员会可以向市人民代表大会常务委员会书面提出解释法规的要求：（一）法规的规定需要进一步明确具体含义的；（二）法规实施后出现新的情况，需要明确适用法规依据的。
择一事由和适用性核对
-/
def check_e41234da860d_28 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的法规有以下情况之一的，市人民政府、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及县（市、区）人民代表大会常务委员会可以向市人民代表大会常务委员会书面提出解释法规的要求：", .trigger, "法规的规定需要进一步明确具体含义的", "法规实施后出现新的情况，需要明确适用法规依据的", []⟩
theorem rule_e41234da860d_28 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_e41234da860d_28 s xs = hit check_e41234da860d_28.mode ↔
      s = .yes ∧ xs.length = count check_e41234da860d_28 ∧ witness check_e41234da860d_28.mode ∈ xs :=
  hit_iff check_e41234da860d_28 s xs
example : tests check_e41234da860d_28 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《阜阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551b85e2e61
原文节选
第三十三条（节选）　任何单位和个人应当保持公共环境卫生，并遵守下列规定：（一）在公共场所不得随地吐痰、便溺，不得乱扔果皮、烟头、纸屑等废弃物，不得焚烧垃圾、树叶；（二）不得从建筑物和车内向外抛掷废弃物；（三）不得违反规定倾倒污水、垃圾、粪便；（四）不得在街巷和居住区从事屠宰家禽家畜和加工肉类、水产品等影响公共环境卫生的经营活动；（五）法律、法规的其他规定。
逐项履行和适用性核对
-/
def check_9747cfaed074_33 : Rule :=
  ⟨"任何单位和个人应当保持公共环境卫生，并遵守下列规定：", .joint, "在公共场所不得随地吐痰、便溺，不得乱扔果皮、烟头、纸屑等废弃物，不得焚烧垃圾、树叶", "不得从建筑物和车内向外抛掷废弃物", ["不得违反规定倾倒污水、垃圾、粪便",
   "不得在街巷和居住区从事屠宰家禽家畜和加工肉类、水产品等影响公共环境卫生的经营活动",
   "法律、法规的其他规定"]⟩
theorem rule_9747cfaed074_33 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_9747cfaed074_33 s xs = hit check_9747cfaed074_33.mode ↔
      s = .yes ∧ xs.length = count check_9747cfaed074_33 ∧ witness check_9747cfaed074_33.mode ∈ xs :=
  hit_iff check_9747cfaed074_33 s xs
example : tests check_9747cfaed074_33 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《阜阳市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
原文节选
第二十二条（节选）　燃气经营企业向车辆加气时应当遵守下列规定：（一）加气前要求车辆停放稳定并熄火，司乘人员离开车辆；（二）加气前后检查气瓶状况和装置情况。
逐项履行和适用性核对
-/
def check_20b1da958355_22 : Rule :=
  ⟨"燃气经营企业向车辆加气时应当遵守下列规定：", .joint, "加气前要求车辆停放稳定并熄火，司乘人员离开车辆", "加气前后检查气瓶状况和装置情况", []⟩
theorem rule_20b1da958355_22 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_20b1da958355_22 s xs = hit check_20b1da958355_22.mode ↔
      s = .yes ∧ xs.length = count check_20b1da958355_22 ∧ witness check_20b1da958355_22.mode ∈ xs :=
  hit_iff check_20b1da958355_22 s xs
example : tests check_20b1da958355_22 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
