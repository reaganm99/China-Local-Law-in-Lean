import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第六十五条（节选）　常务委员会加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_3ff67212623f_65 : Rule :=
  ⟨"常务委员会", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_3ff67212623f_65 (e : Evidence) (f : String → Fact) :
    ((review check_3ff67212623f_65 e).1 = .recorded ↔
      check_3ff67212623f_65.verbs ≠ [] ∧ e.scope check_3ff67212623f_65.context = .yes ∧
      e.sameSubject check_3ff67212623f_65.subject = .yes ∧
      ∀ v ∈ check_3ff67212623f_65.verbs, e.measure v check_3ff67212623f_65.subject = .yes) ∧
    review check_3ff67212623f_65 {e with outcome := f} = ((review check_3ff67212623f_65 e).1, f check_3ff67212623f_65.subject) :=
  ⟨recorded_iff check_3ff67212623f_65 e, outcome_independent check_3ff67212623f_65 e f⟩
example : tests check_3ff67212623f_65 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《达州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01749114f42d07f1
原文节选
第十九条（节选）　本市实行不文明行为重点治理清单制度。
工作措施与目标分列核对
-/
def check_18b744163704_19 : Rule :=
  ⟨"本市", ["实行"], "不文明行为重点治理清单制度"⟩
theorem rule_18b744163704_19 (e : Evidence) (f : String → Fact) :
    ((review check_18b744163704_19 e).1 = .recorded ↔
      check_18b744163704_19.verbs ≠ [] ∧ e.scope check_18b744163704_19.context = .yes ∧
      e.sameSubject check_18b744163704_19.subject = .yes ∧
      ∀ v ∈ check_18b744163704_19.verbs, e.measure v check_18b744163704_19.subject = .yes) ∧
    review check_18b744163704_19 {e with outcome := f} = ((review check_18b744163704_19 e).1, f check_18b744163704_19.subject) :=
  ⟨recorded_iff check_18b744163704_19 e, outcome_independent check_18b744163704_19 e f⟩
example : tests check_18b744163704_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
