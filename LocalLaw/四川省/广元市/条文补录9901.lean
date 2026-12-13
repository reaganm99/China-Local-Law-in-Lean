import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《广元市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4
原文节选
第八条（节选）　实施全国统一的市场准入负面清单制度，市场准入负面清单以外的领域，各类市场主体均可以依法平等进入。
可选行为记录
-/
def check_d8e580e6f49d_8 : Rule :=
  ⟨"实施全国统一的市场准入负面清单制度，市场准入负面清单以外的领域，各类市场主体均", "依法平等进入", .ordinary⟩
theorem rule_d8e580e6f49d_8 (e : Evidence) :
    (review check_d8e580e6f49d_8 e = success check_d8e580e6f49d_8.mode ↔
      e.scope check_d8e580e6f49d_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d8e580e6f49d_8 e = .yes ∧ e.actionRecord check_d8e580e6f49d_8.action = .yes) ∧
    (review check_d8e580e6f49d_8 e = .unused ↔
      e.scope check_d8e580e6f49d_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d8e580e6f49d_8 e, unused_iff check_d8e580e6f49d_8 e⟩
example : tests check_d8e580e6f49d_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
