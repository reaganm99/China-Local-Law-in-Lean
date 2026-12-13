import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《庆阳市机动车停车设施规划建设和停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907
原文节选
第十八条（节选）　特许经营权有偿使用收入应当纳入政府非税收入管理，统筹用于公共停车设施的建设和管理。
核对同一事项的多项行动记录
-/
def check_75c11ec3df8f_18 : Rule :=
  ⟨"特许经营权有偿使用收入应当", ["纳入政府非税收入管理", "统筹用于公共停车设施的建设和管理"]⟩
theorem rule_75c11ec3df8f_18 (e : Evidence) :
    (review check_75c11ec3df8f_18 e = .supported ↔
      check_75c11ec3df8f_18.actions ≠ [] ∧ e.scope check_75c11ec3df8f_18.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_75c11ec3df8f_18.actions, e.action s = .yes) ∧
    (review check_75c11ec3df8f_18 e = .gap ↔
      check_75c11ec3df8f_18.actions ≠ [] ∧ e.scope check_75c11ec3df8f_18.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_75c11ec3df8f_18.actions, e.action s = .no) :=
  outcomes check_75c11ec3df8f_18 e
example : tests check_75c11ec3df8f_18 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《庆阳市禁牧条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c16f5c0453c21
原文节选
第六条（节选）　报刊、广播、电视、互联网等媒体应当积极开展禁牧公益宣传，加强舆论监督。
核对同一事项的多项行动记录
-/
def check_bfba18517205_6 : Rule :=
  ⟨"报刊、广播、电视、互联网等媒体应当", ["积极开展禁牧公益宣传", "加强舆论监督"]⟩
theorem rule_bfba18517205_6 (e : Evidence) :
    (review check_bfba18517205_6 e = .supported ↔
      check_bfba18517205_6.actions ≠ [] ∧ e.scope check_bfba18517205_6.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_bfba18517205_6.actions, e.action s = .yes) ∧
    (review check_bfba18517205_6 e = .gap ↔
      check_bfba18517205_6.actions ≠ [] ∧ e.scope check_bfba18517205_6.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_bfba18517205_6.actions, e.action s = .no) :=
  outcomes check_bfba18517205_6 e
example : tests check_bfba18517205_6 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
