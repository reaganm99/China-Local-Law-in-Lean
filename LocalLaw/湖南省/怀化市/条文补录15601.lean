import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《怀化市民族民间医药保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900fe20842b4c
原文节选
第十八条（节选）　鼓励民族民间医药与现代医学相结合，支持民族民间医药相关科学研究。
地方行动与政策成效分开记录
-/
def check_64dc73caf45f_18 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "民族民间医药与现代医学相结合，支持民族民间医药相关科学研究"⟩
theorem rule_64dc73caf45f_18 (e : Evidence) (f : String → Fact) :
    ((review check_64dc73caf45f_18 e).1 = .recorded ↔
      check_64dc73caf45f_18.verbs ≠ [] ∧ e.scope check_64dc73caf45f_18.context = .yes ∧
      e.sameSubject check_64dc73caf45f_18.subject = .yes ∧
      ∀ v ∈ check_64dc73caf45f_18.verbs, e.measure v check_64dc73caf45f_18.subject = .yes) ∧
    review check_64dc73caf45f_18 {e with outcome := f} = ((review check_64dc73caf45f_18 e).1, f check_64dc73caf45f_18.subject) :=
  ⟨recorded_iff check_64dc73caf45f_18 e, outcome_independent check_64dc73caf45f_18 e f⟩
example : tests check_64dc73caf45f_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《怀化市革命文物保护利用若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855c3201998f9d82711445
原文节选
第七条（节选）　鼓励革命文物所有人、使用人创新传播方式，利用移动客户端、网上纪念馆等传播形式，加强革命文物数字化展示利用。
地方行动与政策成效分开记录
-/
def check_632cbe3493c1_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "革命文物所有人、使用人创新传播方式，利用移动客户端、网上纪念馆等传播形式，加强革命文物数字化展示利用"⟩
theorem rule_632cbe3493c1_7 (e : Evidence) (f : String → Fact) :
    ((review check_632cbe3493c1_7 e).1 = .recorded ↔
      check_632cbe3493c1_7.verbs ≠ [] ∧ e.scope check_632cbe3493c1_7.context = .yes ∧
      e.sameSubject check_632cbe3493c1_7.subject = .yes ∧
      ∀ v ∈ check_632cbe3493c1_7.verbs, e.measure v check_632cbe3493c1_7.subject = .yes) ∧
    review check_632cbe3493c1_7 {e with outcome := f} = ((review check_632cbe3493c1_7 e).1, f check_632cbe3493c1_7.subject) :=
  ⟨recorded_iff check_632cbe3493c1_7 e, outcome_independent check_632cbe3493c1_7 e f⟩
example : tests check_632cbe3493c1_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
