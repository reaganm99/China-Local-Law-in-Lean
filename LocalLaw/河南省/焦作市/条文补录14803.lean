import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《焦作市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec34c66e59fa
原文节选
第二十五条（节选）　支持高等院校、中等职业院校设置养老服务管理、康复护理等专业，扩大养老服务有关专业招生规模。
工作措施与目标分列核对
-/
def check_fcbba564cc12_25 : Rule :=
  ⟨"", ["支持"], "高等院校、中等职业院校设置养老服务管理、康复护理等专业，扩大养老服务有关专业招生规模"⟩
theorem rule_fcbba564cc12_25 (e : Evidence) (f : String → Fact) :
    ((review check_fcbba564cc12_25 e).1 = .recorded ↔
      check_fcbba564cc12_25.verbs ≠ [] ∧ e.scope check_fcbba564cc12_25.context = .yes ∧
      e.sameSubject check_fcbba564cc12_25.subject = .yes ∧
      ∀ v ∈ check_fcbba564cc12_25.verbs, e.measure v check_fcbba564cc12_25.subject = .yes) ∧
    review check_fcbba564cc12_25 {e with outcome := f} = ((review check_fcbba564cc12_25 e).1, f check_fcbba564cc12_25.subject) :=
  ⟨recorded_iff check_fcbba564cc12_25 e, outcome_independent check_fcbba564cc12_25 e f⟩
example : tests check_fcbba564cc12_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
