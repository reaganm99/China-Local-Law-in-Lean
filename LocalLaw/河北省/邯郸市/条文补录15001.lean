import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《邯郸市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
原文节选
第二十三条（节选）　有条件的可以同步开展风貌改造，传承地方历史文化记忆。
可选行为记录
-/
def check_6e7ba13f4f1d_23 : Rule :=
  ⟨"有条件的", "同步开展风貌改造，传承地方历史文化记忆", .ordinary⟩
theorem rule_6e7ba13f4f1d_23 (e : Evidence) :
    (review check_6e7ba13f4f1d_23 e = success check_6e7ba13f4f1d_23.mode ↔
      e.scope check_6e7ba13f4f1d_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_6e7ba13f4f1d_23 e = .yes ∧ e.actionRecord check_6e7ba13f4f1d_23.action = .yes) ∧
    (review check_6e7ba13f4f1d_23 e = .unused ↔
      e.scope check_6e7ba13f4f1d_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_6e7ba13f4f1d_23 e, unused_iff check_6e7ba13f4f1d_23 e⟩
example : tests check_6e7ba13f4f1d_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
