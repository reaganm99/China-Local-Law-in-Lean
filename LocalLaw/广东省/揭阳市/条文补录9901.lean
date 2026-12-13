import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《揭阳市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd78d39412cd4
原文节选
第十一条（节选）　单独新建的停车场在不改变用地性质、不减少停车泊位的前提下，可以按照规定的比例配建洗车店、便利店等便民设施。
可选行为记录
-/
def check_218ae6f58736_11 : Rule :=
  ⟨"单独新建的停车场在不改变用地性质、不减少停车泊位的前提下，", "按照规定的比例配建洗车店、便利店等便民设施", .ordinary⟩
theorem rule_218ae6f58736_11 (e : Evidence) :
    (review check_218ae6f58736_11 e = success check_218ae6f58736_11.mode ↔
      e.scope check_218ae6f58736_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_218ae6f58736_11 e = .yes ∧ e.actionRecord check_218ae6f58736_11.action = .yes) ∧
    (review check_218ae6f58736_11 e = .unused ↔
      e.scope check_218ae6f58736_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_218ae6f58736_11 e, unused_iff check_218ae6f58736_11 e⟩
example : tests check_218ae6f58736_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
