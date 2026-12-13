import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《吉林省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848210e0733
原文节选
第十五条（节选）　地方铁路建设依法实行项目法人负责制度、招标投标制度和工程监理制度。
制度实行的事项与前提
-/
def check_3e23d8a78fae_15 : Rule :=
  ⟨"地方铁路建设依法", ["实行"], "项目法人负责制度、招标投标制度和工程监理制度"⟩
theorem rule_3e23d8a78fae_15 (e : Evidence) (f : String → Fact) :
    ((review check_3e23d8a78fae_15 e).1 = .recorded ↔
      check_3e23d8a78fae_15.verbs ≠ [] ∧ e.scope check_3e23d8a78fae_15.context = .yes ∧
      e.sameSubject check_3e23d8a78fae_15.subject = .yes ∧
      ∀ v ∈ check_3e23d8a78fae_15.verbs, e.measure v check_3e23d8a78fae_15.subject = .yes) ∧
    review check_3e23d8a78fae_15 {e with outcome := f} = ((review check_3e23d8a78fae_15 e).1, f check_3e23d8a78fae_15.subject) :=
  ⟨recorded_iff check_3e23d8a78fae_15 e, outcome_independent check_3e23d8a78fae_15 e f⟩
example : tests check_3e23d8a78fae_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
