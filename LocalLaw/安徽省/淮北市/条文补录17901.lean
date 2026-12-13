import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《淮北市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c453d3d844ec9
原文节选
第三条（节选）　坚持中国共产党对科学技术事业的全面领导，坚持科技创新在现代化建设全局中的核心地位，推动科技创新支撑和引领经济社会发展。
制度和政策行动的记录与成效分核
-/
def check_d14acd4ec34f_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["坚持"], "中国共产党对科学技术事业的全面领导，坚持科技创新在现代化建设全局中的核心地位，推动科技创新支撑和引领经济社会发展"⟩
theorem rule_d14acd4ec34f_3 (e : Evidence) (f : String → Fact) :
    ((review check_d14acd4ec34f_3 e).1 = .recorded ↔
      check_d14acd4ec34f_3.verbs ≠ [] ∧ e.scope check_d14acd4ec34f_3.context = .yes ∧
      e.sameSubject check_d14acd4ec34f_3.subject = .yes ∧
      ∀ v ∈ check_d14acd4ec34f_3.verbs, e.measure v check_d14acd4ec34f_3.subject = .yes) ∧
    review check_d14acd4ec34f_3 {e with outcome := f} = ((review check_d14acd4ec34f_3 e).1, f check_d14acd4ec34f_3.subject) :=
  ⟨recorded_iff check_d14acd4ec34f_3 e, outcome_independent check_d14acd4ec34f_3 e f⟩
example : tests check_d14acd4ec34f_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《淮北市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c453d3d844ec9
原文节选
第四条（节选）　科技委员会作为专门议事协调机构，组织协调全市科技创新活动过程中的重大问题，统筹推动战略规划编制、政策措施制定、重大事项推进等工作。
制度和政策行动的记录与成效分核
-/
def check_d14acd4ec34f_4 : Rule :=
  ⟨"科技委员会作为专门议事协调机构，组织协调全市科技创新活动过程中的重大问题，统筹", ["推动"], "战略规划编制、政策措施制定、重大事项推进等工作"⟩
theorem rule_d14acd4ec34f_4 (e : Evidence) (f : String → Fact) :
    ((review check_d14acd4ec34f_4 e).1 = .recorded ↔
      check_d14acd4ec34f_4.verbs ≠ [] ∧ e.scope check_d14acd4ec34f_4.context = .yes ∧
      e.sameSubject check_d14acd4ec34f_4.subject = .yes ∧
      ∀ v ∈ check_d14acd4ec34f_4.verbs, e.measure v check_d14acd4ec34f_4.subject = .yes) ∧
    review check_d14acd4ec34f_4 {e with outcome := f} = ((review check_d14acd4ec34f_4 e).1, f check_d14acd4ec34f_4.subject) :=
  ⟨recorded_iff check_d14acd4ec34f_4 e, outcome_independent check_d14acd4ec34f_4 e f⟩
example : tests check_d14acd4ec34f_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《淮北市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe
原文节选
第三条（节选）　城乡绿化坚持科学规划、保护生态、植护并重、共建共享的原则，实行城乡统筹、分级建设、属地管理，突出山、水、城、林交融一体的特色，建设绿色低碳、山水生态城市。
制度和政策行动的记录与成效分核
-/
def check_846c0842bf23_3 : Rule :=
  ⟨"城乡绿化", ["坚持"], "科学规划、保护生态、植护并重、共建共享的原则，实行城乡统筹、分级建设、属地管理，突出山、水、城、林交融一体的特色，建设绿色低碳、山水生态城市"⟩
theorem rule_846c0842bf23_3 (e : Evidence) (f : String → Fact) :
    ((review check_846c0842bf23_3 e).1 = .recorded ↔
      check_846c0842bf23_3.verbs ≠ [] ∧ e.scope check_846c0842bf23_3.context = .yes ∧
      e.sameSubject check_846c0842bf23_3.subject = .yes ∧
      ∀ v ∈ check_846c0842bf23_3.verbs, e.measure v check_846c0842bf23_3.subject = .yes) ∧
    review check_846c0842bf23_3 {e with outcome := f} = ((review check_846c0842bf23_3 e).1, f check_846c0842bf23_3.subject) :=
  ⟨recorded_iff check_846c0842bf23_3 e, outcome_independent check_846c0842bf23_3 e f⟩
example : tests check_846c0842bf23_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
