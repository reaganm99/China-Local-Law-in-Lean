import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《湖州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b29a44e32b9
原文节选
第二十六条（节选）　建立本市行政区域内文明行为数据的归集整合制度。
地方行动与政策成效分开记录
-/
def check_e82a6e792077_26 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "本市行政区域内文明行为数据的归集整合制度"⟩
theorem rule_e82a6e792077_26 (e : Evidence) (f : String → Fact) :
    ((review check_e82a6e792077_26 e).1 = .recorded ↔
      check_e82a6e792077_26.verbs ≠ [] ∧ e.scope check_e82a6e792077_26.context = .yes ∧
      e.sameSubject check_e82a6e792077_26.subject = .yes ∧
      ∀ v ∈ check_e82a6e792077_26.verbs, e.measure v check_e82a6e792077_26.subject = .yes) ∧
    review check_e82a6e792077_26 {e with outcome := f} = ((review check_e82a6e792077_26 e).1, f check_e82a6e792077_26.subject) :=
  ⟨recorded_iff check_e82a6e792077_26 e, outcome_independent check_e82a6e792077_26 e f⟩
example : tests check_e82a6e792077_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第二十四条（节选）　完善绿色技术创新成果的评价、推广、转化、交易、分配、激励等机制，依法保护知识产权。
地方行动与政策成效分开记录
-/
def check_8e345b48dcf6_24 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "绿色技术创新成果的评价、推广、转化、交易、分配、激励等机制，依法保护知识产权"⟩
theorem rule_8e345b48dcf6_24 (e : Evidence) (f : String → Fact) :
    ((review check_8e345b48dcf6_24 e).1 = .recorded ↔
      check_8e345b48dcf6_24.verbs ≠ [] ∧ e.scope check_8e345b48dcf6_24.context = .yes ∧
      e.sameSubject check_8e345b48dcf6_24.subject = .yes ∧
      ∀ v ∈ check_8e345b48dcf6_24.verbs, e.measure v check_8e345b48dcf6_24.subject = .yes) ∧
    review check_8e345b48dcf6_24 {e with outcome := f} = ((review check_8e345b48dcf6_24 e).1, f check_8e345b48dcf6_24.subject) :=
  ⟨recorded_iff check_8e345b48dcf6_24 e, outcome_independent check_8e345b48dcf6_24 e f⟩
example : tests check_8e345b48dcf6_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第二十五条（节选）　本市坚持统筹推进山水林田湖草一体化保护和系统治理，实施生态系统保护修复工程，提升生态系统多样性、稳定性、持续性，增强生态系统服务功能。
地方行动与政策成效分开记录
-/
def check_8e345b48dcf6_25 : Rule :=
  ⟨"本市", ["坚持"], "统筹推进山水林田湖草一体化保护和系统治理，实施生态系统保护修复工程，提升生态系统多样性、稳定性、持续性，增强生态系统服务功能"⟩
theorem rule_8e345b48dcf6_25 (e : Evidence) (f : String → Fact) :
    ((review check_8e345b48dcf6_25 e).1 = .recorded ↔
      check_8e345b48dcf6_25.verbs ≠ [] ∧ e.scope check_8e345b48dcf6_25.context = .yes ∧
      e.sameSubject check_8e345b48dcf6_25.subject = .yes ∧
      ∀ v ∈ check_8e345b48dcf6_25.verbs, e.measure v check_8e345b48dcf6_25.subject = .yes) ∧
    review check_8e345b48dcf6_25 {e with outcome := f} = ((review check_8e345b48dcf6_25 e).1, f check_8e345b48dcf6_25.subject) :=
  ⟨recorded_iff check_8e345b48dcf6_25 e, outcome_independent check_8e345b48dcf6_25 e f⟩
example : tests check_8e345b48dcf6_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第六十二条（节选）　本市坚持推进立法、标准、体制、数智等建设，创新完善生态文明制度体系，推动实现生态环境治理体系和治理能力现代化。
地方行动与政策成效分开记录
-/
def check_8e345b48dcf6_62 : Rule :=
  ⟨"本市", ["坚持"], "推进立法、标准、体制、数智等建设，创新完善生态文明制度体系，推动实现生态环境治理体系和治理能力现代化"⟩
theorem rule_8e345b48dcf6_62 (e : Evidence) (f : String → Fact) :
    ((review check_8e345b48dcf6_62 e).1 = .recorded ↔
      check_8e345b48dcf6_62.verbs ≠ [] ∧ e.scope check_8e345b48dcf6_62.context = .yes ∧
      e.sameSubject check_8e345b48dcf6_62.subject = .yes ∧
      ∀ v ∈ check_8e345b48dcf6_62.verbs, e.measure v check_8e345b48dcf6_62.subject = .yes) ∧
    review check_8e345b48dcf6_62 {e with outcome := f} = ((review check_8e345b48dcf6_62 e).1, f check_8e345b48dcf6_62.subject) :=
  ⟨recorded_iff check_8e345b48dcf6_62 e, outcome_independent check_8e345b48dcf6_62 e f⟩
example : tests check_8e345b48dcf6_62 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
