import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《眉山市三苏遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d0445ae7054f5
原文节选
第十一条（节选）　根据三苏遗址遗迹保护、管理以及利用工作需要，三苏遗址遗迹建设控制地带内的土地可以依法调整为文物古迹用地。
可选行为记录
-/
def check_75ab04cb9e41_11 : Rule :=
  ⟨"根据三苏遗址遗迹保护、管理以及利用工作需要，三苏遗址遗迹建设控制地带内的土地", "依法调整为文物古迹用地", .ordinary⟩
theorem rule_75ab04cb9e41_11 (e : Evidence) :
    (review check_75ab04cb9e41_11 e = success check_75ab04cb9e41_11.mode ↔
      e.scope check_75ab04cb9e41_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_75ab04cb9e41_11 e = .yes ∧ e.actionRecord check_75ab04cb9e41_11.action = .yes) ∧
    (review check_75ab04cb9e41_11 e = .unused ↔
      e.scope check_75ab04cb9e41_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_75ab04cb9e41_11 e, unused_iff check_75ab04cb9e41_11 e⟩
example : tests check_75ab04cb9e41_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第十一条（节选）　市场准入负面清单以外的领域，各类市场主体均可以依法平等自由进入。
可选行为记录
-/
def check_3d593e3ad18e_11 : Rule :=
  ⟨"市场准入负面清单以外的领域，各类市场主体均", "依法平等自由进入", .ordinary⟩
theorem rule_3d593e3ad18e_11 (e : Evidence) :
    (review check_3d593e3ad18e_11 e = success check_3d593e3ad18e_11.mode ↔
      e.scope check_3d593e3ad18e_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3d593e3ad18e_11 e = .yes ∧ e.actionRecord check_3d593e3ad18e_11.action = .yes) ∧
    (review check_3d593e3ad18e_11 e = .unused ↔
      e.scope check_3d593e3ad18e_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3d593e3ad18e_11 e, unused_iff check_3d593e3ad18e_11 e⟩
example : tests check_3d593e3ad18e_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
