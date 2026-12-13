import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《邯郸市城市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
原文节选
第五条（节选）　积极发展以清洁热电联产为主导的供热方式，优先利用工业余热、废热资源，充分利用太阳能、生物质能等清洁和可再生能源作为供热能源。
地方行动与政策成效分开记录
-/
def check_f0c5a083d1f8_5 : Rule :=
  ⟨"积极", ["发展"], "以清洁热电联产为主导的供热方式，优先利用工业余热、废热资源，充分利用太阳能、生物质能等清洁和可再生能源作为供热能源"⟩
theorem rule_f0c5a083d1f8_5 (e : Evidence) (f : String → Fact) :
    ((review check_f0c5a083d1f8_5 e).1 = .recorded ↔
      check_f0c5a083d1f8_5.verbs ≠ [] ∧ e.scope check_f0c5a083d1f8_5.context = .yes ∧
      e.sameSubject check_f0c5a083d1f8_5.subject = .yes ∧
      ∀ v ∈ check_f0c5a083d1f8_5.verbs, e.measure v check_f0c5a083d1f8_5.subject = .yes) ∧
    review check_f0c5a083d1f8_5 {e with outcome := f} = ((review check_f0c5a083d1f8_5 e).1, f check_f0c5a083d1f8_5.subject) :=
  ⟨recorded_iff check_f0c5a083d1f8_5 e, outcome_independent check_f0c5a083d1f8_5 e f⟩
example : tests check_f0c5a083d1f8_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《邯郸市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
原文节选
第四十二条（节选）　健全城市更新多元投融资机制，引导金融机构积极探索贷款投放和担保新模式，创新信贷金融产品，优先保障符合条件的城市更新改造项目信贷资金需求。
地方行动与政策成效分开记录
-/
def check_6e7ba13f4f1d_42 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["健全"], "城市更新多元投融资机制，引导金融机构积极探索贷款投放和担保新模式，创新信贷金融产品，优先保障符合条件的城市更新改造项目信贷资金需求"⟩
theorem rule_6e7ba13f4f1d_42 (e : Evidence) (f : String → Fact) :
    ((review check_6e7ba13f4f1d_42 e).1 = .recorded ↔
      check_6e7ba13f4f1d_42.verbs ≠ [] ∧ e.scope check_6e7ba13f4f1d_42.context = .yes ∧
      e.sameSubject check_6e7ba13f4f1d_42.subject = .yes ∧
      ∀ v ∈ check_6e7ba13f4f1d_42.verbs, e.measure v check_6e7ba13f4f1d_42.subject = .yes) ∧
    review check_6e7ba13f4f1d_42 {e with outcome := f} = ((review check_6e7ba13f4f1d_42 e).1, f check_6e7ba13f4f1d_42.subject) :=
  ⟨recorded_iff check_6e7ba13f4f1d_42 e, outcome_independent check_6e7ba13f4f1d_42 e f⟩
example : tests check_6e7ba13f4f1d_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《邯郸市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128167cfc5733
原文节选
第九条（节选）　鼓励企业与职业院校进行多方面的合作。
地方行动与政策成效分开记录
-/
def check_68c7473b2872_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "企业与职业院校进行多方面的合作"⟩
theorem rule_68c7473b2872_9 (e : Evidence) (f : String → Fact) :
    ((review check_68c7473b2872_9 e).1 = .recorded ↔
      check_68c7473b2872_9.verbs ≠ [] ∧ e.scope check_68c7473b2872_9.context = .yes ∧
      e.sameSubject check_68c7473b2872_9.subject = .yes ∧
      ∀ v ∈ check_68c7473b2872_9.verbs, e.measure v check_68c7473b2872_9.subject = .yes) ∧
    review check_68c7473b2872_9 {e with outcome := f} = ((review check_68c7473b2872_9 e).1, f check_68c7473b2872_9.subject) :=
  ⟨recorded_iff check_68c7473b2872_9 e, outcome_independent check_68c7473b2872_9 e f⟩
example : tests check_68c7473b2872_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
