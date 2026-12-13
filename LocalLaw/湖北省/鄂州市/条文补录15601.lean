import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《鄂州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d7f794ca424c
原文节选
第十六条（节选）　鼓励养犬人对犬只进行绝育。
地方行动与政策成效分开记录
-/
def check_ed78a2cbabdc_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "养犬人对犬只进行绝育"⟩
theorem rule_ed78a2cbabdc_16 (e : Evidence) (f : String → Fact) :
    ((review check_ed78a2cbabdc_16 e).1 = .recorded ↔
      check_ed78a2cbabdc_16.verbs ≠ [] ∧ e.scope check_ed78a2cbabdc_16.context = .yes ∧
      e.sameSubject check_ed78a2cbabdc_16.subject = .yes ∧
      ∀ v ∈ check_ed78a2cbabdc_16.verbs, e.measure v check_ed78a2cbabdc_16.subject = .yes) ∧
    review check_ed78a2cbabdc_16 {e with outcome := f} = ((review check_ed78a2cbabdc_16 e).1, f check_ed78a2cbabdc_16.subject) :=
  ⟨recorded_iff check_ed78a2cbabdc_16 e, outcome_independent check_ed78a2cbabdc_16 e f⟩
example : tests check_ed78a2cbabdc_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《鄂州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830253f73ac
原文节选
第十四条（节选）　鼓励和支持见义勇为。
同一事项的两项地方行动记录
-/
def check_abfb1bdaf2ed_14 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "见义勇为"⟩
theorem rule_abfb1bdaf2ed_14 (e : Evidence) (f : String → Fact) :
    ((review check_abfb1bdaf2ed_14 e).1 = .recorded ↔
      check_abfb1bdaf2ed_14.verbs ≠ [] ∧ e.scope check_abfb1bdaf2ed_14.context = .yes ∧
      e.sameSubject check_abfb1bdaf2ed_14.subject = .yes ∧
      ∀ v ∈ check_abfb1bdaf2ed_14.verbs, e.measure v check_abfb1bdaf2ed_14.subject = .yes) ∧
    review check_abfb1bdaf2ed_14 {e with outcome := f} = ((review check_abfb1bdaf2ed_14 e).1, f check_abfb1bdaf2ed_14.subject) :=
  ⟨recorded_iff check_abfb1bdaf2ed_14 e, outcome_independent check_abfb1bdaf2ed_14 e f⟩
example : tests check_abfb1bdaf2ed_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
