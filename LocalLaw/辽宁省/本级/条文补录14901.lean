import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《辽宁省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b377fc7521fd5
原文节选
第五条（节选）　有关部门应当加强协调配合，按照国家有关规定及其各自职责，共同做好辅警管理相关工作。
明示主体的整句履行义务
-/
def check_5a79a9060513_5 : Rule :=
  ⟨"有关部门", "有关部门", "", "加强协调配合，按照国家有关规定及其各自职责，共同做好辅警管理相关工作", .duty⟩
theorem rule_5a79a9060513_5 (e : Evidence) :
    review check_5a79a9060513_5 e = outcome check_5a79a9060513_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a79a9060513_5.context = .yes ∧ e.party check_5a79a9060513_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a79a9060513_5.action = .yes ∧ qualification check_5a79a9060513_5 e = .yes :=
  review_iff check_5a79a9060513_5 e
example : tests check_5a79a9060513_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b377fc7521fd5
原文节选
第六条（节选）　省、市、县人民政府应当按照严控总量、倾斜基层、动态调整、分类使用的原则，科学、高效配置辅警规模。
明示主体的整句履行义务
-/
def check_5a79a9060513_6 : Rule :=
  ⟨"省、市、县人民政府", "省、市、县人民政府", "", "按照严控总量、倾斜基层、动态调整、分类使用的原则，科学、高效配置辅警规模", .duty⟩
theorem rule_5a79a9060513_6 (e : Evidence) :
    review check_5a79a9060513_6 e = outcome check_5a79a9060513_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a79a9060513_6.context = .yes ∧ e.party check_5a79a9060513_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a79a9060513_6.action = .yes ∧ qualification check_5a79a9060513_6 e = .yes :=
  review_iff check_5a79a9060513_6 e
example : tests check_5a79a9060513_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b377fc7521fd5
原文节选
第九条（节选）　市公安机关可以根据工作需要，对艰苦边远地区、特殊岗位和急需紧缺人员，采取简化招聘程序或者其他测评方法招聘，报同级人民政府批准。
明示主体的整句选择办理
-/
def check_5a79a9060513_9 : Rule :=
  ⟨"市公安机关", "市公安机关", "", "根据工作需要，对艰苦边远地区、特殊岗位和急需紧缺人员，采取简化招聘程序或者其他测评方法招聘，报同级人民政府批准", .choice⟩
theorem rule_5a79a9060513_9 (e : Evidence) :
    review check_5a79a9060513_9 e = outcome check_5a79a9060513_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a79a9060513_9.context = .yes ∧ e.party check_5a79a9060513_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a79a9060513_9.action = .yes ∧ qualification check_5a79a9060513_9 e = .yes :=
  review_iff check_5a79a9060513_9 e
example : tests check_5a79a9060513_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《辽宁省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b377fc7521fd5
原文节选
第三十六条（节选）　省、市、县公安机关应当建立健全举报投诉受理和反馈机制，及时依法处理有关辅警的举报、投诉，并将处理结果告知举报人、投诉人。
明示主体的整句履行义务
-/
def check_5a79a9060513_36 : Rule :=
  ⟨"省、市、县公安机关", "省、市、县公安机关", "", "建立健全举报投诉受理和反馈机制，及时依法处理有关辅警的举报、投诉，并将处理结果告知举报人、投诉人", .duty⟩
theorem rule_5a79a9060513_36 (e : Evidence) :
    review check_5a79a9060513_36 e = outcome check_5a79a9060513_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a79a9060513_36.context = .yes ∧ e.party check_5a79a9060513_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a79a9060513_36.action = .yes ∧ qualification check_5a79a9060513_36 e = .yes :=
  review_iff check_5a79a9060513_36 e
example : tests check_5a79a9060513_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755
原文节选
第八条（节选）　省、市司法行政部门应当与人民法院、人民检察院、公安机关等办案机关建立司法鉴定管理与使用衔接机制，强化司法鉴定活动监管和鉴定质量监督，提高司法鉴定的社会公信力。
明示主体的整句履行义务
-/
def check_bd4bf52e716e_8 : Rule :=
  ⟨"省、市司法行政部门", "省、市司法行政部门", "", "与人民法院、人民检察院、公安机关等办案机关建立司法鉴定管理与使用衔接机制，强化司法鉴定活动监管和鉴定质量监督，提高司法鉴定的社会公信力", .duty⟩
theorem rule_bd4bf52e716e_8 (e : Evidence) :
    review check_bd4bf52e716e_8 e = outcome check_bd4bf52e716e_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd4bf52e716e_8.context = .yes ∧ e.party check_bd4bf52e716e_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd4bf52e716e_8.action = .yes ∧ qualification check_bd4bf52e716e_8 e = .yes :=
  review_iff check_bd4bf52e716e_8 e
example : tests check_bd4bf52e716e_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第四十七条（节选）　市、县人民政府应当组织有关部门建立病死畜禽无害化处置设施和收集体系，明确运营单位和相关责任，及时向社会公开无害化处置单位名单。
明示主体的整句履行义务
-/
def check_4ccffeecb6d9_47 : Rule :=
  ⟨"市、县人民政府", "市、县人民政府", "", "组织有关部门建立病死畜禽无害化处置设施和收集体系，明确运营单位和相关责任，及时向社会公开无害化处置单位名单", .duty⟩
theorem rule_4ccffeecb6d9_47 (e : Evidence) :
    review check_4ccffeecb6d9_47 e = outcome check_4ccffeecb6d9_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ccffeecb6d9_47.context = .yes ∧ e.party check_4ccffeecb6d9_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ccffeecb6d9_47.action = .yes ∧ qualification check_4ccffeecb6d9_47 e = .yes :=
  review_iff check_4ccffeecb6d9_47 e
example : tests check_4ccffeecb6d9_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d46d84dbc
原文节选
第二十条（节选）　省、市、县文化、广播电视、体育、卫生、人口和计划生育部门应当扶持散居少数民族人口较多的地区办好具有民族特点的广播站、文化馆（站）、图书馆、体育场（馆），组织散居少数民族群众开展具有民族传统特点的、健康的文化和体育活动，扶持散居少数民族人口较多的乡村办好卫生院（所）和计划生育技术服务机构，培养和使用散居少数民族医疗保健人员，加强地方病、多发病、常见病防治和计划生育技术服务。
明示主体的整句履行义务
-/
def check_9c78eff26d9c_20 : Rule :=
  ⟨"省、市、县文化、广播电视、体育、卫生、人口和计划生育部门", "省、市、县文化、广播电视、体育、卫生、人口和计划生育部门", "", "扶持散居少数民族人口较多的地区办好具有民族特点的广播站、文化馆（站）、图书馆、体育场（馆），组织散居少数民族群众开展具有民族传统特点的、健康的文化和体育活动，扶持散居少数民族人口较多的乡村办好卫生院（所）和计划生育技术服务机构，培养和使用散居少数民族医疗保健人员，加强地方病、多发病、常见病防治和计划生育技术服务", .duty⟩
theorem rule_9c78eff26d9c_20 (e : Evidence) :
    review check_9c78eff26d9c_20 e = outcome check_9c78eff26d9c_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_9c78eff26d9c_20.context = .yes ∧ e.party check_9c78eff26d9c_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9c78eff26d9c_20.action = .yes ∧ qualification check_9c78eff26d9c_20 e = .yes :=
  review_iff check_9c78eff26d9c_20 e
example : tests check_9c78eff26d9c_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168829fb94c170a
原文节选
第八条（节选）　省、市、县人民政府及其有关部门应当根据当地气象主管机构所属气象台站提供的气象灾害预警信息，及时组织开展排水、电力、通信、供暖等设施的检查，保证水、电、气、暖供应和道路交通、通信线路的安全畅通。
明示主体的整句履行义务
-/
def check_bb2b6795256d_8 : Rule :=
  ⟨"省、市、县人民政府及其有关部门", "省、市、县人民政府及其有关部门", "", "根据当地气象主管机构所属气象台站提供的气象灾害预警信息，及时组织开展排水、电力、通信、供暖等设施的检查，保证水、电、气、暖供应和道路交通、通信线路的安全畅通", .duty⟩
theorem rule_bb2b6795256d_8 (e : Evidence) :
    review check_bb2b6795256d_8 e = outcome check_bb2b6795256d_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb2b6795256d_8.context = .yes ∧ e.party check_bb2b6795256d_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb2b6795256d_8.action = .yes ∧ qualification check_bb2b6795256d_8 e = .yes :=
  review_iff check_bb2b6795256d_8 e
example : tests check_bb2b6795256d_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68dc13d027d
原文节选
第二十三条（节选）　电梯使用单位不得在电梯轿门和层门设置除安全警示标志外的任何文字、图片、视频。
明示主体的整句禁止行为
-/
def check_e5f1bc90fe6c_23 : Rule :=
  ⟨"电梯使用单位", "电梯使用单位", "", "在电梯轿门和层门设置除安全警示标志外的任何文字、图片、视频", .ban⟩
theorem rule_e5f1bc90fe6c_23 (e : Evidence) :
    review check_e5f1bc90fe6c_23 e = outcome check_e5f1bc90fe6c_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5f1bc90fe6c_23.context = .yes ∧ e.party check_e5f1bc90fe6c_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5f1bc90fe6c_23.action = .yes ∧ qualification check_e5f1bc90fe6c_23 e = .yes :=
  review_iff check_e5f1bc90fe6c_23 e
example : tests check_e5f1bc90fe6c_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《辽宁省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
原文节选
第十二条（节选）　省、市、县人民政府及其有关部门应当统筹推进城乡区域基本公共服务均等化,在公共教育、劳动就业创业、医疗卫生、社会服务、住房保障、公共文化体育、残疾人服务等领域，加强对贫困地区和特定人群的重点服务，为弱势群体提供有效的社会保障，推动社会公平。
明示主体的整句履行义务
-/
def check_6eb7027b236e_12 : Rule :=
  ⟨"省、市、县人民政府及其有关部门", "省、市、县人民政府及其有关部门", "", "统筹推进城乡区域基本公共服务均等化,在公共教育、劳动就业创业、医疗卫生、社会服务、住房保障、公共文化体育、残疾人服务等领域，加强对贫困地区和特定人群的重点服务，为弱势群体提供有效的社会保障，推动社会公平", .duty⟩
theorem rule_6eb7027b236e_12 (e : Evidence) :
    review check_6eb7027b236e_12 e = outcome check_6eb7027b236e_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_6eb7027b236e_12.context = .yes ∧ e.party check_6eb7027b236e_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6eb7027b236e_12.action = .yes ∧ qualification check_6eb7027b236e_12 e = .yes :=
  review_iff check_6eb7027b236e_12 e
example : tests check_6eb7027b236e_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c58f7702741ac
原文节选
第二十二条（节选）　人民法院应当依法适用惩罚性赔偿制度，对情节严重的故意侵权行为，依法判令侵权人承担惩罚性赔偿责任。
明示主体的整句履行义务
-/
def check_250f920bf3a6_22 : Rule :=
  ⟨"人民法院", "人民法院", "", "依法适用惩罚性赔偿制度，对情节严重的故意侵权行为，依法判令侵权人承担惩罚性赔偿责任", .duty⟩
theorem rule_250f920bf3a6_22 (e : Evidence) :
    review check_250f920bf3a6_22 e = outcome check_250f920bf3a6_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_250f920bf3a6_22.context = .yes ∧ e.party check_250f920bf3a6_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_250f920bf3a6_22.action = .yes ∧ qualification check_250f920bf3a6_22 e = .yes :=
  review_iff check_250f920bf3a6_22 e
example : tests check_250f920bf3a6_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6c6ac2b0362
原文节选
第十四条（节选）　省及铁路沿线市、县人民政府应当启动应急协调机制，向铁路运输企业通报相关信息，组织有关单位共同做好应急处置工作。
明示主体的整句履行义务
-/
def check_6c13638bc8ac_14 : Rule :=
  ⟨"省及铁路沿线市、县人民政府", "省及铁路沿线市、县人民政府", "", "启动应急协调机制，向铁路运输企业通报相关信息，组织有关单位共同做好应急处置工作", .duty⟩
theorem rule_6c13638bc8ac_14 (e : Evidence) :
    review check_6c13638bc8ac_14 e = outcome check_6c13638bc8ac_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_6c13638bc8ac_14.context = .yes ∧ e.party check_6c13638bc8ac_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6c13638bc8ac_14.action = .yes ∧ qualification check_6c13638bc8ac_14 e = .yes :=
  review_iff check_6c13638bc8ac_14 e
example : tests check_6c13638bc8ac_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
