import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《白山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bbe53af3a18
原文节选
第二十四条（节选）　科学选择改厕技术模式，推广适宜高寒、干旱地区使用的农村户用无害化卫生旱厕，支持因地制宜开展水冲厕所建设。
制度和政策行动的记录与成效分核
-/
def check_1b4b68a579c9_24 : Rule :=
  ⟨"科学选择改厕技术模式，", ["推广"], "适宜高寒、干旱地区使用的农村户用无害化卫生旱厕，支持因地制宜开展水冲厕所建设"⟩
theorem rule_1b4b68a579c9_24 (e : Evidence) (f : String → Fact) :
    ((review check_1b4b68a579c9_24 e).1 = .recorded ↔
      check_1b4b68a579c9_24.verbs ≠ [] ∧ e.scope check_1b4b68a579c9_24.context = .yes ∧
      e.sameSubject check_1b4b68a579c9_24.subject = .yes ∧
      ∀ v ∈ check_1b4b68a579c9_24.verbs, e.measure v check_1b4b68a579c9_24.subject = .yes) ∧
    review check_1b4b68a579c9_24 {e with outcome := f} = ((review check_1b4b68a579c9_24 e).1, f check_1b4b68a579c9_24.subject) :=
  ⟨recorded_iff check_1b4b68a579c9_24 e, outcome_independent check_1b4b68a579c9_24 e f⟩
example : tests check_1b4b68a579c9_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
