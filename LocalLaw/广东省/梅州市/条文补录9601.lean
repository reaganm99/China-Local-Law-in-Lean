import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《梅州市优化要素配置促进创新创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fdeea5b3509
原文节选
第三条（节选）　优化要素配置促进创新创业工作应当坚持政府引导、市场主导、企业自主、社会参与的原则，促进各类要素资源高效配置，建立健全城乡统一的建设用地市场、功能完善的资本市场、流动顺畅的劳动力市场、转化高效的技术市场。
核对同一事项的多项行动记录
-/
def check_ca920355f6b8_3 : Rule :=
  ⟨"优化要素配置促进创新创业工作应当", ["坚持政府引导、市场主导、企业自主、社会参与的原则", "促进各类要素资源高效配置", "建立健全城乡统一的建设用地市场、功能完善的资本市场、流动顺畅的劳动力市场、转化高效的技术市场"]⟩
theorem rule_ca920355f6b8_3 (e : Evidence) :
    (review check_ca920355f6b8_3 e = .supported ↔
      check_ca920355f6b8_3.actions ≠ [] ∧ e.scope check_ca920355f6b8_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ca920355f6b8_3.actions, e.action s = .yes) ∧
    (review check_ca920355f6b8_3 e = .gap ↔
      check_ca920355f6b8_3.actions ≠ [] ∧ e.scope check_ca920355f6b8_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ca920355f6b8_3.actions, e.action s = .no) :=
  outcomes check_ca920355f6b8_3 e
example : tests check_ca920355f6b8_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《梅州市客家菜传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f91382d41f6c
原文节选
第十九条（节选）　市、县级人民政府应当营造开放包容、良性竞争的市场氛围，支持各地餐饮经营者在本行政区域投资发展。
核对同一事项的多项行动记录
-/
def check_825d5d748cb5_19 : Rule :=
  ⟨"市、县级人民政府应当", ["营造开放包容、良性竞争的市场氛围", "支持各地餐饮经营者在本行政区域投资发展"]⟩
theorem rule_825d5d748cb5_19 (e : Evidence) :
    (review check_825d5d748cb5_19 e = .supported ↔
      check_825d5d748cb5_19.actions ≠ [] ∧ e.scope check_825d5d748cb5_19.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_825d5d748cb5_19.actions, e.action s = .yes) ∧
    (review check_825d5d748cb5_19 e = .gap ↔
      check_825d5d748cb5_19.actions ≠ [] ∧ e.scope check_825d5d748cb5_19.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_825d5d748cb5_19.actions, e.action s = .no) :=
  outcomes check_825d5d748cb5_19 e
example : tests check_825d5d748cb5_19 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
