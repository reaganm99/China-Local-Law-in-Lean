import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《陕西省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79ef57fb07b7
原文节选
第五十一条（节选）　县级以上体育、卫生健康主管部门应当推行体医结合的疾病管理与健康服务模式，普及健康体检和体质监测相结合的检查方式，为公民提供运动处方和科学健身指导服务，发挥全民健身在健康促进、慢性病预防和康复等方面的作用。
明示主体的整句履行义务
-/
def check_754ec10b081f_51 : Rule :=
  ⟨"县级以上体育、卫生健康主管部门", "县级以上体育、卫生健康主管部门", "", "推行体医结合的疾病管理与健康服务模式，普及健康体检和体质监测相结合的检查方式，为公民提供运动处方和科学健身指导服务，发挥全民健身在健康促进、慢性病预防和康复等方面的作用", .duty⟩
theorem rule_754ec10b081f_51 (e : Evidence) :
    review check_754ec10b081f_51 e = outcome check_754ec10b081f_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_754ec10b081f_51.context = .yes ∧ e.party check_754ec10b081f_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_754ec10b081f_51.action = .yes ∧ qualification check_754ec10b081f_51 e = .yes :=
  review_iff check_754ec10b081f_51 e
example : tests check_754ec10b081f_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第九条（节选）　收集、贮存、运输、利用、处置危险废物的单位应当按照国家有关规定，投保环境污染责任强制保险，提高对环境污染事故损失的赔付能力。
明示主体的整句履行义务
-/
def check_6f3bf14badb0_9 : Rule :=
  ⟨"收集、贮存、运输、利用、处置危险废物的单位", "收集、贮存、运输、利用、处置危险废物的单位", "", "按照国家有关规定，投保环境污染责任强制保险，提高对环境污染事故损失的赔付能力", .duty⟩
theorem rule_6f3bf14badb0_9 (e : Evidence) :
    review check_6f3bf14badb0_9 e = outcome check_6f3bf14badb0_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_6f3bf14badb0_9.context = .yes ∧ e.party check_6f3bf14badb0_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6f3bf14badb0_9.action = .yes ∧ qualification check_6f3bf14badb0_9 e = .yes :=
  review_iff check_6f3bf14badb0_9 e
example : tests check_6f3bf14badb0_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
原文节选
第四十六条（节选）　工业和信息化、民政、卫生健康等部门应当推动发展智慧健康养老产业，推动个人、家庭、社区、机构与健康养老资源有效对接和优化配置，促进健康养老服务智慧化升级，满足个人和家庭多层次、多样化健康养老服务需求。
明示主体的整句履行义务
-/
def check_81c10b79a073_46 : Rule :=
  ⟨"工业和信息化、民政、卫生健康等部门", "工业和信息化、民政、卫生健康等部门", "", "推动发展智慧健康养老产业，推动个人、家庭、社区、机构与健康养老资源有效对接和优化配置，促进健康养老服务智慧化升级，满足个人和家庭多层次、多样化健康养老服务需求", .duty⟩
theorem rule_81c10b79a073_46 (e : Evidence) :
    review check_81c10b79a073_46 e = outcome check_81c10b79a073_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_81c10b79a073_46.context = .yes ∧ e.party check_81c10b79a073_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81c10b79a073_46.action = .yes ∧ qualification check_81c10b79a073_46 e = .yes :=
  review_iff check_81c10b79a073_46 e
example : tests check_81c10b79a073_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第五十五条（节选）　公安机关、人民检察院、人民法院和司法行政部门可以根据需要，通知社会工作者、心理咨询师等相关专业人员到场，通过面谈或者隐蔽观察等方式，了解和评估未成年被害人的心理状况，辅助开展办案保护工作。
明示主体的整句选择办理
-/
def check_22c5cd8c48b6_55 : Rule :=
  ⟨"公安机关、人民检察院、人民法院和司法行政部门", "公安机关、人民检察院、人民法院和司法行政部门", "", "根据需要，通知社会工作者、心理咨询师等相关专业人员到场，通过面谈或者隐蔽观察等方式，了解和评估未成年被害人的心理状况，辅助开展办案保护工作", .choice⟩
theorem rule_22c5cd8c48b6_55 (e : Evidence) :
    review check_22c5cd8c48b6_55 e = outcome check_22c5cd8c48b6_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_22c5cd8c48b6_55.context = .yes ∧ e.party check_22c5cd8c48b6_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22c5cd8c48b6_55.action = .yes ∧ qualification check_22c5cd8c48b6_55 e = .yes :=
  review_iff check_22c5cd8c48b6_55 e
example : tests check_22c5cd8c48b6_55 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e8fa1fd0363
原文节选
第十七条（节选）　单位和个人应当按照农作物品种和林木良种审定公告的适宜范围推广应用。
明示主体的整句履行义务
-/
def check_ca61f025824a_17 : Rule :=
  ⟨"单位和个人", "单位和个人", "", "按照农作物品种和林木良种审定公告的适宜范围推广应用", .duty⟩
theorem rule_ca61f025824a_17 (e : Evidence) :
    review check_ca61f025824a_17 e = outcome check_ca61f025824a_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca61f025824a_17.context = .yes ∧ e.party check_ca61f025824a_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca61f025824a_17.action = .yes ∧ qualification check_ca61f025824a_17 e = .yes :=
  review_iff check_ca61f025824a_17 e
example : tests check_ca61f025824a_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第十条（节选）　〔专家队伍建设〕县级以上人民政府应当选聘有关专业人员，建立突发事件应对工作专家队伍，为突发事件应对工作提供分析评估、决策咨询和处置建议。
明示主体的整句履行义务
-/
def check_8aee92e0b832_10 : Rule :=
  ⟨"〔专家队伍建设〕县级以上人民政府", "〔专家队伍建设〕县级以上人民政府", "", "选聘有关专业人员，建立突发事件应对工作专家队伍，为突发事件应对工作提供分析评估、决策咨询和处置建议", .duty⟩
theorem rule_8aee92e0b832_10 (e : Evidence) :
    review check_8aee92e0b832_10 e = outcome check_8aee92e0b832_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_8aee92e0b832_10.context = .yes ∧ e.party check_8aee92e0b832_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8aee92e0b832_10.action = .yes ∧ qualification check_8aee92e0b832_10 e = .yes :=
  review_iff check_8aee92e0b832_10 e
example : tests check_8aee92e0b832_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第三十条（节选）　〔应急示范点建设〕县级以上人民政府应当建设基层应急管理示范点，总结推广经验，提高突发事件应对能力。
明示主体的整句履行义务
-/
def check_8aee92e0b832_30 : Rule :=
  ⟨"〔应急示范点建设〕县级以上人民政府", "〔应急示范点建设〕县级以上人民政府", "", "建设基层应急管理示范点，总结推广经验，提高突发事件应对能力", .duty⟩
theorem rule_8aee92e0b832_30 (e : Evidence) :
    review check_8aee92e0b832_30 e = outcome check_8aee92e0b832_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_8aee92e0b832_30.context = .yes ∧ e.party check_8aee92e0b832_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8aee92e0b832_30.action = .yes ∧ qualification check_8aee92e0b832_30 e = .yes :=
  review_iff check_8aee92e0b832_30 e
example : tests check_8aee92e0b832_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第四十二条（节选）　〔偏远地区预警系统建设〕县级以上人民政府及其有关部门应当加强偏远地区突发事件监测与预警系统的建设，建立与通信、广播电视网络等之间的信息传输通道，提高偏远地区应对突发事件的能力。
明示主体的整句履行义务
-/
def check_8aee92e0b832_42 : Rule :=
  ⟨"〔偏远地区预警系统建设〕县级以上人民政府及其有关部门", "〔偏远地区预警系统建设〕县级以上人民政府及其有关部门", "", "加强偏远地区突发事件监测与预警系统的建设，建立与通信、广播电视网络等之间的信息传输通道，提高偏远地区应对突发事件的能力", .duty⟩
theorem rule_8aee92e0b832_42 (e : Evidence) :
    review check_8aee92e0b832_42 e = outcome check_8aee92e0b832_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_8aee92e0b832_42.context = .yes ∧ e.party check_8aee92e0b832_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8aee92e0b832_42.action = .yes ∧ qualification check_8aee92e0b832_42 e = .yes :=
  review_iff check_8aee92e0b832_42 e
example : tests check_8aee92e0b832_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第四十九条（节选）　〔自救互救〕突发事件发生地的居民委员会、村民委员会和其他组织应当按照当地人民政府的决定、命令，进行宣传动员，组织群众开展自救互救，协助维护社会秩序。
明示主体的整句履行义务
-/
def check_8aee92e0b832_49 : Rule :=
  ⟨"〔自救互救〕突发事件发生地的居民委员会、村民委员会和其他组织", "〔自救互救〕突发事件发生地的居民委员会、村民委员会和其他组织", "", "按照当地人民政府的决定、命令，进行宣传动员，组织群众开展自救互救，协助维护社会秩序", .duty⟩
theorem rule_8aee92e0b832_49 (e : Evidence) :
    review check_8aee92e0b832_49 e = outcome check_8aee92e0b832_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_8aee92e0b832_49.context = .yes ∧ e.party check_8aee92e0b832_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8aee92e0b832_49.action = .yes ∧ qualification check_8aee92e0b832_49 e = .yes :=
  review_iff check_8aee92e0b832_49 e
example : tests check_8aee92e0b832_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b266ce84b08b1
原文节选
第二十七条（节选）　公安机关、人民检察院、人民法院应当指派经过专业培训、熟悉未成年人身心特点的专门人员办理未成年人刑事案件，根据未成年人的身心特点，结合其平常表现、家庭情况、犯罪原因、悔罪态度等开展法治教育，预防未成年人重新犯罪。
明示主体的整句履行义务
-/
def check_77f92a76a749_27 : Rule :=
  ⟨"公安机关、人民检察院、人民法院", "公安机关、人民检察院、人民法院", "", "指派经过专业培训、熟悉未成年人身心特点的专门人员办理未成年人刑事案件，根据未成年人的身心特点，结合其平常表现、家庭情况、犯罪原因、悔罪态度等开展法治教育，预防未成年人重新犯罪", .duty⟩
theorem rule_77f92a76a749_27 (e : Evidence) :
    review check_77f92a76a749_27 e = outcome check_77f92a76a749_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_77f92a76a749_27.context = .yes ∧ e.party check_77f92a76a749_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_77f92a76a749_27.action = .yes ∧ qualification check_77f92a76a749_27 e = .yes :=
  review_iff check_77f92a76a749_27 e
example : tests check_77f92a76a749_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970f7d5d2478
原文节选
第十八条（节选）　县级以上气象主管机构应当会同应急管理、水利、自然资源、生态环境、农业农村、住房城乡建设、交通运输、文化和旅游、卫生健康、教育、工业和信息化、文物、林业、通信管理等部门根据地理位置、气候背景、工作特性等，将本行政区域内可能遭受气象灾害较大影响的单位列入气象灾害防御重点单位目录，报本级人民政府审定后公布。
明示主体的整句履行义务
-/
def check_12e4d23439a2_18 : Rule :=
  ⟨"县级以上气象主管机构", "县级以上气象主管机构", "", "会同应急管理、水利、自然资源、生态环境、农业农村、住房城乡建设、交通运输、文化和旅游、卫生健康、教育、工业和信息化、文物、林业、通信管理等部门根据地理位置、气候背景、工作特性等，将本行政区域内可能遭受气象灾害较大影响的单位列入气象灾害防御重点单位目录，报本级人民政府审定后公布", .duty⟩
theorem rule_12e4d23439a2_18 (e : Evidence) :
    review check_12e4d23439a2_18 e = outcome check_12e4d23439a2_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_12e4d23439a2_18.context = .yes ∧ e.party check_12e4d23439a2_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12e4d23439a2_18.action = .yes ∧ qualification check_12e4d23439a2_18 e = .yes :=
  review_iff check_12e4d23439a2_18 e
example : tests check_12e4d23439a2_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文节选
第二十八条（节选）　县级以上人民政府应当因地制宜组织开展淤地（拦沙）坝建设，加快病险淤地（拦沙）坝除险加固和老旧淤地（拦沙）坝提升改造，建设安全监测和预警设施，将淤地（拦沙）坝工程防汛纳入地方防汛责任体系，落实管护责任，提高养护水平，减少下游河道淤积。
明示主体的整句履行义务
-/
def check_882d21ad74e2_28 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "因地制宜组织开展淤地（拦沙）坝建设，加快病险淤地（拦沙）坝除险加固和老旧淤地（拦沙）坝提升改造，建设安全监测和预警设施，将淤地（拦沙）坝工程防汛纳入地方防汛责任体系，落实管护责任，提高养护水平，减少下游河道淤积", .duty⟩
theorem rule_882d21ad74e2_28 (e : Evidence) :
    review check_882d21ad74e2_28 e = outcome check_882d21ad74e2_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_882d21ad74e2_28.context = .yes ∧ e.party check_882d21ad74e2_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_882d21ad74e2_28.action = .yes ∧ qualification check_882d21ad74e2_28 e = .yes :=
  review_iff check_882d21ad74e2_28 e
example : tests check_882d21ad74e2_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第十二条（节选）　开发区、城市新区、工业园区和国家公园、自然公园、风景名胜区等的管理机构应当按照职责，做好管理区域内的消防工作，协助人民政府有关部门履行消防监督管理职责。
明示主体的整句履行义务
-/
def check_a983eb2c3aed_12 : Rule :=
  ⟨"开发区、城市新区、工业园区和国家公园、自然公园、风景名胜区等的管理机构", "开发区、城市新区、工业园区和国家公园、自然公园、风景名胜区等的管理机构", "", "按照职责，做好管理区域内的消防工作，协助人民政府有关部门履行消防监督管理职责", .duty⟩
theorem rule_a983eb2c3aed_12 (e : Evidence) :
    review check_a983eb2c3aed_12 e = outcome check_a983eb2c3aed_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_a983eb2c3aed_12.context = .yes ∧ e.party check_a983eb2c3aed_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a983eb2c3aed_12.action = .yes ∧ qualification check_a983eb2c3aed_12 e = .yes :=
  review_iff check_a983eb2c3aed_12 e
example : tests check_a983eb2c3aed_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9b92282def
原文节选
第二十九条（节选）　设区的市、县（市、区）人民政府燃气管理部门应当会同自然资源、消防救援机构等，按照《城镇燃气设计规范》划定燃气设施安全保护范围。
明示主体的整句履行义务
-/
def check_5a07a741cbbe_29 : Rule :=
  ⟨"设区的市、县（市、区）人民政府燃气管理部门", "设区的市、县（市、区）人民政府燃气管理部门", "", "会同自然资源、消防救援机构等，按照《城镇燃气设计规范》划定燃气设施安全保护范围", .duty⟩
theorem rule_5a07a741cbbe_29 (e : Evidence) :
    review check_5a07a741cbbe_29 e = outcome check_5a07a741cbbe_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a07a741cbbe_29.context = .yes ∧ e.party check_5a07a741cbbe_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a07a741cbbe_29.action = .yes ∧ qualification check_5a07a741cbbe_29 e = .yes :=
  review_iff check_5a07a741cbbe_29 e
example : tests check_5a07a741cbbe_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省生态环境监测服务监督管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fee6514672aab
原文节选
第十六条（节选）　省生态环境主管部门和其他负有生态环境监测服务监督管理职责的部门应当会同省市场监督管理部门，按照国家和本省有关规定建立生态环境监测服务机构信用管理制度，定期对生态环境监测服务机构进行信用评价，将生态环境监测服务机构和个人的执业情况纳入信用系统建立信用记录，将违法信息纳入全国信用信息共享平台和国家企业信用信息公示系统，并向社会公布。
明示主体的整句履行义务
-/
def check_459b02bc5b9d_16 : Rule :=
  ⟨"省生态环境主管部门和其他负有生态环境监测服务监督管理职责的部门", "省生态环境主管部门和其他负有生态环境监测服务监督管理职责的部门", "", "会同省市场监督管理部门，按照国家和本省有关规定建立生态环境监测服务机构信用管理制度，定期对生态环境监测服务机构进行信用评价，将生态环境监测服务机构和个人的执业情况纳入信用系统建立信用记录，将违法信息纳入全国信用信息共享平台和国家企业信用信息公示系统，并向社会公布", .duty⟩
theorem rule_459b02bc5b9d_16 (e : Evidence) :
    review check_459b02bc5b9d_16 e = outcome check_459b02bc5b9d_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_459b02bc5b9d_16.context = .yes ∧ e.party check_459b02bc5b9d_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_459b02bc5b9d_16.action = .yes ∧ qualification check_459b02bc5b9d_16 e = .yes :=
  review_iff check_459b02bc5b9d_16 e
example : tests check_459b02bc5b9d_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba8cfdeb684d
原文节选
第二十五条（节选）　各机关、团体、企业事业单位应当保证本单位的社会治安综合治理工作经费。
明示主体的整句履行义务
-/
def check_ef23a25d815c_25 : Rule :=
  ⟨"各机关、团体、企业事业单位", "各机关、团体、企业事业单位", "", "保证本单位的社会治安综合治理工作经费", .duty⟩
theorem rule_ef23a25d815c_25 (e : Evidence) :
    review check_ef23a25d815c_25 e = outcome check_ef23a25d815c_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef23a25d815c_25.context = .yes ∧ e.party check_ef23a25d815c_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef23a25d815c_25.action = .yes ∧ qualification check_ef23a25d815c_25 e = .yes :=
  review_iff check_ef23a25d815c_25 e
example : tests check_ef23a25d815c_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d30507ca9
原文节选
第十四条（节选）　卫生、计划生育、体育、环境保护行政管理部门应当结合爱国卫生、医疗保健、计划生育、全民健身和环境保护，做好科普工作。
明示主体的整句履行义务
-/
def check_e3264b2340ff_14 : Rule :=
  ⟨"卫生、计划生育、体育、环境保护行政管理部门", "卫生、计划生育、体育、环境保护行政管理部门", "", "结合爱国卫生、医疗保健、计划生育、全民健身和环境保护，做好科普工作", .duty⟩
theorem rule_e3264b2340ff_14 (e : Evidence) :
    review check_e3264b2340ff_14 e = outcome check_e3264b2340ff_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_e3264b2340ff_14.context = .yes ∧ e.party check_e3264b2340ff_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e3264b2340ff_14.action = .yes ∧ qualification check_e3264b2340ff_14 e = .yes :=
  review_iff check_e3264b2340ff_14 e
example : tests check_e3264b2340ff_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c328b665812eb
原文节选
第七条（节选）　自然人、法人和其他组织应当支持和配合辅警依法履行职责。
明示主体的整句履行义务
-/
def check_e4fbd3fe73ca_7 : Rule :=
  ⟨"自然人、法人和其他组织", "自然人、法人和其他组织", "", "支持和配合辅警依法履行职责", .duty⟩
theorem rule_e4fbd3fe73ca_7 (e : Evidence) :
    review check_e4fbd3fe73ca_7 e = outcome check_e4fbd3fe73ca_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_e4fbd3fe73ca_7.context = .yes ∧ e.party check_e4fbd3fe73ca_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e4fbd3fe73ca_7.action = .yes ∧ qualification check_e4fbd3fe73ca_7 e = .yes :=
  review_iff check_e4fbd3fe73ca_7 e
example : tests check_e4fbd3fe73ca_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
