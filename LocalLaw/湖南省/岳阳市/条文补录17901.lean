import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《岳阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b71973602792
原文节选
第二条（节选）　本市行政区域内养犬，按照重点管理区和一般管理区实行分区管理。
制度和政策行动的记录与成效分核
-/
def check_76c4aca612f7_2 : Rule :=
  ⟨"本市行政区域内养犬，按照重点管理区和一般管理区", ["实行"], "分区管理"⟩
theorem rule_76c4aca612f7_2 (e : Evidence) (f : String → Fact) :
    ((review check_76c4aca612f7_2 e).1 = .recorded ↔
      check_76c4aca612f7_2.verbs ≠ [] ∧ e.scope check_76c4aca612f7_2.context = .yes ∧
      e.sameSubject check_76c4aca612f7_2.subject = .yes ∧
      ∀ v ∈ check_76c4aca612f7_2.verbs, e.measure v check_76c4aca612f7_2.subject = .yes) ∧
    review check_76c4aca612f7_2 {e with outcome := f} = ((review check_76c4aca612f7_2 e).1, f check_76c4aca612f7_2.subject) :=
  ⟨recorded_iff check_76c4aca612f7_2 e, outcome_independent check_76c4aca612f7_2 e f⟩
example : tests check_76c4aca612f7_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《岳阳市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d31014da21790
原文节选
第九条（节选）　停车设施实行分类定位、差别供给，提高利用效率；
制度和政策行动的记录与成效分核
-/
def check_32942594e3c1_9 : Rule :=
  ⟨"停车设施", ["实行"], "分类定位、差别供给，提高利用效率"⟩
theorem rule_32942594e3c1_9 (e : Evidence) (f : String → Fact) :
    ((review check_32942594e3c1_9 e).1 = .recorded ↔
      check_32942594e3c1_9.verbs ≠ [] ∧ e.scope check_32942594e3c1_9.context = .yes ∧
      e.sameSubject check_32942594e3c1_9.subject = .yes ∧
      ∀ v ∈ check_32942594e3c1_9.verbs, e.measure v check_32942594e3c1_9.subject = .yes) ∧
    review check_32942594e3c1_9 {e with outcome := f} = ((review check_32942594e3c1_9 e).1, f check_32942594e3c1_9.subject) :=
  ⟨recorded_iff check_32942594e3c1_9 e, outcome_independent check_32942594e3c1_9 e f⟩
example : tests check_32942594e3c1_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
