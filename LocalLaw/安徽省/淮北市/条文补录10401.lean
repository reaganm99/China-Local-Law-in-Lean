import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《淮北市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf726276071
原文节选
第十九条（节选）　市、县（区）人民政府应当建立政务数据资源管理和信息共享应用工作机制，实行政务数据资源统一目录管理，做到共享为常态、不共享为例外。
工作措施与目标分列核对
-/
def check_10063d1d9c6d_19 : Rule :=
  ⟨"市、县（区）人民政府应当", ["建立"], "政务数据资源管理和信息共享应用工作机制，实行政务数据资源统一目录管理，做到共享为常态、不共享为例外"⟩
theorem rule_10063d1d9c6d_19 (e : Evidence) (f : String → Fact) :
    ((review check_10063d1d9c6d_19 e).1 = .recorded ↔
      check_10063d1d9c6d_19.verbs ≠ [] ∧ e.scope check_10063d1d9c6d_19.context = .yes ∧
      e.sameSubject check_10063d1d9c6d_19.subject = .yes ∧
      ∀ v ∈ check_10063d1d9c6d_19.verbs, e.measure v check_10063d1d9c6d_19.subject = .yes) ∧
    review check_10063d1d9c6d_19 {e with outcome := f} = ((review check_10063d1d9c6d_19 e).1, f check_10063d1d9c6d_19.subject) :=
  ⟨recorded_iff check_10063d1d9c6d_19 e, outcome_independent check_10063d1d9c6d_19 e f⟩
example : tests check_10063d1d9c6d_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
