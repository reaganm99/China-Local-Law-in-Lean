import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第二十条（节选）　政府举办的二级以上中医医疗机构应当设置老年病科。
明示主体的整句履行义务
-/
def check_fe8bfe3d2452_20 : Rule :=
  ⟨"政府举办的二级以上中医医疗机构", "政府举办的二级以上中医医疗机构", "", "设置老年病科", .duty⟩
theorem rule_fe8bfe3d2452_20 (e : Evidence) :
    review check_fe8bfe3d2452_20 e = outcome check_fe8bfe3d2452_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe8bfe3d2452_20.context = .yes ∧ e.party check_fe8bfe3d2452_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe8bfe3d2452_20.action = .yes ∧ qualification check_fe8bfe3d2452_20 e = .yes :=
  review_iff check_fe8bfe3d2452_20 e
example : tests check_fe8bfe3d2452_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第三十六条（节选）　市和区人民政府应当发展中西医结合教育，培养高层次的中西医结合人才。
明示主体的整句履行义务
-/
def check_fe8bfe3d2452_36 : Rule :=
  ⟨"市和区人民政府", "市和区人民政府", "", "发展中西医结合教育，培养高层次的中西医结合人才", .duty⟩
theorem rule_fe8bfe3d2452_36 (e : Evidence) :
    review check_fe8bfe3d2452_36 e = outcome check_fe8bfe3d2452_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe8bfe3d2452_36.context = .yes ∧ e.party check_fe8bfe3d2452_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe8bfe3d2452_36.action = .yes ∧ qualification check_fe8bfe3d2452_36 e = .yes :=
  review_iff check_fe8bfe3d2452_36 e
example : tests check_fe8bfe3d2452_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78a741684
原文节选
第二十六条（节选）　医疗机构应当将有关器官获取、器官移植等信息及时报告市红十字会。
明示主体的整句履行义务
-/
def check_d49b3a6daff5_26 : Rule :=
  ⟨"医疗机构", "医疗机构", "", "将有关器官获取、器官移植等信息及时报告市红十字会", .duty⟩
theorem rule_d49b3a6daff5_26 (e : Evidence) :
    review check_d49b3a6daff5_26 e = outcome check_d49b3a6daff5_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_d49b3a6daff5_26.context = .yes ∧ e.party check_d49b3a6daff5_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d49b3a6daff5_26.action = .yes ∧ qualification check_d49b3a6daff5_26 e = .yes :=
  review_iff check_d49b3a6daff5_26 e
example : tests check_d49b3a6daff5_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第十六条（节选）　市教育、科技、工业和信息化、公安、财政、人力资源和社会保障、农业农村、卫生健康、国有资产监督管理等部门应当对符合条件的人才在项目承担、学术交流、团队建设等方面给予支持。
明示主体的整句履行义务
-/
def check_78f151ec4977_16 : Rule :=
  ⟨"市教育、科技、工业和信息化、公安、财政、人力资源和社会保障、农业农村、卫生健康、国有资产监督管理等部门", "市教育、科技、工业和信息化、公安、财政、人力资源和社会保障、农业农村、卫生健康、国有资产监督管理等部门", "", "对符合条件的人才在项目承担、学术交流、团队建设等方面给予支持", .duty⟩
theorem rule_78f151ec4977_16 (e : Evidence) :
    review check_78f151ec4977_16 e = outcome check_78f151ec4977_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_78f151ec4977_16.context = .yes ∧ e.party check_78f151ec4977_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78f151ec4977_16.action = .yes ∧ qualification check_78f151ec4977_16 e = .yes :=
  review_iff check_78f151ec4977_16 e
example : tests check_78f151ec4977_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第十四条（节选）　应急管理部门应当在依法制止、纠正、处罚危害安全的违法行为的过程中，宣传普及防灾减灾、安全生产、消防救援等方面的法律法规和知识，提高全社会安全意识。
明示主体的整句履行义务
-/
def check_11b3d906f18f_14 : Rule :=
  ⟨"应急管理部门", "应急管理部门", "", "在依法制止、纠正、处罚危害安全的违法行为的过程中，宣传普及防灾减灾、安全生产、消防救援等方面的法律法规和知识，提高全社会安全意识", .duty⟩
theorem rule_11b3d906f18f_14 (e : Evidence) :
    review check_11b3d906f18f_14 e = outcome check_11b3d906f18f_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_11b3d906f18f_14.context = .yes ∧ e.party check_11b3d906f18f_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11b3d906f18f_14.action = .yes ∧ qualification check_11b3d906f18f_14 e = .yes :=
  review_iff check_11b3d906f18f_14 e
example : tests check_11b3d906f18f_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第四十条（节选）　体育、卫生健康部门应当推行体医结合的疾病管理与健康服务模式，鼓励在有条件的基层医疗卫生机构中设立科学健身门诊，提供运动处方和科学健身指导服务，发挥全民健身在健康促进、慢性病预防和康复等方面的作用。
明示主体的整句履行义务
-/
def check_ccea61a72eec_40 : Rule :=
  ⟨"体育、卫生健康部门", "体育、卫生健康部门", "", "推行体医结合的疾病管理与健康服务模式，鼓励在有条件的基层医疗卫生机构中设立科学健身门诊，提供运动处方和科学健身指导服务，发挥全民健身在健康促进、慢性病预防和康复等方面的作用", .duty⟩
theorem rule_ccea61a72eec_40 (e : Evidence) :
    review check_ccea61a72eec_40 e = outcome check_ccea61a72eec_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_ccea61a72eec_40.context = .yes ∧ e.party check_ccea61a72eec_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ccea61a72eec_40.action = .yes ∧ qualification check_ccea61a72eec_40 e = .yes :=
  review_iff check_ccea61a72eec_40 e
example : tests check_ccea61a72eec_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市医疗纠纷处置条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c419a604fe
原文节选
第十一条（节选）　参加医疗责任保险的医疗机构应当与医疗责任保险承保公司签订保险合同。
明示主体的整句履行义务
-/
def check_d66391822e46_11 : Rule :=
  ⟨"参加医疗责任保险的医疗机构", "参加医疗责任保险的医疗机构", "", "与医疗责任保险承保公司签订保险合同", .duty⟩
theorem rule_d66391822e46_11 (e : Evidence) :
    review check_d66391822e46_11 e = outcome check_d66391822e46_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_d66391822e46_11.context = .yes ∧ e.party check_d66391822e46_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d66391822e46_11.action = .yes ∧ qualification check_d66391822e46_11 e = .yes :=
  review_iff check_d66391822e46_11 e
example : tests check_d66391822e46_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8
原文节选
第十九条（节选）　市医疗保障行政部门应当会同市财政等有关部门，按照规定适时提出基本医疗保险基金支付医疗费用的起付标准、最高支付限额和支付比例的具体方案和调整方案，报市人民政府批准后执行。
明示主体的整句履行义务
-/
def check_83ad3ddb4c04_19 : Rule :=
  ⟨"市医疗保障行政部门", "市医疗保障行政部门", "", "会同市财政等有关部门，按照规定适时提出基本医疗保险基金支付医疗费用的起付标准、最高支付限额和支付比例的具体方案和调整方案，报市人民政府批准后执行", .duty⟩
theorem rule_83ad3ddb4c04_19 (e : Evidence) :
    review check_83ad3ddb4c04_19 e = outcome check_83ad3ddb4c04_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_83ad3ddb4c04_19.context = .yes ∧ e.party check_83ad3ddb4c04_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_83ad3ddb4c04_19.action = .yes ∧ qualification check_83ad3ddb4c04_19 e = .yes :=
  review_iff check_83ad3ddb4c04_19 e
example : tests check_83ad3ddb4c04_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文节选
第四十二条（节选）　公共建筑所有权人、使用权人和供热单位应当保证用电、用热、用气、用水等分项计量和数据采集传输装置正常运行，并负责维护管理。
明示主体的整句履行义务
-/
def check_733c1a1fa6bb_42 : Rule :=
  ⟨"公共建筑所有权人、使用权人和供热单位", "公共建筑所有权人、使用权人和供热单位", "", "保证用电、用热、用气、用水等分项计量和数据采集传输装置正常运行，并负责维护管理", .duty⟩
theorem rule_733c1a1fa6bb_42 (e : Evidence) :
    review check_733c1a1fa6bb_42 e = outcome check_733c1a1fa6bb_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_733c1a1fa6bb_42.context = .yes ∧ e.party check_733c1a1fa6bb_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_733c1a1fa6bb_42.action = .yes ∧ qualification check_733c1a1fa6bb_42 e = .yes :=
  review_iff check_733c1a1fa6bb_42 e
example : tests check_733c1a1fa6bb_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189aaccee435966
原文节选
第二十条（节选）　公安、民政、人力资源和社会保障等部门应当针对流动人口、务工人员、失业人员、老年人、特殊困难人员等的需求和特点，开展法治宣传教育，提高其依法维护合法权益的能力。
明示主体的整句履行义务
-/
def check_aac27703cae1_20 : Rule :=
  ⟨"公安、民政、人力资源和社会保障等部门", "公安、民政、人力资源和社会保障等部门", "", "针对流动人口、务工人员、失业人员、老年人、特殊困难人员等的需求和特点，开展法治宣传教育，提高其依法维护合法权益的能力", .duty⟩
theorem rule_aac27703cae1_20 (e : Evidence) :
    review check_aac27703cae1_20 e = outcome check_aac27703cae1_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_aac27703cae1_20.context = .yes ∧ e.party check_aac27703cae1_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aac27703cae1_20.action = .yes ∧ qualification check_aac27703cae1_20 e = .yes :=
  review_iff check_aac27703cae1_20 e
example : tests check_aac27703cae1_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369
原文节选
第六条（节选）　市和区人民政府及其有关部门应当制定并落实对国家综合性消防救援队伍人员在教育、医疗、住房、就业安置、抚恤以及子女教育、配偶就业安置等方面的优待保障政策。
明示主体的整句履行义务
-/
def check_cc42897975d9_6 : Rule :=
  ⟨"市和区人民政府及其有关部门", "市和区人民政府及其有关部门", "", "制定并落实对国家综合性消防救援队伍人员在教育、医疗、住房、就业安置、抚恤以及子女教育、配偶就业安置等方面的优待保障政策", .duty⟩
theorem rule_cc42897975d9_6 (e : Evidence) :
    review check_cc42897975d9_6 e = outcome check_cc42897975d9_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc42897975d9_6.context = .yes ∧ e.party check_cc42897975d9_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc42897975d9_6.action = .yes ∧ qualification check_cc42897975d9_6 e = .yes :=
  review_iff check_cc42897975d9_6 e
example : tests check_cc42897975d9_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369
原文节选
第二十四条（节选）　生产、使用的单位和个人必须落实预防火灾的措施，确保人员和财产安全。
明示主体的整句履行义务
-/
def check_cc42897975d9_24 : Rule :=
  ⟨"生产、使用的单位和个人", "生产、使用的单位和个人", "", "落实预防火灾的措施，确保人员和财产安全", .duty⟩
theorem rule_cc42897975d9_24 (e : Evidence) :
    review check_cc42897975d9_24 e = outcome check_cc42897975d9_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc42897975d9_24.context = .yes ∧ e.party check_cc42897975d9_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc42897975d9_24.action = .yes ∧ qualification check_cc42897975d9_24 e = .yes :=
  review_iff check_cc42897975d9_24 e
example : tests check_cc42897975d9_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第十一条（节选）　承担矛盾纠纷化解职能的单位应当派员进驻社会治安综合治理中心，履行矛盾纠纷化解职责。
明示主体的整句履行义务
-/
def check_2aa8d306f41a_11 : Rule :=
  ⟨"承担矛盾纠纷化解职能的单位", "承担矛盾纠纷化解职能的单位", "", "派员进驻社会治安综合治理中心，履行矛盾纠纷化解职责", .duty⟩
theorem rule_2aa8d306f41a_11 (e : Evidence) :
    review check_2aa8d306f41a_11 e = outcome check_2aa8d306f41a_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_2aa8d306f41a_11.context = .yes ∧ e.party check_2aa8d306f41a_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2aa8d306f41a_11.action = .yes ∧ qualification check_2aa8d306f41a_11 e = .yes :=
  review_iff check_2aa8d306f41a_11 e
example : tests check_2aa8d306f41a_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第三十四条（节选）　市和区人民政府及其有关部门应当发挥物流企业、即时配送企业、运输经营单位等社会力量在应急运输保障中的积极作用。
明示主体的整句履行义务
-/
def check_17aebc376d83_34 : Rule :=
  ⟨"市和区人民政府及其有关部门", "市和区人民政府及其有关部门", "", "发挥物流企业、即时配送企业、运输经营单位等社会力量在应急运输保障中的积极作用", .duty⟩
theorem rule_17aebc376d83_34 (e : Evidence) :
    review check_17aebc376d83_34 e = outcome check_17aebc376d83_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_17aebc376d83_34.context = .yes ∧ e.party check_17aebc376d83_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_17aebc376d83_34.action = .yes ∧ qualification check_17aebc376d83_34 e = .yes :=
  review_iff check_17aebc376d83_34 e
example : tests check_17aebc376d83_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第五十六条（节选）　履行统一领导职责或者组织处置突发事件的人民政府应当加强应急响应信息的收集与发布，统一收集整理灾情和有关单位及受灾地区抢险救灾工作动态，面向有关单位实现相关信息共享。
明示主体的整句履行义务
-/
def check_17aebc376d83_56 : Rule :=
  ⟨"履行统一领导职责或者组织处置突发事件的人民政府", "履行统一领导职责或者组织处置突发事件的人民政府", "", "加强应急响应信息的收集与发布，统一收集整理灾情和有关单位及受灾地区抢险救灾工作动态，面向有关单位实现相关信息共享", .duty⟩
theorem rule_17aebc376d83_56 (e : Evidence) :
    review check_17aebc376d83_56 e = outcome check_17aebc376d83_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_17aebc376d83_56.context = .yes ∧ e.party check_17aebc376d83_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_17aebc376d83_56.action = .yes ∧ qualification check_17aebc376d83_56 e = .yes :=
  review_iff check_17aebc376d83_56 e
example : tests check_17aebc376d83_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文节选
第五十三条（节选）　公安机关交通管理部门应当通知道路交通事故社会救助基金管理机构将赔偿款交付损害赔偿权利人。
明示主体的整句履行义务
-/
def check_a97898b6f428_53 : Rule :=
  ⟨"公安机关交通管理部门", "公安机关交通管理部门", "", "通知道路交通事故社会救助基金管理机构将赔偿款交付损害赔偿权利人", .duty⟩
theorem rule_a97898b6f428_53 (e : Evidence) :
    review check_a97898b6f428_53 e = outcome check_a97898b6f428_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_a97898b6f428_53.context = .yes ∧ e.party check_a97898b6f428_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a97898b6f428_53.action = .yes ∧ qualification check_a97898b6f428_53 e = .yes :=
  review_iff check_a97898b6f428_53 e
example : tests check_a97898b6f428_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第二十五条（节选）　市人社部门应当会同市财政、市卫生健康等部门，完善院前医疗急救人员薪酬待遇、职称晋升等激励保障机制。
明示主体的整句履行义务
-/
def check_846e66bfed8a_25 : Rule :=
  ⟨"市人社部门", "市人社部门", "", "会同市财政、市卫生健康等部门，完善院前医疗急救人员薪酬待遇、职称晋升等激励保障机制", .duty⟩
theorem rule_846e66bfed8a_25 (e : Evidence) :
    review check_846e66bfed8a_25 e = outcome check_846e66bfed8a_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_846e66bfed8a_25.context = .yes ∧ e.party check_846e66bfed8a_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_846e66bfed8a_25.action = .yes ∧ qualification check_846e66bfed8a_25 e = .yes :=
  review_iff check_846e66bfed8a_25 e
example : tests check_846e66bfed8a_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第三十六条（节选）　市卫生健康主管部门应当制定并完善院前医疗急救服务相关标准和规范，建立院前医疗急救服务质量控制和考核评价制度，对全市院前医疗急救机构实行监督管理。
明示主体的整句履行义务
-/
def check_846e66bfed8a_36 : Rule :=
  ⟨"市卫生健康主管部门", "市卫生健康主管部门", "", "制定并完善院前医疗急救服务相关标准和规范，建立院前医疗急救服务质量控制和考核评价制度，对全市院前医疗急救机构实行监督管理", .duty⟩
theorem rule_846e66bfed8a_36 (e : Evidence) :
    review check_846e66bfed8a_36 e = outcome check_846e66bfed8a_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_846e66bfed8a_36.context = .yes ∧ e.party check_846e66bfed8a_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_846e66bfed8a_36.action = .yes ∧ qualification check_846e66bfed8a_36 e = .yes :=
  review_iff check_846e66bfed8a_36 e
example : tests check_846e66bfed8a_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文节选
第四十九条（节选）　公安机关、人民检察院、人民法院应当结合所办理的未成年人犯罪案件，研究分析未成年人犯罪的形势、特点和规律，提出预防未成年人犯罪的工作建议。
明示主体的整句履行义务
-/
def check_7748fcb17c58_49 : Rule :=
  ⟨"公安机关、人民检察院、人民法院", "公安机关、人民检察院、人民法院", "", "结合所办理的未成年人犯罪案件，研究分析未成年人犯罪的形势、特点和规律，提出预防未成年人犯罪的工作建议", .duty⟩
theorem rule_7748fcb17c58_49 (e : Evidence) :
    review check_7748fcb17c58_49 e = outcome check_7748fcb17c58_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_7748fcb17c58_49.context = .yes ∧ e.party check_7748fcb17c58_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7748fcb17c58_49.action = .yes ∧ qualification check_7748fcb17c58_49 e = .yes :=
  review_iff check_7748fcb17c58_49 e
example : tests check_7748fcb17c58_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第八十一条（节选）　食品安全监督管理、农业农村等部门应当会同公安机关、人民检察院、人民法院建立健全食品安全行政执法与刑事司法相衔接的工作机制，严厉打击食品安全领域违法犯罪。
明示主体的整句履行义务
-/
def check_19272fb95564_81 : Rule :=
  ⟨"食品安全监督管理、农业农村等部门", "食品安全监督管理、农业农村等部门", "", "会同公安机关、人民检察院、人民法院建立健全食品安全行政执法与刑事司法相衔接的工作机制，严厉打击食品安全领域违法犯罪", .duty⟩
theorem rule_19272fb95564_81 (e : Evidence) :
    review check_19272fb95564_81 e = outcome check_19272fb95564_81.mode true ↔ e.sameEvent = true ∧
    e.applies check_19272fb95564_81.context = .yes ∧ e.party check_19272fb95564_81.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_19272fb95564_81.action = .yes ∧ qualification check_19272fb95564_81 e = .yes :=
  review_iff check_19272fb95564_81 e
example : tests check_19272fb95564_81 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
