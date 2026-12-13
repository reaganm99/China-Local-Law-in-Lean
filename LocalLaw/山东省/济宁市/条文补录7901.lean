import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《济宁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710
原文节选
第四十三条（节选）　地方性法规有下列情况之一的，由常务委员会解释：（一）地方性法规的规定需要进一步明确具体含义的；（二）地方性法规制定后出现新的情况，需要明确适用地方性法规依据的。
择一事由和适用性核对
-/
def check_0d01e7fd8e81_43 : Rule :=
  ⟨"地方性法规有下列情况之一的，由常务委员会解释：", .trigger, "地方性法规的规定需要进一步明确具体含义的", "地方性法规制定后出现新的情况，需要明确适用地方性法规依据的", []⟩
theorem rule_0d01e7fd8e81_43 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_0d01e7fd8e81_43 s xs = hit check_0d01e7fd8e81_43.mode ↔
      s = .yes ∧ xs.length = count check_0d01e7fd8e81_43 ∧ witness check_0d01e7fd8e81_43.mode ∈ xs :=
  hit_iff check_0d01e7fd8e81_43 s xs
example : tests check_0d01e7fd8e81_43 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《济宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd75ab47c1996
原文节选
第十二条（节选）　公民应当自觉践行文明旅游行为规范，遵守下列规定：（一）爱护文物古迹，尊重当地风俗习惯、文化传统和宗教信仰，不违反规定拍照、录像；（二）爱护旅游资源，不损坏、攀爬、刻划、涂污景区的景观、建筑物、构筑物、公共设施、花草树木；（三）遵守景区安全规定，不从事危及人身和财产安全的活动；（四）服从景区管理，不扰乱正常旅游秩序；（五）其他文明旅游管理规定和文明行为规范。
逐项履行和适用性核对
-/
def check_cc49fe915bac_12 : Rule :=
  ⟨"公民应当自觉践行文明旅游行为规范，遵守下列规定：", .joint, "爱护文物古迹，尊重当地风俗习惯、文化传统和宗教信仰，不违反规定拍照、录像", "爱护旅游资源，不损坏、攀爬、刻划、涂污景区的景观、建筑物、构筑物、公共设施、花草树木", ["遵守景区安全规定，不从事危及人身和财产安全的活动",
   "服从景区管理，不扰乱正常旅游秩序",
   "其他文明旅游管理规定和文明行为规范"]⟩
theorem rule_cc49fe915bac_12 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_cc49fe915bac_12 s xs = hit check_cc49fe915bac_12.mode ↔
      s = .yes ∧ xs.length = count check_cc49fe915bac_12 ∧ witness check_cc49fe915bac_12.mode ∈ xs :=
  hit_iff check_cc49fe915bac_12 s xs
example : tests check_cc49fe915bac_12 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《济宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd75ab47c1996
原文节选
第十三条（节选）　公民应当自觉践行社区文明行为规范，遵守下列规定：（一）邻里之间和睦相处、团结互助，积极参与楼院、社区组织的公益活动；（二）爱护社区环境，不乱堆杂物，主动清扫楼道卫生；（三）不违法搭建建筑物、构筑物，不私拉乱扯电线，不乱停乱放车辆；（四）装修房屋不干扰他人正常生活、不影响建筑安全；（五）不在公共绿地、楼道、楼顶等社区公共空间堆放物品、饲养动物、私自种植、悬挂私人物品、晾晒衣物等；（六）业主应当遵守管理规约，不擅自占用、挖掘住宅小区公共区域内的道路、场地，不损害业主的共同利益；（七）依法文明养犬；（八）其他社区物业管理规定和文明行为规范。
逐项履行和适用性核对
-/
def check_cc49fe915bac_13 : Rule :=
  ⟨"公民应当自觉践行社区文明行为规范，遵守下列规定：", .joint, "邻里之间和睦相处、团结互助，积极参与楼院、社区组织的公益活动", "爱护社区环境，不乱堆杂物，主动清扫楼道卫生", ["不违法搭建建筑物、构筑物，不私拉乱扯电线，不乱停乱放车辆",
   "装修房屋不干扰他人正常生活、不影响建筑安全",
   "不在公共绿地、楼道、楼顶等社区公共空间堆放物品、饲养动物、私自种植、悬挂私人物品、晾晒衣物等",
   "业主应当遵守管理规约，不擅自占用、挖掘住宅小区公共区域内的道路、场地，不损害业主的共同利益",
   "依法文明养犬",
   "其他社区物业管理规定和文明行为规范"]⟩
theorem rule_cc49fe915bac_13 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_cc49fe915bac_13 s xs = hit check_cc49fe915bac_13.mode ↔
      s = .yes ∧ xs.length = count check_cc49fe915bac_13 ∧ witness check_cc49fe915bac_13.mode ∈ xs :=
  hit_iff check_cc49fe915bac_13 s xs
example : tests check_cc49fe915bac_13 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
