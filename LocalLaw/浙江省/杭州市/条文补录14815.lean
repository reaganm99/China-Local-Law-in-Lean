import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《杭州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5fe61cd32456
原文节选
第六条（节选）　本市建立新时代文明实践体系，加强新时代文明实践活动的引导、服务、创新和保障能力建设，传播向上向善的新思想、新风尚。
工作措施与目标分列核对
-/
def check_6f77528500ac_6 : Rule :=
  ⟨"本市", ["建立"], "新时代文明实践体系，加强新时代文明实践活动的引导、服务、创新和保障能力建设，传播向上向善的新思想、新风尚"⟩
theorem rule_6f77528500ac_6 (e : Evidence) (f : String → Fact) :
    ((review check_6f77528500ac_6 e).1 = .recorded ↔
      check_6f77528500ac_6.verbs ≠ [] ∧ e.scope check_6f77528500ac_6.context = .yes ∧
      e.sameSubject check_6f77528500ac_6.subject = .yes ∧
      ∀ v ∈ check_6f77528500ac_6.verbs, e.measure v check_6f77528500ac_6.subject = .yes) ∧
    review check_6f77528500ac_6 {e with outcome := f} = ((review check_6f77528500ac_6 e).1, f check_6f77528500ac_6.subject) :=
  ⟨recorded_iff check_6f77528500ac_6 e, outcome_independent check_6f77528500ac_6 e f⟩
example : tests check_6f77528500ac_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5fe61cd32456
原文节选
第二十条（节选）　鼓励和支持志愿服务活动。
两项措施逐项核对
-/
def check_6f77528500ac_20 : Rule :=
  ⟨"", ["鼓励", "支持"], "志愿服务活动"⟩
theorem rule_6f77528500ac_20 (e : Evidence) (f : String → Fact) :
    ((review check_6f77528500ac_20 e).1 = .recorded ↔
      check_6f77528500ac_20.verbs ≠ [] ∧ e.scope check_6f77528500ac_20.context = .yes ∧
      e.sameSubject check_6f77528500ac_20.subject = .yes ∧
      ∀ v ∈ check_6f77528500ac_20.verbs, e.measure v check_6f77528500ac_20.subject = .yes) ∧
    review check_6f77528500ac_20 {e with outcome := f} = ((review check_6f77528500ac_20 e).1, f check_6f77528500ac_20.subject) :=
  ⟨recorded_iff check_6f77528500ac_20 e, outcome_independent check_6f77528500ac_20 e f⟩
example : tests check_6f77528500ac_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《杭州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de150fa0e2d1e
原文节选
第五条（节选）　本市推进构建规划、建设、管理等一体化的供气格局。
工作措施与目标分列核对
-/
def check_3538b5e4481e_5 : Rule :=
  ⟨"本市", ["推进"], "构建规划、建设、管理等一体化的供气格局"⟩
theorem rule_3538b5e4481e_5 (e : Evidence) (f : String → Fact) :
    ((review check_3538b5e4481e_5 e).1 = .recorded ↔
      check_3538b5e4481e_5.verbs ≠ [] ∧ e.scope check_3538b5e4481e_5.context = .yes ∧
      e.sameSubject check_3538b5e4481e_5.subject = .yes ∧
      ∀ v ∈ check_3538b5e4481e_5.verbs, e.measure v check_3538b5e4481e_5.subject = .yes) ∧
    review check_3538b5e4481e_5 {e with outcome := f} = ((review check_3538b5e4481e_5 e).1, f check_3538b5e4481e_5.subject) :=
  ⟨recorded_iff check_3538b5e4481e_5 e, outcome_independent check_3538b5e4481e_5 e f⟩
example : tests check_3538b5e4481e_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
