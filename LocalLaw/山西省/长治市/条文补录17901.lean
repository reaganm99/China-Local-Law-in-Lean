import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文节选
第三条（节选）　养犬管理遵循政府部门监管、养犬人自律、基层组织参与、社会公众监督相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_9dc1ad2a1490_3 : Rule :=
  ⟨"养犬管理", ["遵循"], "政府部门监管、养犬人自律、基层组织参与、社会公众监督相结合的原则"⟩
theorem rule_9dc1ad2a1490_3 (e : Evidence) (f : String → Fact) :
    ((review check_9dc1ad2a1490_3 e).1 = .recorded ↔
      check_9dc1ad2a1490_3.verbs ≠ [] ∧ e.scope check_9dc1ad2a1490_3.context = .yes ∧
      e.sameSubject check_9dc1ad2a1490_3.subject = .yes ∧
      ∀ v ∈ check_9dc1ad2a1490_3.verbs, e.measure v check_9dc1ad2a1490_3.subject = .yes) ∧
    review check_9dc1ad2a1490_3 {e with outcome := f} = ((review check_9dc1ad2a1490_3 e).1, f check_9dc1ad2a1490_3.subject) :=
  ⟨recorded_iff check_9dc1ad2a1490_3 e, outcome_independent check_9dc1ad2a1490_3 e f⟩
example : tests check_9dc1ad2a1490_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第十九条（节选）　严格遵循医学伦理，尊重和保护捐献人的意愿与人格尊严。
制度和政策行动的记录与成效分核
-/
def check_44829883b391_19 : Rule :=
  ⟨"严格", ["遵循"], "医学伦理，尊重和保护捐献人的意愿与人格尊严"⟩
theorem rule_44829883b391_19 (e : Evidence) (f : String → Fact) :
    ((review check_44829883b391_19 e).1 = .recorded ↔
      check_44829883b391_19.verbs ≠ [] ∧ e.scope check_44829883b391_19.context = .yes ∧
      e.sameSubject check_44829883b391_19.subject = .yes ∧
      ∀ v ∈ check_44829883b391_19.verbs, e.measure v check_44829883b391_19.subject = .yes) ∧
    review check_44829883b391_19 {e with outcome := f} = ((review check_44829883b391_19 e).1, f check_44829883b391_19.subject) :=
  ⟨recorded_iff check_44829883b391_19 e, outcome_independent check_44829883b391_19 e f⟩
example : tests check_44829883b391_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长治市漳河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a
原文节选
第七条（节选）　漳河流域实行河（湖）长制，依法开展河（湖）修复与保护工作。
制度和政策行动的记录与成效分核
-/
def check_c4f8107887d8_7 : Rule :=
  ⟨"漳河流域", ["实行"], "河（湖）长制，依法开展河（湖）修复与保护工作"⟩
theorem rule_c4f8107887d8_7 (e : Evidence) (f : String → Fact) :
    ((review check_c4f8107887d8_7 e).1 = .recorded ↔
      check_c4f8107887d8_7.verbs ≠ [] ∧ e.scope check_c4f8107887d8_7.context = .yes ∧
      e.sameSubject check_c4f8107887d8_7.subject = .yes ∧
      ∀ v ∈ check_c4f8107887d8_7.verbs, e.measure v check_c4f8107887d8_7.subject = .yes) ∧
    review check_c4f8107887d8_7 {e with outcome := f} = ((review check_c4f8107887d8_7 e).1, f check_c4f8107887d8_7.subject) :=
  ⟨recorded_iff check_c4f8107887d8_7 e, outcome_independent check_c4f8107887d8_7 e f⟩
example : tests check_c4f8107887d8_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文节选
第五条（节选）　生活垃圾分类管理遵循政府主导、全民参与、城乡统筹、因地制宜、系统推进的原则。
制度和政策行动的记录与成效分核
-/
def check_49cfae28f287_5 : Rule :=
  ⟨"生活垃圾分类管理", ["遵循"], "政府主导、全民参与、城乡统筹、因地制宜、系统推进的原则"⟩
theorem rule_49cfae28f287_5 (e : Evidence) (f : String → Fact) :
    ((review check_49cfae28f287_5 e).1 = .recorded ↔
      check_49cfae28f287_5.verbs ≠ [] ∧ e.scope check_49cfae28f287_5.context = .yes ∧
      e.sameSubject check_49cfae28f287_5.subject = .yes ∧
      ∀ v ∈ check_49cfae28f287_5.verbs, e.measure v check_49cfae28f287_5.subject = .yes) ∧
    review check_49cfae28f287_5 {e with outcome := f} = ((review check_49cfae28f287_5 e).1, f check_49cfae28f287_5.subject) :=
  ⟨recorded_iff check_49cfae28f287_5 e, outcome_independent check_49cfae28f287_5 e f⟩
example : tests check_49cfae28f287_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
