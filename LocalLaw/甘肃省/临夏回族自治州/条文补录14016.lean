import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《临夏回族自治州供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f74b7a3624e34
原文节选
第十四条（节选）　热源单位、供热单位应当按照合同约定按时、安全、连续、稳定提供热源和供热，并履行下列职责：（一）指导热用户正确使用供热设施；（二）燃煤供热企业应当按照国家有关规定和供热计划提前储备燃煤；（三）应当提前进行注水、试压、排气、试运行，并告知热用户；（四）建立日常、定期检查制度，配备专业维修人员及维修设备，按照技术规程和质量标准，进行维修、养护。
逐项履行和适用性核对
-/
def check_81004d15fdac_14 : Rule :=
  ⟨"热源单位、供热单位应当按照合同约定按时、安全、连续、稳定提供热源和供热，并履行下列职责：", .joint, "指导热用户正确使用供热设施", "燃煤供热企业应当按照国家有关规定和供热计划提前储备燃煤", ["应当提前进行注水、试压、排气、试运行，并告知热用户",
   "建立日常、定期检查制度，配备专业维修人员及维修设备，按照技术规程和质量标准，进行维修、养护"]⟩
theorem rule_81004d15fdac_14 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_81004d15fdac_14 s xs = hit check_81004d15fdac_14.mode ↔
      s = .yes ∧ xs.length = count check_81004d15fdac_14 ∧ witness check_81004d15fdac_14.mode ∈ xs :=
  hit_iff check_81004d15fdac_14 s xs
example : tests check_81004d15fdac_14 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
