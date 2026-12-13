import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《保定国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b7291e8423ed
原文节选
第三十四条（节选）　高新区根据全面深化改革、经济社会发展需要以及法律、行政法规的规定，对不适应高新区发展的地方性法规、规章和其他规范性文件，可以向制定机关提出修改或者废止的建议。
可选行为记录
-/
def check_06886133f445_34 : Rule :=
  ⟨"高新区根据全面深化改革、经济社会发展需要以及法律、行政法规的规定，对不适应高新区发展的地方性法规、规章和其他规范性文件，", "向制定机关提出修改或者废止的建议", .ordinary⟩
theorem rule_06886133f445_34 (e : Evidence) :
    (review check_06886133f445_34 e = success check_06886133f445_34.mode ↔
      e.scope check_06886133f445_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_06886133f445_34 e = .yes ∧ e.actionRecord check_06886133f445_34.action = .yes) ∧
    (review check_06886133f445_34 e = .unused ↔
      e.scope check_06886133f445_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_06886133f445_34 e, unused_iff check_06886133f445_34 e⟩
example : tests check_06886133f445_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文节选
第二十五条（节选）　国有历史建筑可以约定其使用人为保护责任人。
可选行为记录
-/
def check_58cdca8ade8f_25 : Rule :=
  ⟨"国有历史建筑", "约定其使用人为保护责任人", .ordinary⟩
theorem rule_58cdca8ade8f_25 (e : Evidence) :
    (review check_58cdca8ade8f_25 e = success check_58cdca8ade8f_25.mode ↔
      e.scope check_58cdca8ade8f_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_58cdca8ade8f_25 e = .yes ∧ e.actionRecord check_58cdca8ade8f_25.action = .yes) ∧
    (review check_58cdca8ade8f_25 e = .unused ↔
      e.scope check_58cdca8ade8f_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_58cdca8ade8f_25 e, unused_iff check_58cdca8ade8f_25 e⟩
example : tests check_58cdca8ade8f_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
