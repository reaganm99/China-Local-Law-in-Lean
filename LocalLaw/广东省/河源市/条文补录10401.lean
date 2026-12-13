import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《河源市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930471609c7163
原文节选
第四十三条（节选）　市、县（区）人民政府应当建立支持创新创业容错免责机制，鼓励创新、宽容失败。
工作措施与目标分列核对
-/
def check_f33efc3ecf96_43 : Rule :=
  ⟨"市、县（区）人民政府应当", ["建立"], "支持创新创业容错免责机制，鼓励创新、宽容失败"⟩
theorem rule_f33efc3ecf96_43 (e : Evidence) (f : String → Fact) :
    ((review check_f33efc3ecf96_43 e).1 = .recorded ↔
      check_f33efc3ecf96_43.verbs ≠ [] ∧ e.scope check_f33efc3ecf96_43.context = .yes ∧
      e.sameSubject check_f33efc3ecf96_43.subject = .yes ∧
      ∀ v ∈ check_f33efc3ecf96_43.verbs, e.measure v check_f33efc3ecf96_43.subject = .yes) ∧
    review check_f33efc3ecf96_43 {e with outcome := f} = ((review check_f33efc3ecf96_43 e).1, f check_f33efc3ecf96_43.subject) :=
  ⟨recorded_iff check_f33efc3ecf96_43 e, outcome_independent check_f33efc3ecf96_43 e f⟩
example : tests check_f33efc3ecf96_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第七十五条（节选）　市人民代表大会常务委员会工作机构加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_e7f25b64f67b_75 : Rule :=
  ⟨"市人民代表大会常务委员会工作机构", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_e7f25b64f67b_75 (e : Evidence) (f : String → Fact) :
    ((review check_e7f25b64f67b_75 e).1 = .recorded ↔
      check_e7f25b64f67b_75.verbs ≠ [] ∧ e.scope check_e7f25b64f67b_75.context = .yes ∧
      e.sameSubject check_e7f25b64f67b_75.subject = .yes ∧
      ∀ v ∈ check_e7f25b64f67b_75.verbs, e.measure v check_e7f25b64f67b_75.subject = .yes) ∧
    review check_e7f25b64f67b_75 {e with outcome := f} = ((review check_e7f25b64f67b_75 e).1, f check_e7f25b64f67b_75.subject) :=
  ⟨recorded_iff check_e7f25b64f67b_75 e, outcome_independent check_e7f25b64f67b_75 e f⟩
example : tests check_e7f25b64f67b_75 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
