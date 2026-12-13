import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《柳州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69
原文节选
第十四条（节选）　能够真实地反映一定历史时期文化、地理特征、民族、地方特色的地域名称和城市道路、街巷名称，可以认定为传统地名。
可选行为记录
-/
def check_9134ee6f3886_14 : Rule :=
  ⟨"能够真实地反映一定历史时期文化、地理特征、民族、地方特色的地域名称和城市道路、街巷名称，", "认定为传统地名", .ordinary⟩
theorem rule_9134ee6f3886_14 (e : Evidence) :
    (review check_9134ee6f3886_14 e = success check_9134ee6f3886_14.mode ↔
      e.scope check_9134ee6f3886_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9134ee6f3886_14 e = .yes ∧ e.actionRecord check_9134ee6f3886_14.action = .yes) ∧
    (review check_9134ee6f3886_14 e = .unused ↔
      e.scope check_9134ee6f3886_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9134ee6f3886_14 e, unused_iff check_9134ee6f3886_14 e⟩
example : tests check_9134ee6f3886_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第十七条（节选）　重要立法项目可以由市人民代表大会常务委员会和市人民政府分管领导共同担任组长，组织实施法规草案起草工作，协调解决立法中的重大问题和重要事项。
可选行为记录
-/
def check_625dff11d637_17 : Rule :=
  ⟨"重要立法项目", "由市人民代表大会常务委员会和市人民政府分管领导共同担任组长，组织实施法规草案起草工作，协调解决立法中的重大问题和重要事项", .ordinary⟩
theorem rule_625dff11d637_17 (e : Evidence) :
    (review check_625dff11d637_17 e = success check_625dff11d637_17.mode ↔
      e.scope check_625dff11d637_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_625dff11d637_17 e = .yes ∧ e.actionRecord check_625dff11d637_17.action = .yes) ∧
    (review check_625dff11d637_17 e = .unused ↔
      e.scope check_625dff11d637_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_625dff11d637_17 e, unused_iff check_625dff11d637_17 e⟩
example : tests check_625dff11d637_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
