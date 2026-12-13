import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《鄂尔多斯市黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05723fa9c7d2b
原文节选
第三条（节选）　黄河河道管理坚持生态优先、严格保护，统筹规划、系统治理，因地制宜、合理利用的原则。
专门事项的工作原则与地方行动
-/
def check_149fc2916d13_3 : Rule :=
  ⟨"黄河河道管理", ["坚持"], "生态优先、严格保护，统筹规划、系统治理，因地制宜、合理利用的原则"⟩
theorem rule_149fc2916d13_3 (e : Evidence) (f : String → Fact) :
    ((review check_149fc2916d13_3 e).1 = .recorded ↔
      check_149fc2916d13_3.verbs ≠ [] ∧ e.scope check_149fc2916d13_3.context = .yes ∧
      e.sameSubject check_149fc2916d13_3.subject = .yes ∧
      ∀ v ∈ check_149fc2916d13_3.verbs, e.measure v check_149fc2916d13_3.subject = .yes) ∧
    review check_149fc2916d13_3 {e with outcome := f} = ((review check_149fc2916d13_3 e).1, f check_149fc2916d13_3.subject) :=
  ⟨recorded_iff check_149fc2916d13_3 e, outcome_independent check_149fc2916d13_3 e f⟩
example : tests check_149fc2916d13_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
