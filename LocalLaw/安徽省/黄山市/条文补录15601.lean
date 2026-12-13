import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《黄山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b849b30484182
原文节选
第十九条（节选）　建立惠企政策“免申即享”、“即申即享”制度。
地方行动与政策成效分开记录
-/
def check_8c9207a71c16_19 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "惠企政策“免申即享”、“即申即享”制度"⟩
theorem rule_8c9207a71c16_19 (e : Evidence) (f : String → Fact) :
    ((review check_8c9207a71c16_19 e).1 = .recorded ↔
      check_8c9207a71c16_19.verbs ≠ [] ∧ e.scope check_8c9207a71c16_19.context = .yes ∧
      e.sameSubject check_8c9207a71c16_19.subject = .yes ∧
      ∀ v ∈ check_8c9207a71c16_19.verbs, e.measure v check_8c9207a71c16_19.subject = .yes) ∧
    review check_8c9207a71c16_19 {e with outcome := f} = ((review check_8c9207a71c16_19 e).1, f check_8c9207a71c16_19.subject) :=
  ⟨recorded_iff check_8c9207a71c16_19 e, outcome_independent check_8c9207a71c16_19 e f⟩
example : tests check_8c9207a71c16_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
