import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第三条（节选）　养老服务应当坚持政府主导、社会参与、保障基本、普惠多样的原则，构建以居家养老为基础、社区养老为依托、机构养老为支撑、医养康养相结合、养老事业和养老产业相协同的全覆盖、多层次、多样化的养老服务体系。
核对同一事项的多项行动记录
-/
def check_cb2e96c044b7_3 : Rule :=
  ⟨"养老服务应当", ["坚持政府主导、社会参与、保障基本、普惠多样的原则", "构建以居家养老为基础、社区养老为依托、机构养老为支撑、医养康养相结合、养老事业和养老产业相协同的全覆盖、多层次、多样化的养老服务体系"]⟩
theorem rule_cb2e96c044b7_3 (e : Evidence) :
    (review check_cb2e96c044b7_3 e = .supported ↔
      check_cb2e96c044b7_3.actions ≠ [] ∧ e.scope check_cb2e96c044b7_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_cb2e96c044b7_3.actions, e.action s = .yes) ∧
    (review check_cb2e96c044b7_3 e = .gap ↔
      check_cb2e96c044b7_3.actions ≠ [] ∧ e.scope check_cb2e96c044b7_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_cb2e96c044b7_3.actions, e.action s = .no) :=
  outcomes check_cb2e96c044b7_3 e
example : tests check_cb2e96c044b7_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
