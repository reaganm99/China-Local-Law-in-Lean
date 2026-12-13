import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《韶关市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692d816bc2265
原文节选
第十七条（节选）　符合下列情形之一的，农村村民可以重新申请宅基地：（一）房屋因自然灾害倒塌或成危房的；（二）住房因国家建设项目征收或政策性搬迁的；（三）退出原有宅基地异地建房的；（四）其他依法可以重新申请宅基地的。
择一事由和适用性核对
-/
def check_3b9c2e28eaf3_17 : Rule :=
  ⟨"符合下列情形之一的，农村村民可以重新申请宅基地：", .trigger, "房屋因自然灾害倒塌或成危房的", "住房因国家建设项目征收或政策性搬迁的", ["退出原有宅基地异地建房的",
   "其他依法可以重新申请宅基地的"]⟩
theorem rule_3b9c2e28eaf3_17 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_3b9c2e28eaf3_17 s xs = hit check_3b9c2e28eaf3_17.mode ↔
      s = .yes ∧ xs.length = count check_3b9c2e28eaf3_17 ∧ witness check_3b9c2e28eaf3_17.mode ∈ xs :=
  hit_iff check_3b9c2e28eaf3_17 s xs
example : tests check_3b9c2e28eaf3_17 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement
