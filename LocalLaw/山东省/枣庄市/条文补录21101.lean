import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文节选
第五条（节选）　积极融入和服务黄河流域生态保护和高质量发展重大国家战略，加强与鲁南经济圈、淮河生态经济带、淮海经济区相关城市的协同驱动，推动市场规则衔接和政务服务体系协作，构建高效规范、公平竞争的统一开放市场。
地方治理明确措施的记录
-/
def check_41a42e14d482_5 : Rule :=
  ⟨"积极融入和服务黄河流域生态保护和高质量发展重大国家战略，加强与鲁南经济圈、淮河生态经济带、淮海经济区相关城市的协同驱动，", ["推动"], "市场规则衔接和政务服务体系协作"⟩
theorem rule_41a42e14d482_5 (e : Evidence) (f : String → Fact) :
    ((review check_41a42e14d482_5 e).1 = .recorded ↔
      check_41a42e14d482_5.verbs ≠ [] ∧ e.scope check_41a42e14d482_5.context = .yes ∧
      e.sameSubject check_41a42e14d482_5.subject = .yes ∧
      ∀ v ∈ check_41a42e14d482_5.verbs, e.measure v check_41a42e14d482_5.subject = .yes) ∧
    review check_41a42e14d482_5 {e with outcome := f} = ((review check_41a42e14d482_5 e).1, f check_41a42e14d482_5.subject) :=
  ⟨recorded_iff check_41a42e14d482_5 e, outcome_independent check_41a42e14d482_5 e f⟩
example : tests check_41a42e14d482_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文节选
第七条（节选）　构建覆盖企业全生命周期的服务体系，实施一企（户）一档一码，在企业开办、生产经营、企业退出等方面创造良好环境。
地方治理明确措施的记录
-/
def check_41a42e14d482_7 : Rule :=
  ⟨"构建覆盖企业全生命周期的服务体系，", ["实施"], "一企（户）一档一码"⟩
theorem rule_41a42e14d482_7 (e : Evidence) (f : String → Fact) :
    ((review check_41a42e14d482_7 e).1 = .recorded ↔
      check_41a42e14d482_7.verbs ≠ [] ∧ e.scope check_41a42e14d482_7.context = .yes ∧
      e.sameSubject check_41a42e14d482_7.subject = .yes ∧
      ∀ v ∈ check_41a42e14d482_7.verbs, e.measure v check_41a42e14d482_7.subject = .yes) ∧
    review check_41a42e14d482_7 {e with outcome := f} = ((review check_41a42e14d482_7 e).1, f check_41a42e14d482_7.subject) :=
  ⟨recorded_iff check_41a42e14d482_7 e, outcome_independent check_41a42e14d482_7 e f⟩
example : tests check_41a42e14d482_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
