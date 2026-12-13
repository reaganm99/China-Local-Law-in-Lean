import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《蚌埠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d510d01413
原文节选
第二十九条（节选）　市人民代表大会及其常务委员会制定的法规有以下情况之一的，市人民政府、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及县（区）人民代表大会常务委员会可以向市人民代表大会常务委员会书面提出解释法规的要求：（一）需要进一步明确具体含义的；（二）实施后出现新的情况，需要明确适用法规依据的。
择一事由和适用性核对
-/
def check_8ec3d3110e81_29 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的法规有以下情况之一的，市人民政府、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及县（区）人民代表大会常务委员会可以向市人民代表大会常务委员会书面提出解释法规的要求：", .trigger, "需要进一步明确具体含义的", "实施后出现新的情况，需要明确适用法规依据的", []⟩
theorem rule_8ec3d3110e81_29 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_8ec3d3110e81_29 s xs = hit check_8ec3d3110e81_29.mode ↔
      s = .yes ∧ xs.length = count check_8ec3d3110e81_29 ∧ witness check_8ec3d3110e81_29.mode ∈ xs :=
  hit_iff check_8ec3d3110e81_29 s xs
example : tests check_8ec3d3110e81_29 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《蚌埠市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b8481307152d7
原文节选
第八条（节选）　任何单位和个人不得实施下列影响电动自行车质量和道路交通安全的行为：（一）拼装电动自行车；（二）加装、改装或者更换电动机、蓄电池等动力装置，导致电动自行车不符合强制性国家标准；（三）拆除或者改换限速装置，导致最高时速超过强制性国家标准；（四）改变电动自行车铭牌、电动机编码、整车编码等；（五）违反规定加装车篷、雨棚、车厢等装置，影响交通安全。
逐项禁止与行为发生核对
-/
def check_e43c8de0c809_8 : Rule :=
  ⟨"任何单位和个人不得实施下列影响电动自行车质量和道路交通安全的行为：", .ban, "拼装电动自行车", "加装、改装或者更换电动机、蓄电池等动力装置，导致电动自行车不符合强制性国家标准", ["拆除或者改换限速装置，导致最高时速超过强制性国家标准",
   "改变电动自行车铭牌、电动机编码、整车编码等",
   "违反规定加装车篷、雨棚、车厢等装置，影响交通安全"]⟩
theorem rule_e43c8de0c809_8 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_e43c8de0c809_8 s xs = hit check_e43c8de0c809_8.mode ↔
      s = .yes ∧ xs.length = count check_e43c8de0c809_8 ∧ witness check_e43c8de0c809_8.mode ∈ xs :=
  hit_iff check_e43c8de0c809_8 s xs
example : tests check_e43c8de0c809_8 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

end LocalLaw.Supplement
