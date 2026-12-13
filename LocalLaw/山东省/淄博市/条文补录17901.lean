import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《淄博市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727
原文节选
第四条（节选）　养犬管理实行养犬人自律、部门监管、基层组织参与、社会公众监督相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_6b7c0005acd7_4 : Rule :=
  ⟨"养犬管理", ["实行"], "养犬人自律、部门监管、基层组织参与、社会公众监督相结合的原则"⟩
theorem rule_6b7c0005acd7_4 (e : Evidence) (f : String → Fact) :
    ((review check_6b7c0005acd7_4 e).1 = .recorded ↔
      check_6b7c0005acd7_4.verbs ≠ [] ∧ e.scope check_6b7c0005acd7_4.context = .yes ∧
      e.sameSubject check_6b7c0005acd7_4.subject = .yes ∧
      ∀ v ∈ check_6b7c0005acd7_4.verbs, e.measure v check_6b7c0005acd7_4.subject = .yes) ∧
    review check_6b7c0005acd7_4 {e with outcome := f} = ((review check_6b7c0005acd7_4 e).1, f check_6b7c0005acd7_4.subject) :=
  ⟨recorded_iff check_6b7c0005acd7_4 e, outcome_independent check_6b7c0005acd7_4 e f⟩
example : tests check_6b7c0005acd7_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文节选
第三条（节选）　开发利用水资源，依法实行取水许可制度和有偿使用制度。
制度和政策行动的记录与成效分核
-/
def check_dc53312064fc_3 : Rule :=
  ⟨"开发利用水资源，依法", ["实行"], "取水许可制度和有偿使用制度"⟩
theorem rule_dc53312064fc_3 (e : Evidence) (f : String → Fact) :
    ((review check_dc53312064fc_3 e).1 = .recorded ↔
      check_dc53312064fc_3.verbs ≠ [] ∧ e.scope check_dc53312064fc_3.context = .yes ∧
      e.sameSubject check_dc53312064fc_3.subject = .yes ∧
      ∀ v ∈ check_dc53312064fc_3.verbs, e.measure v check_dc53312064fc_3.subject = .yes) ∧
    review check_dc53312064fc_3 {e with outcome := f} = ((review check_dc53312064fc_3 e).1, f check_dc53312064fc_3.subject) :=
  ⟨recorded_iff check_dc53312064fc_3 e, outcome_independent check_dc53312064fc_3 e f⟩
example : tests check_dc53312064fc_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文节选
第六条（节选）　水资源的开发、利用、配置、节约、保护，实行统一管理与分级管理相结合的管理体制。
制度和政策行动的记录与成效分核
-/
def check_dc53312064fc_6 : Rule :=
  ⟨"水资源的开发、利用、配置、节约、保护，", ["实行"], "统一管理与分级管理相结合的管理体制"⟩
theorem rule_dc53312064fc_6 (e : Evidence) (f : String → Fact) :
    ((review check_dc53312064fc_6 e).1 = .recorded ↔
      check_dc53312064fc_6.verbs ≠ [] ∧ e.scope check_dc53312064fc_6.context = .yes ∧
      e.sameSubject check_dc53312064fc_6.subject = .yes ∧
      ∀ v ∈ check_dc53312064fc_6.verbs, e.measure v check_dc53312064fc_6.subject = .yes) ∧
    review check_dc53312064fc_6 {e with outcome := f} = ((review check_dc53312064fc_6 e).1, f check_dc53312064fc_6.subject) :=
  ⟨recorded_iff check_dc53312064fc_6 e, outcome_independent check_dc53312064fc_6 e f⟩
example : tests check_dc53312064fc_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
