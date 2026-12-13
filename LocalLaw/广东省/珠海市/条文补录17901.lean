import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《珠海市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e314752215
原文节选
第四条（节选）　本市对大型活动实行安全许可。
制度和政策行动的记录与成效分核
-/
def check_c0a529df17ad_4 : Rule :=
  ⟨"本市对大型活动", ["实行"], "安全许可"⟩
theorem rule_c0a529df17ad_4 (e : Evidence) (f : String → Fact) :
    ((review check_c0a529df17ad_4 e).1 = .recorded ↔
      check_c0a529df17ad_4.verbs ≠ [] ∧ e.scope check_c0a529df17ad_4.context = .yes ∧
      e.sameSubject check_c0a529df17ad_4.subject = .yes ∧
      ∀ v ∈ check_c0a529df17ad_4.verbs, e.measure v check_c0a529df17ad_4.subject = .yes) ∧
    review check_c0a529df17ad_4 {e with outcome := f} = ((review check_c0a529df17ad_4 e).1, f check_c0a529df17ad_4.subject) :=
  ⟨recorded_iff check_c0a529df17ad_4 e, outcome_independent check_c0a529df17ad_4 e f⟩
example : tests check_c0a529df17ad_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《珠海市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
原文节选
第三条（节选）　文明行为规范实施工作坚持党委领导、政府推动、相关部门组织、全社会共同参与的方针，坚持法治与德治相结合、奖励与惩戒相结合的原则，形成共建、共治、共享的工作格局和长效机制。
制度和政策行动的记录与成效分核
-/
def check_a7368e6db50d_3 : Rule :=
  ⟨"文明行为规范实施工作", ["坚持"], "党委领导、政府推动、相关部门组织、全社会共同参与的方针，坚持法治与德治相结合、奖励与惩戒相结合的原则，形成共建、共治、共享的工作格局和长效机制"⟩
theorem rule_a7368e6db50d_3 (e : Evidence) (f : String → Fact) :
    ((review check_a7368e6db50d_3 e).1 = .recorded ↔
      check_a7368e6db50d_3.verbs ≠ [] ∧ e.scope check_a7368e6db50d_3.context = .yes ∧
      e.sameSubject check_a7368e6db50d_3.subject = .yes ∧
      ∀ v ∈ check_a7368e6db50d_3.verbs, e.measure v check_a7368e6db50d_3.subject = .yes) ∧
    review check_a7368e6db50d_3 {e with outcome := f} = ((review check_a7368e6db50d_3 e).1, f check_a7368e6db50d_3.subject) :=
  ⟨recorded_iff check_a7368e6db50d_3 e, outcome_independent check_a7368e6db50d_3 e f⟩
example : tests check_a7368e6db50d_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《珠海市港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d27950bea
原文节选
第四条（节选）　港口建设实行政府投资与国内外经济组织、个人投资相结合。
制度和政策行动的记录与成效分核
-/
def check_4ad8bd349c7e_4 : Rule :=
  ⟨"港口建设", ["实行"], "政府投资与国内外经济组织、个人投资相结合"⟩
theorem rule_4ad8bd349c7e_4 (e : Evidence) (f : String → Fact) :
    ((review check_4ad8bd349c7e_4 e).1 = .recorded ↔
      check_4ad8bd349c7e_4.verbs ≠ [] ∧ e.scope check_4ad8bd349c7e_4.context = .yes ∧
      e.sameSubject check_4ad8bd349c7e_4.subject = .yes ∧
      ∀ v ∈ check_4ad8bd349c7e_4.verbs, e.measure v check_4ad8bd349c7e_4.subject = .yes) ∧
    review check_4ad8bd349c7e_4 {e with outcome := f} = ((review check_4ad8bd349c7e_4 e).1, f check_4ad8bd349c7e_4.subject) :=
  ⟨recorded_iff check_4ad8bd349c7e_4 e, outcome_independent check_4ad8bd349c7e_4 e f⟩
example : tests check_4ad8bd349c7e_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
