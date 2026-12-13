import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第八十四条（节选）　市人民代表大会常务委员会加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_27c17fb32b75_84 : Rule :=
  ⟨"市人民代表大会常务委员会", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_27c17fb32b75_84 (e : Evidence) (f : String → Fact) :
    ((review check_27c17fb32b75_84 e).1 = .recorded ↔
      check_27c17fb32b75_84.verbs ≠ [] ∧ e.scope check_27c17fb32b75_84.context = .yes ∧
      e.sameSubject check_27c17fb32b75_84.subject = .yes ∧
      ∀ v ∈ check_27c17fb32b75_84.verbs, e.measure v check_27c17fb32b75_84.subject = .yes) ∧
    review check_27c17fb32b75_84 {e with outcome := f} = ((review check_27c17fb32b75_84 e).1, f check_27c17fb32b75_84.subject) :=
  ⟨recorded_iff check_27c17fb32b75_84 e, outcome_independent check_27c17fb32b75_84 e f⟩
example : tests check_27c17fb32b75_84 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《泸州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba789a2920aeb
原文节选
第十九条（节选）　鼓励、支持业主选聘服务好、信用记录良好、群众满意度高的物业服务人提供服务。
两项措施逐项核对
-/
def check_a28ed77b1bf1_19 : Rule :=
  ⟨"", ["鼓励", "支持"], "业主选聘服务好、信用记录良好、群众满意度高的物业服务人提供服务"⟩
theorem rule_a28ed77b1bf1_19 (e : Evidence) (f : String → Fact) :
    ((review check_a28ed77b1bf1_19 e).1 = .recorded ↔
      check_a28ed77b1bf1_19.verbs ≠ [] ∧ e.scope check_a28ed77b1bf1_19.context = .yes ∧
      e.sameSubject check_a28ed77b1bf1_19.subject = .yes ∧
      ∀ v ∈ check_a28ed77b1bf1_19.verbs, e.measure v check_a28ed77b1bf1_19.subject = .yes) ∧
    review check_a28ed77b1bf1_19 {e with outcome := f} = ((review check_a28ed77b1bf1_19 e).1, f check_a28ed77b1bf1_19.subject) :=
  ⟨recorded_iff check_a28ed77b1bf1_19 e, outcome_independent check_a28ed77b1bf1_19 e f⟩
example : tests check_a28ed77b1bf1_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
