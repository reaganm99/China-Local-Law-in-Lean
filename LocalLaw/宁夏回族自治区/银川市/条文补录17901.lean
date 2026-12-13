import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第六条（节选）　城市供水坚持开发水源和计划用水、节约用水相结合，保障水量与保证水质并重的原则，优先保障城市居民生活用水，统筹兼顾生产用水和其他用水。
制度和政策行动的记录与成效分核
-/
def check_148f56f02fb0_6 : Rule :=
  ⟨"城市供水", ["坚持"], "开发水源和计划用水、节约用水相结合，保障水量与保证水质并重的原则，优先保障城市居民生活用水，统筹兼顾生产用水和其他用水"⟩
theorem rule_148f56f02fb0_6 (e : Evidence) (f : String → Fact) :
    ((review check_148f56f02fb0_6 e).1 = .recorded ↔
      check_148f56f02fb0_6.verbs ≠ [] ∧ e.scope check_148f56f02fb0_6.context = .yes ∧
      e.sameSubject check_148f56f02fb0_6.subject = .yes ∧
      ∀ v ∈ check_148f56f02fb0_6.verbs, e.measure v check_148f56f02fb0_6.subject = .yes) ∧
    review check_148f56f02fb0_6 {e with outcome := f} = ((review check_148f56f02fb0_6 e).1, f check_148f56f02fb0_6.subject) :=
  ⟨recorded_iff check_148f56f02fb0_6 e, outcome_independent check_148f56f02fb0_6 e f⟩
example : tests check_148f56f02fb0_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《银川市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3af5b241062
原文节选
第二十九条（节选）　涉及低效产业用地的城市更新项目，在不影响公共安全、环境保护以及特殊功能需求的前提下，鼓励在同一地块内混合布置工业、仓储、研发、办公、商业、服务业等用途互利的功能。
制度和政策行动的记录与成效分核
-/
def check_919a965d6b6f_29 : Rule :=
  ⟨"涉及低效产业用地的城市更新项目，在不影响公共安全、环境保护以及特殊功能需求的前提下，", ["鼓励"], "在同一地块内混合布置工业、仓储、研发、办公、商业、服务业等用途互利的功能"⟩
theorem rule_919a965d6b6f_29 (e : Evidence) (f : String → Fact) :
    ((review check_919a965d6b6f_29 e).1 = .recorded ↔
      check_919a965d6b6f_29.verbs ≠ [] ∧ e.scope check_919a965d6b6f_29.context = .yes ∧
      e.sameSubject check_919a965d6b6f_29.subject = .yes ∧
      ∀ v ∈ check_919a965d6b6f_29.verbs, e.measure v check_919a965d6b6f_29.subject = .yes) ∧
    review check_919a965d6b6f_29 {e with outcome := f} = ((review check_919a965d6b6f_29 e).1, f check_919a965d6b6f_29.subject) :=
  ⟨recorded_iff check_919a965d6b6f_29 e, outcome_independent check_919a965d6b6f_29 e f⟩
example : tests check_919a965d6b6f_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《银川市智慧城市建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816a76a574f
原文节选
第三十五条（节选）　依托大数据应用，建立市、县（市）区、乡镇（街道）、社区（村）统一的行政审批服务模式，使用统一的标准和规范，推进网上审批、网上备案，构建互联网+政务服务的模式，建立统一的政务服务平台。
制度和政策行动的记录与成效分核
-/
def check_92b08fe211a7_35 : Rule :=
  ⟨"依托大数据应用，", ["建立"], "市、县（市）区、乡镇（街道）、社区（村）统一的行政审批服务模式，使用统一的标准和规范，推进网上审批、网上备案，构建互联网+政务服务的模式，建立统一的政务服务平台"⟩
theorem rule_92b08fe211a7_35 (e : Evidence) (f : String → Fact) :
    ((review check_92b08fe211a7_35 e).1 = .recorded ↔
      check_92b08fe211a7_35.verbs ≠ [] ∧ e.scope check_92b08fe211a7_35.context = .yes ∧
      e.sameSubject check_92b08fe211a7_35.subject = .yes ∧
      ∀ v ∈ check_92b08fe211a7_35.verbs, e.measure v check_92b08fe211a7_35.subject = .yes) ∧
    review check_92b08fe211a7_35 {e with outcome := f} = ((review check_92b08fe211a7_35 e).1, f check_92b08fe211a7_35.subject) :=
  ⟨recorded_iff check_92b08fe211a7_35 e, outcome_independent check_92b08fe211a7_35 e f⟩
example : tests check_92b08fe211a7_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《银川市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037cc43d32434
原文节选
第五条（节选）　餐厨垃圾实行统一收集、运输、集中定点处置。
制度和政策行动的记录与成效分核
-/
def check_9ae426393193_5 : Rule :=
  ⟨"餐厨垃圾", ["实行"], "统一收集、运输、集中定点处置"⟩
theorem rule_9ae426393193_5 (e : Evidence) (f : String → Fact) :
    ((review check_9ae426393193_5 e).1 = .recorded ↔
      check_9ae426393193_5.verbs ≠ [] ∧ e.scope check_9ae426393193_5.context = .yes ∧
      e.sameSubject check_9ae426393193_5.subject = .yes ∧
      ∀ v ∈ check_9ae426393193_5.verbs, e.measure v check_9ae426393193_5.subject = .yes) ∧
    review check_9ae426393193_5 {e with outcome := f} = ((review check_9ae426393193_5 e).1, f check_9ae426393193_5.subject) :=
  ⟨recorded_iff check_9ae426393193_5 e, outcome_independent check_9ae426393193_5 e f⟩
example : tests check_9ae426393193_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
