import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《济宁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb
原文节选
第十八条（节选）　实行农村生活垃圾清理责任人制度。
地方行动与政策成效分开记录
-/
def check_83908b107ac3_18 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "农村生活垃圾清理责任人制度"⟩
theorem rule_83908b107ac3_18 (e : Evidence) (f : String → Fact) :
    ((review check_83908b107ac3_18 e).1 = .recorded ↔
      check_83908b107ac3_18.verbs ≠ [] ∧ e.scope check_83908b107ac3_18.context = .yes ∧
      e.sameSubject check_83908b107ac3_18.subject = .yes ∧
      ∀ v ∈ check_83908b107ac3_18.verbs, e.measure v check_83908b107ac3_18.subject = .yes) ∧
    review check_83908b107ac3_18 {e with outcome := f} = ((review check_83908b107ac3_18 e).1, f check_83908b107ac3_18.subject) :=
  ⟨recorded_iff check_83908b107ac3_18 e, outcome_independent check_83908b107ac3_18 e f⟩
example : tests check_83908b107ac3_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
