import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《鄂尔多斯市库布其沙漠毛乌素沙地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98f10ac4f26
原文节选
第三十二条（节选）　实行库布其沙漠毛乌素沙地生态状况调查评估和生态保护修复政策、规划及项目成效评估制度，建立沙漠沙地变化、沙尘天气、水文、气象等监测信息部门间共享机制。
地方行动与政策成效分开记录
-/
def check_d1405020d9d6_32 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "库布其沙漠毛乌素沙地生态状况调查评估和生态保护修复政策、规划及项目成效评估制度，建立沙漠沙地变化、沙尘天气、水文、气象等监测信息部门间共享机制"⟩
theorem rule_d1405020d9d6_32 (e : Evidence) (f : String → Fact) :
    ((review check_d1405020d9d6_32 e).1 = .recorded ↔
      check_d1405020d9d6_32.verbs ≠ [] ∧ e.scope check_d1405020d9d6_32.context = .yes ∧
      e.sameSubject check_d1405020d9d6_32.subject = .yes ∧
      ∀ v ∈ check_d1405020d9d6_32.verbs, e.measure v check_d1405020d9d6_32.subject = .yes) ∧
    review check_d1405020d9d6_32 {e with outcome := f} = ((review check_d1405020d9d6_32 e).1, f check_d1405020d9d6_32.subject) :=
  ⟨recorded_iff check_d1405020d9d6_32 e, outcome_independent check_d1405020d9d6_32 e f⟩
example : tests check_d1405020d9d6_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《鄂尔多斯市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa
原文节选
第三十九条（节选）　推进化肥、农药、农膜减量化以及农作物秸秆、农膜资源化利用，促进农牧业清洁生产，有效控制农牧业面源污染。
地方行动与政策成效分开记录
-/
def check_acf0f3999ed2_39 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "化肥、农药、农膜减量化以及农作物秸秆、农膜资源化利用，促进农牧业清洁生产，有效控制农牧业面源污染"⟩
theorem rule_acf0f3999ed2_39 (e : Evidence) (f : String → Fact) :
    ((review check_acf0f3999ed2_39 e).1 = .recorded ↔
      check_acf0f3999ed2_39.verbs ≠ [] ∧ e.scope check_acf0f3999ed2_39.context = .yes ∧
      e.sameSubject check_acf0f3999ed2_39.subject = .yes ∧
      ∀ v ∈ check_acf0f3999ed2_39.verbs, e.measure v check_acf0f3999ed2_39.subject = .yes) ∧
    review check_acf0f3999ed2_39 {e with outcome := f} = ((review check_acf0f3999ed2_39 e).1, f check_acf0f3999ed2_39.subject) :=
  ⟨recorded_iff check_acf0f3999ed2_39 e, outcome_independent check_acf0f3999ed2_39 e f⟩
example : tests check_acf0f3999ed2_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《鄂尔多斯市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa
原文节选
第四十条（节选）　加强农村牧区村规民约等乡风文明建设，引导农牧民养成良好生态环境保护习惯。
地方行动与政策成效分开记录
-/
def check_acf0f3999ed2_40 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "农村牧区村规民约等乡风文明建设，引导农牧民养成良好生态环境保护习惯"⟩
theorem rule_acf0f3999ed2_40 (e : Evidence) (f : String → Fact) :
    ((review check_acf0f3999ed2_40 e).1 = .recorded ↔
      check_acf0f3999ed2_40.verbs ≠ [] ∧ e.scope check_acf0f3999ed2_40.context = .yes ∧
      e.sameSubject check_acf0f3999ed2_40.subject = .yes ∧
      ∀ v ∈ check_acf0f3999ed2_40.verbs, e.measure v check_acf0f3999ed2_40.subject = .yes) ∧
    review check_acf0f3999ed2_40 {e with outcome := f} = ((review check_acf0f3999ed2_40 e).1, f check_acf0f3999ed2_40.subject) :=
  ⟨recorded_iff check_acf0f3999ed2_40 e, outcome_independent check_acf0f3999ed2_40 e f⟩
example : tests check_acf0f3999ed2_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
