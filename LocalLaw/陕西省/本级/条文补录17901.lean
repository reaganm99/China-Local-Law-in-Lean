import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第三十三条（节选）　在自贸试验区探索建立期货交易市场，开展农产品、能源产品期货交易。
制度和政策行动的记录与成效分核
-/
def check_614625c854e5_33 : Rule :=
  ⟨"在自贸试验区", ["探索"], "建立期货交易市场，开展农产品、能源产品期货交易"⟩
theorem rule_614625c854e5_33 (e : Evidence) (f : String → Fact) :
    ((review check_614625c854e5_33 e).1 = .recorded ↔
      check_614625c854e5_33.verbs ≠ [] ∧ e.scope check_614625c854e5_33.context = .yes ∧
      e.sameSubject check_614625c854e5_33.subject = .yes ∧
      ∀ v ∈ check_614625c854e5_33.verbs, e.measure v check_614625c854e5_33.subject = .yes) ∧
    review check_614625c854e5_33 {e with outcome := f} = ((review check_614625c854e5_33 e).1, f check_614625c854e5_33.subject) :=
  ⟨recorded_iff check_614625c854e5_33 e, outcome_independent check_614625c854e5_33 e f⟩
example : tests check_614625c854e5_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第四十七条（节选）　建立留学生创业孵化基地，鼓励留学生在自贸试验区内创新创业。
制度和政策行动的记录与成效分核
-/
def check_614625c854e5_47 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "留学生创业孵化基地，鼓励留学生在自贸试验区内创新创业"⟩
theorem rule_614625c854e5_47 (e : Evidence) (f : String → Fact) :
    ((review check_614625c854e5_47 e).1 = .recorded ↔
      check_614625c854e5_47.verbs ≠ [] ∧ e.scope check_614625c854e5_47.context = .yes ∧
      e.sameSubject check_614625c854e5_47.subject = .yes ∧
      ∀ v ∈ check_614625c854e5_47.verbs, e.measure v check_614625c854e5_47.subject = .yes) ∧
    review check_614625c854e5_47 {e with outcome := f} = ((review check_614625c854e5_47 e).1, f check_614625c854e5_47.subject) :=
  ⟨recorded_iff check_614625c854e5_47 e, outcome_independent check_614625c854e5_47 e f⟩
example : tests check_614625c854e5_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd50953f60966
原文节选
第六条（节选）　用户、消费者以及用户、消费者组织和新闻媒介，对产品质量实行社会监督。
制度和政策行动的记录与成效分核
-/
def check_e3da6f85d14c_6 : Rule :=
  ⟨"用户、消费者以及用户、消费者组织和新闻媒介，对产品质量", ["实行"], "社会监督"⟩
theorem rule_e3da6f85d14c_6 (e : Evidence) (f : String → Fact) :
    ((review check_e3da6f85d14c_6 e).1 = .recorded ↔
      check_e3da6f85d14c_6.verbs ≠ [] ∧ e.scope check_e3da6f85d14c_6.context = .yes ∧
      e.sameSubject check_e3da6f85d14c_6.subject = .yes ∧
      ∀ v ∈ check_e3da6f85d14c_6.verbs, e.measure v check_e3da6f85d14c_6.subject = .yes) ∧
    review check_e3da6f85d14c_6 {e with outcome := f} = ((review check_e3da6f85d14c_6 e).1, f check_e3da6f85d14c_6.subject) :=
  ⟨recorded_iff check_e3da6f85d14c_6 e, outcome_independent check_e3da6f85d14c_6 e f⟩
example : tests check_e3da6f85d14c_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第四条（节选）　常务委员会议事实行民主集中制原则，充分发扬民主，集体行使职权。
制度和政策行动的记录与成效分核
-/
def check_52d9ef2a5f71_4 : Rule :=
  ⟨"常务委员会议事", ["实行"], "民主集中制原则，充分发扬民主，集体行使职权"⟩
theorem rule_52d9ef2a5f71_4 (e : Evidence) (f : String → Fact) :
    ((review check_52d9ef2a5f71_4 e).1 = .recorded ↔
      check_52d9ef2a5f71_4.verbs ≠ [] ∧ e.scope check_52d9ef2a5f71_4.context = .yes ∧
      e.sameSubject check_52d9ef2a5f71_4.subject = .yes ∧
      ∀ v ∈ check_52d9ef2a5f71_4.verbs, e.measure v check_52d9ef2a5f71_4.subject = .yes) ∧
    review check_52d9ef2a5f71_4 {e with outcome := f} = ((review check_52d9ef2a5f71_4 e).1, f check_52d9ef2a5f71_4.subject) :=
  ⟨recorded_iff check_52d9ef2a5f71_4 e, outcome_independent check_52d9ef2a5f71_4 e f⟩
example : tests check_52d9ef2a5f71_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第一条（节选）　根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和有关法律法规，结合省人民代表大会的实践经验，制定本规则。
制度和政策行动的记录与成效分核
-/
def check_39dd36ea59f5_1 : Rule :=
  ⟨"根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和有关法律法规，结合省人民代表大会的实践经验，", ["制定"], "本规则"⟩
theorem rule_39dd36ea59f5_1 (e : Evidence) (f : String → Fact) :
    ((review check_39dd36ea59f5_1 e).1 = .recorded ↔
      check_39dd36ea59f5_1.verbs ≠ [] ∧ e.scope check_39dd36ea59f5_1.context = .yes ∧
      e.sameSubject check_39dd36ea59f5_1.subject = .yes ∧
      ∀ v ∈ check_39dd36ea59f5_1.verbs, e.measure v check_39dd36ea59f5_1.subject = .yes) ∧
    review check_39dd36ea59f5_1 {e with outcome := f} = ((review check_39dd36ea59f5_1 e).1, f check_39dd36ea59f5_1.subject) :=
  ⟨recorded_iff check_39dd36ea59f5_1 e, outcome_independent check_39dd36ea59f5_1 e f⟩
example : tests check_39dd36ea59f5_1 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第二条（节选）　省人民代表大会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持和完善人民代表大会制度，实行民主集中制原则，充分发扬民主，集体行使职权，履行宪法和法律赋予的职责，体现人民意志，维护人民利益，接受人民监督。
制度和政策行动的记录与成效分核
-/
def check_39dd36ea59f5_2 : Rule :=
  ⟨"省人民代表大会", ["坚持"], "中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持和完善人民代表大会制度，实行民主集中制原则，充分发扬民主，集体行使职权，履行宪法和法律赋予的职责，体现人民意志，维护人民利益，接受人民监督"⟩
theorem rule_39dd36ea59f5_2 (e : Evidence) (f : String → Fact) :
    ((review check_39dd36ea59f5_2 e).1 = .recorded ↔
      check_39dd36ea59f5_2.verbs ≠ [] ∧ e.scope check_39dd36ea59f5_2.context = .yes ∧
      e.sameSubject check_39dd36ea59f5_2.subject = .yes ∧
      ∀ v ∈ check_39dd36ea59f5_2.verbs, e.measure v check_39dd36ea59f5_2.subject = .yes) ∧
    review check_39dd36ea59f5_2 {e with outcome := f} = ((review check_39dd36ea59f5_2 e).1, f check_39dd36ea59f5_2.subject) :=
  ⟨recorded_iff check_39dd36ea59f5_2 e, outcome_independent check_39dd36ea59f5_2 e f⟩
example : tests check_39dd36ea59f5_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9f929e0cf9
原文节选
第三十八条（节选）　本省对五千年以上的古树名木实行特殊保护。
制度和政策行动的记录与成效分核
-/
def check_b81869629ec6_38 : Rule :=
  ⟨"本省对五千年以上的古树名木", ["实行"], "特殊保护"⟩
theorem rule_b81869629ec6_38 (e : Evidence) (f : String → Fact) :
    ((review check_b81869629ec6_38 e).1 = .recorded ↔
      check_b81869629ec6_38.verbs ≠ [] ∧ e.scope check_b81869629ec6_38.context = .yes ∧
      e.sameSubject check_b81869629ec6_38.subject = .yes ∧
      ∀ v ∈ check_b81869629ec6_38.verbs, e.measure v check_b81869629ec6_38.subject = .yes) ∧
    review check_b81869629ec6_38 {e with outcome := f} = ((review check_b81869629ec6_38 e).1, f check_b81869629ec6_38.subject) :=
  ⟨recorded_iff check_b81869629ec6_38 e, outcome_independent check_b81869629ec6_38 e f⟩
example : tests check_b81869629ec6_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文节选
第五条（节选）　城市市政公用设施实行统一规划，配套建设、协调发展和建设、养护、管理并重的原则。
制度和政策行动的记录与成效分核
-/
def check_791e915abcf8_5 : Rule :=
  ⟨"城市市政公用设施", ["实行"], "统一规划，配套建设、协调发展和建设、养护、管理并重的原则"⟩
theorem rule_791e915abcf8_5 (e : Evidence) (f : String → Fact) :
    ((review check_791e915abcf8_5 e).1 = .recorded ↔
      check_791e915abcf8_5.verbs ≠ [] ∧ e.scope check_791e915abcf8_5.context = .yes ∧
      e.sameSubject check_791e915abcf8_5.subject = .yes ∧
      ∀ v ∈ check_791e915abcf8_5.verbs, e.measure v check_791e915abcf8_5.subject = .yes) ∧
    review check_791e915abcf8_5 {e with outcome := f} = ((review check_791e915abcf8_5 e).1, f check_791e915abcf8_5.subject) :=
  ⟨recorded_iff check_791e915abcf8_5 e, outcome_independent check_791e915abcf8_5 e f⟩
example : tests check_791e915abcf8_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500e50dd0c04
原文节选
第三条（节选）　城市管理综合执法遵循以人为本、依法治理、科学管理、权责一致、协调创新的原则,坚持规范、公正、文明执法。
制度和政策行动的记录与成效分核
-/
def check_472d861e4bd9_3 : Rule :=
  ⟨"城市管理综合执法", ["遵循"], "以人为本、依法治理、科学管理、权责一致、协调创新的原则,坚持规范、公正、文明执法"⟩
theorem rule_472d861e4bd9_3 (e : Evidence) (f : String → Fact) :
    ((review check_472d861e4bd9_3 e).1 = .recorded ↔
      check_472d861e4bd9_3.verbs ≠ [] ∧ e.scope check_472d861e4bd9_3.context = .yes ∧
      e.sameSubject check_472d861e4bd9_3.subject = .yes ∧
      ∀ v ∈ check_472d861e4bd9_3.verbs, e.measure v check_472d861e4bd9_3.subject = .yes) ∧
    review check_472d861e4bd9_3 {e with outcome := f} = ((review check_472d861e4bd9_3 e).1, f check_472d861e4bd9_3.subject) :=
  ⟨recorded_iff check_472d861e4bd9_3 e, outcome_independent check_472d861e4bd9_3 e f⟩
example : tests check_472d861e4bd9_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第五条（节选）　建立企业职工基本养老保险基金制度。
制度和政策行动的记录与成效分核
-/
def check_2445d4f8a228_5 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "企业职工基本养老保险基金制度"⟩
theorem rule_2445d4f8a228_5 (e : Evidence) (f : String → Fact) :
    ((review check_2445d4f8a228_5 e).1 = .recorded ↔
      check_2445d4f8a228_5.verbs ≠ [] ∧ e.scope check_2445d4f8a228_5.context = .yes ∧
      e.sameSubject check_2445d4f8a228_5.subject = .yes ∧
      ∀ v ∈ check_2445d4f8a228_5.verbs, e.measure v check_2445d4f8a228_5.subject = .yes) ∧
    review check_2445d4f8a228_5 {e with outcome := f} = ((review check_2445d4f8a228_5 e).1, f check_2445d4f8a228_5.subject) :=
  ⟨recorded_iff check_2445d4f8a228_5 e, outcome_independent check_2445d4f8a228_5 e f⟩
example : tests check_2445d4f8a228_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第五十一条（节选）　实行企业化管理的事业单位，其职工基本养老保险参照执行本条例。
制度和政策行动的记录与成效分核
-/
def check_2445d4f8a228_51 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "企业化管理的事业单位，其职工基本养老保险参照执行本条例"⟩
theorem rule_2445d4f8a228_51 (e : Evidence) (f : String → Fact) :
    ((review check_2445d4f8a228_51 e).1 = .recorded ↔
      check_2445d4f8a228_51.verbs ≠ [] ∧ e.scope check_2445d4f8a228_51.context = .yes ∧
      e.sameSubject check_2445d4f8a228_51.subject = .yes ∧
      ∀ v ∈ check_2445d4f8a228_51.verbs, e.measure v check_2445d4f8a228_51.subject = .yes) ∧
    review check_2445d4f8a228_51 {e with outcome := f} = ((review check_2445d4f8a228_51 e).1, f check_2445d4f8a228_51.subject) :=
  ⟨recorded_iff check_2445d4f8a228_51 e, outcome_independent check_2445d4f8a228_51 e f⟩
example : tests check_2445d4f8a228_51 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f0c559eb126b
原文节选
第四条（节选）　奖励和保护见义勇为人员坚持公开、公平、公正，实行政府主导与社会参与相结合、精神鼓励与物质奖励相结合、抚恤优待与社会保障相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_4ca281ff9f8d_4 : Rule :=
  ⟨"奖励和保护见义勇为人员", ["坚持"], "公开、公平、公正，实行政府主导与社会参与相结合、精神鼓励与物质奖励相结合、抚恤优待与社会保障相结合的原则"⟩
theorem rule_4ca281ff9f8d_4 (e : Evidence) (f : String → Fact) :
    ((review check_4ca281ff9f8d_4 e).1 = .recorded ↔
      check_4ca281ff9f8d_4.verbs ≠ [] ∧ e.scope check_4ca281ff9f8d_4.context = .yes ∧
      e.sameSubject check_4ca281ff9f8d_4.subject = .yes ∧
      ∀ v ∈ check_4ca281ff9f8d_4.verbs, e.measure v check_4ca281ff9f8d_4.subject = .yes) ∧
    review check_4ca281ff9f8d_4 {e with outcome := f} = ((review check_4ca281ff9f8d_4 e).1, f check_4ca281ff9f8d_4.subject) :=
  ⟨recorded_iff check_4ca281ff9f8d_4 e, outcome_independent check_4ca281ff9f8d_4 e f⟩
example : tests check_4ca281ff9f8d_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d12407c89
原文节选
第九条（节选）　宗教团体依照各自的章程组织宗教活动，办理教务，进行宗教文化学术研究和交流，开展宗教方面的对外友好交往，对宗教教职人员和信教公民进行爱国主义、社会主义教育和法制教育。
制度和政策行动的记录与成效分核
-/
def check_c35710361adb_9 : Rule :=
  ⟨"宗教团体依照各自的章程组织宗教活动，办理教务，进行宗教文化学术研究和交流，", ["开展"], "宗教方面的对外友好交往，对宗教教职人员和信教公民进行爱国主义、社会主义教育和法制教育"⟩
theorem rule_c35710361adb_9 (e : Evidence) (f : String → Fact) :
    ((review check_c35710361adb_9 e).1 = .recorded ↔
      check_c35710361adb_9.verbs ≠ [] ∧ e.scope check_c35710361adb_9.context = .yes ∧
      e.sameSubject check_c35710361adb_9.subject = .yes ∧
      ∀ v ∈ check_c35710361adb_9.verbs, e.measure v check_c35710361adb_9.subject = .yes) ∧
    review check_c35710361adb_9 {e with outcome := f} = ((review check_c35710361adb_9 e).1, f check_c35710361adb_9.subject) :=
  ⟨recorded_iff check_c35710361adb_9 e, outcome_independent check_c35710361adb_9 e f⟩
example : tests check_c35710361adb_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128346dd57480
原文节选
第二十五条（节选）　代表根据统一安排，围绕经济社会发展和关系人民群众切身利益、社会普遍关注的重大问题，开展专题调研。
制度和政策行动的记录与成效分核
-/
def check_b2b4f1052571_25 : Rule :=
  ⟨"代表根据统一安排，围绕经济社会发展和关系人民群众切身利益、社会普遍关注的重大问题，", ["开展"], "专题调研"⟩
theorem rule_b2b4f1052571_25 (e : Evidence) (f : String → Fact) :
    ((review check_b2b4f1052571_25 e).1 = .recorded ↔
      check_b2b4f1052571_25.verbs ≠ [] ∧ e.scope check_b2b4f1052571_25.context = .yes ∧
      e.sameSubject check_b2b4f1052571_25.subject = .yes ∧
      ∀ v ∈ check_b2b4f1052571_25.verbs, e.measure v check_b2b4f1052571_25.subject = .yes) ∧
    review check_b2b4f1052571_25 {e with outcome := f} = ((review check_b2b4f1052571_25 e).1, f check_b2b4f1052571_25.subject) :=
  ⟨recorded_iff check_b2b4f1052571_25 e, outcome_independent check_b2b4f1052571_25 e f⟩
example : tests check_b2b4f1052571_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文节选
第四十一条（节选）　鼓励农业科技人员和大中专毕业生到农民专业合作社就业创业，依照相关规定，同等条件下享受优先评定职称、基层就业等优惠政策。
制度和政策行动的记录与成效分核
-/
def check_b9076149f48b_41 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "农业科技人员和大中专毕业生到农民专业合作社就业创业，依照相关规定，同等条件下享受优先评定职称、基层就业等优惠政策"⟩
theorem rule_b9076149f48b_41 (e : Evidence) (f : String → Fact) :
    ((review check_b9076149f48b_41 e).1 = .recorded ↔
      check_b9076149f48b_41.verbs ≠ [] ∧ e.scope check_b9076149f48b_41.context = .yes ∧
      e.sameSubject check_b9076149f48b_41.subject = .yes ∧
      ∀ v ∈ check_b9076149f48b_41.verbs, e.measure v check_b9076149f48b_41.subject = .yes) ∧
    review check_b9076149f48b_41 {e with outcome := f} = ((review check_b9076149f48b_41 e).1, f check_b9076149f48b_41.subject) :=
  ⟨recorded_iff check_b9076149f48b_41 e, outcome_independent check_b9076149f48b_41 e f⟩
example : tests check_b9076149f48b_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文节选
第五十六条（节选）　在符合国家和本省宅基地管理、国土空间规划、土地用途管制、市场监督管理、传统村落保护等法律、法规和尊重农村村民意愿前提下，支持农村集体经济组织及其成员采取自营和出租等方式盘活利用农村闲置宅基地和闲置住宅。
制度和政策行动的记录与成效分核
-/
def check_1882bff3fd14_56 : Rule :=
  ⟨"在符合国家和本省宅基地管理、国土空间规划、土地用途管制、市场监督管理、传统村落保护等法律、法规和尊重农村村民意愿前提下，", ["支持"], "农村集体经济组织及其成员采取自营和出租等方式盘活利用农村闲置宅基地和闲置住宅"⟩
theorem rule_1882bff3fd14_56 (e : Evidence) (f : String → Fact) :
    ((review check_1882bff3fd14_56 e).1 = .recorded ↔
      check_1882bff3fd14_56.verbs ≠ [] ∧ e.scope check_1882bff3fd14_56.context = .yes ∧
      e.sameSubject check_1882bff3fd14_56.subject = .yes ∧
      ∀ v ∈ check_1882bff3fd14_56.verbs, e.measure v check_1882bff3fd14_56.subject = .yes) ∧
    review check_1882bff3fd14_56 {e with outcome := f} = ((review check_1882bff3fd14_56 e).1, f check_1882bff3fd14_56.subject) :=
  ⟨recorded_iff check_1882bff3fd14_56 e, outcome_independent check_1882bff3fd14_56 e f⟩
example : tests check_1882bff3fd14_56 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd2238d66f74
原文节选
第三条（节选）　坚持男女平等基本国策。
制度和政策行动的记录与成效分核
-/
def check_14f4b20b85f3_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["坚持"], "男女平等基本国策"⟩
theorem rule_14f4b20b85f3_3 (e : Evidence) (f : String → Fact) :
    ((review check_14f4b20b85f3_3 e).1 = .recorded ↔
      check_14f4b20b85f3_3.verbs ≠ [] ∧ e.scope check_14f4b20b85f3_3.context = .yes ∧
      e.sameSubject check_14f4b20b85f3_3.subject = .yes ∧
      ∀ v ∈ check_14f4b20b85f3_3.verbs, e.measure v check_14f4b20b85f3_3.subject = .yes) ∧
    review check_14f4b20b85f3_3 {e with outcome := f} = ((review check_14f4b20b85f3_3 e).1, f check_14f4b20b85f3_3.subject) :=
  ⟨recorded_iff check_14f4b20b85f3_3 e, outcome_independent check_14f4b20b85f3_3 e f⟩
example : tests check_14f4b20b85f3_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a342a2b7d5136
原文节选
第二十六条（节选）　县级以上人民政府设立母婴保健医学技术鉴定委员会，其成员由卫生健康主管部门提名，报同级人民政府聘任。
制度和政策行动的记录与成效分核
-/
def check_9bcc500c60e1_26 : Rule :=
  ⟨"县级以上人民政府", ["设立"], "母婴保健医学技术鉴定委员会，其成员由卫生健康主管部门提名，报同级人民政府聘任"⟩
theorem rule_9bcc500c60e1_26 (e : Evidence) (f : String → Fact) :
    ((review check_9bcc500c60e1_26 e).1 = .recorded ↔
      check_9bcc500c60e1_26.verbs ≠ [] ∧ e.scope check_9bcc500c60e1_26.context = .yes ∧
      e.sameSubject check_9bcc500c60e1_26.subject = .yes ∧
      ∀ v ∈ check_9bcc500c60e1_26.verbs, e.measure v check_9bcc500c60e1_26.subject = .yes) ∧
    review check_9bcc500c60e1_26 {e with outcome := f} = ((review check_9bcc500c60e1_26 e).1, f check_9bcc500c60e1_26.subject) :=
  ⟨recorded_iff check_9bcc500c60e1_26 e, outcome_independent check_9bcc500c60e1_26 e f⟩
example : tests check_9bcc500c60e1_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a342a2b7d5136
原文节选
第二十七条（节选）　母婴保健医学技术鉴定实行县级、设区的市级、省级三级鉴定制度。
制度和政策行动的记录与成效分核
-/
def check_9bcc500c60e1_27 : Rule :=
  ⟨"母婴保健医学技术鉴定", ["实行"], "县级、设区的市级、省级三级鉴定制度"⟩
theorem rule_9bcc500c60e1_27 (e : Evidence) (f : String → Fact) :
    ((review check_9bcc500c60e1_27 e).1 = .recorded ↔
      check_9bcc500c60e1_27.verbs ≠ [] ∧ e.scope check_9bcc500c60e1_27.context = .yes ∧
      e.sameSubject check_9bcc500c60e1_27.subject = .yes ∧
      ∀ v ∈ check_9bcc500c60e1_27.verbs, e.measure v check_9bcc500c60e1_27.subject = .yes) ∧
    review check_9bcc500c60e1_27 {e with outcome := f} = ((review check_9bcc500c60e1_27 e).1, f check_9bcc500c60e1_27.subject) :=
  ⟨recorded_iff check_9bcc500c60e1_27 e, outcome_independent check_9bcc500c60e1_27 e f⟩
example : tests check_9bcc500c60e1_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee0a3294716e2
原文节选
第三十一条（节选）　水工程供水价格采取统一政策、分级管理方式，实行政府指导价或者政府定价。
制度和政策行动的记录与成效分核
-/
def check_c8ac1cd755d4_31 : Rule :=
  ⟨"水工程供水价格采取统一政策、分级管理方式，", ["实行"], "政府指导价或者政府定价"⟩
theorem rule_c8ac1cd755d4_31 (e : Evidence) (f : String → Fact) :
    ((review check_c8ac1cd755d4_31 e).1 = .recorded ↔
      check_c8ac1cd755d4_31.verbs ≠ [] ∧ e.scope check_c8ac1cd755d4_31.context = .yes ∧
      e.sameSubject check_c8ac1cd755d4_31.subject = .yes ∧
      ∀ v ∈ check_c8ac1cd755d4_31.verbs, e.measure v check_c8ac1cd755d4_31.subject = .yes) ∧
    review check_c8ac1cd755d4_31 {e with outcome := f} = ((review check_c8ac1cd755d4_31 e).1, f check_c8ac1cd755d4_31.subject) :=
  ⟨recorded_iff check_c8ac1cd755d4_31 e, outcome_independent check_c8ac1cd755d4_31 e f⟩
example : tests check_c8ac1cd755d4_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860af93dc438a0
原文节选
第三十一条（节选）　戒毒工作采取自愿戒毒、社区戒毒、强制隔离戒毒、社区康复等多种措施，建立戒毒治疗、心理矫治、康复指导、救助服务兼备的工作体系。
制度和政策行动的记录与成效分核
-/
def check_22c99d627fbe_31 : Rule :=
  ⟨"戒毒工作采取自愿戒毒、社区戒毒、强制隔离戒毒、社区康复等多种措施，", ["建立"], "戒毒治疗、心理矫治、康复指导、救助服务兼备的工作体系"⟩
theorem rule_22c99d627fbe_31 (e : Evidence) (f : String → Fact) :
    ((review check_22c99d627fbe_31 e).1 = .recorded ↔
      check_22c99d627fbe_31.verbs ≠ [] ∧ e.scope check_22c99d627fbe_31.context = .yes ∧
      e.sameSubject check_22c99d627fbe_31.subject = .yes ∧
      ∀ v ∈ check_22c99d627fbe_31.verbs, e.measure v check_22c99d627fbe_31.subject = .yes) ∧
    review check_22c99d627fbe_31 {e with outcome := f} = ((review check_22c99d627fbe_31 e).1, f check_22c99d627fbe_31.subject) :=
  ⟨recorded_iff check_22c99d627fbe_31 e, outcome_independent check_22c99d627fbe_31 e f⟩
example : tests check_22c99d627fbe_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a130f85a25b4
原文节选
第三条（节选）　本省建立健全适应经济社会发展需要，产教深度融合，职业学校教育和职业培训并重，职业教育与普通教育协调发展、相互融通，不同层次职业教育有效贯通，服务全民终身学习的现代职业教育体系。
制度和政策行动的记录与成效分核
-/
def check_732fcf0854bd_3 : Rule :=
  ⟨"本省", ["建立健全"], "适应经济社会发展需要，产教深度融合，职业学校教育和职业培训并重，职业教育与普通教育协调发展、相互融通，不同层次职业教育有效贯通，服务全民终身学习的现代职业教育体系"⟩
theorem rule_732fcf0854bd_3 (e : Evidence) (f : String → Fact) :
    ((review check_732fcf0854bd_3 e).1 = .recorded ↔
      check_732fcf0854bd_3.verbs ≠ [] ∧ e.scope check_732fcf0854bd_3.context = .yes ∧
      e.sameSubject check_732fcf0854bd_3.subject = .yes ∧
      ∀ v ∈ check_732fcf0854bd_3.verbs, e.measure v check_732fcf0854bd_3.subject = .yes) ∧
    review check_732fcf0854bd_3 {e with outcome := f} = ((review check_732fcf0854bd_3 e).1, f check_732fcf0854bd_3.subject) :=
  ⟨recorded_iff check_732fcf0854bd_3 e, outcome_independent check_732fcf0854bd_3 e f⟩
example : tests check_732fcf0854bd_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文节选
第二十八条（节选）　在中国（陕西）自由贸易试验区内，鼓励具备条件的律师事务所探索建立公司化管理模式，提高管理效率和服务质量。
制度和政策行动的记录与成效分核
-/
def check_90dd1051502b_28 : Rule :=
  ⟨"在中国（陕西）自由贸易试验区内，", ["鼓励"], "具备条件的律师事务所探索建立公司化管理模式，提高管理效率和服务质量"⟩
theorem rule_90dd1051502b_28 (e : Evidence) (f : String → Fact) :
    ((review check_90dd1051502b_28 e).1 = .recorded ↔
      check_90dd1051502b_28.verbs ≠ [] ∧ e.scope check_90dd1051502b_28.context = .yes ∧
      e.sameSubject check_90dd1051502b_28.subject = .yes ∧
      ∀ v ∈ check_90dd1051502b_28.verbs, e.measure v check_90dd1051502b_28.subject = .yes) ∧
    review check_90dd1051502b_28 {e with outcome := f} = ((review check_90dd1051502b_28 e).1, f check_90dd1051502b_28.subject) :=
  ⟨recorded_iff check_90dd1051502b_28 e, outcome_independent check_90dd1051502b_28 e f⟩
example : tests check_90dd1051502b_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文节选
第二十九条（节选）　鼓励律师事务所在中国（陕西）自由贸易试验区内设立分所，支持西安“一带一路”国际商事法律服务示范区建设。
制度和政策行动的记录与成效分核
-/
def check_90dd1051502b_29 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "律师事务所在中国（陕西）自由贸易试验区内设立分所，支持西安“一带一路”国际商事法律服务示范区建设"⟩
theorem rule_90dd1051502b_29 (e : Evidence) (f : String → Fact) :
    ((review check_90dd1051502b_29 e).1 = .recorded ↔
      check_90dd1051502b_29.verbs ≠ [] ∧ e.scope check_90dd1051502b_29.context = .yes ∧
      e.sameSubject check_90dd1051502b_29.subject = .yes ∧
      ∀ v ∈ check_90dd1051502b_29.verbs, e.measure v check_90dd1051502b_29.subject = .yes) ∧
    review check_90dd1051502b_29 {e with outcome := f} = ((review check_90dd1051502b_29 e).1, f check_90dd1051502b_29.subject) :=
  ⟨recorded_iff check_90dd1051502b_29 e, outcome_independent check_90dd1051502b_29 e f⟩
example : tests check_90dd1051502b_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第三条（节选）　发展循环经济坚持减量化、再利用、资源化，遵循减量化优先的原则，最大化地减少资源消耗和废物产生、提高废物再利用和资源化水平。
制度和政策行动的记录与成效分核
-/
def check_3d8e0b707c23_3 : Rule :=
  ⟨"发展循环经济", ["坚持"], "减量化、再利用、资源化，遵循减量化优先的原则，最大化地减少资源消耗和废物产生、提高废物再利用和资源化水平"⟩
theorem rule_3d8e0b707c23_3 (e : Evidence) (f : String → Fact) :
    ((review check_3d8e0b707c23_3 e).1 = .recorded ↔
      check_3d8e0b707c23_3.verbs ≠ [] ∧ e.scope check_3d8e0b707c23_3.context = .yes ∧
      e.sameSubject check_3d8e0b707c23_3.subject = .yes ∧
      ∀ v ∈ check_3d8e0b707c23_3.verbs, e.measure v check_3d8e0b707c23_3.subject = .yes) ∧
    review check_3d8e0b707c23_3 {e with outcome := f} = ((review check_3d8e0b707c23_3 e).1, f check_3d8e0b707c23_3.subject) :=
  ⟨recorded_iff check_3d8e0b707c23_3 e, outcome_independent check_3d8e0b707c23_3 e f⟩
example : tests check_3d8e0b707c23_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd1ac64b6f08
原文节选
第四条（节选）　民生实事项目人大代表票决制工作，坚持中国共产党的领导，坚持全过程人民民主，坚持依法办事。
制度和政策行动的记录与成效分核
-/
def check_5eb254539494_4 : Rule :=
  ⟨"民生实事项目人大代表票决制工作，", ["坚持"], "中国共产党的领导，坚持全过程人民民主，坚持依法办事"⟩
theorem rule_5eb254539494_4 (e : Evidence) (f : String → Fact) :
    ((review check_5eb254539494_4 e).1 = .recorded ↔
      check_5eb254539494_4.verbs ≠ [] ∧ e.scope check_5eb254539494_4.context = .yes ∧
      e.sameSubject check_5eb254539494_4.subject = .yes ∧
      ∀ v ∈ check_5eb254539494_4.verbs, e.measure v check_5eb254539494_4.subject = .yes) ∧
    review check_5eb254539494_4 {e with outcome := f} = ((review check_5eb254539494_4 e).1, f check_5eb254539494_4.subject) :=
  ⟨recorded_iff check_5eb254539494_4 e, outcome_independent check_5eb254539494_4 e f⟩
example : tests check_5eb254539494_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcba261b82
原文节选
第十三条（节选）　清真用畜禽实行定点屠宰。
制度和政策行动的记录与成效分核
-/
def check_20aa1fb37fbd_13 : Rule :=
  ⟨"清真用畜禽", ["实行"], "定点屠宰"⟩
theorem rule_20aa1fb37fbd_13 (e : Evidence) (f : String → Fact) :
    ((review check_20aa1fb37fbd_13 e).1 = .recorded ↔
      check_20aa1fb37fbd_13.verbs ≠ [] ∧ e.scope check_20aa1fb37fbd_13.context = .yes ∧
      e.sameSubject check_20aa1fb37fbd_13.subject = .yes ∧
      ∀ v ∈ check_20aa1fb37fbd_13.verbs, e.measure v check_20aa1fb37fbd_13.subject = .yes) ∧
    review check_20aa1fb37fbd_13 {e with outcome := f} = ((review check_20aa1fb37fbd_13 e).1, f check_20aa1fb37fbd_13.subject) :=
  ⟨recorded_iff check_20aa1fb37fbd_13 e, outcome_independent check_20aa1fb37fbd_13 e f⟩
example : tests check_20aa1fb37fbd_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省煤炭石油天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee64eb760ead
原文节选
第四条（节选）　煤炭、石油、天然气开发生态环境保护，坚持预防为主、生态优先、绿色发展、统筹规划、系统治理、严格监管、损害担责、公众参与的原则。
制度和政策行动的记录与成效分核
-/
def check_92a292533651_4 : Rule :=
  ⟨"煤炭、石油、天然气开发生态环境保护，", ["坚持"], "预防为主、生态优先、绿色发展、统筹规划、系统治理、严格监管、损害担责、公众参与的原则"⟩
theorem rule_92a292533651_4 (e : Evidence) (f : String → Fact) :
    ((review check_92a292533651_4 e).1 = .recorded ↔
      check_92a292533651_4.verbs ≠ [] ∧ e.scope check_92a292533651_4.context = .yes ∧
      e.sameSubject check_92a292533651_4.subject = .yes ∧
      ∀ v ∈ check_92a292533651_4.verbs, e.measure v check_92a292533651_4.subject = .yes) ∧
    review check_92a292533651_4 {e with outcome := f} = ((review check_92a292533651_4 e).1, f check_92a292533651_4.subject) :=
  ⟨recorded_iff check_92a292533651_4 e, outcome_independent check_92a292533651_4 e f⟩
example : tests check_92a292533651_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第四条（节选）　本省将物业服务管理纳入社区治理体系，遵循党的领导、政府主导、社区协管、业主自治、各方参与、协商共建、科技支撑的工作原则。
制度和政策行动的记录与成效分核
-/
def check_8fbd45f5ed53_4 : Rule :=
  ⟨"本省将物业服务管理纳入社区治理体系，", ["遵循"], "党的领导、政府主导、社区协管、业主自治、各方参与、协商共建、科技支撑的工作原则"⟩
theorem rule_8fbd45f5ed53_4 (e : Evidence) (f : String → Fact) :
    ((review check_8fbd45f5ed53_4 e).1 = .recorded ↔
      check_8fbd45f5ed53_4.verbs ≠ [] ∧ e.scope check_8fbd45f5ed53_4.context = .yes ∧
      e.sameSubject check_8fbd45f5ed53_4.subject = .yes ∧
      ∀ v ∈ check_8fbd45f5ed53_4.verbs, e.measure v check_8fbd45f5ed53_4.subject = .yes) ∧
    review check_8fbd45f5ed53_4 {e with outcome := f} = ((review check_8fbd45f5ed53_4 e).1, f check_8fbd45f5ed53_4.subject) :=
  ⟨recorded_iff check_8fbd45f5ed53_4 e, outcome_independent check_8fbd45f5ed53_4 e f⟩
example : tests check_8fbd45f5ed53_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d64f9b154d
原文节选
第三条（节选）　电力设施和电能的保护遵循预防为主、防治兼顾的方针，实行电力行政主管部门、公安部门、电力企业和群众相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_4fd6db380f87_3 : Rule :=
  ⟨"电力设施和电能的保护", ["遵循"], "预防为主、防治兼顾的方针，实行电力行政主管部门、公安部门、电力企业和群众相结合的原则"⟩
theorem rule_4fd6db380f87_3 (e : Evidence) (f : String → Fact) :
    ((review check_4fd6db380f87_3 e).1 = .recorded ↔
      check_4fd6db380f87_3.verbs ≠ [] ∧ e.scope check_4fd6db380f87_3.context = .yes ∧
      e.sameSubject check_4fd6db380f87_3.subject = .yes ∧
      ∀ v ∈ check_4fd6db380f87_3.verbs, e.measure v check_4fd6db380f87_3.subject = .yes) ∧
    review check_4fd6db380f87_3 {e with outcome := f} = ((review check_4fd6db380f87_3 e).1, f check_4fd6db380f87_3.subject) :=
  ⟨recorded_iff check_4fd6db380f87_3 e, outcome_independent check_4fd6db380f87_3 e f⟩
example : tests check_4fd6db380f87_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文节选
第三条（节选）　艾滋病防治工作坚持预防为主、防治结合的方针，建立健全政府组织领导、部门各负其责、全社会共同参与的机制，采取宣传教育、行为干预、关怀救助等措施，实行综合防治。
制度和政策行动的记录与成效分核
-/
def check_cd25b39cb4e5_3 : Rule :=
  ⟨"艾滋病防治工作", ["坚持"], "预防为主、防治结合的方针，建立健全政府组织领导、部门各负其责、全社会共同参与的机制，采取宣传教育、行为干预、关怀救助等措施，实行综合防治"⟩
theorem rule_cd25b39cb4e5_3 (e : Evidence) (f : String → Fact) :
    ((review check_cd25b39cb4e5_3 e).1 = .recorded ↔
      check_cd25b39cb4e5_3.verbs ≠ [] ∧ e.scope check_cd25b39cb4e5_3.context = .yes ∧
      e.sameSubject check_cd25b39cb4e5_3.subject = .yes ∧
      ∀ v ∈ check_cd25b39cb4e5_3.verbs, e.measure v check_cd25b39cb4e5_3.subject = .yes) ∧
    review check_cd25b39cb4e5_3 {e with outcome := f} = ((review check_cd25b39cb4e5_3 e).1, f check_cd25b39cb4e5_3.subject) :=
  ⟨recorded_iff check_cd25b39cb4e5_3 e, outcome_independent check_cd25b39cb4e5_3 e f⟩
example : tests check_cd25b39cb4e5_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b1126d2
原文节选
第三条（节选）　节约能源（以下简称节能）工作遵循政府推动、市场调节、结构优化、技术支持、公众参与的原则。
制度和政策行动的记录与成效分核
-/
def check_4c1341e9c87e_3 : Rule :=
  ⟨"节约能源（以下简称节能）工作", ["遵循"], "政府推动、市场调节、结构优化、技术支持、公众参与的原则"⟩
theorem rule_4c1341e9c87e_3 (e : Evidence) (f : String → Fact) :
    ((review check_4c1341e9c87e_3 e).1 = .recorded ↔
      check_4c1341e9c87e_3.verbs ≠ [] ∧ e.scope check_4c1341e9c87e_3.context = .yes ∧
      e.sameSubject check_4c1341e9c87e_3.subject = .yes ∧
      ∀ v ∈ check_4c1341e9c87e_3.verbs, e.measure v check_4c1341e9c87e_3.subject = .yes) ∧
    review check_4c1341e9c87e_3 {e with outcome := f} = ((review check_4c1341e9c87e_3 e).1, f check_4c1341e9c87e_3.subject) :=
  ⟨recorded_iff check_4c1341e9c87e_3 e, outcome_independent check_4c1341e9c87e_3 e f⟩
example : tests check_4c1341e9c87e_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b1126d2
原文节选
第二十九条（节选）　教育、科技、文化、卫生、体育等行业主管部门，在本级管理机关事务工作的机构指导下，开展行业内公共机构节能工作。
制度和政策行动的记录与成效分核
-/
def check_4c1341e9c87e_29 : Rule :=
  ⟨"教育、科技、文化、卫生、体育等行业主管部门，在本级管理机关事务工作的机构指导下，", ["开展"], "行业内公共机构节能工作"⟩
theorem rule_4c1341e9c87e_29 (e : Evidence) (f : String → Fact) :
    ((review check_4c1341e9c87e_29 e).1 = .recorded ↔
      check_4c1341e9c87e_29.verbs ≠ [] ∧ e.scope check_4c1341e9c87e_29.context = .yes ∧
      e.sameSubject check_4c1341e9c87e_29.subject = .yes ∧
      ∀ v ∈ check_4c1341e9c87e_29.verbs, e.measure v check_4c1341e9c87e_29.subject = .yes) ∧
    review check_4c1341e9c87e_29 {e with outcome := f} = ((review check_4c1341e9c87e_29 e).1, f check_4c1341e9c87e_29.subject) :=
  ⟨recorded_iff check_4c1341e9c87e_29 e, outcome_independent check_4c1341e9c87e_29 e f⟩
example : tests check_4c1341e9c87e_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
