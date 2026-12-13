import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文节选
第五十八条（节选）　支持社会资本参与老旧小区综合整治和物业服务管理，鼓励物业服务人统一管理在管项目周边老旧小区。
工作措施与目标分列核对
-/
def check_7aabbf2f887c_58 : Rule :=
  ⟨"", ["支持"], "社会资本参与老旧小区综合整治和物业服务管理，鼓励物业服务人统一管理在管项目周边老旧小区"⟩
theorem rule_7aabbf2f887c_58 (e : Evidence) (f : String → Fact) :
    ((review check_7aabbf2f887c_58 e).1 = .recorded ↔
      check_7aabbf2f887c_58.verbs ≠ [] ∧ e.scope check_7aabbf2f887c_58.context = .yes ∧
      e.sameSubject check_7aabbf2f887c_58.subject = .yes ∧
      ∀ v ∈ check_7aabbf2f887c_58.verbs, e.measure v check_7aabbf2f887c_58.subject = .yes) ∧
    review check_7aabbf2f887c_58 {e with outcome := f} = ((review check_7aabbf2f887c_58 e).1, f check_7aabbf2f887c_58.subject) :=
  ⟨recorded_iff check_7aabbf2f887c_58 e, outcome_independent check_7aabbf2f887c_58 e f⟩
example : tests check_7aabbf2f887c_58 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
