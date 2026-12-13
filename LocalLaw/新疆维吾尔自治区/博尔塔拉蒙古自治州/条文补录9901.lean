import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文节选
第五条（节选）　自治州人民代表大会及其常务委员会根据本地具体情况和实际需要，在不同宪法、法律、行政法规和自治区地方性法规相抵触的情况下，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规。
可选行为记录
-/
def check_1d541eeecafa_5 : Rule :=
  ⟨"自治州人民代表大会及其常务委员会根据本地具体情况和实际需要，在不同宪法、法律、行政法规和自治区地方性法规相抵触的情况下，", "对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规", .ordinary⟩
theorem rule_1d541eeecafa_5 (e : Evidence) :
    (review check_1d541eeecafa_5 e = success check_1d541eeecafa_5.mode ↔
      e.scope check_1d541eeecafa_5.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_1d541eeecafa_5 e = .yes ∧ e.actionRecord check_1d541eeecafa_5.action = .yes) ∧
    (review check_1d541eeecafa_5 e = .unused ↔
      e.scope check_1d541eeecafa_5.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_1d541eeecafa_5 e, unused_iff check_1d541eeecafa_5 e⟩
example : tests check_1d541eeecafa_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
