import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《东营市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
原文节选
第四十五条（节选）　拓展体育旅游产品和服务供给，支持培育体育旅游路线和精品赛事活动，支持推广户外目的地、徒步骑行服务站点、汽车露营基地、田园运动场所等健身休闲综合项目建设，培育体育旅游新业态。
制度和政策行动的记录与成效分核
-/
def check_0bd4a23a317b_45 : Rule :=
  ⟨"拓展体育旅游产品和服务供给，", ["支持"], "培育体育旅游路线和精品赛事活动，支持推广户外目的地、徒步骑行服务站点、汽车露营基地、田园运动场所等健身休闲综合项目建设，培育体育旅游新业态"⟩
theorem rule_0bd4a23a317b_45 (e : Evidence) (f : String → Fact) :
    ((review check_0bd4a23a317b_45 e).1 = .recorded ↔
      check_0bd4a23a317b_45.verbs ≠ [] ∧ e.scope check_0bd4a23a317b_45.context = .yes ∧
      e.sameSubject check_0bd4a23a317b_45.subject = .yes ∧
      ∀ v ∈ check_0bd4a23a317b_45.verbs, e.measure v check_0bd4a23a317b_45.subject = .yes) ∧
    review check_0bd4a23a317b_45 {e with outcome := f} = ((review check_0bd4a23a317b_45 e).1, f check_0bd4a23a317b_45.subject) :=
  ⟨recorded_iff check_0bd4a23a317b_45 e, outcome_independent check_0bd4a23a317b_45 e f⟩
example : tests check_0bd4a23a317b_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《东营市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceeab7016
原文节选
第三条（节选）　养犬管理遵循政府部门监管、养犬人自律、基层组织参与、社会公众监督相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_9ef7b94ca5c5_3 : Rule :=
  ⟨"养犬管理", ["遵循"], "政府部门监管、养犬人自律、基层组织参与、社会公众监督相结合的原则"⟩
theorem rule_9ef7b94ca5c5_3 (e : Evidence) (f : String → Fact) :
    ((review check_9ef7b94ca5c5_3 e).1 = .recorded ↔
      check_9ef7b94ca5c5_3.verbs ≠ [] ∧ e.scope check_9ef7b94ca5c5_3.context = .yes ∧
      e.sameSubject check_9ef7b94ca5c5_3.subject = .yes ∧
      ∀ v ∈ check_9ef7b94ca5c5_3.verbs, e.measure v check_9ef7b94ca5c5_3.subject = .yes) ∧
    review check_9ef7b94ca5c5_3 {e with outcome := f} = ((review check_9ef7b94ca5c5_3 e).1, f check_9ef7b94ca5c5_3.subject) :=
  ⟨recorded_iff check_9ef7b94ca5c5_3 e, outcome_independent check_9ef7b94ca5c5_3 e f⟩
example : tests check_9ef7b94ca5c5_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
