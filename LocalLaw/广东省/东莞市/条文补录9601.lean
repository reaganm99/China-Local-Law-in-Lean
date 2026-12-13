import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《东莞市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2103e0c4c32eb
原文节选
第三条（节选）　本市市容和环境卫生工作应当践行人民城市理念，坚持统一领导、属地管理、部门协同、分区负责、公众参与、社会监督的原则，实行科学化、规范化、精细化和智慧化管理。
核对同一事项的多项行动记录
-/
def check_fa0e74f8f417_3 : Rule :=
  ⟨"本市市容和环境卫生工作应当", ["践行人民城市理念", "坚持统一领导、属地管理、部门协同、分区负责、公众参与、社会监督的原则", "实行科学化、规范化、精细化和智慧化管理"]⟩
theorem rule_fa0e74f8f417_3 (e : Evidence) :
    (review check_fa0e74f8f417_3 e = .supported ↔
      check_fa0e74f8f417_3.actions ≠ [] ∧ e.scope check_fa0e74f8f417_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_fa0e74f8f417_3.actions, e.action s = .yes) ∧
    (review check_fa0e74f8f417_3 e = .gap ↔
      check_fa0e74f8f417_3.actions ≠ [] ∧ e.scope check_fa0e74f8f417_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_fa0e74f8f417_3.actions, e.action s = .no) :=
  outcomes check_fa0e74f8f417_3 e
example : tests check_fa0e74f8f417_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《东莞市生态文明建设促进与保障条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
原文节选
第二十八条（节选）　生产、进口、销售和使用含挥发性有机物的原材料和产品的企业应当实行安装废气收集、回收净化装置等措施，确保收集率、净化率达到规定的标准同时符合总量控制要求。
核对同一事项的多项行动记录
-/
def check_01c1ef5b7e52_28 : Rule :=
  ⟨"生产、进口、销售和使用含挥发性有机物的原材料和产品的企业应当", ["实行安装废气收集、回收净化装置等措施", "确保收集率、净化率达到规定的标准同时符合总量控制要求"]⟩
theorem rule_01c1ef5b7e52_28 (e : Evidence) :
    (review check_01c1ef5b7e52_28 e = .supported ↔
      check_01c1ef5b7e52_28.actions ≠ [] ∧ e.scope check_01c1ef5b7e52_28.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_01c1ef5b7e52_28.actions, e.action s = .yes) ∧
    (review check_01c1ef5b7e52_28 e = .gap ↔
      check_01c1ef5b7e52_28.actions ≠ [] ∧ e.scope check_01c1ef5b7e52_28.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_01c1ef5b7e52_28.actions, e.action s = .no) :=
  outcomes check_01c1ef5b7e52_28 e
example : tests check_01c1ef5b7e52_28 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
