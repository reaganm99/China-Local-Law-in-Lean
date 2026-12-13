import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第二十九条（节选）　塞罕坝机械林场全域为防火区,实行全年防火、全员防火,全面落实人防、物防、技防措施,确保森林草原防火安全。
制度和政策行动的记录与成效分核
-/
def check_53829ec33b70_29 : Rule :=
  ⟨"塞罕坝机械林场全域为防火区,", ["实行"], "全年防火、全员防火,全面落实人防、物防、技防措施,确保森林草原防火安全"⟩
theorem rule_53829ec33b70_29 (e : Evidence) (f : String → Fact) :
    ((review check_53829ec33b70_29 e).1 = .recorded ↔
      check_53829ec33b70_29.verbs ≠ [] ∧ e.scope check_53829ec33b70_29.context = .yes ∧
      e.sameSubject check_53829ec33b70_29.subject = .yes ∧
      ∀ v ∈ check_53829ec33b70_29.verbs, e.measure v check_53829ec33b70_29.subject = .yes) ∧
    review check_53829ec33b70_29 {e with outcome := f} = ((review check_53829ec33b70_29 e).1, f check_53829ec33b70_29.subject) :=
  ⟨recorded_iff check_53829ec33b70_29 e, outcome_independent check_53829ec33b70_29 e f⟩
example : tests check_53829ec33b70_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe018315ff485b296a
原文节选
第二十五条（节选）　鼓励高等学校、科研机构和大型企业等创造条件向中小企业开放试验设施，开展技术研发与合作，帮助中小企业开发新产品，培养专业人才。
制度和政策行动的记录与成效分核
-/
def check_8d41e432a84e_25 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "高等学校、科研机构和大型企业等创造条件向中小企业开放试验设施，开展技术研发与合作，帮助中小企业开发新产品，培养专业人才"⟩
theorem rule_8d41e432a84e_25 (e : Evidence) (f : String → Fact) :
    ((review check_8d41e432a84e_25 e).1 = .recorded ↔
      check_8d41e432a84e_25.verbs ≠ [] ∧ e.scope check_8d41e432a84e_25.context = .yes ∧
      e.sameSubject check_8d41e432a84e_25.subject = .yes ∧
      ∀ v ∈ check_8d41e432a84e_25.verbs, e.measure v check_8d41e432a84e_25.subject = .yes) ∧
    review check_8d41e432a84e_25 {e with outcome := f} = ((review check_8d41e432a84e_25 e).1, f check_8d41e432a84e_25.subject) :=
  ⟨recorded_iff check_8d41e432a84e_25 e, outcome_independent check_8d41e432a84e_25 e f⟩
example : tests check_8d41e432a84e_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762636778853a6
原文节选
第二条（节选）　代表建议、批评和意见工作坚持以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，充分发挥人民代表大会制度优势，着力推动解决人民最关心最直接最现实的利益问题。
制度和政策行动的记录与成效分核
-/
def check_4a7ff8c618e2_2 : Rule :=
  ⟨"代表建议、批评和意见工作", ["坚持"], "以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，充分发挥人民代表大会制度优势，着力推动解决人民最关心最直接最现实的利益问题"⟩
theorem rule_4a7ff8c618e2_2 (e : Evidence) (f : String → Fact) :
    ((review check_4a7ff8c618e2_2 e).1 = .recorded ↔
      check_4a7ff8c618e2_2.verbs ≠ [] ∧ e.scope check_4a7ff8c618e2_2.context = .yes ∧
      e.sameSubject check_4a7ff8c618e2_2.subject = .yes ∧
      ∀ v ∈ check_4a7ff8c618e2_2.verbs, e.measure v check_4a7ff8c618e2_2.subject = .yes) ∧
    review check_4a7ff8c618e2_2 {e with outcome := f} = ((review check_4a7ff8c618e2_2 e).1, f check_4a7ff8c618e2_2.subject) :=
  ⟨recorded_iff check_4a7ff8c618e2_2 e, outcome_independent check_4a7ff8c618e2_2 e f⟩
example : tests check_4a7ff8c618e2_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于加强检察公益诉讼工作的决定》
https://flk.npc.gov.cn/detail?id=ff8080816ea248e7016ea6ea1b972095
原文节选
第二十八条（节选）　依法及时发布案件信息，公开案件办理情况，加强对公益保护的宣传引导，提高检察公益诉讼工作的社会知晓度。
制度和政策行动的记录与成效分核
-/
def check_8d9f8ee866f8_28 : Rule :=
  ⟨"依法及时发布案件信息，公开案件办理情况，", ["加强"], "对公益保护的宣传引导，提高检察公益诉讼工作的社会知晓度"⟩
theorem rule_8d9f8ee866f8_28 (e : Evidence) (f : String → Fact) :
    ((review check_8d9f8ee866f8_28 e).1 = .recorded ↔
      check_8d9f8ee866f8_28.verbs ≠ [] ∧ e.scope check_8d9f8ee866f8_28.context = .yes ∧
      e.sameSubject check_8d9f8ee866f8_28.subject = .yes ∧
      ∀ v ∈ check_8d9f8ee866f8_28.verbs, e.measure v check_8d9f8ee866f8_28.subject = .yes) ∧
    review check_8d9f8ee866f8_28 {e with outcome := f} = ((review check_8d9f8ee866f8_28 e).1, f check_8d9f8ee866f8_28.subject) :=
  ⟨recorded_iff check_8d9f8ee866f8_28 e, outcome_independent check_8d9f8ee866f8_28 e f⟩
example : tests check_8d9f8ee866f8_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于提高地方立法质量的若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b016188e5827a02a4
原文节选
第二条（节选）　坚持以人为本、立法为民，把推进治理体系和治理能力现代化、促进社会公平正义、增进人民福祉作为立法工作的出发点和落脚点；
制度和政策行动的记录与成效分核
-/
def check_1d20e7b2c661_2 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["坚持"], "以人为本、立法为民，把推进治理体系和治理能力现代化、促进社会公平正义、增进人民福祉作为立法工作的出发点和落脚点"⟩
theorem rule_1d20e7b2c661_2 (e : Evidence) (f : String → Fact) :
    ((review check_1d20e7b2c661_2 e).1 = .recorded ↔
      check_1d20e7b2c661_2.verbs ≠ [] ∧ e.scope check_1d20e7b2c661_2.context = .yes ∧
      e.sameSubject check_1d20e7b2c661_2.subject = .yes ∧
      ∀ v ∈ check_1d20e7b2c661_2.verbs, e.measure v check_1d20e7b2c661_2.subject = .yes) ∧
    review check_1d20e7b2c661_2 {e with outcome := f} = ((review check_1d20e7b2c661_2 e).1, f check_1d20e7b2c661_2.subject) :=
  ⟨recorded_iff check_1d20e7b2c661_2 e, outcome_independent check_1d20e7b2c661_2 e f⟩
example : tests check_1d20e7b2c661_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第二十八条（节选）　省人民代表大会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为代表履职提供便利和服务。
制度和政策行动的记录与成效分核
-/
def check_e331197abdc3_28 : Rule :=
  ⟨"省人民代表大会会议运用现代信息技术，", ["推进"], "会议文件资料电子化，采用网络视频等方式为代表履职提供便利和服务"⟩
theorem rule_e331197abdc3_28 (e : Evidence) (f : String → Fact) :
    ((review check_e331197abdc3_28 e).1 = .recorded ↔
      check_e331197abdc3_28.verbs ≠ [] ∧ e.scope check_e331197abdc3_28.context = .yes ∧
      e.sameSubject check_e331197abdc3_28.subject = .yes ∧
      ∀ v ∈ check_e331197abdc3_28.verbs, e.measure v check_e331197abdc3_28.subject = .yes) ∧
    review check_e331197abdc3_28 {e with outcome := f} = ((review check_e331197abdc3_28 e).1, f check_e331197abdc3_28.subject) :=
  ⟨recorded_iff check_e331197abdc3_28 e, outcome_independent check_e331197abdc3_28 e f⟩
example : tests check_e331197abdc3_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2542cd13bf5
原文节选
第二十五条（节选）　整合政务服务移动端应用，推广河北省政务服务集成自助终端，实现政务服务事项“掌上办、就近办”。
制度和政策行动的记录与成效分核
-/
def check_3fa898fd068d_25 : Rule :=
  ⟨"整合政务服务移动端应用，", ["推广"], "河北省政务服务集成自助终端，实现政务服务事项“掌上办、就近办”"⟩
theorem rule_3fa898fd068d_25 (e : Evidence) (f : String → Fact) :
    ((review check_3fa898fd068d_25 e).1 = .recorded ↔
      check_3fa898fd068d_25.verbs ≠ [] ∧ e.scope check_3fa898fd068d_25.context = .yes ∧
      e.sameSubject check_3fa898fd068d_25.subject = .yes ∧
      ∀ v ∈ check_3fa898fd068d_25.verbs, e.measure v check_3fa898fd068d_25.subject = .yes) ∧
    review check_3fa898fd068d_25 {e with outcome := f} = ((review check_3fa898fd068d_25 e).1, f check_3fa898fd068d_25.subject) :=
  ⟨recorded_iff check_3fa898fd068d_25 e, outcome_independent check_3fa898fd068d_25 e f⟩
example : tests check_3fa898fd068d_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文节选
第十七条（节选）　本省政务服务大厅行政审批实行“一窗通办”，采取前台综合受理、后台分类办理、综合窗口出件的服务模式。
制度和政策行动的记录与成效分核
-/
def check_cf896130120c_17 : Rule :=
  ⟨"本省政务服务大厅行政审批", ["实行"], "“一窗通办”，采取前台综合受理、后台分类办理、综合窗口出件的服务模式"⟩
theorem rule_cf896130120c_17 (e : Evidence) (f : String → Fact) :
    ((review check_cf896130120c_17 e).1 = .recorded ↔
      check_cf896130120c_17.verbs ≠ [] ∧ e.scope check_cf896130120c_17.context = .yes ∧
      e.sameSubject check_cf896130120c_17.subject = .yes ∧
      ∀ v ∈ check_cf896130120c_17.verbs, e.measure v check_cf896130120c_17.subject = .yes) ∧
    review check_cf896130120c_17 {e with outcome := f} = ((review check_cf896130120c_17 e).1, f check_cf896130120c_17.subject) :=
  ⟨recorded_iff check_cf896130120c_17 e, outcome_independent check_cf896130120c_17 e f⟩
example : tests check_cf896130120c_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省农民工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2517b883bcc
原文节选
第二十二条（节选）　农民工与用人单位其他职工实行同工同酬，其工资的确定和调整与其他职工同等对待。
制度和政策行动的记录与成效分核
-/
def check_452f45bcf5e9_22 : Rule :=
  ⟨"农民工与用人单位其他职工", ["实行"], "同工同酬，其工资的确定和调整与其他职工同等对待"⟩
theorem rule_452f45bcf5e9_22 (e : Evidence) (f : String → Fact) :
    ((review check_452f45bcf5e9_22 e).1 = .recorded ↔
      check_452f45bcf5e9_22.verbs ≠ [] ∧ e.scope check_452f45bcf5e9_22.context = .yes ∧
      e.sameSubject check_452f45bcf5e9_22.subject = .yes ∧
      ∀ v ∈ check_452f45bcf5e9_22.verbs, e.measure v check_452f45bcf5e9_22.subject = .yes) ∧
    review check_452f45bcf5e9_22 {e with outcome := f} = ((review check_452f45bcf5e9_22 e).1, f check_452f45bcf5e9_22.subject) :=
  ⟨recorded_iff check_452f45bcf5e9_22 e, outcome_independent check_452f45bcf5e9_22 e f⟩
example : tests check_452f45bcf5e9_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1521feb24267d
原文节选
第三条（节选）　哲学社会科学工作坚持中国共产党的全面领导，坚持马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观，全面贯彻习近平新时代中国特色社会主义思想，深入贯彻习近平文化思想，坚持马克思主义基本原理同中国具体实际相结合、同中华优秀传统文化相结合，坚持为人民服务、为社会主义服务，坚持百花齐放、百家争鸣，为加快构建中国哲学社会科学自主知识体系，更好回答中国之问、世界之问、人民之问、时代之问，为中国式现代化建设作出河北贡献。
制度和政策行动的记录与成效分核
-/
def check_c6ceb3512dff_3 : Rule :=
  ⟨"哲学社会科学工作", ["坚持"], "中国共产党的全面领导，坚持马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观，全面贯彻习近平新时代中国特色社会主义思想，深入贯彻习近平文化思想，坚持马克思主义基本原理同中国具体实际相结合、同中华优秀传统文化相结合，坚持为人民服务、为社会主义服务，坚持百花齐放、百家争鸣，为加快构建中国哲学社会科学自主知识体系，更好回答中国之问、世界之问、人民之问、时代之问，为中国式现代化建设作出河北贡献"⟩
theorem rule_c6ceb3512dff_3 (e : Evidence) (f : String → Fact) :
    ((review check_c6ceb3512dff_3 e).1 = .recorded ↔
      check_c6ceb3512dff_3.verbs ≠ [] ∧ e.scope check_c6ceb3512dff_3.context = .yes ∧
      e.sameSubject check_c6ceb3512dff_3.subject = .yes ∧
      ∀ v ∈ check_c6ceb3512dff_3.verbs, e.measure v check_c6ceb3512dff_3.subject = .yes) ∧
    review check_c6ceb3512dff_3 {e with outcome := f} = ((review check_c6ceb3512dff_3 e).1, f check_c6ceb3512dff_3.subject) :=
  ⟨recorded_iff check_c6ceb3512dff_3 e, outcome_independent check_c6ceb3512dff_3 e f⟩
example : tests check_c6ceb3512dff_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第九十条（节选）　建立常务委员会基层立法联系点和立法基地制度，根据实际需要选择县级以下国家机关、企业事业单位、街道办事处、村（居）民委员会、社会组织等作为立法联系点，深入听取基层群众和有关方面对法规草案和立法工作的意见，发挥民意直通车作用。
制度和政策行动的记录与成效分核
-/
def check_acb76ce5812d_90 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "常务委员会基层立法联系点和立法基地制度，根据实际需要选择县级以下国家机关、企业事业单位、街道办事处、村（居）民委员会、社会组织等作为立法联系点，深入听取基层群众和有关方面对法规草案和立法工作的意见，发挥民意直通车作用"⟩
theorem rule_acb76ce5812d_90 (e : Evidence) (f : String → Fact) :
    ((review check_acb76ce5812d_90 e).1 = .recorded ↔
      check_acb76ce5812d_90.verbs ≠ [] ∧ e.scope check_acb76ce5812d_90.context = .yes ∧
      e.sameSubject check_acb76ce5812d_90.subject = .yes ∧
      ∀ v ∈ check_acb76ce5812d_90.verbs, e.measure v check_acb76ce5812d_90.subject = .yes) ∧
    review check_acb76ce5812d_90 {e with outcome := f} = ((review check_acb76ce5812d_90 e).1, f check_acb76ce5812d_90.subject) :=
  ⟨recorded_iff check_acb76ce5812d_90 e, outcome_independent check_acb76ce5812d_90 e f⟩
example : tests check_acb76ce5812d_90 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286835b826e7
原文节选
第三十一条（节选）　地方铁路建设和运输营业实行安全生产责任制度和事故责任追究制度。
制度和政策行动的记录与成效分核
-/
def check_7f664a7cd69b_31 : Rule :=
  ⟨"地方铁路建设和运输营业", ["实行"], "安全生产责任制度和事故责任追究制度"⟩
theorem rule_7f664a7cd69b_31 (e : Evidence) (f : String → Fact) :
    ((review check_7f664a7cd69b_31 e).1 = .recorded ↔
      check_7f664a7cd69b_31.verbs ≠ [] ∧ e.scope check_7f664a7cd69b_31.context = .yes ∧
      e.sameSubject check_7f664a7cd69b_31.subject = .yes ∧
      ∀ v ∈ check_7f664a7cd69b_31.verbs, e.measure v check_7f664a7cd69b_31.subject = .yes) ∧
    review check_7f664a7cd69b_31 {e with outcome := f} = ((review check_7f664a7cd69b_31 e).1, f check_7f664a7cd69b_31.subject) :=
  ⟨recorded_iff check_7f664a7cd69b_31 e, outcome_independent check_7f664a7cd69b_31 e f⟩
example : tests check_7f664a7cd69b_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第二十九条（节选）　对资源高消耗、高污染行业依法实行差别化的价格政策。
制度和政策行动的记录与成效分核
-/
def check_72943cdb3206_29 : Rule :=
  ⟨"对资源高消耗、高污染行业依法", ["实行"], "差别化的价格政策"⟩
theorem rule_72943cdb3206_29 (e : Evidence) (f : String → Fact) :
    ((review check_72943cdb3206_29 e).1 = .recorded ↔
      check_72943cdb3206_29.verbs ≠ [] ∧ e.scope check_72943cdb3206_29.context = .yes ∧
      e.sameSubject check_72943cdb3206_29.subject = .yes ∧
      ∀ v ∈ check_72943cdb3206_29.verbs, e.measure v check_72943cdb3206_29.subject = .yes) ∧
    review check_72943cdb3206_29 {e with outcome := f} = ((review check_72943cdb3206_29 e).1, f check_72943cdb3206_29.subject) :=
  ⟨recorded_iff check_72943cdb3206_29 e, outcome_independent check_72943cdb3206_29 e f⟩
example : tests check_72943cdb3206_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963c9b93ad2d14
原文节选
第二十七条（节选）　代表根据本级人民代表大会常务委员会或者乡镇的人民代表大会主席团的安排，围绕经济社会发展和关系人民群众切身利益、社会普遍关注的重大问题、重大事项，以及本级人民代表大会常务委员会重点工作，开展专题调研。
制度和政策行动的记录与成效分核
-/
def check_ba99343dfed8_27 : Rule :=
  ⟨"代表根据本级人民代表大会常务委员会或者乡镇的人民代表大会主席团的安排，围绕经济社会发展和关系人民群众切身利益、社会普遍关注的重大问题、重大事项，以及本级人民代表大会常务委员会重点工作，", ["开展"], "专题调研"⟩
theorem rule_ba99343dfed8_27 (e : Evidence) (f : String → Fact) :
    ((review check_ba99343dfed8_27 e).1 = .recorded ↔
      check_ba99343dfed8_27.verbs ≠ [] ∧ e.scope check_ba99343dfed8_27.context = .yes ∧
      e.sameSubject check_ba99343dfed8_27.subject = .yes ∧
      ∀ v ∈ check_ba99343dfed8_27.verbs, e.measure v check_ba99343dfed8_27.subject = .yes) ∧
    review check_ba99343dfed8_27 {e with outcome := f} = ((review check_ba99343dfed8_27 e).1, f check_ba99343dfed8_27.subject) :=
  ⟨recorded_iff check_ba99343dfed8_27 e, outcome_independent check_ba99343dfed8_27 e f⟩
example : tests check_ba99343dfed8_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168974709580145
原文节选
第四条（节选）　县级以上红十字会依法设立理事会、监事会。
制度和政策行动的记录与成效分核
-/
def check_a338067dce67_4 : Rule :=
  ⟨"县级以上红十字会依法", ["设立"], "理事会、监事会"⟩
theorem rule_a338067dce67_4 (e : Evidence) (f : String → Fact) :
    ((review check_a338067dce67_4 e).1 = .recorded ↔
      check_a338067dce67_4.verbs ≠ [] ∧ e.scope check_a338067dce67_4.context = .yes ∧
      e.sameSubject check_a338067dce67_4.subject = .yes ∧
      ∀ v ∈ check_a338067dce67_4.verbs, e.measure v check_a338067dce67_4.subject = .yes) ∧
    review check_a338067dce67_4 {e with outcome := f} = ((review check_a338067dce67_4 e).1, f check_a338067dce67_4.subject) :=
  ⟨recorded_iff check_a338067dce67_4 e, outcome_independent check_a338067dce67_4 e f⟩
example : tests check_a338067dce67_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3073b7e186e
原文节选
第三条（节选）　平安建设工作坚持中国共产党的领导，坚持人民至上，贯彻落实总体国家安全观，坚持统筹发展和安全，坚持系统治理、依法治理、综合治理、源头治理和专项治理相结合。
制度和政策行动的记录与成效分核
-/
def check_64f30e7d3c81_3 : Rule :=
  ⟨"平安建设工作", ["坚持"], "中国共产党的领导，坚持人民至上，贯彻落实总体国家安全观，坚持统筹发展和安全，坚持系统治理、依法治理、综合治理、源头治理和专项治理相结合"⟩
theorem rule_64f30e7d3c81_3 (e : Evidence) (f : String → Fact) :
    ((review check_64f30e7d3c81_3 e).1 = .recorded ↔
      check_64f30e7d3c81_3.verbs ≠ [] ∧ e.scope check_64f30e7d3c81_3.context = .yes ∧
      e.sameSubject check_64f30e7d3c81_3.subject = .yes ∧
      ∀ v ∈ check_64f30e7d3c81_3.verbs, e.measure v check_64f30e7d3c81_3.subject = .yes) ∧
    review check_64f30e7d3c81_3 {e with outcome := f} = ((review check_64f30e7d3c81_3 e).1, f check_64f30e7d3c81_3.subject) :=
  ⟨recorded_iff check_64f30e7d3c81_3 e, outcome_independent check_64f30e7d3c81_3 e f⟩
example : tests check_64f30e7d3c81_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb0541834ea7
原文节选
第十三条（节选）　涉及国家安全或者重大利益需要保密的技术和国家实行许可证制度的技术进入技术市场，以及向境外出口技术或者向外商投资企业转让技术，按照国家有关规定执行。
制度和政策行动的记录与成效分核
-/
def check_e3ca36c8df5f_13 : Rule :=
  ⟨"涉及国家安全或者重大利益需要保密的技术和国家", ["实行"], "许可证制度的技术进入技术市场，以及向境外出口技术或者向外商投资企业转让技术，按照国家有关规定执行"⟩
theorem rule_e3ca36c8df5f_13 (e : Evidence) (f : String → Fact) :
    ((review check_e3ca36c8df5f_13 e).1 = .recorded ↔
      check_e3ca36c8df5f_13.verbs ≠ [] ∧ e.scope check_e3ca36c8df5f_13.context = .yes ∧
      e.sameSubject check_e3ca36c8df5f_13.subject = .yes ∧
      ∀ v ∈ check_e3ca36c8df5f_13.verbs, e.measure v check_e3ca36c8df5f_13.subject = .yes) ∧
    review check_e3ca36c8df5f_13 {e with outcome := f} = ((review check_e3ca36c8df5f_13 e).1, f check_e3ca36c8df5f_13.subject) :=
  ⟨recorded_iff check_e3ca36c8df5f_13 e, outcome_independent check_e3ca36c8df5f_13 e f⟩
example : tests check_e3ca36c8df5f_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ada367b5042b
原文节选
第四条（节选）　本省与北京市、天津市依托京津冀协同发展工作机制，制定京津冀一卡通发展规划、年度计划，共同研究相关重大事项和配套措施，汇集民生服务事项，推进跨区域业务协同，统一应用场景，拓展应用领域和范围。
制度和政策行动的记录与成效分核
-/
def check_e02e09e1c7c2_4 : Rule :=
  ⟨"本省与北京市、天津市依托京津冀协同发展工作机制，", ["制定"], "京津冀一卡通发展规划、年度计划，共同研究相关重大事项和配套措施，汇集民生服务事项，推进跨区域业务协同，统一应用场景，拓展应用领域和范围"⟩
theorem rule_e02e09e1c7c2_4 (e : Evidence) (f : String → Fact) :
    ((review check_e02e09e1c7c2_4 e).1 = .recorded ↔
      check_e02e09e1c7c2_4.verbs ≠ [] ∧ e.scope check_e02e09e1c7c2_4.context = .yes ∧
      e.sameSubject check_e02e09e1c7c2_4.subject = .yes ∧
      ∀ v ∈ check_e02e09e1c7c2_4.verbs, e.measure v check_e02e09e1c7c2_4.subject = .yes) ∧
    review check_e02e09e1c7c2_4 {e with outcome := f} = ((review check_e02e09e1c7c2_4 e).1, f check_e02e09e1c7c2_4.subject) :=
  ⟨recorded_iff check_e02e09e1c7c2_4 e, outcome_independent check_e02e09e1c7c2_4 e f⟩
example : tests check_e02e09e1c7c2_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ada367b5042b
原文节选
第十九条（节选）　本省与北京市、天津市共同推进京津冀一卡通和京津冀一网通办融合发展，推动电子社会保障卡二维码与政务服务码、其他行业码互通互认。
制度和政策行动的记录与成效分核
-/
def check_e02e09e1c7c2_19 : Rule :=
  ⟨"本省与北京市、天津市共同", ["推进"], "京津冀一卡通和京津冀一网通办融合发展，推动电子社会保障卡二维码与政务服务码、其他行业码互通互认"⟩
theorem rule_e02e09e1c7c2_19 (e : Evidence) (f : String → Fact) :
    ((review check_e02e09e1c7c2_19 e).1 = .recorded ↔
      check_e02e09e1c7c2_19.verbs ≠ [] ∧ e.scope check_e02e09e1c7c2_19.context = .yes ∧
      e.sameSubject check_e02e09e1c7c2_19.subject = .yes ∧
      ∀ v ∈ check_e02e09e1c7c2_19.verbs, e.measure v check_e02e09e1c7c2_19.subject = .yes) ∧
    review check_e02e09e1c7c2_19 {e with outcome := f} = ((review check_e02e09e1c7c2_19 e).1, f check_e02e09e1c7c2_19.subject) :=
  ⟨recorded_iff check_e02e09e1c7c2_19 e, outcome_independent check_e02e09e1c7c2_19 e f⟩
example : tests check_e02e09e1c7c2_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128767d9e3468
原文节选
第五条（节选）　各民族公民要互相信任，互相尊重，互相学习，互相帮助，加强团结，共同进步，自觉地维护国家统一和社会安定。
制度和政策行动的记录与成效分核
-/
def check_3a2385d78f22_5 : Rule :=
  ⟨"各民族公民要互相信任，互相尊重，互相学习，互相帮助，", ["加强"], "团结，共同进步，自觉地维护国家统一和社会安定"⟩
theorem rule_3a2385d78f22_5 (e : Evidence) (f : String → Fact) :
    ((review check_3a2385d78f22_5 e).1 = .recorded ↔
      check_3a2385d78f22_5.verbs ≠ [] ∧ e.scope check_3a2385d78f22_5.context = .yes ∧
      e.sameSubject check_3a2385d78f22_5.subject = .yes ∧
      ∀ v ∈ check_3a2385d78f22_5.verbs, e.measure v check_3a2385d78f22_5.subject = .yes) ∧
    review check_3a2385d78f22_5 {e with outcome := f} = ((review check_3a2385d78f22_5 e).1, f check_3a2385d78f22_5.subject) :=
  ⟨recorded_iff check_3a2385d78f22_5 e, outcome_independent check_3a2385d78f22_5 e f⟩
example : tests check_3a2385d78f22_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128767d9e3468
原文节选
第六条（节选）　散居少数民族要和其他民族一道，在中国共产党的领导下，在马克思列宁主义、毛泽东思想的指引下，坚持人民民主专政，坚持社会主义道路，坚持改革开放的方针，自力更生，艰苦奋斗，为国家的社会主义现代化建设作出贡献。
制度和政策行动的记录与成效分核
-/
def check_3a2385d78f22_6 : Rule :=
  ⟨"散居少数民族要和其他民族一道，在中国共产党的领导下，在马克思列宁主义、毛泽东思想的指引下，", ["坚持"], "人民民主专政，坚持社会主义道路，坚持改革开放的方针，自力更生，艰苦奋斗，为国家的社会主义现代化建设作出贡献"⟩
theorem rule_3a2385d78f22_6 (e : Evidence) (f : String → Fact) :
    ((review check_3a2385d78f22_6 e).1 = .recorded ↔
      check_3a2385d78f22_6.verbs ≠ [] ∧ e.scope check_3a2385d78f22_6.context = .yes ∧
      e.sameSubject check_3a2385d78f22_6.subject = .yes ∧
      ∀ v ∈ check_3a2385d78f22_6.verbs, e.measure v check_3a2385d78f22_6.subject = .yes) ∧
    review check_3a2385d78f22_6 {e with outcome := f} = ((review check_3a2385d78f22_6 e).1, f check_3a2385d78f22_6.subject) :=
  ⟨recorded_iff check_3a2385d78f22_6 e, outcome_independent check_3a2385d78f22_6 e f⟩
example : tests check_3a2385d78f22_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128767d9e3468
原文节选
第三十条（节选）　各级人民政府要重视散居少数民族人口较多地方的医疗卫生机构建设，培养少数民族医疗卫生人员，加强对地方病和多发病的防治，积极开展妇幼保健工作。
制度和政策行动的记录与成效分核
-/
def check_3a2385d78f22_30 : Rule :=
  ⟨"各级人民政府要重视散居少数民族人口较多地方的医疗卫生机构建设，培养少数民族医疗卫生人员，", ["加强"], "对地方病和多发病的防治，积极开展妇幼保健工作"⟩
theorem rule_3a2385d78f22_30 (e : Evidence) (f : String → Fact) :
    ((review check_3a2385d78f22_30 e).1 = .recorded ↔
      check_3a2385d78f22_30.verbs ≠ [] ∧ e.scope check_3a2385d78f22_30.context = .yes ∧
      e.sameSubject check_3a2385d78f22_30.subject = .yes ∧
      ∀ v ∈ check_3a2385d78f22_30.verbs, e.measure v check_3a2385d78f22_30.subject = .yes) ∧
    review check_3a2385d78f22_30 {e with outcome := f} = ((review check_3a2385d78f22_30 e).1, f check_3a2385d78f22_30.subject) :=
  ⟨recorded_iff check_3a2385d78f22_30 e, outcome_independent check_3a2385d78f22_30 e f⟩
example : tests check_3a2385d78f22_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153607f7e34b2
原文节选
第三十四条（节选）　本省与北京市、天津市共同建立机动车和非道路移动机械排放检验数据共享机制，将执行标准、排放监测、违法情况等信息共享，推动建立京津冀排放超标车辆信息平台，实现对排放超标车辆的协同监管。
制度和政策行动的记录与成效分核
-/
def check_a72f1bb9e6b2_34 : Rule :=
  ⟨"本省与北京市、天津市共同", ["建立"], "机动车和非道路移动机械排放检验数据共享机制，将执行标准、排放监测、违法情况等信息共享，推动建立京津冀排放超标车辆信息平台，实现对排放超标车辆的协同监管"⟩
theorem rule_a72f1bb9e6b2_34 (e : Evidence) (f : String → Fact) :
    ((review check_a72f1bb9e6b2_34 e).1 = .recorded ↔
      check_a72f1bb9e6b2_34.verbs ≠ [] ∧ e.scope check_a72f1bb9e6b2_34.context = .yes ∧
      e.sameSubject check_a72f1bb9e6b2_34.subject = .yes ∧
      ∀ v ∈ check_a72f1bb9e6b2_34.verbs, e.measure v check_a72f1bb9e6b2_34.subject = .yes) ∧
    review check_a72f1bb9e6b2_34 {e with outcome := f} = ((review check_a72f1bb9e6b2_34 e).1, f check_a72f1bb9e6b2_34.subject) :=
  ⟨recorded_iff check_a72f1bb9e6b2_34 e, outcome_independent check_a72f1bb9e6b2_34 e f⟩
example : tests check_a72f1bb9e6b2_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文节选
第四条（节选）　建立健全财务管理制度，管好用好集体资金和资产；
制度和政策行动的记录与成效分核
-/
def check_59bcded3f42a_4 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "财务管理制度，管好用好集体资金和资产"⟩
theorem rule_59bcded3f42a_4 (e : Evidence) (f : String → Fact) :
    ((review check_59bcded3f42a_4 e).1 = .recorded ↔
      check_59bcded3f42a_4.verbs ≠ [] ∧ e.scope check_59bcded3f42a_4.context = .yes ∧
      e.sameSubject check_59bcded3f42a_4.subject = .yes ∧
      ∀ v ∈ check_59bcded3f42a_4.verbs, e.measure v check_59bcded3f42a_4.subject = .yes) ∧
    review check_59bcded3f42a_4 {e with outcome := f} = ((review check_59bcded3f42a_4 e).1, f check_59bcded3f42a_4.subject) :=
  ⟨recorded_iff check_59bcded3f42a_4 e, outcome_independent check_59bcded3f42a_4 e f⟩
example : tests check_59bcded3f42a_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
原文节选
第二十九条（节选）　供水管理坚持统一调配，分级管理，保证重点，兼顾全面的原则，实行计划用水，科学用水，节约用水，有偿供水。
制度和政策行动的记录与成效分核
-/
def check_7c2b09fcee1e_29 : Rule :=
  ⟨"供水管理", ["坚持"], "统一调配，分级管理，保证重点，兼顾全面的原则，实行计划用水，科学用水，节约用水，有偿供水"⟩
theorem rule_7c2b09fcee1e_29 (e : Evidence) (f : String → Fact) :
    ((review check_7c2b09fcee1e_29 e).1 = .recorded ↔
      check_7c2b09fcee1e_29.verbs ≠ [] ∧ e.scope check_7c2b09fcee1e_29.context = .yes ∧
      e.sameSubject check_7c2b09fcee1e_29.subject = .yes ∧
      ∀ v ∈ check_7c2b09fcee1e_29.verbs, e.measure v check_7c2b09fcee1e_29.subject = .yes) ∧
    review check_7c2b09fcee1e_29 {e with outcome := f} = ((review check_7c2b09fcee1e_29 e).1, f check_7c2b09fcee1e_29.subject) :=
  ⟨recorded_iff check_7c2b09fcee1e_29 e, outcome_independent check_7c2b09fcee1e_29 e f⟩
example : tests check_7c2b09fcee1e_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff3137644f6
原文节选
第五十六条（节选）　本省在国家有关部门和海河流域管理机构的统筹指导下，与永定河流域上下游地区加强生态环境、自然资源、水文水资源、水土保持、气象、自然灾害等的联合监测和信息共享。
制度和政策行动的记录与成效分核
-/
def check_6f3c9167d9fc_56 : Rule :=
  ⟨"本省在国家有关部门和海河流域管理机构的统筹指导下，与永定河流域上下游地区", ["加强"], "生态环境、自然资源、水文水资源、水土保持、气象、自然灾害等的联合监测和信息共享"⟩
theorem rule_6f3c9167d9fc_56 (e : Evidence) (f : String → Fact) :
    ((review check_6f3c9167d9fc_56 e).1 = .recorded ↔
      check_6f3c9167d9fc_56.verbs ≠ [] ∧ e.scope check_6f3c9167d9fc_56.context = .yes ∧
      e.sameSubject check_6f3c9167d9fc_56.subject = .yes ∧
      ∀ v ∈ check_6f3c9167d9fc_56.verbs, e.measure v check_6f3c9167d9fc_56.subject = .yes) ∧
    review check_6f3c9167d9fc_56 {e with outcome := f} = ((review check_6f3c9167d9fc_56 e).1, f check_6f3c9167d9fc_56.subject) :=
  ⟨recorded_iff check_6f3c9167d9fc_56 e, outcome_independent check_6f3c9167d9fc_56 e f⟩
example : tests check_6f3c9167d9fc_56 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe34e53f53
原文节选
第十条（节选）　公安边防机关对出海边防证件实行年度审验制度。
制度和政策行动的记录与成效分核
-/
def check_5fe9abf6c46b_10 : Rule :=
  ⟨"公安边防机关对出海边防证件", ["实行"], "年度审验制度"⟩
theorem rule_5fe9abf6c46b_10 (e : Evidence) (f : String → Fact) :
    ((review check_5fe9abf6c46b_10 e).1 = .recorded ↔
      check_5fe9abf6c46b_10.verbs ≠ [] ∧ e.scope check_5fe9abf6c46b_10.context = .yes ∧
      e.sameSubject check_5fe9abf6c46b_10.subject = .yes ∧
      ∀ v ∈ check_5fe9abf6c46b_10.verbs, e.measure v check_5fe9abf6c46b_10.subject = .yes) ∧
    review check_5fe9abf6c46b_10 {e with outcome := f} = ((review check_5fe9abf6c46b_10 e).1, f check_5fe9abf6c46b_10.subject) :=
  ⟨recorded_iff check_5fe9abf6c46b_10 e, outcome_independent check_5fe9abf6c46b_10 e f⟩
example : tests check_5fe9abf6c46b_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15358702937c1
原文节选
第三条（节选）　法治宣传教育坚持中国共产党的领导，坚持以人民为中心、服务大局、守正创新，坚持与依法治理、法治实践相融合，坚持依法治国和以德治国相结合，坚持依法治国和依规治党有机统一，践行社会主义核心价值观，健全党委领导、人大监督、政府主导、各方协同、社会参与的工作机制。
制度和政策行动的记录与成效分核
-/
def check_413d8c4abd9b_3 : Rule :=
  ⟨"法治宣传教育", ["坚持"], "中国共产党的领导，坚持以人民为中心、服务大局、守正创新，坚持与依法治理、法治实践相融合，坚持依法治国和以德治国相结合，坚持依法治国和依规治党有机统一，践行社会主义核心价值观，健全党委领导、人大监督、政府主导、各方协同、社会参与的工作机制"⟩
theorem rule_413d8c4abd9b_3 (e : Evidence) (f : String → Fact) :
    ((review check_413d8c4abd9b_3 e).1 = .recorded ↔
      check_413d8c4abd9b_3.verbs ≠ [] ∧ e.scope check_413d8c4abd9b_3.context = .yes ∧
      e.sameSubject check_413d8c4abd9b_3.subject = .yes ∧
      ∀ v ∈ check_413d8c4abd9b_3.verbs, e.measure v check_413d8c4abd9b_3.subject = .yes) ∧
    review check_413d8c4abd9b_3 {e with outcome := f} = ((review check_413d8c4abd9b_3 e).1, f check_413d8c4abd9b_3.subject) :=
  ⟨recorded_iff check_413d8c4abd9b_3 e, outcome_independent check_413d8c4abd9b_3 e f⟩
example : tests check_413d8c4abd9b_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542
原文节选
第十九条（节选）　实行亲体定期更新制度。
制度和政策行动的记录与成效分核
-/
def check_02a90266dee8_19 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "亲体定期更新制度"⟩
theorem rule_02a90266dee8_19 (e : Evidence) (f : String → Fact) :
    ((review check_02a90266dee8_19 e).1 = .recorded ↔
      check_02a90266dee8_19.verbs ≠ [] ∧ e.scope check_02a90266dee8_19.context = .yes ∧
      e.sameSubject check_02a90266dee8_19.subject = .yes ∧
      ∀ v ∈ check_02a90266dee8_19.verbs, e.measure v check_02a90266dee8_19.subject = .yes) ∧
    review check_02a90266dee8_19 {e with outcome := f} = ((review check_02a90266dee8_19 e).1, f check_02a90266dee8_19.subject) :=
  ⟨recorded_iff check_02a90266dee8_19 e, outcome_independent check_02a90266dee8_19 e f⟩
example : tests check_02a90266dee8_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文节选
第三条（节选）　鼓励用于个人自食的畜禽在定点屠宰厂（点）进行屠宰。
制度和政策行动的记录与成效分核
-/
def check_66b50374a6d6_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "用于个人自食的畜禽在定点屠宰厂（点）进行屠宰"⟩
theorem rule_66b50374a6d6_3 (e : Evidence) (f : String → Fact) :
    ((review check_66b50374a6d6_3 e).1 = .recorded ↔
      check_66b50374a6d6_3.verbs ≠ [] ∧ e.scope check_66b50374a6d6_3.context = .yes ∧
      e.sameSubject check_66b50374a6d6_3.subject = .yes ∧
      ∀ v ∈ check_66b50374a6d6_3.verbs, e.measure v check_66b50374a6d6_3.subject = .yes) ∧
    review check_66b50374a6d6_3 {e with outcome := f} = ((review check_66b50374a6d6_3 e).1, f check_66b50374a6d6_3.subject) :=
  ⟨recorded_iff check_66b50374a6d6_3 e, outcome_independent check_66b50374a6d6_3 e f⟩
example : tests check_66b50374a6d6_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
原文节选
第四条（节选）　矿产资源的勘查、开发实行统一规划、合理布局、综合勘查、合理开采和综合利用的方针，坚持开发利用与保护并重的原则。
制度和政策行动的记录与成效分核
-/
def check_b5e7776a47e1_4 : Rule :=
  ⟨"矿产资源的勘查、开发", ["实行"], "统一规划、合理布局、综合勘查、合理开采和综合利用的方针，坚持开发利用与保护并重的原则"⟩
theorem rule_b5e7776a47e1_4 (e : Evidence) (f : String → Fact) :
    ((review check_b5e7776a47e1_4 e).1 = .recorded ↔
      check_b5e7776a47e1_4.verbs ≠ [] ∧ e.scope check_b5e7776a47e1_4.context = .yes ∧
      e.sameSubject check_b5e7776a47e1_4.subject = .yes ∧
      ∀ v ∈ check_b5e7776a47e1_4.verbs, e.measure v check_b5e7776a47e1_4.subject = .yes) ∧
    review check_b5e7776a47e1_4 {e with outcome := f} = ((review check_b5e7776a47e1_4 e).1, f check_b5e7776a47e1_4.subject) :=
  ⟨recorded_iff check_b5e7776a47e1_4 e, outcome_independent check_b5e7776a47e1_4 e f⟩
example : tests check_b5e7776a47e1_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0c42d3088
原文节选
第四条（节选）　科普工作的内容是传播科学思想、科学方法，普及科学和技术知识；
制度和政策行动的记录与成效分核
-/
def check_a84fe293e96d_4 : Rule :=
  ⟨"科普工作的内容是传播科学思想、科学方法，", ["普及"], "科学和技术知识"⟩
theorem rule_a84fe293e96d_4 (e : Evidence) (f : String → Fact) :
    ((review check_a84fe293e96d_4 e).1 = .recorded ↔
      check_a84fe293e96d_4.verbs ≠ [] ∧ e.scope check_a84fe293e96d_4.context = .yes ∧
      e.sameSubject check_a84fe293e96d_4.subject = .yes ∧
      ∀ v ∈ check_a84fe293e96d_4.verbs, e.measure v check_a84fe293e96d_4.subject = .yes) ∧
    review check_a84fe293e96d_4 {e with outcome := f} = ((review check_a84fe293e96d_4 e).1, f check_a84fe293e96d_4.subject) :=
  ⟨recorded_iff check_a84fe293e96d_4 e, outcome_independent check_a84fe293e96d_4 e f⟩
example : tests check_a84fe293e96d_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省租赁房屋治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda66cde260f7
原文节选
第三条（节选）　租赁房屋治安管理工作实行房屋管理与人口管理相结合，坚持源头预防、部门协同、属地管理、综合治理的原则。
制度和政策行动的记录与成效分核
-/
def check_4158a3f5597b_3 : Rule :=
  ⟨"租赁房屋治安管理工作", ["实行"], "房屋管理与人口管理相结合，坚持源头预防、部门协同、属地管理、综合治理的原则"⟩
theorem rule_4158a3f5597b_3 (e : Evidence) (f : String → Fact) :
    ((review check_4158a3f5597b_3 e).1 = .recorded ↔
      check_4158a3f5597b_3.verbs ≠ [] ∧ e.scope check_4158a3f5597b_3.context = .yes ∧
      e.sameSubject check_4158a3f5597b_3.subject = .yes ∧
      ∀ v ∈ check_4158a3f5597b_3.verbs, e.measure v check_4158a3f5597b_3.subject = .yes) ∧
    review check_4158a3f5597b_3 {e with outcome := f} = ((review check_4158a3f5597b_3 e).1, f check_4158a3f5597b_3.subject) :=
  ⟨recorded_iff check_4158a3f5597b_3 e, outcome_independent check_4158a3f5597b_3 e f⟩
example : tests check_4158a3f5597b_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a71f06060860
原文节选
第九条（节选）　每年农历九月初九老年节所在公历月为敬老月，鼓励社会各界集中开展孝老、敬老、助老活动。
制度和政策行动的记录与成效分核
-/
def check_278e2a2c3dd0_9 : Rule :=
  ⟨"每年农历九月初九老年节所在公历月为敬老月，", ["鼓励"], "社会各界集中开展孝老、敬老、助老活动"⟩
theorem rule_278e2a2c3dd0_9 (e : Evidence) (f : String → Fact) :
    ((review check_278e2a2c3dd0_9 e).1 = .recorded ↔
      check_278e2a2c3dd0_9.verbs ≠ [] ∧ e.scope check_278e2a2c3dd0_9.context = .yes ∧
      e.sameSubject check_278e2a2c3dd0_9.subject = .yes ∧
      ∀ v ∈ check_278e2a2c3dd0_9.verbs, e.measure v check_278e2a2c3dd0_9.subject = .yes) ∧
    review check_278e2a2c3dd0_9 {e with outcome := f} = ((review check_278e2a2c3dd0_9 e).1, f check_278e2a2c3dd0_9.subject) :=
  ⟨recorded_iff check_278e2a2c3dd0_9 e, outcome_independent check_278e2a2c3dd0_9 e f⟩
example : tests check_278e2a2c3dd0_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc106f8142d74
原文节选
第十五条（节选）　定期组织行政执法部门开展行政执法案卷评查，根据评查情况提出改进执法工作意见。
制度和政策行动的记录与成效分核
-/
def check_a9b7f9daf9b9_15 : Rule :=
  ⟨"定期组织行政执法部门", ["开展"], "行政执法案卷评查，根据评查情况提出改进执法工作意见"⟩
theorem rule_a9b7f9daf9b9_15 (e : Evidence) (f : String → Fact) :
    ((review check_a9b7f9daf9b9_15 e).1 = .recorded ↔
      check_a9b7f9daf9b9_15.verbs ≠ [] ∧ e.scope check_a9b7f9daf9b9_15.context = .yes ∧
      e.sameSubject check_a9b7f9daf9b9_15.subject = .yes ∧
      ∀ v ∈ check_a9b7f9daf9b9_15.verbs, e.measure v check_a9b7f9daf9b9_15.subject = .yes) ∧
    review check_a9b7f9daf9b9_15 {e with outcome := f} = ((review check_a9b7f9daf9b9_15 e).1, f check_a9b7f9daf9b9_15.subject) :=
  ⟨recorded_iff check_a9b7f9daf9b9_15 e, outcome_independent check_a9b7f9daf9b9_15 e f⟩
example : tests check_a9b7f9daf9b9_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省非煤矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e4a20a228e3
原文节选
第三十三条（节选）　企业治理责任主体灭失或者不明非煤矿山综合治理，坚持因地制宜，通过修复绿化、转型利用、自然恢复等措施进行。
制度和政策行动的记录与成效分核
-/
def check_7508e01623e8_33 : Rule :=
  ⟨"企业治理责任主体灭失或者不明非煤矿山综合治理，", ["坚持"], "因地制宜，通过修复绿化、转型利用、自然恢复等措施进行"⟩
theorem rule_7508e01623e8_33 (e : Evidence) (f : String → Fact) :
    ((review check_7508e01623e8_33 e).1 = .recorded ↔
      check_7508e01623e8_33.verbs ≠ [] ∧ e.scope check_7508e01623e8_33.context = .yes ∧
      e.sameSubject check_7508e01623e8_33.subject = .yes ∧
      ∀ v ∈ check_7508e01623e8_33.verbs, e.measure v check_7508e01623e8_33.subject = .yes) ∧
    review check_7508e01623e8_33 {e with outcome := f} = ((review check_7508e01623e8_33 e).1, f check_7508e01623e8_33.subject) :=
  ⟨recorded_iff check_7508e01623e8_33 e, outcome_independent check_7508e01623e8_33 e f⟩
example : tests check_7508e01623e8_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第九条（节选）　本省建立健全部门协同、基层联动、社会支持、公众参与的预防未成年人犯罪工作协同支持体系，加强对未成年人违法犯罪的预防和治理，提高预防未成年人犯罪工作的专业化、规范化、社会化、数智化水平。
制度和政策行动的记录与成效分核
-/
def check_b7359f663cf3_9 : Rule :=
  ⟨"本省", ["建立健全"], "部门协同、基层联动、社会支持、公众参与的预防未成年人犯罪工作协同支持体系，加强对未成年人违法犯罪的预防和治理，提高预防未成年人犯罪工作的专业化、规范化、社会化、数智化水平"⟩
theorem rule_b7359f663cf3_9 (e : Evidence) (f : String → Fact) :
    ((review check_b7359f663cf3_9 e).1 = .recorded ↔
      check_b7359f663cf3_9.verbs ≠ [] ∧ e.scope check_b7359f663cf3_9.context = .yes ∧
      e.sameSubject check_b7359f663cf3_9.subject = .yes ∧
      ∀ v ∈ check_b7359f663cf3_9.verbs, e.measure v check_b7359f663cf3_9.subject = .yes) ∧
    review check_b7359f663cf3_9 {e with outcome := f} = ((review check_b7359f663cf3_9 e).1, f check_b7359f663cf3_9.subject) :=
  ⟨recorded_iff check_b7359f663cf3_9 e, outcome_independent check_b7359f663cf3_9 e f⟩
example : tests check_b7359f663cf3_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
