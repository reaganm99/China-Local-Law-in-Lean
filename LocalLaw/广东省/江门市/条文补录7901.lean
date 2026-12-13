import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《江门市门楼号牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533bb9feb7c80
原文节选
第二十三条（节选）　任何单位和个人不得有下列破坏门楼号牌管理秩序的行为：（一）自行编号、更改门楼牌编号；（二）擅自制作、拆除、移动门楼牌；（三）阻止在规定位置安装门楼牌；（四）利用虚假材料骗领门楼牌；（五）故意遮挡、覆盖或者污损门楼牌；（六）其他人为损坏门楼牌的行为。
逐项禁止与行为发生核对
-/
def check_27c11633c76a_23 : Rule :=
  ⟨"任何单位和个人不得有下列破坏门楼号牌管理秩序的行为：", .ban, "自行编号、更改门楼牌编号", "擅自制作、拆除、移动门楼牌", ["阻止在规定位置安装门楼牌",
   "利用虚假材料骗领门楼牌",
   "故意遮挡、覆盖或者污损门楼牌",
   "其他人为损坏门楼牌的行为"]⟩
theorem rule_27c11633c76a_23 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_27c11633c76a_23 s xs = hit check_27c11633c76a_23.mode ↔
      s = .yes ∧ xs.length = count check_27c11633c76a_23 ∧ witness check_27c11633c76a_23.mode ∈ xs :=
  hit_iff check_27c11633c76a_23 s xs
example : tests check_27c11633c76a_23 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

end LocalLaw.Supplement
