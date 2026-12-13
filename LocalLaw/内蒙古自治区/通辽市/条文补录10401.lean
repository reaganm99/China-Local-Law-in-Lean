import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《通辽市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612
原文节选
第六十七条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_a8ecf7dec67f_67 : Rule :=
  ⟨"市人民代表大会有关的专门委员会、常务委员会工作机构", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_a8ecf7dec67f_67 (e : Evidence) (f : String → Fact) :
    ((review check_a8ecf7dec67f_67 e).1 = .recorded ↔
      check_a8ecf7dec67f_67.verbs ≠ [] ∧ e.scope check_a8ecf7dec67f_67.context = .yes ∧
      e.sameSubject check_a8ecf7dec67f_67.subject = .yes ∧
      ∀ v ∈ check_a8ecf7dec67f_67.verbs, e.measure v check_a8ecf7dec67f_67.subject = .yes) ∧
    review check_a8ecf7dec67f_67 {e with outcome := f} = ((review check_a8ecf7dec67f_67 e).1, f check_a8ecf7dec67f_67.subject) :=
  ⟨recorded_iff check_a8ecf7dec67f_67 e, outcome_independent check_a8ecf7dec67f_67 e f⟩
example : tests check_a8ecf7dec67f_67 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
