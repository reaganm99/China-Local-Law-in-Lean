import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《乌海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009852c503a8
原文节选
第七条（节选）　本市行政区域内按照重点管理区和一般管理区实行分区域养犬管理。
制度和政策行动的记录与成效分核
-/
def check_5e5821c84c33_7 : Rule :=
  ⟨"本市行政区域内按照重点管理区和一般管理区", ["实行"], "分区域养犬管理"⟩
theorem rule_5e5821c84c33_7 (e : Evidence) (f : String → Fact) :
    ((review check_5e5821c84c33_7 e).1 = .recorded ↔
      check_5e5821c84c33_7.verbs ≠ [] ∧ e.scope check_5e5821c84c33_7.context = .yes ∧
      e.sameSubject check_5e5821c84c33_7.subject = .yes ∧
      ∀ v ∈ check_5e5821c84c33_7.verbs, e.measure v check_5e5821c84c33_7.subject = .yes) ∧
    review check_5e5821c84c33_7 {e with outcome := f} = ((review check_5e5821c84c33_7 e).1, f check_5e5821c84c33_7.subject) :=
  ⟨recorded_iff check_5e5821c84c33_7 e, outcome_independent check_5e5821c84c33_7 e f⟩
example : tests check_5e5821c84c33_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《乌海市工业用地土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b27d14ae2
原文节选
第三条（节选）　工业用地土壤污染防治坚持中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，坚持预防为主、保护优先、分类管理、风险管控、污染担责、公众参与的原则。
制度和政策行动的记录与成效分核
-/
def check_f521d3dd0251_3 : Rule :=
  ⟨"工业用地土壤污染防治", ["坚持"], "中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，坚持预防为主、保护优先、分类管理、风险管控、污染担责、公众参与的原则"⟩
theorem rule_f521d3dd0251_3 (e : Evidence) (f : String → Fact) :
    ((review check_f521d3dd0251_3 e).1 = .recorded ↔
      check_f521d3dd0251_3.verbs ≠ [] ∧ e.scope check_f521d3dd0251_3.context = .yes ∧
      e.sameSubject check_f521d3dd0251_3.subject = .yes ∧
      ∀ v ∈ check_f521d3dd0251_3.verbs, e.measure v check_f521d3dd0251_3.subject = .yes) ∧
    review check_f521d3dd0251_3 {e with outcome := f} = ((review check_f521d3dd0251_3 e).1, f check_f521d3dd0251_3.subject) :=
  ⟨recorded_iff check_f521d3dd0251_3 e, outcome_independent check_f521d3dd0251_3 e f⟩
example : tests check_f521d3dd0251_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《乌海市矿区环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b84ae4ae7
原文节选
第三条（节选）　矿区环境综合治理坚持中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则，构建政府主导、部门协作、企业治理、分类指导工作体系。
制度和政策行动的记录与成效分核
-/
def check_57ba10c74ad3_3 : Rule :=
  ⟨"矿区环境综合治理", ["坚持"], "中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则，构建政府主导、部门协作、企业治理、分类指导工作体系"⟩
theorem rule_57ba10c74ad3_3 (e : Evidence) (f : String → Fact) :
    ((review check_57ba10c74ad3_3 e).1 = .recorded ↔
      check_57ba10c74ad3_3.verbs ≠ [] ∧ e.scope check_57ba10c74ad3_3.context = .yes ∧
      e.sameSubject check_57ba10c74ad3_3.subject = .yes ∧
      ∀ v ∈ check_57ba10c74ad3_3.verbs, e.measure v check_57ba10c74ad3_3.subject = .yes) ∧
    review check_57ba10c74ad3_3 {e with outcome := f} = ((review check_57ba10c74ad3_3 e).1, f check_57ba10c74ad3_3.subject) :=
  ⟨recorded_iff check_57ba10c74ad3_3 e, outcome_independent check_57ba10c74ad3_3 e f⟩
example : tests check_57ba10c74ad3_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《乌海市矿区环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b84ae4ae7
原文节选
第四条（节选）　矿区环境综合治理与国民经济和社会发展规划、国土空间规划、生态环境保护规划、矿产资源规划、地质灾害防治规划、乌海矿区总体规划等相衔接，以生态优先、绿色发展为导向，加快矿区生态环境修复和综合治理。
制度和政策行动的记录与成效分核
-/
def check_57ba10c74ad3_4 : Rule :=
  ⟨"矿区环境综合治理与国民经济和社会发展规划、国土空间规划、生态环境保护规划、矿产资源规划、地质灾害防治规划、乌海矿区总体规划等相衔接，以生态优先、绿色发展为导向，", ["加快"], "矿区生态环境修复和综合治理"⟩
theorem rule_57ba10c74ad3_4 (e : Evidence) (f : String → Fact) :
    ((review check_57ba10c74ad3_4 e).1 = .recorded ↔
      check_57ba10c74ad3_4.verbs ≠ [] ∧ e.scope check_57ba10c74ad3_4.context = .yes ∧
      e.sameSubject check_57ba10c74ad3_4.subject = .yes ∧
      ∀ v ∈ check_57ba10c74ad3_4.verbs, e.measure v check_57ba10c74ad3_4.subject = .yes) ∧
    review check_57ba10c74ad3_4 {e with outcome := f} = ((review check_57ba10c74ad3_4 e).1, f check_57ba10c74ad3_4.subject) :=
  ⟨recorded_iff check_57ba10c74ad3_4 e, outcome_independent check_57ba10c74ad3_4 e f⟩
example : tests check_57ba10c74ad3_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
