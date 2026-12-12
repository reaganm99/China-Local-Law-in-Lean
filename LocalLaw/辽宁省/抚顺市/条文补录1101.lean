import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《抚顺市促进旅游产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747be4430e142c
原文节选
第五条（节选）　市、县（区）人民政府应当建立健全旅游业发展市场综合协调机制，完善统一的旅游市场监管联动机制和信息反馈机制，统筹解决旅游发展和管理中的重大问题。
并列三项任务
-/
def check_81282ad65c31_5 : Rule := ⟨"市、县（区）人民政府", "建立健全旅游业发展市场综合协调机制", "完善统一的旅游市场监管联动机制和信息反馈机制", ["统筹解决旅游发展和管理中的重大问题"]⟩
theorem rule_81282ad65c31_5 (x : Record) :
    review check_81282ad65c31_5 x = .missing ↔ gap check_81282ad65c31_5 x :=
  missing_iff check_81282ad65c31_5 x
example : tests check_81282ad65c31_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《抚顺市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710f5488430ff9
原文节选
第十三条（节选）　市、县(区)人民政府应当制定产业激励政策，推动民营经济产业升级、产业链条延伸、产业集群完善。
并列两项任务
-/
def check_80aaaaa7d9dc_13 : Rule := ⟨"市、县(区)人民政府", "制定产业激励政策", "推动民营经济产业升级、产业链条延伸、产业集群完善", []⟩
theorem rule_80aaaaa7d9dc_13 (x : Record) :
    review check_80aaaaa7d9dc_13 x = .missing ↔ gap check_80aaaaa7d9dc_13 x :=
  missing_iff check_80aaaaa7d9dc_13 x
example : tests check_80aaaaa7d9dc_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《抚顺市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710f5488430ff9
原文节选
第十七条（节选）　市、县(区)人民政府应当提供培训服务，帮助县域民营经济组织提升营销管理、市场拓展、风险控制等能力。
并列两项任务
-/
def check_80aaaaa7d9dc_17 : Rule := ⟨"市、县(区)人民政府", "提供培训服务", "帮助县域民营经济组织提升营销管理、市场拓展、风险控制等能力", []⟩
theorem rule_80aaaaa7d9dc_17 (x : Record) :
    review check_80aaaaa7d9dc_17 x = .missing ↔ gap check_80aaaaa7d9dc_17 x :=
  missing_iff check_80aaaaa7d9dc_17 x
example : tests check_80aaaaa7d9dc_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文节选
第四条（节选）　市、县人民政府应当设立规划委员会，研究审议城乡规划的重大事项。
并列两项任务
-/
def check_65f26fa73389_4 : Rule := ⟨"市、县人民政府", "设立规划委员会", "研究审议城乡规划的重大事项", []⟩
theorem rule_65f26fa73389_4 (x : Record) :
    review check_65f26fa73389_4 x = .missing ↔ gap check_65f26fa73389_4 x :=
  missing_iff check_65f26fa73389_4 x
example : tests check_65f26fa73389_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《抚顺市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa58e34593538
原文节选
第二十五条（节选）　市、县人民政府应当制定公共交通突发事件应急预案，建立应急处置联动机制，协调、解决公共交通安全方面的重大问题。
并列三项任务
-/
def check_3b5b6e0a5ba0_25 : Rule := ⟨"市、县人民政府", "制定公共交通突发事件应急预案", "建立应急处置联动机制", ["协调、解决公共交通安全方面的重大问题"]⟩
theorem rule_3b5b6e0a5ba0_25 (x : Record) :
    review check_3b5b6e0a5ba0_25 x = .missing ↔ gap check_3b5b6e0a5ba0_25 x :=
  missing_iff check_3b5b6e0a5ba0_25 x
example : tests check_3b5b6e0a5ba0_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《抚顺市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa58e34593538
原文节选
第三十条（节选）　市、县人民政府应当推进信息技术在城市公共汽车客运领域的应用，建设车辆运营智能调度管理系统、企业管理信息系统、公交服务与安全监管系统、公众出行信息服务系统和应急处置系统等。
并列两项任务
-/
def check_3b5b6e0a5ba0_30 : Rule := ⟨"市、县人民政府", "推进信息技术在城市公共汽车客运领域的应用", "建设车辆运营智能调度管理系统、企业管理信息系统、公交服务与安全监管系统、公众出行信息服务系统和应急处置系统等", []⟩
theorem rule_3b5b6e0a5ba0_30 (x : Record) :
    review check_3b5b6e0a5ba0_30 x = .missing ↔ gap check_3b5b6e0a5ba0_30 x :=
  missing_iff check_3b5b6e0a5ba0_30 x
example : tests check_3b5b6e0a5ba0_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《抚顺市堆场扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf81c76f27e20
原文节选
第五条（节选）　市、县（区）人民政府应当建立堆场扬尘污染防治投诉举报和协调处理工作机制，设置统一的投诉举报平台，公布投诉举报电话。
并列三项任务
-/
def check_b6e44c453ae2_5 : Rule := ⟨"市、县（区）人民政府", "建立堆场扬尘污染防治投诉举报和协调处理工作机制", "设置统一的投诉举报平台", ["公布投诉举报电话"]⟩
theorem rule_b6e44c453ae2_5 (x : Record) :
    review check_b6e44c453ae2_5 x = .missing ↔ gap check_b6e44c453ae2_5 x :=
  missing_iff check_b6e44c453ae2_5 x
example : tests check_b6e44c453ae2_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《抚顺市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019469d68b4577d5
原文节选
第十三条（节选）　市、县（区）人民政府应当开展老年人宜居社区建设，推动社区服务场所和已建成住宅小区的公共出入口、坡道、电梯、楼梯、公厕、广场、绿地等与老年人日常生活密切相关的公共设施的无障碍改造。
并列两项任务
-/
def check_2adb98857260_13 : Rule := ⟨"市、县（区）人民政府", "开展老年人宜居社区建设", "推动社区服务场所和已建成住宅小区的公共出入口、坡道、电梯、楼梯、公厕、广场、绿地等与老年人日常生活密切相关的公共设施的无障碍改造", []⟩
theorem rule_2adb98857260_13 (x : Record) :
    review check_2adb98857260_13 x = .missing ↔ gap check_2adb98857260_13 x :=
  missing_iff check_2adb98857260_13 x
example : tests check_2adb98857260_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《抚顺市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019469d68b4577d5
原文节选
第二十四条（节选）　市、县（区）人民政府及其有关部门应当扶持和发展居家养老志愿服务组织，建立健全志愿服务激励机制。
并列两项任务
-/
def check_2adb98857260_24 : Rule := ⟨"市、县（区）人民政府及其有关部门", "扶持和发展居家养老志愿服务组织", "建立健全志愿服务激励机制", []⟩
theorem rule_2adb98857260_24 (x : Record) :
    review check_2adb98857260_24 x = .missing ↔ gap check_2adb98857260_24 x :=
  missing_iff check_2adb98857260_24 x
example : tests check_2adb98857260_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《抚顺市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019469d68b4577d5
原文节选
第二十五条（节选）　市、县（区）人民政府应当加强跨区域居家养老服务的交流合作和协同发展，推进标准互认、资源互补、信息互通、市场共享。
并列两项任务
-/
def check_2adb98857260_25 : Rule := ⟨"市、县（区）人民政府", "加强跨区域居家养老服务的交流合作和协同发展", "推进标准互认、资源互补、信息互通、市场共享", []⟩
theorem rule_2adb98857260_25 (x : Record) :
    review check_2adb98857260_25 x = .missing ↔ gap check_2adb98857260_25 x :=
  missing_iff check_2adb98857260_25 x
example : tests check_2adb98857260_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《抚顺市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019469d68b4577d5
原文节选
第三十四条（节选）　卫生健康、医疗保障部门应当建立和完善居家老年人健康服务体系，实施和推进医养结合。
并列两项任务
-/
def check_2adb98857260_34 : Rule := ⟨"卫生健康、医疗保障部门", "建立和完善居家老年人健康服务体系", "实施和推进医养结合", []⟩
theorem rule_2adb98857260_34 (x : Record) :
    review check_2adb98857260_34 x = .missing ↔ gap check_2adb98857260_34 x :=
  missing_iff check_2adb98857260_34 x
example : tests check_2adb98857260_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《抚顺市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c501821af13d7708ca
原文节选
第六条（节选）　市、县（区）人民政府应当推进停车服务、管理、执法的信息化和智能化，建立停车综合管理信息服务系统，推广停车科技应用，鼓励引入云计算、大数据和物联网等先进技术，发展智能引导和公共停车应用软件。
并列五项任务
-/
def check_6ed75a1ca7b4_6 : Rule := ⟨"市、县（区）人民政府", "推进停车服务、管理、执法的信息化和智能化", "建立停车综合管理信息服务系统", ["推广停车科技应用", "鼓励引入云计算、大数据和物联网等先进技术", "发展智能引导和公共停车应用软件"]⟩
theorem rule_6ed75a1ca7b4_6 (x : Record) :
    review check_6ed75a1ca7b4_6 x = .missing ↔ gap check_6ed75a1ca7b4_6 x :=
  missing_iff check_6ed75a1ca7b4_6 x
example : tests check_6ed75a1ca7b4_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《抚顺市森林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019bf820725010f6
原文节选
第二十五条（节选）　市、县（区）人民政府应当加强公益林的建设，实施严格保护，监督公益林管理责任单位科学经营。
并列三项任务
-/
def check_6de4a3562e15_25 : Rule := ⟨"市、县（区）人民政府", "加强公益林的建设", "实施严格保护", ["监督公益林管理责任单位科学经营"]⟩
theorem rule_6de4a3562e15_25 (x : Record) :
    review check_6de4a3562e15_25 x = .missing ↔ gap check_6de4a3562e15_25 x :=
  missing_iff check_6de4a3562e15_25 x
example : tests check_6de4a3562e15_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《抚顺市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282feaf67370
原文节选
第十二条（节选）　司法机关、行政执法机关应当组织本单位人员学法用法，提高依法行使公共权力的能力。
并列两项任务
-/
def check_f7b888c6c7c2_12 : Rule := ⟨"司法机关、行政执法机关", "组织本单位人员学法用法", "提高依法行使公共权力的能力", []⟩
theorem rule_f7b888c6c7c2_12 (x : Record) :
    review check_f7b888c6c7c2_12 x = .missing ↔ gap check_f7b888c6c7c2_12 x :=
  missing_iff check_f7b888c6c7c2_12 x
example : tests check_f7b888c6c7c2_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《抚顺市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282feaf67370
原文节选
第十五条（节选）　市、县（区）人民政府文化、新闻出版、广播电视等部门应当加强法治文化建设，推进法治文化教育基地和阵地建设。
并列两项任务
-/
def check_f7b888c6c7c2_15 : Rule := ⟨"市、县（区）人民政府文化、新闻出版、广播电视等部门", "加强法治文化建设", "推进法治文化教育基地和阵地建设", []⟩
theorem rule_f7b888c6c7c2_15 (x : Record) :
    review check_f7b888c6c7c2_15 x = .missing ↔ gap check_f7b888c6c7c2_15 x :=
  missing_iff check_f7b888c6c7c2_15 x
example : tests check_f7b888c6c7c2_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《抚顺市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285910c81870
原文节选
第四条（节选）　国家机关、社会团体、企业事业单位、社区、村民委员会及其他组织应当开展依法、安全、文明燃放烟花爆竹的宣传、教育，协助做好烟花爆竹燃放管理工作。
并列两项任务
-/
def check_228142670d22_4 : Rule := ⟨"国家机关、社会团体、企业事业单位、社区、村民委员会及其他组织", "开展依法、安全、文明燃放烟花爆竹的宣传、教育", "协助做好烟花爆竹燃放管理工作", []⟩
theorem rule_228142670d22_4 (x : Record) :
    review check_228142670d22_4 x = .missing ↔ gap check_228142670d22_4 x :=
  missing_iff check_228142670d22_4 x
example : tests check_228142670d22_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第六十五条（节选）　住宅专项维修资金管理部门应当建立住宅专项维修资金查询制度，接受业主、公有住房售房单位对其分户账中住宅专项维修资金使用、增值收益和账面余额的查询。
并列两项任务
-/
def check_59f22f234ef8_65 : Rule := ⟨"住宅专项维修资金管理部门", "建立住宅专项维修资金查询制度", "接受业主、公有住房售房单位对其分户账中住宅专项维修资金使用、增值收益和账面余额的查询", []⟩
theorem rule_59f22f234ef8_65 (x : Record) :
    review check_59f22f234ef8_65 x = .missing ↔ gap check_59f22f234ef8_65 x :=
  missing_iff check_59f22f234ef8_65 x
example : tests check_59f22f234ef8_65 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《抚顺市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5d3c017f205f67746612
原文节选
第九条（节选）　市、县（区）人民政府及有关部门应当加强宣传工作，培育公众生活垃圾分类的文明意识和养成生活垃圾分类的文明习惯。
并列两项任务
-/
def check_5bd3e7a2b4f3_9 : Rule := ⟨"市、县（区）人民政府及有关部门", "加强宣传工作", "培育公众生活垃圾分类的文明意识和养成生活垃圾分类的文明习惯", []⟩
theorem rule_5bd3e7a2b4f3_9 (x : Record) :
    review check_5bd3e7a2b4f3_9 x = .missing ↔ gap check_5bd3e7a2b4f3_9 x :=
  missing_iff check_5bd3e7a2b4f3_9 x
example : tests check_5bd3e7a2b4f3_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《抚顺市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae709f7226e1
原文节选
第三十条（节选）　市、县（区）教育行政主管部门应当指导和监督本行政区域内的学校利用红色资源开展革命传统教育、爱国主义教育和社会主义教育，统筹编撰红色教育读物。
并列两项任务
-/
def check_b828ce1a951d_30 : Rule := ⟨"市、县（区）教育行政主管部门", "指导和监督本行政区域内的学校利用红色资源开展革命传统教育、爱国主义教育和社会主义教育", "统筹编撰红色教育读物", []⟩
theorem rule_b828ce1a951d_30 (x : Record) :
    review check_b828ce1a951d_30 x = .missing ↔ gap check_b828ce1a951d_30 x :=
  missing_iff check_b828ce1a951d_30 x
example : tests check_b828ce1a951d_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《抚顺市自主创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128190ec159dc
原文节选
第十八条（节选）　市、县、区人民政府应当制定并实施科学技术人员培养规划、计划，完善人才培养选拔制度。
并列两项任务
-/
def check_a3d245287a44_18 : Rule := ⟨"市、县、区人民政府", "制定并实施科学技术人员培养规划、计划", "完善人才培养选拔制度", []⟩
theorem rule_a3d245287a44_18 (x : Record) :
    review check_a3d245287a44_18 x = .missing ↔ gap check_a3d245287a44_18 x :=
  missing_iff check_a3d245287a44_18 x
example : tests check_a3d245287a44_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《抚顺市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800a6c84207
原文节选
第三十一条（节选）　市和县（区）人民政府应当制定城市建设能源发展规划，发展热电联产、集中供热、集中供冷；
并列两项任务
-/
def check_8cf206011961_31 : Rule := ⟨"市和县（区）人民政府", "制定城市建设能源发展规划", "发展热电联产、集中供热、集中供冷", []⟩
theorem rule_8cf206011961_31 (x : Record) :
    review check_8cf206011961_31 x = .missing ↔ gap check_8cf206011961_31 x :=
  missing_iff check_8cf206011961_31 x
example : tests check_8cf206011961_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
