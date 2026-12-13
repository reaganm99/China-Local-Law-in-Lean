import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文节选
第六条（节选）　市人民代表大会及其常务委员会加强对立法工作的组织协调，发挥在地方立法工作中的主导作用，坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强立法的系统性、整体性、协同性、时效性。
工作措施与目标分列核对
-/
def check_dfa8fd5d6c45_6 : Rule :=
  ⟨"市人民代表大会及其常务委员会", ["加强"], "对立法工作的组织协调，发挥在地方立法工作中的主导作用，坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强立法的系统性、整体性、协同性、时效性"⟩
theorem rule_dfa8fd5d6c45_6 (e : Evidence) (f : String → Fact) :
    ((review check_dfa8fd5d6c45_6 e).1 = .recorded ↔
      check_dfa8fd5d6c45_6.verbs ≠ [] ∧ e.scope check_dfa8fd5d6c45_6.context = .yes ∧
      e.sameSubject check_dfa8fd5d6c45_6.subject = .yes ∧
      ∀ v ∈ check_dfa8fd5d6c45_6.verbs, e.measure v check_dfa8fd5d6c45_6.subject = .yes) ∧
    review check_dfa8fd5d6c45_6 {e with outcome := f} = ((review check_dfa8fd5d6c45_6 e).1, f check_dfa8fd5d6c45_6.subject) :=
  ⟨recorded_iff check_dfa8fd5d6c45_6 e, outcome_independent check_dfa8fd5d6c45_6 e f⟩
example : tests check_dfa8fd5d6c45_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文节选
第五十六条（节选）　市人民代表大会常务委员会工作机构加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_dfa8fd5d6c45_56 : Rule :=
  ⟨"市人民代表大会常务委员会工作机构", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_dfa8fd5d6c45_56 (e : Evidence) (f : String → Fact) :
    ((review check_dfa8fd5d6c45_56 e).1 = .recorded ↔
      check_dfa8fd5d6c45_56.verbs ≠ [] ∧ e.scope check_dfa8fd5d6c45_56.context = .yes ∧
      e.sameSubject check_dfa8fd5d6c45_56.subject = .yes ∧
      ∀ v ∈ check_dfa8fd5d6c45_56.verbs, e.measure v check_dfa8fd5d6c45_56.subject = .yes) ∧
    review check_dfa8fd5d6c45_56 {e with outcome := f} = ((review check_dfa8fd5d6c45_56 e).1, f check_dfa8fd5d6c45_56.subject) :=
  ⟨recorded_iff check_dfa8fd5d6c45_56 e, outcome_independent check_dfa8fd5d6c45_56 e f⟩
example : tests check_dfa8fd5d6c45_56 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
