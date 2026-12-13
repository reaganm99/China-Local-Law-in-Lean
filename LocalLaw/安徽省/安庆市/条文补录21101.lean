import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《安庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b3327b877ce
原文节选
第四条（节选）　加强与长三角区域城市优化营商环境的交流合作，推进在发展理念、社会保障、法治建设、工作机制和改革举措等方面等高对接和转化适用，推动市场规则有效衔接和政务服务相互协作，加快推进政务服务标准统一。
地方治理明确措施的记录
-/
def check_7cdc6358b6c6_4 : Rule :=
  ⟨"加强与长三角区域城市优化营商环境的交流合作，推进在发展理念、社会保障、法治建设、工作机制和改革举措等方面等高对接和转化适用，", ["推动"], "市场规则有效衔接和政务服务相互协作"⟩
theorem rule_7cdc6358b6c6_4 (e : Evidence) (f : String → Fact) :
    ((review check_7cdc6358b6c6_4 e).1 = .recorded ↔
      check_7cdc6358b6c6_4.verbs ≠ [] ∧ e.scope check_7cdc6358b6c6_4.context = .yes ∧
      e.sameSubject check_7cdc6358b6c6_4.subject = .yes ∧
      ∀ v ∈ check_7cdc6358b6c6_4.verbs, e.measure v check_7cdc6358b6c6_4.subject = .yes) ∧
    review check_7cdc6358b6c6_4 {e with outcome := f} = ((review check_7cdc6358b6c6_4 e).1, f check_7cdc6358b6c6_4.subject) :=
  ⟨recorded_iff check_7cdc6358b6c6_4 e, outcome_independent check_7cdc6358b6c6_4 e f⟩
example : tests check_7cdc6358b6c6_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b3327b877ce
原文节选
第三十五条（节选）　根据不同领域特点和风险等级实行分级分类监管，对直接涉及公共安全和人民群众生命健康等特殊行业、重点领域，依法实行全覆盖重点监管，其他行业、领域实施“双随机、一公开”监管。
地方治理明确措施的记录
-/
def check_7cdc6358b6c6_35 : Rule :=
  ⟨"根据不同领域特点和风险等级实行分级分类监管，对直接涉及公共安全和人民群众生命健康等特殊行业、重点领域，依法", ["实行"], "全覆盖重点监管"⟩
theorem rule_7cdc6358b6c6_35 (e : Evidence) (f : String → Fact) :
    ((review check_7cdc6358b6c6_35 e).1 = .recorded ↔
      check_7cdc6358b6c6_35.verbs ≠ [] ∧ e.scope check_7cdc6358b6c6_35.context = .yes ∧
      e.sameSubject check_7cdc6358b6c6_35.subject = .yes ∧
      ∀ v ∈ check_7cdc6358b6c6_35.verbs, e.measure v check_7cdc6358b6c6_35.subject = .yes) ∧
    review check_7cdc6358b6c6_35 {e with outcome := f} = ((review check_7cdc6358b6c6_35 e).1, f check_7cdc6358b6c6_35.subject) :=
  ⟨recorded_iff check_7cdc6358b6c6_35 e, outcome_independent check_7cdc6358b6c6_35 e f⟩
example : tests check_7cdc6358b6c6_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文节选
第四条（节选）　城市管理由市人民政府统一领导，实施属地管理、重心下移，建立以县级人民政府为主，乡（镇）人民政府和街道办事处为基础，部门联动、权责统一的管理体制。
地方治理明确措施的记录
-/
def check_574d7433afa3_4 : Rule :=
  ⟨"城市管理由市人民政府统一领导，", ["实施"], "属地管理、重心下移"⟩
theorem rule_574d7433afa3_4 (e : Evidence) (f : String → Fact) :
    ((review check_574d7433afa3_4 e).1 = .recorded ↔
      check_574d7433afa3_4.verbs ≠ [] ∧ e.scope check_574d7433afa3_4.context = .yes ∧
      e.sameSubject check_574d7433afa3_4.subject = .yes ∧
      ∀ v ∈ check_574d7433afa3_4.verbs, e.measure v check_574d7433afa3_4.subject = .yes) ∧
    review check_574d7433afa3_4 {e with outcome := f} = ((review check_574d7433afa3_4 e).1, f check_574d7433afa3_4.subject) :=
  ⟨recorded_iff check_574d7433afa3_4 e, outcome_independent check_574d7433afa3_4 e f⟩
example : tests check_574d7433afa3_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
