import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第十四条（节选）　代表团根据便于议事的原则，可以分设若干代表小组，代表小组会议推选小组召集人。
可选行为记录
-/
def check_d46332588422_14 : Rule :=
  ⟨"代表团根据便于议事的原则，", "分设若干代表小组，代表小组会议推选小组召集人", .ordinary⟩
theorem rule_d46332588422_14 (e : Evidence) :
    (review check_d46332588422_14 e = success check_d46332588422_14.mode ↔
      e.scope check_d46332588422_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d46332588422_14 e = .yes ∧ e.actionRecord check_d46332588422_14.action = .yes) ∧
    (review check_d46332588422_14 e = .unused ↔
      e.scope check_d46332588422_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d46332588422_14 e, unused_iff check_d46332588422_14 e⟩
example : tests check_d46332588422_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
