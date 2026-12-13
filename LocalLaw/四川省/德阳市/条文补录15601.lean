import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《德阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7607120bf5
原文节选
第十七条（节选）　本市实行海绵城市设施运行维护责任制度。
地方行动与政策成效分开记录
-/
def check_6807aac419f3_17 : Rule :=
  ⟨"本市", ["实行"], "海绵城市设施运行维护责任制度"⟩
theorem rule_6807aac419f3_17 (e : Evidence) (f : String → Fact) :
    ((review check_6807aac419f3_17 e).1 = .recorded ↔
      check_6807aac419f3_17.verbs ≠ [] ∧ e.scope check_6807aac419f3_17.context = .yes ∧
      e.sameSubject check_6807aac419f3_17.subject = .yes ∧
      ∀ v ∈ check_6807aac419f3_17.verbs, e.measure v check_6807aac419f3_17.subject = .yes) ∧
    review check_6807aac419f3_17 {e with outcome := f} = ((review check_6807aac419f3_17 e).1, f check_6807aac419f3_17.subject) :=
  ⟨recorded_iff check_6807aac419f3_17 e, outcome_independent check_6807aac419f3_17 e f⟩
example : tests check_6807aac419f3_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
