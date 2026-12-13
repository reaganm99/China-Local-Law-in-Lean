import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《岳阳市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d31014da21790
原文节选
第七条（节选）　推动机动车停车的智能化、信息化建设，促进停车与互联网融合发展，提高停车服务、管理和执法的科技化水平。
地方行动与政策成效分开记录
-/
def check_32942594e3c1_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "机动车停车的智能化、信息化建设，促进停车与互联网融合发展，提高停车服务、管理和执法的科技化水平"⟩
theorem rule_32942594e3c1_7 (e : Evidence) (f : String → Fact) :
    ((review check_32942594e3c1_7 e).1 = .recorded ↔
      check_32942594e3c1_7.verbs ≠ [] ∧ e.scope check_32942594e3c1_7.context = .yes ∧
      e.sameSubject check_32942594e3c1_7.subject = .yes ∧
      ∀ v ∈ check_32942594e3c1_7.verbs, e.measure v check_32942594e3c1_7.subject = .yes) ∧
    review check_32942594e3c1_7 {e with outcome := f} = ((review check_32942594e3c1_7 e).1, f check_32942594e3c1_7.subject) :=
  ⟨recorded_iff check_32942594e3c1_7 e, outcome_independent check_32942594e3c1_7 e f⟩
example : tests check_32942594e3c1_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
