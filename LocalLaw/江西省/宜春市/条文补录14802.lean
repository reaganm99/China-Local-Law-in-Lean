import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文节选
第三十八条（节选）　鼓励物业服务人拓展服务范围，为业主提供专有部分专项服务或者特约服务工作。
工作措施与目标分列核对
-/
def check_a7d2d527fada_38 : Rule :=
  ⟨"", ["鼓励"], "物业服务人拓展服务范围，为业主提供专有部分专项服务或者特约服务工作"⟩
theorem rule_a7d2d527fada_38 (e : Evidence) (f : String → Fact) :
    ((review check_a7d2d527fada_38 e).1 = .recorded ↔
      check_a7d2d527fada_38.verbs ≠ [] ∧ e.scope check_a7d2d527fada_38.context = .yes ∧
      e.sameSubject check_a7d2d527fada_38.subject = .yes ∧
      ∀ v ∈ check_a7d2d527fada_38.verbs, e.measure v check_a7d2d527fada_38.subject = .yes) ∧
    review check_a7d2d527fada_38 {e with outcome := f} = ((review check_a7d2d527fada_38 e).1, f check_a7d2d527fada_38.subject) :=
  ⟨recorded_iff check_a7d2d527fada_38 e, outcome_independent check_a7d2d527fada_38 e f⟩
example : tests check_a7d2d527fada_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
