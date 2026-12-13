import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《合肥市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfef18f71bb1
原文节选
第四条（节选）　预防学生人身伤害事故的发生，保障学生人身安全，是市、县（市）区人民政府及其有关部门、学校举办者、学校、学生及其父母或者其他监护人和社会的共同责任。
地方治理明确措施的记录
-/
def check_44043b58d5e1_4 : Rule :=
  ⟨"预防学生人身伤害事故的发生，", ["保障"], "学生人身安全"⟩
theorem rule_44043b58d5e1_4 (e : Evidence) (f : String → Fact) :
    ((review check_44043b58d5e1_4 e).1 = .recorded ↔
      check_44043b58d5e1_4.verbs ≠ [] ∧ e.scope check_44043b58d5e1_4.context = .yes ∧
      e.sameSubject check_44043b58d5e1_4.subject = .yes ∧
      ∀ v ∈ check_44043b58d5e1_4.verbs, e.measure v check_44043b58d5e1_4.subject = .yes) ∧
    review check_44043b58d5e1_4 {e with outcome := f} = ((review check_44043b58d5e1_4 e).1, f check_44043b58d5e1_4.subject) :=
  ⟨recorded_iff check_44043b58d5e1_4 e, outcome_independent check_44043b58d5e1_4 e f⟩
example : tests check_44043b58d5e1_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《合肥市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa28f39f927a2
原文节选
第七条（节选）　月用水量在一千立方米以上的单位列为计划用水户，实行计划用水。
地方治理明确措施的记录
-/
def check_218386b4a27e_7 : Rule :=
  ⟨"月用水量在一千立方米以上的单位列为计划用水户，", ["实行"], "计划用水"⟩
theorem rule_218386b4a27e_7 (e : Evidence) (f : String → Fact) :
    ((review check_218386b4a27e_7 e).1 = .recorded ↔
      check_218386b4a27e_7.verbs ≠ [] ∧ e.scope check_218386b4a27e_7.context = .yes ∧
      e.sameSubject check_218386b4a27e_7.subject = .yes ∧
      ∀ v ∈ check_218386b4a27e_7.verbs, e.measure v check_218386b4a27e_7.subject = .yes) ∧
    review check_218386b4a27e_7 {e with outcome := f} = ((review check_218386b4a27e_7 e).1, f check_218386b4a27e_7.subject) :=
  ⟨recorded_iff check_218386b4a27e_7 e, outcome_independent check_218386b4a27e_7 e f⟩
example : tests check_218386b4a27e_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文节选
第十八条（节选）　对于直接从江河、湖泊或者地下取水并需申请取水许可证的新建、改建、扩建的建设项目，执行建设项目水资源论证制度。
地方治理明确措施的记录
-/
def check_9dc5c5065217_18 : Rule :=
  ⟨"对于直接从江河、湖泊或者地下取水并需申请取水许可证的新建、改建、扩建的建设项目，", ["执行"], "建设项目水资源论证制度"⟩
theorem rule_9dc5c5065217_18 (e : Evidence) (f : String → Fact) :
    ((review check_9dc5c5065217_18 e).1 = .recorded ↔
      check_9dc5c5065217_18.verbs ≠ [] ∧ e.scope check_9dc5c5065217_18.context = .yes ∧
      e.sameSubject check_9dc5c5065217_18.subject = .yes ∧
      ∀ v ∈ check_9dc5c5065217_18.verbs, e.measure v check_9dc5c5065217_18.subject = .yes) ∧
    review check_9dc5c5065217_18 {e with outcome := f} = ((review check_9dc5c5065217_18 e).1, f check_9dc5c5065217_18.subject) :=
  ⟨recorded_iff check_9dc5c5065217_18 e, outcome_independent check_9dc5c5065217_18 e f⟩
example : tests check_9dc5c5065217_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
