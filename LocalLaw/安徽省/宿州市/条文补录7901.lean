import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《宿州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c25ed6f38
原文节选
第二十六条（节选）　市人民代表大会及其常务委员会制定的法规有以下情况之一的，市人民政府、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及县（区）人民代表大会常务委员会可以向市人民代表大会常务委员会书面提出解释法规的要求：（一）需要进一步明确具体含义的；（二）实施后出现新的情况，需要明确适用法律依据的。
择一事由和适用性核对
-/
def check_a743fc9b5b9e_26 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的法规有以下情况之一的，市人民政府、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及县（区）人民代表大会常务委员会可以向市人民代表大会常务委员会书面提出解释法规的要求：", .trigger, "需要进一步明确具体含义的", "实施后出现新的情况，需要明确适用法律依据的", []⟩
theorem rule_a743fc9b5b9e_26 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_a743fc9b5b9e_26 s xs = hit check_a743fc9b5b9e_26.mode ↔
      s = .yes ∧ xs.length = count check_a743fc9b5b9e_26 ∧ witness check_a743fc9b5b9e_26.mode ∈ xs :=
  hit_iff check_a743fc9b5b9e_26 s xs
example : tests check_a743fc9b5b9e_26 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《宿州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534f8172d51
原文节选
第十八条（节选）　公民应当文明旅游，并自觉遵守下列规定：（一）尊重当地的风俗习惯、文化传统和宗教信仰；（二）爱护文物古迹、景区公共服务设施、花草树木等旅游资源；（三）服从景区管理机构管理；（四）法律、法规的其他规定。
逐项履行和适用性核对
-/
def check_144c768c5c3d_18 : Rule :=
  ⟨"公民应当文明旅游，并自觉遵守下列规定：", .joint, "尊重当地的风俗习惯、文化传统和宗教信仰", "爱护文物古迹、景区公共服务设施、花草树木等旅游资源", ["服从景区管理机构管理",
   "法律、法规的其他规定"]⟩
theorem rule_144c768c5c3d_18 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_144c768c5c3d_18 s xs = hit check_144c768c5c3d_18.mode ↔
      s = .yes ∧ xs.length = count check_144c768c5c3d_18 ∧ witness check_144c768c5c3d_18.mode ∈ xs :=
  hit_iff check_144c768c5c3d_18 s xs
example : tests check_144c768c5c3d_18 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《宿州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534f8172d51
原文节选
第十九条（节选）　经营者应当文明经营，并自觉遵守下列规定：（一）货真价实、明码标价，不掺杂掺假、以假充真、以次充好，不缺斤少两；（二）尊重消费者的知情权和选择权，公平、合理设定交易条件，不虚假促销、不强制交易；（三）维护市场竞争秩序，不诋毁竞争对手，不虚假宣传；（四）保持经营场所环境卫生，不违反规定摆摊设点、占道经营；（五）按照规定设置门店招牌、户外广告牌、显示屏幕、条幅等；（六）餐饮服务业经营者按照规定采取油烟净化措施和排放污水；（七）法律、法规的其他规定。
逐项履行和适用性核对
-/
def check_144c768c5c3d_19 : Rule :=
  ⟨"经营者应当文明经营，并自觉遵守下列规定：", .joint, "货真价实、明码标价，不掺杂掺假、以假充真、以次充好，不缺斤少两", "尊重消费者的知情权和选择权，公平、合理设定交易条件，不虚假促销、不强制交易", ["维护市场竞争秩序，不诋毁竞争对手，不虚假宣传",
   "保持经营场所环境卫生，不违反规定摆摊设点、占道经营",
   "按照规定设置门店招牌、户外广告牌、显示屏幕、条幅等",
   "餐饮服务业经营者按照规定采取油烟净化措施和排放污水",
   "法律、法规的其他规定"]⟩
theorem rule_144c768c5c3d_19 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_144c768c5c3d_19 s xs = hit check_144c768c5c3d_19.mode ↔
      s = .yes ∧ xs.length = count check_144c768c5c3d_19 ∧ witness check_144c768c5c3d_19.mode ∈ xs :=
  hit_iff check_144c768c5c3d_19 s xs
example : tests check_144c768c5c3d_19 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
