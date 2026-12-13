import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《阿坝藏族羌族自治州藏语言文字条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656b1486e60834
原文节选
第十二条（节选）　自治州应当规范藏文社会用字。
工作措施与目标分列核对
-/
def check_13bff76714e9_12 : Rule :=
  ⟨"自治州应当", ["规范"], "藏文社会用字"⟩
theorem rule_13bff76714e9_12 (e : Evidence) (f : String → Fact) :
    ((review check_13bff76714e9_12 e).1 = .recorded ↔
      check_13bff76714e9_12.verbs ≠ [] ∧ e.scope check_13bff76714e9_12.context = .yes ∧
      e.sameSubject check_13bff76714e9_12.subject = .yes ∧
      ∀ v ∈ check_13bff76714e9_12.verbs, e.measure v check_13bff76714e9_12.subject = .yes) ∧
    review check_13bff76714e9_12 {e with outcome := f} = ((review check_13bff76714e9_12 e).1, f check_13bff76714e9_12.subject) :=
  ⟨recorded_iff check_13bff76714e9_12 e, outcome_independent check_13bff76714e9_12 e f⟩
example : tests check_13bff76714e9_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
