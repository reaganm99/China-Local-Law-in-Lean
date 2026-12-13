import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《沧州市大运河文化遗产保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a8fbf3c646e
原文节选
第四条（节选）　大运河文化遗产实施整体性保护，发挥水利工程设施遗存的功能价值，保护大运河附属遗存，保持大运河相关遗产的传统格局和历史风貌，维护大运河的自然生态和景观环境。
地方治理明确措施的记录
-/
def check_123e0dc55969_4 : Rule :=
  ⟨"大运河文化遗产实施整体性保护，发挥水利工程设施遗存的功能价值，", ["保护"], "大运河附属遗存"⟩
theorem rule_123e0dc55969_4 (e : Evidence) (f : String → Fact) :
    ((review check_123e0dc55969_4 e).1 = .recorded ↔
      check_123e0dc55969_4.verbs ≠ [] ∧ e.scope check_123e0dc55969_4.context = .yes ∧
      e.sameSubject check_123e0dc55969_4.subject = .yes ∧
      ∀ v ∈ check_123e0dc55969_4.verbs, e.measure v check_123e0dc55969_4.subject = .yes) ∧
    review check_123e0dc55969_4 {e with outcome := f} = ((review check_123e0dc55969_4 e).1, f check_123e0dc55969_4.subject) :=
  ⟨recorded_iff check_123e0dc55969_4 e, outcome_independent check_123e0dc55969_4 e f⟩
example : tests check_123e0dc55969_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
