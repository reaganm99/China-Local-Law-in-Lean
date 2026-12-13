import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《宿迁市古黄河马陵河西民便河水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08509cbd61121
原文节选
第五条（节选）　古黄河、马陵河、西民便河水环境保护实行河湖长制。
制度和政策行动的记录与成效分核
-/
def check_5dc8c9ed18b2_5 : Rule :=
  ⟨"古黄河、马陵河、西民便河水环境保护", ["实行"], "河湖长制"⟩
theorem rule_5dc8c9ed18b2_5 (e : Evidence) (f : String → Fact) :
    ((review check_5dc8c9ed18b2_5 e).1 = .recorded ↔
      check_5dc8c9ed18b2_5.verbs ≠ [] ∧ e.scope check_5dc8c9ed18b2_5.context = .yes ∧
      e.sameSubject check_5dc8c9ed18b2_5.subject = .yes ∧
      ∀ v ∈ check_5dc8c9ed18b2_5.verbs, e.measure v check_5dc8c9ed18b2_5.subject = .yes) ∧
    review check_5dc8c9ed18b2_5 {e with outcome := f} = ((review check_5dc8c9ed18b2_5 e).1, f check_5dc8c9ed18b2_5.subject) :=
  ⟨recorded_iff check_5dc8c9ed18b2_5 e, outcome_independent check_5dc8c9ed18b2_5 e f⟩
example : tests check_5dc8c9ed18b2_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宿迁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850831543792
原文节选
第十八条（节选）　道路、广场、停车场和其他公共场所的清扫保洁，推行清洁动力机械化清扫和其他科学合理的低尘作业方式，防治扬尘污染。
制度和政策行动的记录与成效分核
-/
def check_b1c05b6a9296_18 : Rule :=
  ⟨"道路、广场、停车场和其他公共场所的清扫保洁，", ["推行"], "清洁动力机械化清扫和其他科学合理的低尘作业方式，防治扬尘污染"⟩
theorem rule_b1c05b6a9296_18 (e : Evidence) (f : String → Fact) :
    ((review check_b1c05b6a9296_18 e).1 = .recorded ↔
      check_b1c05b6a9296_18.verbs ≠ [] ∧ e.scope check_b1c05b6a9296_18.context = .yes ∧
      e.sameSubject check_b1c05b6a9296_18.subject = .yes ∧
      ∀ v ∈ check_b1c05b6a9296_18.verbs, e.measure v check_b1c05b6a9296_18.subject = .yes) ∧
    review check_b1c05b6a9296_18 {e with outcome := f} = ((review check_b1c05b6a9296_18 e).1, f check_b1c05b6a9296_18.subject) :=
  ⟨recorded_iff check_b1c05b6a9296_18 e, outcome_independent check_b1c05b6a9296_18 e f⟩
example : tests check_b1c05b6a9296_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宿迁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456
原文节选
第十八条（节选）　对无重大消防安全隐患但设施老化的老旧建筑，在确保结构安全的前提下，支持通过功能优化、设施改造提升消防安全水平。
制度和政策行动的记录与成效分核
-/
def check_f98c956b8467_18 : Rule :=
  ⟨"对无重大消防安全隐患但设施老化的老旧建筑，在确保结构安全的前提下，", ["支持"], "通过功能优化、设施改造提升消防安全水平"⟩
theorem rule_f98c956b8467_18 (e : Evidence) (f : String → Fact) :
    ((review check_f98c956b8467_18 e).1 = .recorded ↔
      check_f98c956b8467_18.verbs ≠ [] ∧ e.scope check_f98c956b8467_18.context = .yes ∧
      e.sameSubject check_f98c956b8467_18.subject = .yes ∧
      ∀ v ∈ check_f98c956b8467_18.verbs, e.measure v check_f98c956b8467_18.subject = .yes) ∧
    review check_f98c956b8467_18 {e with outcome := f} = ((review check_f98c956b8467_18 e).1, f check_f98c956b8467_18.subject) :=
  ⟨recorded_iff check_f98c956b8467_18 e, outcome_independent check_f98c956b8467_18 e f⟩
example : tests check_f98c956b8467_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
