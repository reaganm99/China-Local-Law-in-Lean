import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《汕尾市海砂资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b35344d12df
原文节选
第二十四条（节选）　鼓励多渠道筹措资金，用于海洋生态环境保护、修复和补偿。
工作措施与目标分列核对
-/
def check_6e496d53be81_24 : Rule :=
  ⟨"", ["鼓励"], "多渠道筹措资金，用于海洋生态环境保护、修复和补偿"⟩
theorem rule_6e496d53be81_24 (e : Evidence) (f : String → Fact) :
    ((review check_6e496d53be81_24 e).1 = .recorded ↔
      check_6e496d53be81_24.verbs ≠ [] ∧ e.scope check_6e496d53be81_24.context = .yes ∧
      e.sameSubject check_6e496d53be81_24.subject = .yes ∧
      ∀ v ∈ check_6e496d53be81_24.verbs, e.measure v check_6e496d53be81_24.subject = .yes) ∧
    review check_6e496d53be81_24 {e with outcome := f} = ((review check_6e496d53be81_24 e).1, f check_6e496d53be81_24.subject) :=
  ⟨recorded_iff check_6e496d53be81_24 e, outcome_independent check_6e496d53be81_24 e f⟩
example : tests check_6e496d53be81_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
