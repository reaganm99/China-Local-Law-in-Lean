import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699a5cd431f5a
原文节选
第十八条（节选）　严格落实博河流域各控制断面的下泄生态流量，保证最小下泄生态流量，维护生态平衡。
地方治理明确措施的记录
-/
def check_eb6ce32262eb_18 : Rule :=
  ⟨"严格", ["落实"], "博河流域各控制断面的下泄生态流量"⟩
theorem rule_eb6ce32262eb_18 (e : Evidence) (f : String → Fact) :
    ((review check_eb6ce32262eb_18 e).1 = .recorded ↔
      check_eb6ce32262eb_18.verbs ≠ [] ∧ e.scope check_eb6ce32262eb_18.context = .yes ∧
      e.sameSubject check_eb6ce32262eb_18.subject = .yes ∧
      ∀ v ∈ check_eb6ce32262eb_18.verbs, e.measure v check_eb6ce32262eb_18.subject = .yes) ∧
    review check_eb6ce32262eb_18 {e with outcome := f} = ((review check_eb6ce32262eb_18 e).1, f check_eb6ce32262eb_18.subject) :=
  ⟨recorded_iff check_eb6ce32262eb_18 e, outcome_independent check_eb6ce32262eb_18 e f⟩
example : tests check_eb6ce32262eb_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《博尔塔拉蒙古自治州赛里木湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc6d79fe212d
原文节选
第十一条（节选）　赛里木湖保护按照其范围内自然资源分布状况、不同类型保护对象的价值以及环境敏感性，划定为特级保护区、一级保护区、二级保护区和重要控制地段，实行分级保护与分类保护，具体范围和经纬度界线以赛里木湖风景名胜区总体规划为准。
地方治理明确措施的记录
-/
def check_3f5eb158991d_11 : Rule :=
  ⟨"赛里木湖保护按照其范围内自然资源分布状况、不同类型保护对象的价值以及环境敏感性，划定为特级保护区、一级保护区、二级保护区和重要控制地段，", ["实行"], "分级保护与分类保护"⟩
theorem rule_3f5eb158991d_11 (e : Evidence) (f : String → Fact) :
    ((review check_3f5eb158991d_11 e).1 = .recorded ↔
      check_3f5eb158991d_11.verbs ≠ [] ∧ e.scope check_3f5eb158991d_11.context = .yes ∧
      e.sameSubject check_3f5eb158991d_11.subject = .yes ∧
      ∀ v ∈ check_3f5eb158991d_11.verbs, e.measure v check_3f5eb158991d_11.subject = .yes) ∧
    review check_3f5eb158991d_11 {e with outcome := f} = ((review check_3f5eb158991d_11 e).1, f check_3f5eb158991d_11.subject) :=
  ⟨recorded_iff check_3f5eb158991d_11 e, outcome_independent check_3f5eb158991d_11 e f⟩
example : tests check_3f5eb158991d_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
