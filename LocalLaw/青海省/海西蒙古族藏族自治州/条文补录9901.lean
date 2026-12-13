import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《海西蒙古族藏族自治州移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939b1ab17e3280
原文节选
第二十条（节选）　自治州人民政府可以根据本条例，制定具体实施细则。
可选行为记录
-/
def check_23e49bfa13ee_20 : Rule :=
  ⟨"自治州人民政府", "根据本条例，制定具体实施细则", .ordinary⟩
theorem rule_23e49bfa13ee_20 (e : Evidence) :
    (review check_23e49bfa13ee_20 e = success check_23e49bfa13ee_20.mode ↔
      e.scope check_23e49bfa13ee_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_23e49bfa13ee_20 e = .yes ∧ e.actionRecord check_23e49bfa13ee_20.action = .yes) ∧
    (review check_23e49bfa13ee_20 e = .unused ↔
      e.scope check_23e49bfa13ee_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_23e49bfa13ee_20 e, unused_iff check_23e49bfa13ee_20 e⟩
example : tests check_23e49bfa13ee_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
