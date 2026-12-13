import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第六条（节选）　市人民代表大会和市人民代表大会常务委员会加强对制定地方性法规工作的组织协调，发挥在制定地方性法规工作中的主导作用。
工作措施与目标分列核对
-/
def check_a8ca1805338b_6 : Rule :=
  ⟨"市人民代表大会和市人民代表大会常务委员会", ["加强"], "对制定地方性法规工作的组织协调，发挥在制定地方性法规工作中的主导作用"⟩
theorem rule_a8ca1805338b_6 (e : Evidence) (f : String → Fact) :
    ((review check_a8ca1805338b_6 e).1 = .recorded ↔
      check_a8ca1805338b_6.verbs ≠ [] ∧ e.scope check_a8ca1805338b_6.context = .yes ∧
      e.sameSubject check_a8ca1805338b_6.subject = .yes ∧
      ∀ v ∈ check_a8ca1805338b_6.verbs, e.measure v check_a8ca1805338b_6.subject = .yes) ∧
    review check_a8ca1805338b_6 {e with outcome := f} = ((review check_a8ca1805338b_6 e).1, f check_a8ca1805338b_6.subject) :=
  ⟨recorded_iff check_a8ca1805338b_6 e, outcome_independent check_a8ca1805338b_6 e f⟩
example : tests check_a8ca1805338b_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第七十一条（节选）　市人民代表大会常务委员会工作机构加强立法宣传工作，通过多种形式发布立法信息、介绍立法情况、回应社会关切。
工作措施与目标分列核对
-/
def check_a8ca1805338b_71 : Rule :=
  ⟨"市人民代表大会常务委员会工作机构", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍立法情况、回应社会关切"⟩
theorem rule_a8ca1805338b_71 (e : Evidence) (f : String → Fact) :
    ((review check_a8ca1805338b_71 e).1 = .recorded ↔
      check_a8ca1805338b_71.verbs ≠ [] ∧ e.scope check_a8ca1805338b_71.context = .yes ∧
      e.sameSubject check_a8ca1805338b_71.subject = .yes ∧
      ∀ v ∈ check_a8ca1805338b_71.verbs, e.measure v check_a8ca1805338b_71.subject = .yes) ∧
    review check_a8ca1805338b_71 {e with outcome := f} = ((review check_a8ca1805338b_71 e).1, f check_a8ca1805338b_71.subject) :=
  ⟨recorded_iff check_a8ca1805338b_71 e, outcome_independent check_a8ca1805338b_71 e f⟩
example : tests check_a8ca1805338b_71 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
