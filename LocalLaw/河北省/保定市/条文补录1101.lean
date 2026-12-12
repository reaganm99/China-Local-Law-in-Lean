import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《保定市促进先进制造业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5311c426c3c
原文节选
第十一条（节选）　市、县级人民政府应当建立激励和风险补偿机制，拓展优化首台（套）重大技术装备保险补偿和激励政策，推动首台（套）重大技术装备、首项技术、首个专利等突破性技术成果的示范应用，推广应用新技术、新产品、新服务。
并列四项任务
-/
def check_d4e44bd3c51c_11 : Rule := ⟨"市、县级人民政府", "建立激励和风险补偿机制", "拓展优化首台（套）重大技术装备保险补偿和激励政策", ["推动首台（套）重大技术装备、首项技术、首个专利等突破性技术成果的示范应用", "推广应用新技术、新产品、新服务"]⟩
theorem rule_d4e44bd3c51c_11 (x : Record) :
    review check_d4e44bd3c51c_11 x = .missing ↔ gap check_d4e44bd3c51c_11 x :=
  missing_iff check_d4e44bd3c51c_11 x
example : tests check_d4e44bd3c51c_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《保定市促进先进制造业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5311c426c3c
原文节选
第十二条（节选）　市、县级人民政府工业和信息化部门应当建立健全数字化公共服务体系，制定分级分类规范，支持制造业数字化、网络化、智能化改造试点项目，培育示范应用场景和标杆企业。
并列四项任务
-/
def check_d4e44bd3c51c_12 : Rule := ⟨"市、县级人民政府工业和信息化部门", "建立健全数字化公共服务体系", "制定分级分类规范", ["支持制造业数字化、网络化、智能化改造试点项目", "培育示范应用场景和标杆企业"]⟩
theorem rule_d4e44bd3c51c_12 (x : Record) :
    review check_d4e44bd3c51c_12 x = .missing ↔ gap check_d4e44bd3c51c_12 x :=
  missing_iff check_d4e44bd3c51c_12 x
example : tests check_d4e44bd3c51c_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《保定市促进先进制造业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5311c426c3c
原文节选
第十五条（节选）　市、县级人民政府应当支持先进制造业企业加强国际交流合作，开展产品国际认证、申请境外专利、商标国际注册和参与国际标准制定等活动。
并列两项任务
-/
def check_d4e44bd3c51c_15 : Rule := ⟨"市、县级人民政府", "支持先进制造业企业加强国际交流合作", "开展产品国际认证、申请境外专利、商标国际注册和参与国际标准制定等活动", []⟩
theorem rule_d4e44bd3c51c_15 (x : Record) :
    review check_d4e44bd3c51c_15 x = .missing ↔ gap check_d4e44bd3c51c_15 x :=
  missing_iff check_d4e44bd3c51c_15 x
example : tests check_d4e44bd3c51c_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《保定市促进先进制造业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5311c426c3c
原文节选
第十七条（节选）　生态环境部门应当加强先进制造业项目选址选线、生态环保措施的指导，支持先进制造业绿色发展。
并列两项任务
-/
def check_d4e44bd3c51c_17 : Rule := ⟨"生态环境部门", "加强先进制造业项目选址选线、生态环保措施的指导", "支持先进制造业绿色发展", []⟩
theorem rule_d4e44bd3c51c_17 (x : Record) :
    review check_d4e44bd3c51c_17 x = .missing ↔ gap check_d4e44bd3c51c_17 x :=
  missing_iff check_d4e44bd3c51c_17 x
example : tests check_d4e44bd3c51c_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《保定市促进先进制造业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5311c426c3c
原文节选
第十八条（节选）　市、县级人民政府应当建立激励机制，统筹使用先进制造业相关财政专项资金，建立健全以股权投资、财政贴息、事后奖补为主的财政支持机制，鼓励先进制造业企业公平参与竞争性分配使用。
并列四项任务
-/
def check_d4e44bd3c51c_18 : Rule := ⟨"市、县级人民政府", "建立激励机制", "统筹使用先进制造业相关财政专项资金", ["建立健全以股权投资、财政贴息、事后奖补为主的财政支持机制", "鼓励先进制造业企业公平参与竞争性分配使用"]⟩
theorem rule_d4e44bd3c51c_18 (x : Record) :
    review check_d4e44bd3c51c_18 x = .missing ↔ gap check_d4e44bd3c51c_18 x :=
  missing_iff check_d4e44bd3c51c_18 x
example : tests check_d4e44bd3c51c_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《保定市促进先进制造业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5311c426c3c
原文节选
第十九条（节选）　金融监督管理部门应当支持银行机构与产业投资基金、证券、保险、政府性融资担保机构等合作，加大对先进制造业的信贷支持力度。
并列两项任务
-/
def check_d4e44bd3c51c_19 : Rule := ⟨"金融监督管理部门", "支持银行机构与产业投资基金、证券、保险、政府性融资担保机构等合作", "加大对先进制造业的信贷支持力度", []⟩
theorem rule_d4e44bd3c51c_19 (x : Record) :
    review check_d4e44bd3c51c_19 x = .missing ↔ gap check_d4e44bd3c51c_19 x :=
  missing_iff check_d4e44bd3c51c_19 x
example : tests check_d4e44bd3c51c_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《保定市促进先进制造业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5311c426c3c
原文节选
第二十条（节选）　人力资源和社会保障、工业和信息化部门应当加强先进制造业人才需求预测，制定实施先进制造业领域企业家和高层次技能人才培训计划。
并列两项任务
-/
def check_d4e44bd3c51c_20 : Rule := ⟨"人力资源和社会保障、工业和信息化部门", "加强先进制造业人才需求预测", "制定实施先进制造业领域企业家和高层次技能人才培训计划", []⟩
theorem rule_d4e44bd3c51c_20 (x : Record) :
    review check_d4e44bd3c51c_20 x = .missing ↔ gap check_d4e44bd3c51c_20 x :=
  missing_iff check_d4e44bd3c51c_20 x
example : tests check_d4e44bd3c51c_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《保定市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4
原文节选
第七条（节选）　市、县级人民政府及其有关部门应当完善体育产业和体育消费政策措施，鼓励和支持全民健身与科技、教育、文化、卫生健康、养老、旅游融合发展，促进全民健身与体育消费，推动全民健身事业高质量发展。
并列四项任务
-/
def check_1191758c33a3_7 : Rule := ⟨"市、县级人民政府及其有关部门", "完善体育产业和体育消费政策措施", "鼓励和支持全民健身与科技、教育、文化、卫生健康、养老、旅游融合发展", ["促进全民健身与体育消费", "推动全民健身事业高质量发展"]⟩
theorem rule_1191758c33a3_7 (x : Record) :
    review check_1191758c33a3_7 x = .missing ↔ gap check_1191758c33a3_7 x :=
  missing_iff check_1191758c33a3_7 x
example : tests check_1191758c33a3_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《保定市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399
原文节选
第四条（节选）　市、县级人民政府应当加强对养犬管理工作的领导，建立养犬管理工作协调机制和执法联动机制，落实本级养犬管理工作必要的人员、经费、场所、装备设施等工作保障。
并列三项任务
-/
def check_6bfb76cfe082_4 : Rule := ⟨"市、县级人民政府", "加强对养犬管理工作的领导", "建立养犬管理工作协调机制和执法联动机制", ["落实本级养犬管理工作必要的人员、经费、场所、装备设施等工作保障"]⟩
theorem rule_6bfb76cfe082_4 (x : Record) :
    review check_6bfb76cfe082_4 x = .missing ↔ gap check_6bfb76cfe082_4 x :=
  missing_iff check_6bfb76cfe082_4 x
example : tests check_6bfb76cfe082_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《保定市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399
原文节选
第十二条（节选）　行业协会、动物保护组织等社会团体应当制定行业规范，开展养犬培训服务，协助做好养犬管理的宣传教育等工作。
并列三项任务
-/
def check_6bfb76cfe082_12 : Rule := ⟨"行业协会、动物保护组织等社会团体", "制定行业规范", "开展养犬培训服务", ["协助做好养犬管理的宣传教育等工作"]⟩
theorem rule_6bfb76cfe082_12 (x : Record) :
    review check_6bfb76cfe082_12 x = .missing ↔ gap check_6bfb76cfe082_12 x :=
  missing_iff check_6bfb76cfe082_12 x
example : tests check_6bfb76cfe082_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文节选
第六条（节选）　市、县（市、区）人民政府应当组织开展园林城市、星级公园和园林式单位、居住小区、街道等城市园林绿化示范创建活动，提高城市园林绿化水平。
并列两项任务
-/
def check_c0c1300d0bb2_6 : Rule := ⟨"市、县（市、区）人民政府", "组织开展园林城市、星级公园和园林式单位、居住小区、街道等城市园林绿化示范创建活动", "提高城市园林绿化水平", []⟩
theorem rule_c0c1300d0bb2_6 (x : Record) :
    review check_c0c1300d0bb2_6 x = .missing ↔ gap check_c0c1300d0bb2_6 x :=
  missing_iff check_c0c1300d0bb2_6 x
example : tests check_c0c1300d0bb2_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文节选
第十八条（节选）　市、县级人民政府应当推广地下综合管廊建设，建立地下管线综合信息系统。
并列两项任务
-/
def check_85481e54e05b_18 : Rule := ⟨"市、县级人民政府", "推广地下综合管廊建设", "建立地下管线综合信息系统", []⟩
theorem rule_85481e54e05b_18 (x : Record) :
    review check_85481e54e05b_18 x = .missing ↔ gap check_85481e54e05b_18 x :=
  missing_iff check_85481e54e05b_18 x
example : tests check_85481e54e05b_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文节选
第三十一条（节选）　市、县级人民政府应当建立生活垃圾分类投放、分类收集、分类运输、分类处理的全程分类管理系统，促进生活垃圾减量化、资源化、无害化。
并列两项任务
-/
def check_85481e54e05b_31 : Rule := ⟨"市、县级人民政府", "建立生活垃圾分类投放、分类收集、分类运输、分类处理的全程分类管理系统", "促进生活垃圾减量化、资源化、无害化", []⟩
theorem rule_85481e54e05b_31 (x : Record) :
    review check_85481e54e05b_31 x = .missing ↔ gap check_85481e54e05b_31 x :=
  missing_iff check_85481e54e05b_31 x
example : tests check_85481e54e05b_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《保定市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979b9e5f4d6314
原文节选
第九条（节选）　市、县级人民政府应当组织有关部门建立城市体检评估制度，完善城市体检评估指标体系，定期开展城市体检评估工作。
并列三项任务
-/
def check_37a0abc9ece6_9 : Rule := ⟨"市、县级人民政府", "组织有关部门建立城市体检评估制度", "完善城市体检评估指标体系", ["定期开展城市体检评估工作"]⟩
theorem rule_37a0abc9ece6_9 (x : Record) :
    review check_37a0abc9ece6_9 x = .missing ↔ gap check_37a0abc9ece6_9 x :=
  missing_iff check_37a0abc9ece6_9 x
example : tests check_37a0abc9ece6_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《保定市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3
原文节选
第三十三条（节选）　市、县级人民政府应当加强步行和自行车交通系统建设，引导公众绿色、低碳出行。
并列两项任务
-/
def check_a1c784951de7_33 : Rule := ⟨"市、县级人民政府", "加强步行和自行车交通系统建设", "引导公众绿色、低碳出行", []⟩
theorem rule_a1c784951de7_33 (x : Record) :
    review check_a1c784951de7_33 x = .missing ↔ gap check_a1c784951de7_33 x :=
  missing_iff check_a1c784951de7_33 x
example : tests check_a1c784951de7_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文节选
第六条（节选）　市、县（市、区）人民政府应当制定现代物流业发展规划，明确本行政区域的快递业发展目标、空间布局、基础设施建设以及其他保障要素等内容。
并列两项任务
-/
def check_21a3c99fbc5d_6 : Rule := ⟨"市、县（市、区）人民政府", "制定现代物流业发展规划", "明确本行政区域的快递业发展目标、空间布局、基础设施建设以及其他保障要素等内容", []⟩
theorem rule_21a3c99fbc5d_6 (x : Record) :
    review check_21a3c99fbc5d_6 x = .missing ↔ gap check_21a3c99fbc5d_6 x :=
  missing_iff check_21a3c99fbc5d_6 x
example : tests check_21a3c99fbc5d_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《保定市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018407e413b86600
原文节选
第四条（节选）　市、县（市、区）人民政府应当建立健全联席会议制度，协调解决接诉即办工作中的重大事项及重点难点问题。
并列两项任务
-/
def check_4ef4e43f5313_4 : Rule := ⟨"市、县（市、区）人民政府", "建立健全联席会议制度", "协调解决接诉即办工作中的重大事项及重点难点问题", []⟩
theorem rule_4ef4e43f5313_4 (x : Record) :
    review check_4ef4e43f5313_4 x = .missing ↔ gap check_4ef4e43f5313_4 x :=
  missing_iff check_4ef4e43f5313_4 x
example : tests check_4ef4e43f5313_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《保定市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00c7ea15259
原文节选
第二十五条（节选）　市、县级人民政府及有关部门、精神文明建设委员会及其办事机构应当指导、支持各类窗口服务单位、行业协会、基层自治组织、住宅小区、学校等，依法制定服务规范、自律章程、村规民约、居民公约、业主公约、学生守则等自律自治规范，推动相关单位、行业和基层文明行为促进工作。
并列三项任务
-/
def check_2d968b67fcb9_25 : Rule := ⟨"市、县级人民政府及有关部门、精神文明建设委员会及其办事机构", "指导、支持各类窗口服务单位、行业协会、基层自治组织、住宅小区、学校等", "依法制定服务规范、自律章程、村规民约、居民公约、业主公约、学生守则等自律自治规范", ["推动相关单位、行业和基层文明行为促进工作"]⟩
theorem rule_2d968b67fcb9_25 (x : Record) :
    review check_2d968b67fcb9_25 x = .missing ↔ gap check_2d968b67fcb9_25 x :=
  missing_iff check_2d968b67fcb9_25 x
example : tests check_2d968b67fcb9_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《保定市白洋淀上游生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b
原文节选
第十五条（节选）　市、县级人民政府应当建立生态资源环境承载力评价制度，完善生态资源环境承载力评价体系，确定生态资源环境承载力和承载水平。
并列三项任务
-/
def check_78435a9a53f3_15 : Rule := ⟨"市、县级人民政府", "建立生态资源环境承载力评价制度", "完善生态资源环境承载力评价体系", ["确定生态资源环境承载力和承载水平"]⟩
theorem rule_78435a9a53f3_15 (x : Record) :
    review check_78435a9a53f3_15 x = .missing ↔ gap check_78435a9a53f3_15 x :=
  missing_iff check_78435a9a53f3_15 x
example : tests check_78435a9a53f3_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《保定市白洋淀上游生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b
原文节选
第十六条（节选）　市、县级人民政府应当建立生态环境监测和预警机制，完善生态环境风险防范和突发环境事件防控体系。
并列两项任务
-/
def check_78435a9a53f3_16 : Rule := ⟨"市、县级人民政府", "建立生态环境监测和预警机制", "完善生态环境风险防范和突发环境事件防控体系", []⟩
theorem rule_78435a9a53f3_16 (x : Record) :
    review check_78435a9a53f3_16 x = .missing ↔ gap check_78435a9a53f3_16 x :=
  missing_iff check_78435a9a53f3_16 x
example : tests check_78435a9a53f3_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《保定市白洋淀上游生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b
原文节选
第二十二条（节选）　市、县级人民政府应当采取封山育林、退耕还林、林种优化等措施，提高水源涵养能力和水土保持能力。
并列两项任务
-/
def check_78435a9a53f3_22 : Rule := ⟨"市、县级人民政府", "采取封山育林、退耕还林、林种优化等措施", "提高水源涵养能力和水土保持能力", []⟩
theorem rule_78435a9a53f3_22 (x : Record) :
    review check_78435a9a53f3_22 x = .missing ↔ gap check_78435a9a53f3_22 x :=
  missing_iff check_78435a9a53f3_22 x
example : tests check_78435a9a53f3_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《保定市白洋淀上游生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b
原文节选
第二十六条（节选）　市、县级人民政府农业主管部门及有关部门应当推动建立农业节水机制，推广节水灌溉技术，实施农业灌溉用水总量控制和定额管理，提高农田灌溉水有效利用率。
并列四项任务
-/
def check_78435a9a53f3_26 : Rule := ⟨"市、县级人民政府农业主管部门及有关部门", "推动建立农业节水机制", "推广节水灌溉技术", ["实施农业灌溉用水总量控制和定额管理", "提高农田灌溉水有效利用率"]⟩
theorem rule_78435a9a53f3_26 (x : Record) :
    review check_78435a9a53f3_26 x = .missing ↔ gap check_78435a9a53f3_26 x :=
  missing_iff check_78435a9a53f3_26 x
example : tests check_78435a9a53f3_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《保定市白石山景区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb4102cd5467
原文节选
第十八条（节选）　涞源县人民政府市场监督管理部门应当加强对景区内商品和服务价格的监督管理，保护旅游者的合法权益。
并列两项任务
-/
def check_0fd1376cb0b7_18 : Rule := ⟨"涞源县人民政府市场监督管理部门", "加强对景区内商品和服务价格的监督管理", "保护旅游者的合法权益", []⟩
theorem rule_0fd1376cb0b7_18 (x : Record) :
    review check_0fd1376cb0b7_18 x = .missing ↔ gap check_0fd1376cb0b7_18 x :=
  missing_iff check_0fd1376cb0b7_18 x
example : tests check_0fd1376cb0b7_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《保定市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117cee767d5e
原文节选
第二十二条（节选）　教育、人力资源和社会保障等部门应当采取措施，促进职业学校与企业人才的合理流动、有效配置。
并列两项任务
-/
def check_47a37fefe171_22 : Rule := ⟨"教育、人力资源和社会保障等部门", "采取措施", "促进职业学校与企业人才的合理流动、有效配置", []⟩
theorem rule_47a37fefe171_22 (x : Record) :
    review check_47a37fefe171_22 x = .missing ↔ gap check_47a37fefe171_22 x :=
  missing_iff check_47a37fefe171_22 x
example : tests check_47a37fefe171_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
