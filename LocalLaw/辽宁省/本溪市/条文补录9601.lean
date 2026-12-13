import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《本溪市红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f72f1726118
原文节选
第二十一条（节选）　获评爱国主义教育基地和其他基地的红色资源管理单位应当发挥示范带动作用，深入开展教育实践活动，提高红色资源的吸引力、影响力。
核对同一事项的多项行动记录
-/
def check_1358dffe842e_21 : Rule :=
  ⟨"获评爱国主义教育基地和其他基地的红色资源管理单位应当", ["发挥示范带动作用", "深入开展教育实践活动", "提高红色资源的吸引力、影响力"]⟩
theorem rule_1358dffe842e_21 (e : Evidence) :
    (review check_1358dffe842e_21 e = .supported ↔
      check_1358dffe842e_21.actions ≠ [] ∧ e.scope check_1358dffe842e_21.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1358dffe842e_21.actions, e.action s = .yes) ∧
    (review check_1358dffe842e_21 e = .gap ↔
      check_1358dffe842e_21.actions ≠ [] ∧ e.scope check_1358dffe842e_21.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1358dffe842e_21.actions, e.action s = .no) :=
  outcomes check_1358dffe842e_21 e
example : tests check_1358dffe842e_21 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《本溪湖工业遗产群保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c525a679035f
原文节选
第七条（节选）　本溪湖工业遗产群的保护利用应当坚持尊重历史、保持原貌，科学规划、合理利用的原则。
核对同一事项的多项行动记录
-/
def check_316188302870_7 : Rule :=
  ⟨"本溪湖工业遗产群的保护利用应当", ["坚持尊重历史、保持原貌", "科学规划、合理利用的原则"]⟩
theorem rule_316188302870_7 (e : Evidence) :
    (review check_316188302870_7 e = .supported ↔
      check_316188302870_7.actions ≠ [] ∧ e.scope check_316188302870_7.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_316188302870_7.actions, e.action s = .yes) ∧
    (review check_316188302870_7 e = .gap ↔
      check_316188302870_7.actions ≠ [] ∧ e.scope check_316188302870_7.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_316188302870_7.actions, e.action s = .no) :=
  outcomes check_316188302870_7 e
example : tests check_316188302870_7 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
