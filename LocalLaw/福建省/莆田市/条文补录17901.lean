import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《莆田市东圳库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05581c8ac26f1
原文节选
第二十九条（节选）　东圳库区水环境保护工作实行库长制。
制度和政策行动的记录与成效分核
-/
def check_e06f906e2bcf_29 : Rule :=
  ⟨"东圳库区水环境保护工作", ["实行"], "库长制"⟩
theorem rule_e06f906e2bcf_29 (e : Evidence) (f : String → Fact) :
    ((review check_e06f906e2bcf_29 e).1 = .recorded ↔
      check_e06f906e2bcf_29.verbs ≠ [] ∧ e.scope check_e06f906e2bcf_29.context = .yes ∧
      e.sameSubject check_e06f906e2bcf_29.subject = .yes ∧
      ∀ v ∈ check_e06f906e2bcf_29.verbs, e.measure v check_e06f906e2bcf_29.subject = .yes) ∧
    review check_e06f906e2bcf_29 {e with outcome := f} = ((review check_e06f906e2bcf_29 e).1, f check_e06f906e2bcf_29.subject) :=
  ⟨recorded_iff check_e06f906e2bcf_29 e, outcome_independent check_e06f906e2bcf_29 e f⟩
example : tests check_e06f906e2bcf_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
