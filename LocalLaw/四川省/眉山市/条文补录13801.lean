import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《眉山市三苏遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d0445ae7054f5
原文节选
第五条（节选）　三苏遗址遗迹所在地的市、区县人民政府派出机构，乡镇人民政府，街道办事处应当协助配合有关部门做好三苏遗址遗迹保护工作。
适用语境与履行义务
-/
def check_75ab04cb9e41_5 : Rule :=
  ⟨"三苏遗址遗迹所在地的市、区县人民政府派出机构，乡镇人民政府", "街道办事处", "", "协助配合有关部门做好三苏遗址遗迹保护工作", .duty⟩
theorem rule_75ab04cb9e41_5 (e : Evidence) :
    review check_75ab04cb9e41_5 e = outcome check_75ab04cb9e41_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_75ab04cb9e41_5.context = .yes ∧ e.party check_75ab04cb9e41_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75ab04cb9e41_5.action = .yes ∧ qualification check_75ab04cb9e41_5 e = .yes :=
  review_iff check_75ab04cb9e41_5 e
example : tests check_75ab04cb9e41_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
