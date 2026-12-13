import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《四川省长江水源涵养保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880061339e7
原文节选
第十三条（节选）　边远山区各级人民政府要引导群众科学耕作，逐步改变刀耕火种，倒山轮作的耕作方式，建设固定的基本农耕土地。
地方措施的行为与目标分别核实
-/
def check_7a3dcbde77b3_13 : Rule :=
  ⟨"边远山区各级人民政府要", ["引导"], "群众科学耕作，逐步改变刀耕火种，倒山轮作的耕作方式，建设固定的基本农耕土地"⟩
theorem rule_7a3dcbde77b3_13 (e : Evidence) (f : String → Fact) :
    ((review check_7a3dcbde77b3_13 e).1 = .recorded ↔
      check_7a3dcbde77b3_13.verbs ≠ [] ∧ e.scope check_7a3dcbde77b3_13.context = .yes ∧
      e.sameSubject check_7a3dcbde77b3_13.subject = .yes ∧
      ∀ v ∈ check_7a3dcbde77b3_13.verbs, e.measure v check_7a3dcbde77b3_13.subject = .yes) ∧
    review check_7a3dcbde77b3_13 {e with outcome := f} = ((review check_7a3dcbde77b3_13 e).1, f check_7a3dcbde77b3_13.subject) :=
  ⟨recorded_iff check_7a3dcbde77b3_13 e, outcome_independent check_7a3dcbde77b3_13 e f⟩
example : tests check_7a3dcbde77b3_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第四十二条（节选）　地方各级人民政府鼓励和扶持防震减灾技术、装备的研究开发与推广运用。
同一对象的两项工作措施分别核实
-/
def check_e6dde9287e30_42 : Rule :=
  ⟨"地方各级人民政府", ["鼓励", "扶持"], "防震减灾技术、装备的研究开发与推广运用"⟩
theorem rule_e6dde9287e30_42 (e : Evidence) (f : String → Fact) :
    ((review check_e6dde9287e30_42 e).1 = .recorded ↔
      check_e6dde9287e30_42.verbs ≠ [] ∧ e.scope check_e6dde9287e30_42.context = .yes ∧
      e.sameSubject check_e6dde9287e30_42.subject = .yes ∧
      ∀ v ∈ check_e6dde9287e30_42.verbs, e.measure v check_e6dde9287e30_42.subject = .yes) ∧
    review check_e6dde9287e30_42 {e with outcome := f} = ((review check_e6dde9287e30_42 e).1, f check_e6dde9287e30_42.subject) :=
  ⟨recorded_iff check_e6dde9287e30_42 e, outcome_independent check_e6dde9287e30_42 e f⟩
example : tests check_e6dde9287e30_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
