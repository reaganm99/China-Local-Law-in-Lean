import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《克拉玛依市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a316544e525d
原文节选
第十五条（节选）　本市实行养犬核查制度。
工作措施与目标分列核对
-/
def check_04aa9fbc68e8_15 : Rule :=
  ⟨"本市", ["实行"], "养犬核查制度"⟩
theorem rule_04aa9fbc68e8_15 (e : Evidence) (f : String → Fact) :
    ((review check_04aa9fbc68e8_15 e).1 = .recorded ↔
      check_04aa9fbc68e8_15.verbs ≠ [] ∧ e.scope check_04aa9fbc68e8_15.context = .yes ∧
      e.sameSubject check_04aa9fbc68e8_15.subject = .yes ∧
      ∀ v ∈ check_04aa9fbc68e8_15.verbs, e.measure v check_04aa9fbc68e8_15.subject = .yes) ∧
    review check_04aa9fbc68e8_15 {e with outcome := f} = ((review check_04aa9fbc68e8_15 e).1, f check_04aa9fbc68e8_15.subject) :=
  ⟨recorded_iff check_04aa9fbc68e8_15 e, outcome_independent check_04aa9fbc68e8_15 e f⟩
example : tests check_04aa9fbc68e8_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《克拉玛依市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017698bbf7cc2ab5
原文节选
第二十六条（节选）　鼓励和引导市民以文明低碳的方式，举办有关节庆、祭祀活动。
两项措施逐项核对
-/
def check_d3d6930a6fa9_26 : Rule :=
  ⟨"", ["鼓励", "引导"], "市民以文明低碳的方式，举办有关节庆、祭祀活动"⟩
theorem rule_d3d6930a6fa9_26 (e : Evidence) (f : String → Fact) :
    ((review check_d3d6930a6fa9_26 e).1 = .recorded ↔
      check_d3d6930a6fa9_26.verbs ≠ [] ∧ e.scope check_d3d6930a6fa9_26.context = .yes ∧
      e.sameSubject check_d3d6930a6fa9_26.subject = .yes ∧
      ∀ v ∈ check_d3d6930a6fa9_26.verbs, e.measure v check_d3d6930a6fa9_26.subject = .yes) ∧
    review check_d3d6930a6fa9_26 {e with outcome := f} = ((review check_d3d6930a6fa9_26 e).1, f check_d3d6930a6fa9_26.subject) :=
  ⟨recorded_iff check_d3d6930a6fa9_26 e, outcome_independent check_d3d6930a6fa9_26 e f⟩
example : tests check_d3d6930a6fa9_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
