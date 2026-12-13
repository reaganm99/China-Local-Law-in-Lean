import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第六十四条（节选）　市人民代表大会专门委员会、常务委员会工作机构加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_6d9f1df4566d_64 : Rule :=
  ⟨"市人民代表大会专门委员会、常务委员会工作机构", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_6d9f1df4566d_64 (e : Evidence) (f : String → Fact) :
    ((review check_6d9f1df4566d_64 e).1 = .recorded ↔
      check_6d9f1df4566d_64.verbs ≠ [] ∧ e.scope check_6d9f1df4566d_64.context = .yes ∧
      e.sameSubject check_6d9f1df4566d_64.subject = .yes ∧
      ∀ v ∈ check_6d9f1df4566d_64.verbs, e.measure v check_6d9f1df4566d_64.subject = .yes) ∧
    review check_6d9f1df4566d_64 {e with outcome := f} = ((review check_6d9f1df4566d_64 e).1, f check_6d9f1df4566d_64.subject) :=
  ⟨recorded_iff check_6d9f1df4566d_64 e, outcome_independent check_6d9f1df4566d_64 e f⟩
example : tests check_6d9f1df4566d_64 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第四条（节选）　常务委员会实行民主集中制原则，充分发扬民主，集体行使职权。
工作措施与目标分列核对
-/
def check_1e6d29cf4ee6_4 : Rule :=
  ⟨"常务委员会", ["实行"], "民主集中制原则，充分发扬民主，集体行使职权"⟩
theorem rule_1e6d29cf4ee6_4 (e : Evidence) (f : String → Fact) :
    ((review check_1e6d29cf4ee6_4 e).1 = .recorded ↔
      check_1e6d29cf4ee6_4.verbs ≠ [] ∧ e.scope check_1e6d29cf4ee6_4.context = .yes ∧
      e.sameSubject check_1e6d29cf4ee6_4.subject = .yes ∧
      ∀ v ∈ check_1e6d29cf4ee6_4.verbs, e.measure v check_1e6d29cf4ee6_4.subject = .yes) ∧
    review check_1e6d29cf4ee6_4 {e with outcome := f} = ((review check_1e6d29cf4ee6_4 e).1, f check_1e6d29cf4ee6_4.subject) :=
  ⟨recorded_iff check_1e6d29cf4ee6_4 e, outcome_independent check_1e6d29cf4ee6_4 e f⟩
example : tests check_1e6d29cf4ee6_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
