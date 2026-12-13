import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《宿迁市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185853d09c6179c
原文节选
第五条（节选）　推行县、乡、村农村公路三级路长制，建立健全路长制组织管理体系，明确各级路长职责。
地方行动与政策成效分开记录
-/
def check_0bdce701464a_5 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推行"], "县、乡、村农村公路三级路长制，建立健全路长制组织管理体系，明确各级路长职责"⟩
theorem rule_0bdce701464a_5 (e : Evidence) (f : String → Fact) :
    ((review check_0bdce701464a_5 e).1 = .recorded ↔
      check_0bdce701464a_5.verbs ≠ [] ∧ e.scope check_0bdce701464a_5.context = .yes ∧
      e.sameSubject check_0bdce701464a_5.subject = .yes ∧
      ∀ v ∈ check_0bdce701464a_5.verbs, e.measure v check_0bdce701464a_5.subject = .yes) ∧
    review check_0bdce701464a_5 {e with outcome := f} = ((review check_0bdce701464a_5 e).1, f check_0bdce701464a_5.subject) :=
  ⟨recorded_iff check_0bdce701464a_5 e, outcome_independent check_0bdce701464a_5 e f⟩
example : tests check_0bdce701464a_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宿迁市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850947c937ab
原文节选
第三十四条（节选）　市人民政府与徐州市人民政府协同推进骆马湖水环境基础设施建设，优化产业布局，共同推动骆马湖水环境保护和水生态修复。
地方行动与政策成效分开记录
-/
def check_2c8c98e524ed_34 : Rule :=
  ⟨"市人民政府与徐州市人民政府协同", ["推进"], "骆马湖水环境基础设施建设，优化产业布局，共同推动骆马湖水环境保护和水生态修复"⟩
theorem rule_2c8c98e524ed_34 (e : Evidence) (f : String → Fact) :
    ((review check_2c8c98e524ed_34 e).1 = .recorded ↔
      check_2c8c98e524ed_34.verbs ≠ [] ∧ e.scope check_2c8c98e524ed_34.context = .yes ∧
      e.sameSubject check_2c8c98e524ed_34.subject = .yes ∧
      ∀ v ∈ check_2c8c98e524ed_34.verbs, e.measure v check_2c8c98e524ed_34.subject = .yes) ∧
    review check_2c8c98e524ed_34 {e with outcome := f} = ((review check_2c8c98e524ed_34 e).1, f check_2c8c98e524ed_34.subject) :=
  ⟨recorded_iff check_2c8c98e524ed_34 e, outcome_independent check_2c8c98e524ed_34 e f⟩
example : tests check_2c8c98e524ed_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
