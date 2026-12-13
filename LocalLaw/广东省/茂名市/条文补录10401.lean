import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第七条（节选）　市人民代表大会及其常务委员会加强对立法工作的组织协调，发挥在立法工作中的主导作用。
工作措施与目标分列核对
-/
def check_ef6133525b40_7 : Rule :=
  ⟨"市人民代表大会及其常务委员会", ["加强"], "对立法工作的组织协调，发挥在立法工作中的主导作用"⟩
theorem rule_ef6133525b40_7 (e : Evidence) (f : String → Fact) :
    ((review check_ef6133525b40_7 e).1 = .recorded ↔
      check_ef6133525b40_7.verbs ≠ [] ∧ e.scope check_ef6133525b40_7.context = .yes ∧
      e.sameSubject check_ef6133525b40_7.subject = .yes ∧
      ∀ v ∈ check_ef6133525b40_7.verbs, e.measure v check_ef6133525b40_7.subject = .yes) ∧
    review check_ef6133525b40_7 {e with outcome := f} = ((review check_ef6133525b40_7 e).1, f check_ef6133525b40_7.subject) :=
  ⟨recorded_iff check_ef6133525b40_7 e, outcome_independent check_ef6133525b40_7 e f⟩
example : tests check_ef6133525b40_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第五十八条（节选）　常务委员会工作机构加强立法宣传工作，通过多种形式及时发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_ef6133525b40_58 : Rule :=
  ⟨"常务委员会工作机构", ["加强"], "立法宣传工作，通过多种形式及时发布立法信息、介绍情况、回应关切"⟩
theorem rule_ef6133525b40_58 (e : Evidence) (f : String → Fact) :
    ((review check_ef6133525b40_58 e).1 = .recorded ↔
      check_ef6133525b40_58.verbs ≠ [] ∧ e.scope check_ef6133525b40_58.context = .yes ∧
      e.sameSubject check_ef6133525b40_58.subject = .yes ∧
      ∀ v ∈ check_ef6133525b40_58.verbs, e.measure v check_ef6133525b40_58.subject = .yes) ∧
    review check_ef6133525b40_58 {e with outcome := f} = ((review check_ef6133525b40_58 e).1, f check_ef6133525b40_58.subject) :=
  ⟨recorded_iff check_ef6133525b40_58 e, outcome_independent check_ef6133525b40_58 e f⟩
example : tests check_ef6133525b40_58 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《茂名市化橘红保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b9c86a86a62
原文节选
第四十五条（节选）　市、化州市人民政府建立由各相关部门共同参与、信息共享、协同配合的执法机制，组织开展联合执法、重点治理等工作，推动开展跨区域执法协作和维权援助。
工作措施与目标分列核对
-/
def check_b07f33457eb2_45 : Rule :=
  ⟨"市、化州市人民政府", ["建立"], "由各相关部门共同参与、信息共享、协同配合的执法机制，组织开展联合执法、重点治理等工作，推动开展跨区域执法协作和维权援助"⟩
theorem rule_b07f33457eb2_45 (e : Evidence) (f : String → Fact) :
    ((review check_b07f33457eb2_45 e).1 = .recorded ↔
      check_b07f33457eb2_45.verbs ≠ [] ∧ e.scope check_b07f33457eb2_45.context = .yes ∧
      e.sameSubject check_b07f33457eb2_45.subject = .yes ∧
      ∀ v ∈ check_b07f33457eb2_45.verbs, e.measure v check_b07f33457eb2_45.subject = .yes) ∧
    review check_b07f33457eb2_45 {e with outcome := f} = ((review check_b07f33457eb2_45 e).1, f check_b07f33457eb2_45.subject) :=
  ⟨recorded_iff check_b07f33457eb2_45 e, outcome_independent check_b07f33457eb2_45 e f⟩
example : tests check_b07f33457eb2_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
