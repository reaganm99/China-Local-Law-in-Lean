import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《石家庄市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a73d542b08bb
原文节选
第二十九条（节选）　尊重首创精神，加强人文关怀，营造鼓励创新、宽容失败的社会氛围，激发人才的创造活力。
制度和政策行动的记录与成效分核
-/
def check_39923fbda589_29 : Rule :=
  ⟨"尊重首创精神，", ["加强"], "人文关怀，营造鼓励创新、宽容失败的社会氛围，激发人才的创造活力"⟩
theorem rule_39923fbda589_29 (e : Evidence) (f : String → Fact) :
    ((review check_39923fbda589_29 e).1 = .recorded ↔
      check_39923fbda589_29.verbs ≠ [] ∧ e.scope check_39923fbda589_29.context = .yes ∧
      e.sameSubject check_39923fbda589_29.subject = .yes ∧
      ∀ v ∈ check_39923fbda589_29.verbs, e.measure v check_39923fbda589_29.subject = .yes) ∧
    review check_39923fbda589_29 {e with outcome := f} = ((review check_39923fbda589_29 e).1, f check_39923fbda589_29.subject) :=
  ⟨recorded_iff check_39923fbda589_29 e, outcome_independent check_39923fbda589_29 e f⟩
example : tests check_39923fbda589_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第四十五条（节选）　积极盘活和开发可利用土地，推动工业用地提容增效，优先保障重点产业项目用地。
制度和政策行动的记录与成效分核
-/
def check_cc0a9c3d7703_45 : Rule :=
  ⟨"积极盘活和开发可利用土地，", ["推动"], "工业用地提容增效，优先保障重点产业项目用地"⟩
theorem rule_cc0a9c3d7703_45 (e : Evidence) (f : String → Fact) :
    ((review check_cc0a9c3d7703_45 e).1 = .recorded ↔
      check_cc0a9c3d7703_45.verbs ≠ [] ∧ e.scope check_cc0a9c3d7703_45.context = .yes ∧
      e.sameSubject check_cc0a9c3d7703_45.subject = .yes ∧
      ∀ v ∈ check_cc0a9c3d7703_45.verbs, e.measure v check_cc0a9c3d7703_45.subject = .yes) ∧
    review check_cc0a9c3d7703_45 {e with outcome := f} = ((review check_cc0a9c3d7703_45 e).1, f check_cc0a9c3d7703_45.subject) :=
  ⟨recorded_iff check_cc0a9c3d7703_45 e, outcome_independent check_cc0a9c3d7703_45 e f⟩
example : tests check_cc0a9c3d7703_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《石家庄市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee
原文节选
第三条（节选）　养犬管理遵循养犬人自律、社会公众监督、基层组织参与、政府部门监管相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_f99258281e6d_3 : Rule :=
  ⟨"养犬管理", ["遵循"], "养犬人自律、社会公众监督、基层组织参与、政府部门监管相结合的原则"⟩
theorem rule_f99258281e6d_3 (e : Evidence) (f : String → Fact) :
    ((review check_f99258281e6d_3 e).1 = .recorded ↔
      check_f99258281e6d_3.verbs ≠ [] ∧ e.scope check_f99258281e6d_3.context = .yes ∧
      e.sameSubject check_f99258281e6d_3.subject = .yes ∧
      ∀ v ∈ check_f99258281e6d_3.verbs, e.measure v check_f99258281e6d_3.subject = .yes) ∧
    review check_f99258281e6d_3 {e with outcome := f} = ((review check_f99258281e6d_3 e).1, f check_f99258281e6d_3.subject) :=
  ⟨recorded_iff check_f99258281e6d_3 e, outcome_independent check_f99258281e6d_3 e f⟩
example : tests check_f99258281e6d_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文节选
第三十条（节选）　城市生活、生产和其他活动用水实行计划用水和节约用水。
制度和政策行动的记录与成效分核
-/
def check_6b8c23510926_30 : Rule :=
  ⟨"城市生活、生产和其他活动用水", ["实行"], "计划用水和节约用水"⟩
theorem rule_6b8c23510926_30 (e : Evidence) (f : String → Fact) :
    ((review check_6b8c23510926_30 e).1 = .recorded ↔
      check_6b8c23510926_30.verbs ≠ [] ∧ e.scope check_6b8c23510926_30.context = .yes ∧
      e.sameSubject check_6b8c23510926_30.subject = .yes ∧
      ∀ v ∈ check_6b8c23510926_30.verbs, e.measure v check_6b8c23510926_30.subject = .yes) ∧
    review check_6b8c23510926_30 {e with outcome := f} = ((review check_6b8c23510926_30 e).1, f check_6b8c23510926_30.subject) :=
  ⟨recorded_iff check_6b8c23510926_30 e, outcome_independent check_6b8c23510926_30 e f⟩
example : tests check_6b8c23510926_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文节选
第四条（节选）　城市市容和环境卫生工作实行统一领导、分级管理、公众参与、社会监督的原则。
制度和政策行动的记录与成效分核
-/
def check_8483990dde02_4 : Rule :=
  ⟨"城市市容和环境卫生工作", ["实行"], "统一领导、分级管理、公众参与、社会监督的原则"⟩
theorem rule_8483990dde02_4 (e : Evidence) (f : String → Fact) :
    ((review check_8483990dde02_4 e).1 = .recorded ↔
      check_8483990dde02_4.verbs ≠ [] ∧ e.scope check_8483990dde02_4.context = .yes ∧
      e.sameSubject check_8483990dde02_4.subject = .yes ∧
      ∀ v ∈ check_8483990dde02_4.verbs, e.measure v check_8483990dde02_4.subject = .yes) ∧
    review check_8483990dde02_4 {e with outcome := f} = ((review check_8483990dde02_4 e).1, f check_8483990dde02_4.subject) :=
  ⟨recorded_iff check_8483990dde02_4 e, outcome_independent check_8483990dde02_4 e f⟩
example : tests check_8483990dde02_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《石家庄市正定古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda802a9261c5
原文节选
第三十五条（节选）　充分利用正定古城资源，加强文物保护成果创新性转化，推动文化旅游产业发展。
制度和政策行动的记录与成效分核
-/
def check_705e708effef_35 : Rule :=
  ⟨"充分利用正定古城资源，", ["加强"], "文物保护成果创新性转化，推动文化旅游产业发展"⟩
theorem rule_705e708effef_35 (e : Evidence) (f : String → Fact) :
    ((review check_705e708effef_35 e).1 = .recorded ↔
      check_705e708effef_35.verbs ≠ [] ∧ e.scope check_705e708effef_35.context = .yes ∧
      e.sameSubject check_705e708effef_35.subject = .yes ∧
      ∀ v ∈ check_705e708effef_35.verbs, e.measure v check_705e708effef_35.subject = .yes) ∧
    review check_705e708effef_35 {e with outcome := f} = ((review check_705e708effef_35 e).1, f check_705e708effef_35.subject) :=
  ⟨recorded_iff check_705e708effef_35 e, outcome_independent check_705e708effef_35 e f⟩
example : tests check_705e708effef_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《石家庄市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196185ca1b465bf
原文节选
第二十九条（节选）　城镇居民生活用水和具备条件的农村居民生活用水实行阶梯水价，非居民用水实行超定额（超计划）累进加价。
制度和政策行动的记录与成效分核
-/
def check_c434f227a4e4_29 : Rule :=
  ⟨"城镇居民生活用水和具备条件的农村居民生活用水", ["实行"], "阶梯水价，非居民用水实行超定额（超计划）累进加价"⟩
theorem rule_c434f227a4e4_29 (e : Evidence) (f : String → Fact) :
    ((review check_c434f227a4e4_29 e).1 = .recorded ↔
      check_c434f227a4e4_29.verbs ≠ [] ∧ e.scope check_c434f227a4e4_29.context = .yes ∧
      e.sameSubject check_c434f227a4e4_29.subject = .yes ∧
      ∀ v ∈ check_c434f227a4e4_29.verbs, e.measure v check_c434f227a4e4_29.subject = .yes) ∧
    review check_c434f227a4e4_29 {e with outcome := f} = ((review check_c434f227a4e4_29 e).1, f check_c434f227a4e4_29.subject) :=
  ⟨recorded_iff check_c434f227a4e4_29 e, outcome_independent check_c434f227a4e4_29 e f⟩
example : tests check_c434f227a4e4_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《石家庄市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874
原文节选
第五条（节选）　全面实行河长制，构建责任明确、协调有序、监管严格、保护有力的管理机制。
制度和政策行动的记录与成效分核
-/
def check_9f9076951686_5 : Rule :=
  ⟨"全面", ["实行"], "河长制，构建责任明确、协调有序、监管严格、保护有力的管理机制"⟩
theorem rule_9f9076951686_5 (e : Evidence) (f : String → Fact) :
    ((review check_9f9076951686_5 e).1 = .recorded ↔
      check_9f9076951686_5.verbs ≠ [] ∧ e.scope check_9f9076951686_5.context = .yes ∧
      e.sameSubject check_9f9076951686_5.subject = .yes ∧
      ∀ v ∈ check_9f9076951686_5.verbs, e.measure v check_9f9076951686_5.subject = .yes) ∧
    review check_9f9076951686_5 {e with outcome := f} = ((review check_9f9076951686_5 e).1, f check_9f9076951686_5.subject) :=
  ⟨recorded_iff check_9f9076951686_5 e, outcome_independent check_9f9076951686_5 e f⟩
example : tests check_9f9076951686_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
