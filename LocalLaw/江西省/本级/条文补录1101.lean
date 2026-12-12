import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《江西省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4de32681496
原文节选
第二十条（节选）　管理专利工作的部门以及发展改革、教育、科技等部门应当完善专利技术转移机制，指导高等院校、科研机构与企业之间加强专利技术的转移和许可使用。
并列两项任务
-/
def check_a0df11f840b3_20 : Rule := ⟨"管理专利工作的部门以及发展改革、教育、科技等部门", "完善专利技术转移机制", "指导高等院校、科研机构与企业之间加强专利技术的转移和许可使用", []⟩
theorem rule_a0df11f840b3_20 (x : Record) :
    review check_a0df11f840b3_20 x = .missing ↔ gap check_a0df11f840b3_20 x :=
  missing_iff check_a0df11f840b3_20 x
example : tests check_a0df11f840b3_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc123f493418
原文节选
第三十九条（节选）　中医药科研机构、高等院校、医疗机构和中医药企业以及科技人员应当运用现代科学技术和传统中医药研究方法，建立健全适合中医药发展的评价体系，开展中医药科学研究。
并列三项任务
-/
def check_6d8b49744c72_39 : Rule := ⟨"中医药科研机构、高等院校、医疗机构和中医药企业以及科技人员", "运用现代科学技术和传统中医药研究方法", "建立健全适合中医药发展的评价体系", ["开展中医药科学研究"]⟩
theorem rule_6d8b49744c72_39 (x : Record) :
    review check_6d8b49744c72_39 x = .missing ↔ gap check_6d8b49744c72_39 x :=
  missing_iff check_6d8b49744c72_39 x
example : tests check_6d8b49744c72_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省井冈山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d4763d0b1d
原文节选
第十三条（节选）　井冈山管理局应当建立健全环境保护、动植物保护、革命旧址旧居保护、有害生物防治、森林防火、水土保持、地质灾害防治等风景名胜资源保护的各项管理制度，组织落实保护责任。
并列两项任务
-/
def check_764ab554921e_13 : Rule := ⟨"井冈山管理局", "建立健全环境保护、动植物保护、革命旧址旧居保护、有害生物防治、森林防火、水土保持、地质灾害防治等风景名胜资源保护的各项管理制度", "组织落实保护责任", []⟩
theorem rule_764ab554921e_13 (x : Record) :
    review check_764ab554921e_13 x = .missing ↔ gap check_764ab554921e_13 x :=
  missing_iff check_764ab554921e_13 x
example : tests check_764ab554921e_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864a6709ac0025
原文节选
第十六条（节选）　省、设区的市人民政府应当加强人力资源服务行业人才队伍建设，制定实施人力资源服务业领军人才培养计划，加大人力资源服务业人才培养与引进力度。
并列三项任务
-/
def check_c2c209d22cd7_16 : Rule := ⟨"省、设区的市人民政府", "加强人力资源服务行业人才队伍建设", "制定实施人力资源服务业领军人才培养计划", ["加大人力资源服务业人才培养与引进力度"]⟩
theorem rule_c2c209d22cd7_16 (x : Record) :
    review check_c2c209d22cd7_16 x = .missing ↔ gap check_c2c209d22cd7_16 x :=
  missing_iff check_c2c209d22cd7_16 x
example : tests check_c2c209d22cd7_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864a6709ac0025
原文节选
第四十三条（节选）　协会登记管理机关和有关行业管理部门应当支持人力资源服务行业协会建设，加强对行业协会的监督管理，引导行业协会规范有序发展。
并列三项任务
-/
def check_c2c209d22cd7_43 : Rule := ⟨"协会登记管理机关和有关行业管理部门", "支持人力资源服务行业协会建设", "加强对行业协会的监督管理", ["引导行业协会规范有序发展"]⟩
theorem rule_c2c209d22cd7_43 (x : Record) :
    review check_c2c209d22cd7_43 x = .missing ↔ gap check_c2c209d22cd7_43 x :=
  missing_iff check_c2c209d22cd7_43 x
example : tests check_c2c209d22cd7_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文节选
第十四条（节选）　县级以上人民政府及有关机关应当建立健全知识产权快速协同保护机制及纠纷多元化解决机制，构建知识产权维权援助服务体系，优化知识产权行政保护与司法保护的衔接,依法实行知识产权侵权惩罚性赔偿制度，探索开展知识产权公益诉讼，加强新业态、新领域创新成果的知识产权保护，加大对反复侵权、恶意侵权等违法行为的查处力度。
并列六项任务
-/
def check_abfeea60a4d5_14 : Rule := ⟨"县级以上人民政府及有关机关", "建立健全知识产权快速协同保护机制及纠纷多元化解决机制", "构建知识产权维权援助服务体系", ["优化知识产权行政保护与司法保护的衔接,依法实行知识产权侵权惩罚性赔偿制度", "探索开展知识产权公益诉讼", "加强新业态、新领域创新成果的知识产权保护", "加大对反复侵权、恶意侵权等违法行为的查处力度"]⟩
theorem rule_abfeea60a4d5_14 (x : Record) :
    review check_abfeea60a4d5_14 x = .missing ↔ gap check_abfeea60a4d5_14 x :=
  missing_iff check_abfeea60a4d5_14 x
example : tests check_abfeea60a4d5_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省候鸟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f52a5835a77ad
原文节选
第十六条（节选）　候鸟迁徙通道沿线区域的县级以上人民政府及相关自然保护地管理机构应当采取森林植被恢复等措施，加强区域内候鸟栖息地保护和修复，保障候鸟栖息安全。
并列三项任务
-/
def check_8654a3aeaf9c_16 : Rule := ⟨"候鸟迁徙通道沿线区域的县级以上人民政府及相关自然保护地管理机构", "采取森林植被恢复等措施", "加强区域内候鸟栖息地保护和修复", ["保障候鸟栖息安全"]⟩
theorem rule_8654a3aeaf9c_16 (x : Record) :
    review check_8654a3aeaf9c_16 x = .missing ↔ gap check_8654a3aeaf9c_16 x :=
  missing_iff check_8654a3aeaf9c_16 x
example : tests check_8654a3aeaf9c_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62bfed9b0a4e
原文节选
第六条（节选）　工会、共青团、妇联、文联、社联、科协、残联等人民团体应当发挥各自优势，做好公共文化服务相关工作。
并列两项任务
-/
def check_4043d8a9983f_6 : Rule := ⟨"工会、共青团、妇联、文联、社联、科协、残联等人民团体", "发挥各自优势", "做好公共文化服务相关工作", []⟩
theorem rule_4043d8a9983f_6 (x : Record) :
    review check_4043d8a9983f_6 x = .missing ↔ gap check_4043d8a9983f_6 x :=
  missing_iff check_4043d8a9983f_6 x
example : tests check_4043d8a9983f_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第六条（节选）　县级以上人民政府及其有关部门应当建立健全公路行业科学技术创新机制，鼓励公路行业科学技术创新和先进专利的应用；
并列两项任务
-/
def check_831da815302e_6 : Rule := ⟨"县级以上人民政府及其有关部门", "建立健全公路行业科学技术创新机制", "鼓励公路行业科学技术创新和先进专利的应用", []⟩
theorem rule_831da815302e_6 (x : Record) :
    review check_831da815302e_6 x = .missing ↔ gap check_831da815302e_6 x :=
  missing_iff check_831da815302e_6 x
example : tests check_831da815302e_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文节选
第十一条（节选）　交通运输主管部门、交通运输综合执法机构应当加强对所属交通运输综合执法人员的教育和管理，提高交通运输综合执法人员的素质和行政执法水平。
并列两项任务
-/
def check_ce5dd1c93fb7_11 : Rule := ⟨"交通运输主管部门、交通运输综合执法机构", "加强对所属交通运输综合执法人员的教育和管理", "提高交通运输综合执法人员的素质和行政执法水平", []⟩
theorem rule_ce5dd1c93fb7_11 (x : Record) :
    review check_ce5dd1c93fb7_11 x = .missing ↔ gap check_ce5dd1c93fb7_11 x :=
  missing_iff check_ce5dd1c93fb7_11 x
example : tests check_ce5dd1c93fb7_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文节选
第十六条（节选）　农业农村主管部门、乡镇农机管理服务机构应当建立健全农业机械社会化服务网点，加强对农业机械的信息提供、技术咨询、人员培训、维修、承包等方面的服务和指导。
并列两项任务
-/
def check_da1a1e9ed21e_16 : Rule := ⟨"农业农村主管部门、乡镇农机管理服务机构", "建立健全农业机械社会化服务网点", "加强对农业机械的信息提供、技术咨询、人员培训、维修、承包等方面的服务和指导", []⟩
theorem rule_da1a1e9ed21e_16 (x : Record) :
    review check_da1a1e9ed21e_16 x = .missing ↔ gap check_da1a1e9ed21e_16 x :=
  missing_iff check_da1a1e9ed21e_16 x
example : tests check_da1a1e9ed21e_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省农田水利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd08e63e0b
原文节选
第十五条（节选）　省、设区的市人民政府应当做好中央财政重点支持区域的农田水利建设，发挥其在农田水利中的示范带动作用。
并列两项任务
-/
def check_be3134af0827_15 : Rule := ⟨"省、设区的市人民政府", "做好中央财政重点支持区域的农田水利建设", "发挥其在农田水利中的示范带动作用", []⟩
theorem rule_be3134af0827_15 (x : Record) :
    review check_be3134af0827_15 x = .missing ↔ gap check_be3134af0827_15 x :=
  missing_iff check_be3134af0827_15 x
example : tests check_be3134af0827_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad7b1493c06
原文节选
第七条（节选）　各级人力资源和社会保障主管部门应当公布举报电话，设置举报箱，设立举报接待室。
并列三项任务
-/
def check_03cd4416a7de_7 : Rule := ⟨"各级人力资源和社会保障主管部门", "公布举报电话", "设置举报箱", ["设立举报接待室"]⟩
theorem rule_03cd4416a7de_7 (x : Record) :
    review check_03cd4416a7de_7 x = .missing ↔ gap check_03cd4416a7de_7 x :=
  missing_iff check_03cd4416a7de_7 x
example : tests check_03cd4416a7de_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1aaa655215c0b
原文节选
第五条（节选）　监督检查部门应当加强监督检查协作联动，运用大数据、人工智能等现代信息技术，提高发现和查处不正当竞争行为的能力。
并列三项任务
-/
def check_d7b7cc1a341d_5 : Rule := ⟨"监督检查部门", "加强监督检查协作联动", "运用大数据、人工智能等现代信息技术", ["提高发现和查处不正当竞争行为的能力"]⟩
theorem rule_d7b7cc1a341d_5 (x : Record) :
    review check_d7b7cc1a341d_5 x = .missing ↔ gap check_d7b7cc1a341d_5 x :=
  missing_iff check_d7b7cc1a341d_5 x
example : tests check_d7b7cc1a341d_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701922d71d1f10f22
原文节选
第十六条（节选）　外事主管部门应当加强对外事干部和有关出国（境）团组及其人员的外事纪律、安全保密等教育，配合国家安全、保密行政管理等部门监督检查保密制度执行情况；
并列两项任务
-/
def check_a2d805f53855_16 : Rule := ⟨"外事主管部门", "加强对外事干部和有关出国（境）团组及其人员的外事纪律、安全保密等教育", "配合国家安全、保密行政管理等部门监督检查保密制度执行情况", []⟩
theorem rule_a2d805f53855_16 (x : Record) :
    review check_a2d805f53855_16 x = .missing ↔ gap check_a2d805f53855_16 x :=
  missing_iff check_a2d805f53855_16 x
example : tests check_a2d805f53855_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701922d71d1f10f22
原文节选
第二十三条（节选）　国家安全机关应当加强国家安全教育，开展有关反间谍安全防范的普法教育、风险警示教育、防范常识教育，指导国家机关、人民团体、企业事业单位和其他社会组织开展反间谍安全防范宣传教育培训工作；
并列三项任务
-/
def check_a2d805f53855_23 : Rule := ⟨"国家安全机关", "加强国家安全教育", "开展有关反间谍安全防范的普法教育、风险警示教育、防范常识教育", ["指导国家机关、人民团体、企业事业单位和其他社会组织开展反间谍安全防范宣传教育培训工作"]⟩
theorem rule_a2d805f53855_23 (x : Record) :
    review check_a2d805f53855_23 x = .missing ↔ gap check_a2d805f53855_23 x :=
  missing_iff check_a2d805f53855_23 x
example : tests check_a2d805f53855_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第六条（节选）　保险监督管理机构应当加强对校方责任保险及附加无过失责任保险、学生意外伤害保险承保及其理赔工作的监督管理，依法保护被保险人和投保人的权益。
并列两项任务
-/
def check_16bc05201aec_6 : Rule := ⟨"保险监督管理机构", "加强对校方责任保险及附加无过失责任保险、学生意外伤害保险承保及其理赔工作的监督管理", "依法保护被保险人和投保人的权益", []⟩
theorem rule_16bc05201aec_6 (x : Record) :
    review check_16bc05201aec_6 x = .missing ↔ gap check_16bc05201aec_6 x :=
  missing_iff check_16bc05201aec_6 x
example : tests check_16bc05201aec_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fef6c1f17
原文节选
第三十条（节选）　县级以上的地方各级人民代表大会常务委员会和乡镇人民代表大会应当建立健全联系代表制度，加强县级以上的地方各级人民代表大会常务委员会组成人员和乡镇人民代表大会主席、副主席同本级人民代表大会代表的联系，扩大代表对本级人民代表大会闭会期间活动的参与。
并列三项任务
-/
def check_edbfb52739d6_30 : Rule := ⟨"县级以上的地方各级人民代表大会常务委员会和乡镇人民代表大会", "建立健全联系代表制度", "加强县级以上的地方各级人民代表大会常务委员会组成人员和乡镇人民代表大会主席、副主席同本级人民代表大会代表的联系", ["扩大代表对本级人民代表大会闭会期间活动的参与"]⟩
theorem rule_edbfb52739d6_30 (x : Record) :
    review check_edbfb52739d6_30 x = .missing ↔ gap check_edbfb52739d6_30 x :=
  missing_iff check_edbfb52739d6_30 x
example : tests check_edbfb52739d6_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第三十二条（节选）　设区的市、县（市）人民政府应当开展城镇低效用地调查，制定城镇低效用地再开发计划。
并列两项任务
-/
def check_a99591739121_32 : Rule := ⟨"设区的市、县（市）人民政府", "开展城镇低效用地调查", "制定城镇低效用地再开发计划", []⟩
theorem rule_a99591739121_32 (x : Record) :
    review check_a99591739121_32 x = .missing ↔ gap check_a99591739121_32 x :=
  missing_iff check_a99591739121_32 x
example : tests check_a99591739121_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ebfae1df2
原文节选
第四条（节选）　各级人民政府及其教育行政部门和其他有关部门、学校以及其他教育机构应当履行《教师法》规定的职责，采取措施，保障教师的合法权益。
并列三项任务
-/
def check_653be1cb680f_4 : Rule := ⟨"各级人民政府及其教育行政部门和其他有关部门、学校以及其他教育机构", "履行《教师法》规定的职责", "采取措施", ["保障教师的合法权益"]⟩
theorem rule_653be1cb680f_4 (x : Record) :
    review check_653be1cb680f_4 x = .missing ↔ gap check_653be1cb680f_4 x :=
  missing_iff check_653be1cb680f_4 x
example : tests check_653be1cb680f_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ebfae1df2
原文节选
第二十三条（节选）　教师奖励基金组织应当制定章程，接受教育行政部门和其他有关部门的指导、监督。
并列两项任务
-/
def check_653be1cb680f_23 : Rule := ⟨"教师奖励基金组织", "制定章程", "接受教育行政部门和其他有关部门的指导、监督", []⟩
theorem rule_653be1cb680f_23 (x : Record) :
    review check_653be1cb680f_23 x = .missing ↔ gap check_653be1cb680f_23 x :=
  missing_iff check_653be1cb680f_23 x
example : tests check_653be1cb680f_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a74366094c
原文节选
第十六条（节选）　县级以上人民政府应当鼓励和促进各类节能服务机构发展，支持节能服务机构开展节能咨询、设计、评估、检测、审计、认证等服务；
并列两项任务
-/
def check_c18e0e5a40f5_16 : Rule := ⟨"县级以上人民政府", "鼓励和促进各类节能服务机构发展", "支持节能服务机构开展节能咨询、设计、评估、检测、审计、认证等服务", []⟩
theorem rule_c18e0e5a40f5_16 (x : Record) :
    review check_c18e0e5a40f5_16 x = .missing ↔ gap check_c18e0e5a40f5_16 x :=
  missing_iff check_c18e0e5a40f5_16 x
example : tests check_c18e0e5a40f5_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第七条（节选）　县级以上人民政府应当建立、健全道路交通安全管理工作的协调机制，统筹解决道路交通安全工作的有关事宜；
并列两项任务
-/
def check_618dfc6ecd17_7 : Rule := ⟨"县级以上人民政府", "建立、健全道路交通安全管理工作的协调机制", "统筹解决道路交通安全工作的有关事宜", []⟩
theorem rule_618dfc6ecd17_7 (x : Record) :
    review check_618dfc6ecd17_7 x = .missing ↔ gap check_618dfc6ecd17_7 x :=
  missing_iff check_618dfc6ecd17_7 x
example : tests check_618dfc6ecd17_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861c53520d8
原文节选
第三条（节选）　各级国家机关、社会团体、企业、事业单位应当保障少数民族公民和组织的合法权益，扶持和帮助少数民族地方发展经济和社会事业。
并列两项任务
-/
def check_6cb481994a2c_3 : Rule := ⟨"各级国家机关、社会团体、企业、事业单位", "保障少数民族公民和组织的合法权益", "扶持和帮助少数民族地方发展经济和社会事业", []⟩
theorem rule_6cb481994a2c_3 (x : Record) :
    review check_6cb481994a2c_3 x = .missing ↔ gap check_6cb481994a2c_3 x :=
  missing_iff check_6cb481994a2c_3 x
example : tests check_6cb481994a2c_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652b09ebf3ac8
原文节选
第十条（节选）　机关、团体、企业事业单位以及其他组织应当加强平安建设宣传和教育活动，普及平安建设知识。
并列两项任务
-/
def check_27be0a16f300_10 : Rule := ⟨"机关、团体、企业事业单位以及其他组织", "加强平安建设宣传和教育活动", "普及平安建设知识", []⟩
theorem rule_27be0a16f300_10 (x : Record) :
    review check_27be0a16f300_10 x = .missing ↔ gap check_27be0a16f300_10 x :=
  missing_iff check_27be0a16f300_10 x
example : tests check_27be0a16f300_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652b09ebf3ac8
原文节选
第三十条（节选）　县级以上人民政府应当加强对安全生产工作的领导，建立健全安全生产工作协调制度；
并列两项任务
-/
def check_27be0a16f300_30 : Rule := ⟨"县级以上人民政府", "加强对安全生产工作的领导", "建立健全安全生产工作协调制度", []⟩
theorem rule_27be0a16f300_30 (x : Record) :
    review check_27be0a16f300_30 x = .missing ↔ gap check_27be0a16f300_30 x :=
  missing_iff check_27be0a16f300_30 x
example : tests check_27be0a16f300_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652b09ebf3ac8
原文节选
第五十九条（节选）　省统筹协调机构应当建立健全平安建设公众评价机制，开展公众安全感和政法部门工作满意度的社会调查；
并列两项任务
-/
def check_27be0a16f300_59 : Rule := ⟨"省统筹协调机构", "建立健全平安建设公众评价机制", "开展公众安全感和政法部门工作满意度的社会调查", []⟩
theorem rule_27be0a16f300_59 (x : Record) :
    review check_27be0a16f300_59 x = .missing ↔ gap check_27be0a16f300_59 x :=
  missing_iff check_27be0a16f300_59 x
example : tests check_27be0a16f300_59 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省庐山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d2f92e61d60dc
原文节选
第四条（节选）　九江市人民政府应当加强对风景区保护、利用、管理和建设工作的领导，建立风景区工作协调和督导机制，研究解决风景区保护、利用、管理和建设中的重大问题。
并列三项任务
-/
def check_7ccb75805a56_4 : Rule := ⟨"九江市人民政府", "加强对风景区保护、利用、管理和建设工作的领导", "建立风景区工作协调和督导机制", ["研究解决风景区保护、利用、管理和建设中的重大问题"]⟩
theorem rule_7ccb75805a56_4 (x : Record) :
    review check_7ccb75805a56_4 x = .missing ↔ gap check_7ccb75805a56_4 x :=
  missing_iff check_7ccb75805a56_4 x
example : tests check_7ccb75805a56_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省征收土地管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803b7488c553ce
原文节选
第五条（节选）　设区的市、县（市、区）人民政府应当组织自然资源、财政、发展改革、住房和城乡建设、人力资源和社会保障、农业农村、林业、民政等部门以及乡（镇）人民政府、街道办事处制定征收土地工作方案，规范有序开展征收土地工作。
并列两项任务
-/
def check_d6a105acbdd2_5 : Rule := ⟨"设区的市、县（市、区）人民政府", "组织自然资源、财政、发展改革、住房和城乡建设、人力资源和社会保障、农业农村、林业、民政等部门以及乡（镇）人民政府、街道办事处制定征收土地工作方案", "规范有序开展征收土地工作", []⟩
theorem rule_d6a105acbdd2_5 (x : Record) :
    review check_d6a105acbdd2_5 x = .missing ↔ gap check_d6a105acbdd2_5 x :=
  missing_iff check_d6a105acbdd2_5 x
example : tests check_d6a105acbdd2_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省征收土地管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803b7488c553ce
原文节选
第九条（节选）　设区的市、县（市、区）人民政府应当建立健全征收土地档案管理制度，督促自然资源、人力资源和社会保障等有关部门按照征收土地档案管理制度的规定收集、整理、保管征收土地全过程中的各项资料。
并列两项任务
-/
def check_d6a105acbdd2_9 : Rule := ⟨"设区的市、县（市、区）人民政府", "建立健全征收土地档案管理制度", "督促自然资源、人力资源和社会保障等有关部门按照征收土地档案管理制度的规定收集、整理、保管征收土地全过程中的各项资料", []⟩
theorem rule_d6a105acbdd2_9 (x : Record) :
    review check_d6a105acbdd2_9 x = .missing ↔ gap check_d6a105acbdd2_9 x :=
  missing_iff check_d6a105acbdd2_9 x
example : tests check_d6a105acbdd2_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省数据应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73064dba1244
原文节选
第四十条（节选）　县级以上人民政府及其有关部门应当促进数字技术和服务业融合，加快数字社会建设，推动数据赋能民生服务业数字化转型，提高养老、抚幼、就业、体育等民生领域的数字化水平；
并列四项任务
-/
def check_bd71bb2d39e5_40 : Rule := ⟨"县级以上人民政府及其有关部门", "促进数字技术和服务业融合", "加快数字社会建设", ["推动数据赋能民生服务业数字化转型", "提高养老、抚幼、就业、体育等民生领域的数字化水平"]⟩
theorem rule_bd71bb2d39e5_40 (x : Record) :
    review check_bd71bb2d39e5_40 x = .missing ↔ gap check_bd71bb2d39e5_40 x :=
  missing_iff check_bd71bb2d39e5_40 x
example : tests check_bd71bb2d39e5_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853ccefe09085f
原文节选
第二十三条（节选）　生态环境主管部门应当加强对电磁辐射的监测和监督检查，依法查处电磁辐射污染环境的违法行为，保障公众健康。
并列三项任务
-/
def check_7afb6123e475_23 : Rule := ⟨"生态环境主管部门", "加强对电磁辐射的监测和监督检查", "依法查处电磁辐射污染环境的违法行为", ["保障公众健康"]⟩
theorem rule_7afb6123e475_23 (x : Record) :
    review check_7afb6123e475_23 x = .missing ↔ gap check_7afb6123e475_23 x :=
  missing_iff check_7afb6123e475_23 x
example : tests check_7afb6123e475_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853ccefe09085f
原文节选
第四十条（节选）　无线电领域有关行业协会应当制定行业规范，实行自律管理，组织开展职业道德教育和业务培训，推动无线电从业人员诚信建设，协助无线电管理机构维护无线电管理秩序。
并列五项任务
-/
def check_7afb6123e475_40 : Rule := ⟨"无线电领域有关行业协会", "制定行业规范", "实行自律管理", ["组织开展职业道德教育和业务培训", "推动无线电从业人员诚信建设", "协助无线电管理机构维护无线电管理秩序"]⟩
theorem rule_7afb6123e475_40 (x : Record) :
    review check_7afb6123e475_40 x = .missing ↔ gap check_7afb6123e475_40 x :=
  missing_iff check_7afb6123e475_40 x
example : tests check_7afb6123e475_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1cee34ec10278
原文节选
第三十条（节选）　相关行业组织应当发挥行业促进作用，协助本行业开展无障碍环境建设相关工作。
并列两项任务
-/
def check_5a223fca4f85_30 : Rule := ⟨"相关行业组织", "发挥行业促进作用", "协助本行业开展无障碍环境建设相关工作", []⟩
theorem rule_5a223fca4f85_30 (x : Record) :
    review check_5a223fca4f85_30 x = .missing ↔ gap check_5a223fca4f85_30 x :=
  missing_iff check_5a223fca4f85_30 x
example : tests check_5a223fca4f85_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第五条（节选）　关心下一代工作委员会应当组织动员广大老干部、老战士、老专家、老教师、老模范等参与学校教育教学活动，发挥榜样带动和教育引导作用。
并列两项任务
-/
def check_83579ad42747_5 : Rule := ⟨"关心下一代工作委员会", "组织动员广大老干部、老战士、老专家、老教师、老模范等参与学校教育教学活动", "发挥榜样带动和教育引导作用", []⟩
theorem rule_83579ad42747_5 (x : Record) :
    review check_83579ad42747_5 x = .missing ↔ gap check_83579ad42747_5 x :=
  missing_iff check_83579ad42747_5 x
example : tests check_83579ad42747_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第二十七条（节选）　居民委员会、村民委员会应当设置专人专岗负责未成年人保护工作，配备未成年人关爱服务场所并保障正常运行；
并列两项任务
-/
def check_83579ad42747_27 : Rule := ⟨"居民委员会、村民委员会", "设置专人专岗负责未成年人保护工作", "配备未成年人关爱服务场所并保障正常运行", []⟩
theorem rule_83579ad42747_27 (x : Record) :
    review check_83579ad42747_27 x = .missing ↔ gap check_83579ad42747_27 x :=
  missing_iff check_83579ad42747_27 x
example : tests check_83579ad42747_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第四十二条（节选）　新闻出版、教育、卫生健康、文化和旅游、网信等部门应当定期开展预防未成年人沉迷网络的宣传教育，监督网络产品和服务提供者履行预防未成年人沉迷网络的义务，指导家庭、学校、社会组织互相配合，采取科学、合理的方式对未成年人沉迷网络进行预防和干预。
并列四项任务
-/
def check_83579ad42747_42 : Rule := ⟨"新闻出版、教育、卫生健康、文化和旅游、网信等部门", "定期开展预防未成年人沉迷网络的宣传教育", "监督网络产品和服务提供者履行预防未成年人沉迷网络的义务", ["指导家庭、学校、社会组织互相配合", "采取科学、合理的方式对未成年人沉迷网络进行预防和干预"]⟩
theorem rule_83579ad42747_42 (x : Record) :
    review check_83579ad42747_42 x = .missing ↔ gap check_83579ad42747_42 x :=
  missing_iff check_83579ad42747_42 x
example : tests check_83579ad42747_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0dcfef3ae2
原文节选
第六条（节选）　省人民政府林业主管部门应当建立林木种质资源信息数据库，加强林木种质资源动态监测，定期公布本省重点保护和可供利用的林木种质资源名录。
并列三项任务
-/
def check_061885a49bbc_6 : Rule := ⟨"省人民政府林业主管部门", "建立林木种质资源信息数据库", "加强林木种质资源动态监测", ["定期公布本省重点保护和可供利用的林木种质资源名录"]⟩
theorem rule_061885a49bbc_6 (x : Record) :
    review check_061885a49bbc_6 x = .missing ↔ gap check_061885a49bbc_6 x :=
  missing_iff check_061885a49bbc_6 x
example : tests check_061885a49bbc_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0dcfef3ae2
原文节选
第十一条（节选）　省人民政府林业主管部门应当完善品种选育、审定工作的区域协作机制，促进林木良种选育和推广。
并列两项任务
-/
def check_061885a49bbc_11 : Rule := ⟨"省人民政府林业主管部门", "完善品种选育、审定工作的区域协作机制", "促进林木良种选育和推广", []⟩
theorem rule_061885a49bbc_11 (x : Record) :
    review check_061885a49bbc_11 x = .missing ↔ gap check_061885a49bbc_11 x :=
  missing_iff check_061885a49bbc_11 x
example : tests check_061885a49bbc_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176ac4b3fc93719
原文节选
第三十七条（节选）　省、设区的市人民政府标准化主管部门应当运用互联网等信息化手段，优化标准化工作办事流程，提供便利的标准文献信息查询等公共服务。
并列三项任务
-/
def check_21da0d8f9015_37 : Rule := ⟨"省、设区的市人民政府标准化主管部门", "运用互联网等信息化手段", "优化标准化工作办事流程", ["提供便利的标准文献信息查询等公共服务"]⟩
theorem rule_21da0d8f9015_37 (x : Record) :
    review check_21da0d8f9015_37 x = .missing ↔ gap check_21da0d8f9015_37 x :=
  missing_iff check_21da0d8f9015_37 x
example : tests check_21da0d8f9015_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文节选
第三十八条（节选）　省、设区的市档案主管部门应当定期组织档案馆和其他档案保管单位开展红色档案调查工作，组织有关专家开展红色档案认定，指导建立红色档案专题目录和数据库。
并列三项任务
-/
def check_df63097d177b_38 : Rule := ⟨"省、设区的市档案主管部门", "定期组织档案馆和其他档案保管单位开展红色档案调查工作", "组织有关专家开展红色档案认定", ["指导建立红色档案专题目录和数据库"]⟩
theorem rule_df63097d177b_38 (x : Record) :
    review check_df63097d177b_38 x = .missing ↔ gap check_df63097d177b_38 x :=
  missing_iff check_df63097d177b_38 x
example : tests check_df63097d177b_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d702670b3c
原文节选
第二十五条（节选）　森林公园管理机构应当配合林业主管部门加强对森林公园内濒危、珍稀和具有独特观赏、科研、经济价值的野生动植物的保护，定期组织调查，建立管理档案；
并列三项任务
-/
def check_afc61c98027f_25 : Rule := ⟨"森林公园管理机构", "配合林业主管部门加强对森林公园内濒危、珍稀和具有独特观赏、科研、经济价值的野生动植物的保护", "定期组织调查", ["建立管理档案"]⟩
theorem rule_afc61c98027f_25 (x : Record) :
    review check_afc61c98027f_25 x = .missing ↔ gap check_afc61c98027f_25 x :=
  missing_iff check_afc61c98027f_25 x
example : tests check_afc61c98027f_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21c366b2a44a6
原文节选
第六条（节选）　民营经济组织应当加强内部监督和风险防控，完善治理结构和管理制度，提升合规经营管理水平。
并列三项任务
-/
def check_5d38638ae8f6_6 : Rule := ⟨"民营经济组织", "加强内部监督和风险防控", "完善治理结构和管理制度", ["提升合规经营管理水平"]⟩
theorem rule_5d38638ae8f6_6 (x : Record) :
    review check_5d38638ae8f6_6 x = .missing ↔ gap check_5d38638ae8f6_6 x :=
  missing_iff check_5d38638ae8f6_6 x
example : tests check_5d38638ae8f6_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183776ca66a3d78
原文节选
第四条（节选）　县级以上人民政府应当加强对气象灾害防御工作的领导，设立气象灾害防御协调机构，建立健全气象灾害防御工作的协调机制和责任制，完善气象灾害防御体系；
并列四项任务
-/
def check_161f3c56700e_4 : Rule := ⟨"县级以上人民政府", "加强对气象灾害防御工作的领导", "设立气象灾害防御协调机构", ["建立健全气象灾害防御工作的协调机制和责任制", "完善气象灾害防御体系"]⟩
theorem rule_161f3c56700e_4 (x : Record) :
    review check_161f3c56700e_4 x = .missing ↔ gap check_161f3c56700e_4 x :=
  missing_iff check_161f3c56700e_4 x
example : tests check_161f3c56700e_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183776ca66a3d78
原文节选
第二十二条（节选）　公安、交通运输、林业、能源、通信等部门和单位应当制定应对道路结冰、线路覆冰的防护方案，做好交通疏导、线路抢修等准备工作。
并列两项任务
-/
def check_161f3c56700e_22 : Rule := ⟨"公安、交通运输、林业、能源、通信等部门和单位", "制定应对道路结冰、线路覆冰的防护方案", "做好交通疏导、线路抢修等准备工作", []⟩
theorem rule_161f3c56700e_22 (x : Record) :
    review check_161f3c56700e_22 x = .missing ↔ gap check_161f3c56700e_22 x :=
  missing_iff check_161f3c56700e_22 x
example : tests check_161f3c56700e_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0fd4163de9
原文节选
第三十六条（节选）　县级人民政府应当组织交通运输、农业农村、应急管理、公安、生态环境等部门，依法查处乡镇自用船舶违法行为。
并列两项任务
-/
def check_44737141bb83_36 : Rule := ⟨"县级人民政府", "组织交通运输、农业农村、应急管理、公安、生态环境等部门", "依法查处乡镇自用船舶违法行为", []⟩
theorem rule_44737141bb83_36 (x : Record) :
    review check_44737141bb83_36 x = .missing ↔ gap check_44737141bb83_36 x :=
  missing_iff check_44737141bb83_36 x
example : tests check_44737141bb83_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0fd4163de9
原文节选
第四十三条（节选）　相关人民政府应当加强与长江江西段水上搜救协作，建立联动机制。
并列两项任务
-/
def check_44737141bb83_43 : Rule := ⟨"相关人民政府", "加强与长江江西段水上搜救协作", "建立联动机制", []⟩
theorem rule_44737141bb83_43 (x : Record) :
    review check_44737141bb83_43 x = .missing ↔ gap check_44737141bb83_43 x :=
  missing_iff check_44737141bb83_43 x
example : tests check_44737141bb83_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0fd4163de9
原文节选
第四十六条（节选）　县级以上人民政府及其有关部门应当采取有效措施，调整运输结构，推动大宗货物及中长距离货物运输向水运有序转移，推进公水、铁水、水水等多式联运，提高全省水路货运量占比；
并列五项任务
-/
def check_44737141bb83_46 : Rule := ⟨"县级以上人民政府及其有关部门", "采取有效措施", "调整运输结构", ["推动大宗货物及中长距离货物运输向水运有序转移", "推进公水、铁水、水水等多式联运", "提高全省水路货运量占比"]⟩
theorem rule_44737141bb83_46 (x : Record) :
    review check_44737141bb83_46 x = .missing ↔ gap check_44737141bb83_46 x :=
  missing_iff check_44737141bb83_46 x
example : tests check_44737141bb83_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省法制宣传教育工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5db15308c2
原文节选
第十六条（节选）　文化、新闻出版、广播电视等有关部门和单位应当充分发挥大众传播媒介和文艺团体的作用，开展法制宣传教育。
并列两项任务
-/
def check_cfff438c4e64_16 : Rule := ⟨"文化、新闻出版、广播电视等有关部门和单位", "充分发挥大众传播媒介和文艺团体的作用", "开展法制宣传教育", []⟩
theorem rule_cfff438c4e64_16 (x : Record) :
    review check_cfff438c4e64_16 x = .missing ↔ gap check_cfff438c4e64_16 x :=
  missing_iff check_cfff438c4e64_16 x
example : tests check_cfff438c4e64_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a1a8934f455c
原文节选
第九条（节选）　机关、团体、企业事业单位和其他组织应当建立健全爱国卫生相关管理制度，充实工作力量，组织开展本系统、本单位的爱国卫生工作。
并列三项任务
-/
def check_980be898e706_9 : Rule := ⟨"机关、团体、企业事业单位和其他组织", "建立健全爱国卫生相关管理制度", "充实工作力量", ["组织开展本系统、本单位的爱国卫生工作"]⟩
theorem rule_980be898e706_9 (x : Record) :
    review check_980be898e706_9 x = .missing ↔ gap check_980be898e706_9 x :=
  missing_iff check_980be898e706_9 x
example : tests check_980be898e706_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省献血条例》
https://flk.npc.gov.cn/detail?id=ff808181922894c501922d75a2850c03
原文节选
第十六条（节选）　献血志愿服务组织应当加强对志愿者的培训和专业指导，提高献血志愿服务水平。
并列两项任务
-/
def check_4cf6228e3d8f_16 : Rule := ⟨"献血志愿服务组织", "加强对志愿者的培训和专业指导", "提高献血志愿服务水平", []⟩
theorem rule_4cf6228e3d8f_16 (x : Record) :
    review check_4cf6228e3d8f_16 x = .missing ↔ gap check_4cf6228e3d8f_16 x :=
  missing_iff check_4cf6228e3d8f_16 x
example : tests check_4cf6228e3d8f_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第四十条（节选）　设区的市、县（市、区）人民政府应当指导、推动和监督废玻璃、废木头等低价值可回收物的回收工作，组织有关部门制定、更新并公布低价值可回收物目录、优惠政策和激励措施，引导企业参与低价值可回收物的回收利用，促进生活垃圾分类收运体系和再生资源回收体系融合。
并列四项任务
-/
def check_65e1f07e5d9b_40 : Rule := ⟨"设区的市、县（市、区）人民政府", "指导、推动和监督废玻璃、废木头等低价值可回收物的回收工作", "组织有关部门制定、更新并公布低价值可回收物目录、优惠政策和激励措施", ["引导企业参与低价值可回收物的回收利用", "促进生活垃圾分类收运体系和再生资源回收体系融合"]⟩
theorem rule_65e1f07e5d9b_40 (x : Record) :
    review check_65e1f07e5d9b_40 x = .missing ↔ gap check_65e1f07e5d9b_40 x :=
  missing_iff check_65e1f07e5d9b_40 x
example : tests check_65e1f07e5d9b_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第五十条（节选）　设区的市、县（市、区）人民政府生活垃圾管理部门应当编制生活垃圾处置应急预案，建立生活垃圾收集、运输、处理应急机制。
并列两项任务
-/
def check_65e1f07e5d9b_50 : Rule := ⟨"设区的市、县（市、区）人民政府生活垃圾管理部门", "编制生活垃圾处置应急预案", "建立生活垃圾收集、运输、处理应急机制", []⟩
theorem rule_65e1f07e5d9b_50 (x : Record) :
    review check_65e1f07e5d9b_50 x = .missing ↔ gap check_65e1f07e5d9b_50 x :=
  missing_iff check_65e1f07e5d9b_50 x
example : tests check_65e1f07e5d9b_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddb01c44922ce
原文节选
第十八条（节选）　劳动人事争议仲裁机构、民事商事仲裁机构、农村土地承包仲裁机构应当建立健全仲裁调解机制，发展仲裁调解队伍，提高仲裁调解质量。
并列三项任务
-/
def check_0c592052d1b8_18 : Rule := ⟨"劳动人事争议仲裁机构、民事商事仲裁机构、农村土地承包仲裁机构", "建立健全仲裁调解机制", "发展仲裁调解队伍", ["提高仲裁调解质量"]⟩
theorem rule_0c592052d1b8_18 (x : Record) :
    review check_0c592052d1b8_18 x = .missing ↔ gap check_0c592052d1b8_18 x :=
  missing_iff check_0c592052d1b8_18 x
example : tests check_0c592052d1b8_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa654ac3b78
原文节选
第十三条（节选）　社会科学研究机构、高等院校和社会科学类社会团体应当发挥自身优势，支持和开展社会科学普及工作。
并列两项任务
-/
def check_3812f88f3c4d_13 : Rule := ⟨"社会科学研究机构、高等院校和社会科学类社会团体", "发挥自身优势", "支持和开展社会科学普及工作", []⟩
theorem rule_3812f88f3c4d_13 (x : Record) :
    review check_3812f88f3c4d_13 x = .missing ↔ gap check_3812f88f3c4d_13 x :=
  missing_iff check_3812f88f3c4d_13 x
example : tests check_3812f88f3c4d_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a5d4e120877
原文节选
第六条（节选）　县级以上人民政府及有关部门、科学技术协会等社会团体、企业事业单位、学校及其他教育科研机构应当加强科学技术普及工作，提高全民科学文化素质。
并列两项任务
-/
def check_c0971a342a03_6 : Rule := ⟨"县级以上人民政府及有关部门、科学技术协会等社会团体、企业事业单位、学校及其他教育科研机构", "加强科学技术普及工作", "提高全民科学文化素质", []⟩
theorem rule_c0971a342a03_6 (x : Record) :
    review check_c0971a342a03_6 x = .missing ↔ gap check_c0971a342a03_6 x :=
  missing_iff check_c0971a342a03_6 x
example : tests check_c0971a342a03_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a5d4e120877
原文节选
第九条（节选）　省、设区的市人民政府科学技术主管部门应当加强科技计划管理，完善科技评价制度，引导企业、科学技术研究开发机构、高等学校以及社会组织和个人开展基础研究、应用研究，推动原始创新，开展技术合作与交流。
并列五项任务
-/
def check_c0971a342a03_9 : Rule := ⟨"省、设区的市人民政府科学技术主管部门", "加强科技计划管理", "完善科技评价制度", ["引导企业、科学技术研究开发机构、高等学校以及社会组织和个人开展基础研究、应用研究", "推动原始创新", "开展技术合作与交流"]⟩
theorem rule_c0971a342a03_9 (x : Record) :
    review check_c0971a342a03_9 x = .missing ↔ gap check_c0971a342a03_9 x :=
  missing_iff check_c0971a342a03_9 x
example : tests check_c0971a342a03_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省税费保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32d6db084433
原文节选
第二十条（节选）　县级以上人民政府财政、人力资源社会保障、医疗保障等部门和税务机关、人民银行等单位应当落实税费保障工作机制要求，加强社会保险费征管协作。
并列两项任务
-/
def check_10edd4804f41_20 : Rule := ⟨"县级以上人民政府财政、人力资源社会保障、医疗保障等部门和税务机关、人民银行等单位", "落实税费保障工作机制要求", "加强社会保险费征管协作", []⟩
theorem rule_10edd4804f41_20 (x : Record) :
    review check_10edd4804f41_20 x = .missing ↔ gap check_10edd4804f41_20 x :=
  missing_iff check_10edd4804f41_20 x
example : tests check_10edd4804f41_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省税费保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32d6db084433
原文节选
第四十四条（节选）　财政、司法、税务等部门应当加强对从事涉税业务中介组织的执业监管和行业监管，规范中介组织及从业人员的行为。
并列两项任务
-/
def check_10edd4804f41_44 : Rule := ⟨"财政、司法、税务等部门", "加强对从事涉税业务中介组织的执业监管和行业监管", "规范中介组织及从业人员的行为", []⟩
theorem rule_10edd4804f41_44 (x : Record) :
    review check_10edd4804f41_44 x = .missing ↔ gap check_10edd4804f41_44 x :=
  missing_iff check_10edd4804f41_44 x
example : tests check_10edd4804f41_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eefd192ecf
原文节选
第七条（节选）　企业、事业单位以及其他组织应当支持职工代表大会依法开展工作，组织实施职工代表大会通过的有关决议、决定和方案，接受职工代表大会的监督。
并列三项任务
-/
def check_e4717c4274ad_7 : Rule := ⟨"企业、事业单位以及其他组织", "支持职工代表大会依法开展工作", "组织实施职工代表大会通过的有关决议、决定和方案", ["接受职工代表大会的监督"]⟩
theorem rule_e4717c4274ad_7 (x : Record) :
    review check_e4717c4274ad_7 x = .missing ↔ gap check_e4717c4274ad_7 x :=
  missing_iff check_e4717c4274ad_7 x
example : tests check_e4717c4274ad_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文节选
第五条（节选）　企业必须遵守法律、法规和国家财务、会计制度，接受政府及其有关部门依法进行的监督。
并列两项任务
-/
def check_05dc7d1961b0_5 : Rule := ⟨"企业", "遵守法律、法规和国家财务、会计制度", "接受政府及其有关部门依法进行的监督", []⟩
theorem rule_05dc7d1961b0_5 (x : Record) :
    review check_05dc7d1961b0_5 x = .missing ↔ gap check_05dc7d1961b0_5 x :=
  missing_iff check_05dc7d1961b0_5 x
example : tests check_05dc7d1961b0_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9adc8b70996
原文节选
第七条（节选）　血防区村（居）民委员会应当协助人民政府、有关部门组织村（居）民参与血防工作，落实防控措施。
并列两项任务
-/
def check_aa4bd11ffd86_7 : Rule := ⟨"血防区村（居）民委员会", "协助人民政府、有关部门组织村（居）民参与血防工作", "落实防控措施", []⟩
theorem rule_aa4bd11ffd86_7 (x : Record) :
    review check_aa4bd11ffd86_7 x = .missing ↔ gap check_aa4bd11ffd86_7 x :=
  missing_iff check_aa4bd11ffd86_7 x
example : tests check_aa4bd11ffd86_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江西省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018369a7cffb1c68
原文节选
第六条（节选）　县级以上人民政府人力资源和社会保障主管部门、同级地方工会组织及代表企业方面的组织应当建立劳动关系三方协调机制，指导、协调平等协商和签订集体合同。
并列两项任务
-/
def check_a9f5c93d8fb4_6 : Rule := ⟨"县级以上人民政府人力资源和社会保障主管部门、同级地方工会组织及代表企业方面的组织", "建立劳动关系三方协调机制", "指导、协调平等协商和签订集体合同", []⟩
theorem rule_a9f5c93d8fb4_6 (x : Record) :
    review check_a9f5c93d8fb4_6 x = .missing ↔ gap check_a9f5c93d8fb4_6 x :=
  missing_iff check_a9f5c93d8fb4_6 x
example : tests check_a9f5c93d8fb4_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
