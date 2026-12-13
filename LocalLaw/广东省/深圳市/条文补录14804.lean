import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文节选
第四十三条（节选）　鼓励企业充分利用网络信息手段，建立资源综合利用电子商务市场。
工作措施与目标分列核对
-/
def check_b8df6aa54308_43 : Rule :=
  ⟨"", ["鼓励"], "企业充分利用网络信息手段，建立资源综合利用电子商务市场"⟩
theorem rule_b8df6aa54308_43 (e : Evidence) (f : String → Fact) :
    ((review check_b8df6aa54308_43 e).1 = .recorded ↔
      check_b8df6aa54308_43.verbs ≠ [] ∧ e.scope check_b8df6aa54308_43.context = .yes ∧
      e.sameSubject check_b8df6aa54308_43.subject = .yes ∧
      ∀ v ∈ check_b8df6aa54308_43.verbs, e.measure v check_b8df6aa54308_43.subject = .yes) ∧
    review check_b8df6aa54308_43 {e with outcome := f} = ((review check_b8df6aa54308_43 e).1, f check_b8df6aa54308_43.subject) :=
  ⟨recorded_iff check_b8df6aa54308_43 e, outcome_independent check_b8df6aa54308_43 e f⟩
example : tests check_b8df6aa54308_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
