import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第五条（节选）　市人民代表大会及其常务委员会根据本市的具体情况和实际需要，在不同宪法、法律、行政法规和甘肃省地方性法规相抵触的前提下，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规。
可选行为记录
-/
def check_2655412843ea_5 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据本市的具体情况和实际需要，在不同宪法、法律、行政法规和甘肃省地方性法规相抵触的前提下，", "对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规", .ordinary⟩
theorem rule_2655412843ea_5 (e : Evidence) :
    (review check_2655412843ea_5 e = success check_2655412843ea_5.mode ↔
      e.scope check_2655412843ea_5.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_2655412843ea_5 e = .yes ∧ e.actionRecord check_2655412843ea_5.action = .yes) ∧
    (review check_2655412843ea_5 e = .unused ↔
      e.scope check_2655412843ea_5.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_2655412843ea_5 e, unused_iff check_2655412843ea_5 e⟩
example : tests check_2655412843ea_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第四十八条（节选）　法规案经常务委员会三次会议审议后，仍有重大问题需要进一步研究的，由主任会议提出，经全体会议同意，可以暂不付表决，交法制委员会进一步审议。
暂缓表决记录
-/
def check_2655412843ea_48 : Rule :=
  ⟨"法规案经常务委员会三次会议审议后，仍有重大问题需要进一步研究的，由主任会议提出，经全体会议同意，", "暂不付表决，交法制委员会进一步审议", .deferVote⟩
theorem rule_2655412843ea_48 (e : Evidence) :
    (review check_2655412843ea_48 e = success check_2655412843ea_48.mode ↔
      e.scope check_2655412843ea_48.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_2655412843ea_48 e = .yes ∧ e.actionRecord check_2655412843ea_48.action = .yes) ∧
    (review check_2655412843ea_48 e = .unused ↔
      e.scope check_2655412843ea_48.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_2655412843ea_48 e, unused_iff check_2655412843ea_48 e⟩
example : tests check_2655412843ea_48 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

end LocalLaw.Supplement
