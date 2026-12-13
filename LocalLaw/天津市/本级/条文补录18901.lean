import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第五十条（节选）　本市提高城市治理能力，提升城市环境质量、居民生活质量和城市竞争力，保障人民安居乐业、社会安定有序，营造良好的社会环境，建设宜人宜居宜业的现代化城市。
专门事项的工作原则与地方行动
-/
def check_f1fa9058ea0b_50 : Rule :=
  ⟨"本市", ["提高"], "城市治理能力，提升城市环境质量、居民生活质量和城市竞争力，保障人民安居乐业、社会安定有序，营造良好的社会环境，建设宜人宜居宜业的现代化城市"⟩
theorem rule_f1fa9058ea0b_50 (e : Evidence) (f : String → Fact) :
    ((review check_f1fa9058ea0b_50 e).1 = .recorded ↔
      check_f1fa9058ea0b_50.verbs ≠ [] ∧ e.scope check_f1fa9058ea0b_50.context = .yes ∧
      e.sameSubject check_f1fa9058ea0b_50.subject = .yes ∧
      ∀ v ∈ check_f1fa9058ea0b_50.verbs, e.measure v check_f1fa9058ea0b_50.subject = .yes) ∧
    review check_f1fa9058ea0b_50 {e with outcome := f} = ((review check_f1fa9058ea0b_50 e).1, f check_f1fa9058ea0b_50.subject) :=
  ⟨recorded_iff check_f1fa9058ea0b_50 e, outcome_independent check_f1fa9058ea0b_50 e f⟩
example : tests check_f1fa9058ea0b_50 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201829023a7455dc5
原文节选
第九条（节选）　人大街道工委副主任协助主任工作。
专门事项的工作原则与地方行动
-/
def check_ce5d489fbbe3_9 : Rule :=
  ⟨"人大街道工委副主任", ["协助"], "主任工作"⟩
theorem rule_ce5d489fbbe3_9 (e : Evidence) (f : String → Fact) :
    ((review check_ce5d489fbbe3_9 e).1 = .recorded ↔
      check_ce5d489fbbe3_9.verbs ≠ [] ∧ e.scope check_ce5d489fbbe3_9.context = .yes ∧
      e.sameSubject check_ce5d489fbbe3_9.subject = .yes ∧
      ∀ v ∈ check_ce5d489fbbe3_9.verbs, e.measure v check_ce5d489fbbe3_9.subject = .yes) ∧
    review check_ce5d489fbbe3_9 {e with outcome := f} = ((review check_ce5d489fbbe3_9 e).1, f check_ce5d489fbbe3_9.subject) :=
  ⟨recorded_iff check_ce5d489fbbe3_9 e, outcome_independent check_ce5d489fbbe3_9 e f⟩
example : tests check_ce5d489fbbe3_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文节选
第十二条（节选）　本市保障妇女享有与男子平等的政治权利。
专门事项的工作原则与地方行动
-/
def check_a245b9d067f2_12 : Rule :=
  ⟨"本市", ["保障"], "妇女享有与男子平等的政治权利"⟩
theorem rule_a245b9d067f2_12 (e : Evidence) (f : String → Fact) :
    ((review check_a245b9d067f2_12 e).1 = .recorded ↔
      check_a245b9d067f2_12.verbs ≠ [] ∧ e.scope check_a245b9d067f2_12.context = .yes ∧
      e.sameSubject check_a245b9d067f2_12.subject = .yes ∧
      ∀ v ∈ check_a245b9d067f2_12.verbs, e.measure v check_a245b9d067f2_12.subject = .yes) ∧
    review check_a245b9d067f2_12 {e with outcome := f} = ((review check_a245b9d067f2_12 e).1, f check_a245b9d067f2_12.subject) :=
  ⟨recorded_iff check_a245b9d067f2_12 e, outcome_independent check_a245b9d067f2_12 e f⟩
example : tests check_a245b9d067f2_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文节选
第十七条（节选）　本市保障妇女享有与男子平等的人身和人格权益。
专门事项的工作原则与地方行动
-/
def check_a245b9d067f2_17 : Rule :=
  ⟨"本市", ["保障"], "妇女享有与男子平等的人身和人格权益"⟩
theorem rule_a245b9d067f2_17 (e : Evidence) (f : String → Fact) :
    ((review check_a245b9d067f2_17 e).1 = .recorded ↔
      check_a245b9d067f2_17.verbs ≠ [] ∧ e.scope check_a245b9d067f2_17.context = .yes ∧
      e.sameSubject check_a245b9d067f2_17.subject = .yes ∧
      ∀ v ∈ check_a245b9d067f2_17.verbs, e.measure v check_a245b9d067f2_17.subject = .yes) ∧
    review check_a245b9d067f2_17 {e with outcome := f} = ((review check_a245b9d067f2_17 e).1, f check_a245b9d067f2_17.subject) :=
  ⟨recorded_iff check_a245b9d067f2_17 e, outcome_independent check_a245b9d067f2_17 e f⟩
example : tests check_a245b9d067f2_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文节选
第三十条（节选）　本市保障妇女享有与男子平等的文化教育权利。
专门事项的工作原则与地方行动
-/
def check_a245b9d067f2_30 : Rule :=
  ⟨"本市", ["保障"], "妇女享有与男子平等的文化教育权利"⟩
theorem rule_a245b9d067f2_30 (e : Evidence) (f : String → Fact) :
    ((review check_a245b9d067f2_30 e).1 = .recorded ↔
      check_a245b9d067f2_30.verbs ≠ [] ∧ e.scope check_a245b9d067f2_30.context = .yes ∧
      e.sameSubject check_a245b9d067f2_30.subject = .yes ∧
      ∀ v ∈ check_a245b9d067f2_30.verbs, e.measure v check_a245b9d067f2_30.subject = .yes) ∧
    review check_a245b9d067f2_30 {e with outcome := f} = ((review check_a245b9d067f2_30 e).1, f check_a245b9d067f2_30.subject) :=
  ⟨recorded_iff check_a245b9d067f2_30 e, outcome_independent check_a245b9d067f2_30 e f⟩
example : tests check_a245b9d067f2_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文节选
第三十四条（节选）　本市保障妇女享有与男子平等的劳动权利和社会保障权利。
专门事项的工作原则与地方行动
-/
def check_a245b9d067f2_34 : Rule :=
  ⟨"本市", ["保障"], "妇女享有与男子平等的劳动权利和社会保障权利"⟩
theorem rule_a245b9d067f2_34 (e : Evidence) (f : String → Fact) :
    ((review check_a245b9d067f2_34 e).1 = .recorded ↔
      check_a245b9d067f2_34.verbs ≠ [] ∧ e.scope check_a245b9d067f2_34.context = .yes ∧
      e.sameSubject check_a245b9d067f2_34.subject = .yes ∧
      ∀ v ∈ check_a245b9d067f2_34.verbs, e.measure v check_a245b9d067f2_34.subject = .yes) ∧
    review check_a245b9d067f2_34 {e with outcome := f} = ((review check_a245b9d067f2_34 e).1, f check_a245b9d067f2_34.subject) :=
  ⟨recorded_iff check_a245b9d067f2_34 e, outcome_independent check_a245b9d067f2_34 e f⟩
example : tests check_a245b9d067f2_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文节选
第四十五条（节选）　本市保障妇女享有与男子平等的财产权利。
专门事项的工作原则与地方行动
-/
def check_a245b9d067f2_45 : Rule :=
  ⟨"本市", ["保障"], "妇女享有与男子平等的财产权利"⟩
theorem rule_a245b9d067f2_45 (e : Evidence) (f : String → Fact) :
    ((review check_a245b9d067f2_45 e).1 = .recorded ↔
      check_a245b9d067f2_45.verbs ≠ [] ∧ e.scope check_a245b9d067f2_45.context = .yes ∧
      e.sameSubject check_a245b9d067f2_45.subject = .yes ∧
      ∀ v ∈ check_a245b9d067f2_45.verbs, e.measure v check_a245b9d067f2_45.subject = .yes) ∧
    review check_a245b9d067f2_45 {e with outcome := f} = ((review check_a245b9d067f2_45 e).1, f check_a245b9d067f2_45.subject) :=
  ⟨recorded_iff check_a245b9d067f2_45 e, outcome_independent check_a245b9d067f2_45 e f⟩
example : tests check_a245b9d067f2_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文节选
第五十一条（节选）　本市保障妇女享有与男子平等的婚姻家庭权利。
专门事项的工作原则与地方行动
-/
def check_a245b9d067f2_51 : Rule :=
  ⟨"本市", ["保障"], "妇女享有与男子平等的婚姻家庭权利"⟩
theorem rule_a245b9d067f2_51 (e : Evidence) (f : String → Fact) :
    ((review check_a245b9d067f2_51 e).1 = .recorded ↔
      check_a245b9d067f2_51.verbs ≠ [] ∧ e.scope check_a245b9d067f2_51.context = .yes ∧
      e.sameSubject check_a245b9d067f2_51.subject = .yes ∧
      ∀ v ∈ check_a245b9d067f2_51.verbs, e.measure v check_a245b9d067f2_51.subject = .yes) ∧
    review check_a245b9d067f2_51 {e with outcome := f} = ((review check_a245b9d067f2_51 e).1, f check_a245b9d067f2_51.subject) :=
  ⟨recorded_iff check_a245b9d067f2_51 e, outcome_independent check_a245b9d067f2_51 e f⟩
example : tests check_a245b9d067f2_51 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016835a14e09080a
原文节选
第二十四条（节选）　本市依法保护植物新品种权所有人的合法权益。
专门事项的工作原则与地方行动
-/
def check_cde4d7109e23_24 : Rule :=
  ⟨"本市依法", ["保护"], "植物新品种权所有人的合法权益"⟩
theorem rule_cde4d7109e23_24 (e : Evidence) (f : String → Fact) :
    ((review check_cde4d7109e23_24 e).1 = .recorded ↔
      check_cde4d7109e23_24.verbs ≠ [] ∧ e.scope check_cde4d7109e23_24.context = .yes ∧
      e.sameSubject check_cde4d7109e23_24.subject = .yes ∧
      ∀ v ∈ check_cde4d7109e23_24.verbs, e.measure v check_cde4d7109e23_24.subject = .yes) ∧
    review check_cde4d7109e23_24 {e with outcome := f} = ((review check_cde4d7109e23_24 e).1, f check_cde4d7109e23_24.subject) :=
  ⟨recorded_iff check_cde4d7109e23_24 e, outcome_independent check_cde4d7109e23_24 e f⟩
example : tests check_cde4d7109e23_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第三十一条（节选）　本市建立健全陆上、水面、空中等门类齐全的立体化院前医疗急救网络，推动实现“120”与“110”、“119”等指挥系统相关信息的互联互通、共享共用。
专门事项的工作原则与地方行动
-/
def check_846e66bfed8a_31 : Rule :=
  ⟨"本市", ["建立健全"], "陆上、水面、空中等门类齐全的立体化院前医疗急救网络，推动实现“120”与“110”、“119”等指挥系统相关信息的互联互通、共享共用"⟩
theorem rule_846e66bfed8a_31 (e : Evidence) (f : String → Fact) :
    ((review check_846e66bfed8a_31 e).1 = .recorded ↔
      check_846e66bfed8a_31.verbs ≠ [] ∧ e.scope check_846e66bfed8a_31.context = .yes ∧
      e.sameSubject check_846e66bfed8a_31.subject = .yes ∧
      ∀ v ∈ check_846e66bfed8a_31.verbs, e.measure v check_846e66bfed8a_31.subject = .yes) ∧
    review check_846e66bfed8a_31 {e with outcome := f} = ((review check_846e66bfed8a_31 e).1, f check_846e66bfed8a_31.subject) :=
  ⟨recorded_iff check_846e66bfed8a_31 e, outcome_independent check_846e66bfed8a_31 e f⟩
example : tests check_846e66bfed8a_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
