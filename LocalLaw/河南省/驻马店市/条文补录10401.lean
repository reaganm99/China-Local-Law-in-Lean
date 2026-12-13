import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《驻马店市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa99101ba4ce0
原文节选
第二十五条（节选）　鼓励社会组织、企事业单位和个人出资、捐赠建设中小学校、幼儿园。
工作措施与目标分列核对
-/
def check_2e9d104412a2_25 : Rule :=
  ⟨"", ["鼓励"], "社会组织、企事业单位和个人出资、捐赠建设中小学校、幼儿园"⟩
theorem rule_2e9d104412a2_25 (e : Evidence) (f : String → Fact) :
    ((review check_2e9d104412a2_25 e).1 = .recorded ↔
      check_2e9d104412a2_25.verbs ≠ [] ∧ e.scope check_2e9d104412a2_25.context = .yes ∧
      e.sameSubject check_2e9d104412a2_25.subject = .yes ∧
      ∀ v ∈ check_2e9d104412a2_25.verbs, e.measure v check_2e9d104412a2_25.subject = .yes) ∧
    review check_2e9d104412a2_25 {e with outcome := f} = ((review check_2e9d104412a2_25 e).1, f check_2e9d104412a2_25.subject) :=
  ⟨recorded_iff check_2e9d104412a2_25 e, outcome_independent check_2e9d104412a2_25 e f⟩
example : tests check_2e9d104412a2_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
