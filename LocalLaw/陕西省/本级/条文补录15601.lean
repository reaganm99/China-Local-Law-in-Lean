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
第四十四条（节选）　支持区内企业设立离岸研发机构和海外创新孵化基地，激发科技要素和人才双向流动。
地方行动与政策成效分开记录
-/
def check_614625c854e5_44 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "区内企业设立离岸研发机构和海外创新孵化基地，激发科技要素和人才双向流动"⟩
theorem rule_614625c854e5_44 (e : Evidence) (f : String → Fact) :
    ((review check_614625c854e5_44 e).1 = .recorded ↔
      check_614625c854e5_44.verbs ≠ [] ∧ e.scope check_614625c854e5_44.context = .yes ∧
      e.sameSubject check_614625c854e5_44.subject = .yes ∧
      ∀ v ∈ check_614625c854e5_44.verbs, e.measure v check_614625c854e5_44.subject = .yes) ∧
    review check_614625c854e5_44 {e with outcome := f} = ((review check_614625c854e5_44 e).1, f check_614625c854e5_44.subject) :=
  ⟨recorded_iff check_614625c854e5_44 e, outcome_independent check_614625c854e5_44 e f⟩
example : tests check_614625c854e5_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第四十六条（节选）　推进文物数字化，拓展以丝绸之路文化为主题的文物展示交流与历史文化研究。
地方行动与政策成效分开记录
-/
def check_614625c854e5_46 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "文物数字化，拓展以丝绸之路文化为主题的文物展示交流与历史文化研究"⟩
theorem rule_614625c854e5_46 (e : Evidence) (f : String → Fact) :
    ((review check_614625c854e5_46 e).1 = .recorded ↔
      check_614625c854e5_46.verbs ≠ [] ∧ e.scope check_614625c854e5_46.context = .yes ∧
      e.sameSubject check_614625c854e5_46.subject = .yes ∧
      ∀ v ∈ check_614625c854e5_46.verbs, e.measure v check_614625c854e5_46.subject = .yes) ∧
    review check_614625c854e5_46 {e with outcome := f} = ((review check_614625c854e5_46 e).1, f check_614625c854e5_46.subject) :=
  ⟨recorded_iff check_614625c854e5_46 e, outcome_independent check_614625c854e5_46 e f⟩
example : tests check_614625c854e5_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第六十一条（节选）　加快归集共享各类监管数据，提高监管的精准性和有效性。
地方行动与政策成效分开记录
-/
def check_614625c854e5_61 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加快"], "归集共享各类监管数据，提高监管的精准性和有效性"⟩
theorem rule_614625c854e5_61 (e : Evidence) (f : String → Fact) :
    ((review check_614625c854e5_61 e).1 = .recorded ↔
      check_614625c854e5_61.verbs ≠ [] ∧ e.scope check_614625c854e5_61.context = .yes ∧
      e.sameSubject check_614625c854e5_61.subject = .yes ∧
      ∀ v ∈ check_614625c854e5_61.verbs, e.measure v check_614625c854e5_61.subject = .yes) ∧
    review check_614625c854e5_61 {e with outcome := f} = ((review check_614625c854e5_61 e).1, f check_614625c854e5_61.subject) :=
  ⟨recorded_iff check_614625c854e5_61 e, outcome_independent check_614625c854e5_61 e f⟩
example : tests check_614625c854e5_61 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2d47cb926ff
原文节选
第三十三条（节选）　支持本省中药生产企业开发具有自主知识产权的中药新药，支持中药生产企业运用现代技术和工艺研究开发传统中成药，鼓励进行二次开发研究，提升产品质量和疗效。
地方行动与政策成效分开记录
-/
def check_c552c996af78_33 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "本省中药生产企业开发具有自主知识产权的中药新药，支持中药生产企业运用现代技术和工艺研究开发传统中成药，鼓励进行二次开发研究，提升产品质量和疗效"⟩
theorem rule_c552c996af78_33 (e : Evidence) (f : String → Fact) :
    ((review check_c552c996af78_33 e).1 = .recorded ↔
      check_c552c996af78_33.verbs ≠ [] ∧ e.scope check_c552c996af78_33.context = .yes ∧
      e.sameSubject check_c552c996af78_33.subject = .yes ∧
      ∀ v ∈ check_c552c996af78_33.verbs, e.measure v check_c552c996af78_33.subject = .yes) ∧
    review check_c552c996af78_33 {e with outcome := f} = ((review check_c552c996af78_33 e).1, f check_c552c996af78_33.subject) :=
  ⟨recorded_iff check_c552c996af78_33 e, outcome_independent check_c552c996af78_33 e f⟩
example : tests check_c552c996af78_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2d47cb926ff
原文节选
第四十二条（节选）　建立健全符合中医药特点的科学研究组织、验收和评价体系。
地方行动与政策成效分开记录
-/
def check_c552c996af78_42 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "符合中医药特点的科学研究组织、验收和评价体系"⟩
theorem rule_c552c996af78_42 (e : Evidence) (f : String → Fact) :
    ((review check_c552c996af78_42 e).1 = .recorded ↔
      check_c552c996af78_42.verbs ≠ [] ∧ e.scope check_c552c996af78_42.context = .yes ∧
      e.sameSubject check_c552c996af78_42.subject = .yes ∧
      ∀ v ∈ check_c552c996af78_42.verbs, e.measure v check_c552c996af78_42.subject = .yes) ∧
    review check_c552c996af78_42 {e with outcome := f} = ((review check_c552c996af78_42 e).1, f check_c552c996af78_42.subject) :=
  ⟨recorded_iff check_c552c996af78_42 e, outcome_independent check_c552c996af78_42 e f⟩
example : tests check_c552c996af78_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7e1f62716
原文节选
第四十一条（节选）　〔参照执行〕本省行政区域内的事业单位和民办非企业单位开展民主管理活动，参照本条例执行。
地方行动与政策成效分开记录
-/
def check_e69b71c6de7d_41 : Rule :=
  ⟨"〔参照执行〕本省行政区域内的事业单位和民办非企业单位", ["开展"], "民主管理活动，参照本条例执行"⟩
theorem rule_e69b71c6de7d_41 (e : Evidence) (f : String → Fact) :
    ((review check_e69b71c6de7d_41 e).1 = .recorded ↔
      check_e69b71c6de7d_41.verbs ≠ [] ∧ e.scope check_e69b71c6de7d_41.context = .yes ∧
      e.sameSubject check_e69b71c6de7d_41.subject = .yes ∧
      ∀ v ∈ check_e69b71c6de7d_41.verbs, e.measure v check_e69b71c6de7d_41.subject = .yes) ∧
    review check_e69b71c6de7d_41 {e with outcome := f} = ((review check_e69b71c6de7d_41 e).1, f check_e69b71c6de7d_41.subject) :=
  ⟨recorded_iff check_e69b71c6de7d_41 e, outcome_independent check_e69b71c6de7d_41 e f⟩
example : tests check_e69b71c6de7d_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79ef57fb07b7
原文节选
第四十四条（节选）　鼓励、支持社会体育指导员在社区、公园等老年人经常锻炼的场所组织适合老年人开展的健身活动，培育老年人体育健身示范队伍，指导老年人正确使用健身器材，引导老年人科学健身。
同一事项的两项地方行动记录
-/
def check_754ec10b081f_44 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "社会体育指导员在社区、公园等老年人经常锻炼的场所组织适合老年人开展的健身活动，培育老年人体育健身示范队伍，指导老年人正确使用健身器材，引导老年人科学健身"⟩
theorem rule_754ec10b081f_44 (e : Evidence) (f : String → Fact) :
    ((review check_754ec10b081f_44 e).1 = .recorded ↔
      check_754ec10b081f_44.verbs ≠ [] ∧ e.scope check_754ec10b081f_44.context = .yes ∧
      e.sameSubject check_754ec10b081f_44.subject = .yes ∧
      ∀ v ∈ check_754ec10b081f_44.verbs, e.measure v check_754ec10b081f_44.subject = .yes) ∧
    review check_754ec10b081f_44 {e with outcome := f} = ((review check_754ec10b081f_44 e).1, f check_754ec10b081f_44.subject) :=
  ⟨recorded_iff check_754ec10b081f_44 e, outcome_independent check_754ec10b081f_44 e f⟩
example : tests check_754ec10b081f_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《陕西省地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a5036874b5
原文节选
第二十一条（节选）　鼓励和支持各级各类科研机构和科研人员从事地方病病因、防治药品、防治新方法、新技术的科学研究和推广工作。
同一事项的两项地方行动记录
-/
def check_b07df037f05a_21 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "各级各类科研机构和科研人员从事地方病病因、防治药品、防治新方法、新技术的科学研究和推广工作"⟩
theorem rule_b07df037f05a_21 (e : Evidence) (f : String → Fact) :
    ((review check_b07df037f05a_21 e).1 = .recorded ↔
      check_b07df037f05a_21.verbs ≠ [] ∧ e.scope check_b07df037f05a_21.context = .yes ∧
      e.sameSubject check_b07df037f05a_21.subject = .yes ∧
      ∀ v ∈ check_b07df037f05a_21.verbs, e.measure v check_b07df037f05a_21.subject = .yes) ∧
    review check_b07df037f05a_21 {e with outcome := f} = ((review check_b07df037f05a_21 e).1, f check_b07df037f05a_21.subject) :=
  ⟨recorded_iff check_b07df037f05a_21 e, outcome_independent check_b07df037f05a_21 e f⟩
example : tests check_b07df037f05a_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第九条（节选）　加快构建智慧管网体系，推进地下管线信息采集、传输、存储和运算等智能感知基础设施规划建设，提高管网精准测控、智能监测、智慧感知的能力；
地方行动与政策成效分开记录
-/
def check_9243aba48f93_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加快"], "构建智慧管网体系，推进地下管线信息采集、传输、存储和运算等智能感知基础设施规划建设，提高管网精准测控、智能监测、智慧感知的能力"⟩
theorem rule_9243aba48f93_9 (e : Evidence) (f : String → Fact) :
    ((review check_9243aba48f93_9 e).1 = .recorded ↔
      check_9243aba48f93_9.verbs ≠ [] ∧ e.scope check_9243aba48f93_9.context = .yes ∧
      e.sameSubject check_9243aba48f93_9.subject = .yes ∧
      ∀ v ∈ check_9243aba48f93_9.verbs, e.measure v check_9243aba48f93_9.subject = .yes) ∧
    review check_9243aba48f93_9 {e with outcome := f} = ((review check_9243aba48f93_9 e).1, f check_9243aba48f93_9.subject) :=
  ⟨recorded_iff check_9243aba48f93_9 e, outcome_independent check_9243aba48f93_9 e f⟩
example : tests check_9243aba48f93_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文节选
第二十五条（节选）　鼓励其他行业、领域的生产经营单位投保安全生产责任保险。
地方行动与政策成效分开记录
-/
def check_a97f9804cb12_25 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "其他行业、领域的生产经营单位投保安全生产责任保险"⟩
theorem rule_a97f9804cb12_25 (e : Evidence) (f : String → Fact) :
    ((review check_a97f9804cb12_25 e).1 = .recorded ↔
      check_a97f9804cb12_25.verbs ≠ [] ∧ e.scope check_a97f9804cb12_25.context = .yes ∧
      e.sameSubject check_a97f9804cb12_25.subject = .yes ∧
      ∀ v ∈ check_a97f9804cb12_25.verbs, e.measure v check_a97f9804cb12_25.subject = .yes) ∧
    review check_a97f9804cb12_25 {e with outcome := f} = ((review check_a97f9804cb12_25 e).1, f check_a97f9804cb12_25.subject) :=
  ⟨recorded_iff check_a97f9804cb12_25 e, outcome_independent check_a97f9804cb12_25 e f⟩
example : tests check_a97f9804cb12_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9cfc8f2e20
原文节选
第二十三条（节选）　各级人民政府及其有关部门依法维护学校周边秩序，保护学生、教师和学校的合法权益。
地方行动与政策成效分开记录
-/
def check_d267e6151080_23 : Rule :=
  ⟨"各级人民政府及其有关部门依法", ["维护"], "学校周边秩序，保护学生、教师和学校的合法权益"⟩
theorem rule_d267e6151080_23 (e : Evidence) (f : String → Fact) :
    ((review check_d267e6151080_23 e).1 = .recorded ↔
      check_d267e6151080_23.verbs ≠ [] ∧ e.scope check_d267e6151080_23.context = .yes ∧
      e.sameSubject check_d267e6151080_23.subject = .yes ∧
      ∀ v ∈ check_d267e6151080_23.verbs, e.measure v check_d267e6151080_23.subject = .yes) ∧
    review check_d267e6151080_23 {e with outcome := f} = ((review check_d267e6151080_23 e).1, f check_d267e6151080_23.subject) :=
  ⟨recorded_iff check_d267e6151080_23 e, outcome_independent check_d267e6151080_23 e f⟩
example : tests check_d267e6151080_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第七条（节选）　工会推动产业工人队伍建设改革，提高产业工人队伍整体素质，发挥产业工人骨干作用，维护产业工人合法权益，保障产业工人主人翁地位，建设一支知识型、技能型、创新型产业工人队伍。
地方行动与政策成效分开记录
-/
def check_1e5dcf0eaa52_7 : Rule :=
  ⟨"工会", ["推动"], "产业工人队伍建设改革，提高产业工人队伍整体素质，发挥产业工人骨干作用，维护产业工人合法权益，保障产业工人主人翁地位，建设一支知识型、技能型、创新型产业工人队伍"⟩
theorem rule_1e5dcf0eaa52_7 (e : Evidence) (f : String → Fact) :
    ((review check_1e5dcf0eaa52_7 e).1 = .recorded ↔
      check_1e5dcf0eaa52_7.verbs ≠ [] ∧ e.scope check_1e5dcf0eaa52_7.context = .yes ∧
      e.sameSubject check_1e5dcf0eaa52_7.subject = .yes ∧
      ∀ v ∈ check_1e5dcf0eaa52_7.verbs, e.measure v check_1e5dcf0eaa52_7.subject = .yes) ∧
    review check_1e5dcf0eaa52_7 {e with outcome := f} = ((review check_1e5dcf0eaa52_7 e).1, f check_1e5dcf0eaa52_7.subject) :=
  ⟨recorded_iff check_1e5dcf0eaa52_7 e, outcome_independent check_1e5dcf0eaa52_7 e f⟩
example : tests check_1e5dcf0eaa52_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a342a2b7d5136
原文节选
第六条（节选）　推行免费婚前医学检查制度。
地方行动与政策成效分开记录
-/
def check_9bcc500c60e1_6 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推行"], "免费婚前医学检查制度"⟩
theorem rule_9bcc500c60e1_6 (e : Evidence) (f : String → Fact) :
    ((review check_9bcc500c60e1_6 e).1 = .recorded ↔
      check_9bcc500c60e1_6.verbs ≠ [] ∧ e.scope check_9bcc500c60e1_6.context = .yes ∧
      e.sameSubject check_9bcc500c60e1_6.subject = .yes ∧
      ∀ v ∈ check_9bcc500c60e1_6.verbs, e.measure v check_9bcc500c60e1_6.subject = .yes) ∧
    review check_9bcc500c60e1_6 {e with outcome := f} = ((review check_9bcc500c60e1_6 e).1, f check_9bcc500c60e1_6.subject) :=
  ⟨recorded_iff check_9bcc500c60e1_6 e, outcome_independent check_9bcc500c60e1_6 e f⟩
example : tests check_9bcc500c60e1_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第十七条（节选）　实行固定资产投资项目节能评估和审查制度。
地方行动与政策成效分开记录
-/
def check_3d8e0b707c23_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "固定资产投资项目节能评估和审查制度"⟩
theorem rule_3d8e0b707c23_17 (e : Evidence) (f : String → Fact) :
    ((review check_3d8e0b707c23_17 e).1 = .recorded ↔
      check_3d8e0b707c23_17.verbs ≠ [] ∧ e.scope check_3d8e0b707c23_17.context = .yes ∧
      e.sameSubject check_3d8e0b707c23_17.subject = .yes ∧
      ∀ v ∈ check_3d8e0b707c23_17.verbs, e.measure v check_3d8e0b707c23_17.subject = .yes) ∧
    review check_3d8e0b707c23_17 {e with outcome := f} = ((review check_3d8e0b707c23_17 e).1, f check_3d8e0b707c23_17.subject) :=
  ⟨recorded_iff check_3d8e0b707c23_17 e, outcome_independent check_3d8e0b707c23_17 e f⟩
example : tests check_3d8e0b707c23_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa33a10f2d4c
原文节选
第九条（节选）　支持企业、社会团体和教育、科研机构等开展与国际标准组织、共建“一带一路”国家及主要贸易伙伴的标准化交流合作，参加或者承办标准化国际会议、参与制定国际标准、合理采用国际标准和国外先进标准等标准化活动。
地方行动与政策成效分开记录
-/
def check_68fd06760ad0_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "企业、社会团体和教育、科研机构等开展与国际标准组织、共建“一带一路”国家及主要贸易伙伴的标准化交流合作，参加或者承办标准化国际会议、参与制定国际标准、合理采用国际标准和国外先进标准等标准化活动"⟩
theorem rule_68fd06760ad0_9 (e : Evidence) (f : String → Fact) :
    ((review check_68fd06760ad0_9 e).1 = .recorded ↔
      check_68fd06760ad0_9.verbs ≠ [] ∧ e.scope check_68fd06760ad0_9.context = .yes ∧
      e.sameSubject check_68fd06760ad0_9.subject = .yes ∧
      ∀ v ∈ check_68fd06760ad0_9.verbs, e.measure v check_68fd06760ad0_9.subject = .yes) ∧
    review check_68fd06760ad0_9 {e with outcome := f} = ((review check_68fd06760ad0_9 e).1, f check_68fd06760ad0_9.subject) :=
  ⟨recorded_iff check_68fd06760ad0_9 e, outcome_independent check_68fd06760ad0_9 e f⟩
example : tests check_68fd06760ad0_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa33a10f2d4c
原文节选
第二十五条（节选）　建立健全科技创新与标准研制协同机制，将标准的产出纳入科技项目立项和验收的重要指标，作为科技奖励的重要参考。
地方行动与政策成效分开记录
-/
def check_68fd06760ad0_25 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "科技创新与标准研制协同机制，将标准的产出纳入科技项目立项和验收的重要指标，作为科技奖励的重要参考"⟩
theorem rule_68fd06760ad0_25 (e : Evidence) (f : String → Fact) :
    ((review check_68fd06760ad0_25 e).1 = .recorded ↔
      check_68fd06760ad0_25.verbs ≠ [] ∧ e.scope check_68fd06760ad0_25.context = .yes ∧
      e.sameSubject check_68fd06760ad0_25.subject = .yes ∧
      ∀ v ∈ check_68fd06760ad0_25.verbs, e.measure v check_68fd06760ad0_25.subject = .yes) ∧
    review check_68fd06760ad0_25 {e with outcome := f} = ((review check_68fd06760ad0_25 e).1, f check_68fd06760ad0_25.subject) :=
  ⟨recorded_iff check_68fd06760ad0_25 e, outcome_independent check_68fd06760ad0_25 e f⟩
example : tests check_68fd06760ad0_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa33a10f2d4c
原文节选
第三十五条（节选）　加强多元化、专业化、市场化服务体系建设，培育发展标准化服务业，支持标准化研究机构、专业标准化技术委员会和技术咨询机构等开展标准化服务。
地方行动与政策成效分开记录
-/
def check_68fd06760ad0_35 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "多元化、专业化、市场化服务体系建设，培育发展标准化服务业，支持标准化研究机构、专业标准化技术委员会和技术咨询机构等开展标准化服务"⟩
theorem rule_68fd06760ad0_35 (e : Evidence) (f : String → Fact) :
    ((review check_68fd06760ad0_35 e).1 = .recorded ↔
      check_68fd06760ad0_35.verbs ≠ [] ∧ e.scope check_68fd06760ad0_35.context = .yes ∧
      e.sameSubject check_68fd06760ad0_35.subject = .yes ∧
      ∀ v ∈ check_68fd06760ad0_35.verbs, e.measure v check_68fd06760ad0_35.subject = .yes) ∧
    review check_68fd06760ad0_35 {e with outcome := f} = ((review check_68fd06760ad0_35 e).1, f check_68fd06760ad0_35.subject) :=
  ⟨recorded_iff check_68fd06760ad0_35 e, outcome_independent check_68fd06760ad0_35 e f⟩
example : tests check_68fd06760ad0_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970f7d5d2478
原文节选
第二十六条（节选）　鼓励公民、法人和其他组织通过购买保险等方式减少气象灾害造成的损失，鼓励保险机构提供天气指数保险、巨灾保险等产品和服务。
地方行动与政策成效分开记录
-/
def check_12e4d23439a2_26 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "公民、法人和其他组织通过购买保险等方式减少气象灾害造成的损失，鼓励保险机构提供天气指数保险、巨灾保险等产品和服务"⟩
theorem rule_12e4d23439a2_26 (e : Evidence) (f : String → Fact) :
    ((review check_12e4d23439a2_26 e).1 = .recorded ↔
      check_12e4d23439a2_26.verbs ≠ [] ∧ e.scope check_12e4d23439a2_26.context = .yes ∧
      e.sameSubject check_12e4d23439a2_26.subject = .yes ∧
      ∀ v ∈ check_12e4d23439a2_26.verbs, e.measure v check_12e4d23439a2_26.subject = .yes) ∧
    review check_12e4d23439a2_26 {e with outcome := f} = ((review check_12e4d23439a2_26 e).1, f check_12e4d23439a2_26.subject) :=
  ⟨recorded_iff check_12e4d23439a2_26 e, outcome_independent check_12e4d23439a2_26 e f⟩
example : tests check_12e4d23439a2_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第五十七条（节选）　鼓励其他单位投保火灾公众责任保险。
地方行动与政策成效分开记录
-/
def check_a983eb2c3aed_57 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "其他单位投保火灾公众责任保险"⟩
theorem rule_a983eb2c3aed_57 (e : Evidence) (f : String → Fact) :
    ((review check_a983eb2c3aed_57 e).1 = .recorded ↔
      check_a983eb2c3aed_57.verbs ≠ [] ∧ e.scope check_a983eb2c3aed_57.context = .yes ∧
      e.sameSubject check_a983eb2c3aed_57.subject = .yes ∧
      ∀ v ∈ check_a983eb2c3aed_57.verbs, e.measure v check_a983eb2c3aed_57.subject = .yes) ∧
    review check_a983eb2c3aed_57 {e with outcome := f} = ((review check_a983eb2c3aed_57 e).1, f check_a983eb2c3aed_57.subject) :=
  ⟨recorded_iff check_a983eb2c3aed_57 e, outcome_independent check_a983eb2c3aed_57 e f⟩
example : tests check_a983eb2c3aed_57 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434cbf2d7008a
原文节选
第三十一条（节选）　鼓励金融机构拓展金融业务，创新适合现代农业园区发展的金融产品和特色服务，对农业科技进步、现代种业、农机装备制造、设施农业、农产品精深加工等项目予以重点信贷支持。
地方行动与政策成效分开记录
-/
def check_959e08de7261_31 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "金融机构拓展金融业务，创新适合现代农业园区发展的金融产品和特色服务，对农业科技进步、现代种业、农机装备制造、设施农业、农产品精深加工等项目予以重点信贷支持"⟩
theorem rule_959e08de7261_31 (e : Evidence) (f : String → Fact) :
    ((review check_959e08de7261_31 e).1 = .recorded ↔
      check_959e08de7261_31.verbs ≠ [] ∧ e.scope check_959e08de7261_31.context = .yes ∧
      e.sameSubject check_959e08de7261_31.subject = .yes ∧
      ∀ v ∈ check_959e08de7261_31.verbs, e.measure v check_959e08de7261_31.subject = .yes) ∧
    review check_959e08de7261_31 {e with outcome := f} = ((review check_959e08de7261_31 e).1, f check_959e08de7261_31.subject) :=
  ⟨recorded_iff check_959e08de7261_31 e, outcome_independent check_959e08de7261_31 e f⟩
example : tests check_959e08de7261_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b6242e70fb5
原文节选
第十三条（节选）　鼓励和引导农业科学技术研究开发机构、推广机构、高等学校、农业企业、农民专业合作社、科技特派员等，为农业发展提供科学技术服务，促进农业科学技术成果的推广应用。
同一事项的两项地方行动记录
-/
def check_44af9bd304ee_13 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "引导"], "农业科学技术研究开发机构、推广机构、高等学校、农业企业、农民专业合作社、科技特派员等，为农业发展提供科学技术服务，促进农业科学技术成果的推广应用"⟩
theorem rule_44af9bd304ee_13 (e : Evidence) (f : String → Fact) :
    ((review check_44af9bd304ee_13 e).1 = .recorded ↔
      check_44af9bd304ee_13.verbs ≠ [] ∧ e.scope check_44af9bd304ee_13.context = .yes ∧
      e.sameSubject check_44af9bd304ee_13.subject = .yes ∧
      ∀ v ∈ check_44af9bd304ee_13.verbs, e.measure v check_44af9bd304ee_13.subject = .yes) ∧
    review check_44af9bd304ee_13 {e with outcome := f} = ((review check_44af9bd304ee_13 e).1, f check_44af9bd304ee_13.subject) :=
  ⟨recorded_iff check_44af9bd304ee_13 e, outcome_independent check_44af9bd304ee_13 e f⟩
example : tests check_44af9bd304ee_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《陕西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b6242e70fb5
原文节选
第四十一条（节选）　本省加强西安综合性国家科学中心和具有全国影响力的科技创新中心建设，在创新平台布局、主导产业培育、人才队伍建设等方面给予支持，强化区域协同创新，发挥其创新引领、辐射带动、开放合作的作用，参与国际科技合作与交流，融入国际创新网络。
地方行动与政策成效分开记录
-/
def check_44af9bd304ee_41 : Rule :=
  ⟨"本省", ["加强"], "西安综合性国家科学中心和具有全国影响力的科技创新中心建设，在创新平台布局、主导产业培育、人才队伍建设等方面给予支持，强化区域协同创新，发挥其创新引领、辐射带动、开放合作的作用，参与国际科技合作与交流，融入国际创新网络"⟩
theorem rule_44af9bd304ee_41 (e : Evidence) (f : String → Fact) :
    ((review check_44af9bd304ee_41 e).1 = .recorded ↔
      check_44af9bd304ee_41.verbs ≠ [] ∧ e.scope check_44af9bd304ee_41.context = .yes ∧
      e.sameSubject check_44af9bd304ee_41.subject = .yes ∧
      ∀ v ∈ check_44af9bd304ee_41.verbs, e.measure v check_44af9bd304ee_41.subject = .yes) ∧
    review check_44af9bd304ee_41 {e with outcome := f} = ((review check_44af9bd304ee_41 e).1, f check_44af9bd304ee_41.subject) :=
  ⟨recorded_iff check_44af9bd304ee_41 e, outcome_independent check_44af9bd304ee_41 e f⟩
example : tests check_44af9bd304ee_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b1126d2
原文节选
第四十六条（节选）　推行电力需求侧管理，鼓励电力消费削峰填谷，提高用电效率。
地方行动与政策成效分开记录
-/
def check_4c1341e9c87e_46 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推行"], "电力需求侧管理，鼓励电力消费削峰填谷，提高用电效率"⟩
theorem rule_4c1341e9c87e_46 (e : Evidence) (f : String → Fact) :
    ((review check_4c1341e9c87e_46 e).1 = .recorded ↔
      check_4c1341e9c87e_46.verbs ≠ [] ∧ e.scope check_4c1341e9c87e_46.context = .yes ∧
      e.sameSubject check_4c1341e9c87e_46.subject = .yes ∧
      ∀ v ∈ check_4c1341e9c87e_46.verbs, e.measure v check_4c1341e9c87e_46.subject = .yes) ∧
    review check_4c1341e9c87e_46 {e with outcome := f} = ((review check_4c1341e9c87e_46 e).1, f check_4c1341e9c87e_46.subject) :=
  ⟨recorded_iff check_4c1341e9c87e_46 e, outcome_independent check_4c1341e9c87e_46 e f⟩
example : tests check_4c1341e9c87e_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第二十四条（节选）　邮政企业采取按址投递、用户领取或者与用户协商的其他方式投递邮件。
地方行动与政策成效分开记录
-/
def check_1dd78c77459d_24 : Rule :=
  ⟨"邮政企业", ["采取"], "按址投递、用户领取或者与用户协商的其他方式投递邮件"⟩
theorem rule_1dd78c77459d_24 (e : Evidence) (f : String → Fact) :
    ((review check_1dd78c77459d_24 e).1 = .recorded ↔
      check_1dd78c77459d_24.verbs ≠ [] ∧ e.scope check_1dd78c77459d_24.context = .yes ∧
      e.sameSubject check_1dd78c77459d_24.subject = .yes ∧
      ∀ v ∈ check_1dd78c77459d_24.verbs, e.measure v check_1dd78c77459d_24.subject = .yes) ∧
    review check_1dd78c77459d_24 {e with outcome := f} = ((review check_1dd78c77459d_24 e).1, f check_1dd78c77459d_24.subject) :=
  ⟨recorded_iff check_1dd78c77459d_24 e, outcome_independent check_1dd78c77459d_24 e f⟩
example : tests check_1dd78c77459d_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de59031d1c
原文节选
第十四条（节选）　建立省、设区的市、县（市、区）三级非物质文化遗产代表性项目名录，将体现中华民族优秀传统文化，具有历史、文学、艺术、科学价值的非物质文化遗产项目列入名录予以保护，实行动态管理。
地方行动与政策成效分开记录
-/
def check_cd97ca87bbe7_14 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "省、设区的市、县（市、区）三级非物质文化遗产代表性项目名录，将体现中华民族优秀传统文化，具有历史、文学、艺术、科学价值的非物质文化遗产项目列入名录予以保护，实行动态管理"⟩
theorem rule_cd97ca87bbe7_14 (e : Evidence) (f : String → Fact) :
    ((review check_cd97ca87bbe7_14 e).1 = .recorded ↔
      check_cd97ca87bbe7_14.verbs ≠ [] ∧ e.scope check_cd97ca87bbe7_14.context = .yes ∧
      e.sameSubject check_cd97ca87bbe7_14.subject = .yes ∧
      ∀ v ∈ check_cd97ca87bbe7_14.verbs, e.measure v check_cd97ca87bbe7_14.subject = .yes) ∧
    review check_cd97ca87bbe7_14 {e with outcome := f} = ((review check_cd97ca87bbe7_14 e).1, f check_cd97ca87bbe7_14.subject) :=
  ⟨recorded_iff check_cd97ca87bbe7_14 e, outcome_independent check_cd97ca87bbe7_14 e f⟩
example : tests check_cd97ca87bbe7_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
