import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第五十九条（节选）　市人民代表大会及其常务委员会制定的法规，有以下情况之一的，市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及县（市、区）人民代表大会常务委员会可以向市人民代表大会常务委员会书面提出立法解释要求：（一）法规的规定需要进一步明确具体含义的；（二）法规制定后出现新的情况，需要明确适用依据的。
择一事由和适用性核对
-/
def check_f3155e3327e6_59 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的法规，有以下情况之一的，市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及县（市、区）人民代表大会常务委员会可以向市人民代表大会常务委员会书面提出立法解释要求：", .trigger, "法规的规定需要进一步明确具体含义的", "法规制定后出现新的情况，需要明确适用依据的", []⟩
theorem rule_f3155e3327e6_59 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_f3155e3327e6_59 s xs = hit check_f3155e3327e6_59.mode ↔
      s = .yes ∧ xs.length = count check_f3155e3327e6_59 ∧ witness check_f3155e3327e6_59.mode ∈ xs :=
  hit_iff check_f3155e3327e6_59 s xs
example : tests check_f3155e3327e6_59 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《晋中市平遥牛肉保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb688cad20b70
原文节选
第十二条（节选）　任何单位和个人不得从事下列行为：（一）未取得平遥牛肉地理标志专用标志使用注册登记，在产品、产品包装、装潢或者容器以及产品交易文书上使用平遥牛肉地理标志专用标志或者“平遥牛肉”名称；（二）虽取得平遥牛肉地理标志专用标志使用权，但是产品不符合平遥牛肉国家标准，在产品、产品包装、装潢或者容器以及产品交易文书上使用平遥牛肉地理标志专用标志或者“平遥牛肉”名称；（三）擅自在广告宣传、展览以及其他商业活动中使用与平遥牛肉地理标志专用标志、“平遥牛肉”名称相同或者近似的标识。
逐项禁止与行为发生核对
-/
def check_57375bba726f_12 : Rule :=
  ⟨"任何单位和个人不得从事下列行为：", .ban, "未取得平遥牛肉地理标志专用标志使用注册登记，在产品、产品包装、装潢或者容器以及产品交易文书上使用平遥牛肉地理标志专用标志或者“平遥牛肉”名称", "虽取得平遥牛肉地理标志专用标志使用权，但是产品不符合平遥牛肉国家标准，在产品、产品包装、装潢或者容器以及产品交易文书上使用平遥牛肉地理标志专用标志或者“平遥牛肉”名称", ["擅自在广告宣传、展览以及其他商业活动中使用与平遥牛肉地理标志专用标志、“平遥牛肉”名称相同或者近似的标识"]⟩
theorem rule_57375bba726f_12 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_57375bba726f_12 s xs = hit check_57375bba726f_12.mode ↔
      s = .yes ∧ xs.length = count check_57375bba726f_12 ∧ witness check_57375bba726f_12.mode ∈ xs :=
  hit_iff check_57375bba726f_12 s xs
example : tests check_57375bba726f_12 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《晋中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106735505786c
原文节选
第十三条（节选）　村民应当践行村规民约，树立文明乡风，自觉遵守下列规定：（一）保持房前屋后卫生、整洁；（二）按照规定做好农村污水和生活垃圾的处理；（三）圈养家禽家畜，及时清理粪便；（四）遵守道路安全规定，不在公路上打场晒粮。
逐项履行和适用性核对
-/
def check_57b87593fd10_13 : Rule :=
  ⟨"村民应当践行村规民约，树立文明乡风，自觉遵守下列规定：", .joint, "保持房前屋后卫生、整洁", "按照规定做好农村污水和生活垃圾的处理", ["圈养家禽家畜，及时清理粪便",
   "遵守道路安全规定，不在公路上打场晒粮"]⟩
theorem rule_57b87593fd10_13 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_57b87593fd10_13 s xs = hit check_57b87593fd10_13.mode ↔
      s = .yes ∧ xs.length = count check_57b87593fd10_13 ∧ witness check_57b87593fd10_13.mode ∈ xs :=
  hit_iff check_57b87593fd10_13 s xs
example : tests check_57b87593fd10_13 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
