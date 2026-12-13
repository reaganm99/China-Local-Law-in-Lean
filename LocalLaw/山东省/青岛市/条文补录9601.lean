import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《青岛市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d
原文节选
第三条（节选）　全民健身应当坚持以人民健康为中心，遵循科学文明、因地制宜、共建共享、全民参与的原则，实行政府主导、部门协同、社会支持的工作机制。
核对同一事项的多项行动记录
-/
def check_ee8c890a4a03_3 : Rule :=
  ⟨"全民健身应当", ["坚持以人民健康为中心", "遵循科学文明、因地制宜、共建共享、全民参与的原则", "实行政府主导、部门协同、社会支持的工作机制"]⟩
theorem rule_ee8c890a4a03_3 (e : Evidence) :
    (review check_ee8c890a4a03_3 e = .supported ↔
      check_ee8c890a4a03_3.actions ≠ [] ∧ e.scope check_ee8c890a4a03_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ee8c890a4a03_3.actions, e.action s = .yes) ∧
    (review check_ee8c890a4a03_3 e = .gap ↔
      check_ee8c890a4a03_3.actions ≠ [] ∧ e.scope check_ee8c890a4a03_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ee8c890a4a03_3.actions, e.action s = .no) :=
  outcomes check_ee8c890a4a03_3 e
example : tests check_ee8c890a4a03_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文节选
第二十七条（节选）　相关区人民政府应当明确风景区管理机构和街道办事处的防火责任，建立健全防火组织，配备相应的防火设施、设备。
核对同一事项的多项行动记录
-/
def check_2825c2053589_27 : Rule :=
  ⟨"相关区人民政府应当", ["明确风景区管理机构和街道办事处的防火责任", "建立健全防火组织", "配备相应的防火设施、设备"]⟩
theorem rule_2825c2053589_27 (e : Evidence) :
    (review check_2825c2053589_27 e = .supported ↔
      check_2825c2053589_27.actions ≠ [] ∧ e.scope check_2825c2053589_27.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_2825c2053589_27.actions, e.action s = .yes) ∧
    (review check_2825c2053589_27 e = .gap ↔
      check_2825c2053589_27.actions ≠ [] ∧ e.scope check_2825c2053589_27.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_2825c2053589_27.actions, e.action s = .no) :=
  outcomes check_2825c2053589_27 e
example : tests check_2825c2053589_27 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
