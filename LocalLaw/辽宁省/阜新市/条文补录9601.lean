import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《阜新市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb250499
原文节选
第三条（节选）　农村垃圾治理应当坚持政府主导、村民主体、社会参与、共同治理的原则，实行源头减量、综合利用、无害化处理。
核对同一事项的多项行动记录
-/
def check_d37c537ce573_3 : Rule :=
  ⟨"农村垃圾治理应当", ["坚持政府主导、村民主体、社会参与、共同治理的原则", "实行源头减量、综合利用、无害化处理"]⟩
theorem rule_d37c537ce573_3 (e : Evidence) :
    (review check_d37c537ce573_3 e = .supported ↔
      check_d37c537ce573_3.actions ≠ [] ∧ e.scope check_d37c537ce573_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d37c537ce573_3.actions, e.action s = .yes) ∧
    (review check_d37c537ce573_3 e = .gap ↔
      check_d37c537ce573_3.actions ≠ [] ∧ e.scope check_d37c537ce573_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d37c537ce573_3.actions, e.action s = .no) :=
  outcomes check_d37c537ce573_3 e
example : tests check_d37c537ce573_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《阜新市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d850eb9411b3
原文节选
第三条（节选）　城市市容和环境卫生管理工作，应当践行人民城市理念，坚持统一领导、分级负责、属地管理、公众参与和社会监督相结合的原则。
核对同一事项的多项行动记录
-/
def check_7e4537d1923e_3 : Rule :=
  ⟨"城市市容和环境卫生管理工作，应当", ["践行人民城市理念", "坚持统一领导、分级负责、属地管理、公众参与和社会监督相结合的原则"]⟩
theorem rule_7e4537d1923e_3 (e : Evidence) :
    (review check_7e4537d1923e_3 e = .supported ↔
      check_7e4537d1923e_3.actions ≠ [] ∧ e.scope check_7e4537d1923e_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7e4537d1923e_3.actions, e.action s = .yes) ∧
    (review check_7e4537d1923e_3 e = .gap ↔
      check_7e4537d1923e_3.actions ≠ [] ∧ e.scope check_7e4537d1923e_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7e4537d1923e_3.actions, e.action s = .no) :=
  outcomes check_7e4537d1923e_3 e
example : tests check_7e4537d1923e_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
