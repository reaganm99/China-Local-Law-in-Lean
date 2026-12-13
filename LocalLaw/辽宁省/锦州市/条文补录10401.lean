import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第七十条（节选）　市人民代表大会常务委员会工作机构加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_66e50e816a9c_70 : Rule :=
  ⟨"市人民代表大会常务委员会工作机构", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_66e50e816a9c_70 (e : Evidence) (f : String → Fact) :
    ((review check_66e50e816a9c_70 e).1 = .recorded ↔
      check_66e50e816a9c_70.verbs ≠ [] ∧ e.scope check_66e50e816a9c_70.context = .yes ∧
      e.sameSubject check_66e50e816a9c_70.subject = .yes ∧
      ∀ v ∈ check_66e50e816a9c_70.verbs, e.measure v check_66e50e816a9c_70.subject = .yes) ∧
    review check_66e50e816a9c_70 {e with outcome := f} = ((review check_66e50e816a9c_70 e).1, f check_66e50e816a9c_70.subject) :=
  ⟨recorded_iff check_66e50e816a9c_70 e, outcome_independent check_66e50e816a9c_70 e f⟩
example : tests check_66e50e816a9c_70 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《锦州市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf84e93c81f2f
原文节选
第九条（节选）　本市建立红色资源名录制度，将具有重要历史价值、教育意义、纪念意义的红色资源列入名录予以保护。
工作措施与目标分列核对
-/
def check_5de7790272c4_9 : Rule :=
  ⟨"本市", ["建立"], "红色资源名录制度，将具有重要历史价值、教育意义、纪念意义的红色资源列入名录予以保护"⟩
theorem rule_5de7790272c4_9 (e : Evidence) (f : String → Fact) :
    ((review check_5de7790272c4_9 e).1 = .recorded ↔
      check_5de7790272c4_9.verbs ≠ [] ∧ e.scope check_5de7790272c4_9.context = .yes ∧
      e.sameSubject check_5de7790272c4_9.subject = .yes ∧
      ∀ v ∈ check_5de7790272c4_9.verbs, e.measure v check_5de7790272c4_9.subject = .yes) ∧
    review check_5de7790272c4_9 {e with outcome := f} = ((review check_5de7790272c4_9 e).1, f check_5de7790272c4_9.subject) :=
  ⟨recorded_iff check_5de7790272c4_9 e, outcome_independent check_5de7790272c4_9 e f⟩
example : tests check_5de7790272c4_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
