import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文节选
第二十九条（节选）　鼓励符合条件的医疗机构开展康复和护理的医疗服务，支持养老服务机构设立医疗卫生机构，支持医疗卫生机构设立养老服务机构，支持社会力量开展医养结合服务。
地方行动与政策成效分开记录
-/
def check_05e5cb713eb2_29 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "符合条件的医疗机构开展康复和护理的医疗服务，支持养老服务机构设立医疗卫生机构，支持医疗卫生机构设立养老服务机构，支持社会力量开展医养结合服务"⟩
theorem rule_05e5cb713eb2_29 (e : Evidence) (f : String → Fact) :
    ((review check_05e5cb713eb2_29 e).1 = .recorded ↔
      check_05e5cb713eb2_29.verbs ≠ [] ∧ e.scope check_05e5cb713eb2_29.context = .yes ∧
      e.sameSubject check_05e5cb713eb2_29.subject = .yes ∧
      ∀ v ∈ check_05e5cb713eb2_29.verbs, e.measure v check_05e5cb713eb2_29.subject = .yes) ∧
    review check_05e5cb713eb2_29 {e with outcome := f} = ((review check_05e5cb713eb2_29 e).1, f check_05e5cb713eb2_29.subject) :=
  ⟨recorded_iff check_05e5cb713eb2_29 e, outcome_independent check_05e5cb713eb2_29 e f⟩
example : tests check_05e5cb713eb2_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文节选
第三十三条（节选）　建立由行政复议机关主导，相关部门、专家学者参与的行政复议咨询委员会，为重大、复杂、疑难以及新型行政复议案件提供咨询意见，提高行政复议办案质量和公信力。
地方行动与政策成效分开记录
-/
def check_4a84919ae7a7_33 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "由行政复议机关主导，相关部门、专家学者参与的行政复议咨询委员会，为重大、复杂、疑难以及新型行政复议案件提供咨询意见，提高行政复议办案质量和公信力"⟩
theorem rule_4a84919ae7a7_33 (e : Evidence) (f : String → Fact) :
    ((review check_4a84919ae7a7_33 e).1 = .recorded ↔
      check_4a84919ae7a7_33.verbs ≠ [] ∧ e.scope check_4a84919ae7a7_33.context = .yes ∧
      e.sameSubject check_4a84919ae7a7_33.subject = .yes ∧
      ∀ v ∈ check_4a84919ae7a7_33.verbs, e.measure v check_4a84919ae7a7_33.subject = .yes) ∧
    review check_4a84919ae7a7_33 {e with outcome := f} = ((review check_4a84919ae7a7_33 e).1, f check_4a84919ae7a7_33.subject) :=
  ⟨recorded_iff check_4a84919ae7a7_33 e, outcome_independent check_4a84919ae7a7_33 e f⟩
example : tests check_4a84919ae7a7_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
