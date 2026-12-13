import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第四条（节选）　自治区人民代表大会实行民主集中制原则，充分发扬民主，集体行使职权，依照本规则的规定议事。
工作措施与目标分列核对
-/
def check_b0c84ee8f95e_4 : Rule :=
  ⟨"自治区人民代表大会", ["实行"], "民主集中制原则，充分发扬民主，集体行使职权，依照本规则的规定议事"⟩
theorem rule_b0c84ee8f95e_4 (e : Evidence) (f : String → Fact) :
    ((review check_b0c84ee8f95e_4 e).1 = .recorded ↔
      check_b0c84ee8f95e_4.verbs ≠ [] ∧ e.scope check_b0c84ee8f95e_4.context = .yes ∧
      e.sameSubject check_b0c84ee8f95e_4.subject = .yes ∧
      ∀ v ∈ check_b0c84ee8f95e_4.verbs, e.measure v check_b0c84ee8f95e_4.subject = .yes) ∧
    review check_b0c84ee8f95e_4 {e with outcome := f} = ((review check_b0c84ee8f95e_4 e).1, f check_b0c84ee8f95e_4.subject) :=
  ⟨recorded_iff check_b0c84ee8f95e_4 e, outcome_independent check_b0c84ee8f95e_4 e f⟩
example : tests check_b0c84ee8f95e_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第十五条（节选）　自治区、设区的市人民代表大会及其常务委员会加强对立法工作的组织协调，发挥在立法工作中的主导作用。
工作措施与目标分列核对
-/
def check_0c4bde179be1_15 : Rule :=
  ⟨"自治区、设区的市人民代表大会及其常务委员会", ["加强"], "对立法工作的组织协调，发挥在立法工作中的主导作用"⟩
theorem rule_0c4bde179be1_15 (e : Evidence) (f : String → Fact) :
    ((review check_0c4bde179be1_15 e).1 = .recorded ↔
      check_0c4bde179be1_15.verbs ≠ [] ∧ e.scope check_0c4bde179be1_15.context = .yes ∧
      e.sameSubject check_0c4bde179be1_15.subject = .yes ∧
      ∀ v ∈ check_0c4bde179be1_15.verbs, e.measure v check_0c4bde179be1_15.subject = .yes) ∧
    review check_0c4bde179be1_15 {e with outcome := f} = ((review check_0c4bde179be1_15 e).1, f check_0c4bde179be1_15.subject) :=
  ⟨recorded_iff check_0c4bde179be1_15 e, outcome_independent check_0c4bde179be1_15 e f⟩
example : tests check_0c4bde179be1_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第九十一条（节选）　自治区人民代表大会有关的专门委员会、常务委员会办事机构和工作机构加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_0c4bde179be1_91 : Rule :=
  ⟨"自治区人民代表大会有关的专门委员会、常务委员会办事机构和工作机构", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_0c4bde179be1_91 (e : Evidence) (f : String → Fact) :
    ((review check_0c4bde179be1_91 e).1 = .recorded ↔
      check_0c4bde179be1_91.verbs ≠ [] ∧ e.scope check_0c4bde179be1_91.context = .yes ∧
      e.sameSubject check_0c4bde179be1_91.subject = .yes ∧
      ∀ v ∈ check_0c4bde179be1_91.verbs, e.measure v check_0c4bde179be1_91.subject = .yes) ∧
    review check_0c4bde179be1_91 {e with outcome := f} = ((review check_0c4bde179be1_91 e).1, f check_0c4bde179be1_91.subject) :=
  ⟨recorded_iff check_0c4bde179be1_91 e, outcome_independent check_0c4bde179be1_91 e f⟩
example : tests check_0c4bde179be1_91 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
