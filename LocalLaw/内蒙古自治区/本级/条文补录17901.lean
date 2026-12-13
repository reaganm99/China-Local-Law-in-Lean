import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区乌海市及周边地区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b2e3513225
原文节选
第三条（节选）　乌海市及周边地区大气污染防治坚持中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，以改善大气环境质量为目标，坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则。
制度和政策行动的记录与成效分核
-/
def check_53686dbd0bf8_3 : Rule :=
  ⟨"乌海市及周边地区大气污染防治", ["坚持"], "中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，以改善大气环境质量为目标，坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则"⟩
theorem rule_53686dbd0bf8_3 (e : Evidence) (f : String → Fact) :
    ((review check_53686dbd0bf8_3 e).1 = .recorded ↔
      check_53686dbd0bf8_3.verbs ≠ [] ∧ e.scope check_53686dbd0bf8_3.context = .yes ∧
      e.sameSubject check_53686dbd0bf8_3.subject = .yes ∧
      ∀ v ∈ check_53686dbd0bf8_3.verbs, e.measure v check_53686dbd0bf8_3.subject = .yes) ∧
    review check_53686dbd0bf8_3 {e with outcome := f} = ((review check_53686dbd0bf8_3 e).1, f check_53686dbd0bf8_3.subject) :=
  ⟨recorded_iff check_53686dbd0bf8_3 e, outcome_independent check_53686dbd0bf8_3 e f⟩
example : tests check_53686dbd0bf8_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae35a4a623b2
原文节选
第十五条（节选）　统筹产业发展和人才培养开发规划，加强产业人才需求预测，加快培育重点行业、重要领域、战略性新兴产业人才，完善产学研用结合的协同育人模式。
制度和政策行动的记录与成效分核
-/
def check_1ae0a7d47f2d_15 : Rule :=
  ⟨"统筹产业发展和人才培养开发规划，", ["加强"], "产业人才需求预测，加快培育重点行业、重要领域、战略性新兴产业人才，完善产学研用结合的协同育人模式"⟩
theorem rule_1ae0a7d47f2d_15 (e : Evidence) (f : String → Fact) :
    ((review check_1ae0a7d47f2d_15 e).1 = .recorded ↔
      check_1ae0a7d47f2d_15.verbs ≠ [] ∧ e.scope check_1ae0a7d47f2d_15.context = .yes ∧
      e.sameSubject check_1ae0a7d47f2d_15.subject = .yes ∧
      ∀ v ∈ check_1ae0a7d47f2d_15.verbs, e.measure v check_1ae0a7d47f2d_15.subject = .yes) ∧
    review check_1ae0a7d47f2d_15 {e with outcome := f} = ((review check_1ae0a7d47f2d_15 e).1, f check_1ae0a7d47f2d_15.subject) :=
  ⟨recorded_iff check_1ae0a7d47f2d_15 e, outcome_independent check_1ae0a7d47f2d_15 e f⟩
example : tests check_1ae0a7d47f2d_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f0fa0bc753f
原文节选
第四十一条（节选）　实施代表建议、批评和意见网上提交、交办、办理和答复工作机制，推进代表建议、批评和意见及其办理结果、代表满意度的公开工作。
制度和政策行动的记录与成效分核
-/
def check_9fc243516b90_41 : Rule :=
  ⟨"实施代表建议、批评和意见网上提交、交办、办理和答复工作机制，", ["推进"], "代表建议、批评和意见及其办理结果、代表满意度的公开工作"⟩
theorem rule_9fc243516b90_41 (e : Evidence) (f : String → Fact) :
    ((review check_9fc243516b90_41 e).1 = .recorded ↔
      check_9fc243516b90_41.verbs ≠ [] ∧ e.scope check_9fc243516b90_41.context = .yes ∧
      e.sameSubject check_9fc243516b90_41.subject = .yes ∧
      ∀ v ∈ check_9fc243516b90_41.verbs, e.measure v check_9fc243516b90_41.subject = .yes) ∧
    review check_9fc243516b90_41 {e with outcome := f} = ((review check_9fc243516b90_41 e).1, f check_9fc243516b90_41.subject) :=
  ⟨recorded_iff check_9fc243516b90_41 e, outcome_independent check_9fc243516b90_41 e f⟩
example : tests check_9fc243516b90_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第五条（节选）　常务委员会践行以人民为中心的发展思想，坚持全过程人民民主，密切联系人民群众，听取和反映各族人民的意见和建议，加强同人大代表的联系，接受人大代表和人民群众的监督。
制度和政策行动的记录与成效分核
-/
def check_3f6593e7d9cb_5 : Rule :=
  ⟨"常务委员会践行以人民为中心的发展思想，", ["坚持"], "全过程人民民主，密切联系人民群众，听取和反映各族人民的意见和建议，加强同人大代表的联系，接受人大代表和人民群众的监督"⟩
theorem rule_3f6593e7d9cb_5 (e : Evidence) (f : String → Fact) :
    ((review check_3f6593e7d9cb_5 e).1 = .recorded ↔
      check_3f6593e7d9cb_5.verbs ≠ [] ∧ e.scope check_3f6593e7d9cb_5.context = .yes ∧
      e.sameSubject check_3f6593e7d9cb_5.subject = .yes ∧
      ∀ v ∈ check_3f6593e7d9cb_5.verbs, e.measure v check_3f6593e7d9cb_5.subject = .yes) ∧
    review check_3f6593e7d9cb_5 {e with outcome := f} = ((review check_3f6593e7d9cb_5 e).1, f check_3f6593e7d9cb_5.subject) :=
  ⟨recorded_iff check_3f6593e7d9cb_5 e, outcome_independent check_3f6593e7d9cb_5 e f⟩
example : tests check_3f6593e7d9cb_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a1fa41530b
原文节选
第十四条（节选）　常务委员会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为常务委员会组成人员和列席人员履职提供便利和服务。
制度和政策行动的记录与成效分核
-/
def check_b034799a37f9_14 : Rule :=
  ⟨"常务委员会会议运用现代信息技术，", ["推进"], "会议文件资料电子化，采用网络视频等方式为常务委员会组成人员和列席人员履职提供便利和服务"⟩
theorem rule_b034799a37f9_14 (e : Evidence) (f : String → Fact) :
    ((review check_b034799a37f9_14 e).1 = .recorded ↔
      check_b034799a37f9_14.verbs ≠ [] ∧ e.scope check_b034799a37f9_14.context = .yes ∧
      e.sameSubject check_b034799a37f9_14.subject = .yes ∧
      ∀ v ∈ check_b034799a37f9_14.verbs, e.measure v check_b034799a37f9_14.subject = .yes) ∧
    review check_b034799a37f9_14 {e with outcome := f} = ((review check_b034799a37f9_14 e).1, f check_b034799a37f9_14.subject) :=
  ⟨recorded_iff check_b034799a37f9_14 e, outcome_independent check_b034799a37f9_14 e f⟩
example : tests check_b034799a37f9_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第三条（节选）　内蒙古是我国第一个实行民族区域自治制度的自治区，具有民族团结的光荣传统。
制度和政策行动的记录与成效分核
-/
def check_097263a8fa0a_3 : Rule :=
  ⟨"内蒙古是我国第一个", ["实行"], "民族区域自治制度的自治区，具有民族团结的光荣传统"⟩
theorem rule_097263a8fa0a_3 (e : Evidence) (f : String → Fact) :
    ((review check_097263a8fa0a_3 e).1 = .recorded ↔
      check_097263a8fa0a_3.verbs ≠ [] ∧ e.scope check_097263a8fa0a_3.context = .yes ∧
      e.sameSubject check_097263a8fa0a_3.subject = .yes ∧
      ∀ v ∈ check_097263a8fa0a_3.verbs, e.measure v check_097263a8fa0a_3.subject = .yes) ∧
    review check_097263a8fa0a_3 {e with outcome := f} = ((review check_097263a8fa0a_3 e).1, f check_097263a8fa0a_3.subject) :=
  ⟨recorded_iff check_097263a8fa0a_3 e, outcome_independent check_097263a8fa0a_3 e f⟩
example : tests check_097263a8fa0a_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第十三条（节选）　坚定文化自信，坚守中华文化立场，推动中华优秀传统文化创造性转化、创新性发展，不断增强中华优秀传统文化的生命力和影响力。
制度和政策行动的记录与成效分核
-/
def check_097263a8fa0a_13 : Rule :=
  ⟨"坚定文化自信，坚守中华文化立场，", ["推动"], "中华优秀传统文化创造性转化、创新性发展，不断增强中华优秀传统文化的生命力和影响力"⟩
theorem rule_097263a8fa0a_13 (e : Evidence) (f : String → Fact) :
    ((review check_097263a8fa0a_13 e).1 = .recorded ↔
      check_097263a8fa0a_13.verbs ≠ [] ∧ e.scope check_097263a8fa0a_13.context = .yes ∧
      e.sameSubject check_097263a8fa0a_13.subject = .yes ∧
      ∀ v ∈ check_097263a8fa0a_13.verbs, e.measure v check_097263a8fa0a_13.subject = .yes) ∧
    review check_097263a8fa0a_13 {e with outcome := f} = ((review check_097263a8fa0a_13 e).1, f check_097263a8fa0a_13.subject) :=
  ⟨recorded_iff check_097263a8fa0a_13 e, outcome_independent check_097263a8fa0a_13 e f⟩
example : tests check_097263a8fa0a_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第十四条（节选）　围绕立德树人根本任务，将铸牢中华民族共同体意识纳入国民教育、干部教育、青少年教育、社会教育，深化中华民族共同体理论研究，引导各族群众深刻认识中华民族是政治共同体、利益共同体、文化共同体、命运共同体。
制度和政策行动的记录与成效分核
-/
def check_097263a8fa0a_14 : Rule :=
  ⟨"围绕立德树人根本任务，将铸牢中华民族共同体意识纳入国民教育、干部教育、青少年教育、社会教育，", ["深化"], "中华民族共同体理论研究，引导各族群众深刻认识中华民族是政治共同体、利益共同体、文化共同体、命运共同体"⟩
theorem rule_097263a8fa0a_14 (e : Evidence) (f : String → Fact) :
    ((review check_097263a8fa0a_14 e).1 = .recorded ↔
      check_097263a8fa0a_14.verbs ≠ [] ∧ e.scope check_097263a8fa0a_14.context = .yes ∧
      e.sameSubject check_097263a8fa0a_14.subject = .yes ∧
      ∀ v ∈ check_097263a8fa0a_14.verbs, e.measure v check_097263a8fa0a_14.subject = .yes) ∧
    review check_097263a8fa0a_14 {e with outcome := f} = ((review check_097263a8fa0a_14 e).1, f check_097263a8fa0a_14.subject) :=
  ⟨recorded_iff check_097263a8fa0a_14 e, outcome_independent check_097263a8fa0a_14 e f⟩
example : tests check_097263a8fa0a_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第二十二条（节选）　实施中国传统村落保护工程，加强历史文化名城名镇名村、历史文化街区、名人故居保护，做好传统民居、历史建筑、农牧业文化遗产、工业遗产、自然遗产保护。
制度和政策行动的记录与成效分核
-/
def check_097263a8fa0a_22 : Rule :=
  ⟨"实施中国传统村落保护工程，", ["加强"], "历史文化名城名镇名村、历史文化街区、名人故居保护，做好传统民居、历史建筑、农牧业文化遗产、工业遗产、自然遗产保护"⟩
theorem rule_097263a8fa0a_22 (e : Evidence) (f : String → Fact) :
    ((review check_097263a8fa0a_22 e).1 = .recorded ↔
      check_097263a8fa0a_22.verbs ≠ [] ∧ e.scope check_097263a8fa0a_22.context = .yes ∧
      e.sameSubject check_097263a8fa0a_22.subject = .yes ∧
      ∀ v ∈ check_097263a8fa0a_22.verbs, e.measure v check_097263a8fa0a_22.subject = .yes) ∧
    review check_097263a8fa0a_22 {e with outcome := f} = ((review check_097263a8fa0a_22 e).1, f check_097263a8fa0a_22.subject) :=
  ⟨recorded_iff check_097263a8fa0a_22 e, outcome_independent check_097263a8fa0a_22 e f⟩
example : tests check_097263a8fa0a_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第二十三条（节选）　实施非物质文化遗产传承发展工程，支持各民族优秀传统习俗、传统节庆、传统艺术、传统手工艺等的保护和传承，推动非物质文化遗产在继承中发展，在发展中继承，促进各民族文化的传承保护和创新交融。
制度和政策行动的记录与成效分核
-/
def check_097263a8fa0a_23 : Rule :=
  ⟨"实施非物质文化遗产传承发展工程，", ["支持"], "各民族优秀传统习俗、传统节庆、传统艺术、传统手工艺等的保护和传承，推动非物质文化遗产在继承中发展，在发展中继承，促进各民族文化的传承保护和创新交融"⟩
theorem rule_097263a8fa0a_23 (e : Evidence) (f : String → Fact) :
    ((review check_097263a8fa0a_23 e).1 = .recorded ↔
      check_097263a8fa0a_23.verbs ≠ [] ∧ e.scope check_097263a8fa0a_23.context = .yes ∧
      e.sameSubject check_097263a8fa0a_23.subject = .yes ∧
      ∀ v ∈ check_097263a8fa0a_23.verbs, e.measure v check_097263a8fa0a_23.subject = .yes) ∧
    review check_097263a8fa0a_23 {e with outcome := f} = ((review check_097263a8fa0a_23 e).1, f check_097263a8fa0a_23.subject) :=
  ⟨recorded_iff check_097263a8fa0a_23 e, outcome_independent check_097263a8fa0a_23 e f⟩
example : tests check_097263a8fa0a_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第二十四条（节选）　挖掘整理内蒙古优秀文学、音乐、舞蹈、美术、书法、戏曲、传统剧目等，加强文物古籍保护、研究、利用，弘扬蕴含其中的民族团结进步思想内涵，做好各民族经典文献互译出版工作。
制度和政策行动的记录与成效分核
-/
def check_097263a8fa0a_24 : Rule :=
  ⟨"挖掘整理内蒙古优秀文学、音乐、舞蹈、美术、书法、戏曲、传统剧目等，", ["加强"], "文物古籍保护、研究、利用，弘扬蕴含其中的民族团结进步思想内涵，做好各民族经典文献互译出版工作"⟩
theorem rule_097263a8fa0a_24 (e : Evidence) (f : String → Fact) :
    ((review check_097263a8fa0a_24 e).1 = .recorded ↔
      check_097263a8fa0a_24.verbs ≠ [] ∧ e.scope check_097263a8fa0a_24.context = .yes ∧
      e.sameSubject check_097263a8fa0a_24.subject = .yes ∧
      ∀ v ∈ check_097263a8fa0a_24.verbs, e.measure v check_097263a8fa0a_24.subject = .yes) ∧
    review check_097263a8fa0a_24 {e with outcome := f} = ((review check_097263a8fa0a_24 e).1, f check_097263a8fa0a_24.subject) :=
  ⟨recorded_iff check_097263a8fa0a_24 e, outcome_independent check_097263a8fa0a_24 e f⟩
example : tests check_097263a8fa0a_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第三十条（节选）　实现巩固拓展脱贫攻坚成果同乡村振兴有效衔接，完善农村牧区低收入人口和欠发达地区帮扶机制，健全防止返贫监测和帮扶机制。
制度和政策行动的记录与成效分核
-/
def check_097263a8fa0a_30 : Rule :=
  ⟨"实现巩固拓展脱贫攻坚成果同乡村振兴有效衔接，", ["完善"], "农村牧区低收入人口和欠发达地区帮扶机制，健全防止返贫监测和帮扶机制"⟩
theorem rule_097263a8fa0a_30 (e : Evidence) (f : String → Fact) :
    ((review check_097263a8fa0a_30 e).1 = .recorded ↔
      check_097263a8fa0a_30.verbs ≠ [] ∧ e.scope check_097263a8fa0a_30.context = .yes ∧
      e.sameSubject check_097263a8fa0a_30.subject = .yes ∧
      ∀ v ∈ check_097263a8fa0a_30.verbs, e.measure v check_097263a8fa0a_30.subject = .yes) ∧
    review check_097263a8fa0a_30 {e with outcome := f} = ((review check_097263a8fa0a_30 e).1, f check_097263a8fa0a_30.subject) :=
  ⟨recorded_iff check_097263a8fa0a_30 e, outcome_independent check_097263a8fa0a_30 e f⟩
example : tests check_097263a8fa0a_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第三十五条（节选）　牢固树立绿水青山就是金山银山的理念，统筹推进山水林田湖草沙系统治理，把草原、森林生态系统保护作为首要任务，坚持自然恢复为主的方针，遵循生态系统内在的机理和规律，科学规划和实施重要生态系统保护修复工程，建立多元化生态补偿机制，落实最严格的草原生态保护制度，积极创建国家生态文明试验区。
制度和政策行动的记录与成效分核
-/
def check_097263a8fa0a_35 : Rule :=
  ⟨"牢固树立绿水青山就是金山银山的理念，统筹", ["推进"], "山水林田湖草沙系统治理，把草原、森林生态系统保护作为首要任务，坚持自然恢复为主的方针，遵循生态系统内在的机理和规律，科学规划和实施重要生态系统保护修复工程，建立多元化生态补偿机制，落实最严格的草原生态保护制度，积极创建国家生态文明试验区"⟩
theorem rule_097263a8fa0a_35 (e : Evidence) (f : String → Fact) :
    ((review check_097263a8fa0a_35 e).1 = .recorded ↔
      check_097263a8fa0a_35.verbs ≠ [] ∧ e.scope check_097263a8fa0a_35.context = .yes ∧
      e.sameSubject check_097263a8fa0a_35.subject = .yes ∧
      ∀ v ∈ check_097263a8fa0a_35.verbs, e.measure v check_097263a8fa0a_35.subject = .yes) ∧
    review check_097263a8fa0a_35 {e with outcome := f} = ((review check_097263a8fa0a_35 e).1, f check_097263a8fa0a_35.subject) :=
  ⟨recorded_iff check_097263a8fa0a_35 e, outcome_independent check_097263a8fa0a_35 e f⟩
example : tests check_097263a8fa0a_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第三十六条（节选）　开展民族团结进步创建，坚持重在平时、重在交心、重在行动、重在基层的理念，按照人文化、实体化、大众化总要求，全面深入持久开展创建工作，让中华民族共同体意识根植各族群众心灵深处。
制度和政策行动的记录与成效分核
-/
def check_097263a8fa0a_36 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["开展"], "民族团结进步创建，坚持重在平时、重在交心、重在行动、重在基层的理念，按照人文化、实体化、大众化总要求，全面深入持久开展创建工作，让中华民族共同体意识根植各族群众心灵深处"⟩
theorem rule_097263a8fa0a_36 (e : Evidence) (f : String → Fact) :
    ((review check_097263a8fa0a_36 e).1 = .recorded ↔
      check_097263a8fa0a_36.verbs ≠ [] ∧ e.scope check_097263a8fa0a_36.context = .yes ∧
      e.sameSubject check_097263a8fa0a_36.subject = .yes ∧
      ∀ v ∈ check_097263a8fa0a_36.verbs, e.measure v check_097263a8fa0a_36.subject = .yes) ∧
    review check_097263a8fa0a_36 {e with outcome := f} = ((review check_097263a8fa0a_36 e).1, f check_097263a8fa0a_36.subject) :=
  ⟨recorded_iff check_097263a8fa0a_36 e, outcome_independent check_097263a8fa0a_36 e f⟩
example : tests check_097263a8fa0a_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ef07720d1284
原文节选
第四条（节选）　建立以企业为主体，市场为导向、产学研深度融合的科技成果转化机制，发挥企业在研究开发投入，方向选择，项目实施和成果应用中的主导作用，促进科技成果转化。
制度和政策行动的记录与成效分核
-/
def check_f430d07044b0_4 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "以企业为主体，市场为导向、产学研深度融合的科技成果转化机制，发挥企业在研究开发投入，方向选择，项目实施和成果应用中的主导作用，促进科技成果转化"⟩
theorem rule_f430d07044b0_4 (e : Evidence) (f : String → Fact) :
    ((review check_f430d07044b0_4 e).1 = .recorded ↔
      check_f430d07044b0_4.verbs ≠ [] ∧ e.scope check_f430d07044b0_4.context = .yes ∧
      e.sameSubject check_f430d07044b0_4.subject = .yes ∧
      ∀ v ∈ check_f430d07044b0_4.verbs, e.measure v check_f430d07044b0_4.subject = .yes) ∧
    review check_f430d07044b0_4 {e with outcome := f} = ((review check_f430d07044b0_4 e).1, f check_f430d07044b0_4.subject) :=
  ⟨recorded_iff check_f430d07044b0_4 e, outcome_independent check_f430d07044b0_4 e f⟩
example : tests check_f430d07044b0_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289264084903
原文节选
第十四条（节选）　技防系统按照风险等级和投资额实行分级管理。
制度和政策行动的记录与成效分核
-/
def check_6747831494dc_14 : Rule :=
  ⟨"技防系统按照风险等级和投资额", ["实行"], "分级管理"⟩
theorem rule_6747831494dc_14 (e : Evidence) (f : String → Fact) :
    ((review check_6747831494dc_14 e).1 = .recorded ↔
      check_6747831494dc_14.verbs ≠ [] ∧ e.scope check_6747831494dc_14.context = .yes ∧
      e.sameSubject check_6747831494dc_14.subject = .yes ∧
      ∀ v ∈ check_6747831494dc_14.verbs, e.measure v check_6747831494dc_14.subject = .yes) ∧
    review check_6747831494dc_14 {e with outcome := f} = ((review check_6747831494dc_14 e).1, f check_6747831494dc_14.subject) :=
  ⟨recorded_iff check_6747831494dc_14 e, outcome_independent check_6747831494dc_14 e f⟩
example : tests check_6747831494dc_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区公路工程质量监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c998412f89
原文节选
第七条（节选）　公路工程实行质量责任终身制。
制度和政策行动的记录与成效分核
-/
def check_a1c634755d37_7 : Rule :=
  ⟨"公路工程", ["实行"], "质量责任终身制"⟩
theorem rule_a1c634755d37_7 (e : Evidence) (f : String → Fact) :
    ((review check_a1c634755d37_7 e).1 = .recorded ↔
      check_a1c634755d37_7.verbs ≠ [] ∧ e.scope check_a1c634755d37_7.context = .yes ∧
      e.sameSubject check_a1c634755d37_7.subject = .yes ∧
      ∀ v ∈ check_a1c634755d37_7.verbs, e.measure v check_a1c634755d37_7.subject = .yes) ∧
    review check_a1c634755d37_7 {e with outcome := f} = ((review check_a1c634755d37_7 e).1, f check_a1c634755d37_7.subject) :=
  ⟨recorded_iff check_a1c634755d37_7 e, outcome_independent check_a1c634755d37_7 e f⟩
example : tests check_a1c634755d37_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区农业节水灌溉条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b19a36435e4
原文节选
第二十条（节选）　集体、个人投资兴建的小型农业节水灌溉工程，实行自建、自有、自管、自用。
制度和政策行动的记录与成效分核
-/
def check_39abc3102604_20 : Rule :=
  ⟨"集体、个人投资兴建的小型农业节水灌溉工程，", ["实行"], "自建、自有、自管、自用"⟩
theorem rule_39abc3102604_20 (e : Evidence) (f : String → Fact) :
    ((review check_39abc3102604_20 e).1 = .recorded ↔
      check_39abc3102604_20.verbs ≠ [] ∧ e.scope check_39abc3102604_20.context = .yes ∧
      e.sameSubject check_39abc3102604_20.subject = .yes ∧
      ∀ v ∈ check_39abc3102604_20.verbs, e.measure v check_39abc3102604_20.subject = .yes) ∧
    review check_39abc3102604_20 {e with outcome := f} = ((review check_39abc3102604_20 e).1, f check_39abc3102604_20.subject) :=
  ⟨recorded_iff check_39abc3102604_20 e, outcome_independent check_39abc3102604_20 e f⟩
example : tests check_39abc3102604_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区农村牧区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e73276265c
原文节选
第三条（节选）　农村牧区扶贫开发遵循政府主导、社会参与、自力更生的原则，实行扶贫开发与农村牧区最低生活保障制度有效衔接。
制度和政策行动的记录与成效分核
-/
def check_c79355125bd7_3 : Rule :=
  ⟨"农村牧区扶贫开发", ["遵循"], "政府主导、社会参与、自力更生的原则，实行扶贫开发与农村牧区最低生活保障制度有效衔接"⟩
theorem rule_c79355125bd7_3 (e : Evidence) (f : String → Fact) :
    ((review check_c79355125bd7_3 e).1 = .recorded ↔
      check_c79355125bd7_3.verbs ≠ [] ∧ e.scope check_c79355125bd7_3.context = .yes ∧
      e.sameSubject check_c79355125bd7_3.subject = .yes ∧
      ∀ v ∈ check_c79355125bd7_3.verbs, e.measure v check_c79355125bd7_3.subject = .yes) ∧
    review check_c79355125bd7_3 {e with outcome := f} = ((review check_c79355125bd7_3 e).1, f check_c79355125bd7_3.subject) :=
  ⟨recorded_iff check_c79355125bd7_3 e, outcome_independent check_c79355125bd7_3 e f⟩
example : tests check_c79355125bd7_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区农用薄膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f1667e9755e
原文节选
第三条（节选）　农用薄膜污染防治坚持中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，遵循预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则。
制度和政策行动的记录与成效分核
-/
def check_9d63519564a1_3 : Rule :=
  ⟨"农用薄膜污染防治", ["坚持"], "中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，遵循预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则"⟩
theorem rule_9d63519564a1_3 (e : Evidence) (f : String → Fact) :
    ((review check_9d63519564a1_3 e).1 = .recorded ↔
      check_9d63519564a1_3.verbs ≠ [] ∧ e.scope check_9d63519564a1_3.context = .yes ∧
      e.sameSubject check_9d63519564a1_3.subject = .yes ∧
      ∀ v ∈ check_9d63519564a1_3.verbs, e.measure v check_9d63519564a1_3.subject = .yes) ∧
    review check_9d63519564a1_3 {e with outcome := f} = ((review check_9d63519564a1_3 e).1, f check_9d63519564a1_3.subject) :=
  ⟨recorded_iff check_9d63519564a1_3 e, outcome_independent check_9d63519564a1_3 e f⟩
example : tests check_9d63519564a1_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区出生缺陷防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f1a664027ec
原文节选
第十二条（节选）　出生缺陷防治实行三级预防。
制度和政策行动的记录与成效分核
-/
def check_196bc935b676_12 : Rule :=
  ⟨"出生缺陷防治", ["实行"], "三级预防"⟩
theorem rule_196bc935b676_12 (e : Evidence) (f : String → Fact) :
    ((review check_196bc935b676_12 e).1 = .recorded ↔
      check_196bc935b676_12.verbs ≠ [] ∧ e.scope check_196bc935b676_12.context = .yes ∧
      e.sameSubject check_196bc935b676_12.subject = .yes ∧
      ∀ v ∈ check_196bc935b676_12.verbs, e.measure v check_196bc935b676_12.subject = .yes) ∧
    review check_196bc935b676_12 {e with outcome := f} = ((review check_196bc935b676_12 e).1, f check_196bc935b676_12.subject) :=
  ⟨recorded_iff check_196bc935b676_12 e, outcome_independent check_196bc935b676_12 e f⟩
example : tests check_196bc935b676_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3cdf77418
原文节选
第三条（节选）　土壤污染防治坚持中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，坚持风险管控，保障农产品质量安全、人居环境安全。
制度和政策行动的记录与成效分核
-/
def check_9e57b1f6a8cd_3 : Rule :=
  ⟨"土壤污染防治", ["坚持"], "中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，坚持风险管控，保障农产品质量安全、人居环境安全"⟩
theorem rule_9e57b1f6a8cd_3 (e : Evidence) (f : String → Fact) :
    ((review check_9e57b1f6a8cd_3 e).1 = .recorded ↔
      check_9e57b1f6a8cd_3.verbs ≠ [] ∧ e.scope check_9e57b1f6a8cd_3.context = .yes ∧
      e.sameSubject check_9e57b1f6a8cd_3.subject = .yes ∧
      ∀ v ∈ check_9e57b1f6a8cd_3.verbs, e.measure v check_9e57b1f6a8cd_3.subject = .yes) ∧
    review check_9e57b1f6a8cd_3 {e with outcome := f} = ((review check_9e57b1f6a8cd_3 e).1, f check_9e57b1f6a8cd_3.subject) :=
  ⟨recorded_iff check_9e57b1f6a8cd_3 e, outcome_independent check_9e57b1f6a8cd_3 e f⟩
example : tests check_9e57b1f6a8cd_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b495ebbd6187b
原文节选
第三条（节选）　地方病防治工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，实行预防为主、防治结合的方针。
制度和政策行动的记录与成效分核
-/
def check_d67b3554f5c8_3 : Rule :=
  ⟨"地方病防治工作", ["坚持"], "中国共产党的领导，以铸牢中华民族共同体意识为主线，实行预防为主、防治结合的方针"⟩
theorem rule_d67b3554f5c8_3 (e : Evidence) (f : String → Fact) :
    ((review check_d67b3554f5c8_3 e).1 = .recorded ↔
      check_d67b3554f5c8_3.verbs ≠ [] ∧ e.scope check_d67b3554f5c8_3.context = .yes ∧
      e.sameSubject check_d67b3554f5c8_3.subject = .yes ∧
      ∀ v ∈ check_d67b3554f5c8_3.verbs, e.measure v check_d67b3554f5c8_3.subject = .yes) ∧
    review check_d67b3554f5c8_3 {e with outcome := f} = ((review check_d67b3554f5c8_3 e).1, f check_d67b3554f5c8_3.subject) :=
  ⟨recorded_iff check_d67b3554f5c8_3 e, outcome_independent check_d67b3554f5c8_3 e f⟩
example : tests check_d67b3554f5c8_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文节选
第四条（节选）　城镇基本医疗保险坚持全覆盖、保基本、多层次、可持续的方针，遵循享受待遇权利与履行缴费义务相对应、保障水平与经济社会发展水平相适应的原则。
制度和政策行动的记录与成效分核
-/
def check_0900a18a86fb_4 : Rule :=
  ⟨"城镇基本医疗保险", ["坚持"], "全覆盖、保基本、多层次、可持续的方针，遵循享受待遇权利与履行缴费义务相对应、保障水平与经济社会发展水平相适应的原则"⟩
theorem rule_0900a18a86fb_4 (e : Evidence) (f : String → Fact) :
    ((review check_0900a18a86fb_4 e).1 = .recorded ↔
      check_0900a18a86fb_4.verbs ≠ [] ∧ e.scope check_0900a18a86fb_4.context = .yes ∧
      e.sameSubject check_0900a18a86fb_4.subject = .yes ∧
      ∀ v ∈ check_0900a18a86fb_4.verbs, e.measure v check_0900a18a86fb_4.subject = .yes) ∧
    review check_0900a18a86fb_4 {e with outcome := f} = ((review check_0900a18a86fb_4 e).1, f check_0900a18a86fb_4.subject) :=
  ⟨recorded_iff check_0900a18a86fb_4 e, outcome_independent check_0900a18a86fb_4 e f⟩
example : tests check_0900a18a86fb_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae
原文节选
第三条（节选）　大气污染防治坚持中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，以改善大气环境质量为目标，坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则。
制度和政策行动的记录与成效分核
-/
def check_d4b55fb3a4a9_3 : Rule :=
  ⟨"大气污染防治", ["坚持"], "中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，以改善大气环境质量为目标，坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则"⟩
theorem rule_d4b55fb3a4a9_3 (e : Evidence) (f : String → Fact) :
    ((review check_d4b55fb3a4a9_3 e).1 = .recorded ↔
      check_d4b55fb3a4a9_3.verbs ≠ [] ∧ e.scope check_d4b55fb3a4a9_3.context = .yes ∧
      e.sameSubject check_d4b55fb3a4a9_3.subject = .yes ∧
      ∀ v ∈ check_d4b55fb3a4a9_3.verbs, e.measure v check_d4b55fb3a4a9_3.subject = .yes) ∧
    review check_d4b55fb3a4a9_3 {e with outcome := f} = ((review check_d4b55fb3a4a9_3 e).1, f check_d4b55fb3a4a9_3.subject) :=
  ⟨recorded_iff check_d4b55fb3a4a9_3 e, outcome_independent check_d4b55fb3a4a9_3 e f⟩
example : tests check_d4b55fb3a4a9_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区大青山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c4c7c82207
原文节选
第四条（节选）　保护区建设坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，贯彻党和国家路线方针政策、决策部署，践行绿水青山就是金山银山理念，坚持以人民为中心的发展思想，坚持生态保护第一、统筹保护和发展，坚持因地制宜、突出特色，构建政府主导、多方参与、社会共享的机制，实现生态保护、绿色发展、民生改善相统一。
制度和政策行动的记录与成效分核
-/
def check_f312c8f03281_4 : Rule :=
  ⟨"保护区建设", ["坚持"], "中国共产党的领导，以铸牢中华民族共同体意识为主线，贯彻党和国家路线方针政策、决策部署，践行绿水青山就是金山银山理念，坚持以人民为中心的发展思想，坚持生态保护第一、统筹保护和发展，坚持因地制宜、突出特色，构建政府主导、多方参与、社会共享的机制，实现生态保护、绿色发展、民生改善相统一"⟩
theorem rule_f312c8f03281_4 (e : Evidence) (f : String → Fact) :
    ((review check_f312c8f03281_4 e).1 = .recorded ↔
      check_f312c8f03281_4.verbs ≠ [] ∧ e.scope check_f312c8f03281_4.context = .yes ∧
      e.sameSubject check_f312c8f03281_4.subject = .yes ∧
      ∀ v ∈ check_f312c8f03281_4.verbs, e.measure v check_f312c8f03281_4.subject = .yes) ∧
    review check_f312c8f03281_4 {e with outcome := f} = ((review check_f312c8f03281_4 e).1, f check_f312c8f03281_4.subject) :=
  ⟨recorded_iff check_f312c8f03281_4 e, outcome_independent check_f312c8f03281_4 e f⟩
example : tests check_f312c8f03281_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第三十九条（节选）　苏木、乡、民族乡、镇的人民代表大会代表在本级人民代表大会闭会期间，根据统一安排，开展调研等活动；
制度和政策行动的记录与成效分核
-/
def check_527de15b9cc5_39 : Rule :=
  ⟨"苏木、乡、民族乡、镇的人民代表大会代表在本级人民代表大会闭会期间，根据统一安排，", ["开展"], "调研等活动"⟩
theorem rule_527de15b9cc5_39 (e : Evidence) (f : String → Fact) :
    ((review check_527de15b9cc5_39 e).1 = .recorded ↔
      check_527de15b9cc5_39.verbs ≠ [] ∧ e.scope check_527de15b9cc5_39.context = .yes ∧
      e.sameSubject check_527de15b9cc5_39.subject = .yes ∧
      ∀ v ∈ check_527de15b9cc5_39.verbs, e.measure v check_527de15b9cc5_39.subject = .yes) ∧
    review check_527de15b9cc5_39 {e with outcome := f} = ((review check_527de15b9cc5_39 e).1, f check_527de15b9cc5_39.subject) :=
  ⟨recorded_iff check_527de15b9cc5_39 e, outcome_independent check_527de15b9cc5_39 e f⟩
example : tests check_527de15b9cc5_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056a7ed6a311c
原文节选
第三条（节选）　残疾人保障工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，健全政府主导、部门各负其责、社会广泛参与、残疾人组织有效发挥作用的工作机制，切实保障残疾人平等权益，不断增进残疾人民生福祉。
制度和政策行动的记录与成效分核
-/
def check_19b0aed66228_3 : Rule :=
  ⟨"残疾人保障工作", ["坚持"], "中国共产党的领导，以铸牢中华民族共同体意识为主线，健全政府主导、部门各负其责、社会广泛参与、残疾人组织有效发挥作用的工作机制，切实保障残疾人平等权益，不断增进残疾人民生福祉"⟩
theorem rule_19b0aed66228_3 (e : Evidence) (f : String → Fact) :
    ((review check_19b0aed66228_3 e).1 = .recorded ↔
      check_19b0aed66228_3.verbs ≠ [] ∧ e.scope check_19b0aed66228_3.context = .yes ∧
      e.sameSubject check_19b0aed66228_3.subject = .yes ∧
      ∀ v ∈ check_19b0aed66228_3.verbs, e.measure v check_19b0aed66228_3.subject = .yes) ∧
    review check_19b0aed66228_3 {e with outcome := f} = ((review check_19b0aed66228_3 e).1, f check_19b0aed66228_3.subject) :=
  ⟨recorded_iff check_19b0aed66228_3 e, outcome_independent check_19b0aed66228_3 e f⟩
example : tests check_19b0aed66228_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056a7ed6a311c
原文节选
第三十六条（节选）　文化、广播电视、电影、新闻出版等部门和单位，加强盲文出版和文化资讯建设，加大对盲文、盲人有声读物、残疾人题材的图书、音像制品出版等的扶持力度。
制度和政策行动的记录与成效分核
-/
def check_19b0aed66228_36 : Rule :=
  ⟨"文化、广播电视、电影、新闻出版等部门和单位，", ["加强"], "盲文出版和文化资讯建设，加大对盲文、盲人有声读物、残疾人题材的图书、音像制品出版等的扶持力度"⟩
theorem rule_19b0aed66228_36 (e : Evidence) (f : String → Fact) :
    ((review check_19b0aed66228_36 e).1 = .recorded ↔
      check_19b0aed66228_36.verbs ≠ [] ∧ e.scope check_19b0aed66228_36.context = .yes ∧
      e.sameSubject check_19b0aed66228_36.subject = .yes ∧
      ∀ v ∈ check_19b0aed66228_36.verbs, e.measure v check_19b0aed66228_36.subject = .yes) ∧
    review check_19b0aed66228_36 {e with outcome := f} = ((review check_19b0aed66228_36 e).1, f check_19b0aed66228_36.subject) :=
  ⟨recorded_iff check_19b0aed66228_36 e, outcome_independent check_19b0aed66228_36 e f⟩
example : tests check_19b0aed66228_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48bd9422668a
原文节选
第三条（节选）　献血工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，弘扬社会主义核心价值观，发扬人道主义精神，遵循政府主导、部门协作、公民自愿、社会参与的原则。
制度和政策行动的记录与成效分核
-/
def check_e00354ccbff2_3 : Rule :=
  ⟨"献血工作", ["坚持"], "中国共产党的领导，以铸牢中华民族共同体意识为主线，弘扬社会主义核心价值观，发扬人道主义精神，遵循政府主导、部门协作、公民自愿、社会参与的原则"⟩
theorem rule_e00354ccbff2_3 (e : Evidence) (f : String → Fact) :
    ((review check_e00354ccbff2_3 e).1 = .recorded ↔
      check_e00354ccbff2_3.verbs ≠ [] ∧ e.scope check_e00354ccbff2_3.context = .yes ∧
      e.sameSubject check_e00354ccbff2_3.subject = .yes ∧
      ∀ v ∈ check_e00354ccbff2_3.verbs, e.measure v check_e00354ccbff2_3.subject = .yes) ∧
    review check_e00354ccbff2_3 {e with outcome := f} = ((review check_e00354ccbff2_3 e).1, f check_e00354ccbff2_3.subject) :=
  ⟨recorded_iff check_e00354ccbff2_3 e, outcome_independent check_e00354ccbff2_3 e f⟩
example : tests check_e00354ccbff2_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b50e301d94b58
原文节选
第二条（节选）　就业促进工作坚持以习近平新时代中国特色社会主义思想为指导，坚持中国共产党的领导，牢牢把握党中央对内蒙古的战略定位，完整、准确、全面贯彻新发展理念，以铸牢中华民族共同体意识为主线，积极践行社会主义核心价值观，把扩大就业放在自治区经济社会发展的突出位置，实施就业优先战略，强化积极的就业政策，坚持劳动者自主择业、市场调节就业和政府促进就业的方针，促进高质量充分就业。
制度和政策行动的记录与成效分核
-/
def check_2f69495977ac_2 : Rule :=
  ⟨"就业促进工作", ["坚持"], "以习近平新时代中国特色社会主义思想为指导，坚持中国共产党的领导，牢牢把握党中央对内蒙古的战略定位，完整、准确、全面贯彻新发展理念，以铸牢中华民族共同体意识为主线，积极践行社会主义核心价值观，把扩大就业放在自治区经济社会发展的突出位置，实施就业优先战略，强化积极的就业政策，坚持劳动者自主择业、市场调节就业和政府促进就业的方针，促进高质量充分就业"⟩
theorem rule_2f69495977ac_2 (e : Evidence) (f : String → Fact) :
    ((review check_2f69495977ac_2 e).1 = .recorded ↔
      check_2f69495977ac_2.verbs ≠ [] ∧ e.scope check_2f69495977ac_2.context = .yes ∧
      e.sameSubject check_2f69495977ac_2.subject = .yes ∧
      ∀ v ∈ check_2f69495977ac_2.verbs, e.measure v check_2f69495977ac_2.subject = .yes) ∧
    review check_2f69495977ac_2 {e with outcome := f} = ((review check_2f69495977ac_2 e).1, f check_2f69495977ac_2.subject) :=
  ⟨recorded_iff check_2f69495977ac_2 e, outcome_independent check_2f69495977ac_2 e f⟩
example : tests check_2f69495977ac_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b50e301d94b58
原文节选
第三十四条（节选）　各级人民政府针对城乡创业者特点和创业不同阶段的需求，组织开展多种形式的创业培训，鼓励、支持创业者参加创业培训。
制度和政策行动的记录与成效分核
-/
def check_2f69495977ac_34 : Rule :=
  ⟨"各级人民政府针对城乡创业者特点和创业不同阶段的需求，", ["组织开展"], "多种形式的创业培训，鼓励、支持创业者参加创业培训"⟩
theorem rule_2f69495977ac_34 (e : Evidence) (f : String → Fact) :
    ((review check_2f69495977ac_34 e).1 = .recorded ↔
      check_2f69495977ac_34.verbs ≠ [] ∧ e.scope check_2f69495977ac_34.context = .yes ∧
      e.sameSubject check_2f69495977ac_34.subject = .yes ∧
      ∀ v ∈ check_2f69495977ac_34.verbs, e.measure v check_2f69495977ac_34.subject = .yes) ∧
    review check_2f69495977ac_34 {e with outcome := f} = ((review check_2f69495977ac_34 e).1, f check_2f69495977ac_34.subject) :=
  ⟨recorded_iff check_2f69495977ac_34 e, outcome_independent check_2f69495977ac_34 e f⟩
example : tests check_2f69495977ac_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第三十五条（节选）　深化京蒙协作，在产业科技、教育、医疗、生态、乡村振兴等领域深度合作，加快形成北京对内蒙古多点带动新格局；
制度和政策行动的记录与成效分核
-/
def check_2f8fc2b24433_35 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["深化"], "京蒙协作，在产业科技、教育、医疗、生态、乡村振兴等领域深度合作，加快形成北京对内蒙古多点带动新格局"⟩
theorem rule_2f8fc2b24433_35 (e : Evidence) (f : String → Fact) :
    ((review check_2f8fc2b24433_35 e).1 = .recorded ↔
      check_2f8fc2b24433_35.verbs ≠ [] ∧ e.scope check_2f8fc2b24433_35.context = .yes ∧
      e.sameSubject check_2f8fc2b24433_35.subject = .yes ∧
      ∀ v ∈ check_2f8fc2b24433_35.verbs, e.measure v check_2f8fc2b24433_35.subject = .yes) ∧
    review check_2f8fc2b24433_35 {e with outcome := f} = ((review check_2f8fc2b24433_35 e).1, f check_2f8fc2b24433_35.subject) :=
  ⟨recorded_iff check_2f8fc2b24433_35 e, outcome_independent check_2f8fc2b24433_35 e f⟩
example : tests check_2f8fc2b24433_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第十七条（节选）　严格限制天然林采伐，加强大兴安岭、阴山山脉、贺兰山山脉等山区天然林保护，提高黄河、嫩江、西辽河、额尔古纳河、绰尔河等流域天然林植被覆盖度，保护和修复天然林资源，逐步提高天然林生态功能。
制度和政策行动的记录与成效分核
-/
def check_32c322bcd58d_17 : Rule :=
  ⟨"严格限制天然林采伐，", ["加强"], "大兴安岭、阴山山脉、贺兰山山脉等山区天然林保护，提高黄河、嫩江、西辽河、额尔古纳河、绰尔河等流域天然林植被覆盖度，保护和修复天然林资源，逐步提高天然林生态功能"⟩
theorem rule_32c322bcd58d_17 (e : Evidence) (f : String → Fact) :
    ((review check_32c322bcd58d_17 e).1 = .recorded ↔
      check_32c322bcd58d_17.verbs ≠ [] ∧ e.scope check_32c322bcd58d_17.context = .yes ∧
      e.sameSubject check_32c322bcd58d_17.subject = .yes ∧
      ∀ v ∈ check_32c322bcd58d_17.verbs, e.measure v check_32c322bcd58d_17.subject = .yes) ∧
    review check_32c322bcd58d_17 {e with outcome := f} = ((review check_32c322bcd58d_17 e).1, f check_32c322bcd58d_17.subject) :=
  ⟨recorded_iff check_32c322bcd58d_17 e, outcome_independent check_32c322bcd58d_17 e f⟩
example : tests check_32c322bcd58d_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区引绰济辽工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1957aee30cb
原文节选
第十九条（节选）　引绰济辽工程供水实行由基本水价和计量水价相结合的两部制水价，供水价格由自治区人民政府价格主管部门核定。
制度和政策行动的记录与成效分核
-/
def check_41255d3280e0_19 : Rule :=
  ⟨"引绰济辽工程供水", ["实行"], "由基本水价和计量水价相结合的两部制水价，供水价格由自治区人民政府价格主管部门核定"⟩
theorem rule_41255d3280e0_19 (e : Evidence) (f : String → Fact) :
    ((review check_41255d3280e0_19 e).1 = .recorded ↔
      check_41255d3280e0_19.verbs ≠ [] ∧ e.scope check_41255d3280e0_19.context = .yes ∧
      e.sameSubject check_41255d3280e0_19.subject = .yes ∧
      ∀ v ∈ check_41255d3280e0_19.verbs, e.measure v check_41255d3280e0_19.subject = .yes) ∧
    review check_41255d3280e0_19 {e with outcome := f} = ((review check_41255d3280e0_19 e).1, f check_41255d3280e0_19.subject) :=
  ⟨recorded_iff check_41255d3280e0_19 e, outcome_independent check_41255d3280e0_19 e f⟩
example : tests check_41255d3280e0_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第五条（节选）　坚持以人民为中心推进教育公平，建立健全优质均衡的基本公共教育服务体系，努力构建服务全民、终身学习的教育体系，使每个人不分性别、不分城乡、不分地域、不分贫富、不分民族都享有平等的受教育机会。
制度和政策行动的记录与成效分核
-/
def check_b3f9693070ff_5 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["坚持"], "以人民为中心推进教育公平，建立健全优质均衡的基本公共教育服务体系，努力构建服务全民、终身学习的教育体系，使每个人不分性别、不分城乡、不分地域、不分贫富、不分民族都享有平等的受教育机会"⟩
theorem rule_b3f9693070ff_5 (e : Evidence) (f : String → Fact) :
    ((review check_b3f9693070ff_5 e).1 = .recorded ↔
      check_b3f9693070ff_5.verbs ≠ [] ∧ e.scope check_b3f9693070ff_5.context = .yes ∧
      e.sameSubject check_b3f9693070ff_5.subject = .yes ∧
      ∀ v ∈ check_b3f9693070ff_5.verbs, e.measure v check_b3f9693070ff_5.subject = .yes) ∧
    review check_b3f9693070ff_5 {e with outcome := f} = ((review check_b3f9693070ff_5 e).1, f check_b3f9693070ff_5.subject) :=
  ⟨recorded_iff check_b3f9693070ff_5 e, outcome_independent check_b3f9693070ff_5 e f⟩
example : tests check_b3f9693070ff_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b
原文节选
第六条（节选）　工商业联合会发挥在促进民营经济健康发展和民营经济人士健康成长中的重要作用，发挥桥梁纽带和助手作用，加强民营经济组织经营者思想政治建设，畅通和规范民营经济组织和民营经济人士诉求表达通道，引导民营经济组织和民营经济人士依法经营，更好维护民营经济组织和民营经济人士的合法权益，提高服务民营经济水平。
制度和政策行动的记录与成效分核
-/
def check_0905180b55ea_6 : Rule :=
  ⟨"工商业联合会发挥在促进民营经济健康发展和民营经济人士健康成长中的重要作用，发挥桥梁纽带和助手作用，", ["加强"], "民营经济组织经营者思想政治建设，畅通和规范民营经济组织和民营经济人士诉求表达通道，引导民营经济组织和民营经济人士依法经营，更好维护民营经济组织和民营经济人士的合法权益，提高服务民营经济水平"⟩
theorem rule_0905180b55ea_6 (e : Evidence) (f : String → Fact) :
    ((review check_0905180b55ea_6 e).1 = .recorded ↔
      check_0905180b55ea_6.verbs ≠ [] ∧ e.scope check_0905180b55ea_6.context = .yes ∧
      e.sameSubject check_0905180b55ea_6.subject = .yes ∧
      ∀ v ∈ check_0905180b55ea_6.verbs, e.measure v check_0905180b55ea_6.subject = .yes) ∧
    review check_0905180b55ea_6 {e with outcome := f} = ((review check_0905180b55ea_6 e).1, f check_0905180b55ea_6.subject) :=
  ⟨recorded_iff check_0905180b55ea_6 e, outcome_independent check_0905180b55ea_6 e f⟩
example : tests check_0905180b55ea_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b1803b3f3e
原文节选
第三条（节选）　水污染防治坚持中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则。
制度和政策行动的记录与成效分核
-/
def check_1e405dbf05f4_3 : Rule :=
  ⟨"水污染防治", ["坚持"], "中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则"⟩
theorem rule_1e405dbf05f4_3 (e : Evidence) (f : String → Fact) :
    ((review check_1e405dbf05f4_3 e).1 = .recorded ↔
      check_1e405dbf05f4_3.verbs ≠ [] ∧ e.scope check_1e405dbf05f4_3.context = .yes ∧
      e.sameSubject check_1e405dbf05f4_3.subject = .yes ∧
      ∀ v ∈ check_1e405dbf05f4_3.verbs, e.measure v check_1e405dbf05f4_3.subject = .yes) ∧
    review check_1e405dbf05f4_3 {e with outcome := f} = ((review check_1e405dbf05f4_3 e).1, f check_1e405dbf05f4_3.subject) :=
  ⟨recorded_iff check_1e405dbf05f4_3 e, outcome_independent check_1e405dbf05f4_3 e f⟩
example : tests check_1e405dbf05f4_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f148d217110
原文节选
第三条（节选）　湿地保护坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，坚持保护优先、严格管理、系统治理、科学修复、合理利用，加强原真性和完整性保护，发挥湿地涵养水源、调节气候、改善生态环境、维护生物多样性等多种生态功能，实现生态效益、社会效益、经济效益相统一。
制度和政策行动的记录与成效分核
-/
def check_a1bf5b9fc344_3 : Rule :=
  ⟨"湿地保护", ["坚持"], "中国共产党的领导，以铸牢中华民族共同体意识为主线，坚持保护优先、严格管理、系统治理、科学修复、合理利用，加强原真性和完整性保护，发挥湿地涵养水源、调节气候、改善生态环境、维护生物多样性等多种生态功能，实现生态效益、社会效益、经济效益相统一"⟩
theorem rule_a1bf5b9fc344_3 (e : Evidence) (f : String → Fact) :
    ((review check_a1bf5b9fc344_3 e).1 = .recorded ↔
      check_a1bf5b9fc344_3.verbs ≠ [] ∧ e.scope check_a1bf5b9fc344_3.context = .yes ∧
      e.sameSubject check_a1bf5b9fc344_3.subject = .yes ∧
      ∀ v ∈ check_a1bf5b9fc344_3.verbs, e.measure v check_a1bf5b9fc344_3.subject = .yes) ∧
    review check_a1bf5b9fc344_3 {e with outcome := f} = ((review check_a1bf5b9fc344_3 e).1, f check_a1bf5b9fc344_3.subject) :=
  ⟨recorded_iff check_a1bf5b9fc344_3 e, outcome_independent check_a1bf5b9fc344_3 e f⟩
example : tests check_a1bf5b9fc344_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b0c83631f8
原文节选
第三条（节选）　生态环境保护坚持中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，树立尊重自然、顺应自然、保护自然的生态文明理念，坚持良好生态环境是最普惠的民生福祉，完善落实绿水青山就是金山银山理念的体制机制，统筹山水林田湖草沙一体化保护和系统治理，坚持用最严格制度最严密法治保护生态环境。
制度和政策行动的记录与成效分核
-/
def check_9dc84a2dd00b_3 : Rule :=
  ⟨"生态环境保护", ["坚持"], "中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，树立尊重自然、顺应自然、保护自然的生态文明理念，坚持良好生态环境是最普惠的民生福祉，完善落实绿水青山就是金山银山理念的体制机制，统筹山水林田湖草沙一体化保护和系统治理，坚持用最严格制度最严密法治保护生态环境"⟩
theorem rule_9dc84a2dd00b_3 (e : Evidence) (f : String → Fact) :
    ((review check_9dc84a2dd00b_3 e).1 = .recorded ↔
      check_9dc84a2dd00b_3.verbs ≠ [] ∧ e.scope check_9dc84a2dd00b_3.context = .yes ∧
      e.sameSubject check_9dc84a2dd00b_3.subject = .yes ∧
      ∀ v ∈ check_9dc84a2dd00b_3.verbs, e.measure v check_9dc84a2dd00b_3.subject = .yes) ∧
    review check_9dc84a2dd00b_3 {e with outcome := f} = ((review check_9dc84a2dd00b_3 e).1, f check_9dc84a2dd00b_3.subject) :=
  ⟨recorded_iff check_9dc84a2dd00b_3 e, outcome_independent check_9dc84a2dd00b_3 e f⟩
example : tests check_9dc84a2dd00b_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文节选
第三条（节选）　禁毒工作坚持预防为主，综合治理，禁种、禁制、禁贩、禁吸并举的方针。
制度和政策行动的记录与成效分核
-/
def check_ebdd3694c9a4_3 : Rule :=
  ⟨"禁毒工作", ["坚持"], "预防为主，综合治理，禁种、禁制、禁贩、禁吸并举的方针"⟩
theorem rule_ebdd3694c9a4_3 (e : Evidence) (f : String → Fact) :
    ((review check_ebdd3694c9a4_3 e).1 = .recorded ↔
      check_ebdd3694c9a4_3.verbs ≠ [] ∧ e.scope check_ebdd3694c9a4_3.context = .yes ∧
      e.sameSubject check_ebdd3694c9a4_3.subject = .yes ∧
      ∀ v ∈ check_ebdd3694c9a4_3.verbs, e.measure v check_ebdd3694c9a4_3.subject = .yes) ∧
    review check_ebdd3694c9a4_3 {e with outcome := f} = ((review check_ebdd3694c9a4_3 e).1, f check_ebdd3694c9a4_3.subject) :=
  ⟨recorded_iff check_ebdd3694c9a4_3 e, outcome_independent check_ebdd3694c9a4_3 e f⟩
example : tests check_ebdd3694c9a4_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
原文节选
第三条（节选）　科学技术进步工作坚持中国共产党的领导，贯彻新发展理念，以铸牢中华民族共同体意识为主线，坚持科技创新在现代化建设全局中的核心地位，坚持教育科技人才一体化发展，为推进自治区高质量发展提供科技支撑。
制度和政策行动的记录与成效分核
-/
def check_455e1f8db19a_3 : Rule :=
  ⟨"科学技术进步工作", ["坚持"], "中国共产党的领导，贯彻新发展理念，以铸牢中华民族共同体意识为主线，坚持科技创新在现代化建设全局中的核心地位，坚持教育科技人才一体化发展，为推进自治区高质量发展提供科技支撑"⟩
theorem rule_455e1f8db19a_3 (e : Evidence) (f : String → Fact) :
    ((review check_455e1f8db19a_3 e).1 = .recorded ↔
      check_455e1f8db19a_3.verbs ≠ [] ∧ e.scope check_455e1f8db19a_3.context = .yes ∧
      e.sameSubject check_455e1f8db19a_3.subject = .yes ∧
      ∀ v ∈ check_455e1f8db19a_3.verbs, e.measure v check_455e1f8db19a_3.subject = .yes) ∧
    review check_455e1f8db19a_3 {e with outcome := f} = ((review check_455e1f8db19a_3 e).1, f check_455e1f8db19a_3.subject) :=
  ⟨recorded_iff check_455e1f8db19a_3 e, outcome_independent check_455e1f8db19a_3 e f⟩
example : tests check_455e1f8db19a_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35a6d5850e24
原文节选
第三条（节选）　粮食安全保障工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，贯彻总体国家安全观，统筹发展和安全，落实国家粮食安全战略，夯实粮食安全根基。
制度和政策行动的记录与成效分核
-/
def check_feef28811da8_3 : Rule :=
  ⟨"粮食安全保障工作", ["坚持"], "中国共产党的领导，以铸牢中华民族共同体意识为主线，贯彻总体国家安全观，统筹发展和安全，落实国家粮食安全战略，夯实粮食安全根基"⟩
theorem rule_feef28811da8_3 (e : Evidence) (f : String → Fact) :
    ((review check_feef28811da8_3 e).1 = .recorded ↔
      check_feef28811da8_3.verbs ≠ [] ∧ e.scope check_feef28811da8_3.context = .yes ∧
      e.sameSubject check_feef28811da8_3.subject = .yes ∧
      ∀ v ∈ check_feef28811da8_3.verbs, e.measure v check_feef28811da8_3.subject = .yes) ∧
    review check_feef28811da8_3 {e with outcome := f} = ((review check_feef28811da8_3 e).1, f check_feef28811da8_3.subject) :=
  ⟨recorded_iff check_feef28811da8_3 e, outcome_independent check_feef28811da8_3 e f⟩
example : tests check_feef28811da8_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区肉业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4362ff245c
原文节选
第二十五条（节选）　推动物流配送企业完善冷链配送体系，拓展销售网络，促进运活畜禽向运肉转变。
制度和政策行动的记录与成效分核
-/
def check_8c196b277867_25 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "物流配送企业完善冷链配送体系，拓展销售网络，促进运活畜禽向运肉转变"⟩
theorem rule_8c196b277867_25 (e : Evidence) (f : String → Fact) :
    ((review check_8c196b277867_25 e).1 = .recorded ↔
      check_8c196b277867_25.verbs ≠ [] ∧ e.scope check_8c196b277867_25.context = .yes ∧
      e.sameSubject check_8c196b277867_25.subject = .yes ∧
      ∀ v ∈ check_8c196b277867_25.verbs, e.measure v check_8c196b277867_25.subject = .yes) ∧
    review check_8c196b277867_25 {e with outcome := f} = ((review check_8c196b277867_25 e).1, f check_8c196b277867_25.subject) :=
  ⟨recorded_iff check_8c196b277867_25 e, outcome_independent check_8c196b277867_25 e f⟩
example : tests check_8c196b277867_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区草畜平衡和禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc2bbc63df4
原文节选
第七条（节选）　鼓励草原使用者、草原承包经营者通过种养结合、舍饲养殖、改良品种、优化畜群结构、加快畜群周转、延伸产业链等方式促进草原畜牧业高质量发展，减轻草原承载压力。
制度和政策行动的记录与成效分核
-/
def check_f8399a4da9b8_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "草原使用者、草原承包经营者通过种养结合、舍饲养殖、改良品种、优化畜群结构、加快畜群周转、延伸产业链等方式促进草原畜牧业高质量发展，减轻草原承载压力"⟩
theorem rule_f8399a4da9b8_7 (e : Evidence) (f : String → Fact) :
    ((review check_f8399a4da9b8_7 e).1 = .recorded ↔
      check_f8399a4da9b8_7.verbs ≠ [] ∧ e.scope check_f8399a4da9b8_7.context = .yes ∧
      e.sameSubject check_f8399a4da9b8_7.subject = .yes ∧
      ∀ v ∈ check_f8399a4da9b8_7.verbs, e.measure v check_f8399a4da9b8_7.subject = .yes) ∧
    review check_f8399a4da9b8_7 {e with outcome := f} = ((review check_f8399a4da9b8_7 e).1, f check_f8399a4da9b8_7.subject) :=
  ⟨recorded_iff check_f8399a4da9b8_7 e, outcome_independent check_f8399a4da9b8_7 e f⟩
example : tests check_f8399a4da9b8_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b359e648a3579
原文节选
第三条（节选）　防沙治沙工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，坚持绿水青山就是金山银山的理念，统筹山水林田湖草沙一体化保护和系统治理，推进生态优先、节约集约、绿色低碳发展，促进人与自然和谐共生。
制度和政策行动的记录与成效分核
-/
def check_25760ed43daa_3 : Rule :=
  ⟨"防沙治沙工作", ["坚持"], "中国共产党的领导，以铸牢中华民族共同体意识为主线，坚持绿水青山就是金山银山的理念，统筹山水林田湖草沙一体化保护和系统治理，推进生态优先、节约集约、绿色低碳发展，促进人与自然和谐共生"⟩
theorem rule_25760ed43daa_3 (e : Evidence) (f : String → Fact) :
    ((review check_25760ed43daa_3 e).1 = .recorded ↔
      check_25760ed43daa_3.verbs ≠ [] ∧ e.scope check_25760ed43daa_3.context = .yes ∧
      e.sameSubject check_25760ed43daa_3.subject = .yes ∧
      ∀ v ∈ check_25760ed43daa_3.verbs, e.measure v check_25760ed43daa_3.subject = .yes) ∧
    review check_25760ed43daa_3 {e with outcome := f} = ((review check_25760ed43daa_3 e).1, f check_25760ed43daa_3.subject) :=
  ⟨recorded_iff check_25760ed43daa_3 e, outcome_independent check_25760ed43daa_3 e f⟩
example : tests check_25760ed43daa_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区革命文物保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4894d00c65
原文节选
第二十二条（节选）　革命文物分为可移动革命文物和不可移动革命文物，列入名录的革命文物实行分级保护。
制度和政策行动的记录与成效分核
-/
def check_2076cf565ee9_22 : Rule :=
  ⟨"革命文物分为可移动革命文物和不可移动革命文物，列入名录的革命文物", ["实行"], "分级保护"⟩
theorem rule_2076cf565ee9_22 (e : Evidence) (f : String → Fact) :
    ((review check_2076cf565ee9_22 e).1 = .recorded ↔
      check_2076cf565ee9_22.verbs ≠ [] ∧ e.scope check_2076cf565ee9_22.context = .yes ∧
      e.sameSubject check_2076cf565ee9_22.subject = .yes ∧
      ∀ v ∈ check_2076cf565ee9_22.verbs, e.measure v check_2076cf565ee9_22.subject = .yes) ∧
    review check_2076cf565ee9_22 {e with outcome := f} = ((review check_2076cf565ee9_22 e).1, f check_2076cf565ee9_22.subject) :=
  ⟨recorded_iff check_2076cf565ee9_22 e, outcome_independent check_2076cf565ee9_22 e f⟩
example : tests check_2076cf565ee9_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f151c4f7559
原文节选
第三条（节选）　饮用水水源保护坚持中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，坚持统筹规划、预防为主、保护优先、系统治理、公众参与、损害担责、严格监管、确保安全的原则。
制度和政策行动的记录与成效分核
-/
def check_c8d78feeb680_3 : Rule :=
  ⟨"饮用水水源保护", ["坚持"], "中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，坚持统筹规划、预防为主、保护优先、系统治理、公众参与、损害担责、严格监管、确保安全的原则"⟩
theorem rule_c8d78feeb680_3 (e : Evidence) (f : String → Fact) :
    ((review check_c8d78feeb680_3 e).1 = .recorded ↔
      check_c8d78feeb680_3.verbs ≠ [] ∧ e.scope check_c8d78feeb680_3.context = .yes ∧
      e.sameSubject check_c8d78feeb680_3.subject = .yes ∧
      ∀ v ∈ check_c8d78feeb680_3.verbs, e.measure v check_c8d78feeb680_3.subject = .yes) ∧
    review check_c8d78feeb680_3 {e with outcome := f} = ((review check_c8d78feeb680_3 e).1, f check_c8d78feeb680_3.subject) :=
  ⟨recorded_iff check_c8d78feeb680_3 e, outcome_independent check_c8d78feeb680_3 e f⟩
example : tests check_c8d78feeb680_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
