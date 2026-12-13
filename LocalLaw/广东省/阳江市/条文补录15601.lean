import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《阳江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cb0c9785144
原文节选
第三十一条（节选）　加大对知识产权的保护力度，推动建立知识产权快速协同保护机制，健全知识产权纠纷多元化解决机制和知识产权维权援助机制。
地方行动与政策成效分开记录
-/
def check_04431e27f7f3_31 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加大"], "对知识产权的保护力度，推动建立知识产权快速协同保护机制，健全知识产权纠纷多元化解决机制和知识产权维权援助机制"⟩
theorem rule_04431e27f7f3_31 (e : Evidence) (f : String → Fact) :
    ((review check_04431e27f7f3_31 e).1 = .recorded ↔
      check_04431e27f7f3_31.verbs ≠ [] ∧ e.scope check_04431e27f7f3_31.context = .yes ∧
      e.sameSubject check_04431e27f7f3_31.subject = .yes ∧
      ∀ v ∈ check_04431e27f7f3_31.verbs, e.measure v check_04431e27f7f3_31.subject = .yes) ∧
    review check_04431e27f7f3_31 {e with outcome := f} = ((review check_04431e27f7f3_31 e).1, f check_04431e27f7f3_31.subject) :=
  ⟨recorded_iff check_04431e27f7f3_31 e, outcome_independent check_04431e27f7f3_31 e f⟩
example : tests check_04431e27f7f3_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
