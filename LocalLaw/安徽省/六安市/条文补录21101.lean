import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《六安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760787f41237ad
原文节选
第十四条（节选）　文明旅游，尊重当地风俗习惯、文化传统，爱护自然环境、文物古迹和旅游设施，服从管理，遵守旅游安全警示规定。
地方治理明确措施的记录
-/
def check_31e7b31fb763_14 : Rule :=
  ⟨"文明旅游，", ["尊重"], "当地风俗习惯、文化传统"⟩
theorem rule_31e7b31fb763_14 (e : Evidence) (f : String → Fact) :
    ((review check_31e7b31fb763_14 e).1 = .recorded ↔
      check_31e7b31fb763_14.verbs ≠ [] ∧ e.scope check_31e7b31fb763_14.context = .yes ∧
      e.sameSubject check_31e7b31fb763_14.subject = .yes ∧
      ∀ v ∈ check_31e7b31fb763_14.verbs, e.measure v check_31e7b31fb763_14.subject = .yes) ∧
    review check_31e7b31fb763_14 {e with outcome := f} = ((review check_31e7b31fb763_14 e).1, f check_31e7b31fb763_14.subject) :=
  ⟨recorded_iff check_31e7b31fb763_14 e, outcome_independent check_31e7b31fb763_14 e f⟩
example : tests check_31e7b31fb763_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《六安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760787f41237ad
原文节选
第十六条（节选）　文明经商，诚信经营，公平竞争，热情服务，尊重消费者合法权益。
地方治理明确措施的记录
-/
def check_31e7b31fb763_16 : Rule :=
  ⟨"文明经商，诚信经营，公平竞争，热情服务，", ["尊重"], "消费者合法权益"⟩
theorem rule_31e7b31fb763_16 (e : Evidence) (f : String → Fact) :
    ((review check_31e7b31fb763_16 e).1 = .recorded ↔
      check_31e7b31fb763_16.verbs ≠ [] ∧ e.scope check_31e7b31fb763_16.context = .yes ∧
      e.sameSubject check_31e7b31fb763_16.subject = .yes ∧
      ∀ v ∈ check_31e7b31fb763_16.verbs, e.measure v check_31e7b31fb763_16.subject = .yes) ∧
    review check_31e7b31fb763_16 {e with outcome := f} = ((review check_31e7b31fb763_16 e).1, f check_31e7b31fb763_16.subject) :=
  ⟨recorded_iff check_31e7b31fb763_16 e, outcome_independent check_31e7b31fb763_16 e f⟩
example : tests check_31e7b31fb763_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《六安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760787f41237ad
原文节选
第十七条（节选）　尊师重教、立德树人，培育健康向上的校园文化。
地方治理明确措施的记录
-/
def check_31e7b31fb763_17 : Rule :=
  ⟨"尊师重教、立德树人，", ["培育"], "健康向上的校园文化"⟩
theorem rule_31e7b31fb763_17 (e : Evidence) (f : String → Fact) :
    ((review check_31e7b31fb763_17 e).1 = .recorded ↔
      check_31e7b31fb763_17.verbs ≠ [] ∧ e.scope check_31e7b31fb763_17.context = .yes ∧
      e.sameSubject check_31e7b31fb763_17.subject = .yes ∧
      ∀ v ∈ check_31e7b31fb763_17.verbs, e.measure v check_31e7b31fb763_17.subject = .yes) ∧
    review check_31e7b31fb763_17 {e with outcome := f} = ((review check_31e7b31fb763_17 e).1, f check_31e7b31fb763_17.subject) :=
  ⟨recorded_iff check_31e7b31fb763_17 e, outcome_independent check_31e7b31fb763_17 e f⟩
example : tests check_31e7b31fb763_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《六安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760787f41237ad
原文节选
第十八条（节选）　自觉维护社区秩序，遵守居民公约和物业管理规约，积极参与和谐社区共建。
地方治理明确措施的记录
-/
def check_31e7b31fb763_18 : Rule :=
  ⟨"自觉维护社区秩序，", ["遵守"], "居民公约和物业管理规约"⟩
theorem rule_31e7b31fb763_18 (e : Evidence) (f : String → Fact) :
    ((review check_31e7b31fb763_18 e).1 = .recorded ↔
      check_31e7b31fb763_18.verbs ≠ [] ∧ e.scope check_31e7b31fb763_18.context = .yes ∧
      e.sameSubject check_31e7b31fb763_18.subject = .yes ∧
      ∀ v ∈ check_31e7b31fb763_18.verbs, e.measure v check_31e7b31fb763_18.subject = .yes) ∧
    review check_31e7b31fb763_18 {e with outcome := f} = ((review check_31e7b31fb763_18 e).1, f check_31e7b31fb763_18.subject) :=
  ⟨recorded_iff check_31e7b31fb763_18 e, outcome_independent check_31e7b31fb763_18 e f⟩
example : tests check_31e7b31fb763_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
