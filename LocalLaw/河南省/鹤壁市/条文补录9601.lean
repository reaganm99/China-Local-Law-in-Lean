import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《鹤壁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f2309e15444
原文节选
第三条（节选）　农村人居环境治理应当构建党委领导、政府主导、部门协作、社会参与的工作格局，坚持村民主体、因地制宜、建管并重、高效治理的原则。
核对同一事项的多项行动记录
-/
def check_7695cffe7983_3 : Rule :=
  ⟨"农村人居环境治理应当", ["构建党委领导、政府主导、部门协作、社会参与的工作格局", "坚持村民主体、因地制宜、建管并重、高效治理的原则"]⟩
theorem rule_7695cffe7983_3 (e : Evidence) :
    (review check_7695cffe7983_3 e = .supported ↔
      check_7695cffe7983_3.actions ≠ [] ∧ e.scope check_7695cffe7983_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7695cffe7983_3.actions, e.action s = .yes) ∧
    (review check_7695cffe7983_3 e = .gap ↔
      check_7695cffe7983_3.actions ≠ [] ∧ e.scope check_7695cffe7983_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7695cffe7983_3.actions, e.action s = .no) :=
  outcomes check_7695cffe7983_3 e
example : tests check_7695cffe7983_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
