import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第八条（节选）　制定地方性法规应当倡导和弘扬社会主义核心价值观，坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥地方性法规在本市治理体系和治理能力现代化中的重要作用。
核对同一事项的多项行动记录
-/
def check_36473c9b213a_8 : Rule :=
  ⟨"制定地方性法规应当", ["倡导和弘扬社会主义核心价值观", "坚持在法治下推进改革和在改革中完善法治相统一", "引导、推动、规范、保障相关改革", "发挥地方性法规在本市治理体系和治理能力现代化中的重要作用"]⟩
theorem rule_36473c9b213a_8 (e : Evidence) :
    (review check_36473c9b213a_8 e = .supported ↔
      check_36473c9b213a_8.actions ≠ [] ∧ e.scope check_36473c9b213a_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_36473c9b213a_8.actions, e.action s = .yes) ∧
    (review check_36473c9b213a_8 e = .gap ↔
      check_36473c9b213a_8.actions ≠ [] ∧ e.scope check_36473c9b213a_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_36473c9b213a_8.actions, e.action s = .no) :=
  outcomes check_36473c9b213a_8 e
example : tests check_36473c9b213a_8 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
