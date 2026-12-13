import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《伊犁哈萨克自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908
原文节选
第三十五条（节选）　常务委员会会议审议法规案时，经主任会议决定，公民可以到会旁听，具体旁听办法由主任会议确定。
可选行为记录
-/
def check_de809fdb6188_35 : Rule :=
  ⟨"常务委员会会议审议法规案时，经主任会议决定，公民", "到会旁听，具体旁听办法由主任会议确定", .ordinary⟩
theorem rule_de809fdb6188_35 (e : Evidence) :
    (review check_de809fdb6188_35 e = success check_de809fdb6188_35.mode ↔
      e.scope check_de809fdb6188_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_de809fdb6188_35 e = .yes ∧ e.actionRecord check_de809fdb6188_35.action = .yes) ∧
    (review check_de809fdb6188_35 e = .unused ↔
      e.scope check_de809fdb6188_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_de809fdb6188_35 e, unused_iff check_de809fdb6188_35 e⟩
example : tests check_de809fdb6188_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第五十三条（节选）　自治州人民代表大会认为必要的时候，可以组织关于特定问题的调查委员会。
可选行为记录
-/
def check_e565cc57b887_53 : Rule :=
  ⟨"自治州人民代表大会认为必要的时候，", "组织关于特定问题的调查委员会", .ordinary⟩
theorem rule_e565cc57b887_53 (e : Evidence) :
    (review check_e565cc57b887_53 e = success check_e565cc57b887_53.mode ↔
      e.scope check_e565cc57b887_53.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e565cc57b887_53 e = .yes ∧ e.actionRecord check_e565cc57b887_53.action = .yes) ∧
    (review check_e565cc57b887_53 e = .unused ↔
      e.scope check_e565cc57b887_53.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e565cc57b887_53 e, unused_iff check_e565cc57b887_53 e⟩
example : tests check_e565cc57b887_53 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第五十九条（节选）　经会议主持人许可，发言时间可以适当延长。
可选行为记录
-/
def check_e565cc57b887_59 : Rule :=
  ⟨"经会议主持人许可，发言时间", "适当延长", .ordinary⟩
theorem rule_e565cc57b887_59 (e : Evidence) :
    (review check_e565cc57b887_59 e = success check_e565cc57b887_59.mode ↔
      e.scope check_e565cc57b887_59.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e565cc57b887_59 e = .yes ∧ e.actionRecord check_e565cc57b887_59.action = .yes) ∧
    (review check_e565cc57b887_59 e = .unused ↔
      e.scope check_e565cc57b887_59.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e565cc57b887_59 e, unused_iff check_e565cc57b887_59 e⟩
example : tests check_e565cc57b887_59 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
