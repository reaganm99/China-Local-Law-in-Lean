import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文节选
第五十条（节选）　乡镇人民代表大会代表出席人民代表大会会议和执行代表职务时，所在单位必须给予时间保障，并按正常出勤对待，享受所在单位的工资和其他待遇。
当时履责分支核对
-/
def check_3763467d367c_50 : Rule := ⟨"乡镇人民代表大会代表出席人民代表大会会议和执行代表职务时", .atEvent, "所在单位", .duty, "给予时间保障，并按正常出勤对待，享受所在单位的工资和其他待遇"⟩
theorem rule_3763467d367c_50 (e : Evidence) :
    favorable (review check_3763467d367c_50 e) ↔ supported check_3763467d367c_50 e :=
  review_iff check_3763467d367c_50 e
example : tests check_3763467d367c_50 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海南省人民代表大会常务委员会人事任免规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018272bdd3a571e9
原文节选
第十九条（节选）　由省人大常委会任命的国家机关工作人员，任职机构名称改变的，应当提请省人大常委会重新任命；
条件履责分支核对
-/
def check_172da9795a45_19 : Rule := ⟨"由省人大常委会任命的国家机关工作人员，任职机构名称改变的", .caseFact, "", .duty, "提请省人大常委会重新任命"⟩
theorem rule_172da9795a45_19 (e : Evidence) :
    favorable (review check_172da9795a45_19 e) ↔ supported check_172da9795a45_19 e :=
  review_iff check_172da9795a45_19 e
example : tests check_172da9795a45_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海南省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ae9f2488
原文节选
第八条（节选）　常委会组成人员一年内缺席时间超过全年会议总天数一半以上的，或者有其他原因难以履行职责的，可以依法辞去常委会组成人员职务。
条件授权分支核对
-/
def check_b046d4df3410_8 : Rule := ⟨"常委会组成人员一年内缺席时间超过全年会议总天数一半以上的，或者有其他原因难以履行职责的", .caseFact, "", .permission, "依法辞去常委会组成人员职务"⟩
theorem rule_b046d4df3410_8 (e : Evidence) :
    favorable (review check_b046d4df3410_8 e) ↔ supported check_b046d4df3410_8 e :=
  review_iff check_b046d4df3410_8 e
example : tests check_b046d4df3410_8 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128665d022528
原文节选
第六条（节选）　省人大常委会举行会议前，可以根据审议议题，邀请相关的省人大代表列席，并将审议议题提前通知列席会议的代表。
事前授权分支核对
-/
def check_fcd7e591397f_6 : Rule := ⟨"省人大常委会举行会议前", .before, "", .permission, "根据审议议题，邀请相关的省人大代表列席，并将审议议题提前通知列席会议的代表"⟩
theorem rule_fcd7e591397f_6 (e : Evidence) :
    favorable (review check_fcd7e591397f_6 e) ↔ supported check_fcd7e591397f_6 e :=
  review_iff check_fcd7e591397f_6 e
example : tests check_fcd7e591397f_6 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第五十六条（节选）　因受时间限制，未能在大会上发言的，可以作书面发言。
条件授权分支核对
-/
def check_0b5ffb63b6d9_56 : Rule := ⟨"因受时间限制，未能在大会上发言的", .caseFact, "", .permission, "作书面发言"⟩
theorem rule_0b5ffb63b6d9_56 (e : Evidence) :
    favorable (review check_0b5ffb63b6d9_56 e) ↔ supported check_0b5ffb63b6d9_56 e :=
  review_iff check_0b5ffb63b6d9_56 e
example : tests check_0b5ffb63b6d9_56 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海南省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018272b5cc045921
原文节选
第十一条（节选）　企业因配合环境保护、城市规划、道路建设或者其他城市建设项目，致使其生产经营活动受到影响的，政府及其有关部门应当依法给予相应补偿。
条件履责分支核对
-/
def check_a1b660aa61e4_11 : Rule := ⟨"企业因配合环境保护、城市规划、道路建设或者其他城市建设项目，致使其生产经营活动受到影响的", .caseFact, "政府及其有关部门", .duty, "依法给予相应补偿"⟩
theorem rule_a1b660aa61e4_11 (e : Evidence) :
    favorable (review check_a1b660aa61e4_11 e) ↔ supported check_a1b660aa61e4_11 e :=
  review_iff check_a1b660aa61e4_11 e
example : tests check_a1b660aa61e4_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海南省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280510c446b9
原文节选
第四十条（节选）　县级以上人民政府及相关行政主管部门，在授予企业或者企业经营者涉及社会责任、生产经营管理荣誉称号时，应当将企业实行民主管理的情况作为评选依据之一。
当时履责分支核对
-/
def check_3d9a3046d31d_40 : Rule := ⟨"县级以上人民政府及相关行政主管部门，在授予企业或者企业经营者涉及社会责任、生产经营管理荣誉称号时", .atEvent, "", .duty, "将企业实行民主管理的情况作为评选依据之一"⟩
theorem rule_3d9a3046d31d_40 (e : Evidence) :
    favorable (review check_3d9a3046d31d_40 e) ↔ supported check_3d9a3046d31d_40 e :=
  review_iff check_3d9a3046d31d_40 e
example : tests check_3d9a3046d31d_40 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第四十四条（节选）　拟提请省人大常委会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常委会法制工作机构可以对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_f96c7ddec92d_44 : Rule := ⟨"拟提请省人大常委会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常委会法制工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_f96c7ddec92d_44 (e : Evidence) :
    favorable (review check_f96c7ddec92d_44 e) ↔ supported check_f96c7ddec92d_44 e :=
  review_iff check_f96c7ddec92d_44 e
example : tests check_f96c7ddec92d_44 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第四十九条（节选）　省人大常委会认为审议的地方性法规案，需要提请省人民代表大会审议的，应当决定提请省人民代表大会审议。
条件履责分支核对
-/
def check_f96c7ddec92d_49 : Rule := ⟨"省人大常委会认为审议的地方性法规案，需要提请省人民代表大会审议的", .caseFact, "", .duty, "决定提请省人民代表大会审议"⟩
theorem rule_f96c7ddec92d_49 (e : Evidence) :
    favorable (review check_f96c7ddec92d_49 e) ↔ supported check_f96c7ddec92d_49 e :=
  review_iff check_f96c7ddec92d_49 e
example : tests check_f96c7ddec92d_49 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第六十条（节选）　省人大常委会审查认为报请批准的自治条例、单行条例不违背法律或者行政法规的基本原则，与宪法和民族区域自治法的规定以及其他有关法律、行政法规专门就民族自治地方所作的规定不抵触的，应当予以批准；
条件履责分支核对
-/
def check_f96c7ddec92d_60 : Rule := ⟨"省人大常委会审查认为报请批准的自治条例、单行条例不违背法律或者行政法规的基本原则，与宪法和民族区域自治法的规定以及其他有关法律、行政法规专门就民族自治地方所作的规定不抵触的", .caseFact, "", .duty, "予以批准"⟩
theorem rule_f96c7ddec92d_60 (e : Evidence) :
    favorable (review check_f96c7ddec92d_60 e) ↔ supported check_f96c7ddec92d_60 e :=
  review_iff check_f96c7ddec92d_60 e
example : tests check_f96c7ddec92d_60 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海南省华侨捐赠公益事业若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f623cb3674
原文节选
第二条（节选）　在发生自然灾害或者捐赠人要求县级以上人民政府及其部门作为受赠人时，县级以上人民政府及其部门可以接受捐赠，并依照《中华人民共和国公益事业捐赠法》和本规定对捐赠财产进行管理。
当时授权分支核对
-/
def check_cd9f468901c0_2 : Rule := ⟨"在发生自然灾害或者捐赠人要求县级以上人民政府及其部门作为受赠人时", .atEvent, "县级以上人民政府及其部门", .permission, "接受捐赠，并依照《中华人民共和国公益事业捐赠法》和本规定对捐赠财产进行管理"⟩
theorem rule_cd9f468901c0_2 (e : Evidence) :
    favorable (review check_cd9f468901c0_2 e) ↔ supported check_cd9f468901c0_2 e :=
  review_iff check_cd9f468901c0_2 e
example : tests check_cd9f468901c0_2 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019391e4ffe20eb6
原文节选
第二十四条（节选）　法制工作机构和相关专工委对规范性文件进行审查时，可以通过座谈会、论证会、书面征求意见或者委托第三方研究等形式，充分听取有关国家机关、社会组织、企业事业单位、基层立法联系点、人大代表、专家学者以及利益相关方的意见。
当时授权分支核对
-/
def check_df5c3177541b_24 : Rule := ⟨"法制工作机构和相关专工委对规范性文件进行审查时", .atEvent, "", .permission, "通过座谈会、论证会、书面征求意见或者委托第三方研究等形式，充分听取有关国家机关、社会组织、企业事业单位、基层立法联系点、人大代表、专家学者以及利益相关方的意见"⟩
theorem rule_df5c3177541b_24 (e : Evidence) :
    favorable (review check_df5c3177541b_24 e) ↔ supported check_df5c3177541b_24 e :=
  review_iff check_df5c3177541b_24 e
example : tests check_df5c3177541b_24 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019391e4ffe20eb6
原文节选
第二十六条（节选）　法制工作机构和相关专工委对规范性文件进行审查，存在较大意见分歧的，应当进行沟通研究。
条件履责分支核对
-/
def check_df5c3177541b_26 : Rule := ⟨"法制工作机构和相关专工委对规范性文件进行审查，存在较大意见分歧的", .caseFact, "", .duty, "进行沟通研究"⟩
theorem rule_df5c3177541b_26 (e : Evidence) :
    favorable (review check_df5c3177541b_26 e) ↔ supported check_df5c3177541b_26 e :=
  review_iff check_df5c3177541b_26 e
example : tests check_df5c3177541b_26 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019391e4ffe20eb6
原文节选
第二十八条（节选）　对规范性文件进行审查，发现规范性文件存在与党中央决策部署不相符或者与国家改革方向不一致问题的，应当提出审查意见。
条件履责分支核对
-/
def check_df5c3177541b_28 : Rule := ⟨"对规范性文件进行审查，发现规范性文件存在与党中央决策部署不相符或者与国家改革方向不一致问题的", .caseFact, "", .duty, "提出审查意见"⟩
theorem rule_df5c3177541b_28 (e : Evidence) :
    favorable (review check_df5c3177541b_28 e) ↔ supported check_df5c3177541b_28 e :=
  review_iff check_df5c3177541b_28 e
example : tests check_df5c3177541b_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019391e4ffe20eb6
原文节选
第三十四条（节选）　制定机关收到审查意见后逾期未报送书面处理意见的，法制工作机构可以向制定机关发函督促或者约谈制定机关有关负责人，要求制定机关限期报送书面处理意见。
条件授权分支核对
-/
def check_df5c3177541b_34 : Rule := ⟨"制定机关收到审查意见后逾期未报送书面处理意见的", .caseFact, "法制工作机构", .permission, "向制定机关发函督促或者约谈制定机关有关负责人，要求制定机关限期报送书面处理意见"⟩
theorem rule_df5c3177541b_34 (e : Evidence) :
    favorable (review check_df5c3177541b_34 e) ↔ supported check_df5c3177541b_34 e :=
  review_iff check_df5c3177541b_34 e
example : tests check_df5c3177541b_34 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海南省城镇从业人员生育保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fdb23c0334d03
原文节选
第二十三条（节选）　用人单位未按本条例规定参加生育保险或者参加后又中断缴纳生育保险费的，其从业人员应当享受的生育保险待遇由用人单位承担或者补足。
条件履责分支核对
-/
def check_fb8c9920aa3f_23 : Rule := ⟨"用人单位未按本条例规定参加生育保险或者参加后又中断缴纳生育保险费的", .caseFact, "其从业人员", .duty, "享受的生育保险待遇由用人单位承担或者补足"⟩
theorem rule_fb8c9920aa3f_23 (e : Evidence) :
    favorable (review check_fb8c9920aa3f_23 e) ↔ supported check_fb8c9920aa3f_23 e :=
  review_iff check_fb8c9920aa3f_23 e
example : tests check_fb8c9920aa3f_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海南省大数据开发应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd8bb2b814a5e
原文节选
第三十九条（节选）　依法获取的各类数据经处理无法识别特定数据提供者且不能复原的，或经过特定数据提供者明确授权的，可以交易、交换或者以其他方式开发应用。
条件授权分支核对
-/
def check_9693e8ff41f2_39 : Rule := ⟨"依法获取的各类数据经处理无法识别特定数据提供者且不能复原的，或经过特定数据提供者明确授权的", .caseFact, "", .permission, "交易、交换或者以其他方式开发应用"⟩
theorem rule_9693e8ff41f2_39 (e : Evidence) :
    favorable (review check_9693e8ff41f2_39 e) ↔ supported check_9693e8ff41f2_39 e :=
  review_iff check_9693e8ff41f2_39 e
example : tests check_9693e8ff41f2_39 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海南省妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841ddc75160357
原文节选
第三十一条（节选）　妇女在其合法权益受到侵害时，可以向各级妇女儿童工作委员会、妇女组织和有关部门投诉，或者依法申请调解、仲裁或者依法向人民法院提起诉讼。
当时授权分支核对
-/
def check_ca28d14acef3_31 : Rule := ⟨"妇女在其合法权益受到侵害时", .atEvent, "", .permission, "向各级妇女儿童工作委员会、妇女组织和有关部门投诉，或者依法申请调解、仲裁或者依法向人民法院提起诉讼"⟩
theorem rule_ca28d14acef3_31 (e : Evidence) :
    favorable (review check_ca28d14acef3_31 e) ↔ supported check_ca28d14acef3_31 e :=
  review_iff check_ca28d14acef3_31 e
example : tests check_ca28d14acef3_31 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海南省宗教事务管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185098c16b37db2
原文节选
第六条（节选）　宗教团体和寺院、宫观、清真寺、教堂（以下称寺观教堂）开展培养宗教教职人员教育培训，学习时间在三个月以内的，应当在开展教育培训前将培训内容、人数、地点、授课人员等情况报告县级以上宗教事务部门。
条件履责分支核对
-/
def check_01f12d90b26e_6 : Rule := ⟨"宗教团体和寺院、宫观、清真寺、教堂（以下称寺观教堂）开展培养宗教教职人员教育培训，学习时间在三个月以内的", .caseFact, "", .duty, "在开展教育培训前将培训内容、人数、地点、授课人员等情况报告县级以上宗教事务部门"⟩
theorem rule_01f12d90b26e_6 (e : Evidence) :
    favorable (review check_01f12d90b26e_6 e) ↔ supported check_01f12d90b26e_6 e :=
  review_iff check_01f12d90b26e_6 e
example : tests check_01f12d90b26e_6 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文节选
第九条（节选）　人大常委会听取和审议专项工作报告25日前，有关专门委员会或者人大常委会有关工作机构应当将视察、调查研究中发现的问题以及有关国家机关、社会组织、人大代表、人民群众等方面对该项工作的意见进行汇总，交由报告机关研究，并在专项工作报告中作出说明或者提出相应的处理意见。
事前履责分支核对
-/
def check_2bb9efee1002_9 : Rule := ⟨"人大常委会听取和审议专项工作报告25日前", .before, "有关专门委员会或者人大常委会有关工作机构", .duty, "将视察、调查研究中发现的问题以及有关国家机关、社会组织、人大代表、人民群众等方面对该项工作的意见进行汇总，交由报告机关研究，并在专项工作报告中作出说明或者提出相应的处理意见"⟩
theorem rule_2bb9efee1002_9 (e : Evidence) :
    favorable (review check_2bb9efee1002_9 e) ↔ supported check_2bb9efee1002_9 e :=
  review_iff check_2bb9efee1002_9 e
example : tests check_2bb9efee1002_9 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685863d821dab
原文节选
第二十七条（节选）　在法定期限内未对支付令提出异议，又拒不执行支付令的，工会可以依法申请人民法院强制执行。
条件授权分支核对
-/
def check_b30070b3e33a_27 : Rule := ⟨"在法定期限内未对支付令提出异议，又拒不执行支付令的", .caseFact, "工会", .permission, "依法申请人民法院强制执行"⟩
theorem rule_b30070b3e33a_27 (e : Evidence) :
    favorable (review check_b30070b3e33a_27 e) ↔ supported check_b30070b3e33a_27 e :=
  review_iff check_b30070b3e33a_27 e
example : tests check_b30070b3e33a_27 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文节选
第二十九条（节选）　采购人认为中标供应商的报价高于市场平均价格的，可以与中标供应商通过网上议价就价格优惠再次进行谈判、询价，或者通过网上竞价方式，在不限于原中标供应商资格名单的范围内确定成交供应商。
条件授权分支核对
-/
def check_fcd4a79e07d1_29 : Rule := ⟨"采购人认为中标供应商的报价高于市场平均价格的", .caseFact, "", .permission, "与中标供应商通过网上议价就价格优惠再次进行谈判、询价，或者通过网上竞价方式，在不限于原中标供应商资格名单的范围内确定成交供应商"⟩
theorem rule_fcd4a79e07d1_29 (e : Evidence) :
    favorable (review check_fcd4a79e07d1_29 e) ↔ supported check_fcd4a79e07d1_29 e :=
  review_iff check_fcd4a79e07d1_29 e
example : tests check_fcd4a79e07d1_29 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869fc07288e
原文节选
第三十三条（节选）　教师对申诉处理决定不服的，属于行政复议、行政诉讼受案范围的，可以依法申请行政复议或者提起行政诉讼。
条件授权分支核对
-/
def check_bc78baa2e6bb_33 : Rule := ⟨"教师对申诉处理决定不服的，属于行政复议、行政诉讼受案范围的", .caseFact, "", .permission, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_bc78baa2e6bb_33 (e : Evidence) :
    favorable (review check_bc78baa2e6bb_33 e) ↔ supported check_bc78baa2e6bb_33 e :=
  review_iff check_bc78baa2e6bb_33 e
example : tests check_bc78baa2e6bb_33 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国海域使用管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d1eca909757e
原文节选
第二十条（节选）　以招标、拍卖、挂牌方式出让海域使用权成交的，自然资源和规划主管部门应当向中标人、竞得人下达《中标通知书》或者《成交确认书》，并将成交结果进行公示。
条件履责分支核对
-/
def check_8cd26a304bbc_20 : Rule := ⟨"以招标、拍卖、挂牌方式出让海域使用权成交的", .caseFact, "自然资源和规划主管部门", .duty, "向中标人、竞得人下达《中标通知书》或者《成交确认书》，并将成交结果进行公示"⟩
theorem rule_8cd26a304bbc_20 (e : Evidence) :
    favorable (review check_8cd26a304bbc_20 e) ↔ supported check_8cd26a304bbc_20 e :=
  review_iff check_8cd26a304bbc_20 e
example : tests check_8cd26a304bbc_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee20c92dea
原文节选
第十三条（节选）　经营者经营需要开封调试的商品的，消费者付款后，应当按照消费者的要求当场开封调试。
事后履责分支核对
-/
def check_f748abf5ed92_13 : Rule := ⟨"经营者经营需要开封调试的商品的，消费者付款后", .after, "", .duty, "按照消费者的要求当场开封调试"⟩
theorem rule_f748abf5ed92_13 (e : Evidence) :
    favorable (review check_f748abf5ed92_13 e) ↔ supported check_f748abf5ed92_13 e :=
  review_iff check_f748abf5ed92_13 e
example : tests check_f748abf5ed92_13 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海南省散居少数民族权益保障规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6e2873750
原文节选
第四条（节选）　县级以上人民政府在编制预算时，应当安排散居少数民族工作经费，用于民族工作部门开展散居少数民族工作。
当时履责分支核对
-/
def check_3922394558f4_4 : Rule := ⟨"县级以上人民政府在编制预算时", .atEvent, "", .duty, "安排散居少数民族工作经费，用于民族工作部门开展散居少数民族工作"⟩
theorem rule_3922394558f4_4 (e : Evidence) :
    favorable (review check_3922394558f4_4 e) ↔ supported check_3922394558f4_4 e :=
  review_iff check_3922394558f4_4 e
example : tests check_3922394558f4_4 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海南省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b349a0095c1b
原文节选
第十条（节选）　公民、法人和其他组织使用未定级不可移动文物的，所在地市、县（区）、自治县人民政府文物行政部门应当与所有人、使用人签订文物保护责任书并公示，明确使用文物及其附属物的安全、保养和修缮责任。
条件履责分支核对
-/
def check_de2f62edfbfe_10 : Rule := ⟨"公民、法人和其他组织使用未定级不可移动文物的", .caseFact, "所在地市、县（区）、自治县人民政府文物行政部门", .duty, "与所有人、使用人签订文物保护责任书并公示，明确使用文物及其附属物的安全、保养和修缮责任"⟩
theorem rule_de2f62edfbfe_10 (e : Evidence) :
    favorable (review check_de2f62edfbfe_10 e) ↔ supported check_de2f62edfbfe_10 e :=
  review_iff check_de2f62edfbfe_10 e
example : tests check_de2f62edfbfe_10 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文节选
第三十一条（节选）　在一次性投票选举中，被选人获得两个或者两个以上职位选票的，应当分别计算；
条件履责分支核对
-/
def check_95be9d924bec_31 : Rule := ⟨"在一次性投票选举中，被选人获得两个或者两个以上职位选票的", .caseFact, "", .duty, "分别计算"⟩
theorem rule_95be9d924bec_31 (e : Evidence) :
    favorable (review check_95be9d924bec_31 e) ↔ supported check_95be9d924bec_31 e :=
  review_iff check_95be9d924bec_31 e
example : tests check_95be9d924bec_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文节选
第三十七条（节选）　村民委员会选举结束后，村民选举委员会应当封存选票，并及时建立包括本村选举实施方案、村民选举委员会成员名单、选民登记册、候选人名单、选票和委托投票书、选举结果报告单、新当选的村民委员会成员名单、选举公告等选举工作档案，交由乡镇人民政府保管。
事后履责分支核对
-/
def check_95be9d924bec_37 : Rule := ⟨"村民委员会选举结束后", .after, "村民选举委员会", .duty, "封存选票，并及时建立包括本村选举实施方案、村民选举委员会成员名单、选民登记册、候选人名单、选票和委托投票书、选举结果报告单、新当选的村民委员会成员名单、选举公告等选举工作档案，交由乡镇人民政府保管"⟩
theorem rule_95be9d924bec_37 (e : Evidence) :
    favorable (review check_95be9d924bec_37 e) ↔ supported check_95be9d924bec_37 e :=
  review_iff check_95be9d924bec_37 e
example : tests check_95be9d924bec_37 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d56e2c927a1
原文节选
第四十四条（节选）　在可能发生直接危及人身安全的台风、暴雨等气象灾害和山体崩塌、滑坡、泥石流等地质灾害或者县级以上人民政府依法决定采取分洪、泄洪措施等紧急情况时，市、县、自治县人民政府应当结合本地区实际，合理确定人员转移的具体范围和时间，并向社会发布紧急转移通告。
当时履责分支核对
-/
def check_8dff7c4621df_44 : Rule := ⟨"在可能发生直接危及人身安全的台风、暴雨等气象灾害和山体崩塌、滑坡、泥石流等地质灾害或者县级以上人民政府依法决定采取分洪、泄洪措施等紧急情况时", .atEvent, "市、县、自治县人民政府", .duty, "结合本地区实际，合理确定人员转移的具体范围和时间，并向社会发布紧急转移通告"⟩
theorem rule_8dff7c4621df_44 (e : Evidence) :
    favorable (review check_8dff7c4621df_44 e) ↔ supported check_8dff7c4621df_44 e :=
  review_iff check_8dff7c4621df_44 e
example : tests check_8dff7c4621df_44 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海南省生态环境监测和评价规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a100e48d2506e
原文节选
第十三条（节选）　省人民政府其他有关部门发布的信息中涉及生态环境质量监测和评价内容的，应当与省人民政府生态环境主管部门协商一致，或者采用省人民政府生态环境主管部门统一发布的生态环境质量监测和评价信息。
条件履责分支核对
-/
def check_764739cdae21_13 : Rule := ⟨"省人民政府其他有关部门发布的信息中涉及生态环境质量监测和评价内容的", .caseFact, "", .duty, "与省人民政府生态环境主管部门协商一致，或者采用省人民政府生态环境主管部门统一发布的生态环境质量监测和评价信息"⟩
theorem rule_764739cdae21_13 (e : Evidence) :
    favorable (review check_764739cdae21_13 e) ↔ supported check_764739cdae21_13 e :=
  review_iff check_764739cdae21_13 e
example : tests check_764739cdae21_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第七十条（节选）　对本条例第六十九条中规定的矿产资源破坏价值难以认定的，自然资源主管部门可以组织或者委托具有相应资质的鉴定机构对矿产资源破坏价值进行鉴定，并按照鉴定结果认定矿产资源破坏价值。
条件授权分支核对
-/
def check_06c0be1e6aae_70 : Rule := ⟨"对本条例第六十九条中规定的矿产资源破坏价值难以认定的", .caseFact, "自然资源主管部门", .permission, "组织或者委托具有相应资质的鉴定机构对矿产资源破坏价值进行鉴定，并按照鉴定结果认定矿产资源破坏价值"⟩
theorem rule_06c0be1e6aae_70 (e : Evidence) :
    favorable (review check_06c0be1e6aae_70 e) ↔ supported check_06c0be1e6aae_70 e :=
  review_iff check_06c0be1e6aae_70 e
example : tests check_06c0be1e6aae_70 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海南省社会保障卡一卡通服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f12af43ad68a3
原文节选
第十六条（节选）　县级以上人民政府人力资源社会保障部门和其他有关部门、社会保障卡一卡通合作金融机构及其工作人员，在社会保障卡一卡通服务管理过程中给持卡人或者其他利害关系人造成经济损失的，应当依法予以赔偿。
条件履责分支核对
-/
def check_9df6b84a995e_16 : Rule := ⟨"县级以上人民政府人力资源社会保障部门和其他有关部门、社会保障卡一卡通合作金融机构及其工作人员，在社会保障卡一卡通服务管理过程中给持卡人或者其他利害关系人造成经济损失的", .caseFact, "", .duty, "依法予以赔偿"⟩
theorem rule_9df6b84a995e_16 (e : Evidence) :
    favorable (review check_9df6b84a995e_16 e) ↔ supported check_9df6b84a995e_16 e :=
  review_iff check_9df6b84a995e_16 e
example : tests check_9df6b84a995e_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海南省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a2f4b4e118ea
原文节选
第二十三条（节选）　省级自然保护区需要设立为国家级自然保护区或者市县级自然保护区需要设立为省级自然保护区、国家级自然保护区的，应当按照国家和本条例规定的设立相应自然保护区的审批程序重新报批。
条件履责分支核对
-/
def check_91fccf5c65b4_23 : Rule := ⟨"省级自然保护区需要设立为国家级自然保护区或者市县级自然保护区需要设立为省级自然保护区、国家级自然保护区的", .caseFact, "", .duty, "按照国家和本条例规定的设立相应自然保护区的审批程序重新报批"⟩
theorem rule_91fccf5c65b4_23 (e : Evidence) :
    favorable (review check_91fccf5c65b4_23 e) ↔ supported check_91fccf5c65b4_23 e :=
  review_iff check_91fccf5c65b4_23 e
example : tests check_91fccf5c65b4_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文节选
第四十六条（节选）　当事人一方不履行集体合同义务，或履行义务不符合集体合同约定的，应当承担继续履行、采取补救措施或者赔偿损失等违约责任。
条件履责分支核对
-/
def check_c4ae13643224_46 : Rule := ⟨"当事人一方不履行集体合同义务，或履行义务不符合集体合同约定的", .caseFact, "", .duty, "承担继续履行、采取补救措施或者赔偿损失等违约责任"⟩
theorem rule_c4ae13643224_46 (e : Evidence) :
    favorable (review check_c4ae13643224_46 e) ↔ supported check_c4ae13643224_46 e :=
  review_iff check_c4ae13643224_46 e
example : tests check_c4ae13643224_46 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba87a760680e
原文节选
第十七条（节选）　因划定或者调整饮用水水源保护区及准保护区，对饮用水水源保护区及准保护区内公民、法人或者其他组织的合法权益造成损害的，相关人民政府应当依法予以补偿。
条件履责分支核对
-/
def check_b5843ebd5bd0_17 : Rule := ⟨"因划定或者调整饮用水水源保护区及准保护区，对饮用水水源保护区及准保护区内公民、法人或者其他组织的合法权益造成损害的", .caseFact, "相关人民政府", .duty, "依法予以补偿"⟩
theorem rule_b5843ebd5bd0_17 (e : Evidence) :
    favorable (review check_b5843ebd5bd0_17 e) ↔ supported check_b5843ebd5bd0_17 e :=
  review_iff check_b5843ebd5bd0_17 e
example : tests check_b5843ebd5bd0_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
