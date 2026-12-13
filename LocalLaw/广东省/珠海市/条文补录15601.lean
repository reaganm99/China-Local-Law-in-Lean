import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《珠海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9547436f329b
原文节选
第三条（节选）　实行男女平等是国家的基本国策，保障妇女的合法权益是全社会的共同责任。
地方行动与政策成效分开记录
-/
def check_ccfc7a60feb6_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "男女平等是国家的基本国策，保障妇女的合法权益是全社会的共同责任"⟩
theorem rule_ccfc7a60feb6_3 (e : Evidence) (f : String → Fact) :
    ((review check_ccfc7a60feb6_3 e).1 = .recorded ↔
      check_ccfc7a60feb6_3.verbs ≠ [] ∧ e.scope check_ccfc7a60feb6_3.context = .yes ∧
      e.sameSubject check_ccfc7a60feb6_3.subject = .yes ∧
      ∀ v ∈ check_ccfc7a60feb6_3.verbs, e.measure v check_ccfc7a60feb6_3.subject = .yes) ∧
    review check_ccfc7a60feb6_3 {e with outcome := f} = ((review check_ccfc7a60feb6_3 e).1, f check_ccfc7a60feb6_3.subject) :=
  ⟨recorded_iff check_ccfc7a60feb6_3 e, outcome_independent check_ccfc7a60feb6_3 e f⟩
example : tests check_ccfc7a60feb6_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《珠海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9547436f329b
原文节选
第六条（节选）　市妇女儿童工作委员会设立妇女事务咨询委员会。
地方行动与政策成效分开记录
-/
def check_ccfc7a60feb6_6 : Rule :=
  ⟨"市妇女儿童工作委员会", ["设立"], "妇女事务咨询委员会"⟩
theorem rule_ccfc7a60feb6_6 (e : Evidence) (f : String → Fact) :
    ((review check_ccfc7a60feb6_6 e).1 = .recorded ↔
      check_ccfc7a60feb6_6.verbs ≠ [] ∧ e.scope check_ccfc7a60feb6_6.context = .yes ∧
      e.sameSubject check_ccfc7a60feb6_6.subject = .yes ∧
      ∀ v ∈ check_ccfc7a60feb6_6.verbs, e.measure v check_ccfc7a60feb6_6.subject = .yes) ∧
    review check_ccfc7a60feb6_6 {e with outcome := f} = ((review check_ccfc7a60feb6_6 e).1, f check_ccfc7a60feb6_6.subject) :=
  ⟨recorded_iff check_ccfc7a60feb6_6 e, outcome_independent check_ccfc7a60feb6_6 e f⟩
example : tests check_ccfc7a60feb6_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《珠海市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
原文节选
第二十九条（节选）　建立健全精神文明建设先进典型礼遇和帮扶制度。
地方行动与政策成效分开记录
-/
def check_a7368e6db50d_29 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "精神文明建设先进典型礼遇和帮扶制度"⟩
theorem rule_a7368e6db50d_29 (e : Evidence) (f : String → Fact) :
    ((review check_a7368e6db50d_29 e).1 = .recorded ↔
      check_a7368e6db50d_29.verbs ≠ [] ∧ e.scope check_a7368e6db50d_29.context = .yes ∧
      e.sameSubject check_a7368e6db50d_29.subject = .yes ∧
      ∀ v ∈ check_a7368e6db50d_29.verbs, e.measure v check_a7368e6db50d_29.subject = .yes) ∧
    review check_a7368e6db50d_29 {e with outcome := f} = ((review check_a7368e6db50d_29 e).1, f check_a7368e6db50d_29.subject) :=
  ⟨recorded_iff check_a7368e6db50d_29 e, outcome_independent check_a7368e6db50d_29 e f⟩
example : tests check_a7368e6db50d_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
