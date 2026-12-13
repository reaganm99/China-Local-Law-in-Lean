import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《衡水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019761da998e105c
原文节选
第十六条（节选）　对符合条件的海绵城市设施建设项目，根据建设项目类型、规模、投资类别、风险程度等，在保证工程质量安全的前提下，依法精简审批环节，优化审批流程。
地方治理明确措施的记录
-/
def check_a9f786702985_16 : Rule :=
  ⟨"对符合条件的海绵城市设施建设项目，根据建设项目类型、规模、投资类别、风险程度等，在保证工程质量安全的前提下，依法精简审批环节，", ["优化"], "审批流程"⟩
theorem rule_a9f786702985_16 (e : Evidence) (f : String → Fact) :
    ((review check_a9f786702985_16 e).1 = .recorded ↔
      check_a9f786702985_16.verbs ≠ [] ∧ e.scope check_a9f786702985_16.context = .yes ∧
      e.sameSubject check_a9f786702985_16.subject = .yes ∧
      ∀ v ∈ check_a9f786702985_16.verbs, e.measure v check_a9f786702985_16.subject = .yes) ∧
    review check_a9f786702985_16 {e with outcome := f} = ((review check_a9f786702985_16 e).1, f check_a9f786702985_16.subject) :=
  ⟨recorded_iff check_a9f786702985_16 e, outcome_independent check_a9f786702985_16 e f⟩
example : tests check_a9f786702985_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《衡水市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018edfc1e15b0d58
原文节选
第十条（节选）　每年四月“全国爱国卫生月”期间，本市集中开展环境卫生治理和爱国卫生主题宣传等活动，普及爱国卫生知识。
地方治理明确措施的记录
-/
def check_2373aea15ba2_10 : Rule :=
  ⟨"每年四月“全国爱国卫生月”期间，本市集中", ["开展"], "环境卫生治理和爱国卫生主题宣传等活动"⟩
theorem rule_2373aea15ba2_10 (e : Evidence) (f : String → Fact) :
    ((review check_2373aea15ba2_10 e).1 = .recorded ↔
      check_2373aea15ba2_10.verbs ≠ [] ∧ e.scope check_2373aea15ba2_10.context = .yes ∧
      e.sameSubject check_2373aea15ba2_10.subject = .yes ∧
      ∀ v ∈ check_2373aea15ba2_10.verbs, e.measure v check_2373aea15ba2_10.subject = .yes) ∧
    review check_2373aea15ba2_10 {e with outcome := f} = ((review check_2373aea15ba2_10 e).1, f check_2373aea15ba2_10.subject) :=
  ⟨recorded_iff check_2373aea15ba2_10 e, outcome_independent check_2373aea15ba2_10 e f⟩
example : tests check_2373aea15ba2_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文节选
第八条（节选）　物业管理委员会作为临时机构，组织业主共同决定物业管理事项，协调解决物业管理中出现的问题，并推动符合条件的物业管理区域成立业主大会、选举产生业主委员会。
地方治理明确措施的记录
-/
def check_56d1cfab6dd6_8 : Rule :=
  ⟨"物业管理委员会作为临时机构，组织业主共同决定物业管理事项，", ["协调"], "解决物业管理中出现的问题"⟩
theorem rule_56d1cfab6dd6_8 (e : Evidence) (f : String → Fact) :
    ((review check_56d1cfab6dd6_8 e).1 = .recorded ↔
      check_56d1cfab6dd6_8.verbs ≠ [] ∧ e.scope check_56d1cfab6dd6_8.context = .yes ∧
      e.sameSubject check_56d1cfab6dd6_8.subject = .yes ∧
      ∀ v ∈ check_56d1cfab6dd6_8.verbs, e.measure v check_56d1cfab6dd6_8.subject = .yes) ∧
    review check_56d1cfab6dd6_8 {e with outcome := f} = ((review check_56d1cfab6dd6_8 e).1, f check_56d1cfab6dd6_8.subject) :=
  ⟨recorded_iff check_56d1cfab6dd6_8 e, outcome_independent check_56d1cfab6dd6_8 e f⟩
example : tests check_56d1cfab6dd6_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
