import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第十一条（节选）　市人民代表大会及其常务委员会根据本市的具体情况和实际需要，在不同宪法、法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规相抵触的情况下，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规。
可选行为记录
-/
def check_ff67299ea24b_11 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据本市的具体情况和实际需要，在不同宪法、法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规相抵触的情况下，", "对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规", .ordinary⟩
theorem rule_ff67299ea24b_11 (e : Evidence) :
    (review check_ff67299ea24b_11 e = success check_ff67299ea24b_11.mode ↔
      e.scope check_ff67299ea24b_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ff67299ea24b_11 e = .yes ∧ e.actionRecord check_ff67299ea24b_11.action = .yes) ∧
    (review check_ff67299ea24b_11 e = .unused ↔
      e.scope check_ff67299ea24b_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ff67299ea24b_11 e, unused_iff check_ff67299ea24b_11 e⟩
example : tests check_ff67299ea24b_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
