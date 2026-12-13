import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《安顺市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e23a0973ee
原文节选
第十七条（节选）　鼓励和推行屋顶绿化、墙体绿化、阳台绿化、窗台绿化、棚架绿化等多种形式的立体绿化。
两项措施逐项核对
-/
def check_f5f96acfdd47_17 : Rule :=
  ⟨"", ["鼓励", "推行"], "屋顶绿化、墙体绿化、阳台绿化、窗台绿化、棚架绿化等多种形式的立体绿化"⟩
theorem rule_f5f96acfdd47_17 (e : Evidence) (f : String → Fact) :
    ((review check_f5f96acfdd47_17 e).1 = .recorded ↔
      check_f5f96acfdd47_17.verbs ≠ [] ∧ e.scope check_f5f96acfdd47_17.context = .yes ∧
      e.sameSubject check_f5f96acfdd47_17.subject = .yes ∧
      ∀ v ∈ check_f5f96acfdd47_17.verbs, e.measure v check_f5f96acfdd47_17.subject = .yes) ∧
    review check_f5f96acfdd47_17 {e with outcome := f} = ((review check_f5f96acfdd47_17 e).1, f check_f5f96acfdd47_17.subject) :=
  ⟨recorded_iff check_f5f96acfdd47_17 e, outcome_independent check_f5f96acfdd47_17 e f⟩
example : tests check_f5f96acfdd47_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
