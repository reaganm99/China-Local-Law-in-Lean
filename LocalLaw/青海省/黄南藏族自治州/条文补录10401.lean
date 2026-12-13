import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《黄南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b56bd8a126a6
原文节选
第九条（节选）　自治州人民代表大会及其常务委员会加强对立法工作的组织协调，发挥在立法工作中的主导作用。
工作措施与目标分列核对
-/
def check_79f67560119f_9 : Rule :=
  ⟨"自治州人民代表大会及其常务委员会", ["加强"], "对立法工作的组织协调，发挥在立法工作中的主导作用"⟩
theorem rule_79f67560119f_9 (e : Evidence) (f : String → Fact) :
    ((review check_79f67560119f_9 e).1 = .recorded ↔
      check_79f67560119f_9.verbs ≠ [] ∧ e.scope check_79f67560119f_9.context = .yes ∧
      e.sameSubject check_79f67560119f_9.subject = .yes ∧
      ∀ v ∈ check_79f67560119f_9.verbs, e.measure v check_79f67560119f_9.subject = .yes) ∧
    review check_79f67560119f_9 {e with outcome := f} = ((review check_79f67560119f_9 e).1, f check_79f67560119f_9.subject) :=
  ⟨recorded_iff check_79f67560119f_9 e, outcome_independent check_79f67560119f_9 e f⟩
example : tests check_79f67560119f_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
