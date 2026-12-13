import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《昌吉回族自治州地下水保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9261538ae
原文节选
第十七条（节选）　计量设施应当保持正常运行，禁止实施下列行为：（一）私自拆卸、破坏计量设施或者造成远程传输不正常的；（二）绕过计量设施取水，导致计量设施运行不正常的；（三）在计量设施前端私设旁管取水，导致计量设施运行不合格的；（四）导致计量设施不能正常运行的其他行为。
逐项禁止与行为发生核对
-/
def check_775e4a0c3ed5_17 : Rule :=
  ⟨"计量设施应当保持正常运行，禁止实施下列行为：", .ban, "私自拆卸、破坏计量设施或者造成远程传输不正常的", "绕过计量设施取水，导致计量设施运行不正常的", ["在计量设施前端私设旁管取水，导致计量设施运行不合格的",
   "导致计量设施不能正常运行的其他行为"]⟩
theorem rule_775e4a0c3ed5_17 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_775e4a0c3ed5_17 s xs = hit check_775e4a0c3ed5_17.mode ↔
      s = .yes ∧ xs.length = count check_775e4a0c3ed5_17 ∧ witness check_775e4a0c3ed5_17.mode ∈ xs :=
  hit_iff check_775e4a0c3ed5_17 s xs
example : tests check_775e4a0c3ed5_17 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

end LocalLaw.Supplement
