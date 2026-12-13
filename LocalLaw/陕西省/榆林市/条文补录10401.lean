import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《榆林市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb0e03131bda
原文节选
第七条（节选）　本市推行环境卫生作业服务的市场化和社会化，引导社会资本参与环境卫生设施的建设，鼓励单位和个人兴办环境卫生服务企业。
工作措施与目标分列核对
-/
def check_58291c31fa99_7 : Rule :=
  ⟨"本市", ["推行"], "环境卫生作业服务的市场化和社会化，引导社会资本参与环境卫生设施的建设，鼓励单位和个人兴办环境卫生服务企业"⟩
theorem rule_58291c31fa99_7 (e : Evidence) (f : String → Fact) :
    ((review check_58291c31fa99_7 e).1 = .recorded ↔
      check_58291c31fa99_7.verbs ≠ [] ∧ e.scope check_58291c31fa99_7.context = .yes ∧
      e.sameSubject check_58291c31fa99_7.subject = .yes ∧
      ∀ v ∈ check_58291c31fa99_7.verbs, e.measure v check_58291c31fa99_7.subject = .yes) ∧
    review check_58291c31fa99_7 {e with outcome := f} = ((review check_58291c31fa99_7 e).1, f check_58291c31fa99_7.subject) :=
  ⟨recorded_iff check_58291c31fa99_7 e, outcome_independent check_58291c31fa99_7 e f⟩
example : tests check_58291c31fa99_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《榆林市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcbc97a4e2e
原文节选
第七条（节选）　本市有序推进停车服务、管理和执法的智能化、信息化建设，促进互联网技术的融合应用，提升服务水平。
工作措施与目标分列核对
-/
def check_1e93dbdc540a_7 : Rule :=
  ⟨"本市有序", ["推进"], "停车服务、管理和执法的智能化、信息化建设，促进互联网技术的融合应用，提升服务水平"⟩
theorem rule_1e93dbdc540a_7 (e : Evidence) (f : String → Fact) :
    ((review check_1e93dbdc540a_7 e).1 = .recorded ↔
      check_1e93dbdc540a_7.verbs ≠ [] ∧ e.scope check_1e93dbdc540a_7.context = .yes ∧
      e.sameSubject check_1e93dbdc540a_7.subject = .yes ∧
      ∀ v ∈ check_1e93dbdc540a_7.verbs, e.measure v check_1e93dbdc540a_7.subject = .yes) ∧
    review check_1e93dbdc540a_7 {e with outcome := f} = ((review check_1e93dbdc540a_7 e).1, f check_1e93dbdc540a_7.subject) :=
  ⟨recorded_iff check_1e93dbdc540a_7 e, outcome_independent check_1e93dbdc540a_7 e f⟩
example : tests check_1e93dbdc540a_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
