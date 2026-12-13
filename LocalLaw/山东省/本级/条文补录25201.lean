import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《山东省信息化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdfe2e42d15
原文节选
第十八条（节选）　信息工程项目实行项目法人负责制度、招标投标制度和监理制度。
制度实行的事项与前提
-/
def check_e32593167a61_18 : Rule :=
  ⟨"信息工程项目", ["实行"], "项目法人负责制度、招标投标制度和监理制度"⟩
theorem rule_e32593167a61_18 (e : Evidence) (f : String → Fact) :
    ((review check_e32593167a61_18 e).1 = .recorded ↔
      check_e32593167a61_18.verbs ≠ [] ∧ e.scope check_e32593167a61_18.context = .yes ∧
      e.sameSubject check_e32593167a61_18.subject = .yes ∧
      ∀ v ∈ check_e32593167a61_18.verbs, e.measure v check_e32593167a61_18.subject = .yes) ∧
    review check_e32593167a61_18 {e with outcome := f} = ((review check_e32593167a61_18 e).1, f check_e32593167a61_18.subject) :=
  ⟨recorded_iff check_e32593167a61_18 e, outcome_independent check_e32593167a61_18 e f⟩
example : tests check_e32593167a61_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
