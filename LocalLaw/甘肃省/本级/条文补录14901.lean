import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《甘肃省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a933e75967dc
原文节选
第三十六条（节选）　任何组织和个人不得利用公共文化设施、文化产品、文化活动以及其他相关服务，从事危害国家安全、损害社会公共利益和其他违反法律法规的活动。
明示主体的整句禁止行为
-/
def check_099eb5788a1e_36 : Rule :=
  ⟨"任何组织和个人", "任何组织和个人", "", "利用公共文化设施、文化产品、文化活动以及其他相关服务，从事危害国家安全、损害社会公共利益和其他违反法律法规的活动", .ban⟩
theorem rule_099eb5788a1e_36 (e : Evidence) :
    review check_099eb5788a1e_36 e = outcome check_099eb5788a1e_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_099eb5788a1e_36.context = .yes ∧ e.party check_099eb5788a1e_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_099eb5788a1e_36.action = .yes ∧ qualification check_099eb5788a1e_36 e = .yes :=
  review_iff check_099eb5788a1e_36 e
example : tests check_099eb5788a1e_36 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《甘肃省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f205e06a0e2e
原文节选
第十三条（节选）　县级以上人民政府可以将具备条件且闲置的办公用房、学校、宾馆、医院、疗养机构、厂房和集体用地、场地等整合改造为养老服务设施。
明示主体的整句选择办理
-/
def check_cc23b9ca1c1b_13 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "将具备条件且闲置的办公用房、学校、宾馆、医院、疗养机构、厂房和集体用地、场地等整合改造为养老服务设施", .choice⟩
theorem rule_cc23b9ca1c1b_13 (e : Evidence) :
    review check_cc23b9ca1c1b_13 e = outcome check_cc23b9ca1c1b_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc23b9ca1c1b_13.context = .yes ∧ e.party check_cc23b9ca1c1b_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc23b9ca1c1b_13.action = .yes ∧ qualification check_cc23b9ca1c1b_13 e = .yes :=
  review_iff check_cc23b9ca1c1b_13 e
example : tests check_cc23b9ca1c1b_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第七十九条（节选）　公安机关、人民检察院、人民法院和司法行政部门应当结合实际，根据涉及未成年人案件的特点，开展常态化、多形式的未成年人法治宣传教育。
明示主体的整句履行义务
-/
def check_48f5db816f89_79 : Rule :=
  ⟨"公安机关、人民检察院、人民法院和司法行政部门", "公安机关、人民检察院、人民法院和司法行政部门", "", "结合实际，根据涉及未成年人案件的特点，开展常态化、多形式的未成年人法治宣传教育", .duty⟩
theorem rule_48f5db816f89_79 (e : Evidence) :
    review check_48f5db816f89_79 e = outcome check_48f5db816f89_79.mode true ↔ e.sameEvent = true ∧
    e.applies check_48f5db816f89_79.context = .yes ∧ e.party check_48f5db816f89_79.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48f5db816f89_79.action = .yes ∧ qualification check_48f5db816f89_79 e = .yes :=
  review_iff check_48f5db816f89_79 e
example : tests check_48f5db816f89_79 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f04532d34
原文节选
第三十五条（节选）　省和市、州劳动和社会保障行政部门应当帮助民族自治地方逐步健全和完善基本养老、失业、基本医疗、工伤、生育保险制度。
明示主体的整句履行义务
-/
def check_7db03e26753f_35 : Rule :=
  ⟨"省和市、州劳动和社会保障行政部门", "省和市、州劳动和社会保障行政部门", "", "帮助民族自治地方逐步健全和完善基本养老、失业、基本医疗、工伤、生育保险制度", .duty⟩
theorem rule_7db03e26753f_35 (e : Evidence) :
    review check_7db03e26753f_35 e = outcome check_7db03e26753f_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_7db03e26753f_35.context = .yes ∧ e.party check_7db03e26753f_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7db03e26753f_35.action = .yes ∧ qualification check_7db03e26753f_35 e = .yes :=
  review_iff check_7db03e26753f_35 e
example : tests check_7db03e26753f_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b69d08e285d0e
原文节选
第二十一条（节选）　承担平安建设协调职责的机构应当组织协调人民法院、人民检察院、公安机关、司法行政部门、仲裁机构等单位，依法建立健全诉讼与非诉讼衔接的矛盾纠纷解决机制，完善诉前调解机制，鼓励当事人选择非诉讼程序解决矛盾纠纷，并在程序安排、效力确认、生效法律文书执行等方面加强机制对接。
明示主体的整句履行义务
-/
def check_977271dc10d2_21 : Rule :=
  ⟨"承担平安建设协调职责的机构", "承担平安建设协调职责的机构", "", "组织协调人民法院、人民检察院、公安机关、司法行政部门、仲裁机构等单位，依法建立健全诉讼与非诉讼衔接的矛盾纠纷解决机制，完善诉前调解机制，鼓励当事人选择非诉讼程序解决矛盾纠纷，并在程序安排、效力确认、生效法律文书执行等方面加强机制对接", .duty⟩
theorem rule_977271dc10d2_21 (e : Evidence) :
    review check_977271dc10d2_21 e = outcome check_977271dc10d2_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_977271dc10d2_21.context = .yes ∧ e.party check_977271dc10d2_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_977271dc10d2_21.action = .yes ∧ qualification check_977271dc10d2_21 e = .yes :=
  review_iff check_977271dc10d2_21 e
example : tests check_977271dc10d2_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b69d08e285d0e
原文节选
第五十七条（节选）　乡镇人民政府、街道办事处应当履行综合管理、统筹协调、行政执法和应急处置等职责，组织落实本辖区内社会治理工作，指导村（居）民委员会规范化建设，健全自治机制，组织动员辖区各单位、各类组织及公众参与基层治理工作，创新社会治理方式，促进基层和谐稳定。
明示主体的整句履行义务
-/
def check_977271dc10d2_57 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "乡镇人民政府、街道办事处", "", "履行综合管理、统筹协调、行政执法和应急处置等职责，组织落实本辖区内社会治理工作，指导村（居）民委员会规范化建设，健全自治机制，组织动员辖区各单位、各类组织及公众参与基层治理工作，创新社会治理方式，促进基层和谐稳定", .duty⟩
theorem rule_977271dc10d2_57 (e : Evidence) :
    review check_977271dc10d2_57 e = outcome check_977271dc10d2_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_977271dc10d2_57.context = .yes ∧ e.party check_977271dc10d2_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_977271dc10d2_57.action = .yes ∧ qualification check_977271dc10d2_57 e = .yes :=
  review_iff check_977271dc10d2_57 e
example : tests check_977271dc10d2_57 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2330eab5348
原文节选
第二十条（节选）　乡镇人民政府、街道办事处应当确定人员负责接收和传播气象灾害预警信息，对偏远地区人群，督促村（居）民委员会和有关单位采取高音喇叭、鸣锣吹哨、逐户告知、微信短信等多种方式及时传播气象灾害预警信息。
明示主体的整句履行义务
-/
def check_fbe069d32dbf_20 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "乡镇人民政府、街道办事处", "", "确定人员负责接收和传播气象灾害预警信息，对偏远地区人群，督促村（居）民委员会和有关单位采取高音喇叭、鸣锣吹哨、逐户告知、微信短信等多种方式及时传播气象灾害预警信息", .duty⟩
theorem rule_fbe069d32dbf_20 (e : Evidence) :
    review check_fbe069d32dbf_20 e = outcome check_fbe069d32dbf_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_fbe069d32dbf_20.context = .yes ∧ e.party check_fbe069d32dbf_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fbe069d32dbf_20.action = .yes ∧ qualification check_fbe069d32dbf_20 e = .yes :=
  review_iff check_fbe069d32dbf_20 e
example : tests check_fbe069d32dbf_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第四十五条（节选）　生产、使用单位和个人应当落实火灾预防措施，确保消防安全。
明示主体的整句履行义务
-/
def check_94c68ecf1065_45 : Rule :=
  ⟨"生产、使用单位和个人", "生产、使用单位和个人", "", "落实火灾预防措施，确保消防安全", .duty⟩
theorem rule_94c68ecf1065_45 (e : Evidence) :
    review check_94c68ecf1065_45 e = outcome check_94c68ecf1065_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_94c68ecf1065_45.context = .yes ∧ e.party check_94c68ecf1065_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94c68ecf1065_45.action = .yes ∧ qualification check_94c68ecf1065_45 e = .yes :=
  review_iff check_94c68ecf1065_45 e
example : tests check_94c68ecf1065_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第五十九条（节选）　机关、团体、企业、事业等单位和村民委员会、居民委员会可以依托治安联防、保安等组织建立兼职消防队或者志愿消防队，开展群众性自防自救工作。
明示主体的整句选择办理
-/
def check_94c68ecf1065_59 : Rule :=
  ⟨"机关、团体、企业、事业等单位和村民委员会、居民委员会", "机关、团体、企业、事业等单位和村民委员会、居民委员会", "", "依托治安联防、保安等组织建立兼职消防队或者志愿消防队，开展群众性自防自救工作", .choice⟩
theorem rule_94c68ecf1065_59 (e : Evidence) :
    review check_94c68ecf1065_59 e = outcome check_94c68ecf1065_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_94c68ecf1065_59.context = .yes ∧ e.party check_94c68ecf1065_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94c68ecf1065_59.action = .yes ∧ qualification check_94c68ecf1065_59 e = .yes :=
  review_iff check_94c68ecf1065_59 e
example : tests check_94c68ecf1065_59 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第七十一条（节选）　作出行政处罚决定的部门或者机构应当依法公开消防安全领域行政处罚信息，并依法纳入本省公共信用信息目录管理，实施联合惩戒。
明示主体的整句履行义务
-/
def check_94c68ecf1065_71 : Rule :=
  ⟨"作出行政处罚决定的部门或者机构", "作出行政处罚决定的部门或者机构", "", "依法公开消防安全领域行政处罚信息，并依法纳入本省公共信用信息目录管理，实施联合惩戒", .duty⟩
theorem rule_94c68ecf1065_71 (e : Evidence) :
    review check_94c68ecf1065_71 e = outcome check_94c68ecf1065_71.mode true ↔ e.sameEvent = true ∧
    e.applies check_94c68ecf1065_71.context = .yes ∧ e.party check_94c68ecf1065_71.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94c68ecf1065_71.action = .yes ∧ qualification check_94c68ecf1065_71 e = .yes :=
  review_iff check_94c68ecf1065_71 e
example : tests check_94c68ecf1065_71 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161e0cb840df3
原文节选
第三十七条（节选）　人民法院、公安机关、信访工作机构应当与社会治安综合治理中心建立对接机制，协同社会治安综合治理中心化解各自推送的民商事案件、矛盾纠纷类警情、申诉求决类信访事项中的矛盾纠纷。
明示主体的整句履行义务
-/
def check_0a64da2d4846_37 : Rule :=
  ⟨"人民法院、公安机关、信访工作机构", "人民法院、公安机关、信访工作机构", "", "与社会治安综合治理中心建立对接机制，协同社会治安综合治理中心化解各自推送的民商事案件、矛盾纠纷类警情、申诉求决类信访事项中的矛盾纠纷", .duty⟩
theorem rule_0a64da2d4846_37 (e : Evidence) :
    review check_0a64da2d4846_37 e = outcome check_0a64da2d4846_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a64da2d4846_37.context = .yes ∧ e.party check_0a64da2d4846_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a64da2d4846_37.action = .yes ∧ qualification check_0a64da2d4846_37 e = .yes :=
  review_iff check_0a64da2d4846_37 e
example : tests check_0a64da2d4846_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161e0cb840df3
原文节选
第四十条（节选）　国家机关、群团组织、社会团体、企业事业单位和其他组织应当对本部门本单位未化解的矛盾纠纷开展持续跟踪，做好政策解读、情况说明、法律普及等工作，对符合条件的当事人给予社会帮扶救助，协同所在地人民政府落实服务管理措施，并将有关情况推送至同级社会治安综合治理中心。
明示主体的整句履行义务
-/
def check_0a64da2d4846_40 : Rule :=
  ⟨"国家机关、群团组织、社会团体、企业事业单位和其他组织", "国家机关、群团组织、社会团体、企业事业单位和其他组织", "", "对本部门本单位未化解的矛盾纠纷开展持续跟踪，做好政策解读、情况说明、法律普及等工作，对符合条件的当事人给予社会帮扶救助，协同所在地人民政府落实服务管理措施，并将有关情况推送至同级社会治安综合治理中心", .duty⟩
theorem rule_0a64da2d4846_40 (e : Evidence) :
    review check_0a64da2d4846_40 e = outcome check_0a64da2d4846_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a64da2d4846_40.context = .yes ∧ e.party check_0a64da2d4846_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a64da2d4846_40.action = .yes ∧ qualification check_0a64da2d4846_40 e = .yes :=
  review_iff check_0a64da2d4846_40 e
example : tests check_0a64da2d4846_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d8388314904
原文节选
第三十一条（节选）　知识产权主管部门、人民法院、人民检察院、公安机关应当按照规定建立知识产权技术调查官制度，选聘相关专业领域专家担任技术调查官，为知识产权案件中技术事实与专业问题的调查、分析、判断提供技术调查意见和协助。
明示主体的整句履行义务
-/
def check_564b468649c5_31 : Rule :=
  ⟨"知识产权主管部门、人民法院、人民检察院、公安机关", "知识产权主管部门、人民法院、人民检察院、公安机关", "", "按照规定建立知识产权技术调查官制度，选聘相关专业领域专家担任技术调查官，为知识产权案件中技术事实与专业问题的调查、分析、判断提供技术调查意见和协助", .duty⟩
theorem rule_564b468649c5_31 (e : Evidence) :
    review check_564b468649c5_31 e = outcome check_564b468649c5_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_564b468649c5_31.context = .yes ∧ e.party check_564b468649c5_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_564b468649c5_31.action = .yes ∧ qualification check_564b468649c5_31 e = .yes :=
  review_iff check_564b468649c5_31 e
example : tests check_564b468649c5_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第九条（节选）　公安、交通运输与其他负有道路交通管理工作职责的部门应当紧密配合，提高工作协同性，建立排堵保畅、信息通报、联合执法、案件移送等协作机制。
明示主体的整句履行义务
-/
def check_00d78b626194_9 : Rule :=
  ⟨"公安、交通运输与其他负有道路交通管理工作职责的部门", "公安、交通运输与其他负有道路交通管理工作职责的部门", "", "紧密配合，提高工作协同性，建立排堵保畅、信息通报、联合执法、案件移送等协作机制", .duty⟩
theorem rule_00d78b626194_9 (e : Evidence) :
    review check_00d78b626194_9 e = outcome check_00d78b626194_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_00d78b626194_9.context = .yes ∧ e.party check_00d78b626194_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_00d78b626194_9.action = .yes ∧ qualification check_00d78b626194_9 e = .yes :=
  review_iff check_00d78b626194_9 e
example : tests check_00d78b626194_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第十一条（节选）　交通运输、公安、应急管理部门应当利用重点营运车辆联网联控系统提供的监管手段，实施联合监管。
明示主体的整句履行义务
-/
def check_00d78b626194_11 : Rule :=
  ⟨"交通运输、公安、应急管理部门", "交通运输、公安、应急管理部门", "", "利用重点营运车辆联网联控系统提供的监管手段，实施联合监管", .duty⟩
theorem rule_00d78b626194_11 (e : Evidence) :
    review check_00d78b626194_11 e = outcome check_00d78b626194_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_00d78b626194_11.context = .yes ∧ e.party check_00d78b626194_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_00d78b626194_11.action = .yes ∧ qualification check_00d78b626194_11 e = .yes :=
  review_iff check_00d78b626194_11 e
example : tests check_00d78b626194_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第一百零二条（节选）　上级公安机关交通管理部门应当对下级公安机关交通管理部门的执法活动进行监督。
明示主体的整句履行义务
-/
def check_00d78b626194_102 : Rule :=
  ⟨"上级公安机关交通管理部门", "上级公安机关交通管理部门", "", "对下级公安机关交通管理部门的执法活动进行监督", .duty⟩
theorem rule_00d78b626194_102 (e : Evidence) :
    review check_00d78b626194_102 e = outcome check_00d78b626194_102.mode true ↔ e.sameEvent = true ∧
    e.applies check_00d78b626194_102.context = .yes ∧ e.party check_00d78b626194_102.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_00d78b626194_102.action = .yes ∧ qualification check_00d78b626194_102 e = .yes :=
  review_iff check_00d78b626194_102 e
example : tests check_00d78b626194_102 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省鼠疫预防和控制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d877970c9
原文节选
第十条（节选）　医疗机构应当设立预检分诊、发热门诊和隔离病房。
明示主体的整句履行义务
-/
def check_56fc0a052800_10 : Rule :=
  ⟨"医疗机构", "医疗机构", "", "设立预检分诊、发热门诊和隔离病房", .duty⟩
theorem rule_56fc0a052800_10 (e : Evidence) :
    review check_56fc0a052800_10 e = outcome check_56fc0a052800_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_56fc0a052800_10.context = .yes ∧ e.party check_56fc0a052800_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56fc0a052800_10.action = .yes ∧ qualification check_56fc0a052800_10 e = .yes :=
  review_iff check_56fc0a052800_10 e
example : tests check_56fc0a052800_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
