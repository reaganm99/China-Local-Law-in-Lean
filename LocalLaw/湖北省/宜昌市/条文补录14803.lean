import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《宜昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6e01dc228e
原文节选
第十二条（节选）　本市实行养犬登记制度。
工作措施与目标分列核对
-/
def check_6274aa828133_12 : Rule :=
  ⟨"本市", ["实行"], "养犬登记制度"⟩
theorem rule_6274aa828133_12 (e : Evidence) (f : String → Fact) :
    ((review check_6274aa828133_12 e).1 = .recorded ↔
      check_6274aa828133_12.verbs ≠ [] ∧ e.scope check_6274aa828133_12.context = .yes ∧
      e.sameSubject check_6274aa828133_12.subject = .yes ∧
      ∀ v ∈ check_6274aa828133_12.verbs, e.measure v check_6274aa828133_12.subject = .yes) ∧
    review check_6274aa828133_12 {e with outcome := f} = ((review check_6274aa828133_12 e).1, f check_6274aa828133_12.subject) :=
  ⟨recorded_iff check_6274aa828133_12 e, outcome_independent check_6274aa828133_12 e f⟩
example : tests check_6274aa828133_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宜昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb0818016812f239660173
原文节选
第九条（节选）　本市实行电动自行车实名登记上牌制度。
工作措施与目标分列核对
-/
def check_86e94c4effaf_9 : Rule :=
  ⟨"本市", ["实行"], "电动自行车实名登记上牌制度"⟩
theorem rule_86e94c4effaf_9 (e : Evidence) (f : String → Fact) :
    ((review check_86e94c4effaf_9 e).1 = .recorded ↔
      check_86e94c4effaf_9.verbs ≠ [] ∧ e.scope check_86e94c4effaf_9.context = .yes ∧
      e.sameSubject check_86e94c4effaf_9.subject = .yes ∧
      ∀ v ∈ check_86e94c4effaf_9.verbs, e.measure v check_86e94c4effaf_9.subject = .yes) ∧
    review check_86e94c4effaf_9 {e with outcome := f} = ((review check_86e94c4effaf_9 e).1, f check_86e94c4effaf_9.subject) :=
  ⟨recorded_iff check_86e94c4effaf_9 e, outcome_independent check_86e94c4effaf_9 e f⟩
example : tests check_86e94c4effaf_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
