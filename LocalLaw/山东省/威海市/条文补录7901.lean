import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第七十条（节选）　地方性法规有以下情况之一的，由市人民代表大会常务委员会解释：（一）地方性法规的规定需要进一步明确具体含义的；（二）地方性法规制定后出现新的情况，需要明确适用地方性法规依据的。
择一事由和适用性核对
-/
def check_8dabf71afec6_70 : Rule :=
  ⟨"地方性法规有以下情况之一的，由市人民代表大会常务委员会解释：", .trigger, "地方性法规的规定需要进一步明确具体含义的", "地方性法规制定后出现新的情况，需要明确适用地方性法规依据的", []⟩
theorem rule_8dabf71afec6_70 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_8dabf71afec6_70 s xs = hit check_8dabf71afec6_70.mode ↔
      s = .yes ∧ xs.length = count check_8dabf71afec6_70 ∧ witness check_8dabf71afec6_70.mode ∈ xs :=
  hit_iff check_8dabf71afec6_70 s xs
example : tests check_8dabf71afec6_70 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《威海市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
原文节选
第十五条（节选）　公民应当文明旅游，自觉遵守下列规定：（一）爱护文物古迹，尊重当地风俗习惯和宗教信仰；（二）不参与有辱国家尊严和民族感情的活动，不违反规定拍照、录像；（三）服从景区引导、管理，不从事危及他人和自身人身财产安全的活动；（四）不在景区建筑物、构筑物、公共设施、树木上攀爬、刻划、涂污；（五）其他文明旅游管理规定和文明行为规范。
逐项履行和适用性核对
-/
def check_7605d4e0e6dc_15 : Rule :=
  ⟨"公民应当文明旅游，自觉遵守下列规定：", .joint, "爱护文物古迹，尊重当地风俗习惯和宗教信仰", "不参与有辱国家尊严和民族感情的活动，不违反规定拍照、录像", ["服从景区引导、管理，不从事危及他人和自身人身财产安全的活动",
   "不在景区建筑物、构筑物、公共设施、树木上攀爬、刻划、涂污",
   "其他文明旅游管理规定和文明行为规范"]⟩
theorem rule_7605d4e0e6dc_15 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_7605d4e0e6dc_15 s xs = hit check_7605d4e0e6dc_15.mode ↔
      s = .yes ∧ xs.length = count check_7605d4e0e6dc_15 ∧ witness check_7605d4e0e6dc_15.mode ∈ xs :=
  hit_iff check_7605d4e0e6dc_15 s xs
example : tests check_7605d4e0e6dc_15 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
