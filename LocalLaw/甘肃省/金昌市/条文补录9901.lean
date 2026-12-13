import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
原文节选
第四条（节选）　市人民代表大会及其常务委员会根据本市的具体情况和实际需要，在不同宪法、法律、行政法规和省级地方性法规相抵触的前提下，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规。
可选行为记录
-/
def check_a7ab5fc4ae73_4 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据本市的具体情况和实际需要，在不同宪法、法律、行政法规和省级地方性法规相抵触的前提下，", "对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规", .ordinary⟩
theorem rule_a7ab5fc4ae73_4 (e : Evidence) :
    (review check_a7ab5fc4ae73_4 e = success check_a7ab5fc4ae73_4.mode ↔
      e.scope check_a7ab5fc4ae73_4.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a7ab5fc4ae73_4 e = .yes ∧ e.actionRecord check_a7ab5fc4ae73_4.action = .yes) ∧
    (review check_a7ab5fc4ae73_4 e = .unused ↔
      e.scope check_a7ab5fc4ae73_4.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a7ab5fc4ae73_4 e, unused_iff check_a7ab5fc4ae73_4 e⟩
example : tests check_a7ab5fc4ae73_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
原文节选
第十三条（节选）　综合性、全局性、基础性的重要地方性法规草案，可以由市人民代表大会有关专门委员会或者常务委员会有关工作机构组织起草。
可选行为记录
-/
def check_a7ab5fc4ae73_13 : Rule :=
  ⟨"综合性、全局性、基础性的重要地方性法规草案，", "由市人民代表大会有关专门委员会或者常务委员会有关工作机构组织起草", .ordinary⟩
theorem rule_a7ab5fc4ae73_13 (e : Evidence) :
    (review check_a7ab5fc4ae73_13 e = success check_a7ab5fc4ae73_13.mode ↔
      e.scope check_a7ab5fc4ae73_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a7ab5fc4ae73_13 e = .yes ∧ e.actionRecord check_a7ab5fc4ae73_13.action = .yes) ∧
    (review check_a7ab5fc4ae73_13 e = .unused ↔
      e.scope check_a7ab5fc4ae73_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a7ab5fc4ae73_13 e, unused_iff check_a7ab5fc4ae73_13 e⟩
example : tests check_a7ab5fc4ae73_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
