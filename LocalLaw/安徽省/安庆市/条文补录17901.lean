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
第十二条（节选）　加强社会信用体系建设，持续推进政务诚信、商务诚信、社会诚信和司法公信建设，提高全社会诚信意识和信用水平，维护信用信息安全，依法保护国家秘密、商业秘密、个人隐私和个人信息。
制度和政策行动的记录与成效分核
-/
def check_7cdc6358b6c6_12 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "社会信用体系建设，持续推进政务诚信、商务诚信、社会诚信和司法公信建设，提高全社会诚信意识和信用水平，维护信用信息安全，依法保护国家秘密、商业秘密、个人隐私和个人信息"⟩
theorem rule_7cdc6358b6c6_12 (e : Evidence) (f : String → Fact) :
    ((review check_7cdc6358b6c6_12 e).1 = .recorded ↔
      check_7cdc6358b6c6_12.verbs ≠ [] ∧ e.scope check_7cdc6358b6c6_12.context = .yes ∧
      e.sameSubject check_7cdc6358b6c6_12.subject = .yes ∧
      ∀ v ∈ check_7cdc6358b6c6_12.verbs, e.measure v check_7cdc6358b6c6_12.subject = .yes) ∧
    review check_7cdc6358b6c6_12 {e with outcome := f} = ((review check_7cdc6358b6c6_12 e).1, f check_7cdc6358b6c6_12.subject) :=
  ⟨recorded_iff check_7cdc6358b6c6_12 e, outcome_independent check_7cdc6358b6c6_12 e f⟩
example : tests check_7cdc6358b6c6_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b3327b877ce
原文节选
第二十三条（节选）　培育和发展数字经济新产业、新业态和新模式，支持安庆城市大脑汇聚数据，在保证数据信息安全的前提下，构建农业、工业、商业、交通、文化、金融、城市治理、公共服务等领域规范化数据开发应用场景，为市场主体提供数据共享服务，引导数字经济和实体经济深度融合。
制度和政策行动的记录与成效分核
-/
def check_7cdc6358b6c6_23 : Rule :=
  ⟨"培育和发展数字经济新产业、新业态和新模式，", ["支持"], "安庆城市大脑汇聚数据，在保证数据信息安全的前提下，构建农业、工业、商业、交通、文化、金融、城市治理、公共服务等领域规范化数据开发应用场景，为市场主体提供数据共享服务，引导数字经济和实体经济深度融合"⟩
theorem rule_7cdc6358b6c6_23 (e : Evidence) (f : String → Fact) :
    ((review check_7cdc6358b6c6_23 e).1 = .recorded ↔
      check_7cdc6358b6c6_23.verbs ≠ [] ∧ e.scope check_7cdc6358b6c6_23.context = .yes ∧
      e.sameSubject check_7cdc6358b6c6_23.subject = .yes ∧
      ∀ v ∈ check_7cdc6358b6c6_23.verbs, e.measure v check_7cdc6358b6c6_23.subject = .yes) ∧
    review check_7cdc6358b6c6_23 {e with outcome := f} = ((review check_7cdc6358b6c6_23 e).1, f check_7cdc6358b6c6_23.subject) :=
  ⟨recorded_iff check_7cdc6358b6c6_23 e, outcome_independent check_7cdc6358b6c6_23 e f⟩
example : tests check_7cdc6358b6c6_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
