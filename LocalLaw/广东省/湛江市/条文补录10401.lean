import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第七条（节选）　市人民代表大会及其常务委员会加强对立法工作的组织协调，发挥在立法工作中的主导作用。
工作措施与目标分列核对
-/
def check_8f14e4ea4198_7 : Rule :=
  ⟨"市人民代表大会及其常务委员会", ["加强"], "对立法工作的组织协调，发挥在立法工作中的主导作用"⟩
theorem rule_8f14e4ea4198_7 (e : Evidence) (f : String → Fact) :
    ((review check_8f14e4ea4198_7 e).1 = .recorded ↔
      check_8f14e4ea4198_7.verbs ≠ [] ∧ e.scope check_8f14e4ea4198_7.context = .yes ∧
      e.sameSubject check_8f14e4ea4198_7.subject = .yes ∧
      ∀ v ∈ check_8f14e4ea4198_7.verbs, e.measure v check_8f14e4ea4198_7.subject = .yes) ∧
    review check_8f14e4ea4198_7 {e with outcome := f} = ((review check_8f14e4ea4198_7 e).1, f check_8f14e4ea4198_7.subject) :=
  ⟨recorded_iff check_8f14e4ea4198_7 e, outcome_independent check_8f14e4ea4198_7 e f⟩
example : tests check_8f14e4ea4198_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第七十条（节选）　市人民代表大会常务委员会工作机构加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_8f14e4ea4198_70 : Rule :=
  ⟨"市人民代表大会常务委员会工作机构", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_8f14e4ea4198_70 (e : Evidence) (f : String → Fact) :
    ((review check_8f14e4ea4198_70 e).1 = .recorded ↔
      check_8f14e4ea4198_70.verbs ≠ [] ∧ e.scope check_8f14e4ea4198_70.context = .yes ∧
      e.sameSubject check_8f14e4ea4198_70.subject = .yes ∧
      ∀ v ∈ check_8f14e4ea4198_70.verbs, e.measure v check_8f14e4ea4198_70.subject = .yes) ∧
    review check_8f14e4ea4198_70 {e with outcome := f} = ((review check_8f14e4ea4198_70 e).1, f check_8f14e4ea4198_70.subject) :=
  ⟨recorded_iff check_8f14e4ea4198_70 e, outcome_independent check_8f14e4ea4198_70 e f⟩
example : tests check_8f14e4ea4198_70 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湛江市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce6f184e15c80
原文节选
第十四条（节选）　本市实行生活垃圾分类投放管理责任人制度。
工作措施与目标分列核对
-/
def check_2c29fa8beeac_14 : Rule :=
  ⟨"本市", ["实行"], "生活垃圾分类投放管理责任人制度"⟩
theorem rule_2c29fa8beeac_14 (e : Evidence) (f : String → Fact) :
    ((review check_2c29fa8beeac_14 e).1 = .recorded ↔
      check_2c29fa8beeac_14.verbs ≠ [] ∧ e.scope check_2c29fa8beeac_14.context = .yes ∧
      e.sameSubject check_2c29fa8beeac_14.subject = .yes ∧
      ∀ v ∈ check_2c29fa8beeac_14.verbs, e.measure v check_2c29fa8beeac_14.subject = .yes) ∧
    review check_2c29fa8beeac_14 {e with outcome := f} = ((review check_2c29fa8beeac_14 e).1, f check_2c29fa8beeac_14.subject) :=
  ⟨recorded_iff check_2c29fa8beeac_14 e, outcome_independent check_2c29fa8beeac_14 e f⟩
example : tests check_2c29fa8beeac_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
