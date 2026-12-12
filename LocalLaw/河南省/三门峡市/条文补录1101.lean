import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《三门峡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb118c21b4197
原文节选
第十八条（节选）　市、县（市）、区人民政府古树名木主管部门应当建立古树名木分级保护巡查制度，明确巡查责任人、责任区域、巡查要求等事项。
并列两项任务
-/
def check_14725648f1b8_18 : Rule := ⟨"市、县（市）、区人民政府古树名木主管部门", "建立古树名木分级保护巡查制度", "明确巡查责任人、责任区域、巡查要求等事项", []⟩
theorem rule_14725648f1b8_18 (x : Record) :
    review check_14725648f1b8_18 x = .missing ↔ gap check_14725648f1b8_18 x :=
  missing_iff check_14725648f1b8_18 x
example : tests check_14725648f1b8_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《三门峡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804ee9fb1ac5
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当统筹城乡道路建设，优化公路网布局，推进绕城公路规划建设，实施重型车辆绕城行驶，提高乡村道路硬化比例。
并列五项任务
-/
def check_6706978b09b5_34 : Rule := ⟨"市、县（市、区）人民政府", "统筹城乡道路建设", "优化公路网布局", ["推进绕城公路规划建设", "实施重型车辆绕城行驶", "提高乡村道路硬化比例"]⟩
theorem rule_6706978b09b5_34 (x : Record) :
    review check_6706978b09b5_34 x = .missing ↔ gap check_6706978b09b5_34 x :=
  missing_iff check_6706978b09b5_34 x
example : tests check_6706978b09b5_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《三门峡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804ee9fb1ac5
原文节选
第三十六条（节选）　市、县（市、区）人民政府及其农业农村等部门应当制定鼓励政策，支持秸秆等生物质资源消纳处置，推进秸秆肥料化、饲料化、能源化、工业原料化和食用菌基料化开发，加大对秸秆还田、收集一体化农业机械的财政补贴力度。
并列四项任务
-/
def check_6706978b09b5_36 : Rule := ⟨"市、县（市、区）人民政府及其农业农村等部门", "制定鼓励政策", "支持秸秆等生物质资源消纳处置", ["推进秸秆肥料化、饲料化、能源化、工业原料化和食用菌基料化开发", "加大对秸秆还田、收集一体化农业机械的财政补贴力度"]⟩
theorem rule_6706978b09b5_36 (x : Record) :
    review check_6706978b09b5_36 x = .missing ↔ gap check_6706978b09b5_36 x :=
  missing_iff check_6706978b09b5_36 x
example : tests check_6706978b09b5_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《三门峡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804ee9fb1ac5
原文节选
第四十一条（节选）　气象机构应当提供大气污染气象资料，配合做好空气质量预报工作和生活服务指导。
并列两项任务
-/
def check_6706978b09b5_41 : Rule := ⟨"气象机构", "提供大气污染气象资料", "配合做好空气质量预报工作和生活服务指导", []⟩
theorem rule_6706978b09b5_41 (x : Record) :
    review check_6706978b09b5_41 x = .missing ↔ gap check_6706978b09b5_41 x :=
  missing_iff check_6706978b09b5_41 x
example : tests check_6706978b09b5_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《三门峡市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01945d715b7a32bc
原文节选
第十一条（节选）　县（市）、区人民政府应当设置居家社区养老服务设施，发挥资源统筹、服务主体孵化、人员培训等功能。
并列两项任务
-/
def check_5af196fa6a08_11 : Rule := ⟨"县（市）、区人民政府", "设置居家社区养老服务设施", "发挥资源统筹、服务主体孵化、人员培训等功能", []⟩
theorem rule_5af196fa6a08_11 (x : Record) :
    review check_5af196fa6a08_11 x = .missing ↔ gap check_5af196fa6a08_11 x :=
  missing_iff check_5af196fa6a08_11 x
example : tests check_5af196fa6a08_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《三门峡市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01945d715b7a32bc
原文节选
第二十四条（节选）　市、县（市）、区人民政府应当建立居家社区养老服务综合评估体系，加强对本行政区域居家社区养老服务工作的管理和监督。
并列两项任务
-/
def check_5af196fa6a08_24 : Rule := ⟨"市、县（市）、区人民政府", "建立居家社区养老服务综合评估体系", "加强对本行政区域居家社区养老服务工作的管理和监督", []⟩
theorem rule_5af196fa6a08_24 (x : Record) :
    review check_5af196fa6a08_24 x = .missing ↔ gap check_5af196fa6a08_24 x :=
  missing_iff check_5af196fa6a08_24 x
example : tests check_5af196fa6a08_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《三门峡市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01945d715b7a32bc
原文节选
第三十一条（节选）　市、县（市）、区人民政府民政部门应当完善智慧养老综合服务平台和居家老年人信息库，及时公布和更新政府提供的居家社区养老服务项目、养老服务机构名录等信息，提供政策咨询、信息查询、供需对接等服务。
并列三项任务
-/
def check_5af196fa6a08_31 : Rule := ⟨"市、县（市）、区人民政府民政部门", "完善智慧养老综合服务平台和居家老年人信息库", "及时公布和更新政府提供的居家社区养老服务项目、养老服务机构名录等信息", ["提供政策咨询、信息查询、供需对接等服务"]⟩
theorem rule_5af196fa6a08_31 (x : Record) :
    review check_5af196fa6a08_31 x = .missing ↔ gap check_5af196fa6a08_31 x :=
  missing_iff check_5af196fa6a08_31 x
example : tests check_5af196fa6a08_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《三门峡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019197fd460c2a5b
原文节选
第二十二条（节选）　特种设备安全监督管理部门应当推进电梯应急救援机制和能力建设，加强救援信息共享和专业技能培训，推动特种设备行业协会等组织提高社会互助救援能力。
并列三项任务
-/
def check_15acfa3d6f96_22 : Rule := ⟨"特种设备安全监督管理部门", "推进电梯应急救援机制和能力建设", "加强救援信息共享和专业技能培训", ["推动特种设备行业协会等组织提高社会互助救援能力"]⟩
theorem rule_15acfa3d6f96_22 (x : Record) :
    review check_15acfa3d6f96_22 x = .missing ↔ gap check_15acfa3d6f96_22 x :=
  missing_iff check_15acfa3d6f96_22 x
example : tests check_15acfa3d6f96_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《三门峡市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec4d1d3f5a5f
原文节选
第九条（节选）　工会、共青团、妇联、文联、科协、关工委、老促会等组织应当发挥各自优势，开展相关红色资源保护利用工作。
并列两项任务
-/
def check_481235dcac19_9 : Rule := ⟨"工会、共青团、妇联、文联、科协、关工委、老促会等组织", "发挥各自优势", "开展相关红色资源保护利用工作", []⟩
theorem rule_481235dcac19_9 (x : Record) :
    review check_481235dcac19_9 x = .missing ↔ gap check_481235dcac19_9 x :=
  missing_iff check_481235dcac19_9 x
example : tests check_481235dcac19_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《三门峡市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec4d1d3f5a5f
原文节选
第二十一条（节选）　市、县（市）、区人民政府应当建立红色资源数据库，加强数字化、信息化建设及成果运用，推进共建共享。
并列三项任务
-/
def check_481235dcac19_21 : Rule := ⟨"市、县（市）、区人民政府", "建立红色资源数据库", "加强数字化、信息化建设及成果运用", ["推进共建共享"]⟩
theorem rule_481235dcac19_21 (x : Record) :
    review check_481235dcac19_21 x = .missing ↔ gap check_481235dcac19_21 x :=
  missing_iff check_481235dcac19_21 x
example : tests check_481235dcac19_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河南小秦岭国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080509e080e6c
原文节选
第六条（节选）　三门峡市人民政府应当加强对小秦岭保护区保护工作的领导，组织生态环境、自然资源、林业、农业农村、水利、住房和城乡建设、发展改革、财政、公安、应急管理等有关行政主管部门建立联席会议制度和联合执法工作机制，研究、协调、解决小秦岭保护区相关问题，妥善处理小秦岭保护区保护与当地经济社会发展和居民生产、生活的关系。
并列四项任务
-/
def check_c3e40b26f7a9_6 : Rule := ⟨"三门峡市人民政府", "加强对小秦岭保护区保护工作的领导", "组织生态环境、自然资源、林业、农业农村、水利、住房和城乡建设、发展改革、财政、公安、应急管理等有关行政主管部门建立联席会议制度和联合执法工作机制", ["研究、协调、解决小秦岭保护区相关问题", "妥善处理小秦岭保护区保护与当地经济社会发展和居民生产、生活的关系"]⟩
theorem rule_c3e40b26f7a9_6 (x : Record) :
    review check_c3e40b26f7a9_6 x = .missing ↔ gap check_c3e40b26f7a9_6 x :=
  missing_iff check_c3e40b26f7a9_6 x
example : tests check_c3e40b26f7a9_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
