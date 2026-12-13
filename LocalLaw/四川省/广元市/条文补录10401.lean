import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第六条（节选）　市人民代表大会及其常务委员会加强对立法工作的组织协调，发挥在立法工作中的主导作用。
工作措施与目标分列核对
-/
def check_b6c931c2d55c_6 : Rule :=
  ⟨"市人民代表大会及其常务委员会", ["加强"], "对立法工作的组织协调，发挥在立法工作中的主导作用"⟩
theorem rule_b6c931c2d55c_6 (e : Evidence) (f : String → Fact) :
    ((review check_b6c931c2d55c_6 e).1 = .recorded ↔
      check_b6c931c2d55c_6.verbs ≠ [] ∧ e.scope check_b6c931c2d55c_6.context = .yes ∧
      e.sameSubject check_b6c931c2d55c_6.subject = .yes ∧
      ∀ v ∈ check_b6c931c2d55c_6.verbs, e.measure v check_b6c931c2d55c_6.subject = .yes) ∧
    review check_b6c931c2d55c_6 {e with outcome := f} = ((review check_b6c931c2d55c_6 e).1, f check_b6c931c2d55c_6.subject) :=
  ⟨recorded_iff check_b6c931c2d55c_6 e, outcome_independent check_b6c931c2d55c_6 e f⟩
example : tests check_b6c931c2d55c_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第五十八条（节选）　市人民代表大会常务委员会加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应社会关切。
工作措施与目标分列核对
-/
def check_b6c931c2d55c_58 : Rule :=
  ⟨"市人民代表大会常务委员会", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应社会关切"⟩
theorem rule_b6c931c2d55c_58 (e : Evidence) (f : String → Fact) :
    ((review check_b6c931c2d55c_58 e).1 = .recorded ↔
      check_b6c931c2d55c_58.verbs ≠ [] ∧ e.scope check_b6c931c2d55c_58.context = .yes ∧
      e.sameSubject check_b6c931c2d55c_58.subject = .yes ∧
      ∀ v ∈ check_b6c931c2d55c_58.verbs, e.measure v check_b6c931c2d55c_58.subject = .yes) ∧
    review check_b6c931c2d55c_58 {e with outcome := f} = ((review check_b6c931c2d55c_58 e).1, f check_b6c931c2d55c_58.subject) :=
  ⟨recorded_iff check_b6c931c2d55c_58 e, outcome_independent check_b6c931c2d55c_58 e f⟩
example : tests check_b6c931c2d55c_58 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广元市红色革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769287848f211e
原文节选
第八条（节选）　市人民政府设立红色革命遗址遗迹保护利用专家咨询委员会，建立专家咨询制度，为红色革命遗址遗迹保护利用工作提供咨询、论证、评审和专业指导。
工作措施与目标分列核对
-/
def check_51abef99a56e_8 : Rule :=
  ⟨"市人民政府设立红色革命遗址遗迹保护利用专家咨询委员会，", ["建立"], "专家咨询制度，为红色革命遗址遗迹保护利用工作提供咨询、论证、评审和专业指导"⟩
theorem rule_51abef99a56e_8 (e : Evidence) (f : String → Fact) :
    ((review check_51abef99a56e_8 e).1 = .recorded ↔
      check_51abef99a56e_8.verbs ≠ [] ∧ e.scope check_51abef99a56e_8.context = .yes ∧
      e.sameSubject check_51abef99a56e_8.subject = .yes ∧
      ∀ v ∈ check_51abef99a56e_8.verbs, e.measure v check_51abef99a56e_8.subject = .yes) ∧
    review check_51abef99a56e_8 {e with outcome := f} = ((review check_51abef99a56e_8 e).1, f check_51abef99a56e_8.subject) :=
  ⟨recorded_iff check_51abef99a56e_8 e, outcome_independent check_51abef99a56e_8 e f⟩
example : tests check_51abef99a56e_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
