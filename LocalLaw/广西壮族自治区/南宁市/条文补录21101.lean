import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《南宁市奖励和保护见义勇为人员规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019052a4294f0ca1
原文节选
第十二条（节选）　本市每年三月集中开展见义勇为宣传活动，宣传见义勇为人员先进事迹，普及科学合理实施见义勇为知识，解读见义勇为人员奖励和保护政策，营造全社会崇尚、关心、支持见义勇为的良好氛围。
地方治理明确措施的记录
-/
def check_d3a0b07802f0_12 : Rule :=
  ⟨"本市每年三月集中", ["开展"], "见义勇为宣传活动"⟩
theorem rule_d3a0b07802f0_12 (e : Evidence) (f : String → Fact) :
    ((review check_d3a0b07802f0_12 e).1 = .recorded ↔
      check_d3a0b07802f0_12.verbs ≠ [] ∧ e.scope check_d3a0b07802f0_12.context = .yes ∧
      e.sameSubject check_d3a0b07802f0_12.subject = .yes ∧
      ∀ v ∈ check_d3a0b07802f0_12.verbs, e.measure v check_d3a0b07802f0_12.subject = .yes) ∧
    review check_d3a0b07802f0_12 {e with outcome := f} = ((review check_d3a0b07802f0_12 e).1, f check_d3a0b07802f0_12.subject) :=
  ⟨recorded_iff check_d3a0b07802f0_12 e, outcome_independent check_d3a0b07802f0_12 e f⟩
example : tests check_d3a0b07802f0_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南宁市居家社区养老服务规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2849f351e27
原文节选
第五条（节选）　发挥居民委员会、村民委员会基层群众性自治组织作用，教育、引导、推动居民、村民依法履行赡养、扶养义务，反映居家老年人养老服务需求，推进邻里互助、亲友相助等互助式养老服务。
地方治理明确措施的记录
-/
def check_ee41caa27c41_5 : Rule :=
  ⟨"发挥居民委员会、村民委员会基层群众性自治组织作用，教育、引导、推动居民、村民依法履行赡养、扶养义务，反映居家老年人养老服务需求，", ["推进"], "邻里互助、亲友相助等互助式养老服务"⟩
theorem rule_ee41caa27c41_5 (e : Evidence) (f : String → Fact) :
    ((review check_ee41caa27c41_5 e).1 = .recorded ↔
      check_ee41caa27c41_5.verbs ≠ [] ∧ e.scope check_ee41caa27c41_5.context = .yes ∧
      e.sameSubject check_ee41caa27c41_5.subject = .yes ∧
      ∀ v ∈ check_ee41caa27c41_5.verbs, e.measure v check_ee41caa27c41_5.subject = .yes) ∧
    review check_ee41caa27c41_5 {e with outcome := f} = ((review check_ee41caa27c41_5 e).1, f check_ee41caa27c41_5.subject) :=
  ⟨recorded_iff check_ee41caa27c41_5 e, outcome_independent check_ee41caa27c41_5 e f⟩
example : tests check_ee41caa27c41_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
