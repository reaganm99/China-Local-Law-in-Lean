import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《河源市新丰江水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210638a63363d
原文节选
第六条（节选）　新丰江林业管理局可以行使人民政府交由其行使的新丰江水库水质保护相关的管理权限，具体权责清单由市人民政府制定公布，并结合实际情况适时评估、动态调整。
可选行为记录
-/
def check_55b6f8f85cc9_6 : Rule :=
  ⟨"新丰江林业管理局", "行使人民政府交由其行使的新丰江水库水质保护相关的管理权限，具体权责清单由市人民政府制定公布，并结合实际情况适时评估、动态调整", .ordinary⟩
theorem rule_55b6f8f85cc9_6 (e : Evidence) :
    (review check_55b6f8f85cc9_6 e = success check_55b6f8f85cc9_6.mode ↔
      e.scope check_55b6f8f85cc9_6.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_55b6f8f85cc9_6 e = .yes ∧ e.actionRecord check_55b6f8f85cc9_6.action = .yes) ∧
    (review check_55b6f8f85cc9_6 e = .unused ↔
      e.scope check_55b6f8f85cc9_6.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_55b6f8f85cc9_6 e, unused_iff check_55b6f8f85cc9_6 e⟩
example : tests check_55b6f8f85cc9_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
