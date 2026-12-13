import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a092458479e0
原文节选
第二十八条（节选）　主席团支持村（居）民委员会依法开展工作，维护村（居）民的合法权益。
地方治理明确措施的记录
-/
def check_2cc02d9c2927_28 : Rule :=
  ⟨"主席团支持村（居）民委员会依法开展工作，", ["维护"], "村（居）民的合法权益"⟩
theorem rule_2cc02d9c2927_28 (e : Evidence) (f : String → Fact) :
    ((review check_2cc02d9c2927_28 e).1 = .recorded ↔
      check_2cc02d9c2927_28.verbs ≠ [] ∧ e.scope check_2cc02d9c2927_28.context = .yes ∧
      e.sameSubject check_2cc02d9c2927_28.subject = .yes ∧
      ∀ v ∈ check_2cc02d9c2927_28.verbs, e.measure v check_2cc02d9c2927_28.subject = .yes) ∧
    review check_2cc02d9c2927_28 {e with outcome := f} = ((review check_2cc02d9c2927_28 e).1, f check_2cc02d9c2927_28.subject) :=
  ⟨recorded_iff check_2cc02d9c2927_28 e, outcome_independent check_2cc02d9c2927_28 e f⟩
example : tests check_2cc02d9c2927_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a092458479e0
原文节选
第四十五条（节选）　建立代表履职补贴制度，对无固定收入的代表执行代表职务，由财政给予补贴。
地方治理明确措施的记录
-/
def check_2cc02d9c2927_45 : Rule :=
  ⟨"按原文核实本地适用主体、条件及例外", ["建立"], "代表履职补贴制度"⟩
theorem rule_2cc02d9c2927_45 (e : Evidence) (f : String → Fact) :
    ((review check_2cc02d9c2927_45 e).1 = .recorded ↔
      check_2cc02d9c2927_45.verbs ≠ [] ∧ e.scope check_2cc02d9c2927_45.context = .yes ∧
      e.sameSubject check_2cc02d9c2927_45.subject = .yes ∧
      ∀ v ∈ check_2cc02d9c2927_45.verbs, e.measure v check_2cc02d9c2927_45.subject = .yes) ∧
    review check_2cc02d9c2927_45 {e with outcome := f} = ((review check_2cc02d9c2927_45 e).1, f check_2cc02d9c2927_45.subject) :=
  ⟨recorded_iff check_2cc02d9c2927_45 e, outcome_independent check_2cc02d9c2927_45 e f⟩
example : tests check_2cc02d9c2927_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
