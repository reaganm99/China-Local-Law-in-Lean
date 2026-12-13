import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《南平市促进科技特派员工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4414b5724b03
原文节选
第三十二条（节选）　鼓励科技特派员自由探索、勇于承担风险，营造鼓励创新、宽容失败的良好氛围。
工作措施与目标分列核对
-/
def check_1337f75b0e61_32 : Rule :=
  ⟨"", ["鼓励"], "科技特派员自由探索、勇于承担风险，营造鼓励创新、宽容失败的良好氛围"⟩
theorem rule_1337f75b0e61_32 (e : Evidence) (f : String → Fact) :
    ((review check_1337f75b0e61_32 e).1 = .recorded ↔
      check_1337f75b0e61_32.verbs ≠ [] ∧ e.scope check_1337f75b0e61_32.context = .yes ∧
      e.sameSubject check_1337f75b0e61_32.subject = .yes ∧
      ∀ v ∈ check_1337f75b0e61_32.verbs, e.measure v check_1337f75b0e61_32.subject = .yes) ∧
    review check_1337f75b0e61_32 {e with outcome := f} = ((review check_1337f75b0e61_32 e).1, f check_1337f75b0e61_32.subject) :=
  ⟨recorded_iff check_1337f75b0e61_32 e, outcome_independent check_1337f75b0e61_32 e f⟩
example : tests check_1337f75b0e61_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2
原文节选
第三十七条（节选）　本市建立不文明行为重点治理清单动态管理制度，对常见的、突出的不文明行为进行重点监督和治理。
工作措施与目标分列核对
-/
def check_f5323bec3bc2_37 : Rule :=
  ⟨"本市", ["建立"], "不文明行为重点治理清单动态管理制度，对常见的、突出的不文明行为进行重点监督和治理"⟩
theorem rule_f5323bec3bc2_37 (e : Evidence) (f : String → Fact) :
    ((review check_f5323bec3bc2_37 e).1 = .recorded ↔
      check_f5323bec3bc2_37.verbs ≠ [] ∧ e.scope check_f5323bec3bc2_37.context = .yes ∧
      e.sameSubject check_f5323bec3bc2_37.subject = .yes ∧
      ∀ v ∈ check_f5323bec3bc2_37.verbs, e.measure v check_f5323bec3bc2_37.subject = .yes) ∧
    review check_f5323bec3bc2_37 {e with outcome := f} = ((review check_f5323bec3bc2_37 e).1, f check_f5323bec3bc2_37.subject) :=
  ⟨recorded_iff check_f5323bec3bc2_37 e, outcome_independent check_f5323bec3bc2_37 e f⟩
example : tests check_f5323bec3bc2_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2
原文节选
第四十条（节选）　本市建立不文明记录制度，对严重不文明行为予以记录。
工作措施与目标分列核对
-/
def check_f5323bec3bc2_40 : Rule :=
  ⟨"本市", ["建立"], "不文明记录制度，对严重不文明行为予以记录"⟩
theorem rule_f5323bec3bc2_40 (e : Evidence) (f : String → Fact) :
    ((review check_f5323bec3bc2_40 e).1 = .recorded ↔
      check_f5323bec3bc2_40.verbs ≠ [] ∧ e.scope check_f5323bec3bc2_40.context = .yes ∧
      e.sameSubject check_f5323bec3bc2_40.subject = .yes ∧
      ∀ v ∈ check_f5323bec3bc2_40.verbs, e.measure v check_f5323bec3bc2_40.subject = .yes) ∧
    review check_f5323bec3bc2_40 {e with outcome := f} = ((review check_f5323bec3bc2_40 e).1, f check_f5323bec3bc2_40.subject) :=
  ⟨recorded_iff check_f5323bec3bc2_40 e, outcome_independent check_f5323bec3bc2_40 e f⟩
example : tests check_f5323bec3bc2_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
