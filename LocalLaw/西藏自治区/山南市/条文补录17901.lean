import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第四十五条（节选）　雅鲁藏布江流域县（区）人民政府参照市级协作机制，建立相应的跨区域协作机制。
制度和政策行动的记录与成效分核
-/
def check_c45053ce1cc2_45 : Rule :=
  ⟨"雅鲁藏布江流域县（区）人民政府参照市级协作机制，", ["建立"], "相应的跨区域协作机制"⟩
theorem rule_c45053ce1cc2_45 (e : Evidence) (f : String → Fact) :
    ((review check_c45053ce1cc2_45 e).1 = .recorded ↔
      check_c45053ce1cc2_45.verbs ≠ [] ∧ e.scope check_c45053ce1cc2_45.context = .yes ∧
      e.sameSubject check_c45053ce1cc2_45.subject = .yes ∧
      ∀ v ∈ check_c45053ce1cc2_45.verbs, e.measure v check_c45053ce1cc2_45.subject = .yes) ∧
    review check_c45053ce1cc2_45 {e with outcome := f} = ((review check_c45053ce1cc2_45 e).1, f check_c45053ce1cc2_45.subject) :=
  ⟨recorded_iff check_c45053ce1cc2_45 e, outcome_independent check_c45053ce1cc2_45 e f⟩
example : tests check_c45053ce1cc2_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
