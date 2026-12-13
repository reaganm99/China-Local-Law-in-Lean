import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《益阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5afb1e521d1a
原文节选
第十五条（节选）　完善新时代文明实践体系，宣讲科学理论和法律政策，培育践行主流价值，丰富活跃文化生活，推动移风易俗，倡导文明健康生活方式，引导群众提高思想觉悟、道德水准和文明素养。
地方行动与政策成效分开记录
-/
def check_9c19719dea49_15 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "新时代文明实践体系，宣讲科学理论和法律政策，培育践行主流价值，丰富活跃文化生活，推动移风易俗，倡导文明健康生活方式，引导群众提高思想觉悟、道德水准和文明素养"⟩
theorem rule_9c19719dea49_15 (e : Evidence) (f : String → Fact) :
    ((review check_9c19719dea49_15 e).1 = .recorded ↔
      check_9c19719dea49_15.verbs ≠ [] ∧ e.scope check_9c19719dea49_15.context = .yes ∧
      e.sameSubject check_9c19719dea49_15.subject = .yes ∧
      ∀ v ∈ check_9c19719dea49_15.verbs, e.measure v check_9c19719dea49_15.subject = .yes) ∧
    review check_9c19719dea49_15 {e with outcome := f} = ((review check_9c19719dea49_15 e).1, f check_9c19719dea49_15.subject) :=
  ⟨recorded_iff check_9c19719dea49_15 e, outcome_independent check_9c19719dea49_15 e f⟩
example : tests check_9c19719dea49_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
