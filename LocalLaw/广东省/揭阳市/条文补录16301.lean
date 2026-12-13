import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《揭阳市重点流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016931e24d3c0a91
原文节选
第五条（节选）　在重点流域水环境保护工作中，县级以上人民政府生态环境主管部门履行下列职责：（一）负责重点流域水环境保护的统一监督管理；（二）制定重点流域水环境保护目标和年度实施计划；
按引导语核对前两项义务
-/
def check_ff3fc6fe5f77_5 : Rule :=
  ⟨"在重点流域水环境保护工作中，县级以上人民政府生态环境主管部门履行下列职责", .must, "负责重点流域水环境保护的统一监督管理", "制定重点流域水环境保护目标和年度实施计划"⟩
theorem rule_ff3fc6fe5f77_5 (e : Evidence) (i : Position) :
    review check_ff3fc6fe5f77_5 e i = .fulfilled ↔
    e.applies check_ff3fc6fe5f77_5 i (words check_ff3fc6fe5f77_5 i) = .yes ∧
    e.fact check_ff3fc6fe5f77_5 i (words check_ff3fc6fe5f77_5 i) = .yes :=
  positive_iff check_ff3fc6fe5f77_5 e i
example : tests check_ff3fc6fe5f77_5 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
