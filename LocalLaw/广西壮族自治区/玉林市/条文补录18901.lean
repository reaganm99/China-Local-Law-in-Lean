import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《玉林市法治乡村建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce10ed44196
原文节选
第二十一条（节选）　街道办事处、居民委员会履行法治乡村建设相关职责，分别适用本条例关于镇人民政府、村民委员会的规定。
专门事项的工作原则与地方行动
-/
def check_64aa5dbb1016_21 : Rule :=
  ⟨"街道办事处、居民委员会", ["履行"], "法治乡村建设相关职责，分别适用本条例关于镇人民政府、村民委员会的规定"⟩
theorem rule_64aa5dbb1016_21 (e : Evidence) (f : String → Fact) :
    ((review check_64aa5dbb1016_21 e).1 = .recorded ↔
      check_64aa5dbb1016_21.verbs ≠ [] ∧ e.scope check_64aa5dbb1016_21.context = .yes ∧
      e.sameSubject check_64aa5dbb1016_21.subject = .yes ∧
      ∀ v ∈ check_64aa5dbb1016_21.verbs, e.measure v check_64aa5dbb1016_21.subject = .yes) ∧
    review check_64aa5dbb1016_21 {e with outcome := f} = ((review check_64aa5dbb1016_21 e).1, f check_64aa5dbb1016_21.subject) :=
  ⟨recorded_iff check_64aa5dbb1016_21 e, outcome_independent check_64aa5dbb1016_21 e f⟩
example : tests check_64aa5dbb1016_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
