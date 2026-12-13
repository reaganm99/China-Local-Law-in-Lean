import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《云南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a7fe979f9
原文节选
第二条（节选）　在本省行政区域内从事产品生产、销售活动，应当遵守本条例。
适用语境与履行义务
-/
def check_a038fca6cae9_2 : Rule :=
  ⟨"在本省行政区域内从事产品生产、销售活动", "在本省行政区域内从事产品生产、销售活动", "", "遵守本条例", .duty⟩
theorem rule_a038fca6cae9_2 (e : Evidence) :
    review check_a038fca6cae9_2 e = outcome check_a038fca6cae9_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_a038fca6cae9_2.context = .yes ∧ e.party check_a038fca6cae9_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a038fca6cae9_2.action = .yes ∧ qualification check_a038fca6cae9_2 e = .yes :=
  review_iff check_a038fca6cae9_2 e
example : tests check_a038fca6cae9_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01846c4ac27920bb
原文节选
第十三条（节选）　省人大常委会接到省人大代表或者人民群众反映拟任免人员问题的材料，或者省人大常委会组成人员认为对拟任免人员的有关问题需要进一步了解，经省人大常委会主任会议决定，有关部门应当对问题进行调查，作出书面报告。
适用语境与履行义务
-/
def check_07c036b9f43e_13 : Rule :=
  ⟨"省人大常委会接到省人大代表或者人民群众反映拟任免人员问题的材料，或者省人大常委会组成人员认为对拟任免人员的有关问题需要进一步了解，经省人大常委会主任会议决定", "有关部门", "", "对问题进行调查，作出书面报告", .duty⟩
theorem rule_07c036b9f43e_13 (e : Evidence) :
    review check_07c036b9f43e_13 e = outcome check_07c036b9f43e_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_07c036b9f43e_13.context = .yes ∧ e.party check_07c036b9f43e_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_07c036b9f43e_13.action = .yes ∧ qualification check_07c036b9f43e_13 e = .yes :=
  review_iff check_07c036b9f43e_13 e
example : tests check_07c036b9f43e_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文节选
第三条（节选）　优化营商环境应当坚持市场化、法治化、国际化原则，全面落实国家关于加快建设全国统一大市场的部署安排，以市场主体需求为导向，持续深化简政放权、放管结合、优化服务改革，强化政务服务信息化建设和数据共享，打造“云南效率”“云南服务”“云南诚信”营商环境品牌，为各类市场主体投资兴业营造稳定、公平、透明、可预期的良好环境。
适用语境与履行义务
-/
def check_dbcf27b4b922_3 : Rule :=
  ⟨"优化营商环境", "优化营商环境", "", "坚持市场化、法治化、国际化原则，全面落实国家关于加快建设全国统一大市场的部署安排，以市场主体需求为导向，持续深化简政放权、放管结合、优化服务改革，强化政务服务信息化建设和数据共享，打造“云南效率”“云南服务”“云南诚信”营商环境品牌，为各类市场主体投资兴业营造稳定、公平、透明、可预期的良好环境", .duty⟩
theorem rule_dbcf27b4b922_3 (e : Evidence) :
    review check_dbcf27b4b922_3 e = outcome check_dbcf27b4b922_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_dbcf27b4b922_3.context = .yes ∧ e.party check_dbcf27b4b922_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dbcf27b4b922_3.action = .yes ∧ qualification check_dbcf27b4b922_3 e = .yes :=
  review_iff check_dbcf27b4b922_3 e
example : tests check_dbcf27b4b922_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162d442a33155
原文节选
第三十四条（节选）　科技成果转化收益应当公示。
适用语境与履行义务
-/
def check_063ba18f75c9_34 : Rule :=
  ⟨"科技成果转化收益", "科技成果转化收益", "", "公示", .duty⟩
theorem rule_063ba18f75c9_34 (e : Evidence) :
    review check_063ba18f75c9_34 e = outcome check_063ba18f75c9_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_063ba18f75c9_34.context = .yes ∧ e.party check_063ba18f75c9_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_063ba18f75c9_34.action = .yes ∧ qualification check_063ba18f75c9_34 e = .yes :=
  review_iff check_063ba18f75c9_34 e
example : tests check_063ba18f75c9_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fb5e57cb32bcf
原文节选
第四条（节选）　发展公共图书馆事业应当坚持中国共产党的领导，坚持社会主义先进文化前进方向，坚持以人民为中心，坚持以社会主义核心价值观为引领，传承发展中华优秀传统文化，继承革命文化，发展新时代中国特色社会主义文化，满足人民群众精神文化需求。
适用语境与履行义务
-/
def check_3da02191aee0_4 : Rule :=
  ⟨"发展公共图书馆事业", "发展公共图书馆事业", "", "坚持中国共产党的领导，坚持社会主义先进文化前进方向，坚持以人民为中心，坚持以社会主义核心价值观为引领，传承发展中华优秀传统文化，继承革命文化，发展新时代中国特色社会主义文化，满足人民群众精神文化需求", .duty⟩
theorem rule_3da02191aee0_4 (e : Evidence) :
    review check_3da02191aee0_4 e = outcome check_3da02191aee0_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_3da02191aee0_4.context = .yes ∧ e.party check_3da02191aee0_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3da02191aee0_4.action = .yes ∧ qualification check_3da02191aee0_4 e = .yes :=
  review_iff check_3da02191aee0_4 e
example : tests check_3da02191aee0_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018262b080c941fc
原文节选
第三十五条（节选）　国门文化建设应当坚持国家公共文化服务体系建设标准，突出云南特色，推动边境地区公共文化服务高质量发展，搭建文化交流平台，创建文化睦邻示范区，展示中华优秀传统文化，加强与周边国家文化交流合作，促进民心相通。
适用语境与履行义务
-/
def check_e2cb45fe740c_35 : Rule :=
  ⟨"国门文化建设", "国门文化建设", "", "坚持国家公共文化服务体系建设标准，突出云南特色，推动边境地区公共文化服务高质量发展，搭建文化交流平台，创建文化睦邻示范区，展示中华优秀传统文化，加强与周边国家文化交流合作，促进民心相通", .duty⟩
theorem rule_e2cb45fe740c_35 (e : Evidence) :
    review check_e2cb45fe740c_35 e = outcome check_e2cb45fe740c_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2cb45fe740c_35.context = .yes ∧ e.party check_e2cb45fe740c_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2cb45fe740c_35.action = .yes ∧ qualification check_e2cb45fe740c_35 e = .yes :=
  review_iff check_e2cb45fe740c_35 e
example : tests check_e2cb45fe740c_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省公路路政条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556248cfa049e
原文节选
第二十八条（节选）　公路路政管理机构应当配合维持现场秩序，共同做好保通服务。
适用语境与履行义务
-/
def check_cf49fd4f3a54_28 : Rule :=
  ⟨"公路路政管理机构", "公路路政管理机构", "", "配合维持现场秩序，共同做好保通服务", .duty⟩
theorem rule_cf49fd4f3a54_28 (e : Evidence) :
    review check_cf49fd4f3a54_28 e = outcome check_cf49fd4f3a54_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf49fd4f3a54_28.context = .yes ∧ e.party check_cf49fd4f3a54_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf49fd4f3a54_28.action = .yes ∧ qualification check_cf49fd4f3a54_28 e = .yes :=
  review_iff check_cf49fd4f3a54_28 e
example : tests check_cf49fd4f3a54_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9addd1897
原文节选
第二十二条（节选）　农机监理机构应当将调解书分别送交当事人和有关人员。
适用语境与履行义务
-/
def check_20cb3e65ad13_22 : Rule :=
  ⟨"农机监理机构", "农机监理机构", "", "将调解书分别送交当事人和有关人员", .duty⟩
theorem rule_20cb3e65ad13_22 (e : Evidence) :
    review check_20cb3e65ad13_22 e = outcome check_20cb3e65ad13_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_20cb3e65ad13_22.context = .yes ∧ e.party check_20cb3e65ad13_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_20cb3e65ad13_22.action = .yes ∧ qualification check_20cb3e65ad13_22 e = .yes :=
  review_iff check_20cb3e65ad13_22 e
example : tests check_20cb3e65ad13_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省出版管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847a9cb06be
原文节选
第六条（节选）　对在出版活动中做出显著成绩或者监督、检举、揭发违反本条例的行为有功的单位和个人，县级以上人民政府或者负责新闻出版工作的行政部门应当给予表彰和奖励。
适用语境与履行义务
-/
def check_2599469c35d0_6 : Rule :=
  ⟨"对在出版活动中做出显著成绩或者监督、检举、揭发违反本条例的行为有功的单位和个人", "县级以上人民政府或者负责新闻出版工作的行政部门", "", "给予表彰和奖励", .duty⟩
theorem rule_2599469c35d0_6 (e : Evidence) :
    review check_2599469c35d0_6 e = outcome check_2599469c35d0_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_2599469c35d0_6.context = .yes ∧ e.party check_2599469c35d0_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2599469c35d0_6.action = .yes ∧ qualification check_2599469c35d0_6 e = .yes :=
  review_iff check_2599469c35d0_6 e
example : tests check_2599469c35d0_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省出版管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847a9cb06be
原文节选
第二十九条（节选）　国家重要图书、文献、资料和境外出版物、内部发行的出版物、古旧书，由省新闻出版行政部门确定的发行单位经营，其他单位和个人不得经营。
适用语境与禁止行为
-/
def check_2599469c35d0_29 : Rule :=
  ⟨"国家重要图书、文献、资料和境外出版物、内部发行的出版物、古旧书，由省新闻出版行政部门确定的发行单位经营", "其他单位和个人", "", "经营", .ban⟩
theorem rule_2599469c35d0_29 (e : Evidence) :
    review check_2599469c35d0_29 e = outcome check_2599469c35d0_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_2599469c35d0_29.context = .yes ∧ e.party check_2599469c35d0_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2599469c35d0_29.action = .yes ∧ qualification check_2599469c35d0_29 e = .yes :=
  review_iff check_2599469c35d0_29 e
example : tests check_2599469c35d0_29 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第十八条（节选）　少数民族聚居的地方，每一聚居的少数民族都应当有县乡两级人大代表。
适用语境与履行义务
-/
def check_dbd3652ddcc7_18 : Rule :=
  ⟨"少数民族聚居的地方", "每一聚居的少数民族都", "", "有县乡两级人大代表", .duty⟩
theorem rule_dbd3652ddcc7_18 (e : Evidence) :
    review check_dbd3652ddcc7_18 e = outcome check_dbd3652ddcc7_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_dbd3652ddcc7_18.context = .yes ∧ e.party check_dbd3652ddcc7_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dbd3652ddcc7_18.action = .yes ∧ qualification check_dbd3652ddcc7_18 e = .yes :=
  review_iff check_dbd3652ddcc7_18 e
example : tests check_dbd3652ddcc7_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efebeb2fbc
原文节选
第九条（节选）　交通运输、文化、工商、新闻出版和妇联、残联、共青团等相关部门和组织应当按照各自职责做好发展学前教育的相关工作。
适用语境与履行义务
-/
def check_f8a63c1ff232_9 : Rule :=
  ⟨"交通运输、文化、工商、新闻出版和妇联、残联、共青团等相关部门和组织", "交通运输、文化、工商、新闻出版和妇联、残联、共青团等相关部门和组织", "", "按照各自职责做好发展学前教育的相关工作", .duty⟩
theorem rule_f8a63c1ff232_9 (e : Evidence) :
    review check_f8a63c1ff232_9 e = outcome check_f8a63c1ff232_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_f8a63c1ff232_9.context = .yes ∧ e.party check_f8a63c1ff232_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f8a63c1ff232_9.action = .yes ∧ qualification check_f8a63c1ff232_9 e = .yes :=
  review_iff check_f8a63c1ff232_9 e
example : tests check_f8a63c1ff232_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文节选
第三条（节选）　安全生产工作应当以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险。
适用语境与履行义务
-/
def check_2f23ad7f1a9c_3 : Rule :=
  ⟨"安全生产工作", "安全生产工作", "", "以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险", .duty⟩
theorem rule_2f23ad7f1a9c_3 (e : Evidence) :
    review check_2f23ad7f1a9c_3 e = outcome check_2f23ad7f1a9c_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f23ad7f1a9c_3.context = .yes ∧ e.party check_2f23ad7f1a9c_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f23ad7f1a9c_3.action = .yes ∧ qualification check_2f23ad7f1a9c_3 e = .yes :=
  review_iff check_2f23ad7f1a9c_3 e
example : tests check_2f23ad7f1a9c_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文节选
第三条（节选）　代表应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚定不移走中国特色社会主义政治发展道路，依照宪法和法律赋予本级人民代表大会的各项职权，遵循民主集中制原则，参加行使国家权力。
适用语境与履行义务
-/
def check_45c62a798ac7_3 : Rule :=
  ⟨"代表", "代表", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚定不移走中国特色社会主义政治发展道路，依照宪法和法律赋予本级人民代表大会的各项职权，遵循民主集中制原则，参加行使国家权力", .duty⟩
theorem rule_45c62a798ac7_3 (e : Evidence) :
    review check_45c62a798ac7_3 e = outcome check_45c62a798ac7_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_45c62a798ac7_3.context = .yes ∧ e.party check_45c62a798ac7_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45c62a798ac7_3.action = .yes ∧ qualification check_45c62a798ac7_3 e = .yes :=
  review_iff check_45c62a798ac7_3 e
example : tests check_45c62a798ac7_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019897eb1ea00522
原文节选
第四十条（节选）　宗教事务、新闻出版、文化和旅游等部门应当按照职责审核宗教出版物。
适用语境与履行义务
-/
def check_476f89d34f92_40 : Rule :=
  ⟨"宗教事务、新闻出版、文化和旅游等部门", "宗教事务、新闻出版、文化和旅游等部门", "", "按照职责审核宗教出版物", .duty⟩
theorem rule_476f89d34f92_40 (e : Evidence) :
    review check_476f89d34f92_40 e = outcome check_476f89d34f92_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_476f89d34f92_40.context = .yes ∧ e.party check_476f89d34f92_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_476f89d34f92_40.action = .yes ∧ qualification check_476f89d34f92_40 e = .yes :=
  review_iff check_476f89d34f92_40 e
example : tests check_476f89d34f92_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b2d285094159
原文节选
第七条（节选）　居民委员会每届任期5年，其成员可以连选连任。
适用语境与选择办理
-/
def check_ec663dc1983d_7 : Rule :=
  ⟨"居民委员会每届任期5年", "其成员", "", "连选连任", .choice⟩
theorem rule_ec663dc1983d_7 (e : Evidence) :
    review check_ec663dc1983d_7 e = outcome check_ec663dc1983d_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_ec663dc1983d_7.context = .yes ∧ e.party check_ec663dc1983d_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ec663dc1983d_7.action = .yes ∧ qualification check_ec663dc1983d_7 e = .yes :=
  review_iff check_ec663dc1983d_7 e
example : tests check_ec663dc1983d_7 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501891eab954d230a
原文节选
第十三条（节选）　企业、事业单位、社会组织违反职工代表大会制度和其他民主管理制度，工会有权要求纠正，保障职工依法行使民主管理的权利。
适用语境与行使权利
-/
def check_422f3b11db0d_13 : Rule :=
  ⟨"企业、事业单位、社会组织违反职工代表大会制度和其他民主管理制度", "工会", "", "要求纠正，保障职工依法行使民主管理的权利", .right⟩
theorem rule_422f3b11db0d_13 (e : Evidence) :
    review check_422f3b11db0d_13 e = outcome check_422f3b11db0d_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_422f3b11db0d_13.context = .yes ∧ e.party check_422f3b11db0d_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_422f3b11db0d_13.action = .yes ∧ qualification check_422f3b11db0d_13 e = .yes :=
  review_iff check_422f3b11db0d_13 e
example : tests check_422f3b11db0d_13 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《云南省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262cd31143366
原文节选
第六条（节选）　共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会、青年联合会、学生联合会、少年先锋队等人民团体和有关社会组织，应当协助人民政府及其有关部门、人民检察院、人民法院做好未成年人保护工作。
适用语境与履行义务
-/
def check_56303d26da9f_6 : Rule :=
  ⟨"共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会、青年联合会、学生联合会、少年先锋队等人民团体和有关社会组织", "共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会、青年联合会、学生联合会、少年先锋队等人民团体和有关社会组织", "", "协助人民政府及其有关部门、人民检察院、人民法院做好未成年人保护工作", .duty⟩
theorem rule_56303d26da9f_6 (e : Evidence) :
    review check_56303d26da9f_6 e = outcome check_56303d26da9f_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_56303d26da9f_6.context = .yes ∧ e.party check_56303d26da9f_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56303d26da9f_6.action = .yes ∧ qualification check_56303d26da9f_6 e = .yes :=
  review_iff check_56303d26da9f_6 e
example : tests check_56303d26da9f_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262cd31143366
原文节选
第二十条（节选）　学校、幼儿园应当建立预防、报告、处置性侵害或者性骚扰未成年人的工作制度。
适用语境与履行义务
-/
def check_56303d26da9f_20 : Rule :=
  ⟨"学校、幼儿园", "学校、幼儿园", "", "建立预防、报告、处置性侵害或者性骚扰未成年人的工作制度", .duty⟩
theorem rule_56303d26da9f_20 (e : Evidence) :
    review check_56303d26da9f_20 e = outcome check_56303d26da9f_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_56303d26da9f_20.context = .yes ∧ e.party check_56303d26da9f_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56303d26da9f_20.action = .yes ∧ qualification check_56303d26da9f_20 e = .yes :=
  review_iff check_56303d26da9f_20 e
example : tests check_56303d26da9f_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1a335183129
原文节选
第十一条（节选）　村民委员会成员可以兼任下属委员会成员。
适用语境与选择办理
-/
def check_338b9f9fd12f_11 : Rule :=
  ⟨"村民委员会成员", "村民委员会成员", "", "兼任下属委员会成员", .choice⟩
theorem rule_338b9f9fd12f_11 (e : Evidence) :
    review check_338b9f9fd12f_11 e = outcome check_338b9f9fd12f_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_338b9f9fd12f_11.context = .yes ∧ e.party check_338b9f9fd12f_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_338b9f9fd12f_11.action = .yes ∧ qualification check_338b9f9fd12f_11 e = .yes :=
  review_iff check_338b9f9fd12f_11 e
example : tests check_338b9f9fd12f_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1a335183129
原文节选
第十四条（节选）　村务监督委员会成员有权列席村民委员会。
适用语境与行使权利
-/
def check_338b9f9fd12f_14 : Rule :=
  ⟨"村务监督委员会成员", "村务监督委员会成员", "", "列席村民委员会", .right⟩
theorem rule_338b9f9fd12f_14 (e : Evidence) :
    review check_338b9f9fd12f_14 e = outcome check_338b9f9fd12f_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_338b9f9fd12f_14.context = .yes ∧ e.party check_338b9f9fd12f_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_338b9f9fd12f_14.action = .yes ∧ qualification check_338b9f9fd12f_14 e = .yes :=
  review_iff check_338b9f9fd12f_14 e
example : tests check_338b9f9fd12f_14 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《云南省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848105a0721
原文节选
第二十条（节选）　有关行政管理部门在建设工程造价管理工作中，不得违反国家和省的规定擅自收取费用。
适用语境与禁止行为
-/
def check_1822cd00a144_20 : Rule :=
  ⟨"有关行政管理部门在建设工程造价管理工作中", "有关行政管理部门在建设工程造价管理工作中", "", "违反国家和省的规定擅自收取费用", .ban⟩
theorem rule_1822cd00a144_20 (e : Evidence) :
    review check_1822cd00a144_20 e = outcome check_1822cd00a144_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_1822cd00a144_20.context = .yes ∧ e.party check_1822cd00a144_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1822cd00a144_20.action = .yes ∧ qualification check_1822cd00a144_20 e = .yes :=
  review_iff check_1822cd00a144_20 e
example : tests check_1822cd00a144_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《云南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844562b03c5
原文节选
第八条（节选）　被征集服现役的公民及其家属应当受到人民政府的优待和社会的尊重。
适用语境与履行义务
-/
def check_4cf538d97d2c_8 : Rule :=
  ⟨"被征集服现役的公民及其家属", "被征集服现役的公民及其家属", "", "受到人民政府的优待和社会的尊重", .duty⟩
theorem rule_4cf538d97d2c_8 (e : Evidence) :
    review check_4cf538d97d2c_8 e = outcome check_4cf538d97d2c_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_4cf538d97d2c_8.context = .yes ∧ e.party check_4cf538d97d2c_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4cf538d97d2c_8.action = .yes ∧ qualification check_4cf538d97d2c_8 e = .yes :=
  review_iff check_4cf538d97d2c_8 e
example : tests check_4cf538d97d2c_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省昭通大山包黑颈鹤国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1345649ec786f
原文节选
第十六条（节选）　农村集镇应当建设生产、生活污水和垃圾处理设施，推进沼气池、节能灶和以煤代柴、以电代柴等农村替代能源建设。
适用语境与履行义务
-/
def check_073a43434952_16 : Rule :=
  ⟨"农村集镇", "农村集镇", "", "建设生产、生活污水和垃圾处理设施，推进沼气池、节能灶和以煤代柴、以电代柴等农村替代能源建设", .duty⟩
theorem rule_073a43434952_16 (e : Evidence) :
    review check_073a43434952_16 e = outcome check_073a43434952_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_073a43434952_16.context = .yes ∧ e.party check_073a43434952_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_073a43434952_16.action = .yes ∧ qualification check_073a43434952_16 e = .yes :=
  review_iff check_073a43434952_16 e
example : tests check_073a43434952_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文节选
第三十一条（节选）　拖拉机、轮式专用机械、建筑施工车辆、载质量1000千克以上的货车、低速载货汽车及法律法规规定的其他车辆不得在城市禁行区道路和禁行时间内行驶。
适用语境与禁止行为
-/
def check_9374027db797_31 : Rule :=
  ⟨"拖拉机、轮式专用机械、建筑施工车辆、载质量1000千克以上的货车、低速载货汽车及法律法规规定的其他车辆", "拖拉机、轮式专用机械、建筑施工车辆、载质量1000千克以上的货车、低速载货汽车及法律法规规定的其他车辆", "", "在城市禁行区道路和禁行时间内行驶", .ban⟩
theorem rule_9374027db797_31 (e : Evidence) :
    review check_9374027db797_31 e = outcome check_9374027db797_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_9374027db797_31.context = .yes ∧ e.party check_9374027db797_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9374027db797_31.action = .yes ∧ qualification check_9374027db797_31 e = .yes :=
  review_iff check_9374027db797_31 e
example : tests check_9374027db797_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《云南省机构编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dccdfe1b95
原文节选
第二十五条（节选）　事业单位有本条例第十七条第（二）、（三）、（六）项情形之一的，应当对其职能进行调整。
适用语境与履行义务
-/
def check_9e3bf129cc3b_25 : Rule :=
  ⟨"事业单位有本条例第十七条第（二）、（三）、（六）项情形之一的", "事业单位有本条例第十七条第（二）、（三）、（六）项情形之一的", "", "对其职能进行调整", .duty⟩
theorem rule_9e3bf129cc3b_25 (e : Evidence) :
    review check_9e3bf129cc3b_25 e = outcome check_9e3bf129cc3b_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e3bf129cc3b_25.context = .yes ∧ e.party check_9e3bf129cc3b_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e3bf129cc3b_25.action = .yes ∧ qualification check_9e3bf129cc3b_25 e = .yes :=
  review_iff check_9e3bf129cc3b_25 e
example : tests check_9e3bf129cc3b_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第三十六条（节选）　杞麓湖流域内应当优化农业产业结构，改善农业生产方式，通海县人民政府制定农作物种植品种正负面清单，推广种植生态保育型和环境友好型作物，转变农业生产方式，推进高标准农田建设。
适用语境与履行义务
-/
def check_3987c82b6028_36 : Rule :=
  ⟨"杞麓湖流域内", "杞麓湖流域内", "", "优化农业产业结构，改善农业生产方式，通海县人民政府制定农作物种植品种正负面清单，推广种植生态保育型和环境友好型作物，转变农业生产方式，推进高标准农田建设", .duty⟩
theorem rule_3987c82b6028_36 (e : Evidence) :
    review check_3987c82b6028_36 e = outcome check_3987c82b6028_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_3987c82b6028_36.context = .yes ∧ e.party check_3987c82b6028_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3987c82b6028_36.action = .yes ∧ qualification check_3987c82b6028_36 e = .yes :=
  review_iff check_3987c82b6028_36 e
example : tests check_3987c82b6028_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省林地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c610a506df
原文节选
第三十四条（节选）　林地权利人的合法权益受法律保护，任何单位和个人不得侵害。
适用语境与禁止行为
-/
def check_728fa0ad8392_34 : Rule :=
  ⟨"林地权利人的合法权益受法律保护", "任何单位和个人", "", "侵害", .ban⟩
theorem rule_728fa0ad8392_34 (e : Evidence) :
    review check_728fa0ad8392_34 e = outcome check_728fa0ad8392_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_728fa0ad8392_34.context = .yes ∧ e.party check_728fa0ad8392_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_728fa0ad8392_34.action = .yes ∧ qualification check_728fa0ad8392_34 e = .yes :=
  review_iff check_728fa0ad8392_34 e
example : tests check_728fa0ad8392_34 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第五条（节选）　档案工作应当坚持围绕中心、服务大局，加强云南建设我国民族团结进步示范区、生态文明建设排头兵、面向南亚东南亚辐射中心，以及国家和省重大发展战略、重大决策、重点建设项目、重大活动等有关档案的收集、整理、保护和利用，充分发挥存史资政育人作用。
适用语境与履行义务
-/
def check_771023c484ae_5 : Rule :=
  ⟨"档案工作", "档案工作", "", "坚持围绕中心、服务大局，加强云南建设我国民族团结进步示范区、生态文明建设排头兵、面向南亚东南亚辐射中心，以及国家和省重大发展战略、重大决策、重点建设项目、重大活动等有关档案的收集、整理、保护和利用，充分发挥存史资政育人作用", .duty⟩
theorem rule_771023c484ae_5 (e : Evidence) :
    review check_771023c484ae_5 e = outcome check_771023c484ae_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_771023c484ae_5.context = .yes ∧ e.party check_771023c484ae_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_771023c484ae_5.action = .yes ∧ qualification check_771023c484ae_5 e = .yes :=
  review_iff check_771023c484ae_5 e
example : tests check_771023c484ae_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288efaca4547
原文节选
第十一条（节选）　遗体火化后，火化场应当出具火化证明。
适用语境与履行义务
-/
def check_4491ad461c80_11 : Rule :=
  ⟨"遗体火化后", "火化场", "", "出具火化证明", .duty⟩
theorem rule_4491ad461c80_11 (e : Evidence) :
    review check_4491ad461c80_11 e = outcome check_4491ad461c80_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_4491ad461c80_11.context = .yes ∧ e.party check_4491ad461c80_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4491ad461c80_11.action = .yes ∧ qualification check_4491ad461c80_11 e = .yes :=
  review_iff check_4491ad461c80_11 e
example : tests check_4491ad461c80_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019292fdd2193491
原文节选
第九条（节选）　气象台（站）的探测场地、仪器、设施、标志和气象通信的电路、信道受法律保护，任何单位和个人不得擅自移动、侵占或者毁损。
适用语境与禁止行为
-/
def check_c062fce615cc_9 : Rule :=
  ⟨"气象台（站）的探测场地、仪器、设施、标志和气象通信的电路、信道受法律保护", "任何单位和个人", "", "擅自移动、侵占或者毁损", .ban⟩
theorem rule_c062fce615cc_9 (e : Evidence) :
    review check_c062fce615cc_9 e = outcome check_c062fce615cc_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_c062fce615cc_9.context = .yes ∧ e.party check_c062fce615cc_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c062fce615cc_9.action = .yes ∧ qualification check_c062fce615cc_9 e = .yes :=
  review_iff check_c062fce615cc_9 e
example : tests check_c062fce615cc_9 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《云南省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019292f403f12c67
原文节选
第二条（节选）　在本省行政区域内从事水文站网规划与建设，水文监测与预报，水资源动态监测，水文、水资源调查评价，水文监测资料汇交、保管与使用，水文设施与水文监测环境的保护等活动，应当遵守本条例。
适用语境与履行义务
-/
def check_233b9ca539c8_2 : Rule :=
  ⟨"在本省行政区域内从事水文站网规划与建设，水文监测与预报，水资源动态监测，水文、水资源调查评价，水文监测资料汇交、保管与使用，水文设施与水文监测环境的保护等活动", "在本省行政区域内从事水文站网规划与建设，水文监测与预报，水资源动态监测，水文、水资源调查评价，水文监测资料汇交、保管与使用，水文设施与水文监测环境的保护等活动", "", "遵守本条例", .duty⟩
theorem rule_233b9ca539c8_2 (e : Evidence) :
    review check_233b9ca539c8_2 e = outcome check_233b9ca539c8_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_233b9ca539c8_2.context = .yes ∧ e.party check_233b9ca539c8_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_233b9ca539c8_2.action = .yes ∧ qualification check_233b9ca539c8_2 e = .yes :=
  review_iff check_233b9ca539c8_2 e
example : tests check_233b9ca539c8_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836ee857672
原文节选
第六条（节选）　工会、共青团、妇联应当协助开展流动人口服务管理工作。
适用语境与履行义务
-/
def check_9b5ad3b45515_6 : Rule :=
  ⟨"工会、共青团、妇联", "工会、共青团、妇联", "", "协助开展流动人口服务管理工作", .duty⟩
theorem rule_9b5ad3b45515_6 (e : Evidence) :
    review check_9b5ad3b45515_6 e = outcome check_9b5ad3b45515_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b5ad3b45515_6.context = .yes ∧ e.party check_9b5ad3b45515_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b5ad3b45515_6.action = .yes ∧ qualification check_9b5ad3b45515_6 e = .yes :=
  review_iff check_9b5ad3b45515_6 e
example : tests check_9b5ad3b45515_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836ee857672
原文节选
第十一条（节选）　流动人口居住满半年，符合有合法稳定就业、合法稳定住所、连续就读条件之一的，可以按照国家和我省的规定在居住地申领《云南省居住证》。
适用语境与选择办理
-/
def check_9b5ad3b45515_11 : Rule :=
  ⟨"流动人口居住满半年，符合有合法稳定就业、合法稳定住所、连续就读条件之一的", "流动人口居住满半年，符合有合法稳定就业、合法稳定住所、连续就读条件之一的", "", "按照国家和我省的规定在居住地申领《云南省居住证》", .choice⟩
theorem rule_9b5ad3b45515_11 (e : Evidence) :
    review check_9b5ad3b45515_11 e = outcome check_9b5ad3b45515_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b5ad3b45515_11.context = .yes ∧ e.party check_9b5ad3b45515_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b5ad3b45515_11.action = .yes ∧ qualification check_9b5ad3b45515_11 e = .yes :=
  review_iff check_9b5ad3b45515_11 e
example : tests check_9b5ad3b45515_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文节选
第十五条（节选）　经营者提供的商品或者服务存在质量问题，消费者按约定在修理、更换、退货以及为解决纠纷过程中支付的合理费用，经营者应当向消费者赔偿损失。
适用语境与履行义务
-/
def check_213c6e873c81_15 : Rule :=
  ⟨"经营者提供的商品或者服务存在质量问题，消费者按约定在修理、更换、退货以及为解决纠纷过程中支付的合理费用", "经营者", "", "向消费者赔偿损失", .duty⟩
theorem rule_213c6e873c81_15 (e : Evidence) :
    review check_213c6e873c81_15 e = outcome check_213c6e873c81_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_213c6e873c81_15.context = .yes ∧ e.party check_213c6e873c81_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_213c6e873c81_15.action = .yes ∧ qualification check_213c6e873c81_15 e = .yes :=
  review_iff check_213c6e873c81_15 e
example : tests check_213c6e873c81_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省清洁生产促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5c1e814c1
原文节选
第十六条（节选）　从事生产和服务活动的单位应当将清洁生产纳入单位发展规划和日常管理，制定清洁生产实施计划，明确清洁生产目标，增加投入，调整产品结构，加强管理，减少资源消耗，减少或者避免污染物的产生和排放，持续开展清洁生产。
适用语境与履行义务
-/
def check_a63e96a1814e_16 : Rule :=
  ⟨"从事生产和服务活动的单位", "从事生产和服务活动的单位", "", "将清洁生产纳入单位发展规划和日常管理，制定清洁生产实施计划，明确清洁生产目标，增加投入，调整产品结构，加强管理，减少资源消耗，减少或者避免污染物的产生和排放，持续开展清洁生产", .duty⟩
theorem rule_a63e96a1814e_16 (e : Evidence) :
    review check_a63e96a1814e_16 e = outcome check_a63e96a1814e_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_a63e96a1814e_16.context = .yes ∧ e.party check_a63e96a1814e_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a63e96a1814e_16.action = .yes ∧ qualification check_a63e96a1814e_16 e = .yes :=
  review_iff check_a63e96a1814e_16 e
example : tests check_a63e96a1814e_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第二十六条（节选）　绿色发展区应当控制开发利用强度、调整开发利用方式、实现流域保护和开发利用协调发展，以提升生态涵养功能、促进富民就业为重点，建设生态特色城镇和美丽乡村，构建绿色高质量发展的生产生活方式。
适用语境与履行义务
-/
def check_d6c95ee6fdca_26 : Rule :=
  ⟨"绿色发展区", "绿色发展区", "", "控制开发利用强度、调整开发利用方式、实现流域保护和开发利用协调发展，以提升生态涵养功能、促进富民就业为重点，建设生态特色城镇和美丽乡村，构建绿色高质量发展的生产生活方式", .duty⟩
theorem rule_d6c95ee6fdca_26 (e : Evidence) :
    review check_d6c95ee6fdca_26 e = outcome check_d6c95ee6fdca_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_d6c95ee6fdca_26.context = .yes ∧ e.party check_d6c95ee6fdca_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d6c95ee6fdca_26.action = .yes ∧ qualification check_d6c95ee6fdca_26 e = .yes :=
  review_iff check_d6c95ee6fdca_26 e
example : tests check_d6c95ee6fdca_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省珍贵树种保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d95506e9
原文节选
第六条（节选）　经批准采伐珍贵树种的单位和个人，必须按照限定的树种、数量、时间、地点和方式进行采伐。
适用语境与履行义务
-/
def check_6f346e22ed29_6 : Rule :=
  ⟨"经批准采伐珍贵树种的单位和个人", "经批准采伐珍贵树种的单位和个人", "", "按照限定的树种、数量、时间、地点和方式进行采伐", .duty⟩
theorem rule_6f346e22ed29_6 (e : Evidence) :
    review check_6f346e22ed29_6 e = outcome check_6f346e22ed29_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_6f346e22ed29_6.context = .yes ∧ e.party check_6f346e22ed29_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6f346e22ed29_6.action = .yes ∧ qualification check_6f346e22ed29_6 e = .yes :=
  review_iff check_6f346e22ed29_6 e
example : tests check_6f346e22ed29_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db06b319e7
原文节选
第三十五条（节选）　凡在本省行政区域内从事地质勘查工作的单位和个人，必须按国家有关规定向省人民政府地质矿产行政主管部门办理汇交项目登记和汇交各类地质资料。
适用语境与履行义务
-/
def check_6f9021159113_35 : Rule :=
  ⟨"凡在本省行政区域内从事地质勘查工作的单位和个人", "凡在本省行政区域内从事地质勘查工作的单位和个人", "", "按国家有关规定向省人民政府地质矿产行政主管部门办理汇交项目登记和汇交各类地质资料", .duty⟩
theorem rule_6f9021159113_35 (e : Evidence) :
    review check_6f9021159113_35 e = outcome check_6f9021159113_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_6f9021159113_35.context = .yes ∧ e.party check_6f9021159113_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6f9021159113_35.action = .yes ∧ qualification check_6f9021159113_35 e = .yes :=
  review_iff check_6f9021159113_35 e
example : tests check_6f9021159113_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e9dfe7e18
原文节选
第十五条（节选）　少数民族自治地方可以从当地实际出发，确定职业教育的层次、结构和模式，发展有当地特色的职业教育。
适用语境与选择办理
-/
def check_89cfef37425b_15 : Rule :=
  ⟨"少数民族自治地方", "少数民族自治地方", "", "从当地实际出发，确定职业教育的层次、结构和模式，发展有当地特色的职业教育", .choice⟩
theorem rule_89cfef37425b_15 (e : Evidence) :
    review check_89cfef37425b_15 e = outcome check_89cfef37425b_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_89cfef37425b_15.context = .yes ∧ e.party check_89cfef37425b_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89cfef37425b_15.action = .yes ∧ qualification check_89cfef37425b_15 e = .yes :=
  review_iff check_89cfef37425b_15 e
example : tests check_89cfef37425b_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c80e8208ee
原文节选
第十条（节选）　职工代表中，一线职工的代表不得低于代表总数的60％。
适用语境与禁止行为
-/
def check_70e25de10976_10 : Rule :=
  ⟨"职工代表中", "一线职工的代表", "", "低于代表总数的60％", .ban⟩
theorem rule_70e25de10976_10 (e : Evidence) :
    review check_70e25de10976_10 e = outcome check_70e25de10976_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_70e25de10976_10.context = .yes ∧ e.party check_70e25de10976_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_70e25de10976_10.action = .yes ∧ qualification check_70e25de10976_10 e = .yes :=
  review_iff check_70e25de10976_10 e
example : tests check_70e25de10976_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《云南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441524038b
原文节选
第十条（节选）　本条例生效前已经使用国家明令淘汰的高能耗设备的，应当限期更新改造。
适用语境与履行义务
-/
def check_cd5dce7ffe4d_10 : Rule :=
  ⟨"本条例生效前已经使用国家明令淘汰的高能耗设备的", "本条例生效前已经使用国家明令淘汰的高能耗设备的", "", "限期更新改造", .duty⟩
theorem rule_cd5dce7ffe4d_10 (e : Evidence) :
    review check_cd5dce7ffe4d_10 e = outcome check_cd5dce7ffe4d_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd5dce7ffe4d_10.context = .yes ∧ e.party check_cd5dce7ffe4d_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd5dce7ffe4d_10.action = .yes ∧ qualification check_cd5dce7ffe4d_10 e = .yes :=
  review_iff check_cd5dce7ffe4d_10 e
example : tests check_cd5dce7ffe4d_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第二十五条（节选）　经省人民政府批准，外国籍机动车和驾驶人可以临时进入云南省境内参加有组织的旅游以及其他政府间的交往活动。
适用语境与选择办理
-/
def check_3448b42a8954_25 : Rule :=
  ⟨"经省人民政府批准", "外国籍机动车和驾驶人", "", "临时进入云南省境内参加有组织的旅游以及其他政府间的交往活动", .choice⟩
theorem rule_3448b42a8954_25 (e : Evidence) :
    review check_3448b42a8954_25 e = outcome check_3448b42a8954_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_3448b42a8954_25.context = .yes ∧ e.party check_3448b42a8954_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3448b42a8954_25.action = .yes ∧ qualification check_3448b42a8954_25 e = .yes :=
  review_iff check_3448b42a8954_25 e
example : tests check_3448b42a8954_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第四十五条（节选）　在未划分非机动车道和人行道的道路上，非机动车和行人应当在道路两侧四分之一路面通行。
适用语境与履行义务
-/
def check_3448b42a8954_45 : Rule :=
  ⟨"在未划分非机动车道和人行道的道路上", "非机动车和行人", "", "在道路两侧四分之一路面通行", .duty⟩
theorem rule_3448b42a8954_45 (e : Evidence) :
    review check_3448b42a8954_45 e = outcome check_3448b42a8954_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_3448b42a8954_45.context = .yes ∧ e.party check_3448b42a8954_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3448b42a8954_45.action = .yes ∧ qualification check_3448b42a8954_45 e = .yes :=
  review_iff check_3448b42a8954_45 e
example : tests check_3448b42a8954_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文节选
第十五条（节选）　旅游业经营者不得组织游客乘坐未经客运企业调派的客车。
适用语境与禁止行为
-/
def check_6110da471c08_15 : Rule :=
  ⟨"旅游业经营者", "旅游业经营者", "", "组织游客乘坐未经客运企业调派的客车", .ban⟩
theorem rule_6110da471c08_15 (e : Evidence) :
    review check_6110da471c08_15 e = outcome check_6110da471c08_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_6110da471c08_15.context = .yes ∧ e.party check_6110da471c08_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6110da471c08_15.action = .yes ∧ qualification check_6110da471c08_15 e = .yes :=
  review_iff check_6110da471c08_15 e
example : tests check_6110da471c08_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文节选
第二十八条（节选）　未成年人的父母或者其他监护人发现未成年人有严重不良行为的，应当及时制止，消除或者减轻违法后果，并采取措施严加管教。
适用语境与履行义务
-/
def check_ad2cf94bfbcd_28 : Rule :=
  ⟨"未成年人的父母或者其他监护人发现未成年人有严重不良行为的", "未成年人的父母或者其他监护人发现未成年人有严重不良行为的", "", "及时制止，消除或者减轻违法后果，并采取措施严加管教", .duty⟩
theorem rule_ad2cf94bfbcd_28 (e : Evidence) :
    review check_ad2cf94bfbcd_28 e = outcome check_ad2cf94bfbcd_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad2cf94bfbcd_28.context = .yes ∧ e.party check_ad2cf94bfbcd_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad2cf94bfbcd_28.action = .yes ∧ qualification check_ad2cf94bfbcd_28 e = .yes :=
  review_iff check_ad2cf94bfbcd_28 e
example : tests check_ad2cf94bfbcd_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文节选
第三十八条（节选）　社会调查和心理测评的报告可以作为办理案件和教育未成年人的参考，并有针对性地开展涉罪未成年人的帮教工作。
适用语境与选择办理
-/
def check_ad2cf94bfbcd_38 : Rule :=
  ⟨"社会调查和心理测评的报告", "社会调查和心理测评的报告", "", "作为办理案件和教育未成年人的参考，并有针对性地开展涉罪未成年人的帮教工作", .choice⟩
theorem rule_ad2cf94bfbcd_38 (e : Evidence) :
    review check_ad2cf94bfbcd_38 e = outcome check_ad2cf94bfbcd_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad2cf94bfbcd_38.context = .yes ∧ e.party check_ad2cf94bfbcd_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad2cf94bfbcd_38.action = .yes ∧ qualification check_ad2cf94bfbcd_38 e = .yes :=
  review_iff check_ad2cf94bfbcd_38 e
example : tests check_ad2cf94bfbcd_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a777d26e6a
原文节选
第三十八条（节选）　风景名胜区门票收入和风景名胜资源有偿使用费应当按照国务院财政、价格、建设主管部门的规定，优先保障用于风景名胜区的规划、资源保护、管理以及对风景名胜区内财产的所有权人、使用权人造成损失的补偿。
适用语境与履行义务
-/
def check_4527826d65d0_38 : Rule :=
  ⟨"风景名胜区门票收入和风景名胜资源有偿使用费", "风景名胜区门票收入和风景名胜资源有偿使用费", "", "按照国务院财政、价格、建设主管部门的规定，优先保障用于风景名胜区的规划、资源保护、管理以及对风景名胜区内财产的所有权人、使用权人造成损失的补偿", .duty⟩
theorem rule_4527826d65d0_38 (e : Evidence) :
    review check_4527826d65d0_38 e = outcome check_4527826d65d0_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_4527826d65d0_38.context = .yes ∧ e.party check_4527826d65d0_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4527826d65d0_38.action = .yes ∧ qualification check_4527826d65d0_38 e = .yes :=
  review_iff check_4527826d65d0_38 e
example : tests check_4527826d65d0_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
