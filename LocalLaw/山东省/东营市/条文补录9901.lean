import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《东营市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceeab7016
原文节选
第八条（节选）　县区人民政府根据养犬管理实际，可以将重点管理区内的农村地区调整为一般管理区，将一般管理区内的乡镇人民政府所在地和人口密集区域调整为重点管理区，并及时向社会公布。
可选行为记录
-/
def check_9ef7b94ca5c5_8 : Rule :=
  ⟨"县区人民政府根据养犬管理实际，", "将重点管理区内的农村地区调整为一般管理区，将一般管理区内的乡镇人民政府所在地和人口密集区域调整为重点管理区，并及时向社会公布", .ordinary⟩
theorem rule_9ef7b94ca5c5_8 (e : Evidence) :
    (review check_9ef7b94ca5c5_8 e = success check_9ef7b94ca5c5_8.mode ↔
      e.scope check_9ef7b94ca5c5_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9ef7b94ca5c5_8 e = .yes ∧ e.actionRecord check_9ef7b94ca5c5_8.action = .yes) ∧
    (review check_9ef7b94ca5c5_8 e = .unused ↔
      e.scope check_9ef7b94ca5c5_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9ef7b94ca5c5_8 e, unused_iff check_9ef7b94ca5c5_8 e⟩
example : tests check_9ef7b94ca5c5_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第十条（节选）　市人民代表大会及其常务委员会根据本市的具体情况和实际需要，在不同宪法、法律、行政法规和本省的地方性法规相抵触的前提下，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规。
可选行为记录
-/
def check_797c8ad1598d_10 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据本市的具体情况和实际需要，在不同宪法、法律、行政法规和本省的地方性法规相抵触的前提下，", "对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规", .ordinary⟩
theorem rule_797c8ad1598d_10 (e : Evidence) :
    (review check_797c8ad1598d_10 e = success check_797c8ad1598d_10.mode ↔
      e.scope check_797c8ad1598d_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_797c8ad1598d_10 e = .yes ∧ e.actionRecord check_797c8ad1598d_10.action = .yes) ∧
    (review check_797c8ad1598d_10 e = .unused ↔
      e.scope check_797c8ad1598d_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_797c8ad1598d_10 e, unused_iff check_797c8ad1598d_10 e⟩
example : tests check_797c8ad1598d_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第十六条（节选）　专业性较强的地方性法规草案，可以吸收相关领域的专家参与起草工作，或者委托有关专家、教学科研单位、社会组织起草。
可选行为记录
-/
def check_797c8ad1598d_16 : Rule :=
  ⟨"专业性较强的地方性法规草案，", "吸收相关领域的专家参与起草工作，或者委托有关专家、教学科研单位、社会组织起草", .ordinary⟩
theorem rule_797c8ad1598d_16 (e : Evidence) :
    (review check_797c8ad1598d_16 e = success check_797c8ad1598d_16.mode ↔
      e.scope check_797c8ad1598d_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_797c8ad1598d_16 e = .yes ∧ e.actionRecord check_797c8ad1598d_16.action = .yes) ∧
    (review check_797c8ad1598d_16 e = .unused ↔
      e.scope check_797c8ad1598d_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_797c8ad1598d_16 e, unused_iff check_797c8ad1598d_16 e⟩
example : tests check_797c8ad1598d_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
