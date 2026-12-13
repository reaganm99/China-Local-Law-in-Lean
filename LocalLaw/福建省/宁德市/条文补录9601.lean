import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文节选
第十七条（节选）　产生油污、污水的临时饮食摊点应当配置垃圾收集容器，采取铺设防渗漏垫等有效措施，防止油污、污水污染地面。
核对同一事项的多项行动记录
-/
def check_1afae8ff2aa6_17 : Rule :=
  ⟨"产生油污、污水的临时饮食摊点应当", ["配置垃圾收集容器", "采取铺设防渗漏垫等有效措施", "防止油污、污水污染地面"]⟩
theorem rule_1afae8ff2aa6_17 (e : Evidence) :
    (review check_1afae8ff2aa6_17 e = .supported ↔
      check_1afae8ff2aa6_17.actions ≠ [] ∧ e.scope check_1afae8ff2aa6_17.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1afae8ff2aa6_17.actions, e.action s = .yes) ∧
    (review check_1afae8ff2aa6_17 e = .gap ↔
      check_1afae8ff2aa6_17.actions ≠ [] ∧ e.scope check_1afae8ff2aa6_17.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1afae8ff2aa6_17.actions, e.action s = .no) :=
  outcomes check_1afae8ff2aa6_17 e
example : tests check_1afae8ff2aa6_17 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《宁德市幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b40a4f92f1da5
原文节选
第三条（节选）　幼儿园规划建设应当坚持政府主导、社会参与、科学规划、就近入学的原则，保证幼儿园规划建设与经济社会发展、人口增长相适应。
核对同一事项的多项行动记录
-/
def check_aa29410bbfca_3 : Rule :=
  ⟨"幼儿园规划建设应当", ["坚持政府主导、社会参与、科学规划、就近入学的原则", "保证幼儿园规划建设与经济社会发展、人口增长相适应"]⟩
theorem rule_aa29410bbfca_3 (e : Evidence) :
    (review check_aa29410bbfca_3 e = .supported ↔
      check_aa29410bbfca_3.actions ≠ [] ∧ e.scope check_aa29410bbfca_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_aa29410bbfca_3.actions, e.action s = .yes) ∧
    (review check_aa29410bbfca_3 e = .gap ↔
      check_aa29410bbfca_3.actions ≠ [] ∧ e.scope check_aa29410bbfca_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_aa29410bbfca_3.actions, e.action s = .no) :=
  outcomes check_aa29410bbfca_3 e
example : tests check_aa29410bbfca_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
