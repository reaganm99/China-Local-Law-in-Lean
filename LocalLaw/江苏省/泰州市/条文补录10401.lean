import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文节选
第二十一条（节选）　鼓励和支持企业自主研发和自主创新，加大知识产权投入，支持企业知识产权海内外布局。
两项措施逐项核对
-/
def check_b18b82cdcd80_21 : Rule :=
  ⟨"", ["鼓励", "支持"], "企业自主研发和自主创新，加大知识产权投入，支持企业知识产权海内外布局"⟩
theorem rule_b18b82cdcd80_21 (e : Evidence) (f : String → Fact) :
    ((review check_b18b82cdcd80_21 e).1 = .recorded ↔
      check_b18b82cdcd80_21.verbs ≠ [] ∧ e.scope check_b18b82cdcd80_21.context = .yes ∧
      e.sameSubject check_b18b82cdcd80_21.subject = .yes ∧
      ∀ v ∈ check_b18b82cdcd80_21.verbs, e.measure v check_b18b82cdcd80_21.subject = .yes) ∧
    review check_b18b82cdcd80_21 {e with outcome := f} = ((review check_b18b82cdcd80_21 e).1, f check_b18b82cdcd80_21.subject) :=
  ⟨recorded_iff check_b18b82cdcd80_21 e, outcome_independent check_b18b82cdcd80_21 e f⟩
example : tests check_b18b82cdcd80_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
