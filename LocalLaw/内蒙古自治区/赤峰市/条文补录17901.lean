import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《赤峰市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a07aafcd0e7725
原文节选
第三条（节选）　农村牧区人居环境治理坚持中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，坚持政府引导、村民主体、社会参与、因地制宜、规划先行、建管并重的原则。
制度和政策行动的记录与成效分核
-/
def check_8447f03c27c9_3 : Rule :=
  ⟨"农村牧区人居环境治理", ["坚持"], "中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，坚持政府引导、村民主体、社会参与、因地制宜、规划先行、建管并重的原则"⟩
theorem rule_8447f03c27c9_3 (e : Evidence) (f : String → Fact) :
    ((review check_8447f03c27c9_3 e).1 = .recorded ↔
      check_8447f03c27c9_3.verbs ≠ [] ∧ e.scope check_8447f03c27c9_3.context = .yes ∧
      e.sameSubject check_8447f03c27c9_3.subject = .yes ∧
      ∀ v ∈ check_8447f03c27c9_3.verbs, e.measure v check_8447f03c27c9_3.subject = .yes) ∧
    review check_8447f03c27c9_3 {e with outcome := f} = ((review check_8447f03c27c9_3 e).1, f check_8447f03c27c9_3.subject) :=
  ⟨recorded_iff check_8447f03c27c9_3 e, outcome_independent check_8447f03c27c9_3 e f⟩
example : tests check_8447f03c27c9_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《赤峰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570cdf083894
原文节选
第四条（节选）　扬尘污染防治坚持中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，以改善大气环境质量为目标，坚持政府主导、部门监管、公众参与、防治结合、综合治理的原则。
制度和政策行动的记录与成效分核
-/
def check_ae57c8ed8677_4 : Rule :=
  ⟨"扬尘污染防治", ["坚持"], "中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，以改善大气环境质量为目标，坚持政府主导、部门监管、公众参与、防治结合、综合治理的原则"⟩
theorem rule_ae57c8ed8677_4 (e : Evidence) (f : String → Fact) :
    ((review check_ae57c8ed8677_4 e).1 = .recorded ↔
      check_ae57c8ed8677_4.verbs ≠ [] ∧ e.scope check_ae57c8ed8677_4.context = .yes ∧
      e.sameSubject check_ae57c8ed8677_4.subject = .yes ∧
      ∀ v ∈ check_ae57c8ed8677_4.verbs, e.measure v check_ae57c8ed8677_4.subject = .yes) ∧
    review check_ae57c8ed8677_4 {e with outcome := f} = ((review check_ae57c8ed8677_4 e).1, f check_ae57c8ed8677_4.subject) :=
  ⟨recorded_iff check_ae57c8ed8677_4 e, outcome_independent check_ae57c8ed8677_4 e f⟩
example : tests check_ae57c8ed8677_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《赤峰市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed97dec0e2686
原文节选
第三条（节选）　旅游市场管理工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，坚守生态保护红线，遵循政府主导、部门协同、行业自律、社会参与的原则，营造安全、有序、公平、诚信、文明的旅游市场环境。
制度和政策行动的记录与成效分核
-/
def check_d778c271d5ab_3 : Rule :=
  ⟨"旅游市场管理工作", ["坚持"], "中国共产党的领导，以铸牢中华民族共同体意识为主线，坚守生态保护红线，遵循政府主导、部门协同、行业自律、社会参与的原则，营造安全、有序、公平、诚信、文明的旅游市场环境"⟩
theorem rule_d778c271d5ab_3 (e : Evidence) (f : String → Fact) :
    ((review check_d778c271d5ab_3 e).1 = .recorded ↔
      check_d778c271d5ab_3.verbs ≠ [] ∧ e.scope check_d778c271d5ab_3.context = .yes ∧
      e.sameSubject check_d778c271d5ab_3.subject = .yes ∧
      ∀ v ∈ check_d778c271d5ab_3.verbs, e.measure v check_d778c271d5ab_3.subject = .yes) ∧
    review check_d778c271d5ab_3 {e with outcome := f} = ((review check_d778c271d5ab_3 e).1, f check_d778c271d5ab_3.subject) :=
  ⟨recorded_iff check_d778c271d5ab_3 e, outcome_independent check_d778c271d5ab_3 e f⟩
example : tests check_d778c271d5ab_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
