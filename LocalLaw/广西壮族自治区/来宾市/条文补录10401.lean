import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第七十五条（节选）　有关的专门委员会、常务委员会办事机构和工作机构加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_7e25c278474b_75 : Rule :=
  ⟨"有关的专门委员会、常务委员会办事机构和工作机构", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_7e25c278474b_75 (e : Evidence) (f : String → Fact) :
    ((review check_7e25c278474b_75 e).1 = .recorded ↔
      check_7e25c278474b_75.verbs ≠ [] ∧ e.scope check_7e25c278474b_75.context = .yes ∧
      e.sameSubject check_7e25c278474b_75.subject = .yes ∧
      ∀ v ∈ check_7e25c278474b_75.verbs, e.measure v check_7e25c278474b_75.subject = .yes) ∧
    review check_7e25c278474b_75 {e with outcome := f} = ((review check_7e25c278474b_75 e).1, f check_7e25c278474b_75.subject) :=
  ⟨recorded_iff check_7e25c278474b_75 e, outcome_independent check_7e25c278474b_75 e f⟩
example : tests check_7e25c278474b_75 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
