import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《十堰市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e36087c7166
原文节选
第二十六条（节选）　中心城区范围内破损山体修复治理工作坚持实行“谁管理谁负责、谁开发谁修复、谁破坏谁治理”的责任机制。
制度实行的事项与前提
-/
def check_7adbee12c46d_26 : Rule :=
  ⟨"中心城区范围内破损山体修复治理工作坚持", ["实行"], "“谁管理谁负责、谁开发谁修复、谁破坏谁治理”的责任机制"⟩
theorem rule_7adbee12c46d_26 (e : Evidence) (f : String → Fact) :
    ((review check_7adbee12c46d_26 e).1 = .recorded ↔
      check_7adbee12c46d_26.verbs ≠ [] ∧ e.scope check_7adbee12c46d_26.context = .yes ∧
      e.sameSubject check_7adbee12c46d_26.subject = .yes ∧
      ∀ v ∈ check_7adbee12c46d_26.verbs, e.measure v check_7adbee12c46d_26.subject = .yes) ∧
    review check_7adbee12c46d_26 {e with outcome := f} = ((review check_7adbee12c46d_26 e).1, f check_7adbee12c46d_26.subject) :=
  ⟨recorded_iff check_7adbee12c46d_26 e, outcome_independent check_7adbee12c46d_26 e f⟩
example : tests check_7adbee12c46d_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
