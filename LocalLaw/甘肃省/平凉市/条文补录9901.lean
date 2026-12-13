import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《平凉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ad969d2973a25
原文节选
第十三条（节选）　业主委员会由五至十一人的单数组成，每届任期三至五年，可以连选连任。
可选行为记录
-/
def check_a9ee6ca36ba4_13 : Rule :=
  ⟨"业主委员会由五至十一人的单数组成，每届任期三至五年，", "连选连任", .ordinary⟩
theorem rule_a9ee6ca36ba4_13 (e : Evidence) :
    (review check_a9ee6ca36ba4_13 e = success check_a9ee6ca36ba4_13.mode ↔
      e.scope check_a9ee6ca36ba4_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a9ee6ca36ba4_13 e = .yes ∧ e.actionRecord check_a9ee6ca36ba4_13.action = .yes) ∧
    (review check_a9ee6ca36ba4_13 e = .unused ↔
      e.scope check_a9ee6ca36ba4_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a9ee6ca36ba4_13 e, unused_iff check_a9ee6ca36ba4_13 e⟩
example : tests check_a9ee6ca36ba4_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
