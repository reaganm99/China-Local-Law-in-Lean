import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第六十七条（节选）　市人民代表大会常务委员会加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_bf0f55f0c6b3_67 : Rule :=
  ⟨"市人民代表大会常务委员会", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_bf0f55f0c6b3_67 (e : Evidence) (f : String → Fact) :
    ((review check_bf0f55f0c6b3_67 e).1 = .recorded ↔
      check_bf0f55f0c6b3_67.verbs ≠ [] ∧ e.scope check_bf0f55f0c6b3_67.context = .yes ∧
      e.sameSubject check_bf0f55f0c6b3_67.subject = .yes ∧
      ∀ v ∈ check_bf0f55f0c6b3_67.verbs, e.measure v check_bf0f55f0c6b3_67.subject = .yes) ∧
    review check_bf0f55f0c6b3_67 {e with outcome := f} = ((review check_bf0f55f0c6b3_67 e).1, f check_bf0f55f0c6b3_67.subject) :=
  ⟨recorded_iff check_bf0f55f0c6b3_67 e, outcome_independent check_bf0f55f0c6b3_67 e f⟩
example : tests check_bf0f55f0c6b3_67 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《德阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2687ea352f7b
原文节选
第二十六条（节选）　本市建立健全市、区（市、县）、乡镇（街道）、村（社区）四级政务服务体系，完善政务服务平台功能，提升便民服务水平。
工作措施与目标分列核对
-/
def check_493a3e7989c6_26 : Rule :=
  ⟨"本市", ["建立"], "健全市、区（市、县）、乡镇（街道）、村（社区）四级政务服务体系，完善政务服务平台功能，提升便民服务水平"⟩
theorem rule_493a3e7989c6_26 (e : Evidence) (f : String → Fact) :
    ((review check_493a3e7989c6_26 e).1 = .recorded ↔
      check_493a3e7989c6_26.verbs ≠ [] ∧ e.scope check_493a3e7989c6_26.context = .yes ∧
      e.sameSubject check_493a3e7989c6_26.subject = .yes ∧
      ∀ v ∈ check_493a3e7989c6_26.verbs, e.measure v check_493a3e7989c6_26.subject = .yes) ∧
    review check_493a3e7989c6_26 {e with outcome := f} = ((review check_493a3e7989c6_26 e).1, f check_493a3e7989c6_26.subject) :=
  ⟨recorded_iff check_493a3e7989c6_26 e, outcome_independent check_493a3e7989c6_26 e f⟩
example : tests check_493a3e7989c6_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
