import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《泰安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023f854047d3b
原文节选
第三十五条（节选）　对污染治理达到国家级先进水平的企业可以采取自主减排措施。
可选行为记录
-/
def check_0e8a7e200f7a_35 : Rule :=
  ⟨"对污染治理达到国家级先进水平的企业", "采取自主减排措施", .ordinary⟩
theorem rule_0e8a7e200f7a_35 (e : Evidence) :
    (review check_0e8a7e200f7a_35 e = success check_0e8a7e200f7a_35.mode ↔
      e.scope check_0e8a7e200f7a_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0e8a7e200f7a_35 e = .yes ∧ e.actionRecord check_0e8a7e200f7a_35.action = .yes) ∧
    (review check_0e8a7e200f7a_35 e = .unused ↔
      e.scope check_0e8a7e200f7a_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0e8a7e200f7a_35 e, unused_iff check_0e8a7e200f7a_35 e⟩
example : tests check_0e8a7e200f7a_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
