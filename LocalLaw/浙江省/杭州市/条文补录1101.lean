import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《杭州城市大脑赋能城市治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937e0e2b16b7
原文节选
第八条（节选）　市人民政府应当推动大数据、云计算、区块链等新技术在中枢的融合应用，提高中枢的安全性、稳定性、扩展性。
并列两项任务
-/
def check_83e7f351f0e9_8 : Rule := ⟨"市人民政府", "推动大数据、云计算、区块链等新技术在中枢的融合应用", "提高中枢的安全性、稳定性、扩展性", []⟩
theorem rule_83e7f351f0e9_8 (x : Record) :
    review check_83e7f351f0e9_8 x = .missing ↔ gap check_83e7f351f0e9_8 x :=
  missing_iff check_83e7f351f0e9_8 x
example : tests check_83e7f351f0e9_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州城市大脑赋能城市治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937e0e2b16b7
原文节选
第十条（节选）　公共管理和服务机构应当推进分级分类分岗位的数字驾驶舱建设，建立健全日常管理制度，完善权限设定、指标监测和动态更新、任务下达、决策参考等功能。
并列三项任务
-/
def check_83e7f351f0e9_10 : Rule := ⟨"公共管理和服务机构", "推进分级分类分岗位的数字驾驶舱建设", "建立健全日常管理制度", ["完善权限设定、指标监测和动态更新、任务下达、决策参考等功能"]⟩
theorem rule_83e7f351f0e9_10 (x : Record) :
    review check_83e7f351f0e9_10 x = .missing ↔ gap check_83e7f351f0e9_10 x :=
  missing_iff check_83e7f351f0e9_10 x
example : tests check_83e7f351f0e9_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州城市大脑赋能城市治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937e0e2b16b7
原文节选
第十九条（节选）　市和区、县（市）人民政府应当加大对城市大脑赋能城市治理工作的财政政策支持力度，完善扶持机制，加强应用推广。
并列三项任务
-/
def check_83e7f351f0e9_19 : Rule := ⟨"市和区、县（市）人民政府", "加大对城市大脑赋能城市治理工作的财政政策支持力度", "完善扶持机制", ["加强应用推广"]⟩
theorem rule_83e7f351f0e9_19 (x : Record) :
    review check_83e7f351f0e9_19 x = .missing ↔ gap check_83e7f351f0e9_19 x :=
  missing_iff check_83e7f351f0e9_19 x
example : tests check_83e7f351f0e9_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州城市大脑赋能城市治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937e0e2b16b7
原文节选
第二十一条（节选）　市和区、县（市）人民政府及其有关部门应当组织开展经常性的数据安全宣传教育，指导、督促有关单位做好数据安全宣传教育工作。
并列两项任务
-/
def check_83e7f351f0e9_21 : Rule := ⟨"市和区、县（市）人民政府及其有关部门", "组织开展经常性的数据安全宣传教育", "指导、督促有关单位做好数据安全宣传教育工作", []⟩
theorem rule_83e7f351f0e9_21 (x : Record) :
    review check_83e7f351f0e9_21 x = .missing ↔ gap check_83e7f351f0e9_21 x :=
  missing_iff check_83e7f351f0e9_21 x
example : tests check_83e7f351f0e9_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州城西科创大走廊条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a8694bf46b3
原文节选
第二十九条（节选）　市人民政府有关部门应当建立健全大走廊生态环境保护体制机制，推广绿色建筑，加强对山、水、湿地、田园等生态、气候和景观资源的保护利用。
并列三项任务
-/
def check_22c08332ab1d_29 : Rule := ⟨"市人民政府有关部门", "建立健全大走廊生态环境保护体制机制", "推广绿色建筑", ["加强对山、水、湿地、田园等生态、气候和景观资源的保护利用"]⟩
theorem rule_22c08332ab1d_29 (x : Record) :
    review check_22c08332ab1d_29 x = .missing ↔ gap check_22c08332ab1d_29 x :=
  missing_iff check_22c08332ab1d_29 x
example : tests check_22c08332ab1d_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文节选
第十六条（节选）　区、县（市）交通运输主管部门应当组织推进本行政区域内公路骨干网建设，完善乡镇对外快速骨干公路系统。
并列两项任务
-/
def check_b5495c42a799_16 : Rule := ⟨"区、县（市）交通运输主管部门", "组织推进本行政区域内公路骨干网建设", "完善乡镇对外快速骨干公路系统", []⟩
theorem rule_b5495c42a799_16 (x : Record) :
    review check_b5495c42a799_16 x = .missing ↔ gap check_b5495c42a799_16 x :=
  missing_iff check_b5495c42a799_16 x
example : tests check_b5495c42a799_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文节选
第十七条（节选）　区、县（市）水利主管部门应当推进本行政区域内乡村地区防汛抗旱基础设施建设，防范水库溃坝、中小河流洪水、山洪灾害等风险。
并列两项任务
-/
def check_b5495c42a799_17 : Rule := ⟨"区、县（市）水利主管部门", "推进本行政区域内乡村地区防汛抗旱基础设施建设", "防范水库溃坝、中小河流洪水、山洪灾害等风险", []⟩
theorem rule_b5495c42a799_17 (x : Record) :
    review check_b5495c42a799_17 x = .missing ↔ gap check_b5495c42a799_17 x :=
  missing_iff check_b5495c42a799_17 x
example : tests check_b5495c42a799_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文节选
第十八条（节选）　市和区、县（市）人民政府应当采取措施保障乡村地区供水，推进城镇供水管网向乡村地区延伸；
并列两项任务
-/
def check_b5495c42a799_18 : Rule := ⟨"市和区、县（市）人民政府", "采取措施保障乡村地区供水", "推进城镇供水管网向乡村地区延伸", []⟩
theorem rule_b5495c42a799_18 (x : Record) :
    review check_b5495c42a799_18 x = .missing ↔ gap check_b5495c42a799_18 x :=
  missing_iff check_b5495c42a799_18 x
example : tests check_b5495c42a799_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文节选
第二十一条（节选）　乡镇人民政府、村民委员会应当开展生活垃圾分类宣传教育，引导村民分类投放。
并列两项任务
-/
def check_b5495c42a799_21 : Rule := ⟨"乡镇人民政府、村民委员会", "开展生活垃圾分类宣传教育", "引导村民分类投放", []⟩
theorem rule_b5495c42a799_21 (x : Record) :
    review check_b5495c42a799_21 x = .missing ↔ gap check_b5495c42a799_21 x :=
  missing_iff check_b5495c42a799_21 x
example : tests check_b5495c42a799_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文节选
第二十四条（节选）　区、县（市）人民政府应当健全城乡一体、全民覆盖、均衡发展、普惠共享的基本公共服务体系，推进乡村教育、医疗卫生、养老托幼、文化体育等公共服务设施建设。
并列两项任务
-/
def check_b5495c42a799_24 : Rule := ⟨"区、县（市）人民政府", "健全城乡一体、全民覆盖、均衡发展、普惠共享的基本公共服务体系", "推进乡村教育、医疗卫生、养老托幼、文化体育等公共服务设施建设", []⟩
theorem rule_b5495c42a799_24 (x : Record) :
    review check_b5495c42a799_24 x = .missing ↔ gap check_b5495c42a799_24 x :=
  missing_iff check_b5495c42a799_24 x
example : tests check_b5495c42a799_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文节选
第二十六条（节选）　市和区、县（市）人民政府应当统筹城乡数字化基础设施建设，推进乡村广播电视、交通、电力、水利等传统基础设施的数字化改造，组织实施乡村信息基础设施提升工程，加快乡村新一代基站建设，提升乡村光纤网络和移动网络的质量和覆盖面，推动新一代网络与物联网技术融合应用。
并列六项任务
-/
def check_b5495c42a799_26 : Rule := ⟨"市和区、县（市）人民政府", "统筹城乡数字化基础设施建设", "推进乡村广播电视、交通、电力、水利等传统基础设施的数字化改造", ["组织实施乡村信息基础设施提升工程", "加快乡村新一代基站建设", "提升乡村光纤网络和移动网络的质量和覆盖面", "推动新一代网络与物联网技术融合应用"]⟩
theorem rule_b5495c42a799_26 (x : Record) :
    review check_b5495c42a799_26 x = .missing ↔ gap check_b5495c42a799_26 x :=
  missing_iff check_b5495c42a799_26 x
example : tests check_b5495c42a799_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文节选
第四十七条（节选）　市和区、县（市）人民政府应当合理安排新增建设用地计划指标，规范开展城乡建设用地指标增减挂钩，保障乡村建设工程项目的合理用地需求。
并列三项任务
-/
def check_b5495c42a799_47 : Rule := ⟨"市和区、县（市）人民政府", "合理安排新增建设用地计划指标", "规范开展城乡建设用地指标增减挂钩", ["保障乡村建设工程项目的合理用地需求"]⟩
theorem rule_b5495c42a799_47 (x : Record) :
    review check_b5495c42a799_47 x = .missing ↔ gap check_b5495c42a799_47 x :=
  missing_iff check_b5495c42a799_47 x
example : tests check_b5495c42a799_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文节选
第四十八条（节选）　市和区、县（市）人民政府应当制定政策，支持熟悉乡村的专业技术人员参与村庄设计和项目建设，统筹推进城乡基础设施建设管护人才互通共享，鼓励支持企业、科研机构等开展乡村建设领域新技术、新产品研发，组织实施新乡贤带富工程。
并列五项任务
-/
def check_b5495c42a799_48 : Rule := ⟨"市和区、县（市）人民政府", "制定政策", "支持熟悉乡村的专业技术人员参与村庄设计和项目建设", ["统筹推进城乡基础设施建设管护人才互通共享", "鼓励支持企业、科研机构等开展乡村建设领域新技术、新产品研发", "组织实施新乡贤带富工程"]⟩
theorem rule_b5495c42a799_48 (x : Record) :
    review check_b5495c42a799_48 x = .missing ↔ gap check_b5495c42a799_48 x :=
  missing_iff check_b5495c42a799_48 x
example : tests check_b5495c42a799_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市会展业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d981670de
原文节选
第十六条（节选）　市人民政府应当制定优惠政策，鼓励和支持社会资本和境外投资者参与会展场馆和配套设施建设，推进政府投资的会展场馆产权与运营权相分离。
并列三项任务
-/
def check_4334ea68a10f_16 : Rule := ⟨"市人民政府", "制定优惠政策", "鼓励和支持社会资本和境外投资者参与会展场馆和配套设施建设", ["推进政府投资的会展场馆产权与运营权相分离"]⟩
theorem rule_4334ea68a10f_16 (x : Record) :
    review check_4334ea68a10f_16 x = .missing ↔ gap check_4334ea68a10f_16 x :=
  missing_iff check_4334ea68a10f_16 x
example : tests check_4334ea68a10f_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市促进具身智能机器人产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdb255083187
原文节选
第三十七条（节选）　市经济和信息化、农业农村、城乡建设等部门应当推动具身智能机器人在工业制造、农业生产、建筑施工等领域的应用，提升生产智能化水平。
并列两项任务
-/
def check_abe2750c26eb_37 : Rule := ⟨"市经济和信息化、农业农村、城乡建设等部门", "推动具身智能机器人在工业制造、农业生产、建筑施工等领域的应用", "提升生产智能化水平", []⟩
theorem rule_abe2750c26eb_37 (x : Record) :
    review check_abe2750c26eb_37 x = .missing ↔ gap check_abe2750c26eb_37 x :=
  missing_iff check_abe2750c26eb_37 x
example : tests check_abe2750c26eb_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市促进具身智能机器人产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdb255083187
原文节选
第三十八条（节选）　市卫生健康、商务、民政、教育、文化旅游等部门应当推动具身智能机器人在医疗康养、商贸消费、养老助残、家庭服务、教育科研、文旅服务等领域的应用，提升民生服务品质。
并列两项任务
-/
def check_abe2750c26eb_38 : Rule := ⟨"市卫生健康、商务、民政、教育、文化旅游等部门", "推动具身智能机器人在医疗康养、商贸消费、养老助残、家庭服务、教育科研、文旅服务等领域的应用", "提升民生服务品质", []⟩
theorem rule_abe2750c26eb_38 (x : Record) :
    review check_abe2750c26eb_38 x = .missing ↔ gap check_abe2750c26eb_38 x :=
  missing_iff check_abe2750c26eb_38 x
example : tests check_abe2750c26eb_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市促进具身智能机器人产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdb255083187
原文节选
第三十九条（节选）　市城市管理、交通运输、生态环境等部门应当推动具身智能机器人在城市管理、交通物流、生态环境保护等领域的应用，提升城市运行管理水平。
并列两项任务
-/
def check_abe2750c26eb_39 : Rule := ⟨"市城市管理、交通运输、生态环境等部门", "推动具身智能机器人在城市管理、交通物流、生态环境保护等领域的应用", "提升城市运行管理水平", []⟩
theorem rule_abe2750c26eb_39 (x : Record) :
    review check_abe2750c26eb_39 x = .missing ↔ gap check_abe2750c26eb_39 x :=
  missing_iff check_abe2750c26eb_39 x
example : tests check_abe2750c26eb_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市促进具身智能机器人产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdb255083187
原文节选
第四十一条（节选）　市经济和信息化、商务等部门应当支持具身智能机器人运营服务新业态发展，鼓励企业提供具身智能机器人租赁、共享、系统集成解决方案、运维保养、技能培训等全生命周期管理服务。
并列两项任务
-/
def check_abe2750c26eb_41 : Rule := ⟨"市经济和信息化、商务等部门", "支持具身智能机器人运营服务新业态发展", "鼓励企业提供具身智能机器人租赁、共享、系统集成解决方案、运维保养、技能培训等全生命周期管理服务", []⟩
theorem rule_abe2750c26eb_41 (x : Record) :
    review check_abe2750c26eb_41 x = .missing ↔ gap check_abe2750c26eb_41 x :=
  missing_iff check_abe2750c26eb_41 x
example : tests check_abe2750c26eb_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市全民健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91f19ffe50b8
原文节选
第八条（节选）　卫生健康主管部门、红十字会等有关部门、群团组织应当积极开展急救培训，普及急救知识，推动社会化急救与院前医疗急救协同发展。
并列三项任务
-/
def check_f7979d994ea1_8 : Rule := ⟨"卫生健康主管部门、红十字会等有关部门、群团组织", "积极开展急救培训", "普及急救知识", ["推动社会化急救与院前医疗急救协同发展"]⟩
theorem rule_f7979d994ea1_8 (x : Record) :
    review check_f7979d994ea1_8 x = .missing ↔ gap check_f7979d994ea1_8 x :=
  missing_iff check_f7979d994ea1_8 x
example : tests check_f7979d994ea1_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市全民健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91f19ffe50b8
原文节选
第十三条（节选）　市和区、县（市）人民政府应当建立健全妇幼健康管理服务体系，加强孕产妇保健、儿童保健、妇女保健、生殖保健等工作。
并列两项任务
-/
def check_f7979d994ea1_13 : Rule := ⟨"市和区、县（市）人民政府", "建立健全妇幼健康管理服务体系", "加强孕产妇保健、儿童保健、妇女保健、生殖保健等工作", []⟩
theorem rule_f7979d994ea1_13 (x : Record) :
    review check_f7979d994ea1_13 x = .missing ↔ gap check_f7979d994ea1_13 x :=
  missing_iff check_f7979d994ea1_13 x
example : tests check_f7979d994ea1_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市全民健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91f19ffe50b8
原文节选
第十六条（节选）　市和区、县（市）人民政府应当建立健全职业健康服务体系，完善职业健康保护制度。
并列两项任务
-/
def check_f7979d994ea1_16 : Rule := ⟨"市和区、县（市）人民政府", "建立健全职业健康服务体系", "完善职业健康保护制度", []⟩
theorem rule_f7979d994ea1_16 (x : Record) :
    review check_f7979d994ea1_16 x = .missing ↔ gap check_f7979d994ea1_16 x :=
  missing_iff check_f7979d994ea1_16 x
example : tests check_f7979d994ea1_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市全民健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91f19ffe50b8
原文节选
第十八条（节选）　市和区、县（市）人民政府应当加强社会心理服务体系建设，促进心理健康服务机构发展，引导社会组织、社会工作者、志愿者积极参与社会心理服务。
并列三项任务
-/
def check_f7979d994ea1_18 : Rule := ⟨"市和区、县（市）人民政府", "加强社会心理服务体系建设", "促进心理健康服务机构发展", ["引导社会组织、社会工作者、志愿者积极参与社会心理服务"]⟩
theorem rule_f7979d994ea1_18 (x : Record) :
    review check_f7979d994ea1_18 x = .missing ↔ gap check_f7979d994ea1_18 x :=
  missing_iff check_f7979d994ea1_18 x
example : tests check_f7979d994ea1_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市全民健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91f19ffe50b8
原文节选
第十九条（节选）　市和区、县（市）人民政府应当建立健全学校、家庭、医疗卫生机构、社会联动的中小学生心理服务体系，促进中小学生心理健康。
并列两项任务
-/
def check_f7979d994ea1_19 : Rule := ⟨"市和区、县（市）人民政府", "建立健全学校、家庭、医疗卫生机构、社会联动的中小学生心理服务体系", "促进中小学生心理健康", []⟩
theorem rule_f7979d994ea1_19 (x : Record) :
    review check_f7979d994ea1_19 x = .missing ↔ gap check_f7979d994ea1_19 x :=
  missing_iff check_f7979d994ea1_19 x
example : tests check_f7979d994ea1_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市全民健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91f19ffe50b8
原文节选
第二十四条（节选）　市和区、县（市）人民政府应当建立健全健康人才政策体系，加强健康类高层次人才、急需紧缺人才的专项引进和培养。
并列两项任务
-/
def check_f7979d994ea1_24 : Rule := ⟨"市和区、县（市）人民政府", "建立健全健康人才政策体系", "加强健康类高层次人才、急需紧缺人才的专项引进和培养", []⟩
theorem rule_f7979d994ea1_24 (x : Record) :
    review check_f7979d994ea1_24 x = .missing ↔ gap check_f7979d994ea1_24 x :=
  missing_iff check_f7979d994ea1_24 x
example : tests check_f7979d994ea1_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市全民健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91f19ffe50b8
原文节选
第二十九条（节选）　农业农村、城乡建设、生态环境等部门应当推进健康乡村建设，加大农村人居环境治理力度，加强农村垃圾治理，实施农村生活污水治理工程，推广清洁能源。
并列五项任务
-/
def check_f7979d994ea1_29 : Rule := ⟨"农业农村、城乡建设、生态环境等部门", "推进健康乡村建设", "加大农村人居环境治理力度", ["加强农村垃圾治理", "实施农村生活污水治理工程", "推广清洁能源"]⟩
theorem rule_f7979d994ea1_29 (x : Record) :
    review check_f7979d994ea1_29 x = .missing ↔ gap check_f7979d994ea1_29 x :=
  missing_iff check_f7979d994ea1_29 x
example : tests check_f7979d994ea1_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市全民健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91f19ffe50b8
原文节选
第三十条（节选）　市和区、县（市）人民政府应当建立绿色建筑引导激励机制，推动绿色建筑的发展。
并列两项任务
-/
def check_f7979d994ea1_30 : Rule := ⟨"市和区、县（市）人民政府", "建立绿色建筑引导激励机制", "推动绿色建筑的发展", []⟩
theorem rule_f7979d994ea1_30 (x : Record) :
    review check_f7979d994ea1_30 x = .missing ↔ gap check_f7979d994ea1_30 x :=
  missing_iff check_f7979d994ea1_30 x
example : tests check_f7979d994ea1_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市全民健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91f19ffe50b8
原文节选
第四十五条（节选）　市和区、县（市）人民政府应当推进重大医学科研创新平台建设，促进现代健康服务业、生物医药产业与医学科技创新体系融合发展，推动精准医疗、创新药械、现代中药、数字化医疗、健康养老、健康旅游和文化、体育健身、健康管理等健康产业新技术、新业态的发展。
并列三项任务
-/
def check_f7979d994ea1_45 : Rule := ⟨"市和区、县（市）人民政府", "推进重大医学科研创新平台建设", "促进现代健康服务业、生物医药产业与医学科技创新体系融合发展", ["推动精准医疗、创新药械、现代中药、数字化医疗、健康养老、健康旅游和文化、体育健身、健康管理等健康产业新技术、新业态的发展"]⟩
theorem rule_f7979d994ea1_45 (x : Record) :
    review check_f7979d994ea1_45 x = .missing ↔ gap check_f7979d994ea1_45 x :=
  missing_iff check_f7979d994ea1_45 x
example : tests check_f7979d994ea1_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市公安机关警务辅助人员管理规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769384298e1705
原文节选
第十三条（节选）　市和区、县（市）公安机关应当建立健全警务辅助人员的教育培训、考核奖惩、岗位责任、层级晋升、保密管理等制度，加强对警务辅助人员的管理和监督。
并列两项任务
-/
def check_b9024af08017_13 : Rule := ⟨"市和区、县（市）公安机关", "建立健全警务辅助人员的教育培训、考核奖惩、岗位责任、层级晋升、保密管理等制度", "加强对警务辅助人员的管理和监督", []⟩
theorem rule_b9024af08017_13 (x : Record) :
    review check_b9024af08017_13 x = .missing ↔ gap check_b9024af08017_13 x :=
  missing_iff check_b9024af08017_13 x
example : tests check_b9024af08017_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd1292d95
原文节选
第三条（节选）　市和区、县（市）人民政府应当加强对公路管理工作的领导，建立健全工作协调机制，提高公路综合管理和服务水平。
并列三项任务
-/
def check_a731c7e7d414_3 : Rule := ⟨"市和区、县（市）人民政府", "加强对公路管理工作的领导", "建立健全工作协调机制", ["提高公路综合管理和服务水平"]⟩
theorem rule_a731c7e7d414_3 (x : Record) :
    review check_a731c7e7d414_3 x = .missing ↔ gap check_a731c7e7d414_3 x :=
  missing_iff check_a731c7e7d414_3 x
example : tests check_a731c7e7d414_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c
原文节选
第六条（节选）　乡镇人民政府应当明确承担本辖区内乡道、村道管理工作机构，落实相应的乡道、村道专管员。
并列两项任务
-/
def check_70255d153d62_6 : Rule := ⟨"乡镇人民政府", "明确承担本辖区内乡道、村道管理工作机构", "落实相应的乡道、村道专管员", []⟩
theorem rule_70255d153d62_6 (x : Record) :
    review check_70255d153d62_6 x = .missing ↔ gap check_70255d153d62_6 x :=
  missing_iff check_70255d153d62_6 x
example : tests check_70255d153d62_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市农村集体经济组织财务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd0d21d4750fe
原文节选
第十五条（节选）　农村集体经济组织成员大会的监督机构应当依法履行财务监督职能，监督农村集体经济组织成员大会的执行机构、主要经营管理人员和会计人员的履职行为；
并列两项任务
-/
def check_e52333f8db5c_15 : Rule := ⟨"农村集体经济组织成员大会的监督机构", "依法履行财务监督职能", "监督农村集体经济组织成员大会的执行机构、主要经营管理人员和会计人员的履职行为", []⟩
theorem rule_e52333f8db5c_15 (x : Record) :
    review check_e52333f8db5c_15 x = .missing ↔ gap check_e52333f8db5c_15 x :=
  missing_iff check_e52333f8db5c_15 x
example : tests check_e52333f8db5c_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市土地管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecceac2c8d
原文节选
第二十一条（节选）　市、县（市）土地行政主管部门应当建立有形土地市场，实行土地使用权公开交易。
并列两项任务
-/
def check_05bb26118c4f_21 : Rule := ⟨"市、县（市）土地行政主管部门", "建立有形土地市场", "实行土地使用权公开交易", []⟩
theorem rule_05bb26118c4f_21 (x : Record) :
    review check_05bb26118c4f_21 x = .missing ↔ gap check_05bb26118c4f_21 x :=
  missing_iff check_05bb26118c4f_21 x
example : tests check_05bb26118c4f_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第二十条（节选）　市和区、县（市）人民政府应当完善会展、赛事管理机制，整合相关资源，加强对会展业的政策引导和资金支持。
并列三项任务
-/
def check_b7fbb9fe4361_20 : Rule := ⟨"市和区、县（市）人民政府", "完善会展、赛事管理机制", "整合相关资源", ["加强对会展业的政策引导和资金支持"]⟩
theorem rule_b7fbb9fe4361_20 (x : Record) :
    review check_b7fbb9fe4361_20 x = .missing ↔ gap check_b7fbb9fe4361_20 x :=
  missing_iff check_b7fbb9fe4361_20 x
example : tests check_b7fbb9fe4361_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第二十二条（节选）　市和区、县（市）人民政府应当完善国际化消费环境，建设特色街区和特色商品展销中心，推进国际化商圈和进口商品展示交易中心建设，建设国际消费中心城市。
并列四项任务
-/
def check_b7fbb9fe4361_22 : Rule := ⟨"市和区、县（市）人民政府", "完善国际化消费环境", "建设特色街区和特色商品展销中心", ["推进国际化商圈和进口商品展示交易中心建设", "建设国际消费中心城市"]⟩
theorem rule_b7fbb9fe4361_22 (x : Record) :
    review check_b7fbb9fe4361_22 x = .missing ↔ gap check_b7fbb9fe4361_22 x :=
  missing_iff check_b7fbb9fe4361_22 x
example : tests check_b7fbb9fe4361_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第二十四条（节选）　市和区、县（市）人民政府应当建立国际化专业招商机制，开展国际化、法治化营商环境推介活动。
并列两项任务
-/
def check_b7fbb9fe4361_24 : Rule := ⟨"市和区、县（市）人民政府", "建立国际化专业招商机制", "开展国际化、法治化营商环境推介活动", []⟩
theorem rule_b7fbb9fe4361_24 (x : Record) :
    review check_b7fbb9fe4361_24 x = .missing ↔ gap check_b7fbb9fe4361_24 x :=
  missing_iff check_b7fbb9fe4361_24 x
example : tests check_b7fbb9fe4361_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第三十三条（节选）　市和区、县（市）人民政府应当加强社会信用体系建设，鼓励发展社会征信机构，建立健全守信激励和失信惩戒联动机制。
并列三项任务
-/
def check_b7fbb9fe4361_33 : Rule := ⟨"市和区、县（市）人民政府", "加强社会信用体系建设", "鼓励发展社会征信机构", ["建立健全守信激励和失信惩戒联动机制"]⟩
theorem rule_b7fbb9fe4361_33 (x : Record) :
    review check_b7fbb9fe4361_33 x = .missing ↔ gap check_b7fbb9fe4361_33 x :=
  missing_iff check_b7fbb9fe4361_33 x
example : tests check_b7fbb9fe4361_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第三十九条（节选）　公安、人力资源和社会保障等部门应当优化外籍人员居留、工作许可流程，提高办事效率。
并列两项任务
-/
def check_b7fbb9fe4361_39 : Rule := ⟨"公安、人力资源和社会保障等部门", "优化外籍人员居留、工作许可流程", "提高办事效率", []⟩
theorem rule_b7fbb9fe4361_39 (x : Record) :
    review check_b7fbb9fe4361_39 x = .missing ↔ gap check_b7fbb9fe4361_39 x :=
  missing_iff check_b7fbb9fe4361_39 x
example : tests check_b7fbb9fe4361_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853a36a1339
原文节选
第五条（节选）　市城市绿化行政主管部门应当组织力量加强对城市绿化的科学技术研究，推广先进技术，培育和引进优良品种，优化植物配置，推动城市开展节约型园林绿化工作。
并列五项任务
-/
def check_1b4dd39acc1e_5 : Rule := ⟨"市城市绿化行政主管部门", "组织力量加强对城市绿化的科学技术研究", "推广先进技术", ["培育和引进优良品种", "优化植物配置", "推动城市开展节约型园林绿化工作"]⟩
theorem rule_1b4dd39acc1e_5 (x : Record) :
    review check_1b4dd39acc1e_5 x = .missing ↔ gap check_1b4dd39acc1e_5 x :=
  missing_iff check_1b4dd39acc1e_5 x
example : tests check_1b4dd39acc1e_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市大型群众性活动安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804f1018f67371
原文节选
第四条（节选）　市和区、县（市）人民政府应当加强对本行政区域内大型群众性活动安全管理工作的领导，建立工作协调机制，督促有关部门依法履行大型群众性活动的安全管理职责，协调、解决大型群众性活动安全管理中的重大问题。
并列四项任务
-/
def check_0c25d030c634_4 : Rule := ⟨"市和区、县（市）人民政府", "加强对本行政区域内大型群众性活动安全管理工作的领导", "建立工作协调机制", ["督促有关部门依法履行大型群众性活动的安全管理职责", "协调、解决大型群众性活动安全管理中的重大问题"]⟩
theorem rule_0c25d030c634_4 (x : Record) :
    review check_0c25d030c634_4 x = .missing ↔ gap check_0c25d030c634_4 x :=
  missing_iff check_0c25d030c634_4 x
example : tests check_0c25d030c634_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f7dc0a9b57ae
原文节选
第九条（节选）　大运河遗产保护机构应当建立大运河遗产保护志愿者工作机制，组织、指导、培训志愿者参与大运河遗产保护和宣传工作。
并列两项任务
-/
def check_51c721a75d5f_9 : Rule := ⟨"大运河遗产保护机构", "建立大运河遗产保护志愿者工作机制", "组织、指导、培训志愿者参与大运河遗产保护和宣传工作", []⟩
theorem rule_51c721a75d5f_9 (x : Record) :
    review check_51c721a75d5f_9 x = .missing ↔ gap check_51c721a75d5f_9 x :=
  missing_iff check_51c721a75d5f_9 x
example : tests check_51c721a75d5f_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f7dc0a9b57ae
原文节选
第二十一条（节选）　市、区人民政府应当加强大运河及其支流的全流域管理，加大河道综合整治，实施生态治理，改善大运河水质。
并列四项任务
-/
def check_51c721a75d5f_21 : Rule := ⟨"市、区人民政府", "加强大运河及其支流的全流域管理", "加大河道综合整治", ["实施生态治理", "改善大运河水质"]⟩
theorem rule_51c721a75d5f_21 (x : Record) :
    review check_51c721a75d5f_21 x = .missing ↔ gap check_51c721a75d5f_21 x :=
  missing_iff check_51c721a75d5f_21 x
example : tests check_51c721a75d5f_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f7dc0a9b57ae
原文节选
第二十二条（节选）　市、区人民政府应当统筹大运河航道内船舶燃料加注点布局规划与建设，鼓励、推广清洁能源动力供船舶应用。
并列两项任务
-/
def check_51c721a75d5f_22 : Rule := ⟨"市、区人民政府", "统筹大运河航道内船舶燃料加注点布局规划与建设", "鼓励、推广清洁能源动力供船舶应用", []⟩
theorem rule_51c721a75d5f_22 (x : Record) :
    review check_51c721a75d5f_22 x = .missing ↔ gap check_51c721a75d5f_22 x :=
  missing_iff check_51c721a75d5f_22 x
example : tests check_51c721a75d5f_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f7dc0a9b57ae
原文节选
第三十三条（节选）　市、区人民政府应当组织对大运河非物质文化遗产进行普查、发掘和整理，建立大运河传统民俗档案，组织大运河传统节庆活动，保护大运河传统文化。
并列四项任务
-/
def check_51c721a75d5f_33 : Rule := ⟨"市、区人民政府", "组织对大运河非物质文化遗产进行普查、发掘和整理", "建立大运河传统民俗档案", ["组织大运河传统节庆活动", "保护大运河传统文化"]⟩
theorem rule_51c721a75d5f_33 (x : Record) :
    review check_51c721a75d5f_33 x = .missing ↔ gap check_51c721a75d5f_33 x :=
  missing_iff check_51c721a75d5f_33 x
example : tests check_51c721a75d5f_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda2422d5e
原文节选
第十一条（节选）　新闻、出版、广播、电影、电视、网络等单位应当开展安全生产公益性宣传，履行公众安全生产宣传教育义务，加强对安全生产违法行为的舆论监督。
并列三项任务
-/
def check_818fff0eb814_11 : Rule := ⟨"新闻、出版、广播、电影、电视、网络等单位", "开展安全生产公益性宣传", "履行公众安全生产宣传教育义务", ["加强对安全生产违法行为的舆论监督"]⟩
theorem rule_818fff0eb814_11 (x : Record) :
    review check_818fff0eb814_11 x = .missing ↔ gap check_818fff0eb814_11 x :=
  missing_iff check_818fff0eb814_11 x
example : tests check_818fff0eb814_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文节选
第三条（节选）　市和区、县（市）人民政府应当统筹发展巡游出租车和网约出租车，促进行业融合，维护公平竞争的市场秩序。
并列三项任务
-/
def check_4aceeae286f2_3 : Rule := ⟨"市和区、县（市）人民政府", "统筹发展巡游出租车和网约出租车", "促进行业融合", ["维护公平竞争的市场秩序"]⟩
theorem rule_4aceeae286f2_3 (x : Record) :
    review check_4aceeae286f2_3 x = .missing ↔ gap check_4aceeae286f2_3 x :=
  missing_iff check_4aceeae286f2_3 x
example : tests check_4aceeae286f2_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文节选
第三十八条（节选）　市和区、县（市）交通运输主管部门应当建立客运出租汽车行业管理制度，加强对道路运输管理机构的监督指导。
并列两项任务
-/
def check_4aceeae286f2_38 : Rule := ⟨"市和区、县（市）交通运输主管部门", "建立客运出租汽车行业管理制度", "加强对道路运输管理机构的监督指导", []⟩
theorem rule_4aceeae286f2_38 (x : Record) :
    review check_4aceeae286f2_38 x = .missing ↔ gap check_4aceeae286f2_38 x :=
  missing_iff check_4aceeae286f2_38 x
example : tests check_4aceeae286f2_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf
原文节选
第四十二条（节选）　市和区、县（市）人民政府、绩效管理机构应当加强对绩效评估结果的运用，支持将绩效评估结果与政府有关支持政策挂钩。
并列两项任务
-/
def check_c8036594617d_42 : Rule := ⟨"市和区、县（市）人民政府、绩效管理机构", "加强对绩效评估结果的运用", "支持将绩效评估结果与政府有关支持政策挂钩", []⟩
theorem rule_c8036594617d_42 (x : Record) :
    review check_c8036594617d_42 x = .missing ↔ gap check_c8036594617d_42 x :=
  missing_iff check_c8036594617d_42 x
example : tests check_c8036594617d_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda6142d62
原文节选
第十四条（节选）　勘察单位应当参加建设工程设计文件论证和地基处理、深基坑开挖、降水施工条件论证，参加地基验槽、基础结构验收和工程竣工验收。
并列两项任务
-/
def check_9068ab1e158f_14 : Rule := ⟨"勘察单位", "参加建设工程设计文件论证和地基处理、深基坑开挖、降水施工条件论证", "参加地基验槽、基础结构验收和工程竣工验收", []⟩
theorem rule_9068ab1e158f_14 (x : Record) :
    review check_9068ab1e158f_14 x = .missing ↔ gap check_9068ab1e158f_14 x :=
  missing_iff check_9068ab1e158f_14 x
example : tests check_9068ab1e158f_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7421b37bf
原文节选
第二十一条（节选）　国家机关、企事业单位和社会团体应当鼓励和支持志愿服务活动，维护志愿者和志愿服务组织的合法权益。
并列两项任务
-/
def check_1798c800d825_21 : Rule := ⟨"国家机关、企事业单位和社会团体", "鼓励和支持志愿服务活动", "维护志愿者和志愿服务组织的合法权益", []⟩
theorem rule_1798c800d825_21 (x : Record) :
    review check_1798c800d825_21 x = .missing ↔ gap check_1798c800d825_21 x :=
  missing_iff check_1798c800d825_21 x
example : tests check_1798c800d825_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c87d4e68705f
原文节选
第八条（节选）　有关主管部门应当支持行业协会依法开展工作，发挥行业协会在房屋使用安全管理中的作用。
并列两项任务
-/
def check_f55caa1537d5_8 : Rule := ⟨"有关主管部门", "支持行业协会依法开展工作", "发挥行业协会在房屋使用安全管理中的作用", []⟩
theorem rule_f55caa1537d5_8 (x : Record) :
    review check_f55caa1537d5_8 x = .missing ↔ gap check_f55caa1537d5_8 x :=
  missing_iff check_f55caa1537d5_8 x
example : tests check_f55caa1537d5_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市数字贸易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cabed9d319b
原文节选
第八条（节选）　市人民政府应当采取措施支持科技创新和科技成果转化，完善数字科技成果交易与进出口机制，引导技术熟化，推广技术标准，加快数字技术商用化、产业化进程。
并列五项任务
-/
def check_eb661f87f076_8 : Rule := ⟨"市人民政府", "采取措施支持科技创新和科技成果转化", "完善数字科技成果交易与进出口机制", ["引导技术熟化", "推广技术标准", "加快数字技术商用化、产业化进程"]⟩
theorem rule_eb661f87f076_8 (x : Record) :
    review check_eb661f87f076_8 x = .missing ↔ gap check_eb661f87f076_8 x :=
  missing_iff check_eb661f87f076_8 x
example : tests check_eb661f87f076_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市数字贸易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cabed9d319b
原文节选
第十六条（节选）　市和区、县（市）人民政府应当统筹推进各类数字贸易创新孵化基地建设，培育数字贸易创新发展主体，建设科技创新、成果转化、产业化发展、技术支撑、资本运作全链条创新孵化体系，提高孵化成功率。
并列四项任务
-/
def check_eb661f87f076_16 : Rule := ⟨"市和区、县（市）人民政府", "统筹推进各类数字贸易创新孵化基地建设", "培育数字贸易创新发展主体", ["建设科技创新、成果转化、产业化发展、技术支撑、资本运作全链条创新孵化体系", "提高孵化成功率"]⟩
theorem rule_eb661f87f076_16 (x : Record) :
    review check_eb661f87f076_16 x = .missing ↔ gap check_eb661f87f076_16 x :=
  missing_iff check_eb661f87f076_16 x
example : tests check_eb661f87f076_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市数字贸易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cabed9d319b
原文节选
第四十六条（节选）　市人民政府应当建立境外知识产权维权援助机制，支持专业化、国际化的仲裁、调解、域外法查明等服务机构发展。
并列两项任务
-/
def check_eb661f87f076_46 : Rule := ⟨"市人民政府", "建立境外知识产权维权援助机制", "支持专业化、国际化的仲裁、调解、域外法查明等服务机构发展", []⟩
theorem rule_eb661f87f076_46 (x : Record) :
    review check_eb661f87f076_46 x = .missing ↔ gap check_eb661f87f076_46 x :=
  missing_iff check_eb661f87f076_46 x
example : tests check_eb661f87f076_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a53f2c10bf0
原文节选
第十三条（节选）　市数据主管部门应当做好数据权益登记管理工作，指导和监督本行政区域内数据权益登记活动。
并列两项任务
-/
def check_920313a43a78_13 : Rule := ⟨"市数据主管部门", "做好数据权益登记管理工作", "指导和监督本行政区域内数据权益登记活动", []⟩
theorem rule_920313a43a78_13 (x : Record) :
    review check_920313a43a78_13 x = .missing ↔ gap check_920313a43a78_13 x :=
  missing_iff check_920313a43a78_13 x
example : tests check_920313a43a78_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a53f2c10bf0
原文节选
第三十一条（节选）　市和区、县（市）人民政府应当完善政策措施，支持合规交易、应用示范和科技创新，引导创业投资企业加大对数据要素型企业的投入力度，鼓励征信机构提供基于企业数据等多种数据要素的多样化征信服务，支持实体企业数字化转型。
并列五项任务
-/
def check_920313a43a78_31 : Rule := ⟨"市和区、县（市）人民政府", "完善政策措施", "支持合规交易、应用示范和科技创新", ["引导创业投资企业加大对数据要素型企业的投入力度", "鼓励征信机构提供基于企业数据等多种数据要素的多样化征信服务", "支持实体企业数字化转型"]⟩
theorem rule_920313a43a78_31 (x : Record) :
    review check_920313a43a78_31 x = .missing ↔ gap check_920313a43a78_31 x :=
  missing_iff check_920313a43a78_31 x
example : tests check_920313a43a78_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5fe61cd32456
原文节选
第四十条（节选）　精神文明建设指导机构应当建立文明行为评估体系，定期开展文明行为情况调查，做好民意征集和测评工作，公布评估结果。
并列四项任务
-/
def check_6f77528500ac_40 : Rule := ⟨"精神文明建设指导机构", "建立文明行为评估体系", "定期开展文明行为情况调查", ["做好民意征集和测评工作", "公布评估结果"]⟩
theorem rule_6f77528500ac_40 (x : Record) :
    review check_6f77528500ac_40 x = .missing ↔ gap check_6f77528500ac_40 x :=
  missing_iff check_6f77528500ac_40 x
example : tests check_6f77528500ac_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文节选
第五条（节选）　其他有关部门应当依法履行各自职责，做好旅游业管理的相关工作。
并列两项任务
-/
def check_03816d55ea45_5 : Rule := ⟨"其他有关部门", "依法履行各自职责", "做好旅游业管理的相关工作", []⟩
theorem rule_03816d55ea45_5 (x : Record) :
    review check_03816d55ea45_5 x = .missing ↔ gap check_03816d55ea45_5 x :=
  missing_iff check_03816d55ea45_5 x
example : tests check_03816d55ea45_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文节选
第七条（节选）　市和区、县（市）人民政府应当建立健全旅游市场监督管理协调机制，组织有关部门开展旅游市场监督检查。
并列两项任务
-/
def check_03816d55ea45_7 : Rule := ⟨"市和区、县（市）人民政府", "建立健全旅游市场监督管理协调机制", "组织有关部门开展旅游市场监督检查", []⟩
theorem rule_03816d55ea45_7 (x : Record) :
    review check_03816d55ea45_7 x = .missing ↔ gap check_03816d55ea45_7 x :=
  missing_iff check_03816d55ea45_7 x
example : tests check_03816d55ea45_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文节选
第十三条（节选）　市和区、县（市）人民政府应当加强规划引导，制定支持旅游全域化的相关政策，推进旅游全域化建设。
并列三项任务
-/
def check_03816d55ea45_13 : Rule := ⟨"市和区、县（市）人民政府", "加强规划引导", "制定支持旅游全域化的相关政策", ["推进旅游全域化建设"]⟩
theorem rule_03816d55ea45_13 (x : Record) :
    review check_03816d55ea45_13 x = .missing ↔ gap check_03816d55ea45_13 x :=
  missing_iff check_03816d55ea45_13 x
example : tests check_03816d55ea45_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文节选
第十六条（节选）　市和区、县（市）人民政府及其有关部门应当建立健全区域旅游合作机制，引导旅游经营者开发区域旅游线路，推进区域旅游一体化。
并列三项任务
-/
def check_03816d55ea45_16 : Rule := ⟨"市和区、县（市）人民政府及其有关部门", "建立健全区域旅游合作机制", "引导旅游经营者开发区域旅游线路", ["推进区域旅游一体化"]⟩
theorem rule_03816d55ea45_16 (x : Record) :
    review check_03816d55ea45_16 x = .missing ↔ gap check_03816d55ea45_16 x :=
  missing_iff check_03816d55ea45_16 x
example : tests check_03816d55ea45_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文节选
第二十三条（节选）　市和区、县（市）人民政府应当推进智慧旅游建设，建立旅游信息共享与服务机制。
并列两项任务
-/
def check_03816d55ea45_23 : Rule := ⟨"市和区、县（市）人民政府", "推进智慧旅游建设", "建立旅游信息共享与服务机制", []⟩
theorem rule_03816d55ea45_23 (x : Record) :
    review check_03816d55ea45_23 x = .missing ↔ gap check_03816d55ea45_23 x :=
  missing_iff check_03816d55ea45_23 x
example : tests check_03816d55ea45_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文节选
第二十七条（节选）　市和区、县（市）人民政府应当制定相关政策措施，落实带薪休假制度。
并列两项任务
-/
def check_03816d55ea45_27 : Rule := ⟨"市和区、县（市）人民政府", "制定相关政策措施", "落实带薪休假制度", []⟩
theorem rule_03816d55ea45_27 (x : Record) :
    review check_03816d55ea45_27 x = .missing ↔ gap check_03816d55ea45_27 x :=
  missing_iff check_03816d55ea45_27 x
example : tests check_03816d55ea45_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第二十一条（节选）　市和区、县（市）人民政府应当采取措施鼓励单位和个人进行物联网关键技术研究，推动支持物联网在重点领域应用以及示范项目的建设推广。
并列两项任务
-/
def check_f7d7a0ce10e0_21 : Rule := ⟨"市和区、县（市）人民政府", "采取措施鼓励单位和个人进行物联网关键技术研究", "推动支持物联网在重点领域应用以及示范项目的建设推广", []⟩
theorem rule_f7d7a0ce10e0_21 (x : Record) :
    review check_f7d7a0ce10e0_21 x = .missing ↔ gap check_f7d7a0ce10e0_21 x :=
  missing_iff check_f7d7a0ce10e0_21 x
example : tests check_f7d7a0ce10e0_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第二十三条（节选）　市和区、县（市）人民政府应当采取措施支持电信运营企业和信息技术服务企业开展云计算核心技术研发和服务平台建设，支持信息技术企业向云计算产品和服务提供商转型，促进云计算应用服务，引导云计算产业集聚发展。
并列四项任务
-/
def check_f7d7a0ce10e0_23 : Rule := ⟨"市和区、县（市）人民政府", "采取措施支持电信运营企业和信息技术服务企业开展云计算核心技术研发和服务平台建设", "支持信息技术企业向云计算产品和服务提供商转型", ["促进云计算应用服务", "引导云计算产业集聚发展"]⟩
theorem rule_f7d7a0ce10e0_23 (x : Record) :
    review check_f7d7a0ce10e0_23 x = .missing ↔ gap check_f7d7a0ce10e0_23 x :=
  missing_iff check_f7d7a0ce10e0_23 x
example : tests check_f7d7a0ce10e0_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第二十四条（节选）　市和区、县（市）人民政府应当采取措施鼓励单位和个人进行大数据创新服务、大数据核心技术研究，鼓励企业开展行业大数据平台建设，推进大数据产业集聚发展。
并列三项任务
-/
def check_f7d7a0ce10e0_24 : Rule := ⟨"市和区、县（市）人民政府", "采取措施鼓励单位和个人进行大数据创新服务、大数据核心技术研究", "鼓励企业开展行业大数据平台建设", ["推进大数据产业集聚发展"]⟩
theorem rule_f7d7a0ce10e0_24 (x : Record) :
    review check_f7d7a0ce10e0_24 x = .missing ↔ gap check_f7d7a0ce10e0_24 x :=
  missing_iff check_f7d7a0ce10e0_24 x
example : tests check_f7d7a0ce10e0_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第二十五条（节选）　市和区、县（市）人民政府应当采取措施推动电子支付、安全认证、信用服务、现代物流等电子商务服务体系建设，鼓励单位和个人开展电子商务服务。
并列两项任务
-/
def check_f7d7a0ce10e0_25 : Rule := ⟨"市和区、县（市）人民政府", "采取措施推动电子支付、安全认证、信用服务、现代物流等电子商务服务体系建设", "鼓励单位和个人开展电子商务服务", []⟩
theorem rule_f7d7a0ce10e0_25 (x : Record) :
    review check_f7d7a0ce10e0_25 x = .missing ↔ gap check_f7d7a0ce10e0_25 x :=
  missing_iff check_f7d7a0ce10e0_25 x
example : tests check_f7d7a0ce10e0_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第二十八条（节选）　市和区、县（市）人民政府应当采取措施鼓励建设跨行业、跨区域的物流信息服务平台，提高物流供需信息对接和使用效率。
并列两项任务
-/
def check_f7d7a0ce10e0_28 : Rule := ⟨"市和区、县（市）人民政府", "采取措施鼓励建设跨行业、跨区域的物流信息服务平台", "提高物流供需信息对接和使用效率", []⟩
theorem rule_f7d7a0ce10e0_28 (x : Record) :
    review check_f7d7a0ce10e0_28 x = .missing ↔ gap check_f7d7a0ce10e0_28 x :=
  missing_iff check_f7d7a0ce10e0_28 x
example : tests check_f7d7a0ce10e0_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第二十九条（节选）　市和区、县（市）人民政府应当采取措施鼓励人工智能新兴产业发展，促进人工智能在智能家居、智能终端、智能汽车、机器人等领域的推广应用。
并列两项任务
-/
def check_f7d7a0ce10e0_29 : Rule := ⟨"市和区、县（市）人民政府", "采取措施鼓励人工智能新兴产业发展", "促进人工智能在智能家居、智能终端、智能汽车、机器人等领域的推广应用", []⟩
theorem rule_f7d7a0ce10e0_29 (x : Record) :
    review check_f7d7a0ce10e0_29 x = .missing ↔ gap check_f7d7a0ce10e0_29 x :=
  missing_iff check_f7d7a0ce10e0_29 x
example : tests check_f7d7a0ce10e0_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第三十条（节选）　市和区、县（市）人民政府应当采取措施促进能源系统的智慧化，推进能源生产与消费模式转变，提高能源利用效率，推动节能减排。
并列四项任务
-/
def check_f7d7a0ce10e0_30 : Rule := ⟨"市和区、县（市）人民政府", "采取措施促进能源系统的智慧化", "推进能源生产与消费模式转变", ["提高能源利用效率", "推动节能减排"]⟩
theorem rule_f7d7a0ce10e0_30 (x : Record) :
    review check_f7d7a0ce10e0_30 x = .missing ↔ gap check_f7d7a0ce10e0_30 x :=
  missing_iff check_f7d7a0ce10e0_30 x
example : tests check_f7d7a0ce10e0_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第三十一条（节选）　市和区、县（市）人民政府应当采取措施鼓励发展数字娱乐、数字传媒、数字出版等数字文化产业，推动数字化文化资源的共享。
并列两项任务
-/
def check_f7d7a0ce10e0_31 : Rule := ⟨"市和区、县（市）人民政府", "采取措施鼓励发展数字娱乐、数字传媒、数字出版等数字文化产业", "推动数字化文化资源的共享", []⟩
theorem rule_f7d7a0ce10e0_31 (x : Record) :
    review check_f7d7a0ce10e0_31 x = .missing ↔ gap check_f7d7a0ce10e0_31 x :=
  missing_iff check_f7d7a0ce10e0_31 x
example : tests check_f7d7a0ce10e0_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第三十二条（节选）　市和区、县（市）人民政府应当采取措施促进信息安全关键技术和产品研发，培育壮大信息安全产业。
并列两项任务
-/
def check_f7d7a0ce10e0_32 : Rule := ⟨"市和区、县（市）人民政府", "采取措施促进信息安全关键技术和产品研发", "培育壮大信息安全产业", []⟩
theorem rule_f7d7a0ce10e0_32 (x : Record) :
    review check_f7d7a0ce10e0_32 x = .missing ↔ gap check_f7d7a0ce10e0_32 x :=
  missing_iff check_f7d7a0ce10e0_32 x
example : tests check_f7d7a0ce10e0_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第三十三条（节选）　市和区、县（市）人民政府应当支持智慧经济示范企业、示范基地和重点园区建设，引导智慧经济产业集聚发展。
并列两项任务
-/
def check_f7d7a0ce10e0_33 : Rule := ⟨"市和区、县（市）人民政府", "支持智慧经济示范企业、示范基地和重点园区建设", "引导智慧经济产业集聚发展", []⟩
theorem rule_f7d7a0ce10e0_33 (x : Record) :
    review check_f7d7a0ce10e0_33 x = .missing ↔ gap check_f7d7a0ce10e0_33 x :=
  missing_iff check_f7d7a0ce10e0_33 x
example : tests check_f7d7a0ce10e0_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第三十五条（节选）　市和区、县（市）人民政府应当推进信息技术在农业生产、农产品流通和农村生活中的应用，提高农业生产精细化、农村生活城镇化和信息化水平。
并列两项任务
-/
def check_f7d7a0ce10e0_35 : Rule := ⟨"市和区、县（市）人民政府", "推进信息技术在农业生产、农产品流通和农村生活中的应用", "提高农业生产精细化、农村生活城镇化和信息化水平", []⟩
theorem rule_f7d7a0ce10e0_35 (x : Record) :
    review check_f7d7a0ce10e0_35 x = .missing ↔ gap check_f7d7a0ce10e0_35 x :=
  missing_iff check_f7d7a0ce10e0_35 x
example : tests check_f7d7a0ce10e0_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第三十六条（节选）　市和区、县（市）人民政府应当推进商务、旅游、金融、物流、文化创意等现代服务业领域的智慧应用，促进服务业智慧化。
并列两项任务
-/
def check_f7d7a0ce10e0_36 : Rule := ⟨"市和区、县（市）人民政府", "推进商务、旅游、金融、物流、文化创意等现代服务业领域的智慧应用", "促进服务业智慧化", []⟩
theorem rule_f7d7a0ce10e0_36 (x : Record) :
    review check_f7d7a0ce10e0_36 x = .missing ↔ gap check_f7d7a0ce10e0_36 x :=
  missing_iff check_f7d7a0ce10e0_36 x
example : tests check_f7d7a0ce10e0_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第四十二条（节选）　市和区、县（市）人民政府应当加大财政政策支持力度，调整产业发展专项资金和信息化专项资金的使用方向，重点支持和鼓励智慧经济的基础设施、社会治理、民生服务和产业发展项目。
并列三项任务
-/
def check_f7d7a0ce10e0_42 : Rule := ⟨"市和区、县（市）人民政府", "加大财政政策支持力度", "调整产业发展专项资金和信息化专项资金的使用方向", ["重点支持和鼓励智慧经济的基础设施、社会治理、民生服务和产业发展项目"]⟩
theorem rule_f7d7a0ce10e0_42 (x : Record) :
    review check_f7d7a0ce10e0_42 x = .missing ↔ gap check_f7d7a0ce10e0_42 x :=
  missing_iff check_f7d7a0ce10e0_42 x
example : tests check_f7d7a0ce10e0_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a73d79609c1
原文节选
第二十二条（节选）　市和区、县（市）人民政府应当加强统筹协调，推进教练场的合理布局。
并列两项任务
-/
def check_fd259e612740_22 : Rule := ⟨"市和区、县（市）人民政府", "加强统筹协调", "推进教练场的合理布局", []⟩
theorem rule_fd259e612740_22 (x : Record) :
    review check_fd259e612740_22 x = .missing ↔ gap check_fd259e612740_22 x :=
  missing_iff check_fd259e612740_22 x
example : tests check_fd259e612740_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eca1eb2c59
原文节选
第十五条（节选）　市、区、县（市）档案行政管理部门应当加强非物质文化遗产、民生等新领域的档案工作，监督、指导有关职能部门做好上述领域有关文件材料的收集、移交工作。
并列两项任务
-/
def check_36b6f5904303_15 : Rule := ⟨"市、区、县（市）档案行政管理部门", "加强非物质文化遗产、民生等新领域的档案工作", "监督、指导有关职能部门做好上述领域有关文件材料的收集、移交工作", []⟩
theorem rule_36b6f5904303_15 (x : Record) :
    review check_36b6f5904303_15 x = .missing ↔ gap check_36b6f5904303_15 x :=
  missing_iff check_36b6f5904303_15 x
example : tests check_36b6f5904303_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市水上交通发展与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a13e5cd513254
原文节选
第十条（节选）　市和区、县（市）人民政府及其有关部门应当采取措施，推动船舶液化天然气加注站、岸基供电设施等建设，促进水上交通绿色发展。
并列三项任务
-/
def check_c5fc6d525c75_10 : Rule := ⟨"市和区、县（市）人民政府及其有关部门", "采取措施", "推动船舶液化天然气加注站、岸基供电设施等建设", ["促进水上交通绿色发展"]⟩
theorem rule_c5fc6d525c75_10 (x : Record) :
    review check_c5fc6d525c75_10 x = .missing ↔ gap check_c5fc6d525c75_10 x :=
  missing_iff check_c5fc6d525c75_10 x
example : tests check_c5fc6d525c75_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市水上交通发展与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a13e5cd513254
原文节选
第十八条（节选）　市和区、县（市）人民政府应当采取措施，统筹推进公路与水路、铁路与水路等多式联运发展，鼓励沿海与内河直达运输，支持发展内河集装箱运输，促进综合运输效率提升。
并列五项任务
-/
def check_c5fc6d525c75_18 : Rule := ⟨"市和区、县（市）人民政府", "采取措施", "统筹推进公路与水路、铁路与水路等多式联运发展", ["鼓励沿海与内河直达运输", "支持发展内河集装箱运输", "促进综合运输效率提升"]⟩
theorem rule_c5fc6d525c75_18 (x : Record) :
    review check_c5fc6d525c75_18 x = .missing ↔ gap check_c5fc6d525c75_18 x :=
  missing_iff check_c5fc6d525c75_18 x
example : tests check_c5fc6d525c75_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市水上交通发展与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a13e5cd513254
原文节选
第三十三条（节选）　市和区、县（市）人民政府应当依法制定水上交通活动突发事件应急预案，健全水上搜寻救助机制，确定水上搜寻救助力量，完善水上搜寻救助设备，协调水上搜寻救助应急资源，提升水上搜寻救助能力。
并列六项任务
-/
def check_c5fc6d525c75_33 : Rule := ⟨"市和区、县（市）人民政府", "依法制定水上交通活动突发事件应急预案", "健全水上搜寻救助机制", ["确定水上搜寻救助力量", "完善水上搜寻救助设备", "协调水上搜寻救助应急资源", "提升水上搜寻救助能力"]⟩
theorem rule_c5fc6d525c75_33 (x : Record) :
    review check_c5fc6d525c75_33 x = .missing ↔ gap check_c5fc6d525c75_33 x :=
  missing_iff check_c5fc6d525c75_33 x
example : tests check_c5fc6d525c75_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b32583f613c
原文节选
第三十六条（节选）　市和区、县（市）人民政府应当加强以河湖为纽带的水文化的传承和弘扬，做好堰坝、古桥、津渡等物质文化遗产和有关曲艺、传统技艺等非物质文化遗产的挖掘、整理、保护工作，开展水文化资源的数字化采集、展示、利用，普及和推广水文化。
并列四项任务
-/
def check_71edcb100373_36 : Rule := ⟨"市和区、县（市）人民政府", "加强以河湖为纽带的水文化的传承和弘扬", "做好堰坝、古桥、津渡等物质文化遗产和有关曲艺、传统技艺等非物质文化遗产的挖掘、整理、保护工作", ["开展水文化资源的数字化采集、展示、利用", "普及和推广水文化"]⟩
theorem rule_71edcb100373_36 (x : Record) :
    review check_71edcb100373_36 x = .missing ↔ gap check_71edcb100373_36 x :=
  missing_iff check_71edcb100373_36 x
example : tests check_71edcb100373_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市淳安特别生态功能区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfa6cb05ac5
原文节选
第十四条（节选）　淳安县人民政府应当推广生态绿色农业，采取措施严格控制农药、化肥使用总量，推广科学用药、施肥；
并列三项任务
-/
def check_a1529ebaba4b_14 : Rule := ⟨"淳安县人民政府", "推广生态绿色农业", "采取措施严格控制农药、化肥使用总量", ["推广科学用药、施肥"]⟩
theorem rule_a1529ebaba4b_14 (x : Record) :
    review check_a1529ebaba4b_14 x = .missing ↔ gap check_a1529ebaba4b_14 x :=
  missing_iff check_a1529ebaba4b_14 x
example : tests check_a1529ebaba4b_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市淳安特别生态功能区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfa6cb05ac5
原文节选
第十六条（节选）　淳安县人民政府应当采取措施推进千岛湖沿岸地区的污水纳管排放和雨水、污水分流排放等工作，建设污水零直排区；
并列两项任务
-/
def check_a1529ebaba4b_16 : Rule := ⟨"淳安县人民政府", "采取措施推进千岛湖沿岸地区的污水纳管排放和雨水、污水分流排放等工作", "建设污水零直排区", []⟩
theorem rule_a1529ebaba4b_16 (x : Record) :
    review check_a1529ebaba4b_16 x = .missing ↔ gap check_a1529ebaba4b_16 x :=
  missing_iff check_a1529ebaba4b_16 x
example : tests check_a1529ebaba4b_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市淳安特别生态功能区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfa6cb05ac5
原文节选
第二十条（节选）　淳安县人民政府应当推进淳安特别生态功能区防洪排涝设施建设，开展水土保持监测和治理，提升区域防洪排涝能力；
并列三项任务
-/
def check_a1529ebaba4b_20 : Rule := ⟨"淳安县人民政府", "推进淳安特别生态功能区防洪排涝设施建设", "开展水土保持监测和治理", ["提升区域防洪排涝能力"]⟩
theorem rule_a1529ebaba4b_20 (x : Record) :
    review check_a1529ebaba4b_20 x = .missing ↔ gap check_a1529ebaba4b_20 x :=
  missing_iff check_a1529ebaba4b_20 x
example : tests check_a1529ebaba4b_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e593b1604e91
原文节选
第八条（节选）　市和区、县（市）人民政府及有关部门应当组织开展湿地保护宣传教育，普及湿地科学知识和湿地保护法律法规，推动湿地历史文化研究，建立湿地保护志愿者制度，组织公众通过志愿服务等方式积极参与湿地保护活动，提高全社会湿地保护意识。
并列六项任务
-/
def check_c2bb5514f5c1_8 : Rule := ⟨"市和区、县（市）人民政府及有关部门", "组织开展湿地保护宣传教育", "普及湿地科学知识和湿地保护法律法规", ["推动湿地历史文化研究", "建立湿地保护志愿者制度", "组织公众通过志愿服务等方式积极参与湿地保护活动", "提高全社会湿地保护意识"]⟩
theorem rule_c2bb5514f5c1_8 (x : Record) :
    review check_c2bb5514f5c1_8 x = .missing ↔ gap check_c2bb5514f5c1_8 x :=
  missing_iff check_c2bb5514f5c1_8 x
example : tests check_c2bb5514f5c1_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de150fa0e2d1e
原文节选
第九条（节选）　市和区、县（市）人民政府应当建立健全燃气应急储备制度，组织本级发展和改革、燃气等部门编制燃气应急预案，确定应急气源和种类、储备布局、储备总量、应急供应方式、应急处置程序、应急救援措施和启用要求等内容。
并列三项任务
-/
def check_3538b5e4481e_9 : Rule := ⟨"市和区、县（市）人民政府", "建立健全燃气应急储备制度", "组织本级发展和改革、燃气等部门编制燃气应急预案", ["确定应急气源和种类、储备布局、储备总量、应急供应方式、应急处置程序、应急救援措施和启用要求等内容"]⟩
theorem rule_3538b5e4481e_9 (x : Record) :
    review check_3538b5e4481e_9 x = .missing ↔ gap check_3538b5e4481e_9 x :=
  missing_iff check_3538b5e4481e_9 x
example : tests check_3538b5e4481e_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128531d3912bf
原文节选
第十四条（节选）　爱国卫生运动委员会应当督促辖区内的单位落实爱国卫生工作措施，定期检查、考核爱国卫生目标管理责任制的实施情况。
并列两项任务
-/
def check_e7f66d2f8b24_14 : Rule := ⟨"爱国卫生运动委员会", "督促辖区内的单位落实爱国卫生工作措施", "定期检查、考核爱国卫生目标管理责任制的实施情况", []⟩
theorem rule_e7f66d2f8b24_14 (x : Record) :
    review check_e7f66d2f8b24_14 x = .missing ↔ gap check_e7f66d2f8b24_14 x :=
  missing_iff check_e7f66d2f8b24_14 x
example : tests check_e7f66d2f8b24_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第十五条（节选）　生态环境主管部门应当组织开展河湖岸线生态调查，实施河湖生态缓冲带保护修复。
并列两项任务
-/
def check_f0b4232fc984_15 : Rule := ⟨"生态环境主管部门", "组织开展河湖岸线生态调查", "实施河湖生态缓冲带保护修复", []⟩
theorem rule_f0b4232fc984_15 (x : Record) :
    review check_f0b4232fc984_15 x = .missing ↔ gap check_f0b4232fc984_15 x :=
  missing_iff check_f0b4232fc984_15 x
example : tests check_f0b4232fc984_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第二十条（节选）　市和区、县（市）人民政府应当推进光伏等可再生能源开发，加快新型储能发展，探索氢能、光热、地热能等新能源开发；
并列三项任务
-/
def check_f0b4232fc984_20 : Rule := ⟨"市和区、县（市）人民政府", "推进光伏等可再生能源开发", "加快新型储能发展", ["探索氢能、光热、地热能等新能源开发"]⟩
theorem rule_f0b4232fc984_20 (x : Record) :
    review check_f0b4232fc984_20 x = .missing ↔ gap check_f0b4232fc984_20 x :=
  missing_iff check_f0b4232fc984_20 x
example : tests check_f0b4232fc984_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第二十二条（节选）　市和区、县（市）人民政府应当加大科技投入和科技成果应用推广力度，鼓励企业事业单位、高等院校、科研机构、社会团体、个人等参与生态文明建设相关的科技研究和创新，强化基础研究，加快关键绿色技术研发，推进科技成果转化和产业化。
并列五项任务
-/
def check_f0b4232fc984_22 : Rule := ⟨"市和区、县（市）人民政府", "加大科技投入和科技成果应用推广力度", "鼓励企业事业单位、高等院校、科研机构、社会团体、个人等参与生态文明建设相关的科技研究和创新", ["强化基础研究", "加快关键绿色技术研发", "推进科技成果转化和产业化"]⟩
theorem rule_f0b4232fc984_22 (x : Record) :
    review check_f0b4232fc984_22 x = .missing ↔ gap check_f0b4232fc984_22 x :=
  missing_iff check_f0b4232fc984_22 x
example : tests check_f0b4232fc984_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第二十三条（节选）　交通运输等部门应当加快推进运输装备新能源化，推动老旧营运柴油车辆淘汰更新；
并列两项任务
-/
def check_f0b4232fc984_23 : Rule := ⟨"交通运输等部门", "加快推进运输装备新能源化", "推动老旧营运柴油车辆淘汰更新", []⟩
theorem rule_f0b4232fc984_23 (x : Record) :
    review check_f0b4232fc984_23 x = .missing ↔ gap check_f0b4232fc984_23 x :=
  missing_iff check_f0b4232fc984_23 x
example : tests check_f0b4232fc984_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第二十四条（节选）　城乡建设等部门应当健全绿色低碳建筑全过程监管机制，推进建筑节能降碳，加快推进高星级绿色建筑建设，促进超低、近零能耗建筑规模化发展；
并列四项任务
-/
def check_f0b4232fc984_24 : Rule := ⟨"城乡建设等部门", "健全绿色低碳建筑全过程监管机制", "推进建筑节能降碳", ["加快推进高星级绿色建筑建设", "促进超低、近零能耗建筑规模化发展"]⟩
theorem rule_f0b4232fc984_24 (x : Record) :
    review check_f0b4232fc984_24 x = .missing ↔ gap check_f0b4232fc984_24 x :=
  missing_iff check_f0b4232fc984_24 x
example : tests check_f0b4232fc984_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第二十八条（节选）　市和区、县（市）人民政府应当推进生态园林城市建设，提升生态碳汇能力。
并列两项任务
-/
def check_f0b4232fc984_28 : Rule := ⟨"市和区、县（市）人民政府", "推进生态园林城市建设", "提升生态碳汇能力", []⟩
theorem rule_f0b4232fc984_28 (x : Record) :
    review check_f0b4232fc984_28 x = .missing ↔ gap check_f0b4232fc984_28 x :=
  missing_iff check_f0b4232fc984_28 x
example : tests check_f0b4232fc984_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第三十六条（节选）　市和区、县（市）人民政府应当制定建筑垃圾污染环境防治工作规划，统筹部署建筑垃圾源头减量、分类管理、综合利用、消纳设施和场所布局及建设、部门协同监管、全过程数字化治理等，提升建筑垃圾治理水平。
并列三项任务
-/
def check_f0b4232fc984_36 : Rule := ⟨"市和区、县（市）人民政府", "制定建筑垃圾污染环境防治工作规划", "统筹部署建筑垃圾源头减量、分类管理、综合利用、消纳设施和场所布局及建设、部门协同监管、全过程数字化治理等", ["提升建筑垃圾治理水平"]⟩
theorem rule_f0b4232fc984_36 (x : Record) :
    review check_f0b4232fc984_36 x = .missing ↔ gap check_f0b4232fc984_36 x :=
  missing_iff check_f0b4232fc984_36 x
example : tests check_f0b4232fc984_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第四十四条（节选）　市和区、县（市）人民政府应当组织开展国土绿化美化，提高单位面积森林蓄积量，改善林相景观和林分结构，提升森林生态系统的多样性。
并列四项任务
-/
def check_f0b4232fc984_44 : Rule := ⟨"市和区、县（市）人民政府", "组织开展国土绿化美化", "提高单位面积森林蓄积量", ["改善林相景观和林分结构", "提升森林生态系统的多样性"]⟩
theorem rule_f0b4232fc984_44 (x : Record) :
    review check_f0b4232fc984_44 x = .missing ↔ gap check_f0b4232fc984_44 x :=
  missing_iff check_f0b4232fc984_44 x
example : tests check_f0b4232fc984_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第五十三条（节选）　城市绿化、林业等部门应当实施城市扩绿、近郊绿环、市域生态走廊、生态间隔带等绿化造林工程，优化造林绿化树种，提升城市绿地生态服务能力。
并列三项任务
-/
def check_f0b4232fc984_53 : Rule := ⟨"城市绿化、林业等部门", "实施城市扩绿、近郊绿环、市域生态走廊、生态间隔带等绿化造林工程", "优化造林绿化树种", ["提升城市绿地生态服务能力"]⟩
theorem rule_f0b4232fc984_53 (x : Record) :
    review check_f0b4232fc984_53 x = .missing ↔ gap check_f0b4232fc984_53 x :=
  missing_iff check_f0b4232fc984_53 x
example : tests check_f0b4232fc984_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第六十四条（节选）　市和区、县（市）人民政府应当支持新时代生态文化主题宣传教育阵地建设，发挥亚运博物馆、低碳科技馆、低（零）碳乡镇、生物多样性体验地等场所的作用，推动生态文明相关场所和设施向公众开放。
并列三项任务
-/
def check_f0b4232fc984_64 : Rule := ⟨"市和区、县（市）人民政府", "支持新时代生态文化主题宣传教育阵地建设", "发挥亚运博物馆、低碳科技馆、低（零）碳乡镇、生物多样性体验地等场所的作用", ["推动生态文明相关场所和设施向公众开放"]⟩
theorem rule_f0b4232fc984_64 (x : Record) :
    review check_f0b4232fc984_64 x = .missing ↔ gap check_f0b4232fc984_64 x :=
  missing_iff check_f0b4232fc984_64 x
example : tests check_f0b4232fc984_64 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第七十条（节选）　市和区、县（市）人民政府应当推进生态文明领域新型数字基础设施建设，加强新型传输网络、算力资源、智能终端、行业模型等资源投入。
并列两项任务
-/
def check_f0b4232fc984_70 : Rule := ⟨"市和区、县（市）人民政府", "推进生态文明领域新型数字基础设施建设", "加强新型传输网络、算力资源、智能终端、行业模型等资源投入", []⟩
theorem rule_f0b4232fc984_70 (x : Record) :
    review check_f0b4232fc984_70 x = .missing ↔ gap check_f0b4232fc984_70 x :=
  missing_iff check_f0b4232fc984_70 x
example : tests check_f0b4232fc984_70 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第八十一条（节选）　市和区、县（市）人民政府应当推进绿色金融体系建设，支持金融机构发展绿色金融业务，推进生态环境导向投融资开发项目，探索以碳汇等生态产品为标的物的绿色金融信贷模式。
并列四项任务
-/
def check_f0b4232fc984_81 : Rule := ⟨"市和区、县（市）人民政府", "推进绿色金融体系建设", "支持金融机构发展绿色金融业务", ["推进生态环境导向投融资开发项目", "探索以碳汇等生态产品为标的物的绿色金融信贷模式"]⟩
theorem rule_f0b4232fc984_81 (x : Record) :
    review check_f0b4232fc984_81 x = .missing ↔ gap check_f0b4232fc984_81 x :=
  missing_iff check_f0b4232fc984_81 x
example : tests check_f0b4232fc984_81 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文节选
第二十二条（节选）　国有企业应当执行企业绿色采购指南，鼓励其他企业自主开展绿色采购。
并列两项任务
-/
def check_29d522835563_22 : Rule := ⟨"国有企业", "执行企业绿色采购指南", "鼓励其他企业自主开展绿色采购", []⟩
theorem rule_29d522835563_22 (x : Record) :
    review check_29d522835563_22 x = .missing ↔ gap check_29d522835563_22 x :=
  missing_iff check_29d522835563_22 x
example : tests check_29d522835563_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文节选
第五十四条（节选）　市容环卫、餐饮、旅游、再生资源回收利用等相关行业协会应当制定行业自律规范，开展本行业内的生活垃圾分类与减量的评价和培训，引导、督促会员单位参与生活垃圾分类与减量事业。
并列三项任务
-/
def check_29d522835563_54 : Rule := ⟨"市容环卫、餐饮、旅游、再生资源回收利用等相关行业协会", "制定行业自律规范", "开展本行业内的生活垃圾分类与减量的评价和培训", ["引导、督促会员单位参与生活垃圾分类与减量事业"]⟩
theorem rule_29d522835563_54 (x : Record) :
    review check_29d522835563_54 x = .missing ↔ gap check_29d522835563_54 x :=
  missing_iff check_29d522835563_54 x
example : tests check_29d522835563_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文节选
第五十五条（节选）　市和区、县（市）人民政府应当制定相关优待和激励措施，引导、鼓励单位和个人积极有效参与生活垃圾分类与减量工作。
并列两项任务
-/
def check_29d522835563_55 : Rule := ⟨"市和区、县（市）人民政府", "制定相关优待和激励措施", "引导、鼓励单位和个人积极有效参与生活垃圾分类与减量工作", []⟩
theorem rule_29d522835563_55 (x : Record) :
    review check_29d522835563_55 x = .missing ↔ gap check_29d522835563_55 x :=
  missing_iff check_29d522835563_55 x
example : tests check_29d522835563_55 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835
原文节选
第六条（节选）　信访工作机构应当建立健全信访事项办理与其他矛盾纠纷化解途径相衔接的工作机制，指导、督促和协调有关单位开展矛盾纠纷化解工作。
并列两项任务
-/
def check_903ecd00d8eb_6 : Rule := ⟨"信访工作机构", "建立健全信访事项办理与其他矛盾纠纷化解途径相衔接的工作机制", "指导、督促和协调有关单位开展矛盾纠纷化解工作", []⟩
theorem rule_903ecd00d8eb_6 (x : Record) :
    review check_903ecd00d8eb_6 x = .missing ↔ gap check_903ecd00d8eb_6 x :=
  missing_iff check_903ecd00d8eb_6 x
example : tests check_903ecd00d8eb_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835
原文节选
第七条（节选）　人民检察院应当依法履行法律监督职责，建立健全检调对接、检察听证等制度，完善相关矛盾纠纷预防和多元化解工作机制。
并列三项任务
-/
def check_903ecd00d8eb_7 : Rule := ⟨"人民检察院", "依法履行法律监督职责", "建立健全检调对接、检察听证等制度", ["完善相关矛盾纠纷预防和多元化解工作机制"]⟩
theorem rule_903ecd00d8eb_7 (x : Record) :
    review check_903ecd00d8eb_7 x = .missing ↔ gap check_903ecd00d8eb_7 x :=
  missing_iff check_903ecd00d8eb_7 x
example : tests check_903ecd00d8eb_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448fd99460a8d
原文节选
第九条（节选）　市和区、县（市）人民政府应当推动高价值专利前瞻性布局，引导各类社会资金参与关键核心技术、原创性技术、引领性技术的研发和专利密集型产品的培育，发展专利密集型产业。
并列三项任务
-/
def check_4b9eec68d12d_9 : Rule := ⟨"市和区、县（市）人民政府", "推动高价值专利前瞻性布局", "引导各类社会资金参与关键核心技术、原创性技术、引领性技术的研发和专利密集型产品的培育", ["发展专利密集型产业"]⟩
theorem rule_4b9eec68d12d_9 (x : Record) :
    review check_4b9eec68d12d_9 x = .missing ↔ gap check_4b9eec68d12d_9 x :=
  missing_iff check_4b9eec68d12d_9 x
example : tests check_4b9eec68d12d_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448fd99460a8d
原文节选
第十条（节选）　市和区、县（市）人民政府应当推进商标品牌建设，支持市场主体、行业组织、产业联盟制定和实施商标战略，培育产业集群品牌、地理标志公共品牌和区域公共品牌。
并列三项任务
-/
def check_4b9eec68d12d_10 : Rule := ⟨"市和区、县（市）人民政府", "推进商标品牌建设", "支持市场主体、行业组织、产业联盟制定和实施商标战略", ["培育产业集群品牌、地理标志公共品牌和区域公共品牌"]⟩
theorem rule_4b9eec68d12d_10 (x : Record) :
    review check_4b9eec68d12d_10 x = .missing ↔ gap check_4b9eec68d12d_10 x :=
  missing_iff check_4b9eec68d12d_10 x
example : tests check_4b9eec68d12d_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448fd99460a8d
原文节选
第十七条（节选）　市和区、县（市）人民政府应当建立健全创新型中小微企业知识产权融资风险补偿机制，设立知识产权风险投资引导基金和知识产权质押融资风险补偿基金，推动社会资本参与知识产权运用转化项目的投资、融资活动。
并列三项任务
-/
def check_4b9eec68d12d_17 : Rule := ⟨"市和区、县（市）人民政府", "建立健全创新型中小微企业知识产权融资风险补偿机制", "设立知识产权风险投资引导基金和知识产权质押融资风险补偿基金", ["推动社会资本参与知识产权运用转化项目的投资、融资活动"]⟩
theorem rule_4b9eec68d12d_17 (x : Record) :
    review check_4b9eec68d12d_17 x = .missing ↔ gap check_4b9eec68d12d_17 x :=
  missing_iff check_4b9eec68d12d_17 x
example : tests check_4b9eec68d12d_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448fd99460a8d
原文节选
第十九条（节选）　市场主体、高等院校、科研机构应当提升知识产权自主保护意识和能力，建立健全知识产权管理制度，开展知识产权预警分析。
并列三项任务
-/
def check_4b9eec68d12d_19 : Rule := ⟨"市场主体、高等院校、科研机构", "提升知识产权自主保护意识和能力", "建立健全知识产权管理制度", ["开展知识产权预警分析"]⟩
theorem rule_4b9eec68d12d_19 (x : Record) :
    review check_4b9eec68d12d_19 x = .missing ↔ gap check_4b9eec68d12d_19 x :=
  missing_iff check_4b9eec68d12d_19 x
example : tests check_4b9eec68d12d_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448fd99460a8d
原文节选
第三十二条（节选）　市和区、县（市）人民政府应当建立健全知识产权公共服务体系，支持建设知识产权公共服务平台，组织制定实施知识产权公共服务清单、标准和规范。
并列三项任务
-/
def check_4b9eec68d12d_32 : Rule := ⟨"市和区、县（市）人民政府", "建立健全知识产权公共服务体系", "支持建设知识产权公共服务平台", ["组织制定实施知识产权公共服务清单、标准和规范"]⟩
theorem rule_4b9eec68d12d_32 (x : Record) :
    review check_4b9eec68d12d_32 x = .missing ↔ gap check_4b9eec68d12d_32 x :=
  missing_iff check_4b9eec68d12d_32 x
example : tests check_4b9eec68d12d_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448fd99460a8d
原文节选
第三十五条（节选）　市和区、县（市）人民政府应当建立知识产权人才培养、引进和评价激励机制，制定并组织实施知识产权高层次人才、急需紧缺人才引进、培养计划。
并列两项任务
-/
def check_4b9eec68d12d_35 : Rule := ⟨"市和区、县（市）人民政府", "建立知识产权人才培养、引进和评价激励机制", "制定并组织实施知识产权高层次人才、急需紧缺人才引进、培养计划", []⟩
theorem rule_4b9eec68d12d_35 (x : Record) :
    review check_4b9eec68d12d_35 x = .missing ↔ gap check_4b9eec68d12d_35 x :=
  missing_iff check_4b9eec68d12d_35 x
example : tests check_4b9eec68d12d_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8b65bbb4b4f
原文节选
第九条（节选）　市和区、县（市）人民政府应当培育社会信用服务市场，建立技术、服务、人才、资金、对外合作等方面的产业配套支持措施。
并列两项任务
-/
def check_0c87d3256e78_9 : Rule := ⟨"市和区、县（市）人民政府", "培育社会信用服务市场", "建立技术、服务、人才、资金、对外合作等方面的产业配套支持措施", []⟩
theorem rule_0c87d3256e78_9 (x : Record) :
    review check_0c87d3256e78_9 x = .missing ↔ gap check_0c87d3256e78_9 x :=
  missing_iff check_0c87d3256e78_9 x
example : tests check_0c87d3256e78_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a3173707
原文节选
第九条（节选）　市和区、县（市）人民政府应当扶持企业开发拥有自主知识产权的技术和有市场前景的产品，推进企业成为科技创新和科技投入的主体；
并列两项任务
-/
def check_36a13ff6c870_9 : Rule := ⟨"市和区、县（市）人民政府", "扶持企业开发拥有自主知识产权的技术和有市场前景的产品", "推进企业成为科技创新和科技投入的主体", []⟩
theorem rule_36a13ff6c870_9 (x : Record) :
    review check_36a13ff6c870_9 x = .missing ↔ gap check_36a13ff6c870_9 x :=
  missing_iff check_36a13ff6c870_9 x
example : tests check_36a13ff6c870_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a3173707
原文节选
第十一条（节选）　市和区、县（市）人民政府应当支持企业事业单位建立公共研究开发平台，研究、开发和推广产业关键共性技术，提高本地区企业的科学技术创新能力。
并列三项任务
-/
def check_36a13ff6c870_11 : Rule := ⟨"市和区、县（市）人民政府", "支持企业事业单位建立公共研究开发平台", "研究、开发和推广产业关键共性技术", ["提高本地区企业的科学技术创新能力"]⟩
theorem rule_36a13ff6c870_11 (x : Record) :
    review check_36a13ff6c870_11 x = .missing ↔ gap check_36a13ff6c870_11 x :=
  missing_iff check_36a13ff6c870_11 x
example : tests check_36a13ff6c870_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a3173707
原文节选
第十四条（节选）　市和区、县（市）人民政府应当建立和完善创业投融资体系，鼓励和支持科学技术与金融结合，促进科学技术创新。
并列三项任务
-/
def check_36a13ff6c870_14 : Rule := ⟨"市和区、县（市）人民政府", "建立和完善创业投融资体系", "鼓励和支持科学技术与金融结合", ["促进科学技术创新"]⟩
theorem rule_36a13ff6c870_14 (x : Record) :
    review check_36a13ff6c870_14 x = .missing ↔ gap check_36a13ff6c870_14 x :=
  missing_iff check_36a13ff6c870_14 x
example : tests check_36a13ff6c870_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a3173707
原文节选
第二十三条（节选）　市和区、县（市）人民政府应当制定政策，加强科学技术创新人才的培养和引进工作。
并列两项任务
-/
def check_36a13ff6c870_23 : Rule := ⟨"市和区、县（市）人民政府", "制定政策", "加强科学技术创新人才的培养和引进工作", []⟩
theorem rule_36a13ff6c870_23 (x : Record) :
    review check_36a13ff6c870_23 x = .missing ↔ gap check_36a13ff6c870_23 x :=
  missing_iff check_36a13ff6c870_23 x
example : tests check_36a13ff6c870_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a3173707
原文节选
第二十四条（节选）　市和区、县（市）人民政府应当制定政策，加强人才引进的载体建设，完善人才公共服务体系，推进科技企业孵化器、大学科技园、大学生创业园、海外留学生创业园等各类科学技术创新载体和基地建设。
并列四项任务
-/
def check_36a13ff6c870_24 : Rule := ⟨"市和区、县（市）人民政府", "制定政策", "加强人才引进的载体建设", ["完善人才公共服务体系", "推进科技企业孵化器、大学科技园、大学生创业园、海外留学生创业园等各类科学技术创新载体和基地建设"]⟩
theorem rule_36a13ff6c870_24 (x : Record) :
    review check_36a13ff6c870_24 x = .missing ↔ gap check_36a13ff6c870_24 x :=
  missing_iff check_36a13ff6c870_24 x
example : tests check_36a13ff6c870_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a3173707
原文节选
第三十条（节选）　市和区、县（市）人民政府应当鼓励和支持企业事业单位、科学技术人员通过专利权、著作权、商标权等知识产权保护其创新成果，引导企业提高知识产权创造、运用、保护和管理能力。
并列两项任务
-/
def check_36a13ff6c870_30 : Rule := ⟨"市和区、县（市）人民政府", "鼓励和支持企业事业单位、科学技术人员通过专利权、著作权、商标权等知识产权保护其创新成果", "引导企业提高知识产权创造、运用、保护和管理能力", []⟩
theorem rule_36a13ff6c870_30 (x : Record) :
    review check_36a13ff6c870_30 x = .missing ↔ gap check_36a13ff6c870_30 x :=
  missing_iff check_36a13ff6c870_30 x
example : tests check_36a13ff6c870_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a3173707
原文节选
第三十四条（节选）　市和区、县（市）人民政府及其科技行政部门应当支持、引导社会力量设立科学技术进步奖励项目，鼓励企业事业单位、社会团体对在科学技术进步活动中做出贡献的单位和个人给予奖励。
并列两项任务
-/
def check_36a13ff6c870_34 : Rule := ⟨"市和区、县（市）人民政府及其科技行政部门", "支持、引导社会力量设立科学技术进步奖励项目", "鼓励企业事业单位、社会团体对在科学技术进步活动中做出贡献的单位和个人给予奖励", []⟩
theorem rule_36a13ff6c870_34 (x : Record) :
    review check_36a13ff6c870_34 x = .missing ↔ gap check_36a13ff6c870_34 x :=
  missing_iff check_36a13ff6c870_34 x
example : tests check_36a13ff6c870_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市第二水源千岛湖配水供水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8e4ed4b50cba
原文节选
第九条（节选）　市水行政主管部门、城市供水主管部门、千岛湖配水供水工程建设管理单位应当建立投诉举报制度，公开投诉举报方式。
并列两项任务
-/
def check_85b8c9d86de7_9 : Rule := ⟨"市水行政主管部门、城市供水主管部门、千岛湖配水供水工程建设管理单位", "建立投诉举报制度", "公开投诉举报方式", []⟩
theorem rule_85b8c9d86de7_9 (x : Record) :
    review check_85b8c9d86de7_9 x = .missing ↔ gap check_85b8c9d86de7_9 x :=
  missing_iff check_85b8c9d86de7_9 x
example : tests check_85b8c9d86de7_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市第二水源千岛湖配水供水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8e4ed4b50cba
原文节选
第十六条（节选）　千岛湖配水供水工程建设管理单位应当明确水污染防治设施的防治范围，履行水污染防治设施建设的投资主体责任。
并列两项任务
-/
def check_85b8c9d86de7_16 : Rule := ⟨"千岛湖配水供水工程建设管理单位", "明确水污染防治设施的防治范围", "履行水污染防治设施建设的投资主体责任", []⟩
theorem rule_85b8c9d86de7_16 (x : Record) :
    review check_85b8c9d86de7_16 x = .missing ↔ gap check_85b8c9d86de7_16 x :=
  missing_iff check_85b8c9d86de7_16 x
example : tests check_85b8c9d86de7_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市第二水源千岛湖配水供水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8e4ed4b50cba
原文节选
第二十九条（节选）　市和区、县（市）人民政府应当组织推进千岛湖配水供水工程饮用水水源地及沿线的生态环境保护工作，制定中长期保护规划并组织分步实施。
并列两项任务
-/
def check_85b8c9d86de7_29 : Rule := ⟨"市和区、县（市）人民政府", "组织推进千岛湖配水供水工程饮用水水源地及沿线的生态环境保护工作", "制定中长期保护规划并组织分步实施", []⟩
theorem rule_85b8c9d86de7_29 (x : Record) :
    review check_85b8c9d86de7_29 x = .missing ↔ gap check_85b8c9d86de7_29 x :=
  missing_iff check_85b8c9d86de7_29 x
example : tests check_85b8c9d86de7_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd5ce63e61
原文节选
第四十一条（节选）　有关科研院所、大专院校、医疗机构应当加强精神障碍的预防、诊治、康复的基础研究和临床研究，提高精神卫生服务水平。
并列两项任务
-/
def check_75bf4d77c42c_41 : Rule := ⟨"有关科研院所、大专院校、医疗机构", "加强精神障碍的预防、诊治、康复的基础研究和临床研究", "提高精神卫生服务水平", []⟩
theorem rule_75bf4d77c42c_41 (x : Record) :
    review check_75bf4d77c42c_41 x = .missing ↔ gap check_75bf4d77c42c_41 x :=
  missing_iff check_75bf4d77c42c_41 x
example : tests check_75bf4d77c42c_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd5ce63e61
原文节选
第四十二条（节选）　市和区、县（市）人民政府应当采取措施，改善精神卫生工作人员和从事精神卫生服务的社会工作者的工作条件，加强职业保护，保障其合法权益。
并列四项任务
-/
def check_75bf4d77c42c_42 : Rule := ⟨"市和区、县（市）人民政府", "采取措施", "改善精神卫生工作人员和从事精神卫生服务的社会工作者的工作条件", ["加强职业保护", "保障其合法权益"]⟩
theorem rule_75bf4d77c42c_42 (x : Record) :
    review check_75bf4d77c42c_42 x = .missing ↔ gap check_75bf4d77c42c_42 x :=
  missing_iff check_75bf4d77c42c_42 x
example : tests check_75bf4d77c42c_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市良渚古城遗址世界文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdb84f872a15
原文节选
第二十二条（节选）　林业水利、气象、交通运输、生态环境等部门应当配合做好相关监测工作，提供相关监测数据。
并列两项任务
-/
def check_89cebb83f849_22 : Rule := ⟨"林业水利、气象、交通运输、生态环境等部门", "配合做好相关监测工作", "提供相关监测数据", []⟩
theorem rule_89cebb83f849_22 (x : Record) :
    review check_89cebb83f849_22 x = .missing ↔ gap check_89cebb83f849_22 x :=
  missing_iff check_89cebb83f849_22 x
example : tests check_89cebb83f849_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市良渚古城遗址世界文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdb84f872a15
原文节选
第二十七条（节选）　市人民政府、余杭区人民政府及其有关部门应当统筹协调良渚古城遗址保护与城乡发展、民生改善的关系，完善基础设施、公共服务设施，改善人居环境，促进遗产保护共治、成果共享。
并列四项任务
-/
def check_89cebb83f849_27 : Rule := ⟨"市人民政府、余杭区人民政府及其有关部门", "统筹协调良渚古城遗址保护与城乡发展、民生改善的关系", "完善基础设施、公共服务设施", ["改善人居环境", "促进遗产保护共治、成果共享"]⟩
theorem rule_89cebb83f849_27 (x : Record) :
    review check_89cebb83f849_27 x = .missing ↔ gap check_89cebb83f849_27 x :=
  missing_iff check_89cebb83f849_27 x
example : tests check_89cebb83f849_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市萧山湘湖旅游度假区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167073089931472
原文节选
第二十四条（节选）　湘湖度假区内的经营者应当做好经营范围内的垃圾清扫和保洁工作，遵守垃圾分类管理规定。
并列两项任务
-/
def check_88206e577cde_24 : Rule := ⟨"湘湖度假区内的经营者", "做好经营范围内的垃圾清扫和保洁工作", "遵守垃圾分类管理规定", []⟩
theorem rule_88206e577cde_24 (x : Record) :
    review check_88206e577cde_24 x = .missing ↔ gap check_88206e577cde_24 x :=
  missing_iff check_88206e577cde_24 x
example : tests check_88206e577cde_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市钱塘江综合保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174ce4854b709e3
原文节选
第二十三条（节选）　市和区、县（市）人民政府应当采取措施，调查和传承钱塘江及两岸区域的特色历史文化资源。
并列两项任务
-/
def check_151e28daca59_23 : Rule := ⟨"市和区、县（市）人民政府", "采取措施", "调查和传承钱塘江及两岸区域的特色历史文化资源", []⟩
theorem rule_151e28daca59_23 (x : Record) :
    review check_151e28daca59_23 x = .missing ↔ gap check_151e28daca59_23 x :=
  missing_iff check_151e28daca59_23 x
example : tests check_151e28daca59_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a7950772ef8
原文节选
第十八条（节选）　卫生健康主管部门应当推动救护车配备具有数据实时采集、智能识别、数据高效传输和人工智能辅助诊断及质量控制的设施设备，构建院前院内高效衔接的智慧急救一体化服务体系。
并列两项任务
-/
def check_599f0ad5879f_18 : Rule := ⟨"卫生健康主管部门", "推动救护车配备具有数据实时采集、智能识别、数据高效传输和人工智能辅助诊断及质量控制的设施设备", "构建院前院内高效衔接的智慧急救一体化服务体系", []⟩
theorem rule_599f0ad5879f_18 (x : Record) :
    review check_599f0ad5879f_18 x = .missing ↔ gap check_599f0ad5879f_18 x :=
  missing_iff check_599f0ad5879f_18 x
example : tests check_599f0ad5879f_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7577f37d3
原文节选
第八条（节选）　公安、司法行政、民政、卫生、教育等部门应当充分发挥职能作用，做好预防和制止家庭暴力工作。
并列两项任务
-/
def check_2b9df8162897_8 : Rule := ⟨"公安、司法行政、民政、卫生、教育等部门", "充分发挥职能作用", "做好预防和制止家庭暴力工作", []⟩
theorem rule_2b9df8162897_8 (x : Record) :
    review check_2b9df8162897_8 x = .missing ↔ gap check_2b9df8162897_8 x :=
  missing_iff check_2b9df8162897_8 x
example : tests check_2b9df8162897_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《杭州老字号传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905da4968d52bf
原文节选
第五条（节选）　市和区、县（市）商务主管部门应当组织开展杭州老字号宣传，提高全社会对杭州老字号经济、文化和历史价值的认知。
并列两项任务
-/
def check_c161619ed6b6_5 : Rule := ⟨"市和区、县（市）商务主管部门", "组织开展杭州老字号宣传", "提高全社会对杭州老字号经济、文化和历史价值的认知", []⟩
theorem rule_c161619ed6b6_5 (x : Record) :
    review check_c161619ed6b6_5 x = .missing ↔ gap check_c161619ed6b6_5 x :=
  missing_iff check_c161619ed6b6_5 x
example : tests check_c161619ed6b6_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
