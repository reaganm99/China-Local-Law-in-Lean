import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《杭州市淳安特别生态功能区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfa6cb05ac5
原文节选
第十八条（节选）　鼓励船舶使用清洁能源，推广使用纯电动船舶和天然气船舶，采取禁限行等措施，限制高排放船舶使用。
工作措施与目标分列核对
-/
def check_a1529ebaba4b_18 : Rule :=
  ⟨"", ["鼓励"], "船舶使用清洁能源，推广使用纯电动船舶和天然气船舶，采取禁限行等措施，限制高排放船舶使用"⟩
theorem rule_a1529ebaba4b_18 (e : Evidence) (f : String → Fact) :
    ((review check_a1529ebaba4b_18 e).1 = .recorded ↔
      check_a1529ebaba4b_18.verbs ≠ [] ∧ e.scope check_a1529ebaba4b_18.context = .yes ∧
      e.sameSubject check_a1529ebaba4b_18.subject = .yes ∧
      ∀ v ∈ check_a1529ebaba4b_18.verbs, e.measure v check_a1529ebaba4b_18.subject = .yes) ∧
    review check_a1529ebaba4b_18 {e with outcome := f} = ((review check_a1529ebaba4b_18 e).1, f check_a1529ebaba4b_18.subject) :=
  ⟨recorded_iff check_a1529ebaba4b_18 e, outcome_independent check_a1529ebaba4b_18 e f⟩
example : tests check_a1529ebaba4b_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
