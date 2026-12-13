import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第十一条（节选）　自治州人民代表大会及其常务委员会根据自治州的具体情况和实际需要，在不同宪法、法律、行政法规和自治区地方性法规相抵触的前提下，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规。
可选行为记录
-/
def check_995ca5643240_11 : Rule :=
  ⟨"自治州人民代表大会及其常务委员会根据自治州的具体情况和实际需要，在不同宪法、法律、行政法规和自治区地方性法规相抵触的前提下，", "对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规", .ordinary⟩
theorem rule_995ca5643240_11 (e : Evidence) :
    (review check_995ca5643240_11 e = success check_995ca5643240_11.mode ↔
      e.scope check_995ca5643240_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_995ca5643240_11 e = .yes ∧ e.actionRecord check_995ca5643240_11.action = .yes) ∧
    (review check_995ca5643240_11 e = .unused ↔
      e.scope check_995ca5643240_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_995ca5643240_11 e, unused_iff check_995ca5643240_11 e⟩
example : tests check_995ca5643240_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文节选
第五十一条（节选）　自治州人民代表大会认为必要的时候，可以组织关于特定问题的调查委员会。
可选行为记录
-/
def check_ff1f610a09ca_51 : Rule :=
  ⟨"自治州人民代表大会认为必要的时候，", "组织关于特定问题的调查委员会", .ordinary⟩
theorem rule_ff1f610a09ca_51 (e : Evidence) :
    (review check_ff1f610a09ca_51 e = success check_ff1f610a09ca_51.mode ↔
      e.scope check_ff1f610a09ca_51.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ff1f610a09ca_51 e = .yes ∧ e.actionRecord check_ff1f610a09ca_51.action = .yes) ∧
    (review check_ff1f610a09ca_51 e = .unused ↔
      e.scope check_ff1f610a09ca_51.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ff1f610a09ca_51 e, unused_iff check_ff1f610a09ca_51 e⟩
example : tests check_ff1f610a09ca_51 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文节选
第五十七条（节选）　经会议主持人许可，发言时间可以适当延长。
可选行为记录
-/
def check_ff1f610a09ca_57 : Rule :=
  ⟨"经会议主持人许可，发言时间", "适当延长", .ordinary⟩
theorem rule_ff1f610a09ca_57 (e : Evidence) :
    (review check_ff1f610a09ca_57 e = success check_ff1f610a09ca_57.mode ↔
      e.scope check_ff1f610a09ca_57.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ff1f610a09ca_57 e = .yes ∧ e.actionRecord check_ff1f610a09ca_57.action = .yes) ∧
    (review check_ff1f610a09ca_57 e = .unused ↔
      e.scope check_ff1f610a09ca_57.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ff1f610a09ca_57 e, unused_iff check_ff1f610a09ca_57 e⟩
example : tests check_ff1f610a09ca_57 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
