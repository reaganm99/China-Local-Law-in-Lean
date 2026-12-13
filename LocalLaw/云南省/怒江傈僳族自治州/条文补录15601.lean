import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《怒江傈僳族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9e9ea2953b15
原文节选
第四条（节选）　州、县（市）精神文明建设工作机构统筹推进本行政区域内文明行为促进工作，具体负责本行政区域内文明行为促进工作的指导、协调和督促、检查，并定期对本条例的实施情况进行评估和通报。
地方行动与政策成效分开记录
-/
def check_52b1ad72c27d_4 : Rule :=
  ⟨"州、县（市）精神文明建设工作机构", ["统筹"], "推进本行政区域内文明行为促进工作，具体负责本行政区域内文明行为促进工作的指导、协调和督促、检查，并定期对本条例的实施情况进行评估和通报"⟩
theorem rule_52b1ad72c27d_4 (e : Evidence) (f : String → Fact) :
    ((review check_52b1ad72c27d_4 e).1 = .recorded ↔
      check_52b1ad72c27d_4.verbs ≠ [] ∧ e.scope check_52b1ad72c27d_4.context = .yes ∧
      e.sameSubject check_52b1ad72c27d_4.subject = .yes ∧
      ∀ v ∈ check_52b1ad72c27d_4.verbs, e.measure v check_52b1ad72c27d_4.subject = .yes) ∧
    review check_52b1ad72c27d_4 {e with outcome := f} = ((review check_52b1ad72c27d_4 e).1, f check_52b1ad72c27d_4.subject) :=
  ⟨recorded_iff check_52b1ad72c27d_4 e, outcome_independent check_52b1ad72c27d_4 e f⟩
example : tests check_52b1ad72c27d_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
