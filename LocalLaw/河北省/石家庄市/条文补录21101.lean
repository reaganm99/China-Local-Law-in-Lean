import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第七条（节选）　本市融入和服务京津冀协同发展战略，加强与相关地区的协同驱动，推动市场规则衔接和政务服务体系协作，提升本市营商环境区域协作水平。
地方治理明确措施的记录
-/
def check_cc0a9c3d7703_7 : Rule :=
  ⟨"本市融入和服务京津冀协同发展战略，加强与相关地区的协同驱动，", ["推动"], "市场规则衔接和政务服务体系协作"⟩
theorem rule_cc0a9c3d7703_7 (e : Evidence) (f : String → Fact) :
    ((review check_cc0a9c3d7703_7 e).1 = .recorded ↔
      check_cc0a9c3d7703_7.verbs ≠ [] ∧ e.scope check_cc0a9c3d7703_7.context = .yes ∧
      e.sameSubject check_cc0a9c3d7703_7.subject = .yes ∧
      ∀ v ∈ check_cc0a9c3d7703_7.verbs, e.measure v check_cc0a9c3d7703_7.subject = .yes) ∧
    review check_cc0a9c3d7703_7 {e with outcome := f} = ((review check_cc0a9c3d7703_7 e).1, f check_cc0a9c3d7703_7.subject) :=
  ⟨recorded_iff check_cc0a9c3d7703_7 e, outcome_independent check_cc0a9c3d7703_7 e f⟩
example : tests check_cc0a9c3d7703_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《石家庄市市花管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8cdb7661211
原文节选
第十四条（节选）　鼓励单位和个人开发市花文化创意产品，倡导将市花元素融入城市雕塑、标识标牌、公共设施设计以及赛事、会展、庆典等活动中，促进市花在文化、旅游、体育领域的应用。
地方治理明确措施的记录
-/
def check_c1e68a807069_14 : Rule :=
  ⟨"鼓励单位和个人开发市花文化创意产品，倡导将市花元素融入城市雕塑、标识标牌、公共设施设计以及赛事、会展、庆典等活动中，", ["促进"], "市花在文化、旅游、体育领域的应用"⟩
theorem rule_c1e68a807069_14 (e : Evidence) (f : String → Fact) :
    ((review check_c1e68a807069_14 e).1 = .recorded ↔
      check_c1e68a807069_14.verbs ≠ [] ∧ e.scope check_c1e68a807069_14.context = .yes ∧
      e.sameSubject check_c1e68a807069_14.subject = .yes ∧
      ∀ v ∈ check_c1e68a807069_14.verbs, e.measure v check_c1e68a807069_14.subject = .yes) ∧
    review check_c1e68a807069_14 {e with outcome := f} = ((review check_c1e68a807069_14 e).1, f check_c1e68a807069_14.subject) :=
  ⟨recorded_iff check_c1e68a807069_14 e, outcome_independent check_c1e68a807069_14 e f⟩
example : tests check_c1e68a807069_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
