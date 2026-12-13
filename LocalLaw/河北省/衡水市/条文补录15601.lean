import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《衡水市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a
原文节选
第八条（节选）　推进区域养老服务一体化高质量发展，开展京津冀养老服务协同合作，促进养老服务资源要素自由流动，吸引周边地区的老年人来衡水市域养老。
地方行动与政策成效分开记录
-/
def check_43f60a68e5f4_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "区域养老服务一体化高质量发展，开展京津冀养老服务协同合作，促进养老服务资源要素自由流动，吸引周边地区的老年人来衡水市域养老"⟩
theorem rule_43f60a68e5f4_8 (e : Evidence) (f : String → Fact) :
    ((review check_43f60a68e5f4_8 e).1 = .recorded ↔
      check_43f60a68e5f4_8.verbs ≠ [] ∧ e.scope check_43f60a68e5f4_8.context = .yes ∧
      e.sameSubject check_43f60a68e5f4_8.subject = .yes ∧
      ∀ v ∈ check_43f60a68e5f4_8.verbs, e.measure v check_43f60a68e5f4_8.subject = .yes) ∧
    review check_43f60a68e5f4_8 {e with outcome := f} = ((review check_43f60a68e5f4_8 e).1, f check_43f60a68e5f4_8.subject) :=
  ⟨recorded_iff check_43f60a68e5f4_8 e, outcome_independent check_43f60a68e5f4_8 e f⟩
example : tests check_43f60a68e5f4_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
