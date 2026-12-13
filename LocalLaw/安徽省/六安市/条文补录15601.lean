import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《六安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1917c26598
原文节选
第八条（节选）　实行公共资源交易目录管理，依法公开交易目录、规则、结果、监管等信息，为市场主体获取信息、平等参与交易活动提供便利。
地方行动与政策成效分开记录
-/
def check_48e94eece620_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "公共资源交易目录管理，依法公开交易目录、规则、结果、监管等信息，为市场主体获取信息、平等参与交易活动提供便利"⟩
theorem rule_48e94eece620_8 (e : Evidence) (f : String → Fact) :
    ((review check_48e94eece620_8 e).1 = .recorded ↔
      check_48e94eece620_8.verbs ≠ [] ∧ e.scope check_48e94eece620_8.context = .yes ∧
      e.sameSubject check_48e94eece620_8.subject = .yes ∧
      ∀ v ∈ check_48e94eece620_8.verbs, e.measure v check_48e94eece620_8.subject = .yes) ∧
    review check_48e94eece620_8 {e with outcome := f} = ((review check_48e94eece620_8 e).1, f check_48e94eece620_8.subject) :=
  ⟨recorded_iff check_48e94eece620_8 e, outcome_independent check_48e94eece620_8 e f⟩
example : tests check_48e94eece620_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《六安市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831c043f7f6f15
原文节选
第四条（节选）　建立市、县（区）党委宣传部门牵头，党史研究、档案、文化和旅游、退役军人事务、发展改革、财政、公安、教育、自然资源、住房和城乡建设等部门为主要成员单位的革命遗址遗迹保护联席会议机制，负责统筹、指导、协调、推动革命遗址遗迹保护工作，研究决定重大事项。
地方行动与政策成效分开记录
-/
def check_11cf1ac2f1c6_4 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "市、县（区）党委宣传部门牵头，党史研究、档案、文化和旅游、退役军人事务、发展改革、财政、公安、教育、自然资源、住房和城乡建设等部门为主要成员单位的革命遗址遗迹保护联席会议机制，负责统筹、指导、协调、推动革命遗址遗迹保护工作，研究决定重大事项"⟩
theorem rule_11cf1ac2f1c6_4 (e : Evidence) (f : String → Fact) :
    ((review check_11cf1ac2f1c6_4 e).1 = .recorded ↔
      check_11cf1ac2f1c6_4.verbs ≠ [] ∧ e.scope check_11cf1ac2f1c6_4.context = .yes ∧
      e.sameSubject check_11cf1ac2f1c6_4.subject = .yes ∧
      ∀ v ∈ check_11cf1ac2f1c6_4.verbs, e.measure v check_11cf1ac2f1c6_4.subject = .yes) ∧
    review check_11cf1ac2f1c6_4 {e with outcome := f} = ((review check_11cf1ac2f1c6_4 e).1, f check_11cf1ac2f1c6_4.subject) :=
  ⟨recorded_iff check_11cf1ac2f1c6_4 e, outcome_independent check_11cf1ac2f1c6_4 e f⟩
example : tests check_11cf1ac2f1c6_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《六安市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831c043f7f6f15
原文节选
第十条（节选）　建立革命遗址遗迹保护名录制度。
地方行动与政策成效分开记录
-/
def check_11cf1ac2f1c6_10 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "革命遗址遗迹保护名录制度"⟩
theorem rule_11cf1ac2f1c6_10 (e : Evidence) (f : String → Fact) :
    ((review check_11cf1ac2f1c6_10 e).1 = .recorded ↔
      check_11cf1ac2f1c6_10.verbs ≠ [] ∧ e.scope check_11cf1ac2f1c6_10.context = .yes ∧
      e.sameSubject check_11cf1ac2f1c6_10.subject = .yes ∧
      ∀ v ∈ check_11cf1ac2f1c6_10.verbs, e.measure v check_11cf1ac2f1c6_10.subject = .yes) ∧
    review check_11cf1ac2f1c6_10 {e with outcome := f} = ((review check_11cf1ac2f1c6_10 e).1, f check_11cf1ac2f1c6_10.subject) :=
  ⟨recorded_iff check_11cf1ac2f1c6_10 e, outcome_independent check_11cf1ac2f1c6_10 e f⟩
example : tests check_11cf1ac2f1c6_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
