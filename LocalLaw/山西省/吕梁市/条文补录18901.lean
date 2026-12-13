import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《吕梁市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c4d4bdf68f6
原文节选
第三条（节选）　水土保持工作实行预防为主、保护优先，科学规划、综合治理，因地制宜、突出重点，强化管护、损害担责的原则。
专门事项的工作原则与地方行动
-/
def check_c433522ff25f_3 : Rule :=
  ⟨"水土保持工作", ["实行"], "预防为主、保护优先，科学规划、综合治理，因地制宜、突出重点，强化管护、损害担责的原则"⟩
theorem rule_c433522ff25f_3 (e : Evidence) (f : String → Fact) :
    ((review check_c433522ff25f_3 e).1 = .recorded ↔
      check_c433522ff25f_3.verbs ≠ [] ∧ e.scope check_c433522ff25f_3.context = .yes ∧
      e.sameSubject check_c433522ff25f_3.subject = .yes ∧
      ∀ v ∈ check_c433522ff25f_3.verbs, e.measure v check_c433522ff25f_3.subject = .yes) ∧
    review check_c433522ff25f_3 {e with outcome := f} = ((review check_c433522ff25f_3 e).1, f check_c433522ff25f_3.subject) :=
  ⟨recorded_iff check_c433522ff25f_3 e, outcome_independent check_c433522ff25f_3 e f⟩
example : tests check_c433522ff25f_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
