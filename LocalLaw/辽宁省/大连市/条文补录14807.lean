import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《大连市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c51a155b0350
原文节选
第十八条（节选）　鼓励志愿者、志愿服务组织和其他社会组织依法开展控制吸烟宣传教育活动，为吸烟者提供戒烟帮助，对控制吸烟工作提出意见和建议。
工作措施与目标分列核对
-/
def check_5201e509f8de_18 : Rule :=
  ⟨"", ["鼓励"], "志愿者、志愿服务组织和其他社会组织依法开展控制吸烟宣传教育活动，为吸烟者提供戒烟帮助，对控制吸烟工作提出意见和建议"⟩
theorem rule_5201e509f8de_18 (e : Evidence) (f : String → Fact) :
    ((review check_5201e509f8de_18 e).1 = .recorded ↔
      check_5201e509f8de_18.verbs ≠ [] ∧ e.scope check_5201e509f8de_18.context = .yes ∧
      e.sameSubject check_5201e509f8de_18.subject = .yes ∧
      ∀ v ∈ check_5201e509f8de_18.verbs, e.measure v check_5201e509f8de_18.subject = .yes) ∧
    review check_5201e509f8de_18 {e with outcome := f} = ((review check_5201e509f8de_18 e).1, f check_5201e509f8de_18.subject) :=
  ⟨recorded_iff check_5201e509f8de_18 e, outcome_independent check_5201e509f8de_18 e f⟩
example : tests check_5201e509f8de_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
