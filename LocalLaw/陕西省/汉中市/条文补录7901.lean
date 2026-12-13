import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《汉中市青木川历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4c022d64f57
原文节选
第十二条（节选）　在青木川名镇核心区保护范围内，禁止下列活动：（一）本条例第十一条所列的行为；（二）新建、扩建活动建筑物、构筑物或者其他设施。
逐项禁止与行为发生核对
-/
def check_eba5f5834ae0_12 : Rule :=
  ⟨"在青木川名镇核心区保护范围内，禁止下列活动：", .ban, "本条例第十一条所列的行为", "新建、扩建活动建筑物、构筑物或者其他设施", []⟩
theorem rule_eba5f5834ae0_12 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_eba5f5834ae0_12 s xs = hit check_eba5f5834ae0_12.mode ↔
      s = .yes ∧ xs.length = count check_eba5f5834ae0_12 ∧ witness check_eba5f5834ae0_12.mode ∈ xs :=
  hit_iff check_eba5f5834ae0_12 s xs
example : tests check_eba5f5834ae0_12 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

end LocalLaw.Supplement
