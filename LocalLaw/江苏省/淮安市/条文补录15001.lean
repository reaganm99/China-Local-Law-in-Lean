import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《淮安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08439b0782fa8
原文节选
第十五条（节选）　鼓励推广使用清洁能源动力船舶。
工作措施与目标分列核对
-/
def check_6d9eb4f7537e_15 : Rule :=
  ⟨"", ["鼓励"], "推广使用清洁能源动力船舶"⟩
theorem rule_6d9eb4f7537e_15 (e : Evidence) (f : String → Fact) :
    ((review check_6d9eb4f7537e_15 e).1 = .recorded ↔
      check_6d9eb4f7537e_15.verbs ≠ [] ∧ e.scope check_6d9eb4f7537e_15.context = .yes ∧
      e.sameSubject check_6d9eb4f7537e_15.subject = .yes ∧
      ∀ v ∈ check_6d9eb4f7537e_15.verbs, e.measure v check_6d9eb4f7537e_15.subject = .yes) ∧
    review check_6d9eb4f7537e_15 {e with outcome := f} = ((review check_6d9eb4f7537e_15 e).1, f check_6d9eb4f7537e_15.subject) :=
  ⟨recorded_iff check_6d9eb4f7537e_15 e, outcome_independent check_6d9eb4f7537e_15 e f⟩
example : tests check_6d9eb4f7537e_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
