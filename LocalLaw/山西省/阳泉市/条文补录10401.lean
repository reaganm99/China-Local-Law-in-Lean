import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《阳泉市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb
原文节选
第三十八条（节选）　市、县（区）人民政府鼓励和引导公民采取文明低碳方式举办婚庆、庆典和祭祀活动，减少大气污染。
两项措施逐项核对
-/
def check_e7df511470a1_38 : Rule :=
  ⟨"市、县（区）人民政府", ["鼓励", "引导"], "公民采取文明低碳方式举办婚庆、庆典和祭祀活动，减少大气污染"⟩
theorem rule_e7df511470a1_38 (e : Evidence) (f : String → Fact) :
    ((review check_e7df511470a1_38 e).1 = .recorded ↔
      check_e7df511470a1_38.verbs ≠ [] ∧ e.scope check_e7df511470a1_38.context = .yes ∧
      e.sameSubject check_e7df511470a1_38.subject = .yes ∧
      ∀ v ∈ check_e7df511470a1_38.verbs, e.measure v check_e7df511470a1_38.subject = .yes) ∧
    review check_e7df511470a1_38 {e with outcome := f} = ((review check_e7df511470a1_38 e).1, f check_e7df511470a1_38.subject) :=
  ⟨recorded_iff check_e7df511470a1_38 e, outcome_independent check_e7df511470a1_38 e f⟩
example : tests check_e7df511470a1_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《阳泉市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451a86dc00f2c
原文节选
第五条（节选）　鼓励社会力量和社会资金参与和支持爱国卫生工作。
工作措施与目标分列核对
-/
def check_3ae52e018cc5_5 : Rule :=
  ⟨"", ["鼓励"], "社会力量和社会资金参与和支持爱国卫生工作"⟩
theorem rule_3ae52e018cc5_5 (e : Evidence) (f : String → Fact) :
    ((review check_3ae52e018cc5_5 e).1 = .recorded ↔
      check_3ae52e018cc5_5.verbs ≠ [] ∧ e.scope check_3ae52e018cc5_5.context = .yes ∧
      e.sameSubject check_3ae52e018cc5_5.subject = .yes ∧
      ∀ v ∈ check_3ae52e018cc5_5.verbs, e.measure v check_3ae52e018cc5_5.subject = .yes) ∧
    review check_3ae52e018cc5_5 {e with outcome := f} = ((review check_3ae52e018cc5_5 e).1, f check_3ae52e018cc5_5.subject) :=
  ⟨recorded_iff check_3ae52e018cc5_5 e, outcome_independent check_3ae52e018cc5_5 e f⟩
example : tests check_3ae52e018cc5_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《阳泉市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176
原文节选
第九条（节选）　鼓励电动自行车带保险销售，鼓励电动自行车所有人投保相关责任保险。
工作措施与目标分列核对
-/
def check_6d4f4192b9b5_9 : Rule :=
  ⟨"", ["鼓励"], "电动自行车带保险销售，鼓励电动自行车所有人投保相关责任保险"⟩
theorem rule_6d4f4192b9b5_9 (e : Evidence) (f : String → Fact) :
    ((review check_6d4f4192b9b5_9 e).1 = .recorded ↔
      check_6d4f4192b9b5_9.verbs ≠ [] ∧ e.scope check_6d4f4192b9b5_9.context = .yes ∧
      e.sameSubject check_6d4f4192b9b5_9.subject = .yes ∧
      ∀ v ∈ check_6d4f4192b9b5_9.verbs, e.measure v check_6d4f4192b9b5_9.subject = .yes) ∧
    review check_6d4f4192b9b5_9 {e with outcome := f} = ((review check_6d4f4192b9b5_9 e).1, f check_6d4f4192b9b5_9.subject) :=
  ⟨recorded_iff check_6d4f4192b9b5_9 e, outcome_independent check_6d4f4192b9b5_9 e f⟩
example : tests check_6d4f4192b9b5_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
