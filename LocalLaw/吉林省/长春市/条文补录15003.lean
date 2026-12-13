import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第十八条（节选）　支持开展绿色低碳技术开发，加速推进碳达峰和碳中和。
工作措施与目标分列核对
-/
def check_61cff7ee9619_18 : Rule :=
  ⟨"", ["支持"], "开展绿色低碳技术开发，加速推进碳达峰和碳中和"⟩
theorem rule_61cff7ee9619_18 (e : Evidence) (f : String → Fact) :
    ((review check_61cff7ee9619_18 e).1 = .recorded ↔
      check_61cff7ee9619_18.verbs ≠ [] ∧ e.scope check_61cff7ee9619_18.context = .yes ∧
      e.sameSubject check_61cff7ee9619_18.subject = .yes ∧
      ∀ v ∈ check_61cff7ee9619_18.verbs, e.measure v check_61cff7ee9619_18.subject = .yes) ∧
    review check_61cff7ee9619_18 {e with outcome := f} = ((review check_61cff7ee9619_18 e).1, f check_61cff7ee9619_18.subject) :=
  ⟨recorded_iff check_61cff7ee9619_18 e, outcome_independent check_61cff7ee9619_18 e f⟩
example : tests check_61cff7ee9619_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
