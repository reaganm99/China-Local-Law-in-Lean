import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《江苏省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d
原文节选
第七十条（节选）　县级以上地方人民政府应当定期组织对中小企业促进工作情况的监督检查，对违反《中华人民共和国中小企业促进法》等法律、法规的行为及时予以纠正，并对直接负责的主管人员和其他直接责任人员依法给予处分。
机构身份与应办事项记录
-/
def check_9d2013bf8d66_70 : Rule :=
  ⟨"县级以上地方人民政府", "定期组织对中小企业促进工作情况的监督检查，对违反《中华人民共和国中小企业促进法》等法律、法规的行为及时予以纠正，并对直接负责的主管人员和其他直接责任人员依法给予处分", .duty⟩
theorem rule_9d2013bf8d66_70 (e : Evidence) :
    review check_9d2013bf8d66_70 e = finding check_9d2013bf8d66_70.role true ↔ e.sameCase = true ∧
    e.identity check_9d2013bf8d66_70.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9d2013bf8d66_70.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9d2013bf8d66_70.office check_9d2013bf8d66_70.remit = .yes :=
  seen_iff check_9d2013bf8d66_70 e
example : tests check_9d2013bf8d66_70 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db83440ff461b
原文节选
第五条（节选）　长三角政务服务“一网通办”事项有关责任部门应当及时向社会公布线上、线下服务渠道以及办事指南，方便企业和个人查询。
机构身份与应办事项记录
-/
def check_1339a8b75b42_5 : Rule :=
  ⟨"长三角政务服务“一网通办”事项有关责任部门", "及时向社会公布线上、线下服务渠道以及办事指南，方便企业和个人查询", .duty⟩
theorem rule_1339a8b75b42_5 (e : Evidence) :
    review check_1339a8b75b42_5 e = finding check_1339a8b75b42_5.role true ↔ e.sameCase = true ∧
    e.identity check_1339a8b75b42_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1339a8b75b42_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1339a8b75b42_5.office check_1339a8b75b42_5.remit = .yes :=
  seen_iff check_1339a8b75b42_5 e
example : tests check_1339a8b75b42_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文节选
第三十条（节选）　农村集体经济组织应当按照章程规定，从当年的净收益中提取一定比例的公积金、公益金后，进行收益分配。
机构身份与应办事项记录
-/
def check_59d375b99fa9_30 : Rule :=
  ⟨"农村集体经济组织", "按照章程规定，从当年的净收益中提取一定比例的公积金、公益金后，进行收益分配", .duty⟩
theorem rule_59d375b99fa9_30 (e : Evidence) :
    review check_59d375b99fa9_30 e = finding check_59d375b99fa9_30.role true ↔ e.sameCase = true ∧
    e.identity check_59d375b99fa9_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_59d375b99fa9_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_59d375b99fa9_30.office check_59d375b99fa9_30.remit = .yes :=
  seen_iff check_59d375b99fa9_30 e
example : tests check_59d375b99fa9_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第十条（节选）　省人民代表大会及其常务委员会负责立法工作的组织协调，发挥在立法工作中的主导作用。
机构身份与职责记录
-/
def check_b6c8d2f959a6_10 : Rule :=
  ⟨"省人民代表大会及其常务委员会", "立法工作的组织协调，发挥在立法工作中的主导作用", .responsible⟩
theorem rule_b6c8d2f959a6_10 (e : Evidence) :
    review check_b6c8d2f959a6_10 e = finding check_b6c8d2f959a6_10.role true ↔ e.sameCase = true ∧
    e.identity check_b6c8d2f959a6_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b6c8d2f959a6_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b6c8d2f959a6_10.office check_b6c8d2f959a6_10.remit = .yes :=
  seen_iff check_b6c8d2f959a6_10 e
example : tests check_b6c8d2f959a6_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省反间谍安全防范工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a40ca2e3ee6
原文节选
第十八条（节选）　国家安全机关可以向有关机关、单位提出对责任人员的处分、处理建议。
机构身份与可选事项记录
-/
def check_563c5e062326_18 : Rule :=
  ⟨"国家安全机关", "向有关机关、单位提出对责任人员的处分、处理建议", .permission⟩
theorem rule_563c5e062326_18 (e : Evidence) :
    review check_563c5e062326_18 e = finding check_563c5e062326_18.role true ↔ e.sameCase = true ∧
    e.identity check_563c5e062326_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_563c5e062326_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_563c5e062326_18.office check_563c5e062326_18.remit = .yes :=
  seen_iff check_563c5e062326_18 e
example : tests check_563c5e062326_18 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edd716782e40
原文节选
第四十一条（节选）　设区的市、县（市、区）人大常委会可以根据本条例制定实施办法。
机构身份与可选事项记录
-/
def check_b945cfbd49e3_41 : Rule :=
  ⟨"设区的市、县（市、区）人大常委会", "根据本条例制定实施办法", .permission⟩
theorem rule_b945cfbd49e3_41 (e : Evidence) :
    review check_b945cfbd49e3_41 e = finding check_b945cfbd49e3_41.role true ↔ e.sameCase = true ∧
    e.identity check_b945cfbd49e3_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b945cfbd49e3_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b945cfbd49e3_41.office check_b945cfbd49e3_41.remit = .yes :=
  seen_iff check_b945cfbd49e3_41 e
example : tests check_b945cfbd49e3_41 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第三十条（节选）　污染防治设施的设计、施工单位不得违反规定，为排污单位设计、建设不符合环境影响评价文件及审批意见要求的排污口、排污通道。
机构身份与禁止事项记录
-/
def check_f5c26ac4078e_30 : Rule :=
  ⟨"污染防治设施的设计、施工单位", "违反规定，为排污单位设计、建设不符合环境影响评价文件及审批意见要求的排污口、排污通道", .prohibition⟩
theorem rule_f5c26ac4078e_30 (e : Evidence) :
    review check_f5c26ac4078e_30 e = finding check_f5c26ac4078e_30.role true ↔ e.sameCase = true ∧
    e.identity check_f5c26ac4078e_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f5c26ac4078e_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f5c26ac4078e_30.office check_f5c26ac4078e_30.remit = .yes :=
  seen_iff check_f5c26ac4078e_30 e
example : tests check_f5c26ac4078e_30 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94
原文节选
第二十五条（节选）　省和设区的市总工会负责同级“五一”劳动奖章、“五一”劳动奖状和工人先锋号的评选、表彰工作。
机构身份与职责记录
-/
def check_7c677d2a6b44_25 : Rule :=
  ⟨"省和设区的市总工会", "同级“五一”劳动奖章、“五一”劳动奖状和工人先锋号的评选、表彰工作", .responsible⟩
theorem rule_7c677d2a6b44_25 (e : Evidence) :
    review check_7c677d2a6b44_25 e = finding check_7c677d2a6b44_25.role true ↔ e.sameCase = true ∧
    e.identity check_7c677d2a6b44_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7c677d2a6b44_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7c677d2a6b44_25.office check_7c677d2a6b44_25.remit = .yes :=
  seen_iff check_7c677d2a6b44_25 e
example : tests check_7c677d2a6b44_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee47ffbc01ac
原文节选
第五条（节选）　省、设区的市、县（市、区）基层群众自治指导监督部门负责指导和监督农村基层群众自治工作。
机构身份与职责记录
-/
def check_390bd60ff713_5 : Rule :=
  ⟨"省、设区的市、县（市、区）基层群众自治指导监督部门", "指导和监督农村基层群众自治工作", .responsible⟩
theorem rule_390bd60ff713_5 (e : Evidence) :
    review check_390bd60ff713_5 e = finding check_390bd60ff713_5.role true ↔ e.sameCase = true ∧
    e.identity check_390bd60ff713_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_390bd60ff713_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_390bd60ff713_5.office check_390bd60ff713_5.remit = .yes :=
  seen_iff check_390bd60ff713_5 e
example : tests check_390bd60ff713_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3cb7c573bb5
原文节选
第二十九条（节选）　幼儿园、中小学、中等职业学校应当关注残疾、学习困难、情绪行为障碍、经历重大变故、遭受侵害以及其他有特殊需求的未成年人，与其父母或者其他监护人共同研究并指导开展家庭教育。
机构身份与应办事项记录
-/
def check_fe8beeab724c_29 : Rule :=
  ⟨"幼儿园、中小学、中等职业学校", "关注残疾、学习困难、情绪行为障碍、经历重大变故、遭受侵害以及其他有特殊需求的未成年人，与其父母或者其他监护人共同研究并指导开展家庭教育", .duty⟩
theorem rule_fe8beeab724c_29 (e : Evidence) :
    review check_fe8beeab724c_29 e = finding check_fe8beeab724c_29.role true ↔ e.sameCase = true ∧
    e.identity check_fe8beeab724c_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fe8beeab724c_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fe8beeab724c_29.office check_fe8beeab724c_29.remit = .yes :=
  seen_iff check_fe8beeab724c_29 e
example : tests check_fe8beeab724c_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf4111d71108
原文节选
第四条（节选）　县级以上地方各级总工会负责组织、指导、协调和实施本行政区域内的工会劳动法律监督。
机构身份与职责记录
-/
def check_9ceba6c05c3d_4 : Rule :=
  ⟨"县级以上地方各级总工会", "组织、指导、协调和实施本行政区域内的工会劳动法律监督", .responsible⟩
theorem rule_9ceba6c05c3d_4 (e : Evidence) :
    review check_9ceba6c05c3d_4 e = finding check_9ceba6c05c3d_4.role true ↔ e.sameCase = true ∧
    e.identity check_9ceba6c05c3d_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9ceba6c05c3d_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9ceba6c05c3d_4.office check_9ceba6c05c3d_4.remit = .yes :=
  seen_iff check_9ceba6c05c3d_4 e
example : tests check_9ceba6c05c3d_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文节选
第四十三条（节选）　工商行政管理部门应当严格对从事建筑市场活动的单位的注册登记工作，查处建筑市场中违反工商行政管理法律、法规的行为。
机构身份与应办事项记录
-/
def check_1c8035c2d78a_43 : Rule :=
  ⟨"工商行政管理部门", "严格对从事建筑市场活动的单位的注册登记工作，查处建筑市场中违反工商行政管理法律、法规的行为", .duty⟩
theorem rule_1c8035c2d78a_43 (e : Evidence) :
    review check_1c8035c2d78a_43 e = finding check_1c8035c2d78a_43.role true ↔ e.sameCase = true ∧
    e.identity check_1c8035c2d78a_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1c8035c2d78a_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1c8035c2d78a_43.office check_1c8035c2d78a_43.remit = .yes :=
  seen_iff check_1c8035c2d78a_43 e
example : tests check_1c8035c2d78a_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省软件产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953b1bcbdc3413
原文节选
第二十条（节选）　县级以上地方人民政府以及工业和信息化、发展改革、科技、财政等部门应当按照全省软件产业发展要求，结合本地区实际，通过规划引导、政策支持等方式，在特色优势软件领域加快重大项目推进，以操作系统为核心，积极打造自主可控的产业链、供应链，构建开放协同的现代软件产业体系，建设具有国际竞争力的软件产业高地，赋能经济社会全面高质量发展。
机构身份与应办事项记录
-/
def check_07f71b14e6f5_20 : Rule :=
  ⟨"县级以上地方人民政府以及工业和信息化、发展改革、科技、财政等部门", "按照全省软件产业发展要求，结合本地区实际，通过规划引导、政策支持等方式，在特色优势软件领域加快重大项目推进，以操作系统为核心，积极打造自主可控的产业链、供应链，构建开放协同的现代软件产业体系，建设具有国际竞争力的软件产业高地，赋能经济社会全面高质量发展", .duty⟩
theorem rule_07f71b14e6f5_20 (e : Evidence) :
    review check_07f71b14e6f5_20 e = finding check_07f71b14e6f5_20.role true ↔ e.sameCase = true ∧
    e.identity check_07f71b14e6f5_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_07f71b14e6f5_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_07f71b14e6f5_20.office check_07f71b14e6f5_20.remit = .yes :=
  seen_iff check_07f71b14e6f5_20 e
example : tests check_07f71b14e6f5_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文节选
第二十二条（节选）　设区的市、县（市、区）人民政府可以从本级非物质文化遗产代表性项目名录中选择项目，向上一级文化主管部门推荐列入上一级非物质文化遗产代表性项目名录。
机构身份与可选事项记录
-/
def check_3790a84de09f_22 : Rule :=
  ⟨"设区的市、县（市、区）人民政府", "从本级非物质文化遗产代表性项目名录中选择项目，向上一级文化主管部门推荐列入上一级非物质文化遗产代表性项目名录", .permission⟩
theorem rule_3790a84de09f_22 (e : Evidence) :
    review check_3790a84de09f_22 e = finding check_3790a84de09f_22.role true ↔ e.sameCase = true ∧
    e.identity check_3790a84de09f_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3790a84de09f_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3790a84de09f_22.office check_3790a84de09f_22.remit = .yes :=
  seen_iff check_3790a84de09f_22 e
example : tests check_3790a84de09f_22 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
