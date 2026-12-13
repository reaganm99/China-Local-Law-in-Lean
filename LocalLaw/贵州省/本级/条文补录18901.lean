import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第二十一条（节选）　省人民代表大会会议设立大会秘书处。
专门事项的工作原则与地方行动
-/
def check_98c09cfc92aa_21 : Rule :=
  ⟨"省人民代表大会会议", ["设立"], "大会秘书处"⟩
theorem rule_98c09cfc92aa_21 (e : Evidence) (f : String → Fact) :
    ((review check_98c09cfc92aa_21 e).1 = .recorded ↔
      check_98c09cfc92aa_21.verbs ≠ [] ∧ e.scope check_98c09cfc92aa_21.context = .yes ∧
      e.sameSubject check_98c09cfc92aa_21.subject = .yes ∧
      ∀ v ∈ check_98c09cfc92aa_21.verbs, e.measure v check_98c09cfc92aa_21.subject = .yes) ∧
    review check_98c09cfc92aa_21 {e with outcome := f} = ((review check_98c09cfc92aa_21 e).1, f check_98c09cfc92aa_21.subject) :=
  ⟨recorded_iff check_98c09cfc92aa_21 e, outcome_independent check_98c09cfc92aa_21 e f⟩
example : tests check_98c09cfc92aa_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce9c300e8a
原文节选
第三十条（节选）　职工董事、职工监事代表职工参与企业决策和监督，维护职工合法权益。
专门事项的工作原则与地方行动
-/
def check_4217b32fbe9f_30 : Rule :=
  ⟨"职工董事、职工监事代表职工", ["参与"], "企业决策和监督，维护职工合法权益"⟩
theorem rule_4217b32fbe9f_30 (e : Evidence) (f : String → Fact) :
    ((review check_4217b32fbe9f_30 e).1 = .recorded ↔
      check_4217b32fbe9f_30.verbs ≠ [] ∧ e.scope check_4217b32fbe9f_30.context = .yes ∧
      e.sameSubject check_4217b32fbe9f_30.subject = .yes ∧
      ∀ v ∈ check_4217b32fbe9f_30.verbs, e.measure v check_4217b32fbe9f_30.subject = .yes) ∧
    review check_4217b32fbe9f_30 {e with outcome := f} = ((review check_4217b32fbe9f_30 e).1, f check_4217b32fbe9f_30.subject) :=
  ⟨recorded_iff check_4217b32fbe9f_30 e, outcome_independent check_4217b32fbe9f_30 e f⟩
example : tests check_4217b32fbe9f_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省传统村落保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aef128c5fb6
原文节选
第五条（节选）　传统村落所在地村民委员会参与保护和发展规划编制和实施，依法履行传统村落文化保护、经济发展、环境整治、消防安全等职责。
专门事项的工作原则与地方行动
-/
def check_bc7c48a1e45f_5 : Rule :=
  ⟨"传统村落所在地村民委员会", ["参与"], "保护和发展规划编制和实施，依法履行传统村落文化保护、经济发展、环境整治、消防安全等职责"⟩
theorem rule_bc7c48a1e45f_5 (e : Evidence) (f : String → Fact) :
    ((review check_bc7c48a1e45f_5 e).1 = .recorded ↔
      check_bc7c48a1e45f_5.verbs ≠ [] ∧ e.scope check_bc7c48a1e45f_5.context = .yes ∧
      e.sameSubject check_bc7c48a1e45f_5.subject = .yes ∧
      ∀ v ∈ check_bc7c48a1e45f_5.verbs, e.measure v check_bc7c48a1e45f_5.subject = .yes) ∧
    review check_bc7c48a1e45f_5 {e with outcome := f} = ((review check_bc7c48a1e45f_5 e).1, f check_bc7c48a1e45f_5.subject) :=
  ⟨recorded_iff check_bc7c48a1e45f_5 e, outcome_independent check_bc7c48a1e45f_5 e f⟩
example : tests check_bc7c48a1e45f_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8
原文节选
第十条（节选）　村民委员会、居民委员会协助做好相关工作。
专门事项的工作原则与地方行动
-/
def check_77cfc6987009_10 : Rule :=
  ⟨"村民委员会、居民委员会", ["协助"], "做好相关工作"⟩
theorem rule_77cfc6987009_10 (e : Evidence) (f : String → Fact) :
    ((review check_77cfc6987009_10 e).1 = .recorded ↔
      check_77cfc6987009_10.verbs ≠ [] ∧ e.scope check_77cfc6987009_10.context = .yes ∧
      e.sameSubject check_77cfc6987009_10.subject = .yes ∧
      ∀ v ∈ check_77cfc6987009_10.verbs, e.measure v check_77cfc6987009_10.subject = .yes) ∧
    review check_77cfc6987009_10 {e with outcome := f} = ((review check_77cfc6987009_10 e).1, f check_77cfc6987009_10.subject) :=
  ⟨recorded_iff check_77cfc6987009_10 e, outcome_independent check_77cfc6987009_10 e f⟩
example : tests check_77cfc6987009_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ced66cfba6c82
原文节选
第七条（节选）　街道人大工委主任负责召集和主持街道人大工委会议，组织制定、实施年度工作计划，落实街道人大工委会议议定的事项，处理街道人大工委的日常工作。
专门事项的工作原则与地方行动
-/
def check_50b3d0a9dc2a_7 : Rule :=
  ⟨"街道人大工委主任", ["负责"], "召集和主持街道人大工委会议，组织制定、实施年度工作计划，落实街道人大工委会议议定的事项，处理街道人大工委的日常工作"⟩
theorem rule_50b3d0a9dc2a_7 (e : Evidence) (f : String → Fact) :
    ((review check_50b3d0a9dc2a_7 e).1 = .recorded ↔
      check_50b3d0a9dc2a_7.verbs ≠ [] ∧ e.scope check_50b3d0a9dc2a_7.context = .yes ∧
      e.sameSubject check_50b3d0a9dc2a_7.subject = .yes ∧
      ∀ v ∈ check_50b3d0a9dc2a_7.verbs, e.measure v check_50b3d0a9dc2a_7.subject = .yes) ∧
    review check_50b3d0a9dc2a_7 {e with outcome := f} = ((review check_50b3d0a9dc2a_7 e).1, f check_50b3d0a9dc2a_7.subject) :=
  ⟨recorded_iff check_50b3d0a9dc2a_7 e, outcome_independent check_50b3d0a9dc2a_7 e f⟩
example : tests check_50b3d0a9dc2a_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
