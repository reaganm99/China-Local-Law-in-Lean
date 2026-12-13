import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《阜新市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b4ab87395ef1
原文节选
第二十七条（节选）　树立阜新厚道热情的城市形象和人文气质，弘扬忠诚厚道、诚实守信、淳朴包容的阜新文化，形成秉厚道、讲诚信、守信用的社会氛围。
地方治理明确措施的记录
-/
def check_be9b4bb2d1ff_27 : Rule :=
  ⟨"树立阜新厚道热情的城市形象和人文气质，", ["弘扬"], "忠诚厚道、诚实守信、淳朴包容的阜新文化"⟩
theorem rule_be9b4bb2d1ff_27 (e : Evidence) (f : String → Fact) :
    ((review check_be9b4bb2d1ff_27 e).1 = .recorded ↔
      check_be9b4bb2d1ff_27.verbs ≠ [] ∧ e.scope check_be9b4bb2d1ff_27.context = .yes ∧
      e.sameSubject check_be9b4bb2d1ff_27.subject = .yes ∧
      ∀ v ∈ check_be9b4bb2d1ff_27.verbs, e.measure v check_be9b4bb2d1ff_27.subject = .yes) ∧
    review check_be9b4bb2d1ff_27 {e with outcome := f} = ((review check_be9b4bb2d1ff_27 e).1, f check_be9b4bb2d1ff_27.subject) :=
  ⟨recorded_iff check_be9b4bb2d1ff_27 e, outcome_independent check_be9b4bb2d1ff_27 e f⟩
example : tests check_be9b4bb2d1ff_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
