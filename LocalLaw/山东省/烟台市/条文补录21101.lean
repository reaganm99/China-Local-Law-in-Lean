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
第九条（节选）　严格保护湿地，维护湿地生态功能稳定；
地方治理明确措施的记录
-/
def check_9f80de44b6b3_9 : Rule :=
  ⟨"严格保护湿地，", ["维护"], "湿地生态功能稳定"⟩
theorem rule_9f80de44b6b3_9 (e : Evidence) (f : String → Fact) :
    ((review check_9f80de44b6b3_9 e).1 = .recorded ↔
      check_9f80de44b6b3_9.verbs ≠ [] ∧ e.scope check_9f80de44b6b3_9.context = .yes ∧
      e.sameSubject check_9f80de44b6b3_9.subject = .yes ∧
      ∀ v ∈ check_9f80de44b6b3_9.verbs, e.measure v check_9f80de44b6b3_9.subject = .yes) ∧
    review check_9f80de44b6b3_9 {e with outcome := f} = ((review check_9f80de44b6b3_9 e).1, f check_9f80de44b6b3_9.subject) :=
  ⟨recorded_iff check_9f80de44b6b3_9 e, outcome_independent check_9f80de44b6b3_9 e f⟩
example : tests check_9f80de44b6b3_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《烟台市养马岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d644825ef4
原文节选
第十一条（节选）　严格保护岛内地质遗迹，根据地质遗迹分布的特点和重要性、稀有性程度，分等级保护地质遗迹。
地方治理明确措施的记录
-/
def check_9f80de44b6b3_11 : Rule :=
  ⟨"严格", ["保护"], "岛内地质遗迹"⟩
theorem rule_9f80de44b6b3_11 (e : Evidence) (f : String → Fact) :
    ((review check_9f80de44b6b3_11 e).1 = .recorded ↔
      check_9f80de44b6b3_11.verbs ≠ [] ∧ e.scope check_9f80de44b6b3_11.context = .yes ∧
      e.sameSubject check_9f80de44b6b3_11.subject = .yes ∧
      ∀ v ∈ check_9f80de44b6b3_11.verbs, e.measure v check_9f80de44b6b3_11.subject = .yes) ∧
    review check_9f80de44b6b3_11 {e with outcome := f} = ((review check_9f80de44b6b3_11 e).1, f check_9f80de44b6b3_11.subject) :=
  ⟨recorded_iff check_9f80de44b6b3_11 e, outcome_independent check_9f80de44b6b3_11 e f⟩
example : tests check_9f80de44b6b3_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《烟台市养马岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d644825ef4
原文节选
第十六条（节选）　以生态环境承载力为前提，严格控制养马岛户籍人口总量，鼓励岛上居民外迁。
鼓励和支持措施的记录
-/
def check_9f80de44b6b3_16 : Rule :=
  ⟨"以生态环境承载力为前提，严格控制养马岛户籍人口总量，", ["鼓励"], "岛上居民外迁"⟩
theorem rule_9f80de44b6b3_16 (e : Evidence) (f : String → Fact) :
    ((review check_9f80de44b6b3_16 e).1 = .recorded ↔
      check_9f80de44b6b3_16.verbs ≠ [] ∧ e.scope check_9f80de44b6b3_16.context = .yes ∧
      e.sameSubject check_9f80de44b6b3_16.subject = .yes ∧
      ∀ v ∈ check_9f80de44b6b3_16.verbs, e.measure v check_9f80de44b6b3_16.subject = .yes) ∧
    review check_9f80de44b6b3_16 {e with outcome := f} = ((review check_9f80de44b6b3_16 e).1, f check_9f80de44b6b3_16.subject) :=
  ⟨recorded_iff check_9f80de44b6b3_16 e, outcome_independent check_9f80de44b6b3_16 e f⟩
example : tests check_9f80de44b6b3_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
