import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第五十二条（节选）　自治州、洮河流域县（市）人民政府有计划地调整用能结构，发展清洁低碳能源，加强对城乡居民绿色消费的宣传教育，采取有效措施支持、引导居民绿色消费，提倡简约适度、绿色低碳的生活方式。
地方治理明确措施的记录
-/
def check_276f5d20afaa_52 : Rule :=
  ⟨"自治州、洮河流域县（市）人民政府有计划地调整用能结构，", ["发展"], "清洁低碳能源"⟩
theorem rule_276f5d20afaa_52 (e : Evidence) (f : String → Fact) :
    ((review check_276f5d20afaa_52 e).1 = .recorded ↔
      check_276f5d20afaa_52.verbs ≠ [] ∧ e.scope check_276f5d20afaa_52.context = .yes ∧
      e.sameSubject check_276f5d20afaa_52.subject = .yes ∧
      ∀ v ∈ check_276f5d20afaa_52.verbs, e.measure v check_276f5d20afaa_52.subject = .yes) ∧
    review check_276f5d20afaa_52 {e with outcome := f} = ((review check_276f5d20afaa_52 e).1, f check_276f5d20afaa_52.subject) :=
  ⟨recorded_iff check_276f5d20afaa_52 e, outcome_independent check_276f5d20afaa_52 e f⟩
example : tests check_276f5d20afaa_52 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第四十一条（节选）　自治州人民政府有关部门会同三市（州）人民政府有关部门共建黄河文化研究基地、协同创新平台，开展黄河文化系统研究，推动合作交流、联合培养、联合攻关、成果共享与转化应用。
地方治理明确措施的记录
-/
def check_730c99375a64_41 : Rule :=
  ⟨"自治州人民政府有关部门会同三市（州）人民政府有关部门共建黄河文化研究基地、协同创新平台，", ["开展"], "黄河文化系统研究"⟩
theorem rule_730c99375a64_41 (e : Evidence) (f : String → Fact) :
    ((review check_730c99375a64_41 e).1 = .recorded ↔
      check_730c99375a64_41.verbs ≠ [] ∧ e.scope check_730c99375a64_41.context = .yes ∧
      e.sameSubject check_730c99375a64_41.subject = .yes ∧
      ∀ v ∈ check_730c99375a64_41.verbs, e.measure v check_730c99375a64_41.subject = .yes) ∧
    review check_730c99375a64_41 {e with outcome := f} = ((review check_730c99375a64_41 e).1, f check_730c99375a64_41.subject) :=
  ⟨recorded_iff check_730c99375a64_41 e, outcome_independent check_730c99375a64_41 e f⟩
example : tests check_730c99375a64_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
