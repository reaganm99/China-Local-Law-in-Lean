import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《绍兴会稽山古香榧群保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685ad068de0f91
原文节选
第二十条（节选）　积极推广标准化栽培技术，鼓励香榧产品申报绿色食品、有机农产品等认证，开发拥有自主知识产权的香榧系列产品，打造区域公用品牌，注册地理标志证明商标，提升品牌竞争力。
制度和政策行动的记录与成效分核
-/
def check_f2245953167f_20 : Rule :=
  ⟨"积极", ["推广"], "标准化栽培技术，鼓励香榧产品申报绿色食品、有机农产品等认证，开发拥有自主知识产权的香榧系列产品，打造区域公用品牌，注册地理标志证明商标，提升品牌竞争力"⟩
theorem rule_f2245953167f_20 (e : Evidence) (f : String → Fact) :
    ((review check_f2245953167f_20 e).1 = .recorded ↔
      check_f2245953167f_20.verbs ≠ [] ∧ e.scope check_f2245953167f_20.context = .yes ∧
      e.sameSubject check_f2245953167f_20.subject = .yes ∧
      ∀ v ∈ check_f2245953167f_20.verbs, e.measure v check_f2245953167f_20.subject = .yes) ∧
    review check_f2245953167f_20 {e with outcome := f} = ((review check_f2245953167f_20 e).1, f check_f2245953167f_20.subject) :=
  ⟨recorded_iff check_f2245953167f_20 e, outcome_independent check_f2245953167f_20 e f⟩
example : tests check_f2245953167f_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
