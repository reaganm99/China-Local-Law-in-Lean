import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《海北藏族自治州生态环境保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a833159fa6e91
原文节选
第二十三条（节选）　生态修复应当坚持系统治理，采取自然恢复为主、自然恢复与人工修复相结合的方式，提高生态系统自我调节能力，保障生态系统的连通性、稳定性和完整性。
核对同一事项的多项行动记录
-/
def check_5f7d6001e15f_23 : Rule :=
  ⟨"生态修复应当", ["坚持系统治理", "采取自然恢复为主、自然恢复与人工修复相结合的方式", "提高生态系统自我调节能力", "保障生态系统的连通性、稳定性和完整性"]⟩
theorem rule_5f7d6001e15f_23 (e : Evidence) :
    (review check_5f7d6001e15f_23 e = .supported ↔
      check_5f7d6001e15f_23.actions ≠ [] ∧ e.scope check_5f7d6001e15f_23.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5f7d6001e15f_23.actions, e.action s = .yes) ∧
    (review check_5f7d6001e15f_23 e = .gap ↔
      check_5f7d6001e15f_23.actions ≠ [] ∧ e.scope check_5f7d6001e15f_23.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5f7d6001e15f_23.actions, e.action s = .no) :=
  outcomes check_5f7d6001e15f_23 e
example : tests check_5f7d6001e15f_23 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
