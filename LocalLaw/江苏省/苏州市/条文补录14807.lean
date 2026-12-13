import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《苏州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195414601162524
原文节选
第十六条（节选）　鼓励其他生产经营单位配备相关专业的注册安全工程师。
工作措施与目标分列核对
-/
def check_a9176b608e05_16 : Rule :=
  ⟨"", ["鼓励"], "其他生产经营单位配备相关专业的注册安全工程师"⟩
theorem rule_a9176b608e05_16 (e : Evidence) (f : String → Fact) :
    ((review check_a9176b608e05_16 e).1 = .recorded ↔
      check_a9176b608e05_16.verbs ≠ [] ∧ e.scope check_a9176b608e05_16.context = .yes ∧
      e.sameSubject check_a9176b608e05_16.subject = .yes ∧
      ∀ v ∈ check_a9176b608e05_16.verbs, e.measure v check_a9176b608e05_16.subject = .yes) ∧
    review check_a9176b608e05_16 {e with outcome := f} = ((review check_a9176b608e05_16 e).1, f check_a9176b608e05_16.subject) :=
  ⟨recorded_iff check_a9176b608e05_16 e, outcome_independent check_a9176b608e05_16 e f⟩
example : tests check_a9176b608e05_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第三十四条（节选）　本市推动建立数据交易场所。
工作措施与目标分列核对
-/
def check_d4fabcc0b2f3_34 : Rule :=
  ⟨"本市", ["推动"], "建立数据交易场所"⟩
theorem rule_d4fabcc0b2f3_34 (e : Evidence) (f : String → Fact) :
    ((review check_d4fabcc0b2f3_34 e).1 = .recorded ↔
      check_d4fabcc0b2f3_34.verbs ≠ [] ∧ e.scope check_d4fabcc0b2f3_34.context = .yes ∧
      e.sameSubject check_d4fabcc0b2f3_34.subject = .yes ∧
      ∀ v ∈ check_d4fabcc0b2f3_34.verbs, e.measure v check_d4fabcc0b2f3_34.subject = .yes) ∧
    review check_d4fabcc0b2f3_34 {e with outcome := f} = ((review check_d4fabcc0b2f3_34 e).1, f check_d4fabcc0b2f3_34.subject) :=
  ⟨recorded_iff check_d4fabcc0b2f3_34 e, outcome_independent check_d4fabcc0b2f3_34 e f⟩
example : tests check_d4fabcc0b2f3_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文节选
第十七条（节选）　本市建立停车泊位信息共享机制，推进停车智能化、信息化建设。
工作措施与目标分列核对
-/
def check_8c99fac24514_17 : Rule :=
  ⟨"本市", ["建立"], "停车泊位信息共享机制，推进停车智能化、信息化建设"⟩
theorem rule_8c99fac24514_17 (e : Evidence) (f : String → Fact) :
    ((review check_8c99fac24514_17 e).1 = .recorded ↔
      check_8c99fac24514_17.verbs ≠ [] ∧ e.scope check_8c99fac24514_17.context = .yes ∧
      e.sameSubject check_8c99fac24514_17.subject = .yes ∧
      ∀ v ∈ check_8c99fac24514_17.verbs, e.measure v check_8c99fac24514_17.subject = .yes) ∧
    review check_8c99fac24514_17 {e with outcome := f} = ((review check_8c99fac24514_17 e).1, f check_8c99fac24514_17.subject) :=
  ⟨recorded_iff check_8c99fac24514_17 e, outcome_independent check_8c99fac24514_17 e f⟩
example : tests check_8c99fac24514_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
