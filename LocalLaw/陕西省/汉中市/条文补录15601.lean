import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《汉中市住宅小区物业服务监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
原文节选
第五条（节选）　建立健全社区党组织领导下的村（居）民委员会、业主委员会、物业管理委员会和物业服务人等共同参与的议事协调机制，引领保障物业服务管理监督活动依法有序进行。
地方行动与政策成效分开记录
-/
def check_6e1c84881818_5 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "社区党组织领导下的村（居）民委员会、业主委员会、物业管理委员会和物业服务人等共同参与的议事协调机制，引领保障物业服务管理监督活动依法有序进行"⟩
theorem rule_6e1c84881818_5 (e : Evidence) (f : String → Fact) :
    ((review check_6e1c84881818_5 e).1 = .recorded ↔
      check_6e1c84881818_5.verbs ≠ [] ∧ e.scope check_6e1c84881818_5.context = .yes ∧
      e.sameSubject check_6e1c84881818_5.subject = .yes ∧
      ∀ v ∈ check_6e1c84881818_5.verbs, e.measure v check_6e1c84881818_5.subject = .yes) ∧
    review check_6e1c84881818_5 {e with outcome := f} = ((review check_6e1c84881818_5 e).1, f check_6e1c84881818_5.subject) :=
  ⟨recorded_iff check_6e1c84881818_5 e, outcome_independent check_6e1c84881818_5 e f⟩
example : tests check_6e1c84881818_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《汉中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd68172103913
原文节选
第四条（节选）　市、县（区）精神文明建设工作机构统筹推进本行政区域内的文明行为促进工作，负责本行政区域内文明行为促进工作的指导、协调和督促、检查，并定期对本条例的实施情况进行评估和通报。
地方行动与政策成效分开记录
-/
def check_a28afd057b94_4 : Rule :=
  ⟨"市、县（区）精神文明建设工作机构", ["统筹"], "推进本行政区域内的文明行为促进工作，负责本行政区域内文明行为促进工作的指导、协调和督促、检查，并定期对本条例的实施情况进行评估和通报"⟩
theorem rule_a28afd057b94_4 (e : Evidence) (f : String → Fact) :
    ((review check_a28afd057b94_4 e).1 = .recorded ↔
      check_a28afd057b94_4.verbs ≠ [] ∧ e.scope check_a28afd057b94_4.context = .yes ∧
      e.sameSubject check_a28afd057b94_4.subject = .yes ∧
      ∀ v ∈ check_a28afd057b94_4.verbs, e.measure v check_a28afd057b94_4.subject = .yes) ∧
    review check_a28afd057b94_4 {e with outcome := f} = ((review check_a28afd057b94_4 e).1, f check_a28afd057b94_4.subject) :=
  ⟨recorded_iff check_a28afd057b94_4 e, outcome_independent check_a28afd057b94_4 e f⟩
example : tests check_a28afd057b94_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
