import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《潮州市促进茶产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fae3a6b3ad4
原文节选
第七条（节选）　茶行业社会组织应当规范行业行为，加强行业自律和人才培养，引导茶叶生产经营主体依法生产经营，建立健全行业规范和奖惩机制，提供信息、技术、培训、知识产权保护等服务，推动行业自律和诚信建设。
并列六项任务
-/
def check_11821b26a3c3_7 : Rule := ⟨"茶行业社会组织", "规范行业行为", "加强行业自律和人才培养", ["引导茶叶生产经营主体依法生产经营", "建立健全行业规范和奖惩机制", "提供信息、技术、培训、知识产权保护等服务", "推动行业自律和诚信建设"]⟩
theorem rule_11821b26a3c3_7 (x : Record) :
    review check_11821b26a3c3_7 x = .missing ↔ gap check_11821b26a3c3_7 x :=
  missing_iff check_11821b26a3c3_7 x
example : tests check_11821b26a3c3_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潮州市促进茶产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fae3a6b3ad4
原文节选
第十四条（节选）　市、县（区）人民政府有关主管部门应当加强和规范市场管理，完善茶叶仓储、物流、检测和营销网络等配套设施建设，提高茶叶市场流通效率。
并列三项任务
-/
def check_11821b26a3c3_14 : Rule := ⟨"市、县（区）人民政府有关主管部门", "加强和规范市场管理", "完善茶叶仓储、物流、检测和营销网络等配套设施建设", ["提高茶叶市场流通效率"]⟩
theorem rule_11821b26a3c3_14 (x : Record) :
    review check_11821b26a3c3_14 x = .missing ↔ gap check_11821b26a3c3_14 x :=
  missing_iff check_11821b26a3c3_14 x
example : tests check_11821b26a3c3_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潮州市凤凰山区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176930eae9f22eb
原文节选
第十六条（节选）　市、县（区）林业主管部门应当采取天然林保护、封山育林、退耕还林、人工种植等措施，扩大森林覆盖率，优化林种结构。
并列三项任务
-/
def check_fcdadaa00a97_16 : Rule := ⟨"市、县（区）林业主管部门", "采取天然林保护、封山育林、退耕还林、人工种植等措施", "扩大森林覆盖率", ["优化林种结构"]⟩
theorem rule_fcdadaa00a97_16 (x : Record) :
    review check_fcdadaa00a97_16 x = .missing ↔ gap check_fcdadaa00a97_16 x :=
  missing_iff check_fcdadaa00a97_16 x
example : tests check_fcdadaa00a97_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潮州市凤凰山区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176930eae9f22eb
原文节选
第十八条（节选）　市、县（区）人民政府农业农村主管部门应当组织、引导生产单位和个人发展生态农业，建立优质安全农产品生产基地，扶持无公害农产品、绿色食品和有机农产品的生产，鼓励地方特色的地理标志农产品发展。
并列四项任务
-/
def check_fcdadaa00a97_18 : Rule := ⟨"市、县（区）人民政府农业农村主管部门", "组织、引导生产单位和个人发展生态农业", "建立优质安全农产品生产基地", ["扶持无公害农产品、绿色食品和有机农产品的生产", "鼓励地方特色的地理标志农产品发展"]⟩
theorem rule_fcdadaa00a97_18 (x : Record) :
    review check_fcdadaa00a97_18 x = .missing ↔ gap check_fcdadaa00a97_18 x :=
  missing_iff check_fcdadaa00a97_18 x
example : tests check_fcdadaa00a97_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潮州市凤凰山区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176930eae9f22eb
原文节选
第十九条（节选）　市、县（区）人民政府应当组织、引导生产单位和个人发展观光农业、休闲农业，发展具备旅游功能的新型农业业态。
并列两项任务
-/
def check_fcdadaa00a97_19 : Rule := ⟨"市、县（区）人民政府", "组织、引导生产单位和个人发展观光农业、休闲农业", "发展具备旅游功能的新型农业业态", []⟩
theorem rule_fcdadaa00a97_19 (x : Record) :
    review check_fcdadaa00a97_19 x = .missing ↔ gap check_fcdadaa00a97_19 x :=
  missing_iff check_fcdadaa00a97_19 x
example : tests check_fcdadaa00a97_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潮州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21039c7b17ebb
原文节选
第十四条（节选）　市、县（区）人民政府应当加强文化遗产保护与管理专业人才的培养、引进与国际交流，鼓励与高等院校、科研机构合作，提升保护管理的科学化与国际化水平。
并列三项任务
-/
def check_c36883064121_14 : Rule := ⟨"市、县（区）人民政府", "加强文化遗产保护与管理专业人才的培养、引进与国际交流", "鼓励与高等院校、科研机构合作", ["提升保护管理的科学化与国际化水平"]⟩
theorem rule_c36883064121_14 (x : Record) :
    review check_c36883064121_14 x = .missing ↔ gap check_c36883064121_14 x :=
  missing_iff check_c36883064121_14 x
example : tests check_c36883064121_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潮州市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9bec538c8
原文节选
第二十条（节选）　市、县（区）人民政府应当制定古茶树开发利用扶持措施，推动产业融合发展。
并列两项任务
-/
def check_c1244ccf90f3_20 : Rule := ⟨"市、县（区）人民政府", "制定古茶树开发利用扶持措施", "推动产业融合发展", []⟩
theorem rule_c1244ccf90f3_20 (x : Record) :
    review check_c1244ccf90f3_20 x = .missing ↔ gap check_c1244ccf90f3_20 x :=
  missing_iff check_c1244ccf90f3_20 x
example : tests check_c1244ccf90f3_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潮州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74
原文节选
第八条（节选）　市、县（区）人民政府应当加强市容和环境卫生法律、法规和科学知识的宣传教育，组织开展爱国卫生专项活动，倡导简约适度、绿色低碳、文明健康的生活方式，提高公民维护市容和环境卫生意识，促进公民养成良好的卫生习惯。
并列五项任务
-/
def check_33d3ab6c70fc_8 : Rule := ⟨"市、县（区）人民政府", "加强市容和环境卫生法律、法规和科学知识的宣传教育", "组织开展爱国卫生专项活动", ["倡导简约适度、绿色低碳、文明健康的生活方式", "提高公民维护市容和环境卫生意识", "促进公民养成良好的卫生习惯"]⟩
theorem rule_33d3ab6c70fc_8 (x : Record) :
    review check_33d3ab6c70fc_8 x = .missing ↔ gap check_33d3ab6c70fc_8 x :=
  missing_iff check_33d3ab6c70fc_8 x
example : tests check_33d3ab6c70fc_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潮州市工艺美术保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957ed8c03676
原文节选
第八条（节选）　县（区）人民政府应当制定产业发展规划，制定扶持措施，促进工艺美术产业化发展。
并列三项任务
-/
def check_bf899bf67042_8 : Rule := ⟨"县（区）人民政府", "制定产业发展规划", "制定扶持措施", ["促进工艺美术产业化发展"]⟩
theorem rule_bf899bf67042_8 (x : Record) :
    review check_bf899bf67042_8 x = .missing ↔ gap check_bf899bf67042_8 x :=
  missing_iff check_bf899bf67042_8 x
example : tests check_bf899bf67042_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潮州市工艺美术保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957ed8c03676
原文节选
第十八条（节选）　市、县（区）人民政府应当加强创业创新信息资源整合，建立创业政策、市场信息集中发布平台。
并列两项任务
-/
def check_bf899bf67042_18 : Rule := ⟨"市、县（区）人民政府", "加强创业创新信息资源整合", "建立创业政策、市场信息集中发布平台", []⟩
theorem rule_bf899bf67042_18 (x : Record) :
    review check_bf899bf67042_18 x = .missing ↔ gap check_bf899bf67042_18 x :=
  missing_iff check_bf899bf67042_18 x
example : tests check_bf899bf67042_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潮州市工艺美术保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957ed8c03676
原文节选
第二十三条（节选）　市、县（区）人民政府应当鼓励和支持工艺美术的传承保护和开发创新，鼓励在保持传统工艺和技艺的基础上，推动传统手工技艺与现代科技、工艺装备、创意设计的有机融合，推动工艺美术走进现代生活。
并列四项任务
-/
def check_bf899bf67042_23 : Rule := ⟨"市、县（区）人民政府", "鼓励和支持工艺美术的传承保护和开发创新", "鼓励在保持传统工艺和技艺的基础上", ["推动传统手工技艺与现代科技、工艺装备、创意设计的有机融合", "推动工艺美术走进现代生活"]⟩
theorem rule_bf899bf67042_23 (x : Record) :
    review check_bf899bf67042_23 x = .missing ↔ gap check_bf899bf67042_23 x :=
  missing_iff check_bf899bf67042_23 x
example : tests check_bf899bf67042_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潮州市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde4a8dbb6618
原文节选
第四条（节选）　市、县（区）志愿服务统筹协调机构应当建立志愿服务工作协调机制，加强对志愿服务的统筹规划、协调指导、督促检查和经验推广。
并列两项任务
-/
def check_5a4520f509c9_4 : Rule := ⟨"市、县（区）志愿服务统筹协调机构", "建立志愿服务工作协调机制", "加强对志愿服务的统筹规划、协调指导、督促检查和经验推广", []⟩
theorem rule_5a4520f509c9_4 (x : Record) :
    review check_5a4520f509c9_4 x = .missing ↔ gap check_5a4520f509c9_4 x :=
  missing_iff check_5a4520f509c9_4 x
example : tests check_5a4520f509c9_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潮州市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde4a8dbb6618
原文节选
第二十条（节选）　市、县（区）人民政府及其有关主管部门应当鼓励和支持志愿服务组织和提供志愿服务的其他组织培育、打造、宣传、推广志愿服务项目品牌，推动志愿服务活动规范化、专业化、常态化。
并列两项任务
-/
def check_5a4520f509c9_20 : Rule := ⟨"市、县（区）人民政府及其有关主管部门", "鼓励和支持志愿服务组织和提供志愿服务的其他组织培育、打造、宣传、推广志愿服务项目品牌", "推动志愿服务活动规范化、专业化、常态化", []⟩
theorem rule_5a4520f509c9_20 (x : Record) :
    review check_5a4520f509c9_20 x = .missing ↔ gap check_5a4520f509c9_20 x :=
  missing_iff check_5a4520f509c9_20 x
example : tests check_5a4520f509c9_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潮州市文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed
原文节选
第七条（节选）　市、县（区）人民政府应当制定人才建设政策措施，建立健全文化旅游人才培养、引进、奖励、稳岗、使用的工作机制，建设高素质文化旅游人才队伍。
并列三项任务
-/
def check_2b4f352f131a_7 : Rule := ⟨"市、县（区）人民政府", "制定人才建设政策措施", "建立健全文化旅游人才培养、引进、奖励、稳岗、使用的工作机制", ["建设高素质文化旅游人才队伍"]⟩
theorem rule_2b4f352f131a_7 (x : Record) :
    review check_2b4f352f131a_7 x = .missing ↔ gap check_2b4f352f131a_7 x :=
  missing_iff check_2b4f352f131a_7 x
example : tests check_2b4f352f131a_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潮州市文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed
原文节选
第九条（节选）　市、县（区）人民政府应当组织制定文化旅游宣传推广计划，加强文化旅游的宣传推介工作。
并列两项任务
-/
def check_2b4f352f131a_9 : Rule := ⟨"市、县（区）人民政府", "组织制定文化旅游宣传推广计划", "加强文化旅游的宣传推介工作", []⟩
theorem rule_2b4f352f131a_9 (x : Record) :
    review check_2b4f352f131a_9 x = .missing ↔ gap check_2b4f352f131a_9 x :=
  missing_iff check_2b4f352f131a_9 x
example : tests check_2b4f352f131a_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潮州市文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed
原文节选
第十八条（节选）　市、县（区）人民政府应当制定旅行社发展扶持政策，建立和完善促进旅行社高质量发展的激励机制，鼓励和支持旅行社创新经营模式和旅游产品，开展地接业务拓展客源，实行线上线下融合发展。
并列五项任务
-/
def check_2b4f352f131a_18 : Rule := ⟨"市、县（区）人民政府", "制定旅行社发展扶持政策", "建立和完善促进旅行社高质量发展的激励机制", ["鼓励和支持旅行社创新经营模式和旅游产品", "开展地接业务拓展客源", "实行线上线下融合发展"]⟩
theorem rule_2b4f352f131a_18 (x : Record) :
    review check_2b4f352f131a_18 x = .missing ↔ gap check_2b4f352f131a_18 x :=
  missing_iff check_2b4f352f131a_18 x
example : tests check_2b4f352f131a_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潮州市文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed
原文节选
第二十六条（节选）　市、县（区）人民政府应当培育休闲消费文化旅游品牌，规范引导早市、夜市、夜游、夜购、夜演等消费业态发展。
并列两项任务
-/
def check_2b4f352f131a_26 : Rule := ⟨"市、县（区）人民政府", "培育休闲消费文化旅游品牌", "规范引导早市、夜市、夜游、夜购、夜演等消费业态发展", []⟩
theorem rule_2b4f352f131a_26 (x : Record) :
    review check_2b4f352f131a_26 x = .missing ↔ gap check_2b4f352f131a_26 x :=
  missing_iff check_2b4f352f131a_26 x
example : tests check_2b4f352f131a_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潮州市文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed
原文节选
第三十九条（节选）　县（区）人民政府应当定期组织市场监督管理和其他有关部门及镇人民政府（街道办事处）对本行政区域内食品小作坊和食品摊贩的生产经营活动开展综合治理，依法查处违法生产经营行为。
并列两项任务
-/
def check_2b4f352f131a_39 : Rule := ⟨"县（区）人民政府", "定期组织市场监督管理和其他有关部门及镇人民政府（街道办事处）对本行政区域内食品小作坊和食品摊贩的生产经营活动开展综合治理", "依法查处违法生产经营行为", []⟩
theorem rule_2b4f352f131a_39 (x : Record) :
    review check_2b4f352f131a_39 x = .missing ↔ gap check_2b4f352f131a_39 x :=
  missing_iff check_2b4f352f131a_39 x
example : tests check_2b4f352f131a_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潮州市文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed
原文节选
第四十三条（节选）　市、县（区）文化和旅游主管部门应当建立健全旅游标准化工作管理制度，推动旅游业国家标准、行业标准、地方标准、团体标准和企业标准的贯彻实施。
并列两项任务
-/
def check_2b4f352f131a_43 : Rule := ⟨"市、县（区）文化和旅游主管部门", "建立健全旅游标准化工作管理制度", "推动旅游业国家标准、行业标准、地方标准、团体标准和企业标准的贯彻实施", []⟩
theorem rule_2b4f352f131a_43 (x : Record) :
    review check_2b4f352f131a_43 x = .missing ↔ gap check_2b4f352f131a_43 x :=
  missing_iff check_2b4f352f131a_43 x
example : tests check_2b4f352f131a_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潮州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018556536beb2d7b
原文节选
第八条（节选）　工会、共青团、妇联、残联等人民团体应当发挥各自职能作用，组织开展具有群体特色的文明行为促进活动。
并列两项任务
-/
def check_16a035487d98_8 : Rule := ⟨"工会、共青团、妇联、残联等人民团体", "发挥各自职能作用", "组织开展具有群体特色的文明行为促进活动", []⟩
theorem rule_16a035487d98_8 (x : Record) :
    review check_16a035487d98_8 x = .missing ↔ gap check_16a035487d98_8 x :=
  missing_iff check_16a035487d98_8 x
example : tests check_16a035487d98_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潮州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018556536beb2d7b
原文节选
第三十二条（节选）　大型活动的主办、承办单位应当制定文明保障方案，完善相应保障措施，加强对参加人员的文明宣传和教育。
并列三项任务
-/
def check_16a035487d98_32 : Rule := ⟨"大型活动的主办、承办单位", "制定文明保障方案", "完善相应保障措施", ["加强对参加人员的文明宣传和教育"]⟩
theorem rule_16a035487d98_32 (x : Record) :
    review check_16a035487d98_32 x = .missing ↔ gap check_16a035487d98_32 x :=
  missing_iff check_16a035487d98_32 x
example : tests check_16a035487d98_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潮州市潮州菜传承与产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f95b17e60695
原文节选
第十二条（节选）　市、县（区）人民政府农业农村、工业和信息化、商务等主管部门应当培育特色潮州菜产业，鼓励潮州菜原辅材料种养企业、生产加工企业和餐饮企业发展生产加工、餐饮商超、连锁配送相互配套、相互支撑的产业模式。
并列两项任务
-/
def check_1958b54b07d0_12 : Rule := ⟨"市、县（区）人民政府农业农村、工业和信息化、商务等主管部门", "培育特色潮州菜产业", "鼓励潮州菜原辅材料种养企业、生产加工企业和餐饮企业发展生产加工、餐饮商超、连锁配送相互配套、相互支撑的产业模式", []⟩
theorem rule_1958b54b07d0_12 (x : Record) :
    review check_1958b54b07d0_12 x = .missing ↔ gap check_1958b54b07d0_12 x :=
  missing_iff check_1958b54b07d0_12 x
example : tests check_1958b54b07d0_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潮州市潮州菜传承与产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f95b17e60695
原文节选
第十四条（节选）　市、县（区）人民政府文化和旅游、商务等主管部门应当培育以历史文化名城、名镇、名村、历史文化街区与潮州美食、潮州小吃、特色菜品相结合的美食文化旅游精品路线，发布覆盖全市的潮州美食地图，推动美食品鉴、技艺学习、观光体验与历史文化、文化创意、自然生态、滨海休闲等文化旅游项目融合发展。
并列三项任务
-/
def check_1958b54b07d0_14 : Rule := ⟨"市、县（区）人民政府文化和旅游、商务等主管部门", "培育以历史文化名城、名镇、名村、历史文化街区与潮州美食、潮州小吃、特色菜品相结合的美食文化旅游精品路线", "发布覆盖全市的潮州美食地图", ["推动美食品鉴、技艺学习、观光体验与历史文化、文化创意、自然生态、滨海休闲等文化旅游项目融合发展"]⟩
theorem rule_1958b54b07d0_14 (x : Record) :
    review check_1958b54b07d0_14 x = .missing ↔ gap check_1958b54b07d0_14 x :=
  missing_iff check_1958b54b07d0_14 x
example : tests check_1958b54b07d0_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潮州市潮州菜传承与产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f95b17e60695
原文节选
第十七条（节选）　市、县（区）人民政府有关部门、行业协会应当加强技术指导、监督管理，促进潮州小吃制作、经营单位和从业者依法经营、诚信经营。
并列两项任务
-/
def check_1958b54b07d0_17 : Rule := ⟨"市、县（区）人民政府有关部门、行业协会", "加强技术指导、监督管理", "促进潮州小吃制作、经营单位和从业者依法经营、诚信经营", []⟩
theorem rule_1958b54b07d0_17 (x : Record) :
    review check_1958b54b07d0_17 x = .missing ↔ gap check_1958b54b07d0_17 x :=
  missing_iff check_1958b54b07d0_17 x
example : tests check_1958b54b07d0_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潮州市潮州菜传承与产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f95b17e60695
原文节选
第十八条（节选）　市、县（区）人民政府市场监督管理、农业农村主管部门应当指导和支持潮州菜餐饮企业、潮州小吃制作、经营单位和从业者申请、登记、注册地理标志和申请使用地理标志专用标志，保护商业秘密和创新成果，加强品牌创造、运用和保护。
并列三项任务
-/
def check_1958b54b07d0_18 : Rule := ⟨"市、县（区）人民政府市场监督管理、农业农村主管部门", "指导和支持潮州菜餐饮企业、潮州小吃制作、经营单位和从业者申请、登记、注册地理标志和申请使用地理标志专用标志", "保护商业秘密和创新成果", ["加强品牌创造、运用和保护"]⟩
theorem rule_1958b54b07d0_18 (x : Record) :
    review check_1958b54b07d0_18 x = .missing ↔ gap check_1958b54b07d0_18 x :=
  missing_iff check_1958b54b07d0_18 x
example : tests check_1958b54b07d0_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潮州市生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cf511473b45
原文节选
第十六条（节选）　市、县（区）人民政府及相关部门应当构建野生动物生态廊道，实施沿海岸带、沿韩江、沿黄冈河等生态保护和修复工程，保障野生动物栖息地的连通性。
并列三项任务
-/
def check_6de722df97af_16 : Rule := ⟨"市、县（区）人民政府及相关部门", "构建野生动物生态廊道", "实施沿海岸带、沿韩江、沿黄冈河等生态保护和修复工程", ["保障野生动物栖息地的连通性"]⟩
theorem rule_6de722df97af_16 (x : Record) :
    review check_6de722df97af_16 x = .missing ↔ gap check_6de722df97af_16 x :=
  missing_iff check_6de722df97af_16 x
example : tests check_6de722df97af_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潮州市生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cf511473b45
原文节选
第十八条（节选）　市、县（区）人民政府应当采取污染防治和生态环境保护等有效措施，保护韩江流域、黄冈河流域、柘林湾等滨海湿地、海岛和凤凰山、桑浦山等区域的珍稀野生物种、特有野生物种的生态环境等具有典型性、代表性的生态系统。
并列两项任务
-/
def check_6de722df97af_18 : Rule := ⟨"市、县（区）人民政府", "采取污染防治和生态环境保护等有效措施", "保护韩江流域、黄冈河流域、柘林湾等滨海湿地、海岛和凤凰山、桑浦山等区域的珍稀野生物种、特有野生物种的生态环境等具有典型性、代表性的生态系统", []⟩
theorem rule_6de722df97af_18 (x : Record) :
    review check_6de722df97af_18 x = .missing ↔ gap check_6de722df97af_18 x :=
  missing_iff check_6de722df97af_18 x
example : tests check_6de722df97af_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潮州市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173effc20673ddc
原文节选
第六条（节选）　电力企业应当开展电力设施保护、安全用电等方面的宣传工作，鼓励和支持应用智能电表，推进水、气、电表的统一抄收和管理。
并列三项任务
-/
def check_741c424fed92_6 : Rule := ⟨"电力企业", "开展电力设施保护、安全用电等方面的宣传工作", "鼓励和支持应用智能电表", ["推进水、气、电表的统一抄收和管理"]⟩
theorem rule_741c424fed92_6 (x : Record) :
    review check_741c424fed92_6 x = .missing ↔ gap check_741c424fed92_6 x :=
  missing_iff check_741c424fed92_6 x
example : tests check_741c424fed92_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潮州市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017979e0bd823b02
原文节选
第二十一条（节选）　市、县（区）文化、工业和信息化、市场监督管理等主管部门应当鼓励和支持潮州刺绣、婚纱礼服等传统工艺美术生产企业、研究机构和从业人员参与畲族刺绣、民族服饰等传统工艺美术的创作和推广工作，培育优秀畲族传统文化产业。
并列两项任务
-/
def check_87f4c2b0d161_21 : Rule := ⟨"市、县（区）文化、工业和信息化、市场监督管理等主管部门", "鼓励和支持潮州刺绣、婚纱礼服等传统工艺美术生产企业、研究机构和从业人员参与畲族刺绣、民族服饰等传统工艺美术的创作和推广工作", "培育优秀畲族传统文化产业", []⟩
theorem rule_87f4c2b0d161_21 (x : Record) :
    review check_87f4c2b0d161_21 x = .missing ↔ gap check_87f4c2b0d161_21 x :=
  missing_iff check_87f4c2b0d161_21 x
example : tests check_87f4c2b0d161_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潮州市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017979e0bd823b02
原文节选
第二十二条（节选）　市、县（区）文化主管部门应当鼓励和支持畲族服饰的创新、传承和推广工作，促进优秀畲族传统文化的保护和传承。
并列两项任务
-/
def check_87f4c2b0d161_22 : Rule := ⟨"市、县（区）文化主管部门", "鼓励和支持畲族服饰的创新、传承和推广工作", "促进优秀畲族传统文化的保护和传承", []⟩
theorem rule_87f4c2b0d161_22 (x : Record) :
    review check_87f4c2b0d161_22 x = .missing ↔ gap check_87f4c2b0d161_22 x :=
  missing_iff check_87f4c2b0d161_22 x
example : tests check_87f4c2b0d161_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《潮州市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e958986fe36b8
原文节选
第三十二条（节选）　市、县（区）人民政府应当加强红色文化资源整合，研究、挖掘和展示红色文化资源的文化价值。
并列两项任务
-/
def check_c27a8ab3f674_32 : Rule := ⟨"市、县（区）人民政府", "加强红色文化资源整合", "研究、挖掘和展示红色文化资源的文化价值", []⟩
theorem rule_c27a8ab3f674_32 (x : Record) :
    review check_c27a8ab3f674_32 x = .missing ↔ gap check_c27a8ab3f674_32 x :=
  missing_iff check_c27a8ab3f674_32 x
example : tests check_c27a8ab3f674_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
