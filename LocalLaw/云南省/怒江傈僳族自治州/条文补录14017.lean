import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《怒江傈僳族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11
原文节选
第十条（节选）　进行非物质文化遗产调查，应当征得调查对象的同意，尊重其风俗习惯，并不得有下列行为：（一）非法占有或者损毁相关实物和资料；（二）歪曲或者滥用调查成果；（三）其他损害调查对象合法权益的行为。
逐项禁止与行为发生核对
-/
def check_008e04bcb31b_10 : Rule :=
  ⟨"进行非物质文化遗产调查，应当征得调查对象的同意，尊重其风俗习惯，并不得有下列行为：", .ban, "非法占有或者损毁相关实物和资料", "歪曲或者滥用调查成果", ["其他损害调查对象合法权益的行为"]⟩
theorem rule_008e04bcb31b_10 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_008e04bcb31b_10 s xs = hit check_008e04bcb31b_10.mode ↔
      s = .yes ∧ xs.length = count check_008e04bcb31b_10 ∧ witness check_008e04bcb31b_10.mode ∈ xs :=
  hit_iff check_008e04bcb31b_10 s xs
example : tests check_008e04bcb31b_10 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

end LocalLaw.Supplement
