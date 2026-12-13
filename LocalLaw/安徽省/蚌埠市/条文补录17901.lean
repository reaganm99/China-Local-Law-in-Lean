import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《蚌埠市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8f4dfc3573
原文节选
第三条（节选）　养犬管理实行政府有关管理部门监管、养犬人自律、基层组织和社会组织参与、公众监督的原则。
制度和政策行动的记录与成效分核
-/
def check_43cdc5e12ee2_3 : Rule :=
  ⟨"养犬管理", ["实行"], "政府有关管理部门监管、养犬人自律、基层组织和社会组织参与、公众监督的原则"⟩
theorem rule_43cdc5e12ee2_3 (e : Evidence) (f : String → Fact) :
    ((review check_43cdc5e12ee2_3 e).1 = .recorded ↔
      check_43cdc5e12ee2_3.verbs ≠ [] ∧ e.scope check_43cdc5e12ee2_3.context = .yes ∧
      e.sameSubject check_43cdc5e12ee2_3.subject = .yes ∧
      ∀ v ∈ check_43cdc5e12ee2_3.verbs, e.measure v check_43cdc5e12ee2_3.subject = .yes) ∧
    review check_43cdc5e12ee2_3 {e with outcome := f} = ((review check_43cdc5e12ee2_3 e).1, f check_43cdc5e12ee2_3.subject) :=
  ⟨recorded_iff check_43cdc5e12ee2_3 e, outcome_independent check_43cdc5e12ee2_3 e f⟩
example : tests check_43cdc5e12ee2_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《蚌埠市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce63b5847f2
原文节选
第四条（节选）　本市生活垃圾管理工作，坚持政府推动、全民参与、市场运作、循序渐进的原则，加快建立生活垃圾分类投放、分类收集、分类运输、分类处理的生活垃圾管理系统，逐步提高生活垃圾减量化、资源化、无害化水平。
制度和政策行动的记录与成效分核
-/
def check_d3ef94b8b963_4 : Rule :=
  ⟨"本市生活垃圾管理工作，", ["坚持"], "政府推动、全民参与、市场运作、循序渐进的原则，加快建立生活垃圾分类投放、分类收集、分类运输、分类处理的生活垃圾管理系统，逐步提高生活垃圾减量化、资源化、无害化水平"⟩
theorem rule_d3ef94b8b963_4 (e : Evidence) (f : String → Fact) :
    ((review check_d3ef94b8b963_4 e).1 = .recorded ↔
      check_d3ef94b8b963_4.verbs ≠ [] ∧ e.scope check_d3ef94b8b963_4.context = .yes ∧
      e.sameSubject check_d3ef94b8b963_4.subject = .yes ∧
      ∀ v ∈ check_d3ef94b8b963_4.verbs, e.measure v check_d3ef94b8b963_4.subject = .yes) ∧
    review check_d3ef94b8b963_4 {e with outcome := f} = ((review check_d3ef94b8b963_4 e).1, f check_d3ef94b8b963_4.subject) :=
  ⟨recorded_iff check_d3ef94b8b963_4 e, outcome_independent check_d3ef94b8b963_4 e f⟩
example : tests check_d3ef94b8b963_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
