import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第十四条（节选）　多个占地面积较小、户数较少的临近居住区可以统筹配置社区养老服务设施。
可选行为记录
-/
def check_dfa819ccc36d_14 : Rule :=
  ⟨"多个占地面积较小、户数较少的临近居住区", "统筹配置社区养老服务设施", .ordinary⟩
theorem rule_dfa819ccc36d_14 (e : Evidence) :
    (review check_dfa819ccc36d_14 e = success check_dfa819ccc36d_14.mode ↔
      e.scope check_dfa819ccc36d_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_dfa819ccc36d_14 e = .yes ∧ e.actionRecord check_dfa819ccc36d_14.action = .yes) ∧
    (review check_dfa819ccc36d_14 e = .unused ↔
      e.scope check_dfa819ccc36d_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_dfa819ccc36d_14 e, unused_iff check_dfa819ccc36d_14 e⟩
example : tests check_dfa819ccc36d_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《临沂市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435
原文节选
第七条（节选）　市人民代表大会及其常务委员会根据本市的具体情况和实际需要，依照法律规定的权限，可以对城乡建设与管理、环境保护、历史文化保护等方面的事项制定地方性法规。
可选行为记录
-/
def check_a839ff582847_7 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据本市的具体情况和实际需要，依照法律规定的权限，", "对城乡建设与管理、环境保护、历史文化保护等方面的事项制定地方性法规", .ordinary⟩
theorem rule_a839ff582847_7 (e : Evidence) :
    (review check_a839ff582847_7 e = success check_a839ff582847_7.mode ↔
      e.scope check_a839ff582847_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a839ff582847_7 e = .yes ∧ e.actionRecord check_a839ff582847_7.action = .yes) ∧
    (review check_a839ff582847_7 e = .unused ↔
      e.scope check_a839ff582847_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a839ff582847_7 e, unused_iff check_a839ff582847_7 e⟩
example : tests check_a839ff582847_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
