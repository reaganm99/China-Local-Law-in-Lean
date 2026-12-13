import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文节选
第八十四条（节选）　市人民政府根据实际需要，可以根据本条例制定城市管理具体管理办法。
可选行为记录
-/
def check_b173d151d448_84 : Rule :=
  ⟨"市人民政府根据实际需要，", "根据本条例制定城市管理具体管理办法", .ordinary⟩
theorem rule_b173d151d448_84 (e : Evidence) :
    (review check_b173d151d448_84 e = success check_b173d151d448_84.mode ↔
      e.scope check_b173d151d448_84.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b173d151d448_84 e = .yes ∧ e.actionRecord check_b173d151d448_84.action = .yes) ∧
    (review check_b173d151d448_84 e = .unused ↔
      e.scope check_b173d151d448_84.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b173d151d448_84 e, unused_iff check_b173d151d448_84 e⟩
example : tests check_b173d151d448_84 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
