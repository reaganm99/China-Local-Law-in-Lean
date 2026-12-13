import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第四十九条（节选）　本市与北京市、河北省建立自贸试验区创新合作机制，发挥自贸试验区在促进京津冀以及北方地区科技创新、引领地区产业升级等方面的积极作用，促进创新资源和创新成果开放共享。
制度建立的事项与责任范围
-/
def check_fa197034e485_49 : Rule :=
  ⟨"本市与北京市、河北省", ["建立"], "自贸试验区创新合作机制"⟩
theorem rule_fa197034e485_49 (e : Evidence) (f : String → Fact) :
    ((review check_fa197034e485_49 e).1 = .recorded ↔
      check_fa197034e485_49.verbs ≠ [] ∧ e.scope check_fa197034e485_49.context = .yes ∧
      e.sameSubject check_fa197034e485_49.subject = .yes ∧
      ∀ v ∈ check_fa197034e485_49.verbs, e.measure v check_fa197034e485_49.subject = .yes) ∧
    review check_fa197034e485_49 {e with outcome := f} = ((review check_fa197034e485_49 e).1, f check_fa197034e485_49.subject) :=
  ⟨recorded_iff check_fa197034e485_49 e, outcome_independent check_fa197034e485_49 e f⟩
example : tests check_fa197034e485_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
