import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《芜湖市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c79aa68a123c
原文节选
第十一条（节选）　强化知识产权全链条保护，依法实行知识产权侵权惩罚性赔偿制度，建立健全知识产权快速协同保护机制、知识产权纠纷多元化解决机制、知识产权维权援助机制和海外知识产权纠纷应对机制。
地方行动与政策成效分开记录
-/
def check_8ab36ce845a7_11 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["强化"], "知识产权全链条保护，依法实行知识产权侵权惩罚性赔偿制度，建立健全知识产权快速协同保护机制、知识产权纠纷多元化解决机制、知识产权维权援助机制和海外知识产权纠纷应对机制"⟩
theorem rule_8ab36ce845a7_11 (e : Evidence) (f : String → Fact) :
    ((review check_8ab36ce845a7_11 e).1 = .recorded ↔
      check_8ab36ce845a7_11.verbs ≠ [] ∧ e.scope check_8ab36ce845a7_11.context = .yes ∧
      e.sameSubject check_8ab36ce845a7_11.subject = .yes ∧
      ∀ v ∈ check_8ab36ce845a7_11.verbs, e.measure v check_8ab36ce845a7_11.subject = .yes) ∧
    review check_8ab36ce845a7_11 {e with outcome := f} = ((review check_8ab36ce845a7_11 e).1, f check_8ab36ce845a7_11.subject) :=
  ⟨recorded_iff check_8ab36ce845a7_11 e, outcome_independent check_8ab36ce845a7_11 e f⟩
example : tests check_8ab36ce845a7_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《芜湖市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c79aa68a123c
原文节选
第三十条（节选）　完善调解、仲裁、行政裁决、行政复议、诉讼等有机衔接、相互协调的多元化纠纷解决机制，为市场主体提供高效、便捷的纠纷解决途径。
地方行动与政策成效分开记录
-/
def check_8ab36ce845a7_30 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "调解、仲裁、行政裁决、行政复议、诉讼等有机衔接、相互协调的多元化纠纷解决机制，为市场主体提供高效、便捷的纠纷解决途径"⟩
theorem rule_8ab36ce845a7_30 (e : Evidence) (f : String → Fact) :
    ((review check_8ab36ce845a7_30 e).1 = .recorded ↔
      check_8ab36ce845a7_30.verbs ≠ [] ∧ e.scope check_8ab36ce845a7_30.context = .yes ∧
      e.sameSubject check_8ab36ce845a7_30.subject = .yes ∧
      ∀ v ∈ check_8ab36ce845a7_30.verbs, e.measure v check_8ab36ce845a7_30.subject = .yes) ∧
    review check_8ab36ce845a7_30 {e with outcome := f} = ((review check_8ab36ce845a7_30 e).1, f check_8ab36ce845a7_30.subject) :=
  ⟨recorded_iff check_8ab36ce845a7_30 e, outcome_independent check_8ab36ce845a7_30 e f⟩
example : tests check_8ab36ce845a7_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《芜湖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a3bb8071b14
原文节选
第二十一条（节选）　推进新时代文明实践中心建设，为公民实施文明行为创造条件。
地方行动与政策成效分开记录
-/
def check_aa450d498e0e_21 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "新时代文明实践中心建设，为公民实施文明行为创造条件"⟩
theorem rule_aa450d498e0e_21 (e : Evidence) (f : String → Fact) :
    ((review check_aa450d498e0e_21 e).1 = .recorded ↔
      check_aa450d498e0e_21.verbs ≠ [] ∧ e.scope check_aa450d498e0e_21.context = .yes ∧
      e.sameSubject check_aa450d498e0e_21.subject = .yes ∧
      ∀ v ∈ check_aa450d498e0e_21.verbs, e.measure v check_aa450d498e0e_21.subject = .yes) ∧
    review check_aa450d498e0e_21 {e with outcome := f} = ((review check_aa450d498e0e_21 e).1, f check_aa450d498e0e_21.subject) :=
  ⟨recorded_iff check_aa450d498e0e_21 e, outcome_independent check_aa450d498e0e_21 e f⟩
example : tests check_aa450d498e0e_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
