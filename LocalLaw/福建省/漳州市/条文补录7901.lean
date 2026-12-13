import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第五十一条（节选）　法规有以下情形之一的，由常务委员会解释：（一）法规的规定需要进一步明确具体含义的；（二）法规制定后出现新的情况，需要明确适用法规依据的。
择一事由和适用性核对
-/
def check_a97c2fdcdf8b_51 : Rule :=
  ⟨"法规有以下情形之一的，由常务委员会解释：", .trigger, "法规的规定需要进一步明确具体含义的", "法规制定后出现新的情况，需要明确适用法规依据的", []⟩
theorem rule_a97c2fdcdf8b_51 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_a97c2fdcdf8b_51 s xs = hit check_a97c2fdcdf8b_51.mode ↔
      s = .yes ∧ xs.length = count check_a97c2fdcdf8b_51 ∧ witness check_a97c2fdcdf8b_51.mode ∈ xs :=
  hit_iff check_a97c2fdcdf8b_51 s xs
example : tests check_a97c2fdcdf8b_51 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《漳州市城市文明养犬若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a057984c0ba2
原文节选
第九条（节选）　养犬人应当依法养犬、文明养犬，尊重社会公德，遵守下列行为规范：（一）不得放任犬吠干扰他人正常生活或者放任犬只恐吓、伤害他人；（二）不得在公共楼道、绿地等住宅公共区域饲养犬只；（三）携犬外出时使用犬绳（链）牵领，犬绳（链）长度不超过一点五米，主动避让他人，并即时清理犬只排泄物；（四）携犬乘坐电梯或者上下楼梯时，采取为犬只佩戴嘴（头）套、怀抱犬只或者将犬只装入犬笼、犬袋等安全措施，并避开高峰时间；（五）携犬乘坐出租汽车的，征得驾驶员和同车乘客同意；（六）不得虐待、遗弃犬只；（七）及时将死亡犬只送交动物无害化处理场所处理；（八）法律法规规定的其他行为规范。
逐项履行和适用性核对
-/
def check_f3eb0da1cca9_9 : Rule :=
  ⟨"养犬人应当依法养犬、文明养犬，尊重社会公德，遵守下列行为规范：", .joint, "不得放任犬吠干扰他人正常生活或者放任犬只恐吓、伤害他人", "不得在公共楼道、绿地等住宅公共区域饲养犬只", ["携犬外出时使用犬绳（链）牵领，犬绳（链）长度不超过一点五米，主动避让他人，并即时清理犬只排泄物",
   "携犬乘坐电梯或者上下楼梯时，采取为犬只佩戴嘴（头）套、怀抱犬只或者将犬只装入犬笼、犬袋等安全措施，并避开高峰时间",
   "携犬乘坐出租汽车的，征得驾驶员和同车乘客同意",
   "不得虐待、遗弃犬只",
   "及时将死亡犬只送交动物无害化处理场所处理",
   "法律法规规定的其他行为规范"]⟩
theorem rule_f3eb0da1cca9_9 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_f3eb0da1cca9_9 s xs = hit check_f3eb0da1cca9_9.mode ↔
      s = .yes ∧ xs.length = count check_f3eb0da1cca9_9 ∧ witness check_f3eb0da1cca9_9.mode ∈ xs :=
  hit_iff check_f3eb0da1cca9_9 s xs
example : tests check_f3eb0da1cca9_9 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《漳州市市容和环境卫生“门前三包”责任区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047cc0266020b
原文节选
第十条（节选）　本市市容和环境卫生“门前三包”责任人应当保持责任区内环境卫生整洁，履行下列责任要求：（一）生活垃圾袋装，定时定点投放；（二）不得随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾。
逐项履行和适用性核对
-/
def check_9f76b7a09ac8_10 : Rule :=
  ⟨"本市市容和环境卫生“门前三包”责任人应当保持责任区内环境卫生整洁，履行下列责任要求：", .joint, "生活垃圾袋装，定时定点投放", "不得随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾", []⟩
theorem rule_9f76b7a09ac8_10 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_9f76b7a09ac8_10 s xs = hit check_9f76b7a09ac8_10.mode ↔
      s = .yes ∧ xs.length = count check_9f76b7a09ac8_10 ∧ witness check_9f76b7a09ac8_10.mode ∈ xs :=
  hit_iff check_9f76b7a09ac8_10 s xs
example : tests check_9f76b7a09ac8_10 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《漳州市市容和环境卫生“门前三包”责任区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047cc0266020b
原文节选
第十一条（节选）　本市市容和环境卫生“门前三包”责任人应当保持责任区内绿化亮化完好，履行下列责任要求：（一）不得违反规定占用绿地、损毁苗木、采摘花果；（二）不得借助树木架线、拴系物品；（三）设置或者使用管理的夜景灯光和广告招牌亮化设施无缺损、断亮现象。
逐项履行和适用性核对
-/
def check_9f76b7a09ac8_11 : Rule :=
  ⟨"本市市容和环境卫生“门前三包”责任人应当保持责任区内绿化亮化完好，履行下列责任要求：", .joint, "不得违反规定占用绿地、损毁苗木、采摘花果", "不得借助树木架线、拴系物品", ["设置或者使用管理的夜景灯光和广告招牌亮化设施无缺损、断亮现象"]⟩
theorem rule_9f76b7a09ac8_11 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_9f76b7a09ac8_11 s xs = hit check_9f76b7a09ac8_11.mode ↔
      s = .yes ∧ xs.length = count check_9f76b7a09ac8_11 ∧ witness check_9f76b7a09ac8_11.mode ∈ xs :=
  hit_iff check_9f76b7a09ac8_11 s xs
example : tests check_9f76b7a09ac8_11 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
