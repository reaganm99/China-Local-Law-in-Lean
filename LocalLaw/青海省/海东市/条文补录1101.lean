import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《海东市乡村旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f07312d950458
原文节选
第六条（节选）　市、县（区）人民政府应当建立健全乡村旅游人才培养、引进和使用机制，促进乡村旅游人才队伍建设。
并列两项任务
-/
def check_63da0db82e1a_6 : Rule := ⟨"市、县（区）人民政府", "建立健全乡村旅游人才培养、引进和使用机制", "促进乡村旅游人才队伍建设", []⟩
theorem rule_63da0db82e1a_6 (x : Record) :
    review check_63da0db82e1a_6 x = .missing ↔ gap check_63da0db82e1a_6 x :=
  missing_iff check_63da0db82e1a_6 x
example : tests check_63da0db82e1a_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海东市乡村旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f07312d950458
原文节选
第十二条（节选）　市、县（区）人民政府相关部门、乡镇人民政府、村（居）民委员会应当加强公共基础设施的监管和利用，提高乡村旅游景点设置的土特产柜台、农副产品展柜、特色小吃点、乡村特色文化展示牌等公共设施的利用效率。
并列两项任务
-/
def check_63da0db82e1a_12 : Rule := ⟨"市、县（区）人民政府相关部门、乡镇人民政府、村（居）民委员会", "加强公共基础设施的监管和利用", "提高乡村旅游景点设置的土特产柜台、农副产品展柜、特色小吃点、乡村特色文化展示牌等公共设施的利用效率", []⟩
theorem rule_63da0db82e1a_12 (x : Record) :
    review check_63da0db82e1a_12 x = .missing ↔ gap check_63da0db82e1a_12 x :=
  missing_iff check_63da0db82e1a_12 x
example : tests check_63da0db82e1a_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海东市乡村旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f07312d950458
原文节选
第十五条（节选）　县（区）人民政府应当制定盘活闲置资产流转操作指南，明确租赁期限、用途限制、退出机制，并建立统一备案平台。
并列三项任务
-/
def check_63da0db82e1a_15 : Rule := ⟨"县（区）人民政府", "制定盘活闲置资产流转操作指南", "明确租赁期限、用途限制、退出机制", ["并建立统一备案平台"]⟩
theorem rule_63da0db82e1a_15 (x : Record) :
    review check_63da0db82e1a_15 x = .missing ↔ gap check_63da0db82e1a_15 x :=
  missing_iff check_63da0db82e1a_15 x
example : tests check_63da0db82e1a_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海东市乡村旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f07312d950458
原文节选
第三十条（节选）　市、县（区）人民政府应当支持乡村旅游智慧化发展，整合景区预约、信息推送、智能导览、电子解说、投诉反馈等应用功能，推动智慧旅游平台建设。
并列三项任务
-/
def check_63da0db82e1a_30 : Rule := ⟨"市、县（区）人民政府", "支持乡村旅游智慧化发展", "整合景区预约、信息推送、智能导览、电子解说、投诉反馈等应用功能", ["推动智慧旅游平台建设"]⟩
theorem rule_63da0db82e1a_30 (x : Record) :
    review check_63da0db82e1a_30 x = .missing ↔ gap check_63da0db82e1a_30 x :=
  missing_iff check_63da0db82e1a_30 x
example : tests check_63da0db82e1a_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海东市乡村旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f07312d950458
原文节选
第三十一条（节选）　市、县（区）人民政府应当建立健全乡村旅游投诉处理机制和舆情处理机制，及时处理投诉，维护乡村旅游景区景点和游客的正当权益。
并列三项任务
-/
def check_63da0db82e1a_31 : Rule := ⟨"市、县（区）人民政府", "建立健全乡村旅游投诉处理机制和舆情处理机制", "及时处理投诉", ["维护乡村旅游景区景点和游客的正当权益"]⟩
theorem rule_63da0db82e1a_31 (x : Record) :
    review check_63da0db82e1a_31 x = .missing ↔ gap check_63da0db82e1a_31 x :=
  missing_iff check_63da0db82e1a_31 x
example : tests check_63da0db82e1a_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海东市地质灾害预防和治理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efb686555ab4
原文节选
第七条（节选）　通讯、电力、供水等部门应当建立地质灾害防范应对机制，明确程序规范，细化隐患排查巡查、信息报送、联防联控、教育培训、资金保障、科技支撑、物资储备等各环节工作，提升地质灾害防范应对能力。
并列四项任务
-/
def check_90613f378254_7 : Rule := ⟨"通讯、电力、供水等部门", "建立地质灾害防范应对机制", "明确程序规范", ["细化隐患排查巡查、信息报送、联防联控、教育培训、资金保障、科技支撑、物资储备等各环节工作", "提升地质灾害防范应对能力"]⟩
theorem rule_90613f378254_7 (x : Record) :
    review check_90613f378254_7 x = .missing ↔ gap check_90613f378254_7 x :=
  missing_iff check_90613f378254_7 x
example : tests check_90613f378254_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海东市地质灾害预防和治理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efb686555ab4
原文节选
第二十一条（节选）　有关部门应当采取措施，促进避险搬迁人员与安置地居民的共居、共融、共享。
并列两项任务
-/
def check_90613f378254_21 : Rule := ⟨"有关部门", "采取措施", "促进避险搬迁人员与安置地居民的共居、共融、共享", []⟩
theorem rule_90613f378254_21 (x : Record) :
    review check_90613f378254_21 x = .missing ↔ gap check_90613f378254_21 x :=
  missing_iff check_90613f378254_21 x
example : tests check_90613f378254_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海东市地质灾害预防和治理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efb686555ab4
原文节选
第二十五条（节选）　市、县（区）人民政府科学技术、自然资源和规划、应急管理等有关主管部门应当加强地质灾害隐患监测预警、综合治理、应急处置等科研工作，加大对地质灾害预防和治理科研项目的支持力度，推动地质灾害预防和治理科研成果的转化利用，推广使用地质灾害预防和治理先进技术、装备；
并列四项任务
-/
def check_90613f378254_25 : Rule := ⟨"市、县（区）人民政府科学技术、自然资源和规划、应急管理等有关主管部门", "加强地质灾害隐患监测预警、综合治理、应急处置等科研工作", "加大对地质灾害预防和治理科研项目的支持力度", ["推动地质灾害预防和治理科研成果的转化利用", "推广使用地质灾害预防和治理先进技术、装备"]⟩
theorem rule_90613f378254_25 (x : Record) :
    review check_90613f378254_25 x = .missing ↔ gap check_90613f378254_25 x :=
  missing_iff check_90613f378254_25 x
example : tests check_90613f378254_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文节选
第七条（节选）　市、县（区）人民政府应当创新社会资本参与城市管理的运行服务机制，支持社会力量参与城市管理，推动城市公共服务社会化和市场化。
并列三项任务
-/
def check_acc75c4018f7_7 : Rule := ⟨"市、县（区）人民政府", "创新社会资本参与城市管理的运行服务机制", "支持社会力量参与城市管理", ["推动城市公共服务社会化和市场化"]⟩
theorem rule_acc75c4018f7_7 (x : Record) :
    review check_acc75c4018f7_7 x = .missing ↔ gap check_acc75c4018f7_7 x :=
  missing_iff check_acc75c4018f7_7 x
example : tests check_acc75c4018f7_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文节选
第五十四条（节选）　城市管理主管部门和有关部门应当建立健全城市管理行政执法和司法衔接机制，完善与公安机关、检察机关、审判机关信息共享、案情通报、案件移送等制度。
并列两项任务
-/
def check_acc75c4018f7_54 : Rule := ⟨"城市管理主管部门和有关部门", "建立健全城市管理行政执法和司法衔接机制", "完善与公安机关、检察机关、审判机关信息共享、案情通报、案件移送等制度", []⟩
theorem rule_acc75c4018f7_54 (x : Record) :
    review check_acc75c4018f7_54 x = .missing ↔ gap check_acc75c4018f7_54 x :=
  missing_iff check_acc75c4018f7_54 x
example : tests check_acc75c4018f7_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海东市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36
原文节选
第二十四条（节选）　市、县（区）人民政府应当加强乡镇人民政府、街道办事处基层社会治理能力建设，完善执法条件，配备执法人员，保障乡镇人民政府、街道办事处在基层社会治理中依照法律法规规定行使管理权。
并列四项任务
-/
def check_f0e6ee2ddbb1_24 : Rule := ⟨"市、县（区）人民政府", "加强乡镇人民政府、街道办事处基层社会治理能力建设", "完善执法条件", ["配备执法人员", "保障乡镇人民政府、街道办事处在基层社会治理中依照法律法规规定行使管理权"]⟩
theorem rule_f0e6ee2ddbb1_24 (x : Record) :
    review check_f0e6ee2ddbb1_24 x = .missing ↔ gap check_f0e6ee2ddbb1_24 x :=
  missing_iff check_f0e6ee2ddbb1_24 x
example : tests check_f0e6ee2ddbb1_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海东市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36
原文节选
第三十九条（节选）　机关、团体、企事业等驻社区单位应当发挥各自职能优势，支持、配合所在社区开展服务工作。
并列两项任务
-/
def check_f0e6ee2ddbb1_39 : Rule := ⟨"机关、团体、企事业等驻社区单位", "发挥各自职能优势", "支持、配合所在社区开展服务工作", []⟩
theorem rule_f0e6ee2ddbb1_39 (x : Record) :
    review check_f0e6ee2ddbb1_39 x = .missing ↔ gap check_f0e6ee2ddbb1_39 x :=
  missing_iff check_f0e6ee2ddbb1_39 x
example : tests check_f0e6ee2ddbb1_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海东市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586
原文节选
第八条（节选）　市、县（区）平安建设组织协调机构应当推动与相邻行政区域之间建立平安建设协作机制，提升区域协同维护安全稳定的能力。
并列两项任务
-/
def check_f044ec505346_8 : Rule := ⟨"市、县（区）平安建设组织协调机构", "推动与相邻行政区域之间建立平安建设协作机制", "提升区域协同维护安全稳定的能力", []⟩
theorem rule_f044ec505346_8 (x : Record) :
    review check_f044ec505346_8 x = .missing ↔ gap check_f044ec505346_8 x :=
  missing_iff check_f044ec505346_8 x
example : tests check_f044ec505346_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海东市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586
原文节选
第十二条（节选）　市、县（区）平安建设组织协调机构应当推动建立健全矛盾纠纷多元化解机制，充分发挥人民调解、行政调解、司法调解、商事调解、诉讼、仲裁、行政裁决、行政复议等作用，促进社会矛盾纠纷及时有效化解。
并列三项任务
-/
def check_f044ec505346_12 : Rule := ⟨"市、县（区）平安建设组织协调机构", "推动建立健全矛盾纠纷多元化解机制", "充分发挥人民调解、行政调解、司法调解、商事调解、诉讼、仲裁、行政裁决、行政复议等作用", ["促进社会矛盾纠纷及时有效化解"]⟩
theorem rule_f044ec505346_12 (x : Record) :
    review check_f044ec505346_12 x = .missing ↔ gap check_f044ec505346_12 x :=
  missing_iff check_f044ec505346_12 x
example : tests check_f044ec505346_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海东市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586
原文节选
第二十二条（节选）　市、县（区）人民政府应当健全防范、打击治理电信网络诈骗协调工作机制，统筹推进本行政区域内防范、打击治理电信网络诈骗等工作。
并列两项任务
-/
def check_f044ec505346_22 : Rule := ⟨"市、县（区）人民政府", "健全防范、打击治理电信网络诈骗协调工作机制", "统筹推进本行政区域内防范、打击治理电信网络诈骗等工作", []⟩
theorem rule_f044ec505346_22 (x : Record) :
    review check_f044ec505346_22 x = .missing ↔ gap check_f044ec505346_22 x :=
  missing_iff check_f044ec505346_22 x
example : tests check_f044ec505346_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海东市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586
原文节选
第三十三条（节选）　卫生健康、公安、民政、司法行政等有关部门应当建立健全多方参与的精神障碍患者关爱帮扶工作机制，开展严重精神障碍患者信息采集、看护管理、医疗诊治、困难救助等工作。
并列两项任务
-/
def check_f044ec505346_33 : Rule := ⟨"卫生健康、公安、民政、司法行政等有关部门", "建立健全多方参与的精神障碍患者关爱帮扶工作机制", "开展严重精神障碍患者信息采集、看护管理、医疗诊治、困难救助等工作", []⟩
theorem rule_f044ec505346_33 (x : Record) :
    review check_f044ec505346_33 x = .missing ↔ gap check_f044ec505346_33 x :=
  missing_iff check_f044ec505346_33 x
example : tests check_f044ec505346_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海东市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586
原文节选
第四十条（节选）　市、县（区）平安建设组织协调机构应当加强公安专业平台、综治信息系统以及公共安全视频监控系统建设和联网应用，促进各平台、系统一体化应用和信息共享，推动各平台、系统与平安建设协同发展。
并列三项任务
-/
def check_f044ec505346_40 : Rule := ⟨"市、县（区）平安建设组织协调机构", "加强公安专业平台、综治信息系统以及公共安全视频监控系统建设和联网应用", "促进各平台、系统一体化应用和信息共享", ["推动各平台、系统与平安建设协同发展"]⟩
theorem rule_f044ec505346_40 (x : Record) :
    review check_f044ec505346_40 x = .missing ↔ gap check_f044ec505346_40 x :=
  missing_iff check_f044ec505346_40 x
example : tests check_f044ec505346_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海东市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586
原文节选
第四十一条（节选）　市、县（区）平安建设组织协调机构应当加强基层平台、系统工作人员专业化培训，提高业务水平，并提供必要的工作条件。
并列三项任务
-/
def check_f044ec505346_41 : Rule := ⟨"市、县（区）平安建设组织协调机构", "加强基层平台、系统工作人员专业化培训", "提高业务水平", ["并提供必要的工作条件"]⟩
theorem rule_f044ec505346_41 (x : Record) :
    review check_f044ec505346_41 x = .missing ↔ gap check_f044ec505346_41 x :=
  missing_iff check_f044ec505346_41 x
example : tests check_f044ec505346_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海东市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586
原文节选
第四十五条（节选）　市、县（区）平安建设组织协调机构应当建立健全平安建设工作考核评价体系，制定完善考核评价标准。
并列两项任务
-/
def check_f044ec505346_45 : Rule := ⟨"市、县（区）平安建设组织协调机构", "建立健全平安建设工作考核评价体系", "制定完善考核评价标准", []⟩
theorem rule_f044ec505346_45 (x : Record) :
    review check_f044ec505346_45 x = .missing ↔ gap check_f044ec505346_45 x :=
  missing_iff check_f044ec505346_45 x
example : tests check_f044ec505346_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第三十条（节选）　市、县（区）人民政府应当建设河湟文化传播展示场馆，促进河湟文化的传播、弘扬。
并列两项任务
-/
def check_1d37096abfea_30 : Rule := ⟨"市、县（区）人民政府", "建设河湟文化传播展示场馆", "促进河湟文化的传播、弘扬", []⟩
theorem rule_1d37096abfea_30 (x : Record) :
    review check_1d37096abfea_30 x = .missing ↔ gap check_1d37096abfea_30 x :=
  missing_iff check_1d37096abfea_30 x
example : tests check_1d37096abfea_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第三十五条（节选）　市、县（区）人民政府应当建立河湟文化人才培养、培训机制，开展河湟文化传承、传播的教学、研究工作。
并列两项任务
-/
def check_1d37096abfea_35 : Rule := ⟨"市、县（区）人民政府", "建立河湟文化人才培养、培训机制", "开展河湟文化传承、传播的教学、研究工作", []⟩
theorem rule_1d37096abfea_35 (x : Record) :
    review check_1d37096abfea_35 x = .missing ↔ gap check_1d37096abfea_35 x :=
  missing_iff check_1d37096abfea_35 x
example : tests check_1d37096abfea_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第三十六条（节选）　市、县（区）人民政府应当采取措施，鼓励和支持社会公众学习河湟文化知识和技艺。
并列两项任务
-/
def check_1d37096abfea_36 : Rule := ⟨"市、县（区）人民政府", "采取措施", "鼓励和支持社会公众学习河湟文化知识和技艺", []⟩
theorem rule_1d37096abfea_36 (x : Record) :
    review check_1d37096abfea_36 x = .missing ↔ gap check_1d37096abfea_36 x :=
  missing_iff check_1d37096abfea_36 x
example : tests check_1d37096abfea_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第四十一条（节选）　市、县（区）人民政府应当建立完善河湟文化传承保护基地，培育、孵化河湟文化产业，支持河湟文化成果转化利用。
并列三项任务
-/
def check_1d37096abfea_41 : Rule := ⟨"市、县（区）人民政府", "建立完善河湟文化传承保护基地", "培育、孵化河湟文化产业", ["支持河湟文化成果转化利用"]⟩
theorem rule_1d37096abfea_41 (x : Record) :
    review check_1d37096abfea_41 x = .missing ↔ gap check_1d37096abfea_41 x :=
  missing_iff check_1d37096abfea_41 x
example : tests check_1d37096abfea_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第五十条（节选）　市、县（区）人民政府应当鼓励和支持开发河湟饮食文化，开展河湟饮食文化的宣传、交流与推广。
并列两项任务
-/
def check_1d37096abfea_50 : Rule := ⟨"市、县（区）人民政府", "鼓励和支持开发河湟饮食文化", "开展河湟饮食文化的宣传、交流与推广", []⟩
theorem rule_1d37096abfea_50 (x : Record) :
    review check_1d37096abfea_50 x = .missing ↔ gap check_1d37096abfea_50 x :=
  missing_iff check_1d37096abfea_50 x
example : tests check_1d37096abfea_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海东市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bae52c9c438ed
原文节选
第十八条（节选）　市、县（区）人民政府应当制定、实施健康教育和健康促进规划，健全健康教育工作网络，加强机构和人才队伍建设，组织全社会开展健康教育和健康促进活动。
并列四项任务
-/
def check_872408d1a3ee_18 : Rule := ⟨"市、县（区）人民政府", "制定、实施健康教育和健康促进规划", "健全健康教育工作网络", ["加强机构和人才队伍建设", "组织全社会开展健康教育和健康促进活动"]⟩
theorem rule_872408d1a3ee_18 (x : Record) :
    review check_872408d1a3ee_18 x = .missing ↔ gap check_872408d1a3ee_18 x :=
  missing_iff check_872408d1a3ee_18 x
example : tests check_872408d1a3ee_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海东市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173bc5f79d624c1
原文节选
第二十一条（节选）　市、县（区）人民政府应当制定鼓励殡葬改革的惠民措施和优惠政策，引导群众参与殡葬移风易俗活动。
并列两项任务
-/
def check_80f7b6d93112_21 : Rule := ⟨"市、县（区）人民政府", "制定鼓励殡葬改革的惠民措施和优惠政策", "引导群众参与殡葬移风易俗活动", []⟩
theorem rule_80f7b6d93112_21 (x : Record) :
    review check_80f7b6d93112_21 x = .missing ↔ gap check_80f7b6d93112_21 x :=
  missing_iff check_80f7b6d93112_21 x
example : tests check_80f7b6d93112_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第七条（节选）　市、区人民政府应当加大绿色宜居城市建设的财政投入，探索建立多元化的投融资渠道。
并列两项任务
-/
def check_bb8826a2bb84_7 : Rule := ⟨"市、区人民政府", "加大绿色宜居城市建设的财政投入", "探索建立多元化的投融资渠道", []⟩
theorem rule_bb8826a2bb84_7 (x : Record) :
    review check_bb8826a2bb84_7 x = .missing ↔ gap check_bb8826a2bb84_7 x :=
  missing_iff check_bb8826a2bb84_7 x
example : tests check_bb8826a2bb84_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第十三条（节选）　市、区人民政府应当发展低碳绿色交通体系，建立以公共交通为主导的城市交通发展模式，提升中心城区之间、中心城区与西宁市区、各县乡镇与旅游景区的公共交通通达度。
并列三项任务
-/
def check_bb8826a2bb84_13 : Rule := ⟨"市、区人民政府", "发展低碳绿色交通体系", "建立以公共交通为主导的城市交通发展模式", ["提升中心城区之间、中心城区与西宁市区、各县乡镇与旅游景区的公共交通通达度"]⟩
theorem rule_bb8826a2bb84_13 (x : Record) :
    review check_bb8826a2bb84_13 x = .missing ↔ gap check_bb8826a2bb84_13 x :=
  missing_iff check_bb8826a2bb84_13 x
example : tests check_bb8826a2bb84_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第十二条（节选）　县（区）人民政府水务、农业农村主管部门应当加强农业生产用水基础设施建设，保障农业生产、环境绿化等用水供给。
并列两项任务
-/
def check_8935f8495fab_12 : Rule := ⟨"县（区）人民政府水务、农业农村主管部门", "加强农业生产用水基础设施建设", "保障农业生产、环境绿化等用水供给", []⟩
theorem rule_8935f8495fab_12 (x : Record) :
    review check_8935f8495fab_12 x = .missing ↔ gap check_8935f8495fab_12 x :=
  missing_iff check_8935f8495fab_12 x
example : tests check_8935f8495fab_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第十七条（节选）　市、县（区）、乡（镇）人民政府应当组织开展文化、体育、科技、卫生等下乡活动，推动全民阅读进农村、进农户。
并列两项任务
-/
def check_8935f8495fab_17 : Rule := ⟨"市、县（区）、乡（镇）人民政府", "组织开展文化、体育、科技、卫生等下乡活动", "推动全民阅读进农村、进农户", []⟩
theorem rule_8935f8495fab_17 (x : Record) :
    review check_8935f8495fab_17 x = .missing ↔ gap check_8935f8495fab_17 x :=
  missing_iff check_8935f8495fab_17 x
example : tests check_8935f8495fab_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第三十二条（节选）　县（区）人民政府相关部门、乡（镇）人民政府应当引导村庄制定乡村经济发展规划，保障乡村经济的可持续发展。
并列两项任务
-/
def check_8935f8495fab_32 : Rule := ⟨"县（区）人民政府相关部门、乡（镇）人民政府", "引导村庄制定乡村经济发展规划", "保障乡村经济的可持续发展", []⟩
theorem rule_8935f8495fab_32 (x : Record) :
    review check_8935f8495fab_32 x = .missing ↔ gap check_8935f8495fab_32 x :=
  missing_iff check_8935f8495fab_32 x
example : tests check_8935f8495fab_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第三十三条（节选）　市、县（区）、乡（镇）人民政府应当采取多种形式培养高素质农牧民，制定相关政策培育发展专业种养大户、农牧民专业合作社、家庭农牧场、农牧业产业化龙头企业等新型农业经营主体。
并列两项任务
-/
def check_8935f8495fab_33 : Rule := ⟨"市、县（区）、乡（镇）人民政府", "采取多种形式培养高素质农牧民", "制定相关政策培育发展专业种养大户、农牧民专业合作社、家庭农牧场、农牧业产业化龙头企业等新型农业经营主体", []⟩
theorem rule_8935f8495fab_33 (x : Record) :
    review check_8935f8495fab_33 x = .missing ↔ gap check_8935f8495fab_33 x :=
  missing_iff check_8935f8495fab_33 x
example : tests check_8935f8495fab_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第三十四条（节选）　村民委员会应当支持和组织村民以流转承包土地经营权、股份合作等方式，开展高原绿色、有机富硒、特色种植养殖等特色产业的适度规模经营。
并列两项任务
-/
def check_8935f8495fab_34 : Rule := ⟨"村民委员会", "支持和组织村民以流转承包土地经营权、股份合作等方式", "开展高原绿色、有机富硒、特色种植养殖等特色产业的适度规模经营", []⟩
theorem rule_8935f8495fab_34 (x : Record) :
    review check_8935f8495fab_34 x = .missing ↔ gap check_8935f8495fab_34 x :=
  missing_iff check_8935f8495fab_34 x
example : tests check_8935f8495fab_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第三十五条（节选）　市、县（区）、乡（镇）人民政府应当引导和帮助农畜产品生产经营主体与批发市场、超市、餐饮行业等产销对接，采取便民菜店、农畜产品直通车等多种零售经营方式销售农产品。
并列两项任务
-/
def check_8935f8495fab_35 : Rule := ⟨"市、县（区）、乡（镇）人民政府", "引导和帮助农畜产品生产经营主体与批发市场、超市、餐饮行业等产销对接", "采取便民菜店、农畜产品直通车等多种零售经营方式销售农产品", []⟩
theorem rule_8935f8495fab_35 (x : Record) :
    review check_8935f8495fab_35 x = .missing ↔ gap check_8935f8495fab_35 x :=
  missing_iff check_8935f8495fab_35 x
example : tests check_8935f8495fab_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第四十七条（节选）　市、县（区）人民政府应当统筹各类乡村建设项目资金用于美丽乡村建设，建立健全美丽乡村建设资金管理制度。
并列两项任务
-/
def check_8935f8495fab_47 : Rule := ⟨"市、县（区）人民政府", "统筹各类乡村建设项目资金用于美丽乡村建设", "建立健全美丽乡村建设资金管理制度", []⟩
theorem rule_8935f8495fab_47 (x : Record) :
    review check_8935f8495fab_47 x = .missing ↔ gap check_8935f8495fab_47 x :=
  missing_iff check_8935f8495fab_47 x
example : tests check_8935f8495fab_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第四十九条（节选）　市、县（区）、乡（镇）人民政府应当完善人才服务体系，吸引农牧业科技人才下乡，鼓励大学生到农村创业就业；
并列三项任务
-/
def check_8935f8495fab_49 : Rule := ⟨"市、县（区）、乡（镇）人民政府", "完善人才服务体系", "吸引农牧业科技人才下乡", ["鼓励大学生到农村创业就业"]⟩
theorem rule_8935f8495fab_49 (x : Record) :
    review check_8935f8495fab_49 x = .missing ↔ gap check_8935f8495fab_49 x :=
  missing_iff check_8935f8495fab_49 x
example : tests check_8935f8495fab_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海东市高原特色农作物种质资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f11bac6c2383
原文节选
第二十五条（节选）　市、县（区）人民政府农业农村主管部门应当制定措施，保障农作物种质资源科技人员在繁育基地从事科研和技术推广工作。
并列两项任务
-/
def check_edde271e7cee_25 : Rule := ⟨"市、县（区）人民政府农业农村主管部门", "制定措施", "保障农作物种质资源科技人员在繁育基地从事科研和技术推广工作", []⟩
theorem rule_edde271e7cee_25 (x : Record) :
    review check_edde271e7cee_25 x = .missing ↔ gap check_edde271e7cee_25 x :=
  missing_iff check_edde271e7cee_25 x
example : tests check_edde271e7cee_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
