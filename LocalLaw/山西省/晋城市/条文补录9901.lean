import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《晋城市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385
原文节选
第二十六条（节选）　通过竣工验收的建房人可以向不动产登记部门申请办理不动产登记。
可选行为记录
-/
def check_f22978287496_26 : Rule :=
  ⟨"通过竣工验收的建房人", "向不动产登记部门申请办理不动产登记", .ordinary⟩
theorem rule_f22978287496_26 (e : Evidence) :
    (review check_f22978287496_26 e = success check_f22978287496_26.mode ↔
      e.scope check_f22978287496_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f22978287496_26 e = .yes ∧ e.actionRecord check_f22978287496_26.action = .yes) ∧
    (review check_f22978287496_26 e = .unused ↔
      e.scope check_f22978287496_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f22978287496_26 e, unused_iff check_f22978287496_26 e⟩
example : tests check_f22978287496_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
