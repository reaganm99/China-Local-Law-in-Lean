import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《丽水市促进人才科技融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e6576e333e
原文节选
第三十五条（节选）　市、县（市、区）人民代表大会常务委员会通过听取和审议专项工作报告、组织执法检查、专题询问等监督方式，开展对人才科技融合发展工作的监督。
地方治理明确措施的记录
-/
def check_c473d4a755b9_35 : Rule :=
  ⟨"市、县（市、区）人民代表大会常务委员会通过听取和审议专项工作报告、组织执法检查、专题询问等监督方式，", ["开展"], "对人才科技融合发展工作的监督"⟩
theorem rule_c473d4a755b9_35 (e : Evidence) (f : String → Fact) :
    ((review check_c473d4a755b9_35 e).1 = .recorded ↔
      check_c473d4a755b9_35.verbs ≠ [] ∧ e.scope check_c473d4a755b9_35.context = .yes ∧
      e.sameSubject check_c473d4a755b9_35.subject = .yes ∧
      ∀ v ∈ check_c473d4a755b9_35.verbs, e.measure v check_c473d4a755b9_35.subject = .yes) ∧
    review check_c473d4a755b9_35 {e with outcome := f} = ((review check_c473d4a755b9_35 e).1, f check_c473d4a755b9_35.subject) :=
  ⟨recorded_iff check_c473d4a755b9_35 e, outcome_independent check_c473d4a755b9_35 e f⟩
example : tests check_c473d4a755b9_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《丽水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bb942b2609
原文节选
第三条（节选）　市容和环境卫生工作坚持统一领导、分级管理、分区负责、公众参与、社会监督的原则，实行科学化、规范化、便民化管理。
地方治理明确措施的记录
-/
def check_a584eab4605a_3 : Rule :=
  ⟨"市容和环境卫生工作坚持统一领导、分级管理、分区负责、公众参与、社会监督的原则，", ["实行"], "科学化、规范化、便民化管理"⟩
theorem rule_a584eab4605a_3 (e : Evidence) (f : String → Fact) :
    ((review check_a584eab4605a_3 e).1 = .recorded ↔
      check_a584eab4605a_3.verbs ≠ [] ∧ e.scope check_a584eab4605a_3.context = .yes ∧
      e.sameSubject check_a584eab4605a_3.subject = .yes ∧
      ∀ v ∈ check_a584eab4605a_3.verbs, e.measure v check_a584eab4605a_3.subject = .yes) ∧
    review check_a584eab4605a_3 {e with outcome := f} = ((review check_a584eab4605a_3 e).1, f check_a584eab4605a_3.subject) :=
  ⟨recorded_iff check_a584eab4605a_3 e, outcome_independent check_a584eab4605a_3 e f⟩
example : tests check_a584eab4605a_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
