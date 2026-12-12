import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《陇南市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2a216d2e2663
原文节选
第十三条（节选）　市、县（区）人民政府应当统筹、协调、指导、督促有关部门做好留守儿童关爱保护工作，协调机制具体工作由同级民政部门承担。
并列两项任务
-/
def check_6181c52bb955_13 : Rule := ⟨"市、县（区）人民政府", "统筹、协调、指导、督促有关部门做好留守儿童关爱保护工作", "协调机制具体工作由同级民政部门承担", []⟩
theorem rule_6181c52bb955_13 (x : Record) :
    review check_6181c52bb955_13 x = .missing ↔ gap check_6181c52bb955_13 x :=
  missing_iff check_6181c52bb955_13 x
example : tests check_6181c52bb955_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陇南市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b502837df4eba
原文节选
第七条（节选）　市、县（区）人民政府应当发挥财政资金的导向作用，支持农村基础设施、公共服务设施建设。
并列两项任务
-/
def check_a64400ca802b_7 : Rule := ⟨"市、县（区）人民政府", "发挥财政资金的导向作用", "支持农村基础设施、公共服务设施建设", []⟩
theorem rule_a64400ca802b_7 (x : Record) :
    review check_a64400ca802b_7 x = .missing ↔ gap check_a64400ca802b_7 x :=
  missing_iff check_a64400ca802b_7 x
example : tests check_a64400ca802b_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陇南市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b502837df4eba
原文节选
第十六条（节选）　市、县（区）人民政府应当统筹推进农村供水设施改造，提高村庄自来水普及率和集中供水率，保障供水设施和排水管网（沟渠）布局合理、便于维护。
并列三项任务
-/
def check_a64400ca802b_16 : Rule := ⟨"市、县（区）人民政府", "统筹推进农村供水设施改造", "提高村庄自来水普及率和集中供水率", ["保障供水设施和排水管网（沟渠）布局合理、便于维护"]⟩
theorem rule_a64400ca802b_16 (x : Record) :
    review check_a64400ca802b_16 x = .missing ↔ gap check_a64400ca802b_16 x :=
  missing_iff check_a64400ca802b_16 x
example : tests check_a64400ca802b_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陇南市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b502837df4eba
原文节选
第三十一条（节选）　市、县（区）人民政府农业农村主管部门应当支持发展以中药材、花椒、橄榄油、核桃、畜牧业等为主的特色优势主导产业和以苹果、蔬菜、食用菌、中蜂、茶叶等为主的区域特色产业，建设现代农业产业园区、产业强镇和产业集群，加强农产品品牌建设，拓宽农民增收渠道。
并列四项任务
-/
def check_a64400ca802b_31 : Rule := ⟨"市、县（区）人民政府农业农村主管部门", "支持发展以中药材、花椒、橄榄油、核桃、畜牧业等为主的特色优势主导产业和以苹果、蔬菜、食用菌、中蜂、茶叶等为主的区域特色产业", "建设现代农业产业园区、产业强镇和产业集群", ["加强农产品品牌建设", "拓宽农民增收渠道"]⟩
theorem rule_a64400ca802b_31 (x : Record) :
    review check_a64400ca802b_31 x = .missing ↔ gap check_a64400ca802b_31 x :=
  missing_iff check_a64400ca802b_31 x
example : tests check_a64400ca802b_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陇南市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b502837df4eba
原文节选
第三十四条（节选）　各级人民政府和市、县（区）人民政府农业农村主管部门应当推进农业机械化发展，支持引进推广适应山地丘陵作业的农业机械，落实农机购置与应用补贴政策，推进农业机械化、数字化、智能化，加快农机农艺融合，提高农机社会化服务水平。
并列六项任务
-/
def check_a64400ca802b_34 : Rule := ⟨"各级人民政府和市、县（区）人民政府农业农村主管部门", "推进农业机械化发展", "支持引进推广适应山地丘陵作业的农业机械", ["落实农机购置与应用补贴政策", "推进农业机械化、数字化、智能化", "加快农机农艺融合", "提高农机社会化服务水平"]⟩
theorem rule_a64400ca802b_34 (x : Record) :
    review check_a64400ca802b_34 x = .missing ↔ gap check_a64400ca802b_34 x :=
  missing_iff check_a64400ca802b_34 x
example : tests check_a64400ca802b_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陇南市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b502837df4eba
原文节选
第三十六条（节选）　市、县（区）人民政府、法院、检察院应当加强乡村法律援助、司法救助工作，推进人民调解、行政调解和司法调解有机衔接，健全完善乡村矛盾纠纷多元预防、调处化解和回访工作机制，提高法治乡村建设水平。
并列四项任务
-/
def check_a64400ca802b_36 : Rule := ⟨"市、县（区）人民政府、法院、检察院", "加强乡村法律援助、司法救助工作", "推进人民调解、行政调解和司法调解有机衔接", ["健全完善乡村矛盾纠纷多元预防、调处化解和回访工作机制", "提高法治乡村建设水平"]⟩
theorem rule_a64400ca802b_36 (x : Record) :
    review check_a64400ca802b_36 x = .missing ↔ gap check_a64400ca802b_36 x :=
  missing_iff check_a64400ca802b_36 x
example : tests check_a64400ca802b_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陇南市哈达铺红军长征旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187ee96cb2f7a1a
原文节选
第十一条（节选）　宕昌县人民政府文物主管部门应当公布举报和投诉方式，及时处理举报和投诉，并告知处理结果。
并列三项任务
-/
def check_df932d460ccb_11 : Rule := ⟨"宕昌县人民政府文物主管部门", "公布举报和投诉方式", "及时处理举报和投诉", ["并告知处理结果"]⟩
theorem rule_df932d460ccb_11 (x : Record) :
    review check_df932d460ccb_11 x = .missing ↔ gap check_df932d460ccb_11 x :=
  missing_iff check_df932d460ccb_11 x
example : tests check_df932d460ccb_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陇南市城乡环境卫生综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a065a2612b0ff2
原文节选
第七条（节选）　市、县（区）人民政府应当建立城乡环境卫生综合治理资金保障机制，加大城乡环境卫生基础设施建设经费的投入。
并列两项任务
-/
def check_f6fb202c9c35_7 : Rule := ⟨"市、县（区）人民政府", "建立城乡环境卫生综合治理资金保障机制", "加大城乡环境卫生基础设施建设经费的投入", []⟩
theorem rule_f6fb202c9c35_7 (x : Record) :
    review check_f6fb202c9c35_7 x = .missing ↔ gap check_f6fb202c9c35_7 x :=
  missing_iff check_f6fb202c9c35_7 x
example : tests check_f6fb202c9c35_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陇南市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd622d7971698
原文节选
第十条（节选）　市、县（区）、乡（镇）人民政府及相关部门应当加强机动车停车场管理相关法律法规的宣传教育，提高停车场依法服务管理水平和停车人文明停车自觉性。
并列两项任务
-/
def check_0eab1c420efe_10 : Rule := ⟨"市、县（区）、乡（镇）人民政府及相关部门", "加强机动车停车场管理相关法律法规的宣传教育", "提高停车场依法服务管理水平和停车人文明停车自觉性", []⟩
theorem rule_0eab1c420efe_10 (x : Record) :
    review check_0eab1c420efe_10 x = .missing ↔ gap check_0eab1c420efe_10 x :=
  missing_iff check_0eab1c420efe_10 x
example : tests check_0eab1c420efe_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陇南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0
原文节选
第四十三条（节选）　物业服务人应当建立健全物业共有部分运行状况的定期检查维护制度，加强对电梯、消防、配电房、室外搁置物、室外悬挂物、建筑幕墙等设施设备安全状况的日常巡查。
并列两项任务
-/
def check_7c74d41aef51_43 : Rule := ⟨"物业服务人", "建立健全物业共有部分运行状况的定期检查维护制度", "加强对电梯、消防、配电房、室外搁置物、室外悬挂物、建筑幕墙等设施设备安全状况的日常巡查", []⟩
theorem rule_7c74d41aef51_43 (x : Record) :
    review check_7c74d41aef51_43 x = .missing ↔ gap check_7c74d41aef51_43 x :=
  missing_iff check_7c74d41aef51_43 x
example : tests check_7c74d41aef51_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陇南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065a085216769
原文节选
第二十八条（节选）　市、县（区）人民政府应当建立由政府负责人召集、生态环境主管部门承担日常工作的饮用水水源地保护工作联席会议制度，协调解决重大问题，开展联合监测、联合执法、应急联动、信息通报等工作。
并列三项任务
-/
def check_83f1837a87aa_28 : Rule := ⟨"市、县（区）人民政府", "建立由政府负责人召集、生态环境主管部门承担日常工作的饮用水水源地保护工作联席会议制度", "协调解决重大问题", ["开展联合监测、联合执法、应急联动、信息通报等工作"]⟩
theorem rule_83f1837a87aa_28 (x : Record) :
    review check_83f1837a87aa_28 x = .missing ↔ gap check_83f1837a87aa_28 x :=
  missing_iff check_83f1837a87aa_28 x
example : tests check_83f1837a87aa_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陇南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065a085216769
原文节选
第二十九条（节选）　市、县（区）人民政府应当建立饮用水水质监测、信息共享及联动预警机制，组织生态环境、水行政、住房和城乡建设、卫生健康等部门至少每季度向社会公开一次饮用水安全状况信息。
并列两项任务
-/
def check_83f1837a87aa_29 : Rule := ⟨"市、县（区）人民政府", "建立饮用水水质监测、信息共享及联动预警机制", "组织生态环境、水行政、住房和城乡建设、卫生健康等部门至少每季度向社会公开一次饮用水安全状况信息", []⟩
theorem rule_83f1837a87aa_29 (x : Record) :
    review check_83f1837a87aa_29 x = .missing ↔ gap check_83f1837a87aa_29 x :=
  missing_iff check_83f1837a87aa_29 x
example : tests check_83f1837a87aa_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
