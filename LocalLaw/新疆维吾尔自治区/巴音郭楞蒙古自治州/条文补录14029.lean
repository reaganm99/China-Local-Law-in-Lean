import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《库尔勒市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aadc0a82ebc
原文节选
第四十六条（节选）　自治州各县城区根据实际情况，可以参照本条例执行。
可选行为记录
-/
def check_abde26052107_46 : Rule :=
  ⟨"自治州各县城区根据实际情况，", "参照本条例执行", .ordinary⟩
theorem rule_abde26052107_46 (e : Evidence) :
    (review check_abde26052107_46 e = success check_abde26052107_46.mode ↔
      e.scope check_abde26052107_46.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_abde26052107_46 e = .yes ∧ e.actionRecord check_abde26052107_46.action = .yes) ∧
    (review check_abde26052107_46 e = .unused ↔
      e.scope check_abde26052107_46.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_abde26052107_46 e, unused_iff check_abde26052107_46 e⟩
example : tests check_abde26052107_46 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
