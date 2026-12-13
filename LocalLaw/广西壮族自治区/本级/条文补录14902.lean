import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广西壮族自治区特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074e00033866
原文节选
第二十八条（节选）　各类特种行业协会应当配合公安机关实施行业治安管理，指导和督促相关经营者及其从业人员依法遵守治安管理规定。
明示主体的整句履行义务
-/
def check_a57812cb04a6_28 : Rule :=
  ⟨"各类特种行业协会", "各类特种行业协会", "", "配合公安机关实施行业治安管理，指导和督促相关经营者及其从业人员依法遵守治安管理规定", .duty⟩
theorem rule_a57812cb04a6_28 (e : Evidence) :
    review check_a57812cb04a6_28 e = outcome check_a57812cb04a6_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_a57812cb04a6_28.context = .yes ∧ e.party check_a57812cb04a6_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a57812cb04a6_28.action = .yes ∧ qualification check_a57812cb04a6_28 e = .yes :=
  review_iff check_a57812cb04a6_28 e
example : tests check_a57812cb04a6_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
原文节选
第八条（节选）　任何单位或者个人有权制止危害电信设施安全的行为，并及时向公安机关、电信管理机构和相关部门举报或者告知电信业务经营者。
明示主体的整句行使权利
-/
def check_26eca55bd551_8 : Rule :=
  ⟨"任何单位或者个人", "任何单位或者个人", "", "制止危害电信设施安全的行为，并及时向公安机关、电信管理机构和相关部门举报或者告知电信业务经营者", .right⟩
theorem rule_26eca55bd551_8 (e : Evidence) :
    review check_26eca55bd551_8 e = outcome check_26eca55bd551_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_26eca55bd551_8.context = .yes ∧ e.party check_26eca55bd551_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_26eca55bd551_8.action = .yes ∧ qualification check_26eca55bd551_8 e = .yes :=
  review_iff check_26eca55bd551_8 e
example : tests check_26eca55bd551_8 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《广西壮族自治区电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
原文节选
第九条（节选）　自治区电信管理机构应当依法制定突发事件应急通信保障预案，指导电信业务经营者建立健全突发事件应急通信保障预案。
明示主体的整句履行义务
-/
def check_26eca55bd551_9 : Rule :=
  ⟨"自治区电信管理机构", "自治区电信管理机构", "", "依法制定突发事件应急通信保障预案，指导电信业务经营者建立健全突发事件应急通信保障预案", .duty⟩
theorem rule_26eca55bd551_9 (e : Evidence) :
    review check_26eca55bd551_9 e = outcome check_26eca55bd551_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_26eca55bd551_9.context = .yes ∧ e.party check_26eca55bd551_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_26eca55bd551_9.action = .yes ∧ qualification check_26eca55bd551_9 e = .yes :=
  review_iff check_26eca55bd551_9 e
example : tests check_26eca55bd551_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
原文节选
第十条（节选）　自治区人民政府知识产权主管部门应当会同有关部门建立健全专利导航制度，支持专利导航服务基地和服务支撑机构建设，定期发布专利导航成果，为宏观决策、产业规划、技术研发、招商引资和人才引进等活动提供指引。
明示主体的整句履行义务
-/
def check_ce6ed26cd901_10 : Rule :=
  ⟨"自治区人民政府知识产权主管部门", "自治区人民政府知识产权主管部门", "", "会同有关部门建立健全专利导航制度，支持专利导航服务基地和服务支撑机构建设，定期发布专利导航成果，为宏观决策、产业规划、技术研发、招商引资和人才引进等活动提供指引", .duty⟩
theorem rule_ce6ed26cd901_10 (e : Evidence) :
    review check_ce6ed26cd901_10 e = outcome check_ce6ed26cd901_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce6ed26cd901_10.context = .yes ∧ e.party check_ce6ed26cd901_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce6ed26cd901_10.action = .yes ∧ qualification check_ce6ed26cd901_10 e = .yes :=
  review_iff check_ce6ed26cd901_10 e
example : tests check_ce6ed26cd901_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854d12c1443
原文节选
第五条（节选）　县级以上人民政府应当把社会治安综合治理工作纳入国民经济和社会发展的总体规划和年度计划。
明示主体的整句履行义务
-/
def check_64d571494e35_5 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "把社会治安综合治理工作纳入国民经济和社会发展的总体规划和年度计划", .duty⟩
theorem rule_64d571494e35_5 (e : Evidence) :
    review check_64d571494e35_5 e = outcome check_64d571494e35_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_64d571494e35_5.context = .yes ∧ e.party check_64d571494e35_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64d571494e35_5.action = .yes ∧ qualification check_64d571494e35_5 e = .yes :=
  review_iff check_64d571494e35_5 e
example : tests check_64d571494e35_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854d12c1443
原文节选
第八条（节选）　综治委成员单位应当根据社会治安综合治理的任务、要求和工作范围，各司其职、各负其责，并密切配合、互相协调。
明示主体的整句履行义务
-/
def check_64d571494e35_8 : Rule :=
  ⟨"综治委成员单位", "综治委成员单位", "", "根据社会治安综合治理的任务、要求和工作范围，各司其职、各负其责，并密切配合、互相协调", .duty⟩
theorem rule_64d571494e35_8 (e : Evidence) :
    review check_64d571494e35_8 e = outcome check_64d571494e35_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_64d571494e35_8.context = .yes ∧ e.party check_64d571494e35_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64d571494e35_8.action = .yes ∧ qualification check_64d571494e35_8 e = .yes :=
  review_iff check_64d571494e35_8 e
example : tests check_64d571494e35_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854d12c1443
原文节选
第十一条（节选）　各级人民政府和有关部门应当坚持依法决策、科学决策、民主决策，严格依法办事，防止因决策或者实施具体行政行为不当引发重大治安事件和群体性事件。
明示主体的整句履行义务
-/
def check_64d571494e35_11 : Rule :=
  ⟨"各级人民政府和有关部门", "各级人民政府和有关部门", "", "坚持依法决策、科学决策、民主决策，严格依法办事，防止因决策或者实施具体行政行为不当引发重大治安事件和群体性事件", .duty⟩
theorem rule_64d571494e35_11 (e : Evidence) :
    review check_64d571494e35_11 e = outcome check_64d571494e35_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_64d571494e35_11.context = .yes ∧ e.party check_64d571494e35_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64d571494e35_11.action = .yes ∧ qualification check_64d571494e35_11 e = .yes :=
  review_iff check_64d571494e35_11 e
example : tests check_64d571494e35_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854d12c1443
原文节选
第十二条（节选）　各级人民政府应当对社会治安秩序混乱、治安问题突出的区域进行集中整治和专项治理，迅速恢复社会治安秩序，并落实社会治安的长效管理措施。
明示主体的整句履行义务
-/
def check_64d571494e35_12 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "对社会治安秩序混乱、治安问题突出的区域进行集中整治和专项治理，迅速恢复社会治安秩序，并落实社会治安的长效管理措施", .duty⟩
theorem rule_64d571494e35_12 (e : Evidence) :
    review check_64d571494e35_12 e = outcome check_64d571494e35_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_64d571494e35_12.context = .yes ∧ e.party check_64d571494e35_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64d571494e35_12.action = .yes ∧ qualification check_64d571494e35_12 e = .yes :=
  review_iff check_64d571494e35_12 e
example : tests check_64d571494e35_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854d12c1443
原文节选
第十七条（节选）　乡镇人民政府、街道办事处应当将社会治安综合治理各项措施落实到村屯、社区，建立健全村屯、社区治安群防群治组织，发挥治保委员会、人民调解委员会的作用，减少社会治安不稳定因素。
明示主体的整句履行义务
-/
def check_64d571494e35_17 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "乡镇人民政府、街道办事处", "", "将社会治安综合治理各项措施落实到村屯、社区，建立健全村屯、社区治安群防群治组织，发挥治保委员会、人民调解委员会的作用，减少社会治安不稳定因素", .duty⟩
theorem rule_64d571494e35_17 (e : Evidence) :
    review check_64d571494e35_17 e = outcome check_64d571494e35_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_64d571494e35_17.context = .yes ∧ e.party check_64d571494e35_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64d571494e35_17.action = .yes ∧ qualification check_64d571494e35_17 e = .yes :=
  review_iff check_64d571494e35_17 e
example : tests check_64d571494e35_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854d12c1443
原文节选
第二十一条（节选）　各级人民政府应当加强学校及周边治安综合治理，加强对青少年校外活动场所的管理。
明示主体的整句履行义务
-/
def check_64d571494e35_21 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "加强学校及周边治安综合治理，加强对青少年校外活动场所的管理", .duty⟩
theorem rule_64d571494e35_21 (e : Evidence) :
    review check_64d571494e35_21 e = outcome check_64d571494e35_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_64d571494e35_21.context = .yes ∧ e.party check_64d571494e35_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64d571494e35_21.action = .yes ∧ qualification check_64d571494e35_21 e = .yes :=
  review_iff check_64d571494e35_21 e
example : tests check_64d571494e35_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854d12c1443
原文节选
第二十二条（节选）　边境、沿海各级人民政府及其所属有关部门应当加强边境、海上治安管理，打击各类违法犯罪行为，维护边境、海上治安稳定。
明示主体的整句履行义务
-/
def check_64d571494e35_22 : Rule :=
  ⟨"边境、沿海各级人民政府及其所属有关部门", "边境、沿海各级人民政府及其所属有关部门", "", "加强边境、海上治安管理，打击各类违法犯罪行为，维护边境、海上治安稳定", .duty⟩
theorem rule_64d571494e35_22 (e : Evidence) :
    review check_64d571494e35_22 e = outcome check_64d571494e35_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_64d571494e35_22.context = .yes ∧ e.party check_64d571494e35_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64d571494e35_22.action = .yes ∧ qualification check_64d571494e35_22 e = .yes :=
  review_iff check_64d571494e35_22 e
example : tests check_64d571494e35_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c80776f9c
原文节选
第三十三条（节选）　县级以上人民政府应当开展社会科学普及人才的培养和储备工作，建立社会科学普及人才库，建立专职与兼职相结合的社会科学普及队伍。
明示主体的整句履行义务
-/
def check_9bac753f9712_33 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "开展社会科学普及人才的培养和储备工作，建立社会科学普及人才库，建立专职与兼职相结合的社会科学普及队伍", .duty⟩
theorem rule_9bac753f9712_33 (e : Evidence) :
    review check_9bac753f9712_33 e = outcome check_9bac753f9712_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_9bac753f9712_33.context = .yes ∧ e.party check_9bac753f9712_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9bac753f9712_33.action = .yes ∧ qualification check_9bac753f9712_33 e = .yes :=
  review_iff check_9bac753f9712_33 e
example : tests check_9bac753f9712_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127debd031d89
原文节选
第二条（节选）　本自治区行政区域内所有医疗保健机构和计划生育技术服务机构以及国家机关、社会团体、企业事业单位和公民应当遵守本规定。
明示主体的整句履行义务
-/
def check_ff5086ee6d4a_2 : Rule :=
  ⟨"本自治区行政区域内所有医疗保健机构和计划生育技术服务机构以及国家机关、社会团体、企业事业单位和公民", "本自治区行政区域内所有医疗保健机构和计划生育技术服务机构以及国家机关、社会团体、企业事业单位和公民", "", "遵守本规定", .duty⟩
theorem rule_ff5086ee6d4a_2 (e : Evidence) :
    review check_ff5086ee6d4a_2 e = outcome check_ff5086ee6d4a_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff5086ee6d4a_2.context = .yes ∧ e.party check_ff5086ee6d4a_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff5086ee6d4a_2.action = .yes ∧ qualification check_ff5086ee6d4a_2 e = .yes :=
  review_iff check_ff5086ee6d4a_2 e
example : tests check_ff5086ee6d4a_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127debd031d89
原文节选
第六条（节选）　卫生、人口和计划生育等行政部门应当对医疗保健机构、计划生育技术服务机构进行人类辅助生殖技术服务工作加强监督管理。
明示主体的整句履行义务
-/
def check_ff5086ee6d4a_6 : Rule :=
  ⟨"卫生、人口和计划生育等行政部门", "卫生、人口和计划生育等行政部门", "", "对医疗保健机构、计划生育技术服务机构进行人类辅助生殖技术服务工作加强监督管理", .duty⟩
theorem rule_ff5086ee6d4a_6 (e : Evidence) :
    review check_ff5086ee6d4a_6 e = outcome check_ff5086ee6d4a_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff5086ee6d4a_6.context = .yes ∧ e.party check_ff5086ee6d4a_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff5086ee6d4a_6.action = .yes ∧ qualification check_ff5086ee6d4a_6 e = .yes :=
  review_iff check_ff5086ee6d4a_6 e
example : tests check_ff5086ee6d4a_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127debd031d89
原文节选
第十三条（节选）　医疗保健机构应当按照规定实行接生登记，每季度向所在地县级人民政府卫生行政部门书面报告登记情况，同时抄送同级人口和计划生育行政部门。
明示主体的整句履行义务
-/
def check_ff5086ee6d4a_13 : Rule :=
  ⟨"医疗保健机构", "医疗保健机构", "", "按照规定实行接生登记，每季度向所在地县级人民政府卫生行政部门书面报告登记情况，同时抄送同级人口和计划生育行政部门", .duty⟩
theorem rule_ff5086ee6d4a_13 (e : Evidence) :
    review check_ff5086ee6d4a_13 e = outcome check_ff5086ee6d4a_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff5086ee6d4a_13.context = .yes ∧ e.party check_ff5086ee6d4a_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff5086ee6d4a_13.action = .yes ∧ qualification check_ff5086ee6d4a_13 e = .yes :=
  review_iff check_ff5086ee6d4a_13 e
example : tests check_ff5086ee6d4a_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7ba9d16b2
原文节选
第十条（节选）　学校和其他教育机构应当结合实际组织学生开展科技发明、科技论文撰写、科技考察等活动，培养学生学科学、爱科学的兴趣和科技创新精神。
明示主体的整句履行义务
-/
def check_a2780e125de7_10 : Rule :=
  ⟨"学校和其他教育机构", "学校和其他教育机构", "", "结合实际组织学生开展科技发明、科技论文撰写、科技考察等活动，培养学生学科学、爱科学的兴趣和科技创新精神", .duty⟩
theorem rule_a2780e125de7_10 (e : Evidence) :
    review check_a2780e125de7_10 e = outcome check_a2780e125de7_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2780e125de7_10.context = .yes ∧ e.party check_a2780e125de7_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2780e125de7_10.action = .yes ∧ qualification check_a2780e125de7_10 e = .yes :=
  review_iff check_a2780e125de7_10 e
example : tests check_a2780e125de7_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第三十三条（节选）　县级以上人民政府应当支持建设职业技能培训示范基地、技能大师工作室、劳模工匠创新工作室等技能人才培养平台。
明示主体的整句履行义务
-/
def check_54b7a84fb807_33 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "支持建设职业技能培训示范基地、技能大师工作室、劳模工匠创新工作室等技能人才培养平台", .duty⟩
theorem rule_54b7a84fb807_33 (e : Evidence) :
    review check_54b7a84fb807_33 e = outcome check_54b7a84fb807_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_54b7a84fb807_33.context = .yes ∧ e.party check_54b7a84fb807_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54b7a84fb807_33.action = .yes ∧ qualification check_54b7a84fb807_33 e = .yes :=
  review_iff check_54b7a84fb807_33 e
example : tests check_54b7a84fb807_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第三十四条（节选）　县级以上人民政府应当完善青年科技创新人才全链条培养制度，加强青年科技创新人才队伍建设，建立青年科技创新人才发现、遴选和符合人才成长规律的长期稳定支持、接力培养机制。
明示主体的整句履行义务
-/
def check_54b7a84fb807_34 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "完善青年科技创新人才全链条培养制度，加强青年科技创新人才队伍建设，建立青年科技创新人才发现、遴选和符合人才成长规律的长期稳定支持、接力培养机制", .duty⟩
theorem rule_54b7a84fb807_34 (e : Evidence) :
    review check_54b7a84fb807_34 e = outcome check_54b7a84fb807_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_54b7a84fb807_34.context = .yes ∧ e.party check_54b7a84fb807_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54b7a84fb807_34.action = .yes ∧ qualification check_54b7a84fb807_34 e = .yes :=
  review_iff check_54b7a84fb807_34 e
example : tests check_54b7a84fb807_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第六十四条（节选）　县级以上人民政府有关部门应当按照国家和自治区的有关规定扩大科学技术研究开发机构、高等院校、医疗卫生机构以及其他从事科技创新活动的事业单位在机构设置、选人用人、职称评聘、科研立项、科研设备采购、经费管理、成果处置、薪酬分配等方面的自主权。
明示主体的整句履行义务
-/
def check_54b7a84fb807_64 : Rule :=
  ⟨"县级以上人民政府有关部门", "县级以上人民政府有关部门", "", "按照国家和自治区的有关规定扩大科学技术研究开发机构、高等院校、医疗卫生机构以及其他从事科技创新活动的事业单位在机构设置、选人用人、职称评聘、科研立项、科研设备采购、经费管理、成果处置、薪酬分配等方面的自主权", .duty⟩
theorem rule_54b7a84fb807_64 (e : Evidence) :
    review check_54b7a84fb807_64 e = outcome check_54b7a84fb807_64.mode true ↔ e.sameEvent = true ∧
    e.applies check_54b7a84fb807_64.context = .yes ∧ e.party check_54b7a84fb807_64.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54b7a84fb807_64.action = .yes ∧ qualification check_54b7a84fb807_64 e = .yes :=
  review_iff check_54b7a84fb807_64 e
example : tests check_54b7a84fb807_64 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7
原文节选
第十五条（节选）　县级以上人民政府应当按照国家有关规定，建设精神专科医院或者综合医院精神科。
明示主体的整句履行义务
-/
def check_84890e31113d_15 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "按照国家有关规定，建设精神专科医院或者综合医院精神科", .duty⟩
theorem rule_84890e31113d_15 (e : Evidence) :
    review check_84890e31113d_15 e = outcome check_84890e31113d_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_84890e31113d_15.context = .yes ∧ e.party check_84890e31113d_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84890e31113d_15.action = .yes ∧ qualification check_84890e31113d_15 e = .yes :=
  review_iff check_84890e31113d_15 e
example : tests check_84890e31113d_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7
原文节选
第十九条（节选）　精神卫生医疗机构应当严格执行精神障碍患者住院管理制度，维护精神障碍患者合法权益，保护其人身安全，并为其创造尽可能接近正常生活的环境和条件。
明示主体的整句履行义务
-/
def check_84890e31113d_19 : Rule :=
  ⟨"精神卫生医疗机构", "精神卫生医疗机构", "", "严格执行精神障碍患者住院管理制度，维护精神障碍患者合法权益，保护其人身安全，并为其创造尽可能接近正常生活的环境和条件", .duty⟩
theorem rule_84890e31113d_19 (e : Evidence) :
    review check_84890e31113d_19 e = outcome check_84890e31113d_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_84890e31113d_19.context = .yes ∧ e.party check_84890e31113d_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84890e31113d_19.action = .yes ∧ qualification check_84890e31113d_19 e = .yes :=
  review_iff check_84890e31113d_19 e
example : tests check_84890e31113d_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7
原文节选
第二十一条（节选）　自治区、设区的市人民政府应当建设严重精神障碍强制医疗机构或者指定履行强制医疗职能的精神卫生医疗机构。
明示主体的整句履行义务
-/
def check_84890e31113d_21 : Rule :=
  ⟨"自治区、设区的市人民政府", "自治区、设区的市人民政府", "", "建设严重精神障碍强制医疗机构或者指定履行强制医疗职能的精神卫生医疗机构", .duty⟩
theorem rule_84890e31113d_21 (e : Evidence) :
    review check_84890e31113d_21 e = outcome check_84890e31113d_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_84890e31113d_21.context = .yes ∧ e.party check_84890e31113d_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84890e31113d_21.action = .yes ∧ qualification check_84890e31113d_21 e = .yes :=
  review_iff check_84890e31113d_21 e
example : tests check_84890e31113d_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7
原文节选
第二十四条（节选）　精神卫生医疗机构和基层医疗卫生机构应当为精神障碍社区康复机构提供技术指导和支持。
明示主体的整句履行义务
-/
def check_84890e31113d_24 : Rule :=
  ⟨"精神卫生医疗机构和基层医疗卫生机构", "精神卫生医疗机构和基层医疗卫生机构", "", "为精神障碍社区康复机构提供技术指导和支持", .duty⟩
theorem rule_84890e31113d_24 (e : Evidence) :
    review check_84890e31113d_24 e = outcome check_84890e31113d_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_84890e31113d_24.context = .yes ∧ e.party check_84890e31113d_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84890e31113d_24.action = .yes ∧ qualification check_84890e31113d_24 e = .yes :=
  review_iff check_84890e31113d_24 e
example : tests check_84890e31113d_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区红树林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961348c27e4893
原文节选
第十六条（节选）　自治区人民政府林业主管部门应当按照监测技术规范依法开展红树林湿地动态监测、评估和预警工作。
明示主体的整句履行义务
-/
def check_22f85990662f_16 : Rule :=
  ⟨"自治区人民政府林业主管部门", "自治区人民政府林业主管部门", "", "按照监测技术规范依法开展红树林湿地动态监测、评估和预警工作", .duty⟩
theorem rule_22f85990662f_16 (e : Evidence) :
    review check_22f85990662f_16 e = outcome check_22f85990662f_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_22f85990662f_16.context = .yes ∧ e.party check_22f85990662f_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22f85990662f_16.action = .yes ∧ qualification check_22f85990662f_16 e = .yes :=
  review_iff check_22f85990662f_16 e
example : tests check_22f85990662f_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第五十一条（节选）　县级以上人民政府及其相关部门应当根据红色资源保护传承的需要，加强专业人员培养和队伍建设，提高专业素养和服务能力。
明示主体的整句履行义务
-/
def check_0e52eec342f2_51 : Rule :=
  ⟨"县级以上人民政府及其相关部门", "县级以上人民政府及其相关部门", "", "根据红色资源保护传承的需要，加强专业人员培养和队伍建设，提高专业素养和服务能力", .duty⟩
theorem rule_0e52eec342f2_51 (e : Evidence) :
    review check_0e52eec342f2_51 e = outcome check_0e52eec342f2_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e52eec342f2_51.context = .yes ∧ e.party check_0e52eec342f2_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e52eec342f2_51.action = .yes ∧ qualification check_0e52eec342f2_51 e = .yes :=
  review_iff check_0e52eec342f2_51 e
example : tests check_0e52eec342f2_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第九条（节选）　县级以上人民政府卫生健康行政部门应当为有关部门、组织和个人开展艾滋病防治宣传教育提供业务指导和技术支持，并组织医务人员开展艾滋病防治业务培训。
明示主体的整句履行义务
-/
def check_6bd0c9510954_9 : Rule :=
  ⟨"县级以上人民政府卫生健康行政部门", "县级以上人民政府卫生健康行政部门", "", "为有关部门、组织和个人开展艾滋病防治宣传教育提供业务指导和技术支持，并组织医务人员开展艾滋病防治业务培训", .duty⟩
theorem rule_6bd0c9510954_9 (e : Evidence) :
    review check_6bd0c9510954_9 e = outcome check_6bd0c9510954_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bd0c9510954_9.context = .yes ∧ e.party check_6bd0c9510954_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bd0c9510954_9.action = .yes ∧ qualification check_6bd0c9510954_9 e = .yes :=
  review_iff check_6bd0c9510954_9 e
example : tests check_6bd0c9510954_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第四十二条（节选）　县级以上人民政府以及卫生健康行政部门应当加强艾滋病防治专业队伍的建设，培养、培训防治工作人员和技术人员，采取有效措施改善其工作条件,不断提高防治专业队伍的工作水平。
明示主体的整句履行义务
-/
def check_6bd0c9510954_42 : Rule :=
  ⟨"县级以上人民政府以及卫生健康行政部门", "县级以上人民政府以及卫生健康行政部门", "", "加强艾滋病防治专业队伍的建设，培养、培训防治工作人员和技术人员，采取有效措施改善其工作条件,不断提高防治专业队伍的工作水平", .duty⟩
theorem rule_6bd0c9510954_42 (e : Evidence) :
    review check_6bd0c9510954_42 e = outcome check_6bd0c9510954_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bd0c9510954_42.context = .yes ∧ e.party check_6bd0c9510954_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bd0c9510954_42.action = .yes ∧ qualification check_6bd0c9510954_42 e = .yes :=
  review_iff check_6bd0c9510954_42 e
example : tests check_6bd0c9510954_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区边防治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cabf073f8
原文节选
第二十七条（节选）　船籍港或者船舶所在地公安机关应当按照国家规定加强对出海船舶和渔民、船员信息的采集，推广应用科技信息化手段，推广出海船舶和渔民、船员信息登记报备网上办理，方便群众备案。
明示主体的整句履行义务
-/
def check_a3235f4120e7_27 : Rule :=
  ⟨"船籍港或者船舶所在地公安机关", "船籍港或者船舶所在地公安机关", "", "按照国家规定加强对出海船舶和渔民、船员信息的采集，推广应用科技信息化手段，推广出海船舶和渔民、船员信息登记报备网上办理，方便群众备案", .duty⟩
theorem rule_a3235f4120e7_27 (e : Evidence) :
    review check_a3235f4120e7_27 e = outcome check_a3235f4120e7_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3235f4120e7_27.context = .yes ∧ e.party check_a3235f4120e7_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3235f4120e7_27.action = .yes ∧ qualification check_a3235f4120e7_27 e = .yes :=
  review_iff check_a3235f4120e7_27 e
example : tests check_a3235f4120e7_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第七条（节选）　学校应当按照国家制定的课程标准要求，对学生进行道路交通安全法制教育，并配合公安机关交通管理部门对学生进行各种形式的道路交通安全教育。
明示主体的整句履行义务
-/
def check_2ae4e0e4396f_7 : Rule :=
  ⟨"学校", "学校", "", "按照国家制定的课程标准要求，对学生进行道路交通安全法制教育，并配合公安机关交通管理部门对学生进行各种形式的道路交通安全教育", .duty⟩
theorem rule_2ae4e0e4396f_7 (e : Evidence) :
    review check_2ae4e0e4396f_7 e = outcome check_2ae4e0e4396f_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ae4e0e4396f_7.context = .yes ∧ e.party check_2ae4e0e4396f_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ae4e0e4396f_7.action = .yes ∧ qualification check_2ae4e0e4396f_7 e = .yes :=
  review_iff check_2ae4e0e4396f_7 e
example : tests check_2ae4e0e4396f_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第二十条（节选）　公安机关交通管理部门应当完善道路交通安全信息管理制度，通过互联网、新闻媒体或者其他有效途径，发布道路交通安全违法信息，供机动车所有人、驾驶人或者管理人查询。
明示主体的整句履行义务
-/
def check_2ae4e0e4396f_20 : Rule :=
  ⟨"公安机关交通管理部门", "公安机关交通管理部门", "", "完善道路交通安全信息管理制度，通过互联网、新闻媒体或者其他有效途径，发布道路交通安全违法信息，供机动车所有人、驾驶人或者管理人查询", .duty⟩
theorem rule_2ae4e0e4396f_20 (e : Evidence) :
    review check_2ae4e0e4396f_20 e = outcome check_2ae4e0e4396f_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ae4e0e4396f_20.context = .yes ∧ e.party check_2ae4e0e4396f_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ae4e0e4396f_20.action = .yes ∧ qualification check_2ae4e0e4396f_20 e = .yes :=
  review_iff check_2ae4e0e4396f_20 e
example : tests check_2ae4e0e4396f_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074ff47d38b1
原文节选
第二十三条（节选）　机动车驾驶员培训机构应当在道路运输管理机构核准的场地进行基础、式样和场地道路训练，并在公安机关指定的道路路线、时间进行实际道路驾驶训练。
明示主体的整句履行义务
-/
def check_80f6237fcd7d_23 : Rule :=
  ⟨"机动车驾驶员培训机构", "机动车驾驶员培训机构", "", "在道路运输管理机构核准的场地进行基础、式样和场地道路训练，并在公安机关指定的道路路线、时间进行实际道路驾驶训练", .duty⟩
theorem rule_80f6237fcd7d_23 (e : Evidence) :
    review check_80f6237fcd7d_23 e = outcome check_80f6237fcd7d_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_80f6237fcd7d_23.context = .yes ∧ e.party check_80f6237fcd7d_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_80f6237fcd7d_23.action = .yes ∧ qualification check_80f6237fcd7d_23 e = .yes :=
  review_iff check_80f6237fcd7d_23 e
example : tests check_80f6237fcd7d_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第三十七条（节选）　县级以上人民政府应当加强地震应急指挥中心建设，完善指挥技术系统、灾情速报系统、应急基础数据库系统建设。
明示主体的整句履行义务
-/
def check_1bc0869c33b6_37 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强地震应急指挥中心建设，完善指挥技术系统、灾情速报系统、应急基础数据库系统建设", .duty⟩
theorem rule_1bc0869c33b6_37 (e : Evidence) :
    review check_1bc0869c33b6_37 e = outcome check_1bc0869c33b6_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bc0869c33b6_37.context = .yes ∧ e.party check_1bc0869c33b6_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bc0869c33b6_37.action = .yes ∧ qualification check_1bc0869c33b6_37 e = .yes :=
  review_iff check_1bc0869c33b6_37 e
example : tests check_1bc0869c33b6_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第三十八条（节选）　设区的市人民政府可以根据需要建立地区、部门之间的应急协作联动机制。
明示主体的整句选择办理
-/
def check_1bc0869c33b6_38 : Rule :=
  ⟨"设区的市人民政府", "设区的市人民政府", "", "根据需要建立地区、部门之间的应急协作联动机制", .choice⟩
theorem rule_1bc0869c33b6_38 (e : Evidence) :
    review check_1bc0869c33b6_38 e = outcome check_1bc0869c33b6_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bc0869c33b6_38.context = .yes ∧ e.party check_1bc0869c33b6_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bc0869c33b6_38.action = .yes ∧ qualification check_1bc0869c33b6_38 e = .yes :=
  review_iff check_1bc0869c33b6_38 e
example : tests check_1bc0869c33b6_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第四十条（节选）　县级以上人民政府及其有关部门应当建立健全应急通信保障体系，加强地震应急通信系统建设，确保地震应急工作通信畅通。
明示主体的整句履行义务
-/
def check_1bc0869c33b6_40 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "建立健全应急通信保障体系，加强地震应急通信系统建设，确保地震应急工作通信畅通", .duty⟩
theorem rule_1bc0869c33b6_40 (e : Evidence) :
    review check_1bc0869c33b6_40 e = outcome check_1bc0869c33b6_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bc0869c33b6_40.context = .yes ∧ e.party check_1bc0869c33b6_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bc0869c33b6_40.action = .yes ∧ qualification check_1bc0869c33b6_40 e = .yes :=
  review_iff check_1bc0869c33b6_40 e
example : tests check_1bc0869c33b6_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第六条（节选）　自治区人民政府应当在项目、资金、基础设施建设、人才培养等方面扶持革命老区、贫困地区、边境地区非物质文化遗产保护、保存工作。
明示主体的整句履行义务
-/
def check_f7666d3403b1_6 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "在项目、资金、基础设施建设、人才培养等方面扶持革命老区、贫困地区、边境地区非物质文化遗产保护、保存工作", .duty⟩
theorem rule_f7666d3403b1_6 (e : Evidence) :
    review check_f7666d3403b1_6 e = outcome check_f7666d3403b1_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7666d3403b1_6.context = .yes ∧ e.party check_f7666d3403b1_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7666d3403b1_6.action = .yes ∧ qualification check_f7666d3403b1_6 e = .yes :=
  review_iff check_f7666d3403b1_6 e
example : tests check_f7666d3403b1_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第三十三条（节选）　县级以上人民政府文化主管部门可以通过认定代表性传承人、培养后继人才、建设传承基地、扶持基地运营等方式，对受众较为广泛、活态传承基础较好的非物质文化遗产代表性项目实行传承性保护。
明示主体的整句选择办理
-/
def check_f7666d3403b1_33 : Rule :=
  ⟨"县级以上人民政府文化主管部门", "县级以上人民政府文化主管部门", "", "通过认定代表性传承人、培养后继人才、建设传承基地、扶持基地运营等方式，对受众较为广泛、活态传承基础较好的非物质文化遗产代表性项目实行传承性保护", .choice⟩
theorem rule_f7666d3403b1_33 (e : Evidence) :
    review check_f7666d3403b1_33 e = outcome check_f7666d3403b1_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7666d3403b1_33.context = .yes ∧ e.party check_f7666d3403b1_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7666d3403b1_33.action = .yes ∧ qualification check_f7666d3403b1_33 e = .yes :=
  review_iff check_f7666d3403b1_33 e
example : tests check_f7666d3403b1_33 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区预防中小学生溺水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc55bf55e63da
原文节选
第八条（节选）　乡镇人民政府、街道办事处应当在暑假、节假日等溺水风险较高时段，组织人员对辖区内发生过和易发生中小学生溺水事故的危险水域开展巡查。
明示主体的整句履行义务
-/
def check_2ede376892dc_8 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "乡镇人民政府、街道办事处", "", "在暑假、节假日等溺水风险较高时段，组织人员对辖区内发生过和易发生中小学生溺水事故的危险水域开展巡查", .duty⟩
theorem rule_2ede376892dc_8 (e : Evidence) :
    review check_2ede376892dc_8 e = outcome check_2ede376892dc_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ede376892dc_8.context = .yes ∧ e.party check_2ede376892dc_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ede376892dc_8.action = .yes ∧ qualification check_2ede376892dc_8 e = .yes :=
  review_iff check_2ede376892dc_8 e
example : tests check_2ede376892dc_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第三十九条（节选）　自治区人民政府交通运输主管部门应当加强高速公路突发事件监测、预警、监管及应对的指导、协调和组织工作，并制定高速公路突发事件应急预案。
明示主体的整句履行义务
-/
def check_a940fc36abe8_39 : Rule :=
  ⟨"自治区人民政府交通运输主管部门", "自治区人民政府交通运输主管部门", "", "加强高速公路突发事件监测、预警、监管及应对的指导、协调和组织工作，并制定高速公路突发事件应急预案", .duty⟩
theorem rule_a940fc36abe8_39 (e : Evidence) :
    review check_a940fc36abe8_39 e = outcome check_a940fc36abe8_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_a940fc36abe8_39.context = .yes ∧ e.party check_a940fc36abe8_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a940fc36abe8_39.action = .yes ∧ qualification check_a940fc36abe8_39 e = .yes :=
  review_iff check_a940fc36abe8_39 e
example : tests check_a940fc36abe8_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
