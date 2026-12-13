import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第二条（节选）　常务委员会行使监督职权的程序，适用监督法和本办法，以及有关法律、法规的规定。
专门事项的工作原则与地方行动
-/
def check_3bc990566fe4_2 : Rule :=
  ⟨"常务委员会", ["行使"], "监督职权的程序，适用监督法和本办法，以及有关法律、法规的规定"⟩
theorem rule_3bc990566fe4_2 (e : Evidence) (f : String → Fact) :
    ((review check_3bc990566fe4_2 e).1 = .recorded ↔
      check_3bc990566fe4_2.verbs ≠ [] ∧ e.scope check_3bc990566fe4_2.context = .yes ∧
      e.sameSubject check_3bc990566fe4_2.subject = .yes ∧
      ∀ v ∈ check_3bc990566fe4_2.verbs, e.measure v check_3bc990566fe4_2.subject = .yes) ∧
    review check_3bc990566fe4_2 {e with outcome := f} = ((review check_3bc990566fe4_2 e).1, f check_3bc990566fe4_2.subject) :=
  ⟨recorded_iff check_3bc990566fe4_2 e, outcome_independent check_3bc990566fe4_2 e f⟩
example : tests check_3bc990566fe4_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f5804524625
原文节选
第四条（节选）　水土保持工作实行预防为主，全面规划，综合防治，因地制宜，加强管理，注重效益的方针。
专门事项的工作原则与地方行动
-/
def check_0ce113956418_4 : Rule :=
  ⟨"水土保持工作", ["实行"], "预防为主，全面规划，综合防治，因地制宜，加强管理，注重效益的方针"⟩
theorem rule_0ce113956418_4 (e : Evidence) (f : String → Fact) :
    ((review check_0ce113956418_4 e).1 = .recorded ↔
      check_0ce113956418_4.verbs ≠ [] ∧ e.scope check_0ce113956418_4.context = .yes ∧
      e.sameSubject check_0ce113956418_4.subject = .yes ∧
      ∀ v ∈ check_0ce113956418_4.verbs, e.measure v check_0ce113956418_4.subject = .yes) ∧
    review check_0ce113956418_4 {e with outcome := f} = ((review check_0ce113956418_4 e).1, f check_0ce113956418_4.subject) :=
  ⟨recorded_iff check_0ce113956418_4 e, outcome_independent check_0ce113956418_4 e f⟩
example : tests check_0ce113956418_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省无线电电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849db9b08c8
原文节选
第八条（节选）　省无线电管理机构负责制定全省无线电电磁环境保护制度，审查保护规划和保护区划定方案，协调跨行政区域及边境地区的有关保护工作。
专门事项的工作原则与地方行动
-/
def check_7de1530649c5_8 : Rule :=
  ⟨"省无线电管理机构负责", ["制定"], "全省无线电电磁环境保护制度，审查保护规划和保护区划定方案，协调跨行政区域及边境地区的有关保护工作"⟩
theorem rule_7de1530649c5_8 (e : Evidence) (f : String → Fact) :
    ((review check_7de1530649c5_8 e).1 = .recorded ↔
      check_7de1530649c5_8.verbs ≠ [] ∧ e.scope check_7de1530649c5_8.context = .yes ∧
      e.sameSubject check_7de1530649c5_8.subject = .yes ∧
      ∀ v ∈ check_7de1530649c5_8.verbs, e.measure v check_7de1530649c5_8.subject = .yes) ∧
    review check_7de1530649c5_8 {e with outcome := f} = ((review check_7de1530649c5_8 e).1, f check_7de1530649c5_8.subject) :=
  ⟨recorded_iff check_7de1530649c5_8 e, outcome_independent check_7de1530649c5_8 e f⟩
example : tests check_7de1530649c5_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
