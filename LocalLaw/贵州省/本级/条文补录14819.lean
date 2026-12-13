import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《贵州省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf23b98e3f2a
原文节选
第十四条（节选）　省人民政府信息化行政主管部门组织建立政务信息资源目录，规范行政机关采集政务信息的活动，避免重复采集政务信息资源目录内的信息，促进资源的共享和互联互通。
工作措施与目标分列核对
-/
def check_ad01ba2e01b0_14 : Rule :=
  ⟨"省人民政府信息化行政主管部门", ["组织"], "建立政务信息资源目录，规范行政机关采集政务信息的活动，避免重复采集政务信息资源目录内的信息，促进资源的共享和互联互通"⟩
theorem rule_ad01ba2e01b0_14 (e : Evidence) (f : String → Fact) :
    ((review check_ad01ba2e01b0_14 e).1 = .recorded ↔
      check_ad01ba2e01b0_14.verbs ≠ [] ∧ e.scope check_ad01ba2e01b0_14.context = .yes ∧
      e.sameSubject check_ad01ba2e01b0_14.subject = .yes ∧
      ∀ v ∈ check_ad01ba2e01b0_14.verbs, e.measure v check_ad01ba2e01b0_14.subject = .yes) ∧
    review check_ad01ba2e01b0_14 {e with outcome := f} = ((review check_ad01ba2e01b0_14 e).1, f check_ad01ba2e01b0_14.subject) :=
  ⟨recorded_iff check_ad01ba2e01b0_14 e, outcome_independent check_ad01ba2e01b0_14 e f⟩
example : tests check_ad01ba2e01b0_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
