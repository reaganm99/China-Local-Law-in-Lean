import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《湖州市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de15ab09b0e61
原文节选
第三条（节选）　养犬管理实行严格规范、禁限结合，遵循养犬人自律、政府监管、基层组织参与、社会公众监督相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_cc49ff1c59b4_3 : Rule :=
  ⟨"养犬管理", ["实行"], "严格规范、禁限结合，遵循养犬人自律、政府监管、基层组织参与、社会公众监督相结合的原则"⟩
theorem rule_cc49ff1c59b4_3 (e : Evidence) (f : String → Fact) :
    ((review check_cc49ff1c59b4_3 e).1 = .recorded ↔
      check_cc49ff1c59b4_3.verbs ≠ [] ∧ e.scope check_cc49ff1c59b4_3.context = .yes ∧
      e.sameSubject check_cc49ff1c59b4_3.subject = .yes ∧
      ∀ v ∈ check_cc49ff1c59b4_3.verbs, e.measure v check_cc49ff1c59b4_3.subject = .yes) ∧
    review check_cc49ff1c59b4_3 {e with outcome := f} = ((review check_cc49ff1c59b4_3 e).1, f check_cc49ff1c59b4_3.subject) :=
  ⟨recorded_iff check_cc49ff1c59b4_3 e, outcome_independent check_cc49ff1c59b4_3 e f⟩
example : tests check_cc49ff1c59b4_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖州市法治乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8874bf788f
原文节选
第六条（节选）　村民委员会在乡镇人民政府、街道办事处的指导下，组织村民参与法治乡村建设，实施村民自治章程、村规民约，依法开展村务决策、村务公开、工程项目建设、矛盾纠纷调处等工作。
制度和政策行动的记录与成效分核
-/
def check_595fdbf562f6_6 : Rule :=
  ⟨"村民委员会在乡镇人民政府、街道办事处的指导下，组织村民参与法治乡村建设，实施村民自治章程、村规民约，依法", ["开展"], "村务决策、村务公开、工程项目建设、矛盾纠纷调处等工作"⟩
theorem rule_595fdbf562f6_6 (e : Evidence) (f : String → Fact) :
    ((review check_595fdbf562f6_6 e).1 = .recorded ↔
      check_595fdbf562f6_6.verbs ≠ [] ∧ e.scope check_595fdbf562f6_6.context = .yes ∧
      e.sameSubject check_595fdbf562f6_6.subject = .yes ∧
      ∀ v ∈ check_595fdbf562f6_6.verbs, e.measure v check_595fdbf562f6_6.subject = .yes) ∧
    review check_595fdbf562f6_6 {e with outcome := f} = ((review check_595fdbf562f6_6 e).1, f check_595fdbf562f6_6.subject) :=
  ⟨recorded_iff check_595fdbf562f6_6 e, outcome_independent check_595fdbf562f6_6 e f⟩
example : tests check_595fdbf562f6_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖州市湖笔保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea3d08156ea
原文节选
第三条（节选）　湖笔保护和发展工作坚持政府主导、市场运作、社会参与，规划引领、保护为主、创新发展的原则。
制度和政策行动的记录与成效分核
-/
def check_c360b4b296aa_3 : Rule :=
  ⟨"湖笔保护和发展工作", ["坚持"], "政府主导、市场运作、社会参与，规划引领、保护为主、创新发展的原则"⟩
theorem rule_c360b4b296aa_3 (e : Evidence) (f : String → Fact) :
    ((review check_c360b4b296aa_3 e).1 = .recorded ↔
      check_c360b4b296aa_3.verbs ≠ [] ∧ e.scope check_c360b4b296aa_3.context = .yes ∧
      e.sameSubject check_c360b4b296aa_3.subject = .yes ∧
      ∀ v ∈ check_c360b4b296aa_3.verbs, e.measure v check_c360b4b296aa_3.subject = .yes) ∧
    review check_c360b4b296aa_3 {e with outcome := f} = ((review check_c360b4b296aa_3 e).1, f check_c360b4b296aa_3.subject) :=
  ⟨recorded_iff check_c360b4b296aa_3 e, outcome_independent check_c360b4b296aa_3 e f⟩
example : tests check_c360b4b296aa_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a
原文节选
第三条（节选）　物业管理遵循党建引领、以人为本、权责统一，以及业主自治、专业服务、政府监管相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_4b20664d0edc_3 : Rule :=
  ⟨"物业管理", ["遵循"], "党建引领、以人为本、权责统一，以及业主自治、专业服务、政府监管相结合的原则"⟩
theorem rule_4b20664d0edc_3 (e : Evidence) (f : String → Fact) :
    ((review check_4b20664d0edc_3 e).1 = .recorded ↔
      check_4b20664d0edc_3.verbs ≠ [] ∧ e.scope check_4b20664d0edc_3.context = .yes ∧
      e.sameSubject check_4b20664d0edc_3.subject = .yes ∧
      ∀ v ∈ check_4b20664d0edc_3.verbs, e.measure v check_4b20664d0edc_3.subject = .yes) ∧
    review check_4b20664d0edc_3 {e with outcome := f} = ((review check_4b20664d0edc_3 e).1, f check_4b20664d0edc_3.subject) :=
  ⟨recorded_iff check_4b20664d0edc_3 e, outcome_independent check_4b20664d0edc_3 e f⟩
example : tests check_4b20664d0edc_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第十五条（节选）　本市坚持协同推进降碳、减污、扩绿、增长，积极稳妥推进碳达峰碳中和，实施碳排放总量和强度控制制度，建设绿色低碳创新综合改革试验区、国家可持续发展议程创新示范区，加快发展方式绿色低碳转型。
制度和政策行动的记录与成效分核
-/
def check_8e345b48dcf6_15 : Rule :=
  ⟨"本市", ["坚持"], "协同推进降碳、减污、扩绿、增长，积极稳妥推进碳达峰碳中和，实施碳排放总量和强度控制制度，建设绿色低碳创新综合改革试验区、国家可持续发展议程创新示范区，加快发展方式绿色低碳转型"⟩
theorem rule_8e345b48dcf6_15 (e : Evidence) (f : String → Fact) :
    ((review check_8e345b48dcf6_15 e).1 = .recorded ↔
      check_8e345b48dcf6_15.verbs ≠ [] ∧ e.scope check_8e345b48dcf6_15.context = .yes ∧
      e.sameSubject check_8e345b48dcf6_15.subject = .yes ∧
      ∀ v ∈ check_8e345b48dcf6_15.verbs, e.measure v check_8e345b48dcf6_15.subject = .yes) ∧
    review check_8e345b48dcf6_15 {e with outcome := f} = ((review check_8e345b48dcf6_15 e).1, f check_8e345b48dcf6_15.subject) :=
  ⟨recorded_iff check_8e345b48dcf6_15 e, outcome_independent check_8e345b48dcf6_15 e f⟩
example : tests check_8e345b48dcf6_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第五十一条（节选）　探索通过社会捐赠、企业发行生态债券等方式，拓宽生态保护补偿资金筹集渠道。
制度和政策行动的记录与成效分核
-/
def check_8e345b48dcf6_51 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["探索"], "通过社会捐赠、企业发行生态债券等方式，拓宽生态保护补偿资金筹集渠道"⟩
theorem rule_8e345b48dcf6_51 (e : Evidence) (f : String → Fact) :
    ((review check_8e345b48dcf6_51 e).1 = .recorded ↔
      check_8e345b48dcf6_51.verbs ≠ [] ∧ e.scope check_8e345b48dcf6_51.context = .yes ∧
      e.sameSubject check_8e345b48dcf6_51.subject = .yes ∧
      ∀ v ∈ check_8e345b48dcf6_51.verbs, e.measure v check_8e345b48dcf6_51.subject = .yes) ∧
    review check_8e345b48dcf6_51 {e with outcome := f} = ((review check_8e345b48dcf6_51 e).1, f check_8e345b48dcf6_51.subject) :=
  ⟨recorded_iff check_8e345b48dcf6_51 e, outcome_independent check_8e345b48dcf6_51 e f⟩
example : tests check_8e345b48dcf6_51 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
