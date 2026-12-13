import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《鹤岗市农村人居环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c8a1166cda
原文节选
第十一条（节选）　农村人居环境卫生的基础设施根据需要可以跨区域共建共享，避免重复建设。
可选行为记录
-/
def check_82cd2ca53bbc_11 : Rule :=
  ⟨"农村人居环境卫生的基础设施根据需要", "跨区域共建共享，避免重复建设", .ordinary⟩
theorem rule_82cd2ca53bbc_11 (e : Evidence) :
    (review check_82cd2ca53bbc_11 e = success check_82cd2ca53bbc_11.mode ↔
      e.scope check_82cd2ca53bbc_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_82cd2ca53bbc_11 e = .yes ∧ e.actionRecord check_82cd2ca53bbc_11.action = .yes) ∧
    (review check_82cd2ca53bbc_11 e = .unused ↔
      e.scope check_82cd2ca53bbc_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_82cd2ca53bbc_11 e, unused_iff check_82cd2ca53bbc_11 e⟩
example : tests check_82cd2ca53bbc_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《鹤岗市农村人居环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c8a1166cda
原文节选
第十五条（节选）　农业生产中产生的根茬、果皮、碎屑等可以采取粉碎还田、生产有机肥及其他资源化利用的方式进行处置。
可选行为记录
-/
def check_82cd2ca53bbc_15 : Rule :=
  ⟨"农业生产中产生的根茬、果皮、碎屑等", "采取粉碎还田、生产有机肥及其他资源化利用的方式进行处置", .ordinary⟩
theorem rule_82cd2ca53bbc_15 (e : Evidence) :
    (review check_82cd2ca53bbc_15 e = success check_82cd2ca53bbc_15.mode ↔
      e.scope check_82cd2ca53bbc_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_82cd2ca53bbc_15 e = .yes ∧ e.actionRecord check_82cd2ca53bbc_15.action = .yes) ∧
    (review check_82cd2ca53bbc_15 e = .unused ↔
      e.scope check_82cd2ca53bbc_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_82cd2ca53bbc_15 e, unused_iff check_82cd2ca53bbc_15 e⟩
example : tests check_82cd2ca53bbc_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
