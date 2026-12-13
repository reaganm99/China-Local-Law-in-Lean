import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《安康市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215593a7647a
原文节选
第十条（节选）　12345热线实行二十四小时（含节假日）全时段服务。
制度和政策行动的记录与成效分核
-/
def check_59eb8441898c_10 : Rule :=
  ⟨"12345热线", ["实行"], "二十四小时（含节假日）全时段服务"⟩
theorem rule_59eb8441898c_10 (e : Evidence) (f : String → Fact) :
    ((review check_59eb8441898c_10 e).1 = .recorded ↔
      check_59eb8441898c_10.verbs ≠ [] ∧ e.scope check_59eb8441898c_10.context = .yes ∧
      e.sameSubject check_59eb8441898c_10.subject = .yes ∧
      ∀ v ∈ check_59eb8441898c_10.verbs, e.measure v check_59eb8441898c_10.subject = .yes) ∧
    review check_59eb8441898c_10 {e with outcome := f} = ((review check_59eb8441898c_10 e).1, f check_59eb8441898c_10.subject) :=
  ⟨recorded_iff check_59eb8441898c_10 e, outcome_independent check_59eb8441898c_10 e f⟩
example : tests check_59eb8441898c_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
