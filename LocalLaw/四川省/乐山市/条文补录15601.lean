import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《乐山大佛世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13ea019c2449e
原文节选
第十一条（节选）　加强九曲栈道岩体稳定性监测和安全性评估，确保通行安全。
地方行动与政策成效分开记录
-/
def check_97f6520b1cbd_11 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "九曲栈道岩体稳定性监测和安全性评估，确保通行安全"⟩
theorem rule_97f6520b1cbd_11 (e : Evidence) (f : String → Fact) :
    ((review check_97f6520b1cbd_11 e).1 = .recorded ↔
      check_97f6520b1cbd_11.verbs ≠ [] ∧ e.scope check_97f6520b1cbd_11.context = .yes ∧
      e.sameSubject check_97f6520b1cbd_11.subject = .yes ∧
      ∀ v ∈ check_97f6520b1cbd_11.verbs, e.measure v check_97f6520b1cbd_11.subject = .yes) ∧
    review check_97f6520b1cbd_11 {e with outcome := f} = ((review check_97f6520b1cbd_11 e).1, f check_97f6520b1cbd_11.subject) :=
  ⟨recorded_iff check_97f6520b1cbd_11 e, outcome_independent check_97f6520b1cbd_11 e f⟩
example : tests check_97f6520b1cbd_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《峨眉山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c
原文节选
第十五条（节选）　建立野生动物致人损害补偿制度。
地方行动与政策成效分开记录
-/
def check_6ddf28d3f5e0_15 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "野生动物致人损害补偿制度"⟩
theorem rule_6ddf28d3f5e0_15 (e : Evidence) (f : String → Fact) :
    ((review check_6ddf28d3f5e0_15 e).1 = .recorded ↔
      check_6ddf28d3f5e0_15.verbs ≠ [] ∧ e.scope check_6ddf28d3f5e0_15.context = .yes ∧
      e.sameSubject check_6ddf28d3f5e0_15.subject = .yes ∧
      ∀ v ∈ check_6ddf28d3f5e0_15.verbs, e.measure v check_6ddf28d3f5e0_15.subject = .yes) ∧
    review check_6ddf28d3f5e0_15 {e with outcome := f} = ((review check_6ddf28d3f5e0_15 e).1, f check_6ddf28d3f5e0_15.subject) :=
  ⟨recorded_iff check_6ddf28d3f5e0_15 e, outcome_independent check_6ddf28d3f5e0_15 e f⟩
example : tests check_6ddf28d3f5e0_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《峨眉山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c
原文节选
第十六条（节选）　加强对以峨眉杜鹃、珙桐为代表的珍稀野生植物的保护，建立珍稀野生植物及植物景观分区和点状保护制度。
地方行动与政策成效分开记录
-/
def check_6ddf28d3f5e0_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "对以峨眉杜鹃、珙桐为代表的珍稀野生植物的保护，建立珍稀野生植物及植物景观分区和点状保护制度"⟩
theorem rule_6ddf28d3f5e0_16 (e : Evidence) (f : String → Fact) :
    ((review check_6ddf28d3f5e0_16 e).1 = .recorded ↔
      check_6ddf28d3f5e0_16.verbs ≠ [] ∧ e.scope check_6ddf28d3f5e0_16.context = .yes ∧
      e.sameSubject check_6ddf28d3f5e0_16.subject = .yes ∧
      ∀ v ∈ check_6ddf28d3f5e0_16.verbs, e.measure v check_6ddf28d3f5e0_16.subject = .yes) ∧
    review check_6ddf28d3f5e0_16 {e with outcome := f} = ((review check_6ddf28d3f5e0_16 e).1, f check_6ddf28d3f5e0_16.subject) :=
  ⟨recorded_iff check_6ddf28d3f5e0_16 e, outcome_independent check_6ddf28d3f5e0_16 e f⟩
example : tests check_6ddf28d3f5e0_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
