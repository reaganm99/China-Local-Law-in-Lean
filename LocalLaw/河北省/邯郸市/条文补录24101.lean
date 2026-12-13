import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《邯郸市水网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f49a0c96274a4
原文节选
第三十六条（节选）　市财政、价格、审计等部门要加强对水网水费和运行管理费的使用监督。
地方措施的行为与目标分别核实
-/
def check_f6018a5a9fe2_36 : Rule :=
  ⟨"市财政、价格、审计等部门要", ["加强"], "对水网水费和运行管理费的使用监督"⟩
theorem rule_f6018a5a9fe2_36 (e : Evidence) (f : String → Fact) :
    ((review check_f6018a5a9fe2_36 e).1 = .recorded ↔
      check_f6018a5a9fe2_36.verbs ≠ [] ∧ e.scope check_f6018a5a9fe2_36.context = .yes ∧
      e.sameSubject check_f6018a5a9fe2_36.subject = .yes ∧
      ∀ v ∈ check_f6018a5a9fe2_36.verbs, e.measure v check_f6018a5a9fe2_36.subject = .yes) ∧
    review check_f6018a5a9fe2_36 {e with outcome := f} = ((review check_f6018a5a9fe2_36 e).1, f check_f6018a5a9fe2_36.subject) :=
  ⟨recorded_iff check_f6018a5a9fe2_36 e, outcome_independent check_f6018a5a9fe2_36 e f⟩
example : tests check_f6018a5a9fe2_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
