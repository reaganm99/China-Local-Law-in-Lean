import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《大连市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa57932ee34b2
原文节选
第十六条（节选）　本市建立统一的基层智慧治理平台，在整合现有城乡社区信息资源的基础上，实现基层党建、社区治理、应急处置、矛盾纠纷排查化解等系统功能，以数据赋能提升基层治理水平。
地方措施的行为与目标分别核实
-/
def check_39094a5725f9_16 : Rule :=
  ⟨"本市", ["建立"], "统一的基层智慧治理平台，在整合现有城乡社区信息资源的基础上，实现基层党建、社区治理、应急处置、矛盾纠纷排查化解等系统功能，以数据赋能提升基层治理水平"⟩
theorem rule_39094a5725f9_16 (e : Evidence) (f : String → Fact) :
    ((review check_39094a5725f9_16 e).1 = .recorded ↔
      check_39094a5725f9_16.verbs ≠ [] ∧ e.scope check_39094a5725f9_16.context = .yes ∧
      e.sameSubject check_39094a5725f9_16.subject = .yes ∧
      ∀ v ∈ check_39094a5725f9_16.verbs, e.measure v check_39094a5725f9_16.subject = .yes) ∧
    review check_39094a5725f9_16 {e with outcome := f} = ((review check_39094a5725f9_16 e).1, f check_39094a5725f9_16.subject) :=
  ⟨recorded_iff check_39094a5725f9_16 e, outcome_independent check_39094a5725f9_16 e f⟩
example : tests check_39094a5725f9_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
