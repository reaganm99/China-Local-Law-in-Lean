import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《吐鲁番市林木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de1547a64fa
原文节选
第四条（节选）　林木管护应当遵循以下原则：（一）依法治林；（二）政府主导、全民共管;（三）谁造林、谁管护、谁受益;（四）属地管理、分级负责。
逐项履行和适用性核对
-/
def check_25ff0a544b86_4 : Rule :=
  ⟨"林木管护应当遵循以下原则：", .joint, "依法治林", "政府主导、全民共管", ["谁造林、谁管护、谁受益",
   "属地管理、分级负责"]⟩
theorem rule_25ff0a544b86_4 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_25ff0a544b86_4 s xs = hit check_25ff0a544b86_4.mode ↔
      s = .yes ∧ xs.length = count check_25ff0a544b86_4 ∧ witness check_25ff0a544b86_4.mode ∈ xs :=
  hit_iff check_25ff0a544b86_4 s xs
example : tests check_25ff0a544b86_4 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
