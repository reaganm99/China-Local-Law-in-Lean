import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《阿坝藏族羌族自治州红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0
原文节选
第十二条（节选）　自治州、县（市）承担红色资源保护传承指导工作的机构，会同有关主管部门定期开展红色资源普查和专项调查工作，及时掌握红色资源保存状况和保护需求，并收集整理文字、数据、图片、视频等有关资料，建立红色资源档案。
地方治理明确措施的记录
-/
def check_2f393b72f51d_12 : Rule :=
  ⟨"自治州、县（市）承担红色资源保护传承指导工作的机构，会同有关主管部门定期", ["开展"], "红色资源普查和专项调查工作"⟩
theorem rule_2f393b72f51d_12 (e : Evidence) (f : String → Fact) :
    ((review check_2f393b72f51d_12 e).1 = .recorded ↔
      check_2f393b72f51d_12.verbs ≠ [] ∧ e.scope check_2f393b72f51d_12.context = .yes ∧
      e.sameSubject check_2f393b72f51d_12.subject = .yes ∧
      ∀ v ∈ check_2f393b72f51d_12.verbs, e.measure v check_2f393b72f51d_12.subject = .yes) ∧
    review check_2f393b72f51d_12 {e with outcome := f} = ((review check_2f393b72f51d_12 e).1, f check_2f393b72f51d_12.subject) :=
  ⟨recorded_iff check_2f393b72f51d_12 e, outcome_independent check_2f393b72f51d_12 e f⟩
example : tests check_2f393b72f51d_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
