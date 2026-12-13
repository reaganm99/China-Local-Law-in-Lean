import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《长治市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd4f4e00a1541
原文节选
第二十六条（节选）　中小学校、幼儿园周边应当有良好的交通条件，保障学生、幼儿安全通行，并符合下列规定：（一）新建的中小学校、幼儿园主校门应当避开城市快速路和主干道；（二）校园门口应当设置隔离栏、隔离墩或者升降柱等防冲撞设施；（三）规划建设中小学校、幼儿园，应当结合设计方案预留家长接送区和临时停车区；（四）校园门口两侧五十至二百米道路上应当设置限速和警示标志，门前道路应当设置人行横道；（五）校园校门与道路红线之间应当设置不小于二百平方米的交通集散场地；（六）中小学校、幼儿园门前和周边道路具备建设条件的，应当按照规定设置人行天桥或者地下通道。
逐项履行和适用性核对
-/
def check_0262f14c67f1_26 : Rule :=
  ⟨"中小学校、幼儿园周边应当有良好的交通条件，保障学生、幼儿安全通行，并符合下列规定：", .joint, "新建的中小学校、幼儿园主校门应当避开城市快速路和主干道", "校园门口应当设置隔离栏、隔离墩或者升降柱等防冲撞设施", ["规划建设中小学校、幼儿园，应当结合设计方案预留家长接送区和临时停车区",
   "校园门口两侧五十至二百米道路上应当设置限速和警示标志，门前道路应当设置人行横道",
   "校园校门与道路红线之间应当设置不小于二百平方米的交通集散场地",
   "中小学校、幼儿园门前和周边道路具备建设条件的，应当按照规定设置人行天桥或者地下通道"]⟩
theorem rule_0262f14c67f1_26 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_0262f14c67f1_26 s xs = hit check_0262f14c67f1_26.mode ↔
      s = .yes ∧ xs.length = count check_0262f14c67f1_26 ∧ witness check_0262f14c67f1_26.mode ∈ xs :=
  hit_iff check_0262f14c67f1_26 s xs
example : tests check_0262f14c67f1_26 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
