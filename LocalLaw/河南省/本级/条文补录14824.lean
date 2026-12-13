import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《河南省地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283730e076b4
原文节选
第十六条（节选）　根据特殊需要，经地方铁路管理机构按管理权限批准，可以适当延伸窄轨铁路。
可选行为记录
-/
def check_0a94fb1f6351_16 : Rule :=
  ⟨"根据特殊需要，经地方铁路管理机构按管理权限批准，", "适当延伸窄轨铁路", .ordinary⟩
theorem rule_0a94fb1f6351_16 (e : Evidence) :
    (review check_0a94fb1f6351_16 e = success check_0a94fb1f6351_16.mode ↔
      e.scope check_0a94fb1f6351_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0a94fb1f6351_16 e = .yes ∧ e.actionRecord check_0a94fb1f6351_16.action = .yes) ∧
    (review check_0a94fb1f6351_16 e = .unused ↔
      e.scope check_0a94fb1f6351_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0a94fb1f6351_16 e, unused_iff check_0a94fb1f6351_16 e⟩
example : tests check_0a94fb1f6351_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
