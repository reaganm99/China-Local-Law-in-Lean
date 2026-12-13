import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b50bf9bf977e4
原文节选
第十二条（节选）　自治区人民政府设立专利奖，对在自治区内产生较好经济效益和社会效益的专利权人和有重大贡献的专利发明人或者设计人给予奖励。
地方行动与政策成效分开记录
-/
def check_732d5ae21aba_12 : Rule :=
  ⟨"自治区人民政府", ["设立"], "专利奖，对在自治区内产生较好经济效益和社会效益的专利权人和有重大贡献的专利发明人或者设计人给予奖励"⟩
theorem rule_732d5ae21aba_12 (e : Evidence) (f : String → Fact) :
    ((review check_732d5ae21aba_12 e).1 = .recorded ↔
      check_732d5ae21aba_12.verbs ≠ [] ∧ e.scope check_732d5ae21aba_12.context = .yes ∧
      e.sameSubject check_732d5ae21aba_12.subject = .yes ∧
      ∀ v ∈ check_732d5ae21aba_12.verbs, e.measure v check_732d5ae21aba_12.subject = .yes) ∧
    review check_732d5ae21aba_12 {e with outcome := f} = ((review check_732d5ae21aba_12 e).1, f check_732d5ae21aba_12.subject) :=
  ⟨recorded_iff check_732d5ae21aba_12 e, outcome_independent check_732d5ae21aba_12 e f⟩
example : tests check_732d5ae21aba_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b75248a1d6d
原文节选
第三条（节选）　自治区采取措施，加大对蒙医药传承创新、应用发展和人才培养的扶持力度，加强蒙医医疗机构和医师队伍建设，促进和规范蒙医药事业发展。
地方行动与政策成效分开记录
-/
def check_ee63266b09b3_3 : Rule :=
  ⟨"自治区", ["采取"], "措施，加大对蒙医药传承创新、应用发展和人才培养的扶持力度，加强蒙医医疗机构和医师队伍建设，促进和规范蒙医药事业发展"⟩
theorem rule_ee63266b09b3_3 (e : Evidence) (f : String → Fact) :
    ((review check_ee63266b09b3_3 e).1 = .recorded ↔
      check_ee63266b09b3_3.verbs ≠ [] ∧ e.scope check_ee63266b09b3_3.context = .yes ∧
      e.sameSubject check_ee63266b09b3_3.subject = .yes ∧
      ∀ v ∈ check_ee63266b09b3_3.verbs, e.measure v check_ee63266b09b3_3.subject = .yes) ∧
    review check_ee63266b09b3_3 {e with outcome := f} = ((review check_ee63266b09b3_3 e).1, f check_ee63266b09b3_3.subject) :=
  ⟨recorded_iff check_ee63266b09b3_3 e, outcome_independent check_ee63266b09b3_3 e f⟩
example : tests check_ee63266b09b3_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae35a4a623b2
原文节选
第三条（节选）　自治区优化人才发展布局，融入国家人才战略布局，建设区域人才中心和创新高地，打造开放包容的内引外联人才工作格局，构建务实高效的引育留用人才工作体系，凝聚齐抓共管的人才工作合力，为自治区经济社会高质量发展提供有力人才保障。
地方行动与政策成效分开记录
-/
def check_1ae0a7d47f2d_3 : Rule :=
  ⟨"自治区", ["优化"], "人才发展布局，融入国家人才战略布局，建设区域人才中心和创新高地，打造开放包容的内引外联人才工作格局，构建务实高效的引育留用人才工作体系，凝聚齐抓共管的人才工作合力，为自治区经济社会高质量发展提供有力人才保障"⟩
theorem rule_1ae0a7d47f2d_3 (e : Evidence) (f : String → Fact) :
    ((review check_1ae0a7d47f2d_3 e).1 = .recorded ↔
      check_1ae0a7d47f2d_3.verbs ≠ [] ∧ e.scope check_1ae0a7d47f2d_3.context = .yes ∧
      e.sameSubject check_1ae0a7d47f2d_3.subject = .yes ∧
      ∀ v ∈ check_1ae0a7d47f2d_3.verbs, e.measure v check_1ae0a7d47f2d_3.subject = .yes) ∧
    review check_1ae0a7d47f2d_3 {e with outcome := f} = ((review check_1ae0a7d47f2d_3 e).1, f check_1ae0a7d47f2d_3.subject) :=
  ⟨recorded_iff check_1ae0a7d47f2d_3 e, outcome_independent check_1ae0a7d47f2d_3 e f⟩
example : tests check_1ae0a7d47f2d_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae35a4a623b2
原文节选
第五十二条（节选）　建立健全以信任为基础的人才使用机制和支持创新创业容错免责机制。
地方行动与政策成效分开记录
-/
def check_1ae0a7d47f2d_52 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "以信任为基础的人才使用机制和支持创新创业容错免责机制"⟩
theorem rule_1ae0a7d47f2d_52 (e : Evidence) (f : String → Fact) :
    ((review check_1ae0a7d47f2d_52 e).1 = .recorded ↔
      check_1ae0a7d47f2d_52.verbs ≠ [] ∧ e.scope check_1ae0a7d47f2d_52.context = .yes ∧
      e.sameSubject check_1ae0a7d47f2d_52.subject = .yes ∧
      ∀ v ∈ check_1ae0a7d47f2d_52.verbs, e.measure v check_1ae0a7d47f2d_52.subject = .yes) ∧
    review check_1ae0a7d47f2d_52 {e with outcome := f} = ((review check_1ae0a7d47f2d_52 e).1, f check_1ae0a7d47f2d_52.subject) :=
  ⟨recorded_iff check_1ae0a7d47f2d_52 e, outcome_independent check_1ae0a7d47f2d_52 e f⟩
example : tests check_1ae0a7d47f2d_52 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae35a4a623b2
原文节选
第五十五条（节选）　建立健全领导干部联系服务专家制度，加强与各方面优秀人才的联系交流，听取意见建议，帮助解决实际困难。
地方行动与政策成效分开记录
-/
def check_1ae0a7d47f2d_55 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "领导干部联系服务专家制度，加强与各方面优秀人才的联系交流，听取意见建议，帮助解决实际困难"⟩
theorem rule_1ae0a7d47f2d_55 (e : Evidence) (f : String → Fact) :
    ((review check_1ae0a7d47f2d_55 e).1 = .recorded ↔
      check_1ae0a7d47f2d_55.verbs ≠ [] ∧ e.scope check_1ae0a7d47f2d_55.context = .yes ∧
      e.sameSubject check_1ae0a7d47f2d_55.subject = .yes ∧
      ∀ v ∈ check_1ae0a7d47f2d_55.verbs, e.measure v check_1ae0a7d47f2d_55.subject = .yes) ∧
    review check_1ae0a7d47f2d_55 {e with outcome := f} = ((review check_1ae0a7d47f2d_55 e).1, f check_1ae0a7d47f2d_55.subject) :=
  ⟨recorded_iff check_1ae0a7d47f2d_55 e, outcome_independent check_1ae0a7d47f2d_55 e f⟩
example : tests check_1ae0a7d47f2d_55 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第三条（节选）　常务委员会坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持中国共产党领导、人民当家作主、依法治国有机统一，发展社会主义民主，健全社会主义法治，保障和促进自治区的社会主义物质文明、政治文明、精神文明、社会文明、生态文明协调发展。
地方行动与政策成效分开记录
-/
def check_3f6593e7d9cb_3 : Rule :=
  ⟨"常务委员会", ["坚持"], "以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持中国共产党领导、人民当家作主、依法治国有机统一，发展社会主义民主，健全社会主义法治，保障和促进自治区的社会主义物质文明、政治文明、精神文明、社会文明、生态文明协调发展"⟩
theorem rule_3f6593e7d9cb_3 (e : Evidence) (f : String → Fact) :
    ((review check_3f6593e7d9cb_3 e).1 = .recorded ↔
      check_3f6593e7d9cb_3.verbs ≠ [] ∧ e.scope check_3f6593e7d9cb_3.context = .yes ∧
      e.sameSubject check_3f6593e7d9cb_3.subject = .yes ∧
      ∀ v ∈ check_3f6593e7d9cb_3.verbs, e.measure v check_3f6593e7d9cb_3.subject = .yes) ∧
    review check_3f6593e7d9cb_3 {e with outcome := f} = ((review check_3f6593e7d9cb_3 e).1, f check_3f6593e7d9cb_3.subject) :=
  ⟨recorded_iff check_3f6593e7d9cb_3 e, outcome_independent check_3f6593e7d9cb_3 e f⟩
example : tests check_3f6593e7d9cb_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a1fa41530b
原文节选
第二条（节选）　常务委员会坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，依照法定职权和法定程序举行会议、开展工作。
地方行动与政策成效分开记录
-/
def check_b034799a37f9_2 : Rule :=
  ⟨"常务委员会", ["坚持"], "中国共产党的领导，以铸牢中华民族共同体意识为主线，依照法定职权和法定程序举行会议、开展工作"⟩
theorem rule_b034799a37f9_2 (e : Evidence) (f : String → Fact) :
    ((review check_b034799a37f9_2 e).1 = .recorded ↔
      check_b034799a37f9_2.verbs ≠ [] ∧ e.scope check_b034799a37f9_2.context = .yes ∧
      e.sameSubject check_b034799a37f9_2.subject = .yes ∧
      ∀ v ∈ check_b034799a37f9_2.verbs, e.measure v check_b034799a37f9_2.subject = .yes) ∧
    review check_b034799a37f9_2 {e with outcome := f} = ((review check_b034799a37f9_2 e).1, f check_b034799a37f9_2.subject) :=
  ⟨recorded_iff check_b034799a37f9_2 e, outcome_independent check_b034799a37f9_2 e f⟩
example : tests check_b034799a37f9_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第三条（节选）　自治区人民代表大会坚持以人民为中心，坚持全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督。
地方行动与政策成效分开记录
-/
def check_f3c0ede61e6b_3 : Rule :=
  ⟨"自治区人民代表大会", ["坚持"], "以人民为中心，坚持全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督"⟩
theorem rule_f3c0ede61e6b_3 (e : Evidence) (f : String → Fact) :
    ((review check_f3c0ede61e6b_3 e).1 = .recorded ↔
      check_f3c0ede61e6b_3.verbs ≠ [] ∧ e.scope check_f3c0ede61e6b_3.context = .yes ∧
      e.sameSubject check_f3c0ede61e6b_3.subject = .yes ∧
      ∀ v ∈ check_f3c0ede61e6b_3.verbs, e.measure v check_f3c0ede61e6b_3.subject = .yes) ∧
    review check_f3c0ede61e6b_3 {e with outcome := f} = ((review check_f3c0ede61e6b_3 e).1, f check_f3c0ede61e6b_3.subject) :=
  ⟨recorded_iff check_f3c0ede61e6b_3 e, outcome_independent check_f3c0ede61e6b_3 e f⟩
example : tests check_f3c0ede61e6b_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a18538f72f6e
原文节选
第十一条（节选）　鼓励嘎查村基层党组织成员、嘎查村民委员会成员，农牧民专业合作社负责人、农牧业企业负责人、返乡创业人员等加入基层供销合作社，依照法定程序参选基层供销合作社负责人。
地方行动与政策成效分开记录
-/
def check_a4a016223cd9_11 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "嘎查村基层党组织成员、嘎查村民委员会成员，农牧民专业合作社负责人、农牧业企业负责人、返乡创业人员等加入基层供销合作社，依照法定程序参选基层供销合作社负责人"⟩
theorem rule_a4a016223cd9_11 (e : Evidence) (f : String → Fact) :
    ((review check_a4a016223cd9_11 e).1 = .recorded ↔
      check_a4a016223cd9_11.verbs ≠ [] ∧ e.scope check_a4a016223cd9_11.context = .yes ∧
      e.sameSubject check_a4a016223cd9_11.subject = .yes ∧
      ∀ v ∈ check_a4a016223cd9_11.verbs, e.measure v check_a4a016223cd9_11.subject = .yes) ∧
    review check_a4a016223cd9_11 {e with outcome := f} = ((review check_a4a016223cd9_11 e).1, f check_a4a016223cd9_11.subject) :=
  ⟨recorded_iff check_a4a016223cd9_11 e, outcome_independent check_a4a016223cd9_11 e f⟩
example : tests check_a4a016223cd9_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第十二条（节选）　推动理想信念教育常态化，开展党的民族理论、政策学习宣传，加强党史、新中国史、改革开放史、社会主义发展史教育，加强爱国主义、集体主义、社会主义教育，增强各族群众国家意识、公民意识、法治意识，巩固各族群众团结奋斗的共同思想基础。
地方行动与政策成效分开记录
-/
def check_097263a8fa0a_12 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "理想信念教育常态化，开展党的民族理论、政策学习宣传，加强党史、新中国史、改革开放史、社会主义发展史教育，加强爱国主义、集体主义、社会主义教育，增强各族群众国家意识、公民意识、法治意识，巩固各族群众团结奋斗的共同思想基础"⟩
theorem rule_097263a8fa0a_12 (e : Evidence) (f : String → Fact) :
    ((review check_097263a8fa0a_12 e).1 = .recorded ↔
      check_097263a8fa0a_12.verbs ≠ [] ∧ e.scope check_097263a8fa0a_12.context = .yes ∧
      e.sameSubject check_097263a8fa0a_12.subject = .yes ∧
      ∀ v ∈ check_097263a8fa0a_12.verbs, e.measure v check_097263a8fa0a_12.subject = .yes) ∧
    review check_097263a8fa0a_12 {e with outcome := f} = ((review check_097263a8fa0a_12 e).1, f check_097263a8fa0a_12.subject) :=
  ⟨recorded_iff check_097263a8fa0a_12 e, outcome_independent check_097263a8fa0a_12 e f⟩
example : tests check_097263a8fa0a_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第十五条（节选）　推动中华优秀传统文化教育常态化，把中华优秀传统文化融入思想道德教育、文化知识教育、艺术体育教育、社会实践教育，贯穿于学前教育、初等教育、中等教育、高等教育、职业教育、继续教育全过程。
地方行动与政策成效分开记录
-/
def check_097263a8fa0a_15 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "中华优秀传统文化教育常态化，把中华优秀传统文化融入思想道德教育、文化知识教育、艺术体育教育、社会实践教育，贯穿于学前教育、初等教育、中等教育、高等教育、职业教育、继续教育全过程"⟩
theorem rule_097263a8fa0a_15 (e : Evidence) (f : String → Fact) :
    ((review check_097263a8fa0a_15 e).1 = .recorded ↔
      check_097263a8fa0a_15.verbs ≠ [] ∧ e.scope check_097263a8fa0a_15.context = .yes ∧
      e.sameSubject check_097263a8fa0a_15.subject = .yes ∧
      ∀ v ∈ check_097263a8fa0a_15.verbs, e.measure v check_097263a8fa0a_15.subject = .yes) ∧
    review check_097263a8fa0a_15 {e with outcome := f} = ((review check_097263a8fa0a_15 e).1, f check_097263a8fa0a_15.subject) :=
  ⟨recorded_iff check_097263a8fa0a_15 e, outcome_independent check_097263a8fa0a_15 e f⟩
example : tests check_097263a8fa0a_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第十六条（节选）　弘扬中华民族以爱国主义为核心的团结统一、爱好和平、勤劳勇敢、自强不息的伟大民族精神。
地方行动与政策成效分开记录
-/
def check_097263a8fa0a_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["弘扬"], "中华民族以爱国主义为核心的团结统一、爱好和平、勤劳勇敢、自强不息的伟大民族精神"⟩
theorem rule_097263a8fa0a_16 (e : Evidence) (f : String → Fact) :
    ((review check_097263a8fa0a_16 e).1 = .recorded ↔
      check_097263a8fa0a_16.verbs ≠ [] ∧ e.scope check_097263a8fa0a_16.context = .yes ∧
      e.sameSubject check_097263a8fa0a_16.subject = .yes ∧
      ∀ v ∈ check_097263a8fa0a_16.verbs, e.measure v check_097263a8fa0a_16.subject = .yes) ∧
    review check_097263a8fa0a_16 {e with outcome := f} = ((review check_097263a8fa0a_16 e).1, f check_097263a8fa0a_16.subject) :=
  ⟨recorded_iff check_097263a8fa0a_16 e, outcome_independent check_097263a8fa0a_16 e f⟩
example : tests check_097263a8fa0a_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第十七条（节选）　弘扬吃苦耐劳、一往无前、不达目的绝不罢休的蒙古马精神，凝聚和激励各族群众同心同德、艰苦奋斗、开拓进取，共同守卫祖国北疆，共同创造美好生活。
地方行动与政策成效分开记录
-/
def check_097263a8fa0a_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["弘扬"], "吃苦耐劳、一往无前、不达目的绝不罢休的蒙古马精神，凝聚和激励各族群众同心同德、艰苦奋斗、开拓进取，共同守卫祖国北疆，共同创造美好生活"⟩
theorem rule_097263a8fa0a_17 (e : Evidence) (f : String → Fact) :
    ((review check_097263a8fa0a_17 e).1 = .recorded ↔
      check_097263a8fa0a_17.verbs ≠ [] ∧ e.scope check_097263a8fa0a_17.context = .yes ∧
      e.sameSubject check_097263a8fa0a_17.subject = .yes ∧
      ∀ v ∈ check_097263a8fa0a_17.verbs, e.measure v check_097263a8fa0a_17.subject = .yes) ∧
    review check_097263a8fa0a_17 {e with outcome := f} = ((review check_097263a8fa0a_17 e).1, f check_097263a8fa0a_17.subject) :=
  ⟨recorded_iff check_097263a8fa0a_17 e, outcome_independent check_097263a8fa0a_17 e f⟩
example : tests check_097263a8fa0a_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第十八条（节选）　弘扬乌兰牧骑精神，坚持深入基层、艰苦奋斗、守望相助、甘于奉献的优良传统，坚持文艺为人民服务、为社会主义服务，创造更多具有鲜明时代特色、民族特色的文化品牌，繁荣发展文化事业和文化产业，发挥文化引领风尚、服务人民、服务社会、推动发展的作用。
地方行动与政策成效分开记录
-/
def check_097263a8fa0a_18 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["弘扬"], "乌兰牧骑精神，坚持深入基层、艰苦奋斗、守望相助、甘于奉献的优良传统，坚持文艺为人民服务、为社会主义服务，创造更多具有鲜明时代特色、民族特色的文化品牌，繁荣发展文化事业和文化产业，发挥文化引领风尚、服务人民、服务社会、推动发展的作用"⟩
theorem rule_097263a8fa0a_18 (e : Evidence) (f : String → Fact) :
    ((review check_097263a8fa0a_18 e).1 = .recorded ↔
      check_097263a8fa0a_18.verbs ≠ [] ∧ e.scope check_097263a8fa0a_18.context = .yes ∧
      e.sameSubject check_097263a8fa0a_18.subject = .yes ∧
      ∀ v ∈ check_097263a8fa0a_18.verbs, e.measure v check_097263a8fa0a_18.subject = .yes) ∧
    review check_097263a8fa0a_18 {e with outcome := f} = ((review check_097263a8fa0a_18 e).1, f check_097263a8fa0a_18.subject) :=
  ⟨recorded_iff check_097263a8fa0a_18 e, outcome_independent check_097263a8fa0a_18 e f⟩
example : tests check_097263a8fa0a_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第二十条（节选）　加强反映祖国统一、民族交往交流交融、革命历史的遗址和文物的保护。
地方行动与政策成效分开记录
-/
def check_097263a8fa0a_20 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "反映祖国统一、民族交往交流交融、革命历史的遗址和文物的保护"⟩
theorem rule_097263a8fa0a_20 (e : Evidence) (f : String → Fact) :
    ((review check_097263a8fa0a_20 e).1 = .recorded ↔
      check_097263a8fa0a_20.verbs ≠ [] ∧ e.scope check_097263a8fa0a_20.context = .yes ∧
      e.sameSubject check_097263a8fa0a_20.subject = .yes ∧
      ∀ v ∈ check_097263a8fa0a_20.verbs, e.measure v check_097263a8fa0a_20.subject = .yes) ∧
    review check_097263a8fa0a_20 {e with outcome := f} = ((review check_097263a8fa0a_20 e).1, f check_097263a8fa0a_20.subject) :=
  ⟨recorded_iff check_097263a8fa0a_20 e, outcome_independent check_097263a8fa0a_20 e f⟩
example : tests check_097263a8fa0a_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第二十六条（节选）　推动文化和旅游融合发展，充分利用内蒙古丰富的历史文化资源，独特的民族风情，讲好民族团结进步故事，打造精品旅游景区和旅游线路。
地方行动与政策成效分开记录
-/
def check_097263a8fa0a_26 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "文化和旅游融合发展，充分利用内蒙古丰富的历史文化资源，独特的民族风情，讲好民族团结进步故事，打造精品旅游景区和旅游线路"⟩
theorem rule_097263a8fa0a_26 (e : Evidence) (f : String → Fact) :
    ((review check_097263a8fa0a_26 e).1 = .recorded ↔
      check_097263a8fa0a_26.verbs ≠ [] ∧ e.scope check_097263a8fa0a_26.context = .yes ∧
      e.sameSubject check_097263a8fa0a_26.subject = .yes ∧
      ∀ v ∈ check_097263a8fa0a_26.verbs, e.measure v check_097263a8fa0a_26.subject = .yes) ∧
    review check_097263a8fa0a_26 {e with outcome := f} = ((review check_097263a8fa0a_26 e).1, f check_097263a8fa0a_26.subject) :=
  ⟨recorded_iff check_097263a8fa0a_26 e, outcome_independent check_097263a8fa0a_26 e f⟩
example : tests check_097263a8fa0a_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第二十九条（节选）　加强农村牧区基础设施建设和公共服务，提高农村牧区饮用水安全保障和道路通畅水平，健全农村牧区物流体系，推进农业面源污染防治，普及科学知识，因地制宜推进农村牧区厕所改造、生活垃圾处理和污水治理，改善人居环境，推进平安乡村建设，创新乡村治理方式，提高乡村善治水平。
地方行动与政策成效分开记录
-/
def check_097263a8fa0a_29 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "农村牧区基础设施建设和公共服务，提高农村牧区饮用水安全保障和道路通畅水平，健全农村牧区物流体系，推进农业面源污染防治，普及科学知识，因地制宜推进农村牧区厕所改造、生活垃圾处理和污水治理，改善人居环境，推进平安乡村建设，创新乡村治理方式，提高乡村善治水平"⟩
theorem rule_097263a8fa0a_29 (e : Evidence) (f : String → Fact) :
    ((review check_097263a8fa0a_29 e).1 = .recorded ↔
      check_097263a8fa0a_29.verbs ≠ [] ∧ e.scope check_097263a8fa0a_29.context = .yes ∧
      e.sameSubject check_097263a8fa0a_29.subject = .yes ∧
      ∀ v ∈ check_097263a8fa0a_29.verbs, e.measure v check_097263a8fa0a_29.subject = .yes) ∧
    review check_097263a8fa0a_29 {e with outcome := f} = ((review check_097263a8fa0a_29 e).1, f check_097263a8fa0a_29.subject) :=
  ⟨recorded_iff check_097263a8fa0a_29 e, outcome_independent check_097263a8fa0a_29 e f⟩
example : tests check_097263a8fa0a_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第三十一条（节选）　加强边境地区建设，推进兴边富民、稳边固边，充分利用财政、税收、信贷、用地等政策，支持地区和民族特色产业、生产加工贸易企业、旅游业发展壮大，培育打造具有地方和民族特色、具有市场竞争力的品牌。
地方行动与政策成效分开记录
-/
def check_097263a8fa0a_31 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "边境地区建设，推进兴边富民、稳边固边，充分利用财政、税收、信贷、用地等政策，支持地区和民族特色产业、生产加工贸易企业、旅游业发展壮大，培育打造具有地方和民族特色、具有市场竞争力的品牌"⟩
theorem rule_097263a8fa0a_31 (e : Evidence) (f : String → Fact) :
    ((review check_097263a8fa0a_31 e).1 = .recorded ↔
      check_097263a8fa0a_31.verbs ≠ [] ∧ e.scope check_097263a8fa0a_31.context = .yes ∧
      e.sameSubject check_097263a8fa0a_31.subject = .yes ∧
      ∀ v ∈ check_097263a8fa0a_31.verbs, e.measure v check_097263a8fa0a_31.subject = .yes) ∧
    review check_097263a8fa0a_31 {e with outcome := f} = ((review check_097263a8fa0a_31 e).1, f check_097263a8fa0a_31.subject) :=
  ⟨recorded_iff check_097263a8fa0a_31 e, outcome_independent check_097263a8fa0a_31 e f⟩
example : tests check_097263a8fa0a_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第三十三条（节选）　健全覆盖城乡的基本公共服务体系，推进基本公共服务均等化、适用性、可及性。
地方行动与政策成效分开记录
-/
def check_097263a8fa0a_33 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["健全"], "覆盖城乡的基本公共服务体系，推进基本公共服务均等化、适用性、可及性"⟩
theorem rule_097263a8fa0a_33 (e : Evidence) (f : String → Fact) :
    ((review check_097263a8fa0a_33 e).1 = .recorded ↔
      check_097263a8fa0a_33.verbs ≠ [] ∧ e.scope check_097263a8fa0a_33.context = .yes ∧
      e.sameSubject check_097263a8fa0a_33.subject = .yes ∧
      ∀ v ∈ check_097263a8fa0a_33.verbs, e.measure v check_097263a8fa0a_33.subject = .yes) ∧
    review check_097263a8fa0a_33 {e with outcome := f} = ((review check_097263a8fa0a_33 e).1, f check_097263a8fa0a_33.subject) :=
  ⟨recorded_iff check_097263a8fa0a_33 e, outcome_independent check_097263a8fa0a_33 e f⟩
example : tests check_097263a8fa0a_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第四十三条（节选）　弘扬爱国守边精神，完善边民守边护边制度，加大护边员保障力度，改善边民生产生活条件，打牢守边固边的民族团结基础，共同守卫祖国北疆。
地方行动与政策成效分开记录
-/
def check_097263a8fa0a_43 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["弘扬"], "爱国守边精神，完善边民守边护边制度，加大护边员保障力度，改善边民生产生活条件，打牢守边固边的民族团结基础，共同守卫祖国北疆"⟩
theorem rule_097263a8fa0a_43 (e : Evidence) (f : String → Fact) :
    ((review check_097263a8fa0a_43 e).1 = .recorded ↔
      check_097263a8fa0a_43.verbs ≠ [] ∧ e.scope check_097263a8fa0a_43.context = .yes ∧
      e.sameSubject check_097263a8fa0a_43.subject = .yes ∧
      ∀ v ∈ check_097263a8fa0a_43.verbs, e.measure v check_097263a8fa0a_43.subject = .yes) ∧
    review check_097263a8fa0a_43 {e with outcome := f} = ((review check_097263a8fa0a_43 e).1, f check_097263a8fa0a_43.subject) :=
  ⟨recorded_iff check_097263a8fa0a_43 e, outcome_independent check_097263a8fa0a_43 e f⟩
example : tests check_097263a8fa0a_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第四十八条（节选）　深化民族团结进步宣传教育，每年五月为全区民族政策宣传月，五月最后一周为民族法治宣传周；
地方行动与政策成效分开记录
-/
def check_097263a8fa0a_48 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["深化"], "民族团结进步宣传教育，每年五月为全区民族政策宣传月，五月最后一周为民族法治宣传周"⟩
theorem rule_097263a8fa0a_48 (e : Evidence) (f : String → Fact) :
    ((review check_097263a8fa0a_48 e).1 = .recorded ↔
      check_097263a8fa0a_48.verbs ≠ [] ∧ e.scope check_097263a8fa0a_48.context = .yes ∧
      e.sameSubject check_097263a8fa0a_48.subject = .yes ∧
      ∀ v ∈ check_097263a8fa0a_48.verbs, e.measure v check_097263a8fa0a_48.subject = .yes) ∧
    review check_097263a8fa0a_48 {e with outcome := f} = ((review check_097263a8fa0a_48 e).1, f check_097263a8fa0a_48.subject) :=
  ⟨recorded_iff check_097263a8fa0a_48 e, outcome_independent check_097263a8fa0a_48 e f⟩
example : tests check_097263a8fa0a_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区全方位建设模范自治区促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc57ba092640
原文节选
第十八条（节选）　自治区强化落实安全生产主体责任和监管责任，坚持安全第一、预防为主、综合治理的方针，建立健全安全生产规章制度，加强安全生产监督管理，保障安全生产投入，防止和减少生产安全事故。
地方行动与政策成效分开记录
-/
def check_930d1af38599_18 : Rule :=
  ⟨"自治区", ["强化"], "落实安全生产主体责任和监管责任，坚持安全第一、预防为主、综合治理的方针，建立健全安全生产规章制度，加强安全生产监督管理，保障安全生产投入，防止和减少生产安全事故"⟩
theorem rule_930d1af38599_18 (e : Evidence) (f : String → Fact) :
    ((review check_930d1af38599_18 e).1 = .recorded ↔
      check_930d1af38599_18.verbs ≠ [] ∧ e.scope check_930d1af38599_18.context = .yes ∧
      e.sameSubject check_930d1af38599_18.subject = .yes ∧
      ∀ v ∈ check_930d1af38599_18.verbs, e.measure v check_930d1af38599_18.subject = .yes) ∧
    review check_930d1af38599_18 {e with outcome := f} = ((review check_930d1af38599_18 e).1, f check_930d1af38599_18.subject) :=
  ⟨recorded_iff check_930d1af38599_18 e, outcome_independent check_930d1af38599_18 e f⟩
example : tests check_930d1af38599_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区全方位建设模范自治区促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc57ba092640
原文节选
第二十五条（节选）　自治区坚持把马克思主义基本原理同中华优秀传统文化相结合，推动中华优秀传统文化创造性转化、创新性发展，推动中国特色社会主义文化建设，推进中华民族共有精神家园建设，增强各族人民对中华文化的认同。
地方行动与政策成效分开记录
-/
def check_930d1af38599_25 : Rule :=
  ⟨"自治区", ["坚持"], "把马克思主义基本原理同中华优秀传统文化相结合，推动中华优秀传统文化创造性转化、创新性发展，推动中国特色社会主义文化建设，推进中华民族共有精神家园建设，增强各族人民对中华文化的认同"⟩
theorem rule_930d1af38599_25 (e : Evidence) (f : String → Fact) :
    ((review check_930d1af38599_25 e).1 = .recorded ↔
      check_930d1af38599_25.verbs ≠ [] ∧ e.scope check_930d1af38599_25.context = .yes ∧
      e.sameSubject check_930d1af38599_25.subject = .yes ∧
      ∀ v ∈ check_930d1af38599_25.verbs, e.measure v check_930d1af38599_25.subject = .yes) ∧
    review check_930d1af38599_25 {e with outcome := f} = ((review check_930d1af38599_25 e).1, f check_930d1af38599_25.subject) :=
  ⟨recorded_iff check_930d1af38599_25 e, outcome_independent check_930d1af38599_25 e f⟩
example : tests check_930d1af38599_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区全方位建设模范自治区促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc57ba092640
原文节选
第二十八条（节选）　自治区发展社会主义先进文化，弘扬以伟大建党精神为源头的中国共产党人精神谱系，充分挖掘历史文化资源，打造以各民族交往交流交融、守望相助、共同弘扬蒙古马精神和“三北精神”、铸牢中华民族共同体意识为基本内容的“北疆文化”品牌。
地方行动与政策成效分开记录
-/
def check_930d1af38599_28 : Rule :=
  ⟨"自治区", ["发展"], "社会主义先进文化，弘扬以伟大建党精神为源头的中国共产党人精神谱系，充分挖掘历史文化资源，打造以各民族交往交流交融、守望相助、共同弘扬蒙古马精神和“三北精神”、铸牢中华民族共同体意识为基本内容的“北疆文化”品牌"⟩
theorem rule_930d1af38599_28 (e : Evidence) (f : String → Fact) :
    ((review check_930d1af38599_28 e).1 = .recorded ↔
      check_930d1af38599_28.verbs ≠ [] ∧ e.scope check_930d1af38599_28.context = .yes ∧
      e.sameSubject check_930d1af38599_28.subject = .yes ∧
      ∀ v ∈ check_930d1af38599_28.verbs, e.measure v check_930d1af38599_28.subject = .yes) ∧
    review check_930d1af38599_28 {e with outcome := f} = ((review check_930d1af38599_28 e).1, f check_930d1af38599_28.subject) :=
  ⟨recorded_iff check_930d1af38599_28 e, outcome_independent check_930d1af38599_28 e f⟩
example : tests check_930d1af38599_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区全方位建设模范自治区促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc57ba092640
原文节选
第三十二条（节选）　自治区坚持以人民为中心的发展思想，发展社会事业，补齐民生短板，增进民生福祉，提升公共服务水平，夯实国家安全和社会稳定基层基础，推动全区各族人民走向共同富裕，实现好、维护好、发展好最广大人民根本利益。
地方行动与政策成效分开记录
-/
def check_930d1af38599_32 : Rule :=
  ⟨"自治区", ["坚持"], "以人民为中心的发展思想，发展社会事业，补齐民生短板，增进民生福祉，提升公共服务水平，夯实国家安全和社会稳定基层基础，推动全区各族人民走向共同富裕，实现好、维护好、发展好最广大人民根本利益"⟩
theorem rule_930d1af38599_32 (e : Evidence) (f : String → Fact) :
    ((review check_930d1af38599_32 e).1 = .recorded ↔
      check_930d1af38599_32.verbs ≠ [] ∧ e.scope check_930d1af38599_32.context = .yes ∧
      e.sameSubject check_930d1af38599_32.subject = .yes ∧
      ∀ v ∈ check_930d1af38599_32.verbs, e.measure v check_930d1af38599_32.subject = .yes) ∧
    review check_930d1af38599_32 {e with outcome := f} = ((review check_930d1af38599_32 e).1, f check_930d1af38599_32.subject) :=
  ⟨recorded_iff check_930d1af38599_32 e, outcome_independent check_930d1af38599_32 e f⟩
example : tests check_930d1af38599_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区全方位建设模范自治区促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc57ba092640
原文节选
第五十一条（节选）　自治区全面提升民族事务治理体系和治理能力现代化水平，把维护中华民族的根本利益放在首位，推进新时代民族工作高质量发展，促进各民族紧跟时代步伐，共同团结奋斗、共同繁荣发展。
地方行动与政策成效分开记录
-/
def check_930d1af38599_51 : Rule :=
  ⟨"自治区全面", ["提升"], "民族事务治理体系和治理能力现代化水平，把维护中华民族的根本利益放在首位，推进新时代民族工作高质量发展，促进各民族紧跟时代步伐，共同团结奋斗、共同繁荣发展"⟩
theorem rule_930d1af38599_51 (e : Evidence) (f : String → Fact) :
    ((review check_930d1af38599_51 e).1 = .recorded ↔
      check_930d1af38599_51.verbs ≠ [] ∧ e.scope check_930d1af38599_51.context = .yes ∧
      e.sameSubject check_930d1af38599_51.subject = .yes ∧
      ∀ v ∈ check_930d1af38599_51.verbs, e.measure v check_930d1af38599_51.subject = .yes) ∧
    review check_930d1af38599_51 {e with outcome := f} = ((review check_930d1af38599_51 e).1, f check_930d1af38599_51.subject) :=
  ⟨recorded_iff check_930d1af38599_51 e, outcome_independent check_930d1af38599_51 e f⟩
example : tests check_930d1af38599_51 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03df53000
原文节选
第三十七条（节选）　加强公益和职业社会体育指导员的队伍建设，发挥社会体育指导员在构建群众性多元化体育服务体系中的作用。
地方行动与政策成效分开记录
-/
def check_1ed447b22618_37 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "公益和职业社会体育指导员的队伍建设，发挥社会体育指导员在构建群众性多元化体育服务体系中的作用"⟩
theorem rule_1ed447b22618_37 (e : Evidence) (f : String → Fact) :
    ((review check_1ed447b22618_37 e).1 = .recorded ↔
      check_1ed447b22618_37.verbs ≠ [] ∧ e.scope check_1ed447b22618_37.context = .yes ∧
      e.sameSubject check_1ed447b22618_37.subject = .yes ∧
      ∀ v ∈ check_1ed447b22618_37.verbs, e.measure v check_1ed447b22618_37.subject = .yes) ∧
    review check_1ed447b22618_37 {e with outcome := f} = ((review check_1ed447b22618_37 e).1, f check_1ed447b22618_37.subject) :=
  ⟨recorded_iff check_1ed447b22618_37 e, outcome_independent check_1ed447b22618_37 e f⟩
example : tests check_1ed447b22618_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cc1059c499b
原文节选
第十二条（节选）　自治区农作物品种审定委员会制定本辖区主要农作物品种审定标准，并向社会公布。
地方行动与政策成效分开记录
-/
def check_f5708e579131_12 : Rule :=
  ⟨"自治区农作物品种审定委员会", ["制定"], "本辖区主要农作物品种审定标准，并向社会公布"⟩
theorem rule_f5708e579131_12 (e : Evidence) (f : String → Fact) :
    ((review check_f5708e579131_12 e).1 = .recorded ↔
      check_f5708e579131_12.verbs ≠ [] ∧ e.scope check_f5708e579131_12.context = .yes ∧
      e.sameSubject check_f5708e579131_12.subject = .yes ∧
      ∀ v ∈ check_f5708e579131_12.verbs, e.measure v check_f5708e579131_12.subject = .yes) ∧
    review check_f5708e579131_12 {e with outcome := f} = ((review check_f5708e579131_12 e).1, f check_f5708e579131_12.subject) :=
  ⟨recorded_iff check_f5708e579131_12 e, outcome_independent check_f5708e579131_12 e f⟩
example : tests check_f5708e579131_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区农村牧区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e73276265c
原文节选
第二十八条（节选）　自治区鼓励和支持大中专院校、科研院所、医疗机构为农村牧区贫困地区定向培养人才；
同一事项的两项地方行动记录
-/
def check_c79355125bd7_28 : Rule :=
  ⟨"自治区", ["鼓励", "支持"], "大中专院校、科研院所、医疗机构为农村牧区贫困地区定向培养人才"⟩
theorem rule_c79355125bd7_28 (e : Evidence) (f : String → Fact) :
    ((review check_c79355125bd7_28 e).1 = .recorded ↔
      check_c79355125bd7_28.verbs ≠ [] ∧ e.scope check_c79355125bd7_28.context = .yes ∧
      e.sameSubject check_c79355125bd7_28.subject = .yes ∧
      ∀ v ∈ check_c79355125bd7_28.verbs, e.measure v check_c79355125bd7_28.subject = .yes) ∧
    review check_c79355125bd7_28 {e with outcome := f} = ((review check_c79355125bd7_28 e).1, f check_c79355125bd7_28.subject) :=
  ⟨recorded_iff check_c79355125bd7_28 e, outcome_independent check_c79355125bd7_28 e f⟩
example : tests check_c79355125bd7_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文节选
第七条（节选）　旗县级以上人民政府建立健全大病保险制度，提高重特大疾病保障水平，实现城镇基本医疗保险、大病保险、医疗救助等制度衔接。
地方行动与政策成效分开记录
-/
def check_0900a18a86fb_7 : Rule :=
  ⟨"旗县级以上人民政府", ["建立健全"], "大病保险制度，提高重特大疾病保障水平，实现城镇基本医疗保险、大病保险、医疗救助等制度衔接"⟩
theorem rule_0900a18a86fb_7 (e : Evidence) (f : String → Fact) :
    ((review check_0900a18a86fb_7 e).1 = .recorded ↔
      check_0900a18a86fb_7.verbs ≠ [] ∧ e.scope check_0900a18a86fb_7.context = .yes ∧
      e.sameSubject check_0900a18a86fb_7.subject = .yes ∧
      ∀ v ∈ check_0900a18a86fb_7.verbs, e.measure v check_0900a18a86fb_7.subject = .yes) ∧
    review check_0900a18a86fb_7 {e with outcome := f} = ((review check_0900a18a86fb_7 e).1, f check_0900a18a86fb_7.subject) :=
  ⟨recorded_iff check_0900a18a86fb_7 e, outcome_independent check_0900a18a86fb_7 e f⟩
example : tests check_0900a18a86fb_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文节选
第三十六条（节选）　医疗保险经办机构建立健全异地就医协作机制，实行自治区内异地就医直接结算，推进跨省异地就医直接结算。
地方行动与政策成效分开记录
-/
def check_0900a18a86fb_36 : Rule :=
  ⟨"医疗保险经办机构", ["建立健全"], "异地就医协作机制，实行自治区内异地就医直接结算，推进跨省异地就医直接结算"⟩
theorem rule_0900a18a86fb_36 (e : Evidence) (f : String → Fact) :
    ((review check_0900a18a86fb_36 e).1 = .recorded ↔
      check_0900a18a86fb_36.verbs ≠ [] ∧ e.scope check_0900a18a86fb_36.context = .yes ∧
      e.sameSubject check_0900a18a86fb_36.subject = .yes ∧
      ∀ v ∈ check_0900a18a86fb_36.verbs, e.measure v check_0900a18a86fb_36.subject = .yes) ∧
    review check_0900a18a86fb_36 {e with outcome := f} = ((review check_0900a18a86fb_36 e).1, f check_0900a18a86fb_36.subject) :=
  ⟨recorded_iff check_0900a18a86fb_36 e, outcome_independent check_0900a18a86fb_36 e f⟩
example : tests check_0900a18a86fb_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae
原文节选
第七条（节选）　实行重点大气污染物排放总量控制制度。
地方行动与政策成效分开记录
-/
def check_d4b55fb3a4a9_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "重点大气污染物排放总量控制制度"⟩
theorem rule_d4b55fb3a4a9_7 (e : Evidence) (f : String → Fact) :
    ((review check_d4b55fb3a4a9_7 e).1 = .recorded ↔
      check_d4b55fb3a4a9_7.verbs ≠ [] ∧ e.scope check_d4b55fb3a4a9_7.context = .yes ∧
      e.sameSubject check_d4b55fb3a4a9_7.subject = .yes ∧
      ∀ v ∈ check_d4b55fb3a4a9_7.verbs, e.measure v check_d4b55fb3a4a9_7.subject = .yes) ∧
    review check_d4b55fb3a4a9_7 {e with outcome := f} = ((review check_d4b55fb3a4a9_7 e).1, f check_d4b55fb3a4a9_7.subject) :=
  ⟨recorded_iff check_d4b55fb3a4a9_7 e, outcome_independent check_d4b55fb3a4a9_7 e f⟩
example : tests check_d4b55fb3a4a9_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae
原文节选
第二十四条（节选）　旗县级以上人民政府采取有利于煤炭清洁利用、能源转化的经济、技术措施，鼓励煤层气、煤矸石、粉煤灰、炉渣资源的综合利用。
地方行动与政策成效分开记录
-/
def check_d4b55fb3a4a9_24 : Rule :=
  ⟨"旗县级以上人民政府", ["采取"], "有利于煤炭清洁利用、能源转化的经济、技术措施，鼓励煤层气、煤矸石、粉煤灰、炉渣资源的综合利用"⟩
theorem rule_d4b55fb3a4a9_24 (e : Evidence) (f : String → Fact) :
    ((review check_d4b55fb3a4a9_24 e).1 = .recorded ↔
      check_d4b55fb3a4a9_24.verbs ≠ [] ∧ e.scope check_d4b55fb3a4a9_24.context = .yes ∧
      e.sameSubject check_d4b55fb3a4a9_24.subject = .yes ∧
      ∀ v ∈ check_d4b55fb3a4a9_24.verbs, e.measure v check_d4b55fb3a4a9_24.subject = .yes) ∧
    review check_d4b55fb3a4a9_24 {e with outcome := f} = ((review check_d4b55fb3a4a9_24 e).1, f check_d4b55fb3a4a9_24.subject) :=
  ⟨recorded_iff check_d4b55fb3a4a9_24 e, outcome_independent check_d4b55fb3a4a9_24 e f⟩
example : tests check_d4b55fb3a4a9_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae
原文节选
第五十九条（节选）　加大农业源氨的排放控制力度，逐步减少化肥农药使用量，增加有机肥使用量。
地方行动与政策成效分开记录
-/
def check_d4b55fb3a4a9_59 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加大"], "农业源氨的排放控制力度，逐步减少化肥农药使用量，增加有机肥使用量"⟩
theorem rule_d4b55fb3a4a9_59 (e : Evidence) (f : String → Fact) :
    ((review check_d4b55fb3a4a9_59 e).1 = .recorded ↔
      check_d4b55fb3a4a9_59.verbs ≠ [] ∧ e.scope check_d4b55fb3a4a9_59.context = .yes ∧
      e.sameSubject check_d4b55fb3a4a9_59.subject = .yes ∧
      ∀ v ∈ check_d4b55fb3a4a9_59.verbs, e.measure v check_d4b55fb3a4a9_59.subject = .yes) ∧
    review check_d4b55fb3a4a9_59 {e with outcome := f} = ((review check_d4b55fb3a4a9_59 e).1, f check_d4b55fb3a4a9_59.subject) :=
  ⟨recorded_iff check_d4b55fb3a4a9_59 e, outcome_independent check_d4b55fb3a4a9_59 e f⟩
example : tests check_d4b55fb3a4a9_59 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区奶业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae178e962223
原文节选
第三十四条（节选）　推动乳制品地理标志运用促进工作，推进“蒙”字标认证，做精做强地理标志乳制品区域公用品牌。
地方行动与政策成效分开记录
-/
def check_2c16d4a8301a_34 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "乳制品地理标志运用促进工作，推进“蒙”字标认证，做精做强地理标志乳制品区域公用品牌"⟩
theorem rule_2c16d4a8301a_34 (e : Evidence) (f : String → Fact) :
    ((review check_2c16d4a8301a_34 e).1 = .recorded ↔
      check_2c16d4a8301a_34.verbs ≠ [] ∧ e.scope check_2c16d4a8301a_34.context = .yes ∧
      e.sameSubject check_2c16d4a8301a_34.subject = .yes ∧
      ∀ v ∈ check_2c16d4a8301a_34.verbs, e.measure v check_2c16d4a8301a_34.subject = .yes) ∧
    review check_2c16d4a8301a_34 {e with outcome := f} = ((review check_2c16d4a8301a_34 e).1, f check_2c16d4a8301a_34.subject) :=
  ⟨recorded_iff check_2c16d4a8301a_34 e, outcome_independent check_2c16d4a8301a_34 e f⟩
example : tests check_2c16d4a8301a_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018541f6ac170ee1
原文节选
第十一条（节选）　鼓励相关行业协会参与安全生产标准的制定，支持相关行业协会对生产经营单位的安全生产工作进行指导，提供安全生产管理、业务培训和技术咨询等服务，推广应用安全生产的先进技术。
地方行动与政策成效分开记录
-/
def check_fafc701849f9_11 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "相关行业协会参与安全生产标准的制定，支持相关行业协会对生产经营单位的安全生产工作进行指导，提供安全生产管理、业务培训和技术咨询等服务，推广应用安全生产的先进技术"⟩
theorem rule_fafc701849f9_11 (e : Evidence) (f : String → Fact) :
    ((review check_fafc701849f9_11 e).1 = .recorded ↔
      check_fafc701849f9_11.verbs ≠ [] ∧ e.scope check_fafc701849f9_11.context = .yes ∧
      e.sameSubject check_fafc701849f9_11.subject = .yes ∧
      ∀ v ∈ check_fafc701849f9_11.verbs, e.measure v check_fafc701849f9_11.subject = .yes) ∧
    review check_fafc701849f9_11 {e with outcome := f} = ((review check_fafc701849f9_11 e).1, f check_fafc701849f9_11.subject) :=
  ⟨recorded_iff check_fafc701849f9_11 e, outcome_independent check_fafc701849f9_11 e f⟩
example : tests check_fafc701849f9_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第十三条（节选）　旗县级以上的各级人民代表大会常务委员会设立代表工作委员会，作为常务委员会的工作机构。
地方行动与政策成效分开记录
-/
def check_527de15b9cc5_13 : Rule :=
  ⟨"旗县级以上的各级人民代表大会常务委员会", ["设立"], "代表工作委员会，作为常务委员会的工作机构"⟩
theorem rule_527de15b9cc5_13 (e : Evidence) (f : String → Fact) :
    ((review check_527de15b9cc5_13 e).1 = .recorded ↔
      check_527de15b9cc5_13.verbs ≠ [] ∧ e.scope check_527de15b9cc5_13.context = .yes ∧
      e.sameSubject check_527de15b9cc5_13.subject = .yes ∧
      ∀ v ∈ check_527de15b9cc5_13.verbs, e.measure v check_527de15b9cc5_13.subject = .yes) ∧
    review check_527de15b9cc5_13 {e with outcome := f} = ((review check_527de15b9cc5_13 e).1, f check_527de15b9cc5_13.subject) :=
  ⟨recorded_iff check_527de15b9cc5_13 e, outcome_independent check_527de15b9cc5_13 e f⟩
example : tests check_527de15b9cc5_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国药品管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b5cb3e937c0
原文节选
第四条（节选）　自治区鼓励研究发展现代药和传统药。
地方行动与政策成效分开记录
-/
def check_a3bd5ca8520a_4 : Rule :=
  ⟨"自治区", ["鼓励"], "研究发展现代药和传统药"⟩
theorem rule_a3bd5ca8520a_4 (e : Evidence) (f : String → Fact) :
    ((review check_a3bd5ca8520a_4 e).1 = .recorded ↔
      check_a3bd5ca8520a_4.verbs ≠ [] ∧ e.scope check_a3bd5ca8520a_4.context = .yes ∧
      e.sameSubject check_a3bd5ca8520a_4.subject = .yes ∧
      ∀ v ∈ check_a3bd5ca8520a_4.verbs, e.measure v check_a3bd5ca8520a_4.subject = .yes) ∧
    review check_a3bd5ca8520a_4 {e with outcome := f} = ((review check_a3bd5ca8520a_4 e).1, f check_a3bd5ca8520a_4.subject) :=
  ⟨recorded_iff check_a3bd5ca8520a_4 e, outcome_independent check_a3bd5ca8520a_4 e f⟩
example : tests check_a3bd5ca8520a_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b50e301d94b58
原文节选
第二十二条（节选）　支持大型企业向中小微企业开放资源、场景、应用、需求，发挥大型企业带动中小微企业创业方面的作用。
地方行动与政策成效分开记录
-/
def check_2f69495977ac_22 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "大型企业向中小微企业开放资源、场景、应用、需求，发挥大型企业带动中小微企业创业方面的作用"⟩
theorem rule_2f69495977ac_22 (e : Evidence) (f : String → Fact) :
    ((review check_2f69495977ac_22 e).1 = .recorded ↔
      check_2f69495977ac_22.verbs ≠ [] ∧ e.scope check_2f69495977ac_22.context = .yes ∧
      e.sameSubject check_2f69495977ac_22.subject = .yes ∧
      ∀ v ∈ check_2f69495977ac_22.verbs, e.measure v check_2f69495977ac_22.subject = .yes) ∧
    review check_2f69495977ac_22 {e with outcome := f} = ((review check_2f69495977ac_22 e).1, f check_2f69495977ac_22.subject) :=
  ⟨recorded_iff check_2f69495977ac_22 e, outcome_independent check_2f69495977ac_22 e f⟩
example : tests check_2f69495977ac_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第八条（节选）　自治区加快构建联通内外、辐射周边、资源集聚集散、要素融汇融通的全域开放平台，强化开放大通道建设，将区位优势转化为开放优势和发展优势。
地方行动与政策成效分开记录
-/
def check_2f8fc2b24433_8 : Rule :=
  ⟨"自治区", ["加快"], "构建联通内外、辐射周边、资源集聚集散、要素融汇融通的全域开放平台，强化开放大通道建设，将区位优势转化为开放优势和发展优势"⟩
theorem rule_2f8fc2b24433_8 (e : Evidence) (f : String → Fact) :
    ((review check_2f8fc2b24433_8 e).1 = .recorded ↔
      check_2f8fc2b24433_8.verbs ≠ [] ∧ e.scope check_2f8fc2b24433_8.context = .yes ∧
      e.sameSubject check_2f8fc2b24433_8.subject = .yes ∧
      ∀ v ∈ check_2f8fc2b24433_8.verbs, e.measure v check_2f8fc2b24433_8.subject = .yes) ∧
    review check_2f8fc2b24433_8 {e with outcome := f} = ((review check_2f8fc2b24433_8 e).1, f check_2f8fc2b24433_8.subject) :=
  ⟨recorded_iff check_2f8fc2b24433_8 e, outcome_independent check_2f8fc2b24433_8 e f⟩
example : tests check_2f8fc2b24433_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第四十六条（节选）　自治区完善同俄罗斯、蒙古的合作机制，利用同俄蒙在产业结构、市场结构上的差异性和互补性，深化教育、医疗、科技、生态、能源、人才等领域合作，深度参与中蒙俄经济走廊建设。
地方行动与政策成效分开记录
-/
def check_2f8fc2b24433_46 : Rule :=
  ⟨"自治区", ["完善"], "同俄罗斯、蒙古的合作机制，利用同俄蒙在产业结构、市场结构上的差异性和互补性，深化教育、医疗、科技、生态、能源、人才等领域合作，深度参与中蒙俄经济走廊建设"⟩
theorem rule_2f8fc2b24433_46 (e : Evidence) (f : String → Fact) :
    ((review check_2f8fc2b24433_46 e).1 = .recorded ↔
      check_2f8fc2b24433_46.verbs ≠ [] ∧ e.scope check_2f8fc2b24433_46.context = .yes ∧
      e.sameSubject check_2f8fc2b24433_46.subject = .yes ∧
      ∀ v ∈ check_2f8fc2b24433_46.verbs, e.measure v check_2f8fc2b24433_46.subject = .yes) ∧
    review check_2f8fc2b24433_46 {e with outcome := f} = ((review check_2f8fc2b24433_46 e).1, f check_2f8fc2b24433_46.subject) :=
  ⟨recorded_iff check_2f8fc2b24433_46 e, outcome_independent check_2f8fc2b24433_46 e f⟩
example : tests check_2f8fc2b24433_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家重要农畜产品生产基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fcdedb634478
原文节选
第五十六条（节选）　各级人民政府鼓励支持整乡、整村集中连片开展社会化服务，大力发展代种代养、代管代收、全程托管等社会化服务，推广土地集中连片经营和规模化养殖模式，鼓励区域性综合服务平台建设，促进农牧业节本增效、提质增效、营销增效。
地方行动与政策成效分开记录
-/
def check_27724aaca072_56 : Rule :=
  ⟨"各级人民政府", ["鼓励"], "支持整乡、整村集中连片开展社会化服务，大力发展代种代养、代管代收、全程托管等社会化服务，推广土地集中连片经营和规模化养殖模式，鼓励区域性综合服务平台建设，促进农牧业节本增效、提质增效、营销增效"⟩
theorem rule_27724aaca072_56 (e : Evidence) (f : String → Fact) :
    ((review check_27724aaca072_56 e).1 = .recorded ↔
      check_27724aaca072_56.verbs ≠ [] ∧ e.scope check_27724aaca072_56.context = .yes ∧
      e.sameSubject check_27724aaca072_56.subject = .yes ∧
      ∀ v ∈ check_27724aaca072_56.verbs, e.measure v check_27724aaca072_56.subject = .yes) ∧
    review check_27724aaca072_56 {e with outcome := f} = ((review check_27724aaca072_56 e).1, f check_27724aaca072_56.subject) :=
  ⟨recorded_iff check_27724aaca072_56 e, outcome_independent check_27724aaca072_56 e f⟩
example : tests check_27724aaca072_56 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家重要农畜产品生产基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fcdedb634478
原文节选
第六十二条（节选）　自治区实施农牧业碳达峰、碳中和战略，推进农牧业固碳减排和草原碳汇，鼓励研发应用减碳增汇型农牧业技术，增强农田储碳固碳能力，推动畜禽养殖低碳减排，促进农牧业绿色低碳发展。
地方行动与政策成效分开记录
-/
def check_27724aaca072_62 : Rule :=
  ⟨"自治区", ["实施"], "农牧业碳达峰、碳中和战略，推进农牧业固碳减排和草原碳汇，鼓励研发应用减碳增汇型农牧业技术，增强农田储碳固碳能力，推动畜禽养殖低碳减排，促进农牧业绿色低碳发展"⟩
theorem rule_27724aaca072_62 (e : Evidence) (f : String → Fact) :
    ((review check_27724aaca072_62 e).1 = .recorded ↔
      check_27724aaca072_62.verbs ≠ [] ∧ e.scope check_27724aaca072_62.context = .yes ∧
      e.sameSubject check_27724aaca072_62.subject = .yes ∧
      ∀ v ∈ check_27724aaca072_62.verbs, e.measure v check_27724aaca072_62.subject = .yes) ∧
    review check_27724aaca072_62 {e with outcome := f} = ((review check_27724aaca072_62 e).1, f check_27724aaca072_62.subject) :=
  ⟨recorded_iff check_27724aaca072_62 e, outcome_independent check_27724aaca072_62 e f⟩
example : tests check_27724aaca072_62 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家重要农畜产品生产基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fcdedb634478
原文节选
第六十八条（节选）　自治区建立健全多层次、广覆盖、可持续的农村牧区金融服务体系，引导金融机构创新农牧业信贷产品，推广农牧户小额普惠贷款，支持扩大温室大棚、养殖圈舍、大型农机、保单订单仓单、生物活体等抵押、质押贷款覆盖范围，鼓励金融机构将更多资源配置到乡村发展的重点领域和薄弱环节。
地方行动与政策成效分开记录
-/
def check_27724aaca072_68 : Rule :=
  ⟨"自治区", ["建立健全"], "多层次、广覆盖、可持续的农村牧区金融服务体系，引导金融机构创新农牧业信贷产品，推广农牧户小额普惠贷款，支持扩大温室大棚、养殖圈舍、大型农机、保单订单仓单、生物活体等抵押、质押贷款覆盖范围，鼓励金融机构将更多资源配置到乡村发展的重点领域和薄弱环节"⟩
theorem rule_27724aaca072_68 (e : Evidence) (f : String → Fact) :
    ((review check_27724aaca072_68 e).1 = .recorded ↔
      check_27724aaca072_68.verbs ≠ [] ∧ e.scope check_27724aaca072_68.context = .yes ∧
      e.sameSubject check_27724aaca072_68.subject = .yes ∧
      ∀ v ∈ check_27724aaca072_68.verbs, e.measure v check_27724aaca072_68.subject = .yes) ∧
    review check_27724aaca072_68 {e with outcome := f} = ((review check_27724aaca072_68 e).1, f check_27724aaca072_68.subject) :=
  ⟨recorded_iff check_27724aaca072_68 e, outcome_independent check_27724aaca072_68 e f⟩
example : tests check_27724aaca072_68 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第十一条（节选）　自治区采取措施加强煤炭安全绿色智能化开采和清洁高效集约化利用，统筹推进煤电节能降碳改造、灵活性改造、供热改造，发展现代煤化工，打造煤基全产业链条，实现煤炭稳产稳供和转化增值。
地方行动与政策成效分开记录
-/
def check_ef5c8663406c_11 : Rule :=
  ⟨"自治区", ["采取"], "措施加强煤炭安全绿色智能化开采和清洁高效集约化利用，统筹推进煤电节能降碳改造、灵活性改造、供热改造，发展现代煤化工，打造煤基全产业链条，实现煤炭稳产稳供和转化增值"⟩
theorem rule_ef5c8663406c_11 (e : Evidence) (f : String → Fact) :
    ((review check_ef5c8663406c_11 e).1 = .recorded ↔
      check_ef5c8663406c_11.verbs ≠ [] ∧ e.scope check_ef5c8663406c_11.context = .yes ∧
      e.sameSubject check_ef5c8663406c_11.subject = .yes ∧
      ∀ v ∈ check_ef5c8663406c_11.verbs, e.measure v check_ef5c8663406c_11.subject = .yes) ∧
    review check_ef5c8663406c_11 {e with outcome := f} = ((review check_ef5c8663406c_11 e).1, f check_ef5c8663406c_11.subject) :=
  ⟨recorded_iff check_ef5c8663406c_11 e, outcome_independent check_ef5c8663406c_11 e f⟩
example : tests check_ef5c8663406c_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第十二条（节选）　自治区统筹生态环境承载力和煤炭资源赋存条件，整合煤炭资源，盘活矿区空白边角资源、夹缝资源，优化煤炭产能布局，有序释放煤炭先进产能，淘汰落后产能，建立煤矿绿色发展长效机制，推动现代化煤矿建设，推动煤矿增优汰劣，打造集约高效的煤炭保供基地。
地方行动与政策成效分开记录
-/
def check_ef5c8663406c_12 : Rule :=
  ⟨"自治区", ["统筹"], "生态环境承载力和煤炭资源赋存条件，整合煤炭资源，盘活矿区空白边角资源、夹缝资源，优化煤炭产能布局，有序释放煤炭先进产能，淘汰落后产能，建立煤矿绿色发展长效机制，推动现代化煤矿建设，推动煤矿增优汰劣，打造集约高效的煤炭保供基地"⟩
theorem rule_ef5c8663406c_12 (e : Evidence) (f : String → Fact) :
    ((review check_ef5c8663406c_12 e).1 = .recorded ↔
      check_ef5c8663406c_12.verbs ≠ [] ∧ e.scope check_ef5c8663406c_12.context = .yes ∧
      e.sameSubject check_ef5c8663406c_12.subject = .yes ∧
      ∀ v ∈ check_ef5c8663406c_12.verbs, e.measure v check_ef5c8663406c_12.subject = .yes) ∧
    review check_ef5c8663406c_12 {e with outcome := f} = ((review check_ef5c8663406c_12 e).1, f check_ef5c8663406c_12.subject) :=
  ⟨recorded_iff check_ef5c8663406c_12 e, outcome_independent check_ef5c8663406c_12 e f⟩
example : tests check_ef5c8663406c_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第十三条（节选）　自治区制定矿井优化系统支持政策，完善绿色智能煤矿建设标准体系，健全煤矿智能化技术、装备、人才发展支持政策体系，加快煤矿智能化改造。
地方行动与政策成效分开记录
-/
def check_ef5c8663406c_13 : Rule :=
  ⟨"自治区", ["制定"], "矿井优化系统支持政策，完善绿色智能煤矿建设标准体系，健全煤矿智能化技术、装备、人才发展支持政策体系，加快煤矿智能化改造"⟩
theorem rule_ef5c8663406c_13 (e : Evidence) (f : String → Fact) :
    ((review check_ef5c8663406c_13 e).1 = .recorded ↔
      check_ef5c8663406c_13.verbs ≠ [] ∧ e.scope check_ef5c8663406c_13.context = .yes ∧
      e.sameSubject check_ef5c8663406c_13.subject = .yes ∧
      ∀ v ∈ check_ef5c8663406c_13.verbs, e.measure v check_ef5c8663406c_13.subject = .yes) ∧
    review check_ef5c8663406c_13 {e with outcome := f} = ((review check_ef5c8663406c_13 e).1, f check_ef5c8663406c_13.subject) :=
  ⟨recorded_iff check_ef5c8663406c_13 e, outcome_independent check_ef5c8663406c_13 e f⟩
example : tests check_ef5c8663406c_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第十五条（节选）　自治区统筹电力系统安全和能力建设需求，科学合理确定煤电规模，优化调整煤电布局，与新能源开发利用相结合，坚持优先改造升级，严格控制增量煤电项目。
地方行动与政策成效分开记录
-/
def check_ef5c8663406c_15 : Rule :=
  ⟨"自治区", ["统筹"], "电力系统安全和能力建设需求，科学合理确定煤电规模，优化调整煤电布局，与新能源开发利用相结合，坚持优先改造升级，严格控制增量煤电项目"⟩
theorem rule_ef5c8663406c_15 (e : Evidence) (f : String → Fact) :
    ((review check_ef5c8663406c_15 e).1 = .recorded ↔
      check_ef5c8663406c_15.verbs ≠ [] ∧ e.scope check_ef5c8663406c_15.context = .yes ∧
      e.sameSubject check_ef5c8663406c_15.subject = .yes ∧
      ∀ v ∈ check_ef5c8663406c_15.verbs, e.measure v check_ef5c8663406c_15.subject = .yes) ∧
    review check_ef5c8663406c_15 {e with outcome := f} = ((review check_ef5c8663406c_15 e).1, f check_ef5c8663406c_15.subject) :=
  ⟨recorded_iff check_ef5c8663406c_15 e, outcome_independent check_ef5c8663406c_15 e f⟩
example : tests check_ef5c8663406c_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第十六条（节选）　自治区采取措施推动传统燃煤电厂绿色智慧转型，应用多能互补、源网荷储、虚拟电厂等新型模式，推动传统燃煤电厂与新能源耦合式发展，实现电力电量绿色低碳供应。
地方行动与政策成效分开记录
-/
def check_ef5c8663406c_16 : Rule :=
  ⟨"自治区", ["采取"], "措施推动传统燃煤电厂绿色智慧转型，应用多能互补、源网荷储、虚拟电厂等新型模式，推动传统燃煤电厂与新能源耦合式发展，实现电力电量绿色低碳供应"⟩
theorem rule_ef5c8663406c_16 (e : Evidence) (f : String → Fact) :
    ((review check_ef5c8663406c_16 e).1 = .recorded ↔
      check_ef5c8663406c_16.verbs ≠ [] ∧ e.scope check_ef5c8663406c_16.context = .yes ∧
      e.sameSubject check_ef5c8663406c_16.subject = .yes ∧
      ∀ v ∈ check_ef5c8663406c_16.verbs, e.measure v check_ef5c8663406c_16.subject = .yes) ∧
    review check_ef5c8663406c_16 {e with outcome := f} = ((review check_ef5c8663406c_16 e).1, f check_ef5c8663406c_16.subject) :=
  ⟨recorded_iff check_ef5c8663406c_16 e, outcome_independent check_ef5c8663406c_16 e f⟩
example : tests check_ef5c8663406c_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第十七条（节选）　自治区全面推广先进适用的节能减排技术，实施节能环保标准，采用超超临界等先进发电技术，深入实施燃煤机组超低排放和节能升级改造，有计划地淘汰落后燃煤机组，提升煤电整体能效，建立先进清洁的煤电体系和城镇供热体系。
地方行动与政策成效分开记录
-/
def check_ef5c8663406c_17 : Rule :=
  ⟨"自治区全面", ["推广"], "先进适用的节能减排技术，实施节能环保标准，采用超超临界等先进发电技术，深入实施燃煤机组超低排放和节能升级改造，有计划地淘汰落后燃煤机组，提升煤电整体能效，建立先进清洁的煤电体系和城镇供热体系"⟩
theorem rule_ef5c8663406c_17 (e : Evidence) (f : String → Fact) :
    ((review check_ef5c8663406c_17 e).1 = .recorded ↔
      check_ef5c8663406c_17.verbs ≠ [] ∧ e.scope check_ef5c8663406c_17.context = .yes ∧
      e.sameSubject check_ef5c8663406c_17.subject = .yes ∧
      ∀ v ∈ check_ef5c8663406c_17.verbs, e.measure v check_ef5c8663406c_17.subject = .yes) ∧
    review check_ef5c8663406c_17 {e with outcome := f} = ((review check_ef5c8663406c_17 e).1, f check_ef5c8663406c_17.subject) :=
  ⟨recorded_iff check_ef5c8663406c_17 e, outcome_independent check_ef5c8663406c_17 e f⟩
example : tests check_ef5c8663406c_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第十八条（节选）　自治区采取措施推动煤炭资源就地深加工，以国家能源战略技术储备和产能储备为重点，调整完善化工原料用煤分类出让政策，高质量建设现代煤化工项目和产业示范区。
地方行动与政策成效分开记录
-/
def check_ef5c8663406c_18 : Rule :=
  ⟨"自治区", ["采取"], "措施推动煤炭资源就地深加工，以国家能源战略技术储备和产能储备为重点，调整完善化工原料用煤分类出让政策，高质量建设现代煤化工项目和产业示范区"⟩
theorem rule_ef5c8663406c_18 (e : Evidence) (f : String → Fact) :
    ((review check_ef5c8663406c_18 e).1 = .recorded ↔
      check_ef5c8663406c_18.verbs ≠ [] ∧ e.scope check_ef5c8663406c_18.context = .yes ∧
      e.sameSubject check_ef5c8663406c_18.subject = .yes ∧
      ∀ v ∈ check_ef5c8663406c_18.verbs, e.measure v check_ef5c8663406c_18.subject = .yes) ∧
    review check_ef5c8663406c_18 {e with outcome := f} = ((review check_ef5c8663406c_18 e).1, f check_ef5c8663406c_18.subject) :=
  ⟨recorded_iff check_ef5c8663406c_18 e, outcome_independent check_ef5c8663406c_18 e f⟩
example : tests check_ef5c8663406c_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第二十五条（节选）　自治区落实国家建立煤制油气产能和技术储备要求，以增强能源自主保障能力和推动煤炭清洁高效利用为导向，合理规划和布局建设煤制油气项目，稳步推进煤制油气试点示范升级，推动煤制油气产业健康发展，为油气供应提供战略保障能力。
地方行动与政策成效分开记录
-/
def check_ef5c8663406c_25 : Rule :=
  ⟨"自治区", ["落实"], "国家建立煤制油气产能和技术储备要求，以增强能源自主保障能力和推动煤炭清洁高效利用为导向，合理规划和布局建设煤制油气项目，稳步推进煤制油气试点示范升级，推动煤制油气产业健康发展，为油气供应提供战略保障能力"⟩
theorem rule_ef5c8663406c_25 (e : Evidence) (f : String → Fact) :
    ((review check_ef5c8663406c_25 e).1 = .recorded ↔
      check_ef5c8663406c_25.verbs ≠ [] ∧ e.scope check_ef5c8663406c_25.context = .yes ∧
      e.sameSubject check_ef5c8663406c_25.subject = .yes ∧
      ∀ v ∈ check_ef5c8663406c_25.verbs, e.measure v check_ef5c8663406c_25.subject = .yes) ∧
    review check_ef5c8663406c_25 {e with outcome := f} = ((review check_ef5c8663406c_25 e).1, f check_ef5c8663406c_25.subject) :=
  ⟨recorded_iff check_ef5c8663406c_25 e, outcome_independent check_ef5c8663406c_25 e f⟩
example : tests check_ef5c8663406c_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第二十八条（节选）　加强二氧化碳捕集利用与封存技术推广示范，扩大二氧化碳驱油技术应用，探索利用油气开采形成地下空间封存二氧化碳。
地方行动与政策成效分开记录
-/
def check_ef5c8663406c_28 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "二氧化碳捕集利用与封存技术推广示范，扩大二氧化碳驱油技术应用，探索利用油气开采形成地下空间封存二氧化碳"⟩
theorem rule_ef5c8663406c_28 (e : Evidence) (f : String → Fact) :
    ((review check_ef5c8663406c_28 e).1 = .recorded ↔
      check_ef5c8663406c_28.verbs ≠ [] ∧ e.scope check_ef5c8663406c_28.context = .yes ∧
      e.sameSubject check_ef5c8663406c_28.subject = .yes ∧
      ∀ v ∈ check_ef5c8663406c_28.verbs, e.measure v check_ef5c8663406c_28.subject = .yes) ∧
    review check_ef5c8663406c_28 {e with outcome := f} = ((review check_ef5c8663406c_28 e).1, f check_ef5c8663406c_28.subject) :=
  ⟨recorded_iff check_ef5c8663406c_28 e, outcome_independent check_ef5c8663406c_28 e f⟩
example : tests check_ef5c8663406c_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第三十二条（节选）　自治区统筹推进大型风电光伏基地建设，加快推进以沙漠、戈壁、荒漠地区为重点的大型风电光伏基地建设，在新能源资源富集地区布局建设大型风电光伏基地。
地方行动与政策成效分开记录
-/
def check_ef5c8663406c_32 : Rule :=
  ⟨"自治区", ["统筹"], "推进大型风电光伏基地建设，加快推进以沙漠、戈壁、荒漠地区为重点的大型风电光伏基地建设，在新能源资源富集地区布局建设大型风电光伏基地"⟩
theorem rule_ef5c8663406c_32 (e : Evidence) (f : String → Fact) :
    ((review check_ef5c8663406c_32 e).1 = .recorded ↔
      check_ef5c8663406c_32.verbs ≠ [] ∧ e.scope check_ef5c8663406c_32.context = .yes ∧
      e.sameSubject check_ef5c8663406c_32.subject = .yes ∧
      ∀ v ∈ check_ef5c8663406c_32.verbs, e.measure v check_ef5c8663406c_32.subject = .yes) ∧
    review check_ef5c8663406c_32 {e with outcome := f} = ((review check_ef5c8663406c_32 e).1, f check_ef5c8663406c_32.subject) :=
  ⟨recorded_iff check_ef5c8663406c_32 e, outcome_independent check_ef5c8663406c_32 e f⟩
example : tests check_ef5c8663406c_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第三十七条（节选）　自治区采取措施探索氢能利用的商业化路径，引导产业规范发展，积极有序开展氢能产业应用示范，加快氢能在交通、化工、冶金等领域的研究推广应用，推广应用氢燃料电池重卡、公交车，推进绿氢生产合成绿氨、绿醇，开展绿氢冶金示范，推动绿氢化工、绿氢冶金实现商业化应用。
地方行动与政策成效分开记录
-/
def check_ef5c8663406c_37 : Rule :=
  ⟨"自治区", ["采取"], "措施探索氢能利用的商业化路径，引导产业规范发展，积极有序开展氢能产业应用示范，加快氢能在交通、化工、冶金等领域的研究推广应用，推广应用氢燃料电池重卡、公交车，推进绿氢生产合成绿氨、绿醇，开展绿氢冶金示范，推动绿氢化工、绿氢冶金实现商业化应用"⟩
theorem rule_ef5c8663406c_37 (e : Evidence) (f : String → Fact) :
    ((review check_ef5c8663406c_37 e).1 = .recorded ↔
      check_ef5c8663406c_37.verbs ≠ [] ∧ e.scope check_ef5c8663406c_37.context = .yes ∧
      e.sameSubject check_ef5c8663406c_37.subject = .yes ∧
      ∀ v ∈ check_ef5c8663406c_37.verbs, e.measure v check_ef5c8663406c_37.subject = .yes) ∧
    review check_ef5c8663406c_37 {e with outcome := f} = ((review check_ef5c8663406c_37 e).1, f check_ef5c8663406c_37.subject) :=
  ⟨recorded_iff check_ef5c8663406c_37 e, outcome_independent check_ef5c8663406c_37 e f⟩
example : tests check_ef5c8663406c_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第三十八条（节选）　自治区采取措施推进新能源装备制造基地建设，以风光氢储产业链为重点，引进装备制造龙头企业，培育专精特新中小企业，形成满足区内、供应周边、辐射全国的全产业链配套市场供给能力，打造新能源装备制造国家级基地。
地方行动与政策成效分开记录
-/
def check_ef5c8663406c_38 : Rule :=
  ⟨"自治区", ["采取"], "措施推进新能源装备制造基地建设，以风光氢储产业链为重点，引进装备制造龙头企业，培育专精特新中小企业，形成满足区内、供应周边、辐射全国的全产业链配套市场供给能力，打造新能源装备制造国家级基地"⟩
theorem rule_ef5c8663406c_38 (e : Evidence) (f : String → Fact) :
    ((review check_ef5c8663406c_38 e).1 = .recorded ↔
      check_ef5c8663406c_38.verbs ≠ [] ∧ e.scope check_ef5c8663406c_38.context = .yes ∧
      e.sameSubject check_ef5c8663406c_38.subject = .yes ∧
      ∀ v ∈ check_ef5c8663406c_38.verbs, e.measure v check_ef5c8663406c_38.subject = .yes) ∧
    review check_ef5c8663406c_38 {e with outcome := f} = ((review check_ef5c8663406c_38 e).1, f check_ef5c8663406c_38.subject) :=
  ⟨recorded_iff check_ef5c8663406c_38 e, outcome_independent check_ef5c8663406c_38 e f⟩
example : tests check_ef5c8663406c_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第五十九条（节选）　自治区采取措施优化电网主干网架，实施电网强网工程，重点建设提高电网断面输送能力、满足新能源送出需求和提高地区电力互济能力的电网项目，推动超高压网架向边境地区和电网末端延伸，适度超前规划布局建设电网主网架、新能源配套送出工程项目，推进电网智能化改造和智能微电网建设。
地方行动与政策成效分开记录
-/
def check_ef5c8663406c_59 : Rule :=
  ⟨"自治区", ["采取"], "措施优化电网主干网架，实施电网强网工程，重点建设提高电网断面输送能力、满足新能源送出需求和提高地区电力互济能力的电网项目，推动超高压网架向边境地区和电网末端延伸，适度超前规划布局建设电网主网架、新能源配套送出工程项目，推进电网智能化改造和智能微电网建设"⟩
theorem rule_ef5c8663406c_59 (e : Evidence) (f : String → Fact) :
    ((review check_ef5c8663406c_59 e).1 = .recorded ↔
      check_ef5c8663406c_59.verbs ≠ [] ∧ e.scope check_ef5c8663406c_59.context = .yes ∧
      e.sameSubject check_ef5c8663406c_59.subject = .yes ∧
      ∀ v ∈ check_ef5c8663406c_59.verbs, e.measure v check_ef5c8663406c_59.subject = .yes) ∧
    review check_ef5c8663406c_59 {e with outcome := f} = ((review check_ef5c8663406c_59 e).1, f check_ef5c8663406c_59.subject) :=
  ⟨recorded_iff check_ef5c8663406c_59 e, outcome_independent check_ef5c8663406c_59 e f⟩
example : tests check_ef5c8663406c_59 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第六十条（节选）　自治区统筹推进能源储备能力建设，推动建立完善煤电油气储备制度、煤炭应急储备产能制度。
地方行动与政策成效分开记录
-/
def check_ef5c8663406c_60 : Rule :=
  ⟨"自治区", ["统筹"], "推进能源储备能力建设，推动建立完善煤电油气储备制度、煤炭应急储备产能制度"⟩
theorem rule_ef5c8663406c_60 (e : Evidence) (f : String → Fact) :
    ((review check_ef5c8663406c_60 e).1 = .recorded ↔
      check_ef5c8663406c_60.verbs ≠ [] ∧ e.scope check_ef5c8663406c_60.context = .yes ∧
      e.sameSubject check_ef5c8663406c_60.subject = .yes ∧
      ∀ v ∈ check_ef5c8663406c_60.verbs, e.measure v check_ef5c8663406c_60.subject = .yes) ∧
    review check_ef5c8663406c_60 {e with outcome := f} = ((review check_ef5c8663406c_60 e).1, f check_ef5c8663406c_60.subject) :=
  ⟨recorded_iff check_ef5c8663406c_60 e, outcome_independent check_ef5c8663406c_60 e f⟩
example : tests check_ef5c8663406c_60 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第六十一条（节选）　自治区采取措施加强应急备用电源建设，实施电网关键节点燃煤电厂黑启动改造，因地制宜推动退役机组按照退而不拆原则转为应急备用电源，布局灾备应急电源，提升极端情况下电力应急保障能力。
地方行动与政策成效分开记录
-/
def check_ef5c8663406c_61 : Rule :=
  ⟨"自治区", ["采取"], "措施加强应急备用电源建设，实施电网关键节点燃煤电厂黑启动改造，因地制宜推动退役机组按照退而不拆原则转为应急备用电源，布局灾备应急电源，提升极端情况下电力应急保障能力"⟩
theorem rule_ef5c8663406c_61 (e : Evidence) (f : String → Fact) :
    ((review check_ef5c8663406c_61 e).1 = .recorded ↔
      check_ef5c8663406c_61.verbs ≠ [] ∧ e.scope check_ef5c8663406c_61.context = .yes ∧
      e.sameSubject check_ef5c8663406c_61.subject = .yes ∧
      ∀ v ∈ check_ef5c8663406c_61.verbs, e.measure v check_ef5c8663406c_61.subject = .yes) ∧
    review check_ef5c8663406c_61 {e with outcome := f} = ((review check_ef5c8663406c_61 e).1, f check_ef5c8663406c_61.subject) :=
  ⟨recorded_iff check_ef5c8663406c_61 e, outcome_independent check_ef5c8663406c_61 e f⟩
example : tests check_ef5c8663406c_61 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第六十三条（节选）　自治区采取措施提升农村牧区能源基础设施和公共服务水平，提高生产和生活用能效率，加强农村牧区清洁能源保障，增加清洁优质能源供应，提高清洁能源在能源消费中的比重，改善农牧民炊事、取暖等用能条件，实施农村牧区电网巩固提升工程，持续加强电网建设改造，提高电力保障水平，推动用能电气化升级。
地方行动与政策成效分开记录
-/
def check_ef5c8663406c_63 : Rule :=
  ⟨"自治区", ["采取"], "措施提升农村牧区能源基础设施和公共服务水平，提高生产和生活用能效率，加强农村牧区清洁能源保障，增加清洁优质能源供应，提高清洁能源在能源消费中的比重，改善农牧民炊事、取暖等用能条件，实施农村牧区电网巩固提升工程，持续加强电网建设改造，提高电力保障水平，推动用能电气化升级"⟩
theorem rule_ef5c8663406c_63 (e : Evidence) (f : String → Fact) :
    ((review check_ef5c8663406c_63 e).1 = .recorded ↔
      check_ef5c8663406c_63.verbs ≠ [] ∧ e.scope check_ef5c8663406c_63.context = .yes ∧
      e.sameSubject check_ef5c8663406c_63.subject = .yes ∧
      ∀ v ∈ check_ef5c8663406c_63.verbs, e.measure v check_ef5c8663406c_63.subject = .yes) ∧
    review check_ef5c8663406c_63 {e with outcome := f} = ((review check_ef5c8663406c_63 e).1, f check_ef5c8663406c_63.subject) :=
  ⟨recorded_iff check_ef5c8663406c_63 e, outcome_independent check_ef5c8663406c_63 e f⟩
example : tests check_ef5c8663406c_63 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第七十条（节选）　自治区采取措施开展创新示范建设，建设源网荷储一体化、新能源微电网、零碳产业园、现代煤化工、资源智能绿色开采等重点领域创新示范工程，实施规模化新能源制氢、新型电力系统、碳捕集利用与封存、稀土功能材料等前沿领域重大科技项目，打造全国创新示范策源地。
地方行动与政策成效分开记录
-/
def check_ef5c8663406c_70 : Rule :=
  ⟨"自治区", ["采取"], "措施开展创新示范建设，建设源网荷储一体化、新能源微电网、零碳产业园、现代煤化工、资源智能绿色开采等重点领域创新示范工程，实施规模化新能源制氢、新型电力系统、碳捕集利用与封存、稀土功能材料等前沿领域重大科技项目，打造全国创新示范策源地"⟩
theorem rule_ef5c8663406c_70 (e : Evidence) (f : String → Fact) :
    ((review check_ef5c8663406c_70 e).1 = .recorded ↔
      check_ef5c8663406c_70.verbs ≠ [] ∧ e.scope check_ef5c8663406c_70.context = .yes ∧
      e.sameSubject check_ef5c8663406c_70.subject = .yes ∧
      ∀ v ∈ check_ef5c8663406c_70.verbs, e.measure v check_ef5c8663406c_70.subject = .yes) ∧
    review check_ef5c8663406c_70 {e with outcome := f} = ((review check_ef5c8663406c_70 e).1, f check_ef5c8663406c_70.subject) :=
  ⟨recorded_iff check_ef5c8663406c_70 e, outcome_independent check_ef5c8663406c_70 e f⟩
example : tests check_ef5c8663406c_70 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第六十二条（节选）　自治区实行国土空间用途管制制度，科学划定农业空间、生态空间、城镇空间、耕地和永久基本农田保护红线、生态保护红线、城镇开发边界，引导各类建设项目节约集约使用土地。
地方行动与政策成效分开记录
-/
def check_32c322bcd58d_62 : Rule :=
  ⟨"自治区", ["实行"], "国土空间用途管制制度，科学划定农业空间、生态空间、城镇空间、耕地和永久基本农田保护红线、生态保护红线、城镇开发边界，引导各类建设项目节约集约使用土地"⟩
theorem rule_32c322bcd58d_62 (e : Evidence) (f : String → Fact) :
    ((review check_32c322bcd58d_62 e).1 = .recorded ↔
      check_32c322bcd58d_62.verbs ≠ [] ∧ e.scope check_32c322bcd58d_62.context = .yes ∧
      e.sameSubject check_32c322bcd58d_62.subject = .yes ∧
      ∀ v ∈ check_32c322bcd58d_62.verbs, e.measure v check_32c322bcd58d_62.subject = .yes) ∧
    review check_32c322bcd58d_62 {e with outcome := f} = ((review check_32c322bcd58d_62 e).1, f check_32c322bcd58d_62.subject) :=
  ⟨recorded_iff check_32c322bcd58d_62 e, outcome_independent check_32c322bcd58d_62 e f⟩
example : tests check_32c322bcd58d_62 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文节选
第五条（节选）　旗县级以上精神文明建设指导机构建立志愿服务工作协调机制，加强对志愿服务工作的统筹规划、协调指导、督促检查和经验推广，将志愿服务工作纳入新时代文明实践中心建设和群众性精神文明创建活动。
地方行动与政策成效分开记录
-/
def check_14c79919037a_5 : Rule :=
  ⟨"旗县级以上精神文明建设指导机构", ["建立"], "志愿服务工作协调机制，加强对志愿服务工作的统筹规划、协调指导、督促检查和经验推广，将志愿服务工作纳入新时代文明实践中心建设和群众性精神文明创建活动"⟩
theorem rule_14c79919037a_5 (e : Evidence) (f : String → Fact) :
    ((review check_14c79919037a_5 e).1 = .recorded ↔
      check_14c79919037a_5.verbs ≠ [] ∧ e.scope check_14c79919037a_5.context = .yes ∧
      e.sameSubject check_14c79919037a_5.subject = .yes ∧
      ∀ v ∈ check_14c79919037a_5.verbs, e.measure v check_14c79919037a_5.subject = .yes) ∧
    review check_14c79919037a_5 {e with outcome := f} = ((review check_14c79919037a_5 e).1, f check_14c79919037a_5.subject) :=
  ⟨recorded_iff check_14c79919037a_5 e, outcome_independent check_14c79919037a_5 e f⟩
example : tests check_14c79919037a_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文节选
第二十四条（节选）　鼓励和支持优先为残疾人、未成年人、老年人、军烈属和其他有特殊困难的社会群体以及个人提供志愿服务。
同一事项的两项地方行动记录
-/
def check_14c79919037a_24 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "优先为残疾人、未成年人、老年人、军烈属和其他有特殊困难的社会群体以及个人提供志愿服务"⟩
theorem rule_14c79919037a_24 (e : Evidence) (f : String → Fact) :
    ((review check_14c79919037a_24 e).1 = .recorded ↔
      check_14c79919037a_24.verbs ≠ [] ∧ e.scope check_14c79919037a_24.context = .yes ∧
      e.sameSubject check_14c79919037a_24.subject = .yes ∧
      ∀ v ∈ check_14c79919037a_24.verbs, e.measure v check_14c79919037a_24.subject = .yes) ∧
    review check_14c79919037a_24 {e with outcome := f} = ((review check_14c79919037a_24 e).1, f check_14c79919037a_24.subject) :=
  ⟨recorded_iff check_14c79919037a_24 e, outcome_independent check_14c79919037a_24 e f⟩
example : tests check_14c79919037a_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第四十五条（节选）　推进普通高中育人方式改革，建立和完善学生综合素质评价制度，强化对学生爱国情怀、遵纪守法、创新思维、体质达标、审美能力、劳动实践等方面的评价，促进受教育者全面发展。
地方行动与政策成效分开记录
-/
def check_b3f9693070ff_45 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "普通高中育人方式改革，建立和完善学生综合素质评价制度，强化对学生爱国情怀、遵纪守法、创新思维、体质达标、审美能力、劳动实践等方面的评价，促进受教育者全面发展"⟩
theorem rule_b3f9693070ff_45 (e : Evidence) (f : String → Fact) :
    ((review check_b3f9693070ff_45 e).1 = .recorded ↔
      check_b3f9693070ff_45.verbs ≠ [] ∧ e.scope check_b3f9693070ff_45.context = .yes ∧
      e.sameSubject check_b3f9693070ff_45.subject = .yes ∧
      ∀ v ∈ check_b3f9693070ff_45.verbs, e.measure v check_b3f9693070ff_45.subject = .yes) ∧
    review check_b3f9693070ff_45 {e with outcome := f} = ((review check_b3f9693070ff_45 e).1, f check_b3f9693070ff_45.subject) :=
  ⟨recorded_iff check_b3f9693070ff_45 e, outcome_independent check_b3f9693070ff_45 e f⟩
example : tests check_b3f9693070ff_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d
原文节选
第六条（节选）　自治区加强数字经济区域合作，强化与京津冀、长三角、粤港澳大湾区等国内数字经济领先发展地区的合作交流，推动重大数字基础设施共建共享、公共数据标准统一、公共数据资源开放共享、智能制造协同发展，以及区域一体化协同治理和治理数字化应用；
地方行动与政策成效分开记录
-/
def check_dcd531c30732_6 : Rule :=
  ⟨"自治区", ["加强"], "数字经济区域合作，强化与京津冀、长三角、粤港澳大湾区等国内数字经济领先发展地区的合作交流，推动重大数字基础设施共建共享、公共数据标准统一、公共数据资源开放共享、智能制造协同发展，以及区域一体化协同治理和治理数字化应用"⟩
theorem rule_dcd531c30732_6 (e : Evidence) (f : String → Fact) :
    ((review check_dcd531c30732_6 e).1 = .recorded ↔
      check_dcd531c30732_6.verbs ≠ [] ∧ e.scope check_dcd531c30732_6.context = .yes ∧
      e.sameSubject check_dcd531c30732_6.subject = .yes ∧
      ∀ v ∈ check_dcd531c30732_6.verbs, e.measure v check_dcd531c30732_6.subject = .yes) ∧
    review check_dcd531c30732_6 {e with outcome := f} = ((review check_dcd531c30732_6 e).1, f check_dcd531c30732_6.subject) :=
  ⟨recorded_iff check_dcd531c30732_6 e, outcome_independent check_dcd531c30732_6 e f⟩
example : tests check_dcd531c30732_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d
原文节选
第二十五条（节选）　鼓励自然人、法人和非法人组织依法开放或者授权使用非公共数据，促进数据融合创新。
地方行动与政策成效分开记录
-/
def check_dcd531c30732_25 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "自然人、法人和非法人组织依法开放或者授权使用非公共数据，促进数据融合创新"⟩
theorem rule_dcd531c30732_25 (e : Evidence) (f : String → Fact) :
    ((review check_dcd531c30732_25 e).1 = .recorded ↔
      check_dcd531c30732_25.verbs ≠ [] ∧ e.scope check_dcd531c30732_25.context = .yes ∧
      e.sameSubject check_dcd531c30732_25.subject = .yes ∧
      ∀ v ∈ check_dcd531c30732_25.verbs, e.measure v check_dcd531c30732_25.subject = .yes) ∧
    review check_dcd531c30732_25 {e with outcome := f} = ((review check_dcd531c30732_25 e).1, f check_dcd531c30732_25.subject) :=
  ⟨recorded_iff check_dcd531c30732_25 e, outcome_independent check_dcd531c30732_25 e f⟩
example : tests check_dcd531c30732_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181806a99b401806fb5d1003f28
原文节选
第二十二条（节选）　鼓励标准与知识产权融合发展，加强标准制定过程中的知识产权保护，支持建立技术、专利、标准、品牌联动创新机制，在重要行业、战略性新兴产业、关键共性技术等领域推动科技创新成果转化为标准，培育形成知名品牌。
地方行动与政策成效分开记录
-/
def check_b8d13eb8ca14_22 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "标准与知识产权融合发展，加强标准制定过程中的知识产权保护，支持建立技术、专利、标准、品牌联动创新机制，在重要行业、战略性新兴产业、关键共性技术等领域推动科技创新成果转化为标准，培育形成知名品牌"⟩
theorem rule_b8d13eb8ca14_22 (e : Evidence) (f : String → Fact) :
    ((review check_b8d13eb8ca14_22 e).1 = .recorded ↔
      check_b8d13eb8ca14_22.verbs ≠ [] ∧ e.scope check_b8d13eb8ca14_22.context = .yes ∧
      e.sameSubject check_b8d13eb8ca14_22.subject = .yes ∧
      ∀ v ∈ check_b8d13eb8ca14_22.verbs, e.measure v check_b8d13eb8ca14_22.subject = .yes) ∧
    review check_b8d13eb8ca14_22 {e with outcome := f} = ((review check_b8d13eb8ca14_22 e).1, f check_b8d13eb8ca14_22.subject) :=
  ⟨recorded_iff check_b8d13eb8ca14_22 e, outcome_independent check_b8d13eb8ca14_22 e f⟩
example : tests check_b8d13eb8ca14_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b
原文节选
第三十八条（节选）　自治区加强对民营经济组织及其经营者原始创新的保护，加大创新成果知识产权保护力度，实施知识产权侵权惩罚性赔偿制度，依法查处侵犯商标专用权、专利权、著作权和侵犯商业秘密、仿冒混淆等违法行为。
地方行动与政策成效分开记录
-/
def check_0905180b55ea_38 : Rule :=
  ⟨"自治区", ["加强"], "对民营经济组织及其经营者原始创新的保护，加大创新成果知识产权保护力度，实施知识产权侵权惩罚性赔偿制度，依法查处侵犯商标专用权、专利权、著作权和侵犯商业秘密、仿冒混淆等违法行为"⟩
theorem rule_0905180b55ea_38 (e : Evidence) (f : String → Fact) :
    ((review check_0905180b55ea_38 e).1 = .recorded ↔
      check_0905180b55ea_38.verbs ≠ [] ∧ e.scope check_0905180b55ea_38.context = .yes ∧
      e.sameSubject check_0905180b55ea_38.subject = .yes ∧
      ∀ v ∈ check_0905180b55ea_38.verbs, e.measure v check_0905180b55ea_38.subject = .yes) ∧
    review check_0905180b55ea_38 {e with outcome := f} = ((review check_0905180b55ea_38 e).1, f check_0905180b55ea_38.subject) :=
  ⟨recorded_iff check_0905180b55ea_38 e, outcome_independent check_0905180b55ea_38 e f⟩
example : tests check_0905180b55ea_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b1803b3f3e
原文节选
第三十七条（节选）　鼓励和支持农业生产经营者优先种植需肥需药需膜量低、环境效益突出的农作物，减少化肥、农药施用量，防止造成水污染。
同一事项的两项地方行动记录
-/
def check_1e405dbf05f4_37 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "农业生产经营者优先种植需肥需药需膜量低、环境效益突出的农作物，减少化肥、农药施用量，防止造成水污染"⟩
theorem rule_1e405dbf05f4_37 (e : Evidence) (f : String → Fact) :
    ((review check_1e405dbf05f4_37 e).1 = .recorded ↔
      check_1e405dbf05f4_37.verbs ≠ [] ∧ e.scope check_1e405dbf05f4_37.context = .yes ∧
      e.sameSubject check_1e405dbf05f4_37.subject = .yes ∧
      ∀ v ∈ check_1e405dbf05f4_37.verbs, e.measure v check_1e405dbf05f4_37.subject = .yes) ∧
    review check_1e405dbf05f4_37 {e with outcome := f} = ((review check_1e405dbf05f4_37 e).1, f check_1e405dbf05f4_37.subject) :=
  ⟨recorded_iff check_1e405dbf05f4_37 e, outcome_independent check_1e405dbf05f4_37 e f⟩
example : tests check_1e405dbf05f4_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《内蒙古自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e
原文节选
第五十二条（节选）　鼓励调解组织和调解行业协会为调解员购买人身意外伤害保险，加强对调解员的人身保护。
地方行动与政策成效分开记录
-/
def check_e2f459ca545e_52 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "调解组织和调解行业协会为调解员购买人身意外伤害保险，加强对调解员的人身保护"⟩
theorem rule_e2f459ca545e_52 (e : Evidence) (f : String → Fact) :
    ((review check_e2f459ca545e_52 e).1 = .recorded ↔
      check_e2f459ca545e_52.verbs ≠ [] ∧ e.scope check_e2f459ca545e_52.context = .yes ∧
      e.sameSubject check_e2f459ca545e_52.subject = .yes ∧
      ∀ v ∈ check_e2f459ca545e_52.verbs, e.measure v check_e2f459ca545e_52.subject = .yes) ∧
    review check_e2f459ca545e_52 {e with outcome := f} = ((review check_e2f459ca545e_52 e).1, f check_e2f459ca545e_52.subject) :=
  ⟨recorded_iff check_e2f459ca545e_52 e, outcome_independent check_e2f459ca545e_52 e f⟩
example : tests check_e2f459ca545e_52 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019135ff4e892da4
原文节选
第八条（节选）　自治区统筹推进诚信文化建设，开展社会公德、职业道德、家庭美德和个人品德教育，树立诚信典范，弘扬诚实守信的传统文化和契约精神。
地方行动与政策成效分开记录
-/
def check_e5e4a3629762_8 : Rule :=
  ⟨"自治区", ["统筹"], "推进诚信文化建设，开展社会公德、职业道德、家庭美德和个人品德教育，树立诚信典范，弘扬诚实守信的传统文化和契约精神"⟩
theorem rule_e5e4a3629762_8 (e : Evidence) (f : String → Fact) :
    ((review check_e5e4a3629762_8 e).1 = .recorded ↔
      check_e5e4a3629762_8.verbs ≠ [] ∧ e.scope check_e5e4a3629762_8.context = .yes ∧
      e.sameSubject check_e5e4a3629762_8.subject = .yes ∧
      ∀ v ∈ check_e5e4a3629762_8.verbs, e.measure v check_e5e4a3629762_8.subject = .yes) ∧
    review check_e5e4a3629762_8 {e with outcome := f} = ((review check_e5e4a3629762_8 e).1, f check_e5e4a3629762_8.subject) :=
  ⟨recorded_iff check_e5e4a3629762_8 e, outcome_independent check_e5e4a3629762_8 e f⟩
example : tests check_e5e4a3629762_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
原文节选
第三十八条（节选）　自治区支持乳业国家技术创新中心、草业国家技术创新中心等国家级科技创新平台开展关键核心技术攻关，发挥国家级科技平台作用。
地方行动与政策成效分开记录
-/
def check_455e1f8db19a_38 : Rule :=
  ⟨"自治区", ["支持"], "乳业国家技术创新中心、草业国家技术创新中心等国家级科技创新平台开展关键核心技术攻关，发挥国家级科技平台作用"⟩
theorem rule_455e1f8db19a_38 (e : Evidence) (f : String → Fact) :
    ((review check_455e1f8db19a_38 e).1 = .recorded ↔
      check_455e1f8db19a_38.verbs ≠ [] ∧ e.scope check_455e1f8db19a_38.context = .yes ∧
      e.sameSubject check_455e1f8db19a_38.subject = .yes ∧
      ∀ v ∈ check_455e1f8db19a_38.verbs, e.measure v check_455e1f8db19a_38.subject = .yes) ∧
    review check_455e1f8db19a_38 {e with outcome := f} = ((review check_455e1f8db19a_38 e).1, f check_455e1f8db19a_38.subject) :=
  ⟨recorded_iff check_455e1f8db19a_38 e, outcome_independent check_455e1f8db19a_38 e f⟩
example : tests check_455e1f8db19a_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
原文节选
第六十六条（节选）　自治区依法加强国际科技创新交流合作，建立健全产业技术研发合作机制，参与实施“一带一路”科技创新行动计划，服务建设我国向北开放重要桥头堡。
地方行动与政策成效分开记录
-/
def check_455e1f8db19a_66 : Rule :=
  ⟨"自治区依法", ["加强"], "国际科技创新交流合作，建立健全产业技术研发合作机制，参与实施“一带一路”科技创新行动计划，服务建设我国向北开放重要桥头堡"⟩
theorem rule_455e1f8db19a_66 (e : Evidence) (f : String → Fact) :
    ((review check_455e1f8db19a_66 e).1 = .recorded ↔
      check_455e1f8db19a_66.verbs ≠ [] ∧ e.scope check_455e1f8db19a_66.context = .yes ∧
      e.sameSubject check_455e1f8db19a_66.subject = .yes ∧
      ∀ v ∈ check_455e1f8db19a_66.verbs, e.measure v check_455e1f8db19a_66.subject = .yes) ∧
    review check_455e1f8db19a_66 {e with outcome := f} = ((review check_455e1f8db19a_66 e).1, f check_455e1f8db19a_66.subject) :=
  ⟨recorded_iff check_455e1f8db19a_66 e, outcome_independent check_455e1f8db19a_66 e f⟩
example : tests check_455e1f8db19a_66 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35a6d5850e24
原文节选
第五十二条（节选）　旗县级以上人民政府鼓励和支持粮食生产经营者推广运用先进、实用、高效的新技术、新装备、新设施，增强节粮减损能力，有效减少粮食生产、储存、流通、加工等环节的损失损耗。
同一事项的两项地方行动记录
-/
def check_feef28811da8_52 : Rule :=
  ⟨"旗县级以上人民政府", ["鼓励", "支持"], "粮食生产经营者推广运用先进、实用、高效的新技术、新装备、新设施，增强节粮减损能力，有效减少粮食生产、储存、流通、加工等环节的损失损耗"⟩
theorem rule_feef28811da8_52 (e : Evidence) (f : String → Fact) :
    ((review check_feef28811da8_52 e).1 = .recorded ↔
      check_feef28811da8_52.verbs ≠ [] ∧ e.scope check_feef28811da8_52.context = .yes ∧
      e.sameSubject check_feef28811da8_52.subject = .yes ∧
      ∀ v ∈ check_feef28811da8_52.verbs, e.measure v check_feef28811da8_52.subject = .yes) ∧
    review check_feef28811da8_52 {e with outcome := f} = ((review check_feef28811da8_52 e).1, f check_feef28811da8_52.subject) :=
  ⟨recorded_iff check_feef28811da8_52 e, outcome_independent check_feef28811da8_52 e f⟩
example : tests check_feef28811da8_52 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
