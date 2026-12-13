import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《肇庆市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067d7e6e4966
原文节选
第四条（节选）　城市生活垃圾分类管理遵循政府推动、全民参与、统筹规划、因地制宜、简便易行的原则，实行生活垃圾减量化、资源化、无害化控制和管理。
制度和政策行动的记录与成效分核
-/
def check_6b16d6615c3e_4 : Rule :=
  ⟨"城市生活垃圾分类管理", ["遵循"], "政府推动、全民参与、统筹规划、因地制宜、简便易行的原则，实行生活垃圾减量化、资源化、无害化控制和管理"⟩
theorem rule_6b16d6615c3e_4 (e : Evidence) (f : String → Fact) :
    ((review check_6b16d6615c3e_4 e).1 = .recorded ↔
      check_6b16d6615c3e_4.verbs ≠ [] ∧ e.scope check_6b16d6615c3e_4.context = .yes ∧
      e.sameSubject check_6b16d6615c3e_4.subject = .yes ∧
      ∀ v ∈ check_6b16d6615c3e_4.verbs, e.measure v check_6b16d6615c3e_4.subject = .yes) ∧
    review check_6b16d6615c3e_4 {e with outcome := f} = ((review check_6b16d6615c3e_4 e).1, f check_6b16d6615c3e_4.subject) :=
  ⟨recorded_iff check_6b16d6615c3e_4 e, outcome_independent check_6b16d6615c3e_4 e f⟩
example : tests check_6b16d6615c3e_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
