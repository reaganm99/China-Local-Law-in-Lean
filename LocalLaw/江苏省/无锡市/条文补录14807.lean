import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第十三条（节选）　鼓励其他企业投保环境污染责任保险。
工作措施与目标分列核对
-/
def check_163d6b0a7b41_13 : Rule :=
  ⟨"", ["鼓励"], "其他企业投保环境污染责任保险"⟩
theorem rule_163d6b0a7b41_13 (e : Evidence) (f : String → Fact) :
    ((review check_163d6b0a7b41_13 e).1 = .recorded ↔
      check_163d6b0a7b41_13.verbs ≠ [] ∧ e.scope check_163d6b0a7b41_13.context = .yes ∧
      e.sameSubject check_163d6b0a7b41_13.subject = .yes ∧
      ∀ v ∈ check_163d6b0a7b41_13.verbs, e.measure v check_163d6b0a7b41_13.subject = .yes) ∧
    review check_163d6b0a7b41_13 {e with outcome := f} = ((review check_163d6b0a7b41_13 e).1, f check_163d6b0a7b41_13.subject) :=
  ⟨recorded_iff check_163d6b0a7b41_13 e, outcome_independent check_163d6b0a7b41_13 e f⟩
example : tests check_163d6b0a7b41_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
