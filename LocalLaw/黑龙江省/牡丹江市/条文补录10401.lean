import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第五十三条（节选）　市人民代表大会及其常务委员会加强对地方立法工作的组织协调，发挥在地方立法工作中的主导作用。
工作措施与目标分列核对
-/
def check_6a4070e826e5_53 : Rule :=
  ⟨"市人民代表大会及其常务委员会", ["加强"], "对地方立法工作的组织协调，发挥在地方立法工作中的主导作用"⟩
theorem rule_6a4070e826e5_53 (e : Evidence) (f : String → Fact) :
    ((review check_6a4070e826e5_53 e).1 = .recorded ↔
      check_6a4070e826e5_53.verbs ≠ [] ∧ e.scope check_6a4070e826e5_53.context = .yes ∧
      e.sameSubject check_6a4070e826e5_53.subject = .yes ∧
      ∀ v ∈ check_6a4070e826e5_53.verbs, e.measure v check_6a4070e826e5_53.subject = .yes) ∧
    review check_6a4070e826e5_53 {e with outcome := f} = ((review check_6a4070e826e5_53 e).1, f check_6a4070e826e5_53.subject) :=
  ⟨recorded_iff check_6a4070e826e5_53 e, outcome_independent check_6a4070e826e5_53 e f⟩
example : tests check_6a4070e826e5_53 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第七十四条（节选）　市人民代表大会常务委员会法制工作机构加强地方立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_6a4070e826e5_74 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作机构", ["加强"], "地方立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_6a4070e826e5_74 (e : Evidence) (f : String → Fact) :
    ((review check_6a4070e826e5_74 e).1 = .recorded ↔
      check_6a4070e826e5_74.verbs ≠ [] ∧ e.scope check_6a4070e826e5_74.context = .yes ∧
      e.sameSubject check_6a4070e826e5_74.subject = .yes ∧
      ∀ v ∈ check_6a4070e826e5_74.verbs, e.measure v check_6a4070e826e5_74.subject = .yes) ∧
    review check_6a4070e826e5_74 {e with outcome := f} = ((review check_6a4070e826e5_74 e).1, f check_6a4070e826e5_74.subject) :=
  ⟨recorded_iff check_6a4070e826e5_74 e, outcome_independent check_6a4070e826e5_74 e f⟩
example : tests check_6a4070e826e5_74 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第四条（节选）　市人民代表大会实行民主集中制的原则，充分发扬民主，集体行使职权。
工作措施与目标分列核对
-/
def check_4644d65bf309_4 : Rule :=
  ⟨"市人民代表大会", ["实行"], "民主集中制的原则，充分发扬民主，集体行使职权"⟩
theorem rule_4644d65bf309_4 (e : Evidence) (f : String → Fact) :
    ((review check_4644d65bf309_4 e).1 = .recorded ↔
      check_4644d65bf309_4.verbs ≠ [] ∧ e.scope check_4644d65bf309_4.context = .yes ∧
      e.sameSubject check_4644d65bf309_4.subject = .yes ∧
      ∀ v ∈ check_4644d65bf309_4.verbs, e.measure v check_4644d65bf309_4.subject = .yes) ∧
    review check_4644d65bf309_4 {e with outcome := f} = ((review check_4644d65bf309_4 e).1, f check_4644d65bf309_4.subject) :=
  ⟨recorded_iff check_4644d65bf309_4 e, outcome_independent check_4644d65bf309_4 e f⟩
example : tests check_4644d65bf309_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
