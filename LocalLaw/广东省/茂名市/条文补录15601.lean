import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《茂名市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b96452f1ba2
原文节选
第九条（节选）　市、区（县级市）人民政府建立畜禽养殖污染防治联席会议制度，统筹协调畜禽养殖污染防治重大问题，研究部署联合执法、应急预警、善后处理等工作。
地方行动与政策成效分开记录
-/
def check_4f70fd66c3ac_9 : Rule :=
  ⟨"市、区（县级市）人民政府", ["建立"], "畜禽养殖污染防治联席会议制度，统筹协调畜禽养殖污染防治重大问题，研究部署联合执法、应急预警、善后处理等工作"⟩
theorem rule_4f70fd66c3ac_9 (e : Evidence) (f : String → Fact) :
    ((review check_4f70fd66c3ac_9 e).1 = .recorded ↔
      check_4f70fd66c3ac_9.verbs ≠ [] ∧ e.scope check_4f70fd66c3ac_9.context = .yes ∧
      e.sameSubject check_4f70fd66c3ac_9.subject = .yes ∧
      ∀ v ∈ check_4f70fd66c3ac_9.verbs, e.measure v check_4f70fd66c3ac_9.subject = .yes) ∧
    review check_4f70fd66c3ac_9 {e with outcome := f} = ((review check_4f70fd66c3ac_9 e).1, f check_4f70fd66c3ac_9.subject) :=
  ⟨recorded_iff check_4f70fd66c3ac_9 e, outcome_independent check_4f70fd66c3ac_9 e f⟩
example : tests check_4f70fd66c3ac_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《茂名市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b96452f1ba2
原文节选
第十二条（节选）　市、区（县级市）人民政府鼓励和支持畜禽养殖污染防治以及畜禽养殖废弃物综合利用和无害化处理的科学技术研究和装备研发，支持先进适用技术的推广，促进畜禽养殖污染防治水平的提高。
同一事项的两项地方行动记录
-/
def check_4f70fd66c3ac_12 : Rule :=
  ⟨"市、区（县级市）人民政府", ["鼓励", "支持"], "畜禽养殖污染防治以及畜禽养殖废弃物综合利用和无害化处理的科学技术研究和装备研发，支持先进适用技术的推广，促进畜禽养殖污染防治水平的提高"⟩
theorem rule_4f70fd66c3ac_12 (e : Evidence) (f : String → Fact) :
    ((review check_4f70fd66c3ac_12 e).1 = .recorded ↔
      check_4f70fd66c3ac_12.verbs ≠ [] ∧ e.scope check_4f70fd66c3ac_12.context = .yes ∧
      e.sameSubject check_4f70fd66c3ac_12.subject = .yes ∧
      ∀ v ∈ check_4f70fd66c3ac_12.verbs, e.measure v check_4f70fd66c3ac_12.subject = .yes) ∧
    review check_4f70fd66c3ac_12 {e with outcome := f} = ((review check_4f70fd66c3ac_12 e).1, f check_4f70fd66c3ac_12.subject) :=
  ⟨recorded_iff check_4f70fd66c3ac_12 e, outcome_independent check_4f70fd66c3ac_12 e f⟩
example : tests check_4f70fd66c3ac_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
