import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第七十三条（节选）　省人民代表大会常务委员会工作机构加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_a9ef6a47ad76_73 : Rule :=
  ⟨"省人民代表大会常务委员会工作机构", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_a9ef6a47ad76_73 (e : Evidence) (f : String → Fact) :
    ((review check_a9ef6a47ad76_73 e).1 = .recorded ↔
      check_a9ef6a47ad76_73.verbs ≠ [] ∧ e.scope check_a9ef6a47ad76_73.context = .yes ∧
      e.sameSubject check_a9ef6a47ad76_73.subject = .yes ∧
      ∀ v ∈ check_a9ef6a47ad76_73.verbs, e.measure v check_a9ef6a47ad76_73.subject = .yes) ∧
    review check_a9ef6a47ad76_73 {e with outcome := f} = ((review check_a9ef6a47ad76_73 e).1, f check_a9ef6a47ad76_73.subject) :=
  ⟨recorded_iff check_a9ef6a47ad76_73 e, outcome_independent check_a9ef6a47ad76_73 e f⟩
example : tests check_a9ef6a47ad76_73 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第五条（节选）　省人民政府民政部门统筹本行政区域内的社会救助体系建设。
工作措施与目标分列核对
-/
def check_8df9b92c80c1_5 : Rule :=
  ⟨"省人民政府民政部门", ["统筹"], "本行政区域内的社会救助体系建设"⟩
theorem rule_8df9b92c80c1_5 (e : Evidence) (f : String → Fact) :
    ((review check_8df9b92c80c1_5 e).1 = .recorded ↔
      check_8df9b92c80c1_5.verbs ≠ [] ∧ e.scope check_8df9b92c80c1_5.context = .yes ∧
      e.sameSubject check_8df9b92c80c1_5.subject = .yes ∧
      ∀ v ∈ check_8df9b92c80c1_5.verbs, e.measure v check_8df9b92c80c1_5.subject = .yes) ∧
    review check_8df9b92c80c1_5 {e with outcome := f} = ((review check_8df9b92c80c1_5 e).1, f check_8df9b92c80c1_5.subject) :=
  ⟨recorded_iff check_8df9b92c80c1_5 e, outcome_independent check_8df9b92c80c1_5 e f⟩
example : tests check_8df9b92c80c1_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
