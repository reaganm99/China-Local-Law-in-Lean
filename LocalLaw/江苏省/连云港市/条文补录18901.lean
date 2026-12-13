import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《连云港市海岛保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cad1f8b444221
原文节选
第二十三条（节选）　维护开山岛及其周边的砚台石、大狮礁、小狮礁和船山等岛屿群体生态系统的完整性。
专门事项的工作原则与地方行动
-/
def check_6cff3ba4926c_23 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["维护"], "开山岛及其周边的砚台石、大狮礁、小狮礁和船山等岛屿群体生态系统的完整性"⟩
theorem rule_6cff3ba4926c_23 (e : Evidence) (f : String → Fact) :
    ((review check_6cff3ba4926c_23 e).1 = .recorded ↔
      check_6cff3ba4926c_23.verbs ≠ [] ∧ e.scope check_6cff3ba4926c_23.context = .yes ∧
      e.sameSubject check_6cff3ba4926c_23.subject = .yes ∧
      ∀ v ∈ check_6cff3ba4926c_23.verbs, e.measure v check_6cff3ba4926c_23.subject = .yes) ∧
    review check_6cff3ba4926c_23 {e with outcome := f} = ((review check_6cff3ba4926c_23 e).1, f check_6cff3ba4926c_23.subject) :=
  ⟨recorded_iff check_6cff3ba4926c_23 e, outcome_independent check_6cff3ba4926c_23 e f⟩
example : tests check_6cff3ba4926c_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
