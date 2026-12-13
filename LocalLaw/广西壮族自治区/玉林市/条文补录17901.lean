import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《玉林市文化和旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efe33500e430d
原文节选
第三十二条（节选）　市、县（市、区）文化和旅游、公安、发展改革、交通运输、市场监督管理、城市管理等部门，建立健全执法信息共享、投诉快速反应、多元纠纷化解等机制，依法查处违法行为，规范文化和旅游市场管理。
制度和政策行动的记录与成效分核
-/
def check_7fd1e2458ee1_32 : Rule :=
  ⟨"市、县（市、区）文化和旅游、公安、发展改革、交通运输、市场监督管理、城市管理等部门，", ["建立健全"], "执法信息共享、投诉快速反应、多元纠纷化解等机制，依法查处违法行为，规范文化和旅游市场管理"⟩
theorem rule_7fd1e2458ee1_32 (e : Evidence) (f : String → Fact) :
    ((review check_7fd1e2458ee1_32 e).1 = .recorded ↔
      check_7fd1e2458ee1_32.verbs ≠ [] ∧ e.scope check_7fd1e2458ee1_32.context = .yes ∧
      e.sameSubject check_7fd1e2458ee1_32.subject = .yes ∧
      ∀ v ∈ check_7fd1e2458ee1_32.verbs, e.measure v check_7fd1e2458ee1_32.subject = .yes) ∧
    review check_7fd1e2458ee1_32 {e with outcome := f} = ((review check_7fd1e2458ee1_32 e).1, f check_7fd1e2458ee1_32.subject) :=
  ⟨recorded_iff check_7fd1e2458ee1_32 e, outcome_independent check_7fd1e2458ee1_32 e f⟩
example : tests check_7fd1e2458ee1_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《玉林市法治乡村建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce10ed44196
原文节选
第十八条（节选）　市、县（市、区）人民政府充分运用大数据、云计算等现代信息技术，为法治乡村建设提供科技支撑，深化公共法律服务和信息技术的融合创新，推进公共法律服务智能化。
制度和政策行动的记录与成效分核
-/
def check_64aa5dbb1016_18 : Rule :=
  ⟨"市、县（市、区）人民政府充分运用大数据、云计算等现代信息技术，为法治乡村建设提供科技支撑，", ["深化"], "公共法律服务和信息技术的融合创新，推进公共法律服务智能化"⟩
theorem rule_64aa5dbb1016_18 (e : Evidence) (f : String → Fact) :
    ((review check_64aa5dbb1016_18 e).1 = .recorded ↔
      check_64aa5dbb1016_18.verbs ≠ [] ∧ e.scope check_64aa5dbb1016_18.context = .yes ∧
      e.sameSubject check_64aa5dbb1016_18.subject = .yes ∧
      ∀ v ∈ check_64aa5dbb1016_18.verbs, e.measure v check_64aa5dbb1016_18.subject = .yes) ∧
    review check_64aa5dbb1016_18 {e with outcome := f} = ((review check_64aa5dbb1016_18 e).1, f check_64aa5dbb1016_18.subject) :=
  ⟨recorded_iff check_64aa5dbb1016_18 e, outcome_independent check_64aa5dbb1016_18 e f⟩
example : tests check_64aa5dbb1016_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
