import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《烟台市养马岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d644825ef4
原文节选
第十八条（节选）　优先发展公共交通，推广使用新能源汽车和其他清洁交通工具，倡导绿色、低碳出行。
制度和政策行动的记录与成效分核
-/
def check_9f80de44b6b3_18 : Rule :=
  ⟨"优先发展公共交通，", ["推广"], "使用新能源汽车和其他清洁交通工具，倡导绿色、低碳出行"⟩
theorem rule_9f80de44b6b3_18 (e : Evidence) (f : String → Fact) :
    ((review check_9f80de44b6b3_18 e).1 = .recorded ↔
      check_9f80de44b6b3_18.verbs ≠ [] ∧ e.scope check_9f80de44b6b3_18.context = .yes ∧
      e.sameSubject check_9f80de44b6b3_18.subject = .yes ∧
      ∀ v ∈ check_9f80de44b6b3_18.verbs, e.measure v check_9f80de44b6b3_18.subject = .yes) ∧
    review check_9f80de44b6b3_18 {e with outcome := f} = ((review check_9f80de44b6b3_18 e).1, f check_9f80de44b6b3_18.subject) :=
  ⟨recorded_iff check_9f80de44b6b3_18 e, outcome_independent check_9f80de44b6b3_18 e f⟩
example : tests check_9f80de44b6b3_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《烟台市养马岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d644825ef4
原文节选
第二十条（节选）　合理设置岛内垃圾收集、转运、处置设施，加强对生活垃圾、建筑垃圾以及养殖废弃物等的管控，防止污染环境。
制度和政策行动的记录与成效分核
-/
def check_9f80de44b6b3_20 : Rule :=
  ⟨"合理设置岛内垃圾收集、转运、处置设施，", ["加强"], "对生活垃圾、建筑垃圾以及养殖废弃物等的管控，防止污染环境"⟩
theorem rule_9f80de44b6b3_20 (e : Evidence) (f : String → Fact) :
    ((review check_9f80de44b6b3_20 e).1 = .recorded ↔
      check_9f80de44b6b3_20.verbs ≠ [] ∧ e.scope check_9f80de44b6b3_20.context = .yes ∧
      e.sameSubject check_9f80de44b6b3_20.subject = .yes ∧
      ∀ v ∈ check_9f80de44b6b3_20.verbs, e.measure v check_9f80de44b6b3_20.subject = .yes) ∧
    review check_9f80de44b6b3_20 {e with outcome := f} = ((review check_9f80de44b6b3_20 e).1, f check_9f80de44b6b3_20.subject) :=
  ⟨recorded_iff check_9f80de44b6b3_20 e, outcome_independent check_9f80de44b6b3_20 e f⟩
example : tests check_9f80de44b6b3_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《烟台市养马岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d644825ef4
原文节选
第二十一条（节选）　组织开展对破损裸露山体、受损海岸线的生态治理，恢复地形地貌。
制度和政策行动的记录与成效分核
-/
def check_9f80de44b6b3_21 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["组织开展"], "对破损裸露山体、受损海岸线的生态治理，恢复地形地貌"⟩
theorem rule_9f80de44b6b3_21 (e : Evidence) (f : String → Fact) :
    ((review check_9f80de44b6b3_21 e).1 = .recorded ↔
      check_9f80de44b6b3_21.verbs ≠ [] ∧ e.scope check_9f80de44b6b3_21.context = .yes ∧
      e.sameSubject check_9f80de44b6b3_21.subject = .yes ∧
      ∀ v ∈ check_9f80de44b6b3_21.verbs, e.measure v check_9f80de44b6b3_21.subject = .yes) ∧
    review check_9f80de44b6b3_21 {e with outcome := f} = ((review check_9f80de44b6b3_21 e).1, f check_9f80de44b6b3_21.subject) :=
  ⟨recorded_iff check_9f80de44b6b3_21 e, outcome_independent check_9f80de44b6b3_21 e f⟩
example : tests check_9f80de44b6b3_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
