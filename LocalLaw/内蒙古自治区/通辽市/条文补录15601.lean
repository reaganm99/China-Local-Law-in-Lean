import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《通辽市城市行道树管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019dadad18bc01f7
原文节选
第十条（节选）　鼓励公民、法人和其他组织以投资、捐资、认养等方式，参与行道树建设和养护工作。
地方行动与政策成效分开记录
-/
def check_d6cce980cd24_10 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "公民、法人和其他组织以投资、捐资、认养等方式，参与行道树建设和养护工作"⟩
theorem rule_d6cce980cd24_10 (e : Evidence) (f : String → Fact) :
    ((review check_d6cce980cd24_10 e).1 = .recorded ↔
      check_d6cce980cd24_10.verbs ≠ [] ∧ e.scope check_d6cce980cd24_10.context = .yes ∧
      e.sameSubject check_d6cce980cd24_10.subject = .yes ∧
      ∀ v ∈ check_d6cce980cd24_10.verbs, e.measure v check_d6cce980cd24_10.subject = .yes) ∧
    review check_d6cce980cd24_10 {e with outcome := f} = ((review check_d6cce980cd24_10 e).1, f check_d6cce980cd24_10.subject) :=
  ⟨recorded_iff check_d6cce980cd24_10 e, outcome_independent check_d6cce980cd24_10 e f⟩
example : tests check_d6cce980cd24_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
