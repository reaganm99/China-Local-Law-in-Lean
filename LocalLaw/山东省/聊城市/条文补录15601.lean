import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《聊城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21
原文节选
第五条（节选）　积极发展智慧供热，充分运用物联网、大数据、人工智能等先进技术，加快智慧供热系统建设，提高供热用热的智能化水平。
地方行动与政策成效分开记录
-/
def check_4e48627bf47d_5 : Rule :=
  ⟨"积极", ["发展"], "智慧供热，充分运用物联网、大数据、人工智能等先进技术，加快智慧供热系统建设，提高供热用热的智能化水平"⟩
theorem rule_4e48627bf47d_5 (e : Evidence) (f : String → Fact) :
    ((review check_4e48627bf47d_5 e).1 = .recorded ↔
      check_4e48627bf47d_5.verbs ≠ [] ∧ e.scope check_4e48627bf47d_5.context = .yes ∧
      e.sameSubject check_4e48627bf47d_5.subject = .yes ∧
      ∀ v ∈ check_4e48627bf47d_5.verbs, e.measure v check_4e48627bf47d_5.subject = .yes) ∧
    review check_4e48627bf47d_5 {e with outcome := f} = ((review check_4e48627bf47d_5 e).1, f check_4e48627bf47d_5.subject) :=
  ⟨recorded_iff check_4e48627bf47d_5 e, outcome_independent check_4e48627bf47d_5 e f⟩
example : tests check_4e48627bf47d_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《聊城市失能老年人照护服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797876e951b52
原文节选
第十九条（节选）　鼓励、支持医养结合的养老机构发展，鼓励、支持医养结合的养老机构开展失能老年人照护服务，实现失能老年人照护服务所需医疗资源和养老服务资源的优势互补。
同一事项的两项地方行动记录
-/
def check_ce119d5a9910_19 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "医养结合的养老机构发展，鼓励、支持医养结合的养老机构开展失能老年人照护服务，实现失能老年人照护服务所需医疗资源和养老服务资源的优势互补"⟩
theorem rule_ce119d5a9910_19 (e : Evidence) (f : String → Fact) :
    ((review check_ce119d5a9910_19 e).1 = .recorded ↔
      check_ce119d5a9910_19.verbs ≠ [] ∧ e.scope check_ce119d5a9910_19.context = .yes ∧
      e.sameSubject check_ce119d5a9910_19.subject = .yes ∧
      ∀ v ∈ check_ce119d5a9910_19.verbs, e.measure v check_ce119d5a9910_19.subject = .yes) ∧
    review check_ce119d5a9910_19 {e with outcome := f} = ((review check_ce119d5a9910_19 e).1, f check_ce119d5a9910_19.subject) :=
  ⟨recorded_iff check_ce119d5a9910_19 e, outcome_independent check_ce119d5a9910_19 e f⟩
example : tests check_ce119d5a9910_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文节选
第二十九条（节选）　推广使用符合环境保护标准的地膜，并加强地膜的集中收集、处理。
地方行动与政策成效分开记录
-/
def check_c05b328b2e02_29 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推广"], "使用符合环境保护标准的地膜，并加强地膜的集中收集、处理"⟩
theorem rule_c05b328b2e02_29 (e : Evidence) (f : String → Fact) :
    ((review check_c05b328b2e02_29 e).1 = .recorded ↔
      check_c05b328b2e02_29.verbs ≠ [] ∧ e.scope check_c05b328b2e02_29.context = .yes ∧
      e.sameSubject check_c05b328b2e02_29.subject = .yes ∧
      ∀ v ∈ check_c05b328b2e02_29.verbs, e.measure v check_c05b328b2e02_29.subject = .yes) ∧
    review check_c05b328b2e02_29 {e with outcome := f} = ((review check_c05b328b2e02_29 e).1, f check_c05b328b2e02_29.subject) :=
  ⟨recorded_iff check_c05b328b2e02_29 e, outcome_independent check_c05b328b2e02_29 e f⟩
example : tests check_c05b328b2e02_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
