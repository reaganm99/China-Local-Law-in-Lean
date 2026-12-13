import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《福州市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eea5dcc1223
原文节选
第七条（节选）　本市实行非物质文化遗产名录保护制度。
工作措施与目标分列核对
-/
def check_f3a21e21da68_7 : Rule :=
  ⟨"本市", ["实行"], "非物质文化遗产名录保护制度"⟩
theorem rule_f3a21e21da68_7 (e : Evidence) (f : String → Fact) :
    ((review check_f3a21e21da68_7 e).1 = .recorded ↔
      check_f3a21e21da68_7.verbs ≠ [] ∧ e.scope check_f3a21e21da68_7.context = .yes ∧
      e.sameSubject check_f3a21e21da68_7.subject = .yes ∧
      ∀ v ∈ check_f3a21e21da68_7.verbs, e.measure v check_f3a21e21da68_7.subject = .yes) ∧
    review check_f3a21e21da68_7 {e with outcome := f} = ((review check_f3a21e21da68_7 e).1, f check_f3a21e21da68_7.subject) :=
  ⟨recorded_iff check_f3a21e21da68_7 e, outcome_independent check_f3a21e21da68_7 e f⟩
example : tests check_f3a21e21da68_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
