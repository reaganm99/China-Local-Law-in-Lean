import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《廊坊市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034aed7e81463
原文节选
第三十六条（节选）　农村人居环境治理基础设施根据需要可以跨区域共建共享，互连互通。
可选行为记录
-/
def check_863980df5f08_36 : Rule :=
  ⟨"农村人居环境治理基础设施根据需要", "跨区域共建共享，互连互通", .ordinary⟩
theorem rule_863980df5f08_36 (e : Evidence) :
    (review check_863980df5f08_36 e = success check_863980df5f08_36.mode ↔
      e.scope check_863980df5f08_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_863980df5f08_36 e = .yes ∧ e.actionRecord check_863980df5f08_36.action = .yes) ∧
    (review check_863980df5f08_36 e = .unused ↔
      e.scope check_863980df5f08_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_863980df5f08_36 e, unused_iff check_863980df5f08_36 e⟩
example : tests check_863980df5f08_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
