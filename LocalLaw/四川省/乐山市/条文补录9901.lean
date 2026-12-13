import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《峨眉山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c
原文节选
第十七条（节选）　根据保护古树名木的实际需要，可以在古树名木相对集中的区域划出一定的范围作为古树名木保护区，严格控制各类建设活动。
可选行为记录
-/
def check_6ddf28d3f5e0_17 : Rule :=
  ⟨"根据保护古树名木的实际需要，", "在古树名木相对集中的区域划出一定的范围作为古树名木保护区，严格控制各类建设活动", .ordinary⟩
theorem rule_6ddf28d3f5e0_17 (e : Evidence) :
    (review check_6ddf28d3f5e0_17 e = success check_6ddf28d3f5e0_17.mode ↔
      e.scope check_6ddf28d3f5e0_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_6ddf28d3f5e0_17 e = .yes ∧ e.actionRecord check_6ddf28d3f5e0_17.action = .yes) ∧
    (review check_6ddf28d3f5e0_17 e = .unused ↔
      e.scope check_6ddf28d3f5e0_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_6ddf28d3f5e0_17 e, unused_iff check_6ddf28d3f5e0_17 e⟩
example : tests check_6ddf28d3f5e0_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
