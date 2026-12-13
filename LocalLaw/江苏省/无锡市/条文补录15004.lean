import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第六十五条（节选）　鼓励和支持企业事业单位、基层群众性自治组织和其他组织为开展志愿服务提供场所和其他便利条件。
两项措施逐项核对
-/
def check_db966d46a0bc_65 : Rule :=
  ⟨"", ["鼓励", "支持"], "企业事业单位、基层群众性自治组织和其他组织为开展志愿服务提供场所和其他便利条件"⟩
theorem rule_db966d46a0bc_65 (e : Evidence) (f : String → Fact) :
    ((review check_db966d46a0bc_65 e).1 = .recorded ↔
      check_db966d46a0bc_65.verbs ≠ [] ∧ e.scope check_db966d46a0bc_65.context = .yes ∧
      e.sameSubject check_db966d46a0bc_65.subject = .yes ∧
      ∀ v ∈ check_db966d46a0bc_65.verbs, e.measure v check_db966d46a0bc_65.subject = .yes) ∧
    review check_db966d46a0bc_65 {e with outcome := f} = ((review check_db966d46a0bc_65 e).1, f check_db966d46a0bc_65.subject) :=
  ⟨recorded_iff check_db966d46a0bc_65 e, outcome_independent check_db966d46a0bc_65 e f⟩
example : tests check_db966d46a0bc_65 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
