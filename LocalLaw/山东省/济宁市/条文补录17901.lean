import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第八条（节选）　推进鲁南经济圈一体化发展，服务黄河流域生态保护和高质量发展战略，加强与京津冀、长三角等地区的联系和交流，与外市协同推进优化营商环境工作，形成要素自由流动的统一开放市场。
制度和政策行动的记录与成效分核
-/
def check_51c0390a6eaf_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "鲁南经济圈一体化发展，服务黄河流域生态保护和高质量发展战略，加强与京津冀、长三角等地区的联系和交流，与外市协同推进优化营商环境工作，形成要素自由流动的统一开放市场"⟩
theorem rule_51c0390a6eaf_8 (e : Evidence) (f : String → Fact) :
    ((review check_51c0390a6eaf_8 e).1 = .recorded ↔
      check_51c0390a6eaf_8.verbs ≠ [] ∧ e.scope check_51c0390a6eaf_8.context = .yes ∧
      e.sameSubject check_51c0390a6eaf_8.subject = .yes ∧
      ∀ v ∈ check_51c0390a6eaf_8.verbs, e.measure v check_51c0390a6eaf_8.subject = .yes) ∧
    review check_51c0390a6eaf_8 {e with outcome := f} = ((review check_51c0390a6eaf_8 e).1, f check_51c0390a6eaf_8.subject) :=
  ⟨recorded_iff check_51c0390a6eaf_8 e, outcome_independent check_51c0390a6eaf_8 e f⟩
example : tests check_51c0390a6eaf_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第三条（节选）　水环境保护坚持党委领导、政府主导、社会参与，科学规划、综合施策，保护优先、防治结合，生态补偿、损害担责的原则。
制度和政策行动的记录与成效分核
-/
def check_037a28b8c8f0_3 : Rule :=
  ⟨"水环境保护", ["坚持"], "党委领导、政府主导、社会参与，科学规划、综合施策，保护优先、防治结合，生态补偿、损害担责的原则"⟩
theorem rule_037a28b8c8f0_3 (e : Evidence) (f : String → Fact) :
    ((review check_037a28b8c8f0_3 e).1 = .recorded ↔
      check_037a28b8c8f0_3.verbs ≠ [] ∧ e.scope check_037a28b8c8f0_3.context = .yes ∧
      e.sameSubject check_037a28b8c8f0_3.subject = .yes ∧
      ∀ v ∈ check_037a28b8c8f0_3.verbs, e.measure v check_037a28b8c8f0_3.subject = .yes) ∧
    review check_037a28b8c8f0_3 {e with outcome := f} = ((review check_037a28b8c8f0_3 e).1, f check_037a28b8c8f0_3.subject) :=
  ⟨recorded_iff check_037a28b8c8f0_3 e, outcome_independent check_037a28b8c8f0_3 e f⟩
example : tests check_037a28b8c8f0_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第五十八条（节选）　发展生态循环农业，推广测土配方施肥技术，推广使用有机肥和安全、高效、低毒、低残留农药，减少农业生产对水环境的污染。
制度和政策行动的记录与成效分核
-/
def check_037a28b8c8f0_58 : Rule :=
  ⟨"发展生态循环农业，", ["推广"], "测土配方施肥技术，推广使用有机肥和安全、高效、低毒、低残留农药，减少农业生产对水环境的污染"⟩
theorem rule_037a28b8c8f0_58 (e : Evidence) (f : String → Fact) :
    ((review check_037a28b8c8f0_58 e).1 = .recorded ↔
      check_037a28b8c8f0_58.verbs ≠ [] ∧ e.scope check_037a28b8c8f0_58.context = .yes ∧
      e.sameSubject check_037a28b8c8f0_58.subject = .yes ∧
      ∀ v ∈ check_037a28b8c8f0_58.verbs, e.measure v check_037a28b8c8f0_58.subject = .yes) ∧
    review check_037a28b8c8f0_58 {e with outcome := f} = ((review check_037a28b8c8f0_58 e).1, f check_037a28b8c8f0_58.subject) :=
  ⟨recorded_iff check_037a28b8c8f0_58 e, outcome_independent check_037a28b8c8f0_58 e f⟩
example : tests check_037a28b8c8f0_58 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《济宁市泗河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023e67fca6854
原文节选
第七条（节选）　沿河市、县、乡依法建立健全河湖长制。
制度和政策行动的记录与成效分核
-/
def check_e4bb4907277a_7 : Rule :=
  ⟨"沿河市、县、乡依法", ["建立健全"], "河湖长制"⟩
theorem rule_e4bb4907277a_7 (e : Evidence) (f : String → Fact) :
    ((review check_e4bb4907277a_7 e).1 = .recorded ↔
      check_e4bb4907277a_7.verbs ≠ [] ∧ e.scope check_e4bb4907277a_7.context = .yes ∧
      e.sameSubject check_e4bb4907277a_7.subject = .yes ∧
      ∀ v ∈ check_e4bb4907277a_7.verbs, e.measure v check_e4bb4907277a_7.subject = .yes) ∧
    review check_e4bb4907277a_7 {e with outcome := f} = ((review check_e4bb4907277a_7 e).1, f check_e4bb4907277a_7.subject) :=
  ⟨recorded_iff check_e4bb4907277a_7 e, outcome_independent check_e4bb4907277a_7 e f⟩
example : tests check_e4bb4907277a_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
