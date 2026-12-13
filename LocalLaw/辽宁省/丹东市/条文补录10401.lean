import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第六条（节选）　居民委员会、村民委员会依法发挥基层群众性自治组织的功能和优势，协助做好养老服务工作。
工作措施与目标分列核对
-/
def check_76b65bc62918_6 : Rule :=
  ⟨"居民委员会、村民委员会依法", ["发挥"], "基层群众性自治组织的功能和优势，协助做好养老服务工作"⟩
theorem rule_76b65bc62918_6 (e : Evidence) (f : String → Fact) :
    ((review check_76b65bc62918_6 e).1 = .recorded ↔
      check_76b65bc62918_6.verbs ≠ [] ∧ e.scope check_76b65bc62918_6.context = .yes ∧
      e.sameSubject check_76b65bc62918_6.subject = .yes ∧
      ∀ v ∈ check_76b65bc62918_6.verbs, e.measure v check_76b65bc62918_6.subject = .yes) ∧
    review check_76b65bc62918_6 {e with outcome := f} = ((review check_76b65bc62918_6 e).1, f check_76b65bc62918_6.subject) :=
  ⟨recorded_iff check_76b65bc62918_6 e, outcome_independent check_76b65bc62918_6 e f⟩
example : tests check_76b65bc62918_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第二十五条（节选）　鼓励、支持发展邻里互助、亲友相助、老年人互助、志愿服务等互助养老服务模式，倡导低龄、健康老年人为高龄、空巢、独居、残疾、失能、留守、重病、计划生育特殊家庭等老年人提供志愿服务。
两项措施逐项核对
-/
def check_76b65bc62918_25 : Rule :=
  ⟨"", ["鼓励", "支持"], "发展邻里互助、亲友相助、老年人互助、志愿服务等互助养老服务模式，倡导低龄、健康老年人为高龄、空巢、独居、残疾、失能、留守、重病、计划生育特殊家庭等老年人提供志愿服务"⟩
theorem rule_76b65bc62918_25 (e : Evidence) (f : String → Fact) :
    ((review check_76b65bc62918_25 e).1 = .recorded ↔
      check_76b65bc62918_25.verbs ≠ [] ∧ e.scope check_76b65bc62918_25.context = .yes ∧
      e.sameSubject check_76b65bc62918_25.subject = .yes ∧
      ∀ v ∈ check_76b65bc62918_25.verbs, e.measure v check_76b65bc62918_25.subject = .yes) ∧
    review check_76b65bc62918_25 {e with outcome := f} = ((review check_76b65bc62918_25 e).1, f check_76b65bc62918_25.subject) :=
  ⟨recorded_iff check_76b65bc62918_25 e, outcome_independent check_76b65bc62918_25 e f⟩
example : tests check_76b65bc62918_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《丹东市草莓产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d710434620005
原文节选
第十一条（节选）　积极培育自主创新能力强、生产加工水平高、示范引领效果显著的龙头企业，推进草莓生产经营标准化、规模化、产业化、数字化。
工作措施与目标分列核对
-/
def check_b7136f5f1f43_11 : Rule :=
  ⟨"积极培育自主创新能力强、生产加工水平高、示范引领效果显著的龙头企业，", ["推进"], "草莓生产经营标准化、规模化、产业化、数字化"⟩
theorem rule_b7136f5f1f43_11 (e : Evidence) (f : String → Fact) :
    ((review check_b7136f5f1f43_11 e).1 = .recorded ↔
      check_b7136f5f1f43_11.verbs ≠ [] ∧ e.scope check_b7136f5f1f43_11.context = .yes ∧
      e.sameSubject check_b7136f5f1f43_11.subject = .yes ∧
      ∀ v ∈ check_b7136f5f1f43_11.verbs, e.measure v check_b7136f5f1f43_11.subject = .yes) ∧
    review check_b7136f5f1f43_11 {e with outcome := f} = ((review check_b7136f5f1f43_11 e).1, f check_b7136f5f1f43_11.subject) :=
  ⟨recorded_iff check_b7136f5f1f43_11 e, outcome_independent check_b7136f5f1f43_11 e f⟩
example : tests check_b7136f5f1f43_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
