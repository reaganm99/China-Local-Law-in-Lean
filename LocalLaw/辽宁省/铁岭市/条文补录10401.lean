import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第七十三条（节选）　市人民代表大会常务委员会工作机构加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_7ec78885903d_73 : Rule :=
  ⟨"市人民代表大会常务委员会工作机构", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_7ec78885903d_73 (e : Evidence) (f : String → Fact) :
    ((review check_7ec78885903d_73 e).1 = .recorded ↔
      check_7ec78885903d_73.verbs ≠ [] ∧ e.scope check_7ec78885903d_73.context = .yes ∧
      e.sameSubject check_7ec78885903d_73.subject = .yes ∧
      ∀ v ∈ check_7ec78885903d_73.verbs, e.measure v check_7ec78885903d_73.subject = .yes) ∧
    review check_7ec78885903d_73 {e with outcome := f} = ((review check_7ec78885903d_73 e).1, f check_7ec78885903d_73.subject) :=
  ⟨recorded_iff check_7ec78885903d_73 e, outcome_independent check_7ec78885903d_73 e f⟩
example : tests check_7ec78885903d_73 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
