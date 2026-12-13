import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《河北省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0
原文节选
第三条（节选）　村镇的规划建设管理坚持统一规划，科学布局，因地制宜，节约用地，有利生产，方便生活，量力而行，分步实施，实现经济效益、社会效益和环境效益的统一。
专门事项的工作原则与地方行动
-/
def check_b963c3a0416f_3 : Rule :=
  ⟨"村镇的规划建设管理", ["坚持"], "统一规划，科学布局，因地制宜，节约用地，有利生产，方便生活，量力而行，分步实施，实现经济效益、社会效益和环境效益的统一"⟩
theorem rule_b963c3a0416f_3 (e : Evidence) (f : String → Fact) :
    ((review check_b963c3a0416f_3 e).1 = .recorded ↔
      check_b963c3a0416f_3.verbs ≠ [] ∧ e.scope check_b963c3a0416f_3.context = .yes ∧
      e.sameSubject check_b963c3a0416f_3.subject = .yes ∧
      ∀ v ∈ check_b963c3a0416f_3.verbs, e.measure v check_b963c3a0416f_3.subject = .yes) ∧
    review check_b963c3a0416f_3 {e with outcome := f} = ((review check_b963c3a0416f_3 e).1, f check_b963c3a0416f_3.subject) :=
  ⟨recorded_iff check_b963c3a0416f_3 e, outcome_independent check_b963c3a0416f_3 e f⟩
example : tests check_b963c3a0416f_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
