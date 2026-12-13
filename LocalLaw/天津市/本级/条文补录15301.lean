import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《天津国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ec8e3282235
原文节选
第三十四条（节选）　政府有关部门和管委会应当制定和完善人才服务的具体政策措施，在引进手续、工作许可、户籍或者居住证、出入境手续办理以及住房保障、医疗服务、老人赡养、子女教育、配偶就业等方面提供便利条件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3a3560ea55e1_34 : Rule :=
  ⟨"政府有关部门和管委会", "本分句依上下文确定的适用主体", "", "制定和完善人才服务的具体政策措施，在引进手续、工作许可、户籍或者居住证、出入境手续办理以及住房保障、医疗服务、老人赡养、子女教育、配偶就业等方面提供便利条件", .duty⟩
theorem rule_3a3560ea55e1_34 (e : Evidence) :
    review check_3a3560ea55e1_34 e = outcome check_3a3560ea55e1_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a3560ea55e1_34.context = .yes ∧ e.party check_3a3560ea55e1_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a3560ea55e1_34.action = .yes ∧ qualification check_3a3560ea55e1_34 e = .yes :=
  review_iff check_3a3560ea55e1_34 e
example : tests check_3a3560ea55e1_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第八条（节选）　市和区人民政府及其有关部门应当弘扬中医药文化，加强中医药知识的宣传、普及，营造关心、支持中医药发展的社会氛围。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fe8bfe3d2452_8 : Rule :=
  ⟨"市和区人民政府及其有关部门", "市和区人民政府及其有关部门", "", "弘扬中医药文化，加强中医药知识的宣传、普及，营造关心、支持中医药发展的社会氛围", .duty⟩
theorem rule_fe8bfe3d2452_8 (e : Evidence) :
    review check_fe8bfe3d2452_8 e = outcome check_fe8bfe3d2452_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe8bfe3d2452_8.context = .yes ∧ e.party check_fe8bfe3d2452_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe8bfe3d2452_8.action = .yes ∧ qualification check_fe8bfe3d2452_8 e = .yes :=
  review_iff check_fe8bfe3d2452_8 e
example : tests check_fe8bfe3d2452_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第二十二条（节选）　医疗机构可以按照本市中医药主管部门发布的中医药防治方案，开展中药预先调剂、集中代煎等防控工作。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fe8bfe3d2452_22 : Rule :=
  ⟨"医疗机构", "医疗机构", "", "按照本市中医药主管部门发布的中医药防治方案，开展中药预先调剂、集中代煎等防控工作", .choice⟩
theorem rule_fe8bfe3d2452_22 (e : Evidence) :
    review check_fe8bfe3d2452_22 e = outcome check_fe8bfe3d2452_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe8bfe3d2452_22.context = .yes ∧ e.party check_fe8bfe3d2452_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe8bfe3d2452_22.action = .yes ∧ qualification check_fe8bfe3d2452_22 e = .yes :=
  review_iff check_fe8bfe3d2452_22 e
example : tests check_fe8bfe3d2452_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第二十六条（节选）　中药材的种植养殖、采集、加工、包装、贮存、运输等，应当符合国家有关技术规范、标准和管理规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fe8bfe3d2452_26 : Rule :=
  ⟨"中药材的种植养殖、采集、加工、包装、贮存、运输等，", "本分句依上下文确定的适用主体", "", "符合国家有关技术规范、标准和管理规定", .duty⟩
theorem rule_fe8bfe3d2452_26 (e : Evidence) :
    review check_fe8bfe3d2452_26 e = outcome check_fe8bfe3d2452_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe8bfe3d2452_26.context = .yes ∧ e.party check_fe8bfe3d2452_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe8bfe3d2452_26.action = .yes ∧ qualification check_fe8bfe3d2452_26 e = .yes :=
  review_iff check_fe8bfe3d2452_26 e
example : tests check_fe8bfe3d2452_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第三十二条（节选）　市人民政府应当发展中医药教育，建立健全中医药人才培养机制，形成院校教育、毕业后教育、继续教育有机衔接，师承教育贯穿始终的中医药人才培养体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fe8bfe3d2452_32 : Rule :=
  ⟨"市人民政府", "市人民政府", "", "发展中医药教育，建立健全中医药人才培养机制，形成院校教育、毕业后教育、继续教育有机衔接，师承教育贯穿始终的中医药人才培养体系", .duty⟩
theorem rule_fe8bfe3d2452_32 (e : Evidence) :
    review check_fe8bfe3d2452_32 e = outcome check_fe8bfe3d2452_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe8bfe3d2452_32.context = .yes ∧ e.party check_fe8bfe3d2452_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe8bfe3d2452_32.action = .yes ∧ qualification check_fe8bfe3d2452_32 e = .yes :=
  review_iff check_fe8bfe3d2452_32 e
example : tests check_fe8bfe3d2452_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第四十一条（节选）　市和区中医药主管部门应当会同科技等部门健全中医药科技成果的评价和转化机制，组织中医药科技成果推介，促进中医药科技成果转化和推广。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fe8bfe3d2452_41 : Rule :=
  ⟨"市和区中医药主管部门", "市和区中医药主管部门", "", "会同科技等部门健全中医药科技成果的评价和转化机制，组织中医药科技成果推介，促进中医药科技成果转化和推广", .duty⟩
theorem rule_fe8bfe3d2452_41 (e : Evidence) :
    review check_fe8bfe3d2452_41 e = outcome check_fe8bfe3d2452_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe8bfe3d2452_41.context = .yes ∧ e.party check_fe8bfe3d2452_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe8bfe3d2452_41.action = .yes ∧ qualification check_fe8bfe3d2452_41 e = .yes :=
  review_iff check_fe8bfe3d2452_41 e
example : tests check_fe8bfe3d2452_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第四十六条（节选）　市和区教育部门、中医药主管部门应当支持、指导学校等教育机构将中医药文化和知识纳入教育教学活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fe8bfe3d2452_46 : Rule :=
  ⟨"市和区教育部门、中医药主管部门", "市和区教育部门、中医药主管部门", "", "支持、指导学校等教育机构将中医药文化和知识纳入教育教学活动", .duty⟩
theorem rule_fe8bfe3d2452_46 (e : Evidence) :
    review check_fe8bfe3d2452_46 e = outcome check_fe8bfe3d2452_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe8bfe3d2452_46.context = .yes ∧ e.party check_fe8bfe3d2452_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe8bfe3d2452_46.action = .yes ∧ qualification check_fe8bfe3d2452_46 e = .yes :=
  review_iff check_fe8bfe3d2452_46 e
example : tests check_fe8bfe3d2452_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第五十条（节选）　市医保部门会同有关部门落实医疗服务价格动态调整机制，按照国家有关规定开展调价评估，应当充分考虑中医医疗服务特点，完善分级定价政策，将符合条件的中医医疗服务纳入基本医疗保险基金支付和调价范围。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fe8bfe3d2452_50 : Rule :=
  ⟨"市医保部门会同有关部门落实医疗服务价格动态调整机制，按照国家有关规定开展调价评估，", "本分句依上下文确定的适用主体", "", "充分考虑中医医疗服务特点，完善分级定价政策，将符合条件的中医医疗服务纳入基本医疗保险基金支付和调价范围", .duty⟩
theorem rule_fe8bfe3d2452_50 (e : Evidence) :
    review check_fe8bfe3d2452_50 e = outcome check_fe8bfe3d2452_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe8bfe3d2452_50.context = .yes ∧ e.party check_fe8bfe3d2452_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe8bfe3d2452_50.action = .yes ∧ qualification check_fe8bfe3d2452_50 e = .yes :=
  review_iff check_fe8bfe3d2452_50 e
example : tests check_fe8bfe3d2452_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第三条（节选）　全面实施乡村振兴战略，应当坚持中国共产党的领导，贯彻创新、协调、绿色、开放、共享的新发展理念，落实产业兴旺、生态宜居、乡风文明、治理有效、生活富裕的总要求，坚持农业农村优先发展，坚持农民主体地位，坚持人与自然和谐共生，坚持改革创新，坚持因地制宜、规划先行、循序渐进，将乡村振兴与京津冀协同发展相融合，推动农业农村高质量发展，促进共同富裕。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a8975c7c9aa4_3 : Rule :=
  ⟨"全面实施乡村振兴战略，", "本分句依上下文确定的适用主体", "", "坚持中国共产党的领导，贯彻创新、协调、绿色、开放、共享的新发展理念，落实产业兴旺、生态宜居、乡风文明、治理有效、生活富裕的总要求，坚持农业农村优先发展，坚持农民主体地位，坚持人与自然和谐共生，坚持改革创新，坚持因地制宜、规划先行、循序渐进，将乡村振兴与京津冀协同发展相融合，推动农业农村高质量发展，促进共同富裕", .duty⟩
theorem rule_a8975c7c9aa4_3 (e : Evidence) :
    review check_a8975c7c9aa4_3 e = outcome check_a8975c7c9aa4_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_a8975c7c9aa4_3.context = .yes ∧ e.party check_a8975c7c9aa4_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a8975c7c9aa4_3.action = .yes ∧ qualification check_a8975c7c9aa4_3 e = .yes :=
  review_iff check_a8975c7c9aa4_3 e
example : tests check_a8975c7c9aa4_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第三十六条（节选）　市水务、农业农村等部门应当统筹地下水超采区治理和农业生产，推进水源转换，根据水资源条件，推进适水种植和量水生产，推广喷灌、滴灌、水肥一体化等节水灌溉技术，发展节水型农业。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a8975c7c9aa4_36 : Rule :=
  ⟨"市水务、农业农村等部门", "市水务、农业农村等部门", "", "统筹地下水超采区治理和农业生产，推进水源转换，根据水资源条件，推进适水种植和量水生产，推广喷灌、滴灌、水肥一体化等节水灌溉技术，发展节水型农业", .duty⟩
theorem rule_a8975c7c9aa4_36 (e : Evidence) :
    review check_a8975c7c9aa4_36 e = outcome check_a8975c7c9aa4_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_a8975c7c9aa4_36.context = .yes ∧ e.party check_a8975c7c9aa4_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a8975c7c9aa4_36.action = .yes ∧ qualification check_a8975c7c9aa4_36 e = .yes :=
  review_iff check_a8975c7c9aa4_36 e
example : tests check_a8975c7c9aa4_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd219872877
原文节选
第二条（节选）　在本市行政区域内从事产品生产、销售和质量监督活动，应当遵守本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c412e2e5f2d1_2 : Rule :=
  ⟨"在本市行政区域内从事产品生产、销售和质量监督活动，", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_c412e2e5f2d1_2 (e : Evidence) :
    review check_c412e2e5f2d1_2 e = outcome check_c412e2e5f2d1_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_c412e2e5f2d1_2.context = .yes ∧ e.party check_c412e2e5f2d1_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c412e2e5f2d1_2.action = .yes ∧ qualification check_c412e2e5f2d1_2 e = .yes :=
  review_iff check_c412e2e5f2d1_2 e
example : tests check_c412e2e5f2d1_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78a741684
原文节选
第五条（节选）　报刊、广播、电视、网络等媒体，应当结合自身特点开展人体器官捐献公益宣传，促进形成有利于人体器官捐献的社会氛围。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d49b3a6daff5_5 : Rule :=
  ⟨"报刊、广播、电视、网络等媒体，", "本分句依上下文确定的适用主体", "", "结合自身特点开展人体器官捐献公益宣传，促进形成有利于人体器官捐献的社会氛围", .duty⟩
theorem rule_d49b3a6daff5_5 (e : Evidence) :
    review check_d49b3a6daff5_5 e = outcome check_d49b3a6daff5_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_d49b3a6daff5_5.context = .yes ∧ e.party check_d49b3a6daff5_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d49b3a6daff5_5.action = .yes ∧ qualification check_d49b3a6daff5_5 e = .yes :=
  review_iff check_d49b3a6daff5_5 e
example : tests check_d49b3a6daff5_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78a741684
原文节选
第九条（节选）　市红十字会应当在红十字会组织和医疗机构的人员中选定人体器官捐献协调员。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d49b3a6daff5_9 : Rule :=
  ⟨"市红十字会", "本分句依上下文确定的适用主体", "", "在红十字会组织和医疗机构的人员中选定人体器官捐献协调员", .duty⟩
theorem rule_d49b3a6daff5_9 (e : Evidence) :
    review check_d49b3a6daff5_9 e = outcome check_d49b3a6daff5_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_d49b3a6daff5_9.context = .yes ∧ e.party check_d49b3a6daff5_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d49b3a6daff5_9.action = .yes ∧ qualification check_d49b3a6daff5_9 e = .yes :=
  review_iff check_d49b3a6daff5_9 e
example : tests check_d49b3a6daff5_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78a741684
原文节选
第十一条（节选）　本市医疗机构应当积极支持开展人体器官捐献工作，宣传人体器官捐献科学知识，及时向市红十字会提供相关信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d49b3a6daff5_11 : Rule :=
  ⟨"本市医疗机构", "本市医疗机构", "", "积极支持开展人体器官捐献工作，宣传人体器官捐献科学知识，及时向市红十字会提供相关信息", .duty⟩
theorem rule_d49b3a6daff5_11 (e : Evidence) :
    review check_d49b3a6daff5_11 e = outcome check_d49b3a6daff5_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_d49b3a6daff5_11.context = .yes ∧ e.party check_d49b3a6daff5_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d49b3a6daff5_11.action = .yes ∧ qualification check_d49b3a6daff5_11 e = .yes :=
  review_iff check_d49b3a6daff5_11 e
example : tests check_d49b3a6daff5_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78a741684
原文节选
第二十条（节选）　医疗机构及相关医务人员应当对捐献者遗体进行符合伦理原则的医学处理，尊重捐献者的尊严。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d49b3a6daff5_20 : Rule :=
  ⟨"医疗机构及相关医务人员", "医疗机构及相关医务人员", "", "对捐献者遗体进行符合伦理原则的医学处理，尊重捐献者的尊严", .duty⟩
theorem rule_d49b3a6daff5_20 (e : Evidence) :
    review check_d49b3a6daff5_20 e = outcome check_d49b3a6daff5_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_d49b3a6daff5_20.context = .yes ∧ e.party check_d49b3a6daff5_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d49b3a6daff5_20.action = .yes ∧ qualification check_d49b3a6daff5_20 e = .yes :=
  review_iff check_d49b3a6daff5_20 e
example : tests check_d49b3a6daff5_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78a741684
原文节选
第二十二条（节选）　市红十字会应当向捐献者亲属颁发人体器官捐献荣誉证书，设置捐献者纪念设施，定期组织开展悼念活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d49b3a6daff5_22 : Rule :=
  ⟨"市红十字会", "本分句依上下文确定的适用主体", "", "向捐献者亲属颁发人体器官捐献荣誉证书，设置捐献者纪念设施，定期组织开展悼念活动", .duty⟩
theorem rule_d49b3a6daff5_22 (e : Evidence) :
    review check_d49b3a6daff5_22 e = outcome check_d49b3a6daff5_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_d49b3a6daff5_22.context = .yes ∧ e.party check_d49b3a6daff5_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d49b3a6daff5_22.action = .yes ∧ qualification check_d49b3a6daff5_22 e = .yes :=
  review_iff check_d49b3a6daff5_22 e
example : tests check_d49b3a6daff5_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78a741684
原文节选
第二十五条（节选）　市卫生行政管理部门应当对人体器官捐献登记机构和医疗机构的人体器官捐献及相关工作实施监督、检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d49b3a6daff5_25 : Rule :=
  ⟨"市卫生行政管理部门", "市卫生行政管理部门", "", "对人体器官捐献登记机构和医疗机构的人体器官捐献及相关工作实施监督、检查", .duty⟩
theorem rule_d49b3a6daff5_25 (e : Evidence) :
    review check_d49b3a6daff5_25 e = outcome check_d49b3a6daff5_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_d49b3a6daff5_25.context = .yes ∧ e.party check_d49b3a6daff5_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d49b3a6daff5_25.action = .yes ∧ qualification check_d49b3a6daff5_25 e = .yes :=
  review_iff check_d49b3a6daff5_25 e
example : tests check_d49b3a6daff5_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78a741684
原文节选
第二十七条（节选）　市卫生行政管理部门、红十字会、相关医疗机构及其工作人员，应当对与人体器官捐献相关的信息和资料予以保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d49b3a6daff5_27 : Rule :=
  ⟨"市卫生行政管理部门、红十字会、相关医疗机构及其工作人员，", "本分句依上下文确定的适用主体", "", "对与人体器官捐献相关的信息和资料予以保密", .duty⟩
theorem rule_d49b3a6daff5_27 (e : Evidence) :
    review check_d49b3a6daff5_27 e = outcome check_d49b3a6daff5_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_d49b3a6daff5_27.context = .yes ∧ e.party check_d49b3a6daff5_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d49b3a6daff5_27.action = .yes ∧ qualification check_d49b3a6daff5_27 e = .yes :=
  review_iff check_d49b3a6daff5_27 e
example : tests check_d49b3a6daff5_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78a741684
原文节选
第二十八条（节选）　市红十字会的人体器官捐献登记工作、市卫生行政管理部门的相关监督管理工作，应当接受社会监督。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d49b3a6daff5_28 : Rule :=
  ⟨"市红十字会的人体器官捐献登记工作、市卫生行政管理部门的相关监督管理工作，", "本分句依上下文确定的适用主体", "", "接受社会监督", .duty⟩
theorem rule_d49b3a6daff5_28 (e : Evidence) :
    review check_d49b3a6daff5_28 e = outcome check_d49b3a6daff5_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_d49b3a6daff5_28.context = .yes ∧ e.party check_d49b3a6daff5_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d49b3a6daff5_28.action = .yes ∧ qualification check_d49b3a6daff5_28 e = .yes :=
  review_iff check_d49b3a6daff5_28 e
example : tests check_d49b3a6daff5_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78a741684
原文节选
第二十九条（节选）　亲属之间捐献活体器官的，按照国家有关规定办理，相关捐献信息应当纳入人体器官捐献登记系统。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d49b3a6daff5_29 : Rule :=
  ⟨"亲属之间捐献活体器官的，按照国家有关规定办理", "相关捐献信息", "", "纳入人体器官捐献登记系统", .duty⟩
theorem rule_d49b3a6daff5_29 (e : Evidence) :
    review check_d49b3a6daff5_29 e = outcome check_d49b3a6daff5_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_d49b3a6daff5_29.context = .yes ∧ e.party check_d49b3a6daff5_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d49b3a6daff5_29.action = .yes ∧ qualification check_d49b3a6daff5_29 e = .yes :=
  review_iff check_d49b3a6daff5_29 e
example : tests check_d49b3a6daff5_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e5bbc4a1a8f
原文节选
第三十一条（节选）　医疗卫生机构应当针对育龄人群开展优生优育知识宣传教育，对育龄妇女开展围孕期、孕产期保健服务，承担计划生育、优生优育、生殖保健的咨询、指导和技术服务，规范开展不孕不育症诊疗。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a0fc0b3c2f55_31 : Rule :=
  ⟨"医疗卫生机构", "医疗卫生机构", "", "针对育龄人群开展优生优育知识宣传教育，对育龄妇女开展围孕期、孕产期保健服务，承担计划生育、优生优育、生殖保健的咨询、指导和技术服务，规范开展不孕不育症诊疗", .duty⟩
theorem rule_a0fc0b3c2f55_31 (e : Evidence) :
    review check_a0fc0b3c2f55_31 e = outcome check_a0fc0b3c2f55_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0fc0b3c2f55_31.context = .yes ∧ e.party check_a0fc0b3c2f55_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0fc0b3c2f55_31.action = .yes ∧ qualification check_a0fc0b3c2f55_31 e = .yes :=
  review_iff check_a0fc0b3c2f55_31 e
example : tests check_a0fc0b3c2f55_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8ec045fe215f
原文节选
第五条（节选）　气象主管机构应当在同级人民政府领导和协调下，组织、指导和管理本行政区域内人工影响天气工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f6cb13ad1e55_5 : Rule :=
  ⟨"气象主管机构", "气象主管机构", "", "在同级人民政府领导和协调下，组织、指导和管理本行政区域内人工影响天气工作", .duty⟩
theorem rule_f6cb13ad1e55_5 (e : Evidence) :
    review check_f6cb13ad1e55_5 e = outcome check_f6cb13ad1e55_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_f6cb13ad1e55_5.context = .yes ∧ e.party check_f6cb13ad1e55_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f6cb13ad1e55_5.action = .yes ∧ qualification check_f6cb13ad1e55_5 e = .yes :=
  review_iff check_f6cb13ad1e55_5 e
example : tests check_f6cb13ad1e55_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8ec045fe215f
原文节选
第十四条（节选）　人工影响天气作业单位应当按照国务院气象主管机构制定的人工影响天气作业人员培训标准，对从事人工影响天气作业的人员进行上岗前的培训。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f6cb13ad1e55_14 : Rule :=
  ⟨"人工影响天气作业单位", "人工影响天气作业单位", "", "按照国务院气象主管机构制定的人工影响天气作业人员培训标准，对从事人工影响天气作业的人员进行上岗前的培训", .duty⟩
theorem rule_f6cb13ad1e55_14 (e : Evidence) :
    review check_f6cb13ad1e55_14 e = outcome check_f6cb13ad1e55_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_f6cb13ad1e55_14.context = .yes ∧ e.party check_f6cb13ad1e55_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f6cb13ad1e55_14.action = .yes ∧ qualification check_f6cb13ad1e55_14 e = .yes :=
  review_iff check_f6cb13ad1e55_14 e
example : tests check_f6cb13ad1e55_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第二十三条（节选）　市和区人民政府及其有关部门应当统筹规划科学技术研究开发，结合主导产业实施重大人才工程项目，发挥人才在科技创新、产业转型等方面的引领作用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_78f151ec4977_23 : Rule :=
  ⟨"市和区人民政府及其有关部门", "市和区人民政府及其有关部门", "", "统筹规划科学技术研究开发，结合主导产业实施重大人才工程项目，发挥人才在科技创新、产业转型等方面的引领作用", .duty⟩
theorem rule_78f151ec4977_23 (e : Evidence) :
    review check_78f151ec4977_23 e = outcome check_78f151ec4977_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_78f151ec4977_23.context = .yes ∧ e.party check_78f151ec4977_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78f151ec4977_23.action = .yes ∧ qualification check_78f151ec4977_23 e = .yes :=
  review_iff check_78f151ec4977_23 e
example : tests check_78f151ec4977_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第四十八条（节选）　市和区人民政府有关部门应当健全完善人才服务的具体政策措施，按照各自职责为人才提供出入境、居留、落户、卫生健康、住房安居、就业创业、子女教育、配偶就业、社会保险、档案管理等配套服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_78f151ec4977_48 : Rule :=
  ⟨"市和区人民政府有关部门", "市和区人民政府有关部门", "", "健全完善人才服务的具体政策措施，按照各自职责为人才提供出入境、居留、落户、卫生健康、住房安居、就业创业、子女教育、配偶就业、社会保险、档案管理等配套服务", .duty⟩
theorem rule_78f151ec4977_48 (e : Evidence) :
    review check_78f151ec4977_48 e = outcome check_78f151ec4977_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_78f151ec4977_48.context = .yes ∧ e.party check_78f151ec4977_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78f151ec4977_48.action = .yes ∧ qualification check_78f151ec4977_48 e = .yes :=
  review_iff check_78f151ec4977_48 e
example : tests check_78f151ec4977_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市人民代表大会常务委员会公示地方性法规案办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7ed2c08cb
原文节选
第二条（节选）　天津市人民代表大会常务委员会(以下简称市人大常委会)可以通过市人大常委会门户网站和新闻媒体向社会公示地方性法规案，征求意见。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_732543c7aafd_2 : Rule :=
  ⟨"天津市人民代表大会常务委员会(以下简称市人大常委会)", "本分句依上下文确定的适用主体", "", "通过市人大常委会门户网站和新闻媒体向社会公示地方性法规案，征求意见", .choice⟩
theorem rule_732543c7aafd_2 (e : Evidence) :
    review check_732543c7aafd_2 e = outcome check_732543c7aafd_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_732543c7aafd_2.context = .yes ∧ e.party check_732543c7aafd_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_732543c7aafd_2.action = .yes ∧ qualification check_732543c7aafd_2 e = .yes :=
  review_iff check_732543c7aafd_2 e
example : tests check_732543c7aafd_2 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《天津市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c415c804fa
原文节选
第十五条（节选）　记录员应当保持中立、公正，为协商双方保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_47fa301e08d2_15 : Rule :=
  ⟨"记录员", "本分句依上下文确定的适用主体", "", "保持中立、公正，为协商双方保密", .duty⟩
theorem rule_47fa301e08d2_15 (e : Evidence) :
    review check_47fa301e08d2_15 e = outcome check_47fa301e08d2_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_47fa301e08d2_15.context = .yes ∧ e.party check_47fa301e08d2_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47fa301e08d2_15.action = .yes ∧ qualification check_47fa301e08d2_15 e = .yes :=
  review_iff check_47fa301e08d2_15 e
example : tests check_47fa301e08d2_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c415c804fa
原文节选
第二十四条（节选）　协商双方协商确定的劳动定额标准，应当是百分之九十以上的职工在法定工作时间或者劳动合同约定的时间内能够完成的工作量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_47fa301e08d2_24 : Rule :=
  ⟨"协商双方协商确定的劳动定额标准，", "本分句依上下文确定的适用主体", "", "是百分之九十以上的职工在法定工作时间或者劳动合同约定的时间内能够完成的工作量", .duty⟩
theorem rule_47fa301e08d2_24 (e : Evidence) :
    review check_47fa301e08d2_24 e = outcome check_47fa301e08d2_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_47fa301e08d2_24.context = .yes ∧ e.party check_47fa301e08d2_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47fa301e08d2_24.action = .yes ∧ qualification check_47fa301e08d2_24 e = .yes :=
  review_iff check_47fa301e08d2_24 e
example : tests check_47fa301e08d2_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第十六条（节选）　各级人民政府、有关部门应当优化政务服务事项办理流程，压缩办理时限，减少办理环节。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f1fa9058ea0b_16 : Rule :=
  ⟨"各级人民政府、有关部门", "各级人民政府、有关部门", "", "优化政务服务事项办理流程，压缩办理时限，减少办理环节", .duty⟩
theorem rule_f1fa9058ea0b_16 (e : Evidence) :
    review check_f1fa9058ea0b_16 e = outcome check_f1fa9058ea0b_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1fa9058ea0b_16.context = .yes ∧ e.party check_f1fa9058ea0b_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1fa9058ea0b_16.action = .yes ∧ qualification check_f1fa9058ea0b_16 e = .yes :=
  review_iff check_f1fa9058ea0b_16 e
example : tests check_f1fa9058ea0b_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第四十三条（节选）　公安机关应当对干扰市场主体正常生产经营活动，或者侵害生产经营者人身安全、财产安全等违法行为，及时依法处置，保障正常的生产经营秩序。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f1fa9058ea0b_43 : Rule :=
  ⟨"公安机关", "公安机关", "", "对干扰市场主体正常生产经营活动，或者侵害生产经营者人身安全、财产安全等违法行为，及时依法处置，保障正常的生产经营秩序", .duty⟩
theorem rule_f1fa9058ea0b_43 (e : Evidence) :
    review check_f1fa9058ea0b_43 e = outcome check_f1fa9058ea0b_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1fa9058ea0b_43.context = .yes ∧ e.party check_f1fa9058ea0b_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1fa9058ea0b_43.action = .yes ∧ qualification check_f1fa9058ea0b_43 e = .yes :=
  review_iff check_f1fa9058ea0b_43 e
example : tests check_f1fa9058ea0b_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市促进商业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c635f10704
原文节选
第二十八条（节选）　市商务行政管理部门应当建立市场运行监测体系，对生活必需品市场、重要生产资料市场及重点商业企业运行情况进行监测，为完善商品市场调控提供基础信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_40171d116b14_28 : Rule :=
  ⟨"市商务行政管理部门", "市商务行政管理部门", "", "建立市场运行监测体系，对生活必需品市场、重要生产资料市场及重点商业企业运行情况进行监测，为完善商品市场调控提供基础信息", .duty⟩
theorem rule_40171d116b14_28 (e : Evidence) :
    review check_40171d116b14_28 e = outcome check_40171d116b14_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_40171d116b14_28.context = .yes ∧ e.party check_40171d116b14_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_40171d116b14_28.action = .yes ∧ qualification check_40171d116b14_28 e = .yes :=
  review_iff check_40171d116b14_28 e
example : tests check_40171d116b14_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ee680a6e49d3
原文节选
第二十八条（节选）　从事医疗、教育、养老等社会服务机构和电子商务平台经营者，应当依法规范数据的采集、管理和使用，鼓励、支持其将相关数据向市和区政务数据平台汇聚，或者开发利用政务数据开展业务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2523c83fab3b_28 : Rule :=
  ⟨"从事医疗、教育、养老等社会服务机构和电子商务平台经营者，", "本分句依上下文确定的适用主体", "依法", "规范数据的采集、管理和使用，鼓励、支持其将相关数据向市和区政务数据平台汇聚，或者开发利用政务数据开展业务", .duty⟩
theorem rule_2523c83fab3b_28 (e : Evidence) :
    review check_2523c83fab3b_28 e = outcome check_2523c83fab3b_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_2523c83fab3b_28.context = .yes ∧ e.party check_2523c83fab3b_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2523c83fab3b_28.action = .yes ∧ qualification check_2523c83fab3b_28 e = .yes :=
  review_iff check_2523c83fab3b_28 e
example : tests check_2523c83fab3b_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《天津市促进智能网联汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019ae84088b23c6f
原文节选
第二十二条（节选）　公安、交通运输、市场监管等部门、智能网联汽车创新应用活动主体、智能化路侧基础设施运营主体，应当按照国家和本市有关规定分类分级向市级智能网联汽车数据服务管理平台上传相关数据。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2deb94a4c7e5_22 : Rule :=
  ⟨"公安、交通运输、市场监管等部门、智能网联汽车创新应用活动主体、智能化路侧基础设施运营主体，", "本分句依上下文确定的适用主体", "", "按照国家和本市有关规定分类分级向市级智能网联汽车数据服务管理平台上传相关数据", .duty⟩
theorem rule_2deb94a4c7e5_22 (e : Evidence) :
    review check_2deb94a4c7e5_22 e = outcome check_2deb94a4c7e5_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_2deb94a4c7e5_22.context = .yes ∧ e.party check_2deb94a4c7e5_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2deb94a4c7e5_22.action = .yes ∧ qualification check_2deb94a4c7e5_22 e = .yes :=
  review_iff check_2deb94a4c7e5_22 e
example : tests check_2deb94a4c7e5_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市促进智能网联汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019ae84088b23c6f
原文节选
第二十八条（节选）　在本市以外的区域已经或者正在开展智能网联汽车道路测试、示范应用活动，申请在本市开展类似创新应用活动的，经市工业和信息化部门会同市交通运输、公安部门确认，可以结合异地道路测试、示范应用条件和结果简化办理程序。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2deb94a4c7e5_28 : Rule :=
  ⟨"在本市以外的区域已经或者正在开展智能网联汽车道路测试、示范应用活动，申请在本市开展类似创新应用活动的，经市工业和信息化部门会同市交通运输、公安部门确认，", "本分句依上下文确定的适用主体", "", "结合异地道路测试、示范应用条件和结果简化办理程序", .choice⟩
theorem rule_2deb94a4c7e5_28 (e : Evidence) :
    review check_2deb94a4c7e5_28 e = outcome check_2deb94a4c7e5_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_2deb94a4c7e5_28.context = .yes ∧ e.party check_2deb94a4c7e5_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2deb94a4c7e5_28.action = .yes ∧ qualification check_2deb94a4c7e5_28 e = .yes :=
  review_iff check_2deb94a4c7e5_28 e
example : tests check_2deb94a4c7e5_28 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《天津市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085
原文节选
第四十四条（节选）　合作进行科技成果转化的各方，应当就保守技术秘密达成协议。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6fa23c517bf7_44 : Rule :=
  ⟨"合作进行科技成果转化的各方，", "本分句依上下文确定的适用主体", "", "就保守技术秘密达成协议", .duty⟩
theorem rule_6fa23c517bf7_44 (e : Evidence) :
    review check_6fa23c517bf7_44 e = outcome check_6fa23c517bf7_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_6fa23c517bf7_44.context = .yes ∧ e.party check_6fa23c517bf7_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6fa23c517bf7_44.action = .yes ∧ qualification check_6fa23c517bf7_44 e = .yes :=
  review_iff check_6fa23c517bf7_44 e
example : tests check_6fa23c517bf7_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第三十八条（节选）　机场、码头、车站、文化和体育场馆、商场、公园、景区等单位，应当开展文明行为规范宣传和文明服务创建活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_11b3d906f18f_38 : Rule :=
  ⟨"机场、码头、车站、文化和体育场馆、商场、公园、景区等单位，", "本分句依上下文确定的适用主体", "", "开展文明行为规范宣传和文明服务创建活动", .duty⟩
theorem rule_11b3d906f18f_38 (e : Evidence) :
    review check_11b3d906f18f_38 e = outcome check_11b3d906f18f_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_11b3d906f18f_38.context = .yes ∧ e.party check_11b3d906f18f_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11b3d906f18f_38.action = .yes ∧ qualification check_11b3d906f18f_38 e = .yes :=
  review_iff check_11b3d906f18f_38 e
example : tests check_11b3d906f18f_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第三十四条（节选）　全民健身场地设施投入使用前应当明确管理、维护职责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ccea61a72eec_34 : Rule :=
  ⟨"全民健身场地设施投入使用前", "本分句依上下文确定的适用主体", "", "明确管理、维护职责", .duty⟩
theorem rule_ccea61a72eec_34 (e : Evidence) :
    review check_ccea61a72eec_34 e = outcome check_ccea61a72eec_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_ccea61a72eec_34.context = .yes ∧ e.party check_ccea61a72eec_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ccea61a72eec_34.action = .yes ∧ qualification check_ccea61a72eec_34 e = .yes :=
  review_iff check_ccea61a72eec_34 e
example : tests check_ccea61a72eec_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第三条（节选）　保障和促进公共文化服务应当坚持社会主义先进文化前进方向，坚持以人民为中心，坚持以社会主义核心价值观为引领；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_41fc1e2ce7db_3 : Rule :=
  ⟨"保障和促进公共文化服务", "保障和促进公共文化服务", "", "坚持社会主义先进文化前进方向，坚持以人民为中心，坚持以社会主义核心价值观为引领", .duty⟩
theorem rule_41fc1e2ce7db_3 (e : Evidence) :
    review check_41fc1e2ce7db_3 e = outcome check_41fc1e2ce7db_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_41fc1e2ce7db_3.context = .yes ∧ e.party check_41fc1e2ce7db_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_41fc1e2ce7db_3.action = .yes ∧ qualification check_41fc1e2ce7db_3 e = .yes :=
  review_iff check_41fc1e2ce7db_3 e
example : tests check_41fc1e2ce7db_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第二十条（节选）　公路养护应当推行养护管理和养护作业分离，选择具有养护资质的单位承担公路养护作业。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_14204e7dde11_20 : Rule :=
  ⟨"公路养护", "本分句依上下文确定的适用主体", "", "推行养护管理和养护作业分离，选择具有养护资质的单位承担公路养护作业", .duty⟩
theorem rule_14204e7dde11_20 (e : Evidence) :
    review check_14204e7dde11_20 e = outcome check_14204e7dde11_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_14204e7dde11_20.context = .yes ∧ e.party check_14204e7dde11_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_14204e7dde11_20.action = .yes ∧ qualification check_14204e7dde11_20 e = .yes :=
  review_iff check_14204e7dde11_20 e
example : tests check_14204e7dde11_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第五十二条（节选）　在省际交界区域发生公路突发事件影响通行的，有关公路管理部门应当启动区域协同机制，下达路网调度统一指令，统筹安排作业计划、组织抢修，尽快恢复通行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_14204e7dde11_52 : Rule :=
  ⟨"在省际交界区域发生公路突发事件影响通行的", "有关公路管理部门", "", "启动区域协同机制，下达路网调度统一指令，统筹安排作业计划、组织抢修，尽快恢复通行", .duty⟩
theorem rule_14204e7dde11_52 (e : Evidence) :
    review check_14204e7dde11_52 e = outcome check_14204e7dde11_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_14204e7dde11_52.context = .yes ∧ e.party check_14204e7dde11_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_14204e7dde11_52.action = .yes ∧ qualification check_14204e7dde11_52 e = .yes :=
  review_iff check_14204e7dde11_52 e
example : tests check_14204e7dde11_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae57063176c
原文节选
第四十一条（节选）　拖拉机、联合收割机应当悬挂牌照。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_140d55b85f46_41 : Rule :=
  ⟨"拖拉机、联合收割机", "本分句依上下文确定的适用主体", "", "悬挂牌照", .duty⟩
theorem rule_140d55b85f46_41 (e : Evidence) :
    review check_140d55b85f46_41 e = outcome check_140d55b85f46_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_140d55b85f46_41.context = .yes ∧ e.party check_140d55b85f46_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_140d55b85f46_41.action = .yes ∧ qualification check_140d55b85f46_41 e = .yes :=
  review_iff check_140d55b85f46_41 e
example : tests check_140d55b85f46_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4ecb842580
原文节选
第二十七条（节选）　有关单位和个人应当执行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1be1187dbca8_27 : Rule :=
  ⟨"有关单位和个人", "有关单位和个人", "", "执行", .duty⟩
theorem rule_1be1187dbca8_27 (e : Evidence) :
    review check_1be1187dbca8_27 e = outcome check_1be1187dbca8_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_1be1187dbca8_27.context = .yes ∧ e.party check_1be1187dbca8_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1be1187dbca8_27.action = .yes ∧ qualification check_1be1187dbca8_27 e = .yes :=
  review_iff check_1be1187dbca8_27 e
example : tests check_1be1187dbca8_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a56b812ef3
原文节选
第十一条（节选）　劳动保障行政部门的监察人员在履行职责时，应当忠于职守、秉公执法，保守被检查单位的商业秘密，并为举报者保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fdd56c4e47df_11 : Rule :=
  ⟨"劳动保障行政部门的监察人员在履行职责时，", "本分句依上下文确定的适用主体", "", "忠于职守、秉公执法，保守被检查单位的商业秘密，并为举报者保密", .duty⟩
theorem rule_fdd56c4e47df_11 (e : Evidence) :
    review check_fdd56c4e47df_11 e = outcome check_fdd56c4e47df_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_fdd56c4e47df_11.context = .yes ∧ e.party check_fdd56c4e47df_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fdd56c4e47df_11.action = .yes ∧ qualification check_fdd56c4e47df_11 e = .yes :=
  review_iff check_fdd56c4e47df_11 e
example : tests check_fdd56c4e47df_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市医疗纠纷处置条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c419a604fe
原文节选
第四条（节选）　医疗纠纷处置应当遵循合法、公正、及时、便民的原则，做到事实清楚、定性准确、责任明确、处理恰当。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d66391822e46_4 : Rule :=
  ⟨"医疗纠纷处置", "医疗纠纷处置", "", "遵循合法、公正、及时、便民的原则，做到事实清楚、定性准确、责任明确、处理恰当", .duty⟩
theorem rule_d66391822e46_4 (e : Evidence) :
    review check_d66391822e46_4 e = outcome check_d66391822e46_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_d66391822e46_4.context = .yes ∧ e.party check_d66391822e46_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d66391822e46_4.action = .yes ∧ qualification check_d66391822e46_4 e = .yes :=
  review_iff check_d66391822e46_4 e
example : tests check_d66391822e46_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市医疗纠纷处置条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c419a604fe
原文节选
第八条（节选）　市医疗纠纷人民调解委员会的组成人员和人民调解员，应当向司法行政部门备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d66391822e46_8 : Rule :=
  ⟨"市医疗纠纷人民调解委员会的组成人员和人民调解员，", "本分句依上下文确定的适用主体", "", "向司法行政部门备案", .duty⟩
theorem rule_d66391822e46_8 (e : Evidence) :
    review check_d66391822e46_8 e = outcome check_d66391822e46_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_d66391822e46_8.context = .yes ∧ e.party check_d66391822e46_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d66391822e46_8.action = .yes ∧ qualification check_d66391822e46_8 e = .yes :=
  review_iff check_d66391822e46_8 e
example : tests check_d66391822e46_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市医疗纠纷处置条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c419a604fe
原文节选
第十六条（节选）　卫生行政部门接到医疗机构发生医疗纠纷的报告后，应当指导、协调医疗纠纷处置工作，引导医患双方当事人依法妥善解决医疗纠纷。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d66391822e46_16 : Rule :=
  ⟨"卫生行政部门接到医疗机构发生医疗纠纷的报告后，", "本分句依上下文确定的适用主体", "", "指导、协调医疗纠纷处置工作，引导医患双方当事人依法妥善解决医疗纠纷", .duty⟩
theorem rule_d66391822e46_16 (e : Evidence) :
    review check_d66391822e46_16 e = outcome check_d66391822e46_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_d66391822e46_16.context = .yes ∧ e.party check_d66391822e46_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d66391822e46_16.action = .yes ∧ qualification check_d66391822e46_16 e = .yes :=
  review_iff check_d66391822e46_16 e
example : tests check_d66391822e46_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市医疗纠纷处置条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c419a604fe
原文节选
第十八条（节选）　医患双方当事人还可以就医疗纠纷依法向人民法院提起诉讼。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d66391822e46_18 : Rule :=
  ⟨"医患双方当事人还", "本分句依上下文确定的适用主体", "", "就医疗纠纷依法向人民法院提起诉讼", .choice⟩
theorem rule_d66391822e46_18 (e : Evidence) :
    review check_d66391822e46_18 e = outcome check_d66391822e46_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_d66391822e46_18.context = .yes ∧ e.party check_d66391822e46_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d66391822e46_18.action = .yes ∧ qualification check_d66391822e46_18 e = .yes :=
  review_iff check_d66391822e46_18 e
example : tests check_d66391822e46_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《天津市医疗纠纷处置条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c419a604fe
原文节选
第二十条（节选）　市医疗纠纷人民调解委员会在受理后应当以口头或者书面形式告知医患双方当事人调解的性质、原则和效力，以及医患双方当事人在调解活动中享有的权利和承担的义务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d66391822e46_20 : Rule :=
  ⟨"市医疗纠纷人民调解委员会在受理后", "本分句依上下文确定的适用主体", "", "以口头或者书面形式告知医患双方当事人调解的性质、原则和效力，以及医患双方当事人在调解活动中享有的权利和承担的义务", .duty⟩
theorem rule_d66391822e46_20 (e : Evidence) :
    review check_d66391822e46_20 e = outcome check_d66391822e46_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_d66391822e46_20.context = .yes ∧ e.party check_d66391822e46_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d66391822e46_20.action = .yes ∧ qualification check_d66391822e46_20 e = .yes :=
  review_iff check_d66391822e46_20 e
example : tests check_d66391822e46_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市医疗纠纷处置条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c419a604fe
原文节选
第二十七条（节选）　医疗纠纷调解过程中，人民调解员和保险理赔人员需要查阅病历资料，或者向有关单位和人员咨询、核实有关资料和情况的，有关单位和人员应当给予配合和协助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d66391822e46_27 : Rule :=
  ⟨"医疗纠纷调解过程中，人民调解员和保险理赔人员需要查阅病历资料，或者向有关单位和人员咨询、核实有关资料和情况的", "有关单位和人员", "", "给予配合和协助", .duty⟩
theorem rule_d66391822e46_27 (e : Evidence) :
    review check_d66391822e46_27 e = outcome check_d66391822e46_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_d66391822e46_27.context = .yes ∧ e.party check_d66391822e46_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d66391822e46_27.action = .yes ∧ qualification check_d66391822e46_27 e = .yes :=
  review_iff check_d66391822e46_27 e
example : tests check_d66391822e46_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市医疗纠纷处置条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c419a604fe
原文节选
第三十九条（节选）　驻津部队医疗机构的医疗纠纷处置工作，可以参照本条例执行。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d66391822e46_39 : Rule :=
  ⟨"驻津部队医疗机构的医疗纠纷处置工作，", "本分句依上下文确定的适用主体", "", "参照本条例执行", .choice⟩
theorem rule_d66391822e46_39 (e : Evidence) :
    review check_d66391822e46_39 e = outcome check_d66391822e46_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_d66391822e46_39.context = .yes ∧ e.party check_d66391822e46_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d66391822e46_39.action = .yes ∧ qualification check_d66391822e46_39 e = .yes :=
  review_iff check_d66391822e46_39 e
example : tests check_d66391822e46_39 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《天津市医院安全秩序管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2521411b7
原文节选
第七条（节选）　民政部门应当对符合条件的患者给予医疗救助；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2fec6f709158_7 : Rule :=
  ⟨"民政部门", "民政部门", "", "对符合条件的患者给予医疗救助", .duty⟩
theorem rule_2fec6f709158_7 (e : Evidence) :
    review check_2fec6f709158_7 e = outcome check_2fec6f709158_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_2fec6f709158_7.context = .yes ∧ e.party check_2fec6f709158_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2fec6f709158_7.action = .yes ∧ qualification check_2fec6f709158_7 e = .yes :=
  review_iff check_2fec6f709158_7 e
example : tests check_2fec6f709158_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585bf79401a16
原文节选
第十一条（节选）　华侨因境外直系亲属病危、死亡或者限期处理境外财产等特殊情况急需出境，需要在本市办理相关手续的，公安机关出入境管理机构在接到申请人提供的有效证明后，应当优先办理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_afcb3a1cbe7d_11 : Rule :=
  ⟨"华侨因境外直系亲属病危、死亡或者限期处理境外财产等特殊情况急需出境，需要在本市办理相关手续的，公安机关出入境管理机构在接到申请人提供的有效证明后，", "本分句依上下文确定的适用主体", "", "优先办理", .duty⟩
theorem rule_afcb3a1cbe7d_11 (e : Evidence) :
    review check_afcb3a1cbe7d_11 e = outcome check_afcb3a1cbe7d_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_afcb3a1cbe7d_11.context = .yes ∧ e.party check_afcb3a1cbe7d_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_afcb3a1cbe7d_11.action = .yes ∧ qualification check_afcb3a1cbe7d_11 e = .yes :=
  review_iff check_afcb3a1cbe7d_11 e
example : tests check_afcb3a1cbe7d_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市商品房管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef80c3e4d2dd4
原文节选
第二十六条（节选）　按套（单元）计价的现售房屋，当事人对现售房屋实地勘察后可以在商品房买卖合同中直接约定总价款。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9e9379235293_26 : Rule :=
  ⟨"按套（单元）计价的现售房屋，当事人对现售房屋实地勘察后", "本分句依上下文确定的适用主体", "", "在商品房买卖合同中直接约定总价款", .choice⟩
theorem rule_9e9379235293_26 (e : Evidence) :
    review check_9e9379235293_26 e = outcome check_9e9379235293_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e9379235293_26.context = .yes ∧ e.party check_9e9379235293_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e9379235293_26.action = .yes ∧ qualification check_9e9379235293_26 e = .yes :=
  review_iff check_9e9379235293_26 e
example : tests check_9e9379235293_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第十五条（节选）　利用地下空间进行建设的项目，必须符合地下空间规划。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d03b7849f840_15 : Rule :=
  ⟨"利用地下空间进行建设的项目，", "本分句依上下文确定的适用主体", "", "符合地下空间规划", .duty⟩
theorem rule_d03b7849f840_15 (e : Evidence) :
    review check_d03b7849f840_15 e = outcome check_d03b7849f840_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_d03b7849f840_15.context = .yes ∧ e.party check_d03b7849f840_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d03b7849f840_15.action = .yes ∧ qualification check_d03b7849f840_15 e = .yes :=
  review_iff check_d03b7849f840_15 e
example : tests check_d03b7849f840_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市地名管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835a607e108e0
原文节选
第二十三条（节选）　地名应当按照国家规范汉字书写；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1deeda4d6617_23 : Rule :=
  ⟨"地名", "本分句依上下文确定的适用主体", "", "按照国家规范汉字书写", .duty⟩
theorem rule_1deeda4d6617_23 (e : Evidence) :
    review check_1deeda4d6617_23 e = outcome check_1deeda4d6617_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_1deeda4d6617_23.context = .yes ∧ e.party check_1deeda4d6617_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1deeda4d6617_23.action = .yes ∧ qualification check_1deeda4d6617_23 e = .yes :=
  review_iff check_1deeda4d6617_23 e
example : tests check_1deeda4d6617_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7e829db52567
原文节选
第三十四条（节选）　任何单位和个人不得非法吸收公众存款、擅自发行有价证券，或者以其他方式从事非法金融活动；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c6df7d35eabf_34 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "非法吸收公众存款、擅自发行有价证券，或者以其他方式从事非法金融活动", .ban⟩
theorem rule_c6df7d35eabf_34 (e : Evidence) :
    review check_c6df7d35eabf_34 e = outcome check_c6df7d35eabf_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_c6df7d35eabf_34.context = .yes ∧ e.party check_c6df7d35eabf_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c6df7d35eabf_34.action = .yes ∧ qualification check_c6df7d35eabf_34 e = .yes :=
  review_iff check_c6df7d35eabf_34 e
example : tests check_c6df7d35eabf_34 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第七十五条（节选）　城乡规划主管部门作出责令停止建设或者限期拆除的决定后，当事人不停止建设或者逾期不拆除的，建设工程所在地的区人民政府可以责成有关部门采取查封施工现场、强制拆除等措施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c2f1437f4504_75 : Rule :=
  ⟨"城乡规划主管部门作出责令停止建设或者限期拆除的决定后，当事人不停止建设或者逾期不拆除的", "建设工程所在地的区人民政府", "", "责成有关部门采取查封施工现场、强制拆除等措施", .choice⟩
theorem rule_c2f1437f4504_75 (e : Evidence) :
    review check_c2f1437f4504_75 e = outcome check_c2f1437f4504_75.mode true ↔ e.sameEvent = true ∧
    e.applies check_c2f1437f4504_75.context = .yes ∧ e.party check_c2f1437f4504_75.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c2f1437f4504_75.action = .yes ∧ qualification check_c2f1437f4504_75 e = .yes :=
  review_iff check_c2f1437f4504_75 e
example : tests check_c2f1437f4504_75 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文节选
第四十八条（节选）　城镇排水设施维护运营单位应当指派专业人员进行现场指导。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4973dc53ebc4_48 : Rule :=
  ⟨"城镇排水设施维护运营单位", "城镇排水设施维护运营单位", "", "指派专业人员进行现场指导", .duty⟩
theorem rule_4973dc53ebc4_48 (e : Evidence) :
    review check_4973dc53ebc4_48 e = outcome check_4973dc53ebc4_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_4973dc53ebc4_48.context = .yes ∧ e.party check_4973dc53ebc4_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4973dc53ebc4_48.action = .yes ∧ qualification check_4973dc53ebc4_48 e = .yes :=
  review_iff check_4973dc53ebc4_48 e
example : tests check_4973dc53ebc4_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文节选
第五十三条（节选）　相关特种作业人员，应当按照国家有关规定取得相应的资格证书。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4973dc53ebc4_53 : Rule :=
  ⟨"相关特种作业人员，", "本分句依上下文确定的适用主体", "", "按照国家有关规定取得相应的资格证书", .duty⟩
theorem rule_4973dc53ebc4_53 (e : Evidence) :
    review check_4973dc53ebc4_53 e = outcome check_4973dc53ebc4_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_4973dc53ebc4_53.context = .yes ∧ e.party check_4973dc53ebc4_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4973dc53ebc4_53.action = .yes ∧ qualification check_4973dc53ebc4_53 e = .yes :=
  review_iff check_4973dc53ebc4_53 e
example : tests check_4973dc53ebc4_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a2acf62edd
原文节选
第十七条（节选）　基本农田保护区一经划定，任何单位和个人不得擅自改变或者占用。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b05ff8383ac8_17 : Rule :=
  ⟨"基本农田保护区一经划定", "任何单位和个人", "擅自", "改变或者占用", .ban⟩
theorem rule_b05ff8383ac8_17 (e : Evidence) :
    review check_b05ff8383ac8_17 e = outcome check_b05ff8383ac8_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_b05ff8383ac8_17.context = .yes ∧ e.party check_b05ff8383ac8_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b05ff8383ac8_17.action = .yes ∧ qualification check_b05ff8383ac8_17 e = .yes :=
  review_iff check_b05ff8383ac8_17 e
example : tests check_b05ff8383ac8_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《天津市基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8
原文节选
第十一条（节选）　领取失业保险金人员参加职工基本医疗保险的，应当缴纳的基本医疗保险费从失业保险基金中支付，个人不缴费。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_83ad3ddb4c04_11 : Rule :=
  ⟨"领取失业保险金人员参加职工基本医疗保险的，", "本分句依上下文确定的适用主体", "", "缴纳的基本医疗保险费从失业保险基金中支付，个人不缴费", .duty⟩
theorem rule_83ad3ddb4c04_11 (e : Evidence) :
    review check_83ad3ddb4c04_11 e = outcome check_83ad3ddb4c04_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_83ad3ddb4c04_11.context = .yes ∧ e.party check_83ad3ddb4c04_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_83ad3ddb4c04_11.action = .yes ∧ qualification check_83ad3ddb4c04_11 e = .yes :=
  review_iff check_83ad3ddb4c04_11 e
example : tests check_83ad3ddb4c04_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8
原文节选
第二十二条（节选）　基本医疗保险基金管理应当坚持以收定支、收支平衡、略有结余的原则，实行全市统筹，确保基金稳定、可持续运行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_83ad3ddb4c04_22 : Rule :=
  ⟨"基本医疗保险基金管理", "基本医疗保险基金管理", "", "坚持以收定支、收支平衡、略有结余的原则，实行全市统筹，确保基金稳定、可持续运行", .duty⟩
theorem rule_83ad3ddb4c04_22 (e : Evidence) :
    review check_83ad3ddb4c04_22 e = outcome check_83ad3ddb4c04_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_83ad3ddb4c04_22.context = .yes ∧ e.party check_83ad3ddb4c04_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_83ad3ddb4c04_22.action = .yes ∧ qualification check_83ad3ddb4c04_22 e = .yes :=
  review_iff check_83ad3ddb4c04_22 e
example : tests check_83ad3ddb4c04_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8
原文节选
第三十七条（节选）　医疗保障经办机构应当采集定点医药机构的服务能力信息，加强医保数据库标准化建设，规范基础管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_83ad3ddb4c04_37 : Rule :=
  ⟨"医疗保障经办机构", "医疗保障经办机构", "", "采集定点医药机构的服务能力信息，加强医保数据库标准化建设，规范基础管理", .duty⟩
theorem rule_83ad3ddb4c04_37 (e : Evidence) :
    review check_83ad3ddb4c04_37 e = outcome check_83ad3ddb4c04_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_83ad3ddb4c04_37.context = .yes ∧ e.party check_83ad3ddb4c04_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_83ad3ddb4c04_37.action = .yes ∧ qualification check_83ad3ddb4c04_37 e = .yes :=
  review_iff check_83ad3ddb4c04_37 e
example : tests check_83ad3ddb4c04_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8
原文节选
第四十六条（节选）　接受举报的部门，应当对举报人的相关信息予以保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_83ad3ddb4c04_46 : Rule :=
  ⟨"接受举报的部门，", "本分句依上下文确定的适用主体", "", "对举报人的相关信息予以保密", .duty⟩
theorem rule_83ad3ddb4c04_46 (e : Evidence) :
    review check_83ad3ddb4c04_46 e = outcome check_83ad3ddb4c04_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_83ad3ddb4c04_46.context = .yes ∧ e.party check_83ad3ddb4c04_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_83ad3ddb4c04_46.action = .yes ∧ qualification check_83ad3ddb4c04_46 e = .yes :=
  review_iff check_83ad3ddb4c04_46 e
example : tests check_83ad3ddb4c04_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8
原文节选
第五十条（节选）　医疗保障等行政部门应当按照规定将依法查处的违法信息纳入信用信息共享平台或者市场主体信用信息公示系统。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_83ad3ddb4c04_50 : Rule :=
  ⟨"医疗保障等行政部门", "医疗保障等行政部门", "", "按照规定将依法查处的违法信息纳入信用信息共享平台或者市场主体信用信息公示系统", .duty⟩
theorem rule_83ad3ddb4c04_50 (e : Evidence) :
    review check_83ad3ddb4c04_50 e = outcome check_83ad3ddb4c04_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_83ad3ddb4c04_50.context = .yes ∧ e.party check_83ad3ddb4c04_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_83ad3ddb4c04_50.action = .yes ∧ qualification check_83ad3ddb4c04_50 e = .yes :=
  review_iff check_83ad3ddb4c04_50 e
example : tests check_83ad3ddb4c04_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文节选
第十二条（节选）　教学用房、学生宿舍、食堂、图书馆、礼堂、体育馆等人员聚集场所，应当在主要出入口、电梯口、防火门等位置设置明显标志或者警示标语，标明安全逃生路线和安全出口方位，并保证疏散通道、安全出口和消防通道畅通。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3812ede41d41_12 : Rule :=
  ⟨"教学用房、学生宿舍、食堂、图书馆、礼堂、体育馆等人员聚集场所，", "本分句依上下文确定的适用主体", "", "在主要出入口、电梯口、防火门等位置设置明显标志或者警示标语，标明安全逃生路线和安全出口方位，并保证疏散通道、安全出口和消防通道畅通", .duty⟩
theorem rule_3812ede41d41_12 (e : Evidence) :
    review check_3812ede41d41_12 e = outcome check_3812ede41d41_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_3812ede41d41_12.context = .yes ∧ e.party check_3812ede41d41_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3812ede41d41_12.action = .yes ∧ qualification check_3812ede41d41_12 e = .yes :=
  review_iff check_3812ede41d41_12 e
example : tests check_3812ede41d41_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文节选
第三十九条（节选）　学生有特异体质、特定疾病或者其他异常生理、心理情况，不宜参加正常教育教学活动的，其监护人应当向学校说明情况。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3812ede41d41_39 : Rule :=
  ⟨"学生有特异体质、特定疾病或者其他异常生理、心理情况，不宜参加正常教育教学活动的，其监护人", "本分句依上下文确定的适用主体", "", "向学校说明情况", .duty⟩
theorem rule_3812ede41d41_39 (e : Evidence) :
    review check_3812ede41d41_39 e = outcome check_3812ede41d41_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_3812ede41d41_39.context = .yes ∧ e.party check_3812ede41d41_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3812ede41d41_39.action = .yes ∧ qualification check_3812ede41d41_39 e = .yes :=
  review_iff check_3812ede41d41_39 e
example : tests check_3812ede41d41_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
原文节选
第四十二条（节选）　乡镇人民政府和街道办事处，以及开发区、工业园区、港区、风景区等的负责安全生产监督管理的有关工作机构，依职责对本行政区域或者管理区域内的生产经营单位安全生产状况进行监督检查，发现安全生产违法行为或者生产安全事故隐患的，应当责令改正或者限期改正。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7628bfb9f148_42 : Rule :=
  ⟨"乡镇人民政府和街道办事处，以及开发区、工业园区、港区、风景区等的负责安全生产监督管理的有关工作机构，依职责对本行政区域或者管理区域内的生产经营单位安全生产状况进行监督检查，发现安全生产违法行为或者生产安全事故隐患的，", "本分句依上下文确定的适用主体", "", "责令改正或者限期改正", .duty⟩
theorem rule_7628bfb9f148_42 (e : Evidence) :
    review check_7628bfb9f148_42 e = outcome check_7628bfb9f148_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_7628bfb9f148_42.context = .yes ∧ e.party check_7628bfb9f148_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7628bfb9f148_42.action = .yes ∧ qualification check_7628bfb9f148_42 e = .yes :=
  review_iff check_7628bfb9f148_42 e
example : tests check_7628bfb9f148_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
原文节选
第七十一条（节选）　各级人民政府和有关部门工作人员的安全生产责任追究，应当根据岗位职责，综合考量履职情况、履职条件、主观过错、产生后果、因果关系等因素，依法依规确定责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7628bfb9f148_71 : Rule :=
  ⟨"各级人民政府和有关部门工作人员的安全生产责任追究，", "本分句依上下文确定的适用主体", "", "根据岗位职责，综合考量履职情况、履职条件、主观过错、产生后果、因果关系等因素，依法依规确定责任", .duty⟩
theorem rule_7628bfb9f148_71 (e : Evidence) :
    review check_7628bfb9f148_71 e = outcome check_7628bfb9f148_71.mode true ↔ e.sameEvent = true ∧
    e.applies check_7628bfb9f148_71.context = .yes ∧ e.party check_7628bfb9f148_71.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7628bfb9f148_71.action = .yes ∧ qualification check_7628bfb9f148_71 e = .yes :=
  review_iff check_7628bfb9f148_71 e
example : tests check_7628bfb9f148_71 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第四条（节选）　宗教团体、宗教院校、宗教活动场所和信教公民应当遵守宪法、法律、法规、规章和政策，践行社会主义核心价值观，抵制商业化倾向，维护国家统一、民族团结、宗教和睦与社会稳定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8b3b780d39d7_4 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所和信教公民", "宗教团体、宗教院校、宗教活动场所和信教公民", "", "遵守宪法、法律、法规、规章和政策，践行社会主义核心价值观，抵制商业化倾向，维护国家统一、民族团结、宗教和睦与社会稳定", .duty⟩
theorem rule_8b3b780d39d7_4 (e : Evidence) :
    review check_8b3b780d39d7_4 e = outcome check_8b3b780d39d7_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_8b3b780d39d7_4.context = .yes ∧ e.party check_8b3b780d39d7_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8b3b780d39d7_4.action = .yes ∧ qualification check_8b3b780d39d7_4 e = .yes :=
  review_iff check_8b3b780d39d7_4 e
example : tests check_8b3b780d39d7_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第二十七条（节选）　根据安排，市人民代表大会代表也可以在本市跨原选举单位进行视察。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_05ecc0f8c64e_27 : Rule :=
  ⟨"根据安排，市人民代表大会代表也", "本分句依上下文确定的适用主体", "", "在本市跨原选举单位进行视察", .choice⟩
theorem rule_05ecc0f8c64e_27 (e : Evidence) :
    review check_05ecc0f8c64e_27 e = outcome check_05ecc0f8c64e_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_05ecc0f8c64e_27.context = .yes ∧ e.party check_05ecc0f8c64e_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_05ecc0f8c64e_27.action = .yes ∧ qualification check_05ecc0f8c64e_27 e = .yes :=
  review_iff check_05ecc0f8c64e_27 e
example : tests check_05ecc0f8c64e_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《天津市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e82327dff
原文节选
第六条（节选）　户口在本市的归侨、归侨子女或者华侨子女，其户口在其他省市的配偶申请来本市落户的，公安机关应当依据有关户口政策优先受理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c74f1b2cd4e7_6 : Rule :=
  ⟨"户口在本市的归侨、归侨子女或者华侨子女，其户口在其他省市的配偶申请来本市落户的", "公安机关", "", "依据有关户口政策优先受理", .duty⟩
theorem rule_c74f1b2cd4e7_6 (e : Evidence) :
    review check_c74f1b2cd4e7_6 e = outcome check_c74f1b2cd4e7_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_c74f1b2cd4e7_6.context = .yes ∧ e.party check_c74f1b2cd4e7_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c74f1b2cd4e7_6.action = .yes ∧ qualification check_c74f1b2cd4e7_6 e = .yes :=
  review_iff check_c74f1b2cd4e7_6 e
example : tests check_c74f1b2cd4e7_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e82327dff
原文节选
第十八条（节选）　归侨、侨眷因境外直系亲属病危、死亡或者处理境外财产等特殊情况急需出境时，公安机关出入境管理机构在接到申请人提供的有效证明后，应当提供便利并优先办理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c74f1b2cd4e7_18 : Rule :=
  ⟨"归侨、侨眷因境外直系亲属病危、死亡或者处理境外财产等特殊情况急需出境时，公安机关出入境管理机构在接到申请人提供的有效证明后，", "本分句依上下文确定的适用主体", "", "提供便利并优先办理", .duty⟩
theorem rule_c74f1b2cd4e7_18 (e : Evidence) :
    review check_c74f1b2cd4e7_18 e = outcome check_c74f1b2cd4e7_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_c74f1b2cd4e7_18.context = .yes ∧ e.party check_c74f1b2cd4e7_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c74f1b2cd4e7_18.action = .yes ∧ qualification check_c74f1b2cd4e7_18 e = .yes :=
  review_iff check_c74f1b2cd4e7_18 e
example : tests check_c74f1b2cd4e7_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c
原文节选
第十五条（节选）　在宜林荒山、河渠沿岸、海岸沿线、湖泊水库周围、公路铁路两侧和其他水土易流失的地区，应当分别营造水土保持林、水源涵养林、护岸林、沿海防护林、护路林等公益林。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2e2c415bb730_15 : Rule :=
  ⟨"在宜林荒山、河渠沿岸、海岸沿线、湖泊水库周围、公路铁路两侧和其他水土易流失的地区，", "本分句依上下文确定的适用主体", "分别", "营造水土保持林、水源涵养林、护岸林、沿海防护林、护路林等公益林", .duty⟩
theorem rule_2e2c415bb730_15 (e : Evidence) :
    review check_2e2c415bb730_15 e = outcome check_2e2c415bb730_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e2c415bb730_15.context = .yes ∧ e.party check_2e2c415bb730_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e2c415bb730_15.action = .yes ∧ qualification check_2e2c415bb730_15 e = .yes :=
  review_iff check_2e2c415bb730_15 e
example : tests check_2e2c415bb730_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《天津市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c
原文节选
第二十一条（节选）　勘查、开采矿藏和修建道路、水利、电力、通讯等工程，应当不占或者少占林地；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2e2c415bb730_21 : Rule :=
  ⟨"勘查、开采矿藏和修建道路、水利、电力、通讯等工程，", "本分句依上下文确定的适用主体", "", "不占或者少占林地", .duty⟩
theorem rule_2e2c415bb730_21 (e : Evidence) :
    review check_2e2c415bb730_21 e = outcome check_2e2c415bb730_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e2c415bb730_21.context = .yes ∧ e.party check_2e2c415bb730_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e2c415bb730_21.action = .yes ∧ qualification check_2e2c415bb730_21 e = .yes :=
  review_iff check_2e2c415bb730_21 e
example : tests check_2e2c415bb730_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c
原文节选
第二十六条（节选）　市和区、县人民政府应当加强林业法制建设和林政管理工作，建立健全林政队伍，依照国家有关规定设立森林公安机关。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2e2c415bb730_26 : Rule :=
  ⟨"市和区、县人民政府", "市和区、县人民政府", "", "加强林业法制建设和林政管理工作，建立健全林政队伍，依照国家有关规定设立森林公安机关", .duty⟩
theorem rule_2e2c415bb730_26 (e : Evidence) :
    review check_2e2c415bb730_26 e = outcome check_2e2c415bb730_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e2c415bb730_26.context = .yes ∧ e.party check_2e2c415bb730_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e2c415bb730_26.action = .yes ∧ qualification check_2e2c415bb730_26 e = .yes :=
  review_iff check_2e2c415bb730_26 e
example : tests check_2e2c415bb730_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c
原文节选
第二十九条（节选）　从林区运出木材必须持有林业行政主管部门核发的木材运输证明。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2e2c415bb730_29 : Rule :=
  ⟨"从林区运出木材", "本分句依上下文确定的适用主体", "", "持有林业行政主管部门核发的木材运输证明", .duty⟩
theorem rule_2e2c415bb730_29 (e : Evidence) :
    review check_2e2c415bb730_29 e = outcome check_2e2c415bb730_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e2c415bb730_29.context = .yes ∧ e.party check_2e2c415bb730_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e2c415bb730_29.action = .yes ∧ qualification check_2e2c415bb730_29 e = .yes :=
  review_iff check_2e2c415bb730_29 e
example : tests check_2e2c415bb730_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d4f1043b4
原文节选
第十一条（节选）　婚检机构对接受婚前医学检查的人员，应当出具婚前医学检查证明。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2f6c88a4c174_11 : Rule :=
  ⟨"婚检机构对接受婚前医学检查的人员，", "本分句依上下文确定的适用主体", "", "出具婚前医学检查证明", .duty⟩
theorem rule_2f6c88a4c174_11 (e : Evidence) :
    review check_2f6c88a4c174_11 e = outcome check_2f6c88a4c174_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f6c88a4c174_11.context = .yes ∧ e.party check_2f6c88a4c174_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f6c88a4c174_11.action = .yes ∧ qualification check_2f6c88a4c174_11 e = .yes :=
  review_iff check_2f6c88a4c174_11 e
example : tests check_2f6c88a4c174_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d4f1043b4
原文节选
第三十一条（节选）　鉴定委员会进行医学技术鉴定时，与当事人有利害关系可能影响公正鉴定的人员应当回避。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2f6c88a4c174_31 : Rule :=
  ⟨"鉴定委员会进行医学技术鉴定时", "与当事人有利害关系可能影响公正鉴定的人员", "", "回避", .duty⟩
theorem rule_2f6c88a4c174_31 (e : Evidence) :
    review check_2f6c88a4c174_31 e = outcome check_2f6c88a4c174_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f6c88a4c174_31.context = .yes ∧ e.party check_2f6c88a4c174_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f6c88a4c174_31.action = .yes ∧ qualification check_2f6c88a4c174_31 e = .yes :=
  review_iff check_2f6c88a4c174_31 e
example : tests check_2f6c88a4c174_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2eaa43417f
原文节选
第九条（节选）　对防洪安全、水资源安全和生态安全有重大影响的水土流失潜在危险较大区域，应当划定为水土流失重点预防区；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7f837aac0764_9 : Rule :=
  ⟨"对防洪安全、水资源安全和生态安全有重大影响的水土流失潜在危险较大区域，", "本分句依上下文确定的适用主体", "", "划定为水土流失重点预防区", .duty⟩
theorem rule_7f837aac0764_9 (e : Evidence) :
    review check_7f837aac0764_9 e = outcome check_7f837aac0764_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_7f837aac0764_9.context = .yes ∧ e.party check_7f837aac0764_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7f837aac0764_9.action = .yes ∧ qualification check_7f837aac0764_9 e = .yes :=
  review_iff check_7f837aac0764_9 e
example : tests check_7f837aac0764_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016835a14e09080a
原文节选
第十六条（节选）　主要农作物品种和主要林木品种在推广应用前应当通过国家级或者市级审定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cde4d7109e23_16 : Rule :=
  ⟨"主要农作物品种和主要林木品种在推广应用前", "本分句依上下文确定的适用主体", "", "通过国家级或者市级审定", .duty⟩
theorem rule_cde4d7109e23_16 (e : Evidence) :
    review check_cde4d7109e23_16 e = outcome check_cde4d7109e23_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_cde4d7109e23_16.context = .yes ∧ e.party check_cde4d7109e23_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cde4d7109e23_16.action = .yes ∧ qualification check_cde4d7109e23_16 e = .yes :=
  review_iff check_cde4d7109e23_16 e
example : tests check_cde4d7109e23_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016835a14e09080a
原文节选
第二十条（节选）　引种与本市属于同一适宜生态区的其他省、自治区、直辖市审定通过的农作物品种、林木良种的，引种者应当分别向市农业、林业主管部门备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cde4d7109e23_20 : Rule :=
  ⟨"引种与本市属于同一适宜生态区的其他省、自治区、直辖市审定通过的农作物品种、林木良种的，引种者", "本分句依上下文确定的适用主体", "分别", "向市农业、林业主管部门备案", .duty⟩
theorem rule_cde4d7109e23_20 (e : Evidence) :
    review check_cde4d7109e23_20 e = outcome check_cde4d7109e23_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_cde4d7109e23_20.context = .yes ∧ e.party check_cde4d7109e23_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cde4d7109e23_20.action = .yes ∧ qualification check_cde4d7109e23_20 e = .yes :=
  review_iff check_cde4d7109e23_20 e
example : tests check_cde4d7109e23_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《天津市实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016835a14e09080a
原文节选
第二十八条（节选）　种子生产应当执行国家、行业、地方和企业有关标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cde4d7109e23_28 : Rule :=
  ⟨"种子生产", "本分句依上下文确定的适用主体", "", "执行国家、行业、地方和企业有关标准", .duty⟩
theorem rule_cde4d7109e23_28 (e : Evidence) :
    review check_cde4d7109e23_28 e = outcome check_cde4d7109e23_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_cde4d7109e23_28.context = .yes ∧ e.party check_cde4d7109e23_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cde4d7109e23_28.action = .yes ∧ qualification check_cde4d7109e23_28 e = .yes :=
  review_iff check_cde4d7109e23_28 e
example : tests check_cde4d7109e23_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc2a9e0c7a
原文节选
第二十条（节选）　对于依法举行的集会、游行、示威，公安机关应当派出人民警察维持交通秩序和社会秩序，保障集会、游行、示威的顺利进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_630fae7820ff_20 : Rule :=
  ⟨"对于依法举行的集会、游行、示威", "公安机关", "", "派出人民警察维持交通秩序和社会秩序，保障集会、游行、示威的顺利进行", .duty⟩
theorem rule_630fae7820ff_20 (e : Evidence) :
    review check_630fae7820ff_20 e = outcome check_630fae7820ff_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_630fae7820ff_20.context = .yes ∧ e.party check_630fae7820ff_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_630fae7820ff_20.action = .yes ∧ qualification check_630fae7820ff_20 e = .yes :=
  review_iff check_630fae7820ff_20 e
example : tests check_630fae7820ff_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc2a9e0c7a
原文节选
第二十一条（节选）　为了保障集会、游行、示威的顺利进行，公安机关根据需要，可以对部分公共道路及区域实行临时交通管制。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_630fae7820ff_21 : Rule :=
  ⟨"为了保障集会、游行、示威的顺利进行，公安机关根据需要，", "本分句依上下文确定的适用主体", "", "对部分公共道路及区域实行临时交通管制", .choice⟩
theorem rule_630fae7820ff_21 (e : Evidence) :
    review check_630fae7820ff_21 e = outcome check_630fae7820ff_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_630fae7820ff_21.context = .yes ∧ e.party check_630fae7820ff_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_630fae7820ff_21.action = .yes ∧ qualification check_630fae7820ff_21 e = .yes :=
  review_iff check_630fae7820ff_21 e
example : tests check_630fae7820ff_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《天津市审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc2e241af8
原文节选
第四条（节选）　审计机关和审计人员进行审计监督，应当客观公正、实事求是、廉洁奉公、保守秘密，依法审计、文明审计。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6a4c89ac941f_4 : Rule :=
  ⟨"审计机关和审计人员进行审计监督，", "本分句依上下文确定的适用主体", "", "客观公正、实事求是、廉洁奉公、保守秘密，依法审计、文明审计", .duty⟩
theorem rule_6a4c89ac941f_4 (e : Evidence) :
    review check_6a4c89ac941f_4 e = outcome check_6a4c89ac941f_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a4c89ac941f_4.context = .yes ∧ e.party check_6a4c89ac941f_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a4c89ac941f_4.action = .yes ∧ qualification check_6a4c89ac941f_4 e = .yes :=
  review_iff check_6a4c89ac941f_4 e
example : tests check_6a4c89ac941f_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市家庭医生签约服务若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585a095061538
原文节选
第五条（节选）　政府举办的基层医疗卫生机构中的社区卫生服务中心（站）、乡镇卫生院、村卫生室应当开展家庭医生签约服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6fb6a990c229_5 : Rule :=
  ⟨"政府举办的基层医疗卫生机构中的社区卫生服务中心（站）、乡镇卫生院、村卫生室", "本分句依上下文确定的适用主体", "", "开展家庭医生签约服务", .duty⟩
theorem rule_6fb6a990c229_5 (e : Evidence) :
    review check_6fb6a990c229_5 e = outcome check_6fb6a990c229_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_6fb6a990c229_5.context = .yes ∧ e.party check_6fb6a990c229_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6fb6a990c229_5.action = .yes ∧ qualification check_6fb6a990c229_5 e = .yes :=
  review_iff check_6fb6a990c229_5 e
example : tests check_6fb6a990c229_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189b036c3a87c12
原文节选
第四十六条（节选）　公安机关、人民检察院、人民法院作出责令接受家庭教育指导决定的，可以会同教育部门、妇女联合会和其他有关单位对未成年人的父母或者其他监护人组织开展家庭教育指导，督促其履行家庭教育责任并进行跟踪回访。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c3fd5a83cc88_46 : Rule :=
  ⟨"公安机关、人民检察院、人民法院作出责令接受家庭教育指导决定的，", "本分句依上下文确定的适用主体", "", "会同教育部门、妇女联合会和其他有关单位对未成年人的父母或者其他监护人组织开展家庭教育指导，督促其履行家庭教育责任并进行跟踪回访", .choice⟩
theorem rule_c3fd5a83cc88_46 (e : Evidence) :
    review check_c3fd5a83cc88_46 e = outcome check_c3fd5a83cc88_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_c3fd5a83cc88_46.context = .yes ∧ e.party check_c3fd5a83cc88_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c3fd5a83cc88_46.action = .yes ∧ qualification check_c3fd5a83cc88_46 e = .yes :=
  review_iff check_c3fd5a83cc88_46 e
example : tests check_c3fd5a83cc88_46 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《天津市少数民族权益保障规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78e4f1688
原文节选
第二十六条（节选）　民族乡、民族村和少数民族公民较集中的区域的人民政府，应当重视发展医疗卫生事业，发展少数民族传统医药科学，帮助培养少数民族医务人员。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ff8bfe264e50_26 : Rule :=
  ⟨"民族乡、民族村和少数民族公民较集中的区域的人民政府，", "本分句依上下文确定的适用主体", "", "重视发展医疗卫生事业，发展少数民族传统医药科学，帮助培养少数民族医务人员", .duty⟩
theorem rule_ff8bfe264e50_26 (e : Evidence) :
    review check_ff8bfe264e50_26 e = outcome check_ff8bfe264e50_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff8bfe264e50_26.context = .yes ∧ e.party check_ff8bfe264e50_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff8bfe264e50_26.action = .yes ∧ qualification check_ff8bfe264e50_26 e = .yes :=
  review_iff check_ff8bfe264e50_26 e
example : tests check_ff8bfe264e50_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市市场主体登记管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6c10eaea0429
原文节选
第六条（节选）　市场监督管理部门能够通过市信息资源统一共享交换平台获取的市场主体登记相关信息，不得要求申请人重复提供。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7ca75783b055_6 : Rule :=
  ⟨"市场监督管理部门能够通过市信息资源统一共享交换平台获取的市场主体登记相关信息，", "本分句依上下文确定的适用主体", "", "要求申请人重复提供", .ban⟩
theorem rule_7ca75783b055_6 (e : Evidence) :
    review check_7ca75783b055_6 e = outcome check_7ca75783b055_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_7ca75783b055_6.context = .yes ∧ e.party check_7ca75783b055_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7ca75783b055_6.action = .yes ∧ qualification check_7ca75783b055_6 e = .yes :=
  review_iff check_7ca75783b055_6 e
example : tests check_7ca75783b055_6 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文节选
第六十一条（节选）　农业农村部门应当指导建立农药包装废弃物回收体系，合理布设农药、化肥包装废弃物集中回收站点。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d33e5e249ba3_61 : Rule :=
  ⟨"农业农村部门", "农业农村部门", "", "指导建立农药包装废弃物回收体系，合理布设农药、化肥包装废弃物集中回收站点", .duty⟩
theorem rule_d33e5e249ba3_61 (e : Evidence) :
    review check_d33e5e249ba3_61 e = outcome check_d33e5e249ba3_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_d33e5e249ba3_61.context = .yes ∧ e.party check_d33e5e249ba3_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d33e5e249ba3_61.action = .yes ∧ qualification check_d33e5e249ba3_61 e = .yes :=
  review_iff check_d33e5e249ba3_61 e
example : tests check_d33e5e249ba3_61 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第十四条（节选）　本市基层平安建设应当整合综合治理、应急管理、社会保障、社会救助、市容环境等网格资源，建立健全信息收集、问题发现、任务分办、协同处置、结果反馈工作机制，依托网格开展防控违法犯罪、排查社会治安隐患等平安建设工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_28bde0b0a6f8_14 : Rule :=
  ⟨"本市基层平安建设", "本市基层平安建设", "", "整合综合治理、应急管理、社会保障、社会救助、市容环境等网格资源，建立健全信息收集、问题发现、任务分办、协同处置、结果反馈工作机制，依托网格开展防控违法犯罪、排查社会治安隐患等平安建设工作", .duty⟩
theorem rule_28bde0b0a6f8_14 (e : Evidence) :
    review check_28bde0b0a6f8_14 e = outcome check_28bde0b0a6f8_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_28bde0b0a6f8_14.context = .yes ∧ e.party check_28bde0b0a6f8_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_28bde0b0a6f8_14.action = .yes ∧ qualification check_28bde0b0a6f8_14 e = .yes :=
  review_iff check_28bde0b0a6f8_14 e
example : tests check_28bde0b0a6f8_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第四十二条（节选）　卫生健康部门应当会同教育、公安、民政、司法行政等部门强化社会心理服务和危机干预，加强心理健康知识宣传、指导、咨询服务，完善社会心理服务网络，推动社会心理服务和教育进学校、进社区、进单位、进家庭等，防范化解因心理问题引发的个人极端行为风险。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_28bde0b0a6f8_42 : Rule :=
  ⟨"卫生健康部门", "卫生健康部门", "", "会同教育、公安、民政、司法行政等部门强化社会心理服务和危机干预，加强心理健康知识宣传、指导、咨询服务，完善社会心理服务网络，推动社会心理服务和教育进学校、进社区、进单位、进家庭等，防范化解因心理问题引发的个人极端行为风险", .duty⟩
theorem rule_28bde0b0a6f8_42 (e : Evidence) :
    review check_28bde0b0a6f8_42 e = outcome check_28bde0b0a6f8_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_28bde0b0a6f8_42.context = .yes ∧ e.party check_28bde0b0a6f8_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_28bde0b0a6f8_42.action = .yes ∧ qualification check_28bde0b0a6f8_42 e = .yes :=
  review_iff check_28bde0b0a6f8_42 e
example : tests check_28bde0b0a6f8_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第五十八条（节选）　市和区人民政府应当健全防灾减灾救灾工作机制，完善各类应急预案，加强防灾减灾救灾队伍建设，提升抵御自然灾害的综合防范能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_28bde0b0a6f8_58 : Rule :=
  ⟨"市和区人民政府", "市和区人民政府", "", "健全防灾减灾救灾工作机制，完善各类应急预案，加强防灾减灾救灾队伍建设，提升抵御自然灾害的综合防范能力", .duty⟩
theorem rule_28bde0b0a6f8_58 (e : Evidence) :
    review check_28bde0b0a6f8_58 e = outcome check_28bde0b0a6f8_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_28bde0b0a6f8_58.context = .yes ∧ e.party check_28bde0b0a6f8_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_28bde0b0a6f8_58.action = .yes ∧ qualification check_28bde0b0a6f8_58 e = .yes :=
  review_iff check_28bde0b0a6f8_58 e
example : tests check_28bde0b0a6f8_58 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第六十一条（节选）　区人民政府以及市公安、住房城乡建设、城市管理等有关部门应当按照职责分工，推进全域感知、数据融合、立体防控、安全可靠的智慧平安社区网络建设，依法对数据信息进行采集、传输、处理和共享应用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_28bde0b0a6f8_61 : Rule :=
  ⟨"区人民政府以及市公安、住房城乡建设、城市管理等有关部门", "区人民政府以及市公安、住房城乡建设、城市管理等有关部门", "", "按照职责分工，推进全域感知、数据融合、立体防控、安全可靠的智慧平安社区网络建设，依法对数据信息进行采集、传输、处理和共享应用", .duty⟩
theorem rule_28bde0b0a6f8_61 (e : Evidence) :
    review check_28bde0b0a6f8_61 e = outcome check_28bde0b0a6f8_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_28bde0b0a6f8_61.context = .yes ∧ e.party check_28bde0b0a6f8_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_28bde0b0a6f8_61.action = .yes ∧ qualification check_28bde0b0a6f8_61 e = .yes :=
  review_iff check_28bde0b0a6f8_61 e
example : tests check_28bde0b0a6f8_61 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文节选
第二条（节选）　在本市行政区域内的建筑节约能源（以下简称建筑节能）及相关监督管理活动，应当遵守本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_733c1a1fa6bb_2 : Rule :=
  ⟨"在本市行政区域内的建筑节约能源（以下简称建筑节能）及相关监督管理活动，", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_733c1a1fa6bb_2 (e : Evidence) :
    review check_733c1a1fa6bb_2 e = outcome check_733c1a1fa6bb_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_733c1a1fa6bb_2.context = .yes ∧ e.party check_733c1a1fa6bb_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_733c1a1fa6bb_2.action = .yes ∧ qualification check_733c1a1fa6bb_2 e = .yes :=
  review_iff check_733c1a1fa6bb_2 e
example : tests check_733c1a1fa6bb_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文节选
第四十一条（节选）　公共建筑的所有权人和使用权人、居住建筑的供热单位还应当加强建筑用能系统的能耗监测，采取措施降低使用能耗。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_733c1a1fa6bb_41 : Rule :=
  ⟨"公共建筑的所有权人和使用权人、居住建筑的供热单位还", "本分句依上下文确定的适用主体", "", "加强建筑用能系统的能耗监测，采取措施降低使用能耗", .duty⟩
theorem rule_733c1a1fa6bb_41 (e : Evidence) :
    review check_733c1a1fa6bb_41 e = outcome check_733c1a1fa6bb_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_733c1a1fa6bb_41.context = .yes ∧ e.party check_733c1a1fa6bb_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_733c1a1fa6bb_41.action = .yes ∧ qualification check_733c1a1fa6bb_41 e = .yes :=
  review_iff check_733c1a1fa6bb_41 e
example : tests check_733c1a1fa6bb_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
原文节选
第十八条（节选）　施工单位项目负责人应当在每日施工作业前组织施工安全隐患排查，做好排查记录，及时消除安全隐患。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a0e88c5e36be_18 : Rule :=
  ⟨"施工单位项目负责人", "施工单位项目负责人", "", "在每日施工作业前组织施工安全隐患排查，做好排查记录，及时消除安全隐患", .duty⟩
theorem rule_a0e88c5e36be_18 (e : Evidence) :
    review check_a0e88c5e36be_18 e = outcome check_a0e88c5e36be_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0e88c5e36be_18.context = .yes ∧ e.party check_a0e88c5e36be_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0e88c5e36be_18.action = .yes ∧ qualification check_a0e88c5e36be_18 e = .yes :=
  review_iff check_a0e88c5e36be_18 e
example : tests check_a0e88c5e36be_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f1fae9cb07ac
原文节选
第七条（节选）　机关、团体、企业事业组织和乡镇人民政府、街道办事处，应当根据市和区人民政府的安排和要求，办理本单位、本行政区域的征兵工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_944667664713_7 : Rule :=
  ⟨"机关、团体、企业事业组织和乡镇人民政府、街道办事处，", "本分句依上下文确定的适用主体", "", "根据市和区人民政府的安排和要求，办理本单位、本行政区域的征兵工作", .duty⟩
theorem rule_944667664713_7 (e : Evidence) :
    review check_944667664713_7 e = outcome check_944667664713_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_944667664713_7.context = .yes ∧ e.party check_944667664713_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_944667664713_7.action = .yes ∧ qualification check_944667664713_7 e = .yes :=
  review_iff check_944667664713_7 e
example : tests check_944667664713_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f1fae9cb07ac
原文节选
第十五条（节选）　预定征集的应征公民所在的机关、团体、企业事业组织应当督促其按时应征，并提供便利。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_944667664713_15 : Rule :=
  ⟨"预定征集的应征公民所在的机关、团体、企业事业组织", "预定征集的应征公民所在的机关、团体、企业事业组织", "", "督促其按时应征，并提供便利", .duty⟩
theorem rule_944667664713_15 (e : Evidence) :
    review check_944667664713_15 e = outcome check_944667664713_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_944667664713_15.context = .yes ∧ e.party check_944667664713_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_944667664713_15.action = .yes ∧ qualification check_944667664713_15 e = .yes :=
  review_iff check_944667664713_15 e
example : tests check_944667664713_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
