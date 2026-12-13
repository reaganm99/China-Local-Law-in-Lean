import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《双鸭山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cf84613831
原文节选
第三十一条（节选）　物业服务合同纠纷可以通过协商、诉讼或者仲裁等方式解决。
可选行为记录
-/
def check_a18a1f7e6601_31 : Rule :=
  ⟨"物业服务合同纠纷", "通过协商、诉讼或者仲裁等方式解决", .ordinary⟩
theorem rule_a18a1f7e6601_31 (e : Evidence) :
    (review check_a18a1f7e6601_31 e = success check_a18a1f7e6601_31.mode ↔
      e.scope check_a18a1f7e6601_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a18a1f7e6601_31 e = .yes ∧ e.actionRecord check_a18a1f7e6601_31.action = .yes) ∧
    (review check_a18a1f7e6601_31 e = .unused ↔
      e.scope check_a18a1f7e6601_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a18a1f7e6601_31 e, unused_iff check_a18a1f7e6601_31 e⟩
example : tests check_a18a1f7e6601_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
