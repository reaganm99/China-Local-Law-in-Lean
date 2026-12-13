import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第二十三条（节选）　专业性较强的地方性法规草案，可以吸收相关领域的专家参与起草工作，或者委托有关专家、教学科研单位、社会组织起草。
可选行为记录
-/
def check_0bcc604ae9f4_23 : Rule :=
  ⟨"专业性较强的地方性法规草案，", "吸收相关领域的专家参与起草工作，或者委托有关专家、教学科研单位、社会组织起草", .ordinary⟩
theorem rule_0bcc604ae9f4_23 (e : Evidence) :
    (review check_0bcc604ae9f4_23 e = success check_0bcc604ae9f4_23.mode ↔
      e.scope check_0bcc604ae9f4_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0bcc604ae9f4_23 e = .yes ∧ e.actionRecord check_0bcc604ae9f4_23.action = .yes) ∧
    (review check_0bcc604ae9f4_23 e = .unused ↔
      e.scope check_0bcc604ae9f4_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0bcc604ae9f4_23 e, unused_iff check_0bcc604ae9f4_23 e⟩
example : tests check_0bcc604ae9f4_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
