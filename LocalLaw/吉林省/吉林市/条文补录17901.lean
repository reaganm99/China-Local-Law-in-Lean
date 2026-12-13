import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《吉林市中小学校校园校舍管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d5c16a290a1e
原文节选
第十三条（节选）　校园校舍管理实行谁办学，谁管理的原则。
制度和政策行动的记录与成效分核
-/
def check_ee55bc2ed5d7_13 : Rule :=
  ⟨"校园校舍管理", ["实行"], "谁办学，谁管理的原则"⟩
theorem rule_ee55bc2ed5d7_13 (e : Evidence) (f : String → Fact) :
    ((review check_ee55bc2ed5d7_13 e).1 = .recorded ↔
      check_ee55bc2ed5d7_13.verbs ≠ [] ∧ e.scope check_ee55bc2ed5d7_13.context = .yes ∧
      e.sameSubject check_ee55bc2ed5d7_13.subject = .yes ∧
      ∀ v ∈ check_ee55bc2ed5d7_13.verbs, e.measure v check_ee55bc2ed5d7_13.subject = .yes) ∧
    review check_ee55bc2ed5d7_13 {e with outcome := f} = ((review check_ee55bc2ed5d7_13 e).1, f check_ee55bc2ed5d7_13.subject) :=
  ⟨recorded_iff check_ee55bc2ed5d7_13 e, outcome_independent check_ee55bc2ed5d7_13 e f⟩
example : tests check_ee55bc2ed5d7_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第二十一条（节选）　对具有重要历史、科学、文化、艺术、生态价值的旅游景区、景点，实行游客容量控制。
制度和政策行动的记录与成效分核
-/
def check_ef06595ad1cd_21 : Rule :=
  ⟨"对具有重要历史、科学、文化、艺术、生态价值的旅游景区、景点，", ["实行"], "游客容量控制"⟩
theorem rule_ef06595ad1cd_21 (e : Evidence) (f : String → Fact) :
    ((review check_ef06595ad1cd_21 e).1 = .recorded ↔
      check_ef06595ad1cd_21.verbs ≠ [] ∧ e.scope check_ef06595ad1cd_21.context = .yes ∧
      e.sameSubject check_ef06595ad1cd_21.subject = .yes ∧
      ∀ v ∈ check_ef06595ad1cd_21.verbs, e.measure v check_ef06595ad1cd_21.subject = .yes) ∧
    review check_ef06595ad1cd_21 {e with outcome := f} = ((review check_ef06595ad1cd_21 e).1, f check_ef06595ad1cd_21.subject) :=
  ⟨recorded_iff check_ef06595ad1cd_21 e, outcome_independent check_ef06595ad1cd_21 e f⟩
example : tests check_ef06595ad1cd_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666dc25674eae
原文节选
第三条（节选）　殡葬管理工作坚持实行火葬，改革土葬，节约丧葬用地，破除丧葬陋俗，提倡节俭、文明办丧事的方针。
制度和政策行动的记录与成效分核
-/
def check_2db5647f2741_3 : Rule :=
  ⟨"殡葬管理工作", ["坚持"], "实行火葬，改革土葬，节约丧葬用地，破除丧葬陋俗，提倡节俭、文明办丧事的方针"⟩
theorem rule_2db5647f2741_3 (e : Evidence) (f : String → Fact) :
    ((review check_2db5647f2741_3 e).1 = .recorded ↔
      check_2db5647f2741_3.verbs ≠ [] ∧ e.scope check_2db5647f2741_3.context = .yes ∧
      e.sameSubject check_2db5647f2741_3.subject = .yes ∧
      ∀ v ∈ check_2db5647f2741_3.verbs, e.measure v check_2db5647f2741_3.subject = .yes) ∧
    review check_2db5647f2741_3 {e with outcome := f} = ((review check_2db5647f2741_3 e).1, f check_2db5647f2741_3.subject) :=
  ⟨recorded_iff check_2db5647f2741_3 e, outcome_independent check_2db5647f2741_3 e f⟩
example : tests check_2db5647f2741_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191742807a961f1
原文节选
第四条（节选）　爱国卫生工作以人民健康为中心，坚持政府主导、部门协作、属地管理、全民参与、预防为主、科学指导、依法治理、社会监督的原则。
制度和政策行动的记录与成效分核
-/
def check_331f7a43daa4_4 : Rule :=
  ⟨"爱国卫生工作以人民健康为中心，", ["坚持"], "政府主导、部门协作、属地管理、全民参与、预防为主、科学指导、依法治理、社会监督的原则"⟩
theorem rule_331f7a43daa4_4 (e : Evidence) (f : String → Fact) :
    ((review check_331f7a43daa4_4 e).1 = .recorded ↔
      check_331f7a43daa4_4.verbs ≠ [] ∧ e.scope check_331f7a43daa4_4.context = .yes ∧
      e.sameSubject check_331f7a43daa4_4.subject = .yes ∧
      ∀ v ∈ check_331f7a43daa4_4.verbs, e.measure v check_331f7a43daa4_4.subject = .yes) ∧
    review check_331f7a43daa4_4 {e with outcome := f} = ((review check_331f7a43daa4_4 e).1, f check_331f7a43daa4_4.subject) :=
  ⟨recorded_iff check_331f7a43daa4_4 e, outcome_independent check_331f7a43daa4_4 e f⟩
example : tests check_331f7a43daa4_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
