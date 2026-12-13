import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《呼和浩特市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a60c56d4a
原文节选
第二十五条（节选）　残疾人凭《残疾人证》可以享受以下优惠待遇:（一）免交婚前体检费和结婚登记费；（二）办理免费乘坐市内公交车（不含中巴车）手续；（三）乘坐长途汽车、飞机时，可以优先购票，优先搭乘；（四）就诊时优先挂号、交费、化验、取药。
逐项权利行使核对
-/
def check_b0f34160bb11_25 : Rule :=
  ⟨"残疾人凭《残疾人证》可以享受以下优惠待遇:", .right, "免交婚前体检费和结婚登记费", "办理免费乘坐市内公交车（不含中巴车）手续", ["乘坐长途汽车、飞机时，可以优先购票，优先搭乘",
   "就诊时优先挂号、交费、化验、取药"]⟩
theorem rule_b0f34160bb11_25 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_b0f34160bb11_25 s xs = hit check_b0f34160bb11_25.mode ↔
      s = .yes ∧ xs.length = count check_b0f34160bb11_25 ∧ witness check_b0f34160bb11_25.mode ∈ xs :=
  hit_iff check_b0f34160bb11_25 s xs
example : tests check_b0f34160bb11_25 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .exercised, .notExercised, .exercised, .exercised, .exercised, .pending, .exercised, .notExercised] := by rfl

end LocalLaw.Supplement
