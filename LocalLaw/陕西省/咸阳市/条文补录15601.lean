import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文节选
第二十五条（节选）　推进居民生活、农业生产、商业活动燃煤（薪）的清洁能源改造，采取以电代煤、以气代煤，以及地热能、生物质能、风能和太阳能等清洁能源替代。
地方行动与政策成效分开记录
-/
def check_56768805f4ca_25 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "居民生活、农业生产、商业活动燃煤（薪）的清洁能源改造，采取以电代煤、以气代煤，以及地热能、生物质能、风能和太阳能等清洁能源替代"⟩
theorem rule_56768805f4ca_25 (e : Evidence) (f : String → Fact) :
    ((review check_56768805f4ca_25 e).1 = .recorded ↔
      check_56768805f4ca_25.verbs ≠ [] ∧ e.scope check_56768805f4ca_25.context = .yes ∧
      e.sameSubject check_56768805f4ca_25.subject = .yes ∧
      ∀ v ∈ check_56768805f4ca_25.verbs, e.measure v check_56768805f4ca_25.subject = .yes) ∧
    review check_56768805f4ca_25 {e with outcome := f} = ((review check_56768805f4ca_25 e).1, f check_56768805f4ca_25.subject) :=
  ⟨recorded_iff check_56768805f4ca_25 e, outcome_independent check_56768805f4ca_25 e f⟩
example : tests check_56768805f4ca_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
