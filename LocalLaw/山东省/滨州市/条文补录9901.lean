import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第十条（节选）　市人民代表大会及其常务委员会根据本市的具体情况和实际需要，在不同宪法、法律、行政法规和省地方性法规相抵触的前提下，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规。
可选行为记录
-/
def check_de3dc0281809_10 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据本市的具体情况和实际需要，在不同宪法、法律、行政法规和省地方性法规相抵触的前提下，", "对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规", .ordinary⟩
theorem rule_de3dc0281809_10 (e : Evidence) :
    (review check_de3dc0281809_10 e = success check_de3dc0281809_10.mode ↔
      e.scope check_de3dc0281809_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_de3dc0281809_10 e = .yes ∧ e.actionRecord check_de3dc0281809_10.action = .yes) ∧
    (review check_de3dc0281809_10 e = .unused ↔
      e.scope check_de3dc0281809_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_de3dc0281809_10 e, unused_iff check_de3dc0281809_10 e⟩
example : tests check_de3dc0281809_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第十八条（节选）　专业性较强的地方性法规草案，可以吸收相关领域的专家参与起草工作，或者委托有关专家、教学科研单位、社会组织起草。
可选行为记录
-/
def check_de3dc0281809_18 : Rule :=
  ⟨"专业性较强的地方性法规草案，", "吸收相关领域的专家参与起草工作，或者委托有关专家、教学科研单位、社会组织起草", .ordinary⟩
theorem rule_de3dc0281809_18 (e : Evidence) :
    (review check_de3dc0281809_18 e = success check_de3dc0281809_18.mode ↔
      e.scope check_de3dc0281809_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_de3dc0281809_18 e = .yes ∧ e.actionRecord check_de3dc0281809_18.action = .yes) ∧
    (review check_de3dc0281809_18 e = .unused ↔
      e.scope check_de3dc0281809_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_de3dc0281809_18 e, unused_iff check_de3dc0281809_18 e⟩
example : tests check_de3dc0281809_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
