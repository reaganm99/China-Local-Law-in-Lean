import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《开封市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366
原文节选
第十三条（节选）　市、区人民政府应当加强政府投资建设的公共停车场的经费保障，发挥停车场建设管理的主导和引导作用。
并列两项任务
-/
def check_222aa06450e5_13 : Rule := ⟨"市、区人民政府", "加强政府投资建设的公共停车场的经费保障", "发挥停车场建设管理的主导和引导作用", []⟩
theorem rule_222aa06450e5_13 (x : Record) :
    review check_222aa06450e5_13 x = .missing ↔ gap check_222aa06450e5_13 x :=
  missing_iff check_222aa06450e5_13 x
example : tests check_222aa06450e5_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《开封市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f62351cc82e2e
原文节选
第六条（节选）　市、县、区人民政府和有关单位应当定期开展节约用水宣传教育，提高全民节约用水意识。
并列两项任务
-/
def check_d585e90fe0a9_6 : Rule := ⟨"市、县、区人民政府和有关单位", "定期开展节约用水宣传教育", "提高全民节约用水意识", []⟩
theorem rule_d585e90fe0a9_6 (x : Record) :
    review check_d585e90fe0a9_6 x = .missing ↔ gap check_d585e90fe0a9_6 x :=
  missing_iff check_d585e90fe0a9_6 x
example : tests check_d585e90fe0a9_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《开封市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08086bb637365
原文节选
第二十五条（节选）　市人民政府应当建设城市饮用水备用水源，保障应急状态下的城市饮用水供应。
并列两项任务
-/
def check_bf13622f74fc_25 : Rule := ⟨"市人民政府", "建设城市饮用水备用水源", "保障应急状态下的城市饮用水供应", []⟩
theorem rule_bf13622f74fc_25 (x : Record) :
    review check_bf13622f74fc_25 x = .missing ↔ gap check_bf13622f74fc_25 x :=
  missing_iff check_bf13622f74fc_25 x
example : tests check_bf13622f74fc_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《开封市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb1162338459c
原文节选
第四条（节选）　市、县、区人民政府应当加强对居家社区养老服务工作的领导，完善保障扶持政策，统筹推进居家社区养老服务体系建设，建立居家社区养老服务协同推进和综合监管机制，协调解决居家社区养老服务重大问题。
并列五项任务
-/
def check_31f37b2dcf2a_4 : Rule := ⟨"市、县、区人民政府", "加强对居家社区养老服务工作的领导", "完善保障扶持政策", ["统筹推进居家社区养老服务体系建设", "建立居家社区养老服务协同推进和综合监管机制", "协调解决居家社区养老服务重大问题"]⟩
theorem rule_31f37b2dcf2a_4 (x : Record) :
    review check_31f37b2dcf2a_4 x = .missing ↔ gap check_31f37b2dcf2a_4 x :=
  missing_iff check_31f37b2dcf2a_4 x
example : tests check_31f37b2dcf2a_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《开封市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb1162338459c
原文节选
第二十六条（节选）　市、县、区人民政府应当推动国有资本培育发展提供普惠养老服务的国有企业并参与居家社区养老服务，发挥国有资本在养老服务事业发展中的引领作用。
并列两项任务
-/
def check_31f37b2dcf2a_26 : Rule := ⟨"市、县、区人民政府", "推动国有资本培育发展提供普惠养老服务的国有企业并参与居家社区养老服务", "发挥国有资本在养老服务事业发展中的引领作用", []⟩
theorem rule_31f37b2dcf2a_26 (x : Record) :
    review check_31f37b2dcf2a_26 x = .missing ↔ gap check_31f37b2dcf2a_26 x :=
  missing_iff check_31f37b2dcf2a_26 x
example : tests check_31f37b2dcf2a_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《开封市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb1162338459c
原文节选
第二十九条（节选）　市、县、区人民政府应当建立统一的智慧养老服务平台，整合养老服务、医疗、社会保险、社会救助等相关信息，推动跨部门信息共享和工作协同；
并列三项任务
-/
def check_31f37b2dcf2a_29 : Rule := ⟨"市、县、区人民政府", "建立统一的智慧养老服务平台", "整合养老服务、医疗、社会保险、社会救助等相关信息", ["推动跨部门信息共享和工作协同"]⟩
theorem rule_31f37b2dcf2a_29 (x : Record) :
    review check_31f37b2dcf2a_29 x = .missing ↔ gap check_31f37b2dcf2a_29 x :=
  missing_iff check_31f37b2dcf2a_29 x
example : tests check_31f37b2dcf2a_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《开封市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb1162338459c
原文节选
第三十条（节选）　市、县、区人民政府应当建立居家社区养老服务综合监管制度，制定监管责任清单，完善联合执法机制，统筹协调相关部门和乡镇人民政府、街道办事处，加强对居家社区养老服务机构的综合监督管理。
并列五项任务
-/
def check_31f37b2dcf2a_30 : Rule := ⟨"市、县、区人民政府", "建立居家社区养老服务综合监管制度", "制定监管责任清单", ["完善联合执法机制", "统筹协调相关部门和乡镇人民政府、街道办事处", "加强对居家社区养老服务机构的综合监督管理"]⟩
theorem rule_31f37b2dcf2a_30 (x : Record) :
    review check_31f37b2dcf2a_30 x = .missing ↔ gap check_31f37b2dcf2a_30 x :=
  missing_iff check_31f37b2dcf2a_30 x
example : tests check_31f37b2dcf2a_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《开封市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08086231d110f
原文节选
第八条（节选）　市、县（区）人民政府应当推进系统性国土绿化工程，采取林草植被为主体的生态系统修复、扩大水域面积等措施，加强生态系统保护。
并列三项任务
-/
def check_c89daa6b24a1_8 : Rule := ⟨"市、县（区）人民政府", "推进系统性国土绿化工程", "采取林草植被为主体的生态系统修复、扩大水域面积等措施", ["加强生态系统保护"]⟩
theorem rule_c89daa6b24a1_8 (x : Record) :
    review check_c89daa6b24a1_8 x = .missing ↔ gap check_c89daa6b24a1_8 x :=
  missing_iff check_c89daa6b24a1_8 x
example : tests check_c89daa6b24a1_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《开封市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08086231d110f
原文节选
第九条（节选）　市、县（区）人民政府应当采取财政、价格、政府采购等方面的政策和措施，鼓励和支持扬尘污染防治新技术、新工艺、新设备的推广和应用。
并列两项任务
-/
def check_c89daa6b24a1_9 : Rule := ⟨"市、县（区）人民政府", "采取财政、价格、政府采购等方面的政策和措施", "鼓励和支持扬尘污染防治新技术、新工艺、新设备的推广和应用", []⟩
theorem rule_c89daa6b24a1_9 (x : Record) :
    review check_c89daa6b24a1_9 x = .missing ↔ gap check_c89daa6b24a1_9 x :=
  missing_iff check_c89daa6b24a1_9 x
example : tests check_c89daa6b24a1_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《开封市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08086231d110f
原文节选
第三十六条（节选）　市、县（区）人民政府、生态环境主管部门和其他负有扬尘污染防治监督管理职责的部门应当公布投诉举报电话、电子邮箱、网址等，建立扬尘污染投诉举报处理机制。
并列两项任务
-/
def check_c89daa6b24a1_36 : Rule := ⟨"市、县（区）人民政府、生态环境主管部门和其他负有扬尘污染防治监督管理职责的部门", "公布投诉举报电话、电子邮箱、网址等", "建立扬尘污染投诉举报处理机制", []⟩
theorem rule_c89daa6b24a1_36 (x : Record) :
    review check_c89daa6b24a1_36 x = .missing ↔ gap check_c89daa6b24a1_36 x :=
  missing_iff check_c89daa6b24a1_36 x
example : tests check_c89daa6b24a1_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《开封市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087307b1df5
原文节选
第二十九条（节选）　市、县（区）人民政府应当加强河湖在线监测能力建设，组织水利、生态环境、林业、农业农村等有关部门建立监测信息共享机制。
并列两项任务
-/
def check_f8defeea56dd_29 : Rule := ⟨"市、县（区）人民政府", "加强河湖在线监测能力建设", "组织水利、生态环境、林业、农业农村等有关部门建立监测信息共享机制", []⟩
theorem rule_f8defeea56dd_29 (x : Record) :
    review check_f8defeea56dd_29 x = .missing ↔ gap check_f8defeea56dd_29 x :=
  missing_iff check_f8defeea56dd_29 x
example : tests check_f8defeea56dd_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《开封市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087307b1df5
原文节选
第三十一条（节选）　市、县（区）人民政府应当组织水行政、林业、农业农村、生态环境、城市管理等有关部门以重要河湖为重点建设河湖生态林带，并采取补植增绿、退田还湖还湿、引水补源等措施，建设河湖沿岸绿化隔离带、植被缓冲带、水生植物群落、人工湿地等，做好水生态修复工作。
并列四项任务
-/
def check_f8defeea56dd_31 : Rule := ⟨"市、县（区）人民政府", "组织水行政、林业、农业农村、生态环境、城市管理等有关部门以重要河湖为重点建设河湖生态林带", "并采取补植增绿、退田还湖还湿、引水补源等措施", ["建设河湖沿岸绿化隔离带、植被缓冲带、水生植物群落、人工湿地等", "做好水生态修复工作"]⟩
theorem rule_f8defeea56dd_31 (x : Record) :
    review check_f8defeea56dd_31 x = .missing ↔ gap check_f8defeea56dd_31 x :=
  missing_iff check_f8defeea56dd_31 x
example : tests check_f8defeea56dd_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《开封市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087307b1df5
原文节选
第三十三条（节选）　市、县（区）人民政府应当建立河湖保洁责任制和常态化巡查制度，完善沿河环湖区域保洁设施建设，定期开展清理有害水生动植物、打捞漂浮物等河湖保洁工作。
并列三项任务
-/
def check_f8defeea56dd_33 : Rule := ⟨"市、县（区）人民政府", "建立河湖保洁责任制和常态化巡查制度", "完善沿河环湖区域保洁设施建设", ["定期开展清理有害水生动植物、打捞漂浮物等河湖保洁工作"]⟩
theorem rule_f8defeea56dd_33 (x : Record) :
    review check_f8defeea56dd_33 x = .missing ↔ gap check_f8defeea56dd_33 x :=
  missing_iff check_f8defeea56dd_33 x
example : tests check_f8defeea56dd_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《开封市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087a4e71dfe
原文节选
第二十八条（节选）　市、尉氏县、祥符区人民政府应当加强对水体、水工程、林地、绿地、湿地、动植物资源及相关设施设备的保护和管理，维护河道生态安全。
并列两项任务
-/
def check_f66a9407ccef_28 : Rule := ⟨"市、尉氏县、祥符区人民政府", "加强对水体、水工程、林地、绿地、湿地、动植物资源及相关设施设备的保护和管理", "维护河道生态安全", []⟩
theorem rule_f66a9407ccef_28 (x : Record) :
    review check_f66a9407ccef_28 x = .missing ↔ gap check_f66a9407ccef_28 x :=
  missing_iff check_f66a9407ccef_28 x
example : tests check_f66a9407ccef_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《开封市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087a4e71dfe
原文节选
第三十三条（节选）　市人民政府生态环境主管部门应当明确入河排污口设置、检查、监测、关闭等管理要求，建立排污口登记统计和建档立卡等制度，做好排污口编码、设置标牌等工作，加强排污口的日常监督监测，规范入河排污口设置管理。
并列五项任务
-/
def check_f66a9407ccef_33 : Rule := ⟨"市人民政府生态环境主管部门", "明确入河排污口设置、检查、监测、关闭等管理要求", "建立排污口登记统计和建档立卡等制度", ["做好排污口编码、设置标牌等工作", "加强排污口的日常监督监测", "规范入河排污口设置管理"]⟩
theorem rule_f66a9407ccef_33 (x : Record) :
    review check_f66a9407ccef_33 x = .missing ↔ gap check_f66a9407ccef_33 x :=
  missing_iff check_f66a9407ccef_33 x
example : tests check_f66a9407ccef_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《开封市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087a4e71dfe
原文节选
第三十八条（节选）　市、尉氏县、祥符区人民政府及其有关部门应当编制突发生态环境事件应急预案并按照规定备案，健全贾鲁河流域突发生态环境事件应急联动工作机制，加强对贾鲁河流域突发生态环境事件的应对管理。
并列三项任务
-/
def check_f66a9407ccef_38 : Rule := ⟨"市、尉氏县、祥符区人民政府及其有关部门", "编制突发生态环境事件应急预案并按照规定备案", "健全贾鲁河流域突发生态环境事件应急联动工作机制", ["加强对贾鲁河流域突发生态环境事件的应对管理"]⟩
theorem rule_f66a9407ccef_38 (x : Record) :
    review check_f66a9407ccef_38 x = .missing ↔ gap check_f66a9407ccef_38 x :=
  missing_iff check_f66a9407ccef_38 x
example : tests check_f66a9407ccef_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《开封市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087a4e71dfe
原文节选
第三十九条（节选）　市、尉氏县、祥符区人民政府水行政主管部门应当加强贾鲁河流域控制性水工程、标准化堤防等防洪工程体系建设和后曹节制闸、北康沟退水闸等防洪工程的运行管护，保障工程安全稳定运行。
并列两项任务
-/
def check_f66a9407ccef_39 : Rule := ⟨"市、尉氏县、祥符区人民政府水行政主管部门", "加强贾鲁河流域控制性水工程、标准化堤防等防洪工程体系建设和后曹节制闸、北康沟退水闸等防洪工程的运行管护", "保障工程安全稳定运行", []⟩
theorem rule_f66a9407ccef_39 (x : Record) :
    review check_f66a9407ccef_39 x = .missing ↔ gap check_f66a9407ccef_39 x :=
  missing_iff check_f66a9407ccef_39 x
example : tests check_f66a9407ccef_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
