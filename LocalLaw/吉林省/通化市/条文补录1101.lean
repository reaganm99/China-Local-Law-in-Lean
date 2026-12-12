import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《通化市人参产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c8b2f6d94391
原文节选
第三条（节选）　市、县两级人民政府应当建立人参高质量发展工作机制，研究、协调解决人参产业高质量发展的重大事项。
并列两项任务
-/
def check_85df2b7f3237_3 : Rule := ⟨"市、县两级人民政府", "建立人参高质量发展工作机制", "研究、协调解决人参产业高质量发展的重大事项", []⟩
theorem rule_85df2b7f3237_3 (x : Record) :
    review check_85df2b7f3237_3 x = .missing ↔ gap check_85df2b7f3237_3 x :=
  missing_iff check_85df2b7f3237_3 x
example : tests check_85df2b7f3237_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《通化市人参产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c8b2f6d94391
原文节选
第十八条（节选）　市、县两级人民政府及其相关部门应当培育具有地域优势和特色的人参类地理标志品牌，鼓励和支持人参生产经营者加强企业品牌建设。
并列两项任务
-/
def check_85df2b7f3237_18 : Rule := ⟨"市、县两级人民政府及其相关部门", "培育具有地域优势和特色的人参类地理标志品牌", "鼓励和支持人参生产经营者加强企业品牌建设", []⟩
theorem rule_85df2b7f3237_18 (x : Record) :
    review check_85df2b7f3237_18 x = .missing ↔ gap check_85df2b7f3237_18 x :=
  missing_iff check_85df2b7f3237_18 x
example : tests check_85df2b7f3237_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《通化市人参产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c8b2f6d94391
原文节选
第二十五条（节选）　市、县两级人民政府及其相关部门应当组织开展人参美食、人参技艺大师等评选活动，鼓励通化人参非物质文化遗产传承人开展授徒、传艺、交流等传承传播活动。
并列两项任务
-/
def check_85df2b7f3237_25 : Rule := ⟨"市、县两级人民政府及其相关部门", "组织开展人参美食、人参技艺大师等评选活动", "鼓励通化人参非物质文化遗产传承人开展授徒、传艺、交流等传承传播活动", []⟩
theorem rule_85df2b7f3237_25 (x : Record) :
    review check_85df2b7f3237_25 x = .missing ↔ gap check_85df2b7f3237_25 x :=
  missing_iff check_85df2b7f3237_25 x
example : tests check_85df2b7f3237_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《通化市人参产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c8b2f6d94391
原文节选
第三十七条（节选）　市、县两级人民政府应当建立健全市场诚信制度体系，督促和指导人参产品生产经营者建立健全质量安全管理制度。
并列两项任务
-/
def check_85df2b7f3237_37 : Rule := ⟨"市、县两级人民政府", "建立健全市场诚信制度体系", "督促和指导人参产品生产经营者建立健全质量安全管理制度", []⟩
theorem rule_85df2b7f3237_37 (x : Record) :
    review check_85df2b7f3237_37 x = .missing ↔ gap check_85df2b7f3237_37 x :=
  missing_iff check_85df2b7f3237_37 x
example : tests check_85df2b7f3237_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《通化市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170853db55110ef
原文节选
第四十条（节选）　市、县（市、区）人民政府应当支持知识产权交易市场建设，建立健全知识产权鉴定、评议和质押融资风险补偿扶持等机制，促进知识产权交易。
并列三项任务
-/
def check_34d62b761880_40 : Rule := ⟨"市、县（市、区）人民政府", "支持知识产权交易市场建设", "建立健全知识产权鉴定、评议和质押融资风险补偿扶持等机制", ["促进知识产权交易"]⟩
theorem rule_34d62b761880_40 (x : Record) :
    review check_34d62b761880_40 x = .missing ↔ gap check_34d62b761880_40 x :=
  missing_iff check_34d62b761880_40 x
example : tests check_34d62b761880_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《通化市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170853db55110ef
原文节选
第四十三条（节选）　市、县（市、区）人民政府应当建立人才失信惩戒机制，促进人才守法诚信。
并列两项任务
-/
def check_34d62b761880_43 : Rule := ⟨"市、县（市、区）人民政府", "建立人才失信惩戒机制", "促进人才守法诚信", []⟩
theorem rule_34d62b761880_43 (x : Record) :
    review check_34d62b761880_43 x = .missing ↔ gap check_34d62b761880_43 x :=
  missing_iff check_34d62b761880_43 x
example : tests check_34d62b761880_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第八条（节选）　市、县两级人民政府物业主管部门应当加强物业服务行业信用体系建设，建立物业服务企业信用档案，并实施动态管理。
并列三项任务
-/
def check_60b93c32470a_8 : Rule := ⟨"市、县两级人民政府物业主管部门", "加强物业服务行业信用体系建设", "建立物业服务企业信用档案", ["并实施动态管理"]⟩
theorem rule_60b93c32470a_8 (x : Record) :
    review check_60b93c32470a_8 x = .missing ↔ gap check_60b93c32470a_8 x :=
  missing_iff check_60b93c32470a_8 x
example : tests check_60b93c32470a_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第十四条（节选）　市、县两级人民政府应当统筹推进住宅小区建设电动车集中停放和充电场所，设置符合用电安全要求的充电设施，采取防火隔离措施。
并列三项任务
-/
def check_60b93c32470a_14 : Rule := ⟨"市、县两级人民政府", "统筹推进住宅小区建设电动车集中停放和充电场所", "设置符合用电安全要求的充电设施", ["采取防火隔离措施"]⟩
theorem rule_60b93c32470a_14 (x : Record) :
    review check_60b93c32470a_14 x = .missing ↔ gap check_60b93c32470a_14 x :=
  missing_iff check_60b93c32470a_14 x
example : tests check_60b93c32470a_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《通化市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0477d61b6cfd
原文节选
第三条（节选）　市、县两级人民政府应当加强养犬管理工作的领导，建立养犬管理工作部门联动机制，组织指导养犬管理工作，协调解决养犬管理工作中的重大问题，健全联合执法、动态监督等制度。
并列五项任务
-/
def check_d1a1f976935f_3 : Rule := ⟨"市、县两级人民政府", "加强养犬管理工作的领导", "建立养犬管理工作部门联动机制", ["组织指导养犬管理工作", "协调解决养犬管理工作中的重大问题", "健全联合执法、动态监督等制度"]⟩
theorem rule_d1a1f976935f_3 (x : Record) :
    review check_d1a1f976935f_3 x = .missing ↔ gap check_d1a1f976935f_3 x :=
  missing_iff check_d1a1f976935f_3 x
example : tests check_d1a1f976935f_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文节选
第八条（节选）　市、县、区人民政府应当组织开展水源保护宣传，普及有关水源保护的法律法规和科学知识。
并列两项任务
-/
def check_b376b9c9558a_8 : Rule := ⟨"市、县、区人民政府", "组织开展水源保护宣传", "普及有关水源保护的法律法规和科学知识", []⟩
theorem rule_b376b9c9558a_8 (x : Record) :
    review check_b376b9c9558a_8 x = .missing ↔ gap check_b376b9c9558a_8 x :=
  missing_iff check_b376b9c9558a_8 x
example : tests check_b376b9c9558a_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《通化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674
原文节选
第四条（节选）　市、县两级人民政府应当加强对城市市容和环境卫生管理工作的领导，加强城市市容和环境卫生基础设施建设，提高城市市容和环境卫生公共服务能力。
并列三项任务
-/
def check_9af5cc345bba_4 : Rule := ⟨"市、县两级人民政府", "加强对城市市容和环境卫生管理工作的领导", "加强城市市容和环境卫生基础设施建设", ["提高城市市容和环境卫生公共服务能力"]⟩
theorem rule_9af5cc345bba_4 (x : Record) :
    review check_9af5cc345bba_4 x = .missing ↔ gap check_9af5cc345bba_4 x :=
  missing_iff check_9af5cc345bba_4 x
example : tests check_9af5cc345bba_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《通化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674
原文节选
第六条（节选）　市、县两级人民政府应当建立城市市容和环境卫生管理工作协调机制，组织指导、协调解决城市市容和环境卫生管理工作中的重大问题，健全联合执法、动态监督等制度。
并列三项任务
-/
def check_9af5cc345bba_6 : Rule := ⟨"市、县两级人民政府", "建立城市市容和环境卫生管理工作协调机制", "组织指导、协调解决城市市容和环境卫生管理工作中的重大问题", ["健全联合执法、动态监督等制度"]⟩
theorem rule_9af5cc345bba_6 (x : Record) :
    review check_9af5cc345bba_6 x = .missing ↔ gap check_9af5cc345bba_6 x :=
  missing_iff check_9af5cc345bba_6 x
example : tests check_9af5cc345bba_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《通化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674
原文节选
第七条（节选）　市、县两级人民政府应当建立信息共享机制，开展城市管理智能化、信息化平台建设，鼓励、引导开展城市市容和环境卫生领域的科技创新，支持引进、推广和应用先进技术。
并列四项任务
-/
def check_9af5cc345bba_7 : Rule := ⟨"市、县两级人民政府", "建立信息共享机制", "开展城市管理智能化、信息化平台建设", ["鼓励、引导开展城市市容和环境卫生领域的科技创新", "支持引进、推广和应用先进技术"]⟩
theorem rule_9af5cc345bba_7 (x : Record) :
    review check_9af5cc345bba_7 x = .missing ↔ gap check_9af5cc345bba_7 x :=
  missing_iff check_9af5cc345bba_7 x
example : tests check_9af5cc345bba_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《通化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674
原文节选
第三十条（节选）　市、县两级人民政府应当加强对清除冰雪工作的组织领导，建立社会动员机制，鼓励全民参与清除冰雪。
并列三项任务
-/
def check_9af5cc345bba_30 : Rule := ⟨"市、县两级人民政府", "加强对清除冰雪工作的组织领导", "建立社会动员机制", ["鼓励全民参与清除冰雪"]⟩
theorem rule_9af5cc345bba_30 (x : Record) :
    review check_9af5cc345bba_30 x = .missing ↔ gap check_9af5cc345bba_30 x :=
  missing_iff check_9af5cc345bba_30 x
example : tests check_9af5cc345bba_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《通化市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d0c41aca6aa9
原文节选
第十一条（节选）　市、县两级人民政府应当建立浑江流域水环境污染公共监测预警机制，组织制定预警方案，编制饮用水安全突发环境事件应急预案，做好突发水污染事故的应急准备、应急处置和事后恢复等工作。
并列四项任务
-/
def check_8f5c0d76b74b_11 : Rule := ⟨"市、县两级人民政府", "建立浑江流域水环境污染公共监测预警机制", "组织制定预警方案", ["编制饮用水安全突发环境事件应急预案", "做好突发水污染事故的应急准备、应急处置和事后恢复等工作"]⟩
theorem rule_8f5c0d76b74b_11 (x : Record) :
    review check_8f5c0d76b74b_11 x = .missing ↔ gap check_8f5c0d76b74b_11 x :=
  missing_iff check_8f5c0d76b74b_11 x
example : tests check_8f5c0d76b74b_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《通化市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d0c41aca6aa9
原文节选
第二十六条（节选）　市、县两级人民政府应当组织有关部门制定黑臭水体整治计划和实施方案，建立黑臭水体治理长效机制。
并列两项任务
-/
def check_8f5c0d76b74b_26 : Rule := ⟨"市、县两级人民政府", "组织有关部门制定黑臭水体整治计划和实施方案", "建立黑臭水体治理长效机制", []⟩
theorem rule_8f5c0d76b74b_26 (x : Record) :
    review check_8f5c0d76b74b_26 x = .missing ↔ gap check_8f5c0d76b74b_26 x :=
  missing_iff check_8f5c0d76b74b_26 x
example : tests check_8f5c0d76b74b_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《通化市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00
原文节选
第十二条（节选）　市、县两级人民政府应当加强社区数据安全管理和保障，加强对小区物业服务人数据管理使用情况的监管，依法保护居民个人信息和隐私。
并列三项任务
-/
def check_4c18786bd49a_12 : Rule := ⟨"市、县两级人民政府", "加强社区数据安全管理和保障", "加强对小区物业服务人数据管理使用情况的监管", ["依法保护居民个人信息和隐私"]⟩
theorem rule_4c18786bd49a_12 (x : Record) :
    review check_4c18786bd49a_12 x = .missing ↔ gap check_4c18786bd49a_12 x :=
  missing_iff check_4c18786bd49a_12 x
example : tests check_4c18786bd49a_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《通化市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00
原文节选
第二十一条（节选）　社区居民委员会应当建立健全居务公开和民主监督制度，完善社区事务公示制度，公开办事制度和程序，保障居民的知情权、参与权、选择权、监督权。
并列四项任务
-/
def check_4c18786bd49a_21 : Rule := ⟨"社区居民委员会", "建立健全居务公开和民主监督制度", "完善社区事务公示制度", ["公开办事制度和程序", "保障居民的知情权、参与权、选择权、监督权"]⟩
theorem rule_4c18786bd49a_21 (x : Record) :
    review check_4c18786bd49a_21 x = .missing ↔ gap check_4c18786bd49a_21 x :=
  missing_iff check_4c18786bd49a_21 x
example : tests check_4c18786bd49a_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《通化市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00
原文节选
第二十五条（节选）　市、县两级人民政府应当推动管理服务资源和力量进入社区，促进做好社区安全稳定和风险隐患的分级排查、呼叫响应、协同整治。
并列两项任务
-/
def check_4c18786bd49a_25 : Rule := ⟨"市、县两级人民政府", "推动管理服务资源和力量进入社区", "促进做好社区安全稳定和风险隐患的分级排查、呼叫响应、协同整治", []⟩
theorem rule_4c18786bd49a_25 (x : Record) :
    review check_4c18786bd49a_25 x = .missing ↔ gap check_4c18786bd49a_25 x :=
  missing_iff check_4c18786bd49a_25 x
example : tests check_4c18786bd49a_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《通化市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00
原文节选
第三十条（节选）　县（市、区）人民政府应当支持开展基本公共服务清单以外的养老、托幼、家政、休闲、文体、培训、再生资源回收等社区服务，鼓励发展社区电商等商业服务。
并列两项任务
-/
def check_4c18786bd49a_30 : Rule := ⟨"县（市、区）人民政府", "支持开展基本公共服务清单以外的养老、托幼、家政、休闲、文体、培训、再生资源回收等社区服务", "鼓励发展社区电商等商业服务", []⟩
theorem rule_4c18786bd49a_30 (x : Record) :
    review check_4c18786bd49a_30 x = .missing ↔ gap check_4c18786bd49a_30 x :=
  missing_iff check_4c18786bd49a_30 x
example : tests check_4c18786bd49a_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《通化市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00
原文节选
第三十一条（节选）　县（市、区）人民政府应当加强志愿服务的指导和监督管理，推进社区志愿服务制度化、常态化。
并列两项任务
-/
def check_4c18786bd49a_31 : Rule := ⟨"县（市、区）人民政府", "加强志愿服务的指导和监督管理", "推进社区志愿服务制度化、常态化", []⟩
theorem rule_4c18786bd49a_31 (x : Record) :
    review check_4c18786bd49a_31 x = .missing ↔ gap check_4c18786bd49a_31 x :=
  missing_iff check_4c18786bd49a_31 x
example : tests check_4c18786bd49a_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《通化市红色旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a7ccd7f1b3b
原文节选
第十七条（节选）　市、县两级人民政府文化和旅游主管部门应当引导、支持旅游业经营者丰富红色旅游线路，培育具有全国影响力的红色旅游精品线路。
并列两项任务
-/
def check_910aefe264df_17 : Rule := ⟨"市、县两级人民政府文化和旅游主管部门", "引导、支持旅游业经营者丰富红色旅游线路", "培育具有全国影响力的红色旅游精品线路", []⟩
theorem rule_910aefe264df_17 (x : Record) :
    review check_910aefe264df_17 x = .missing ↔ gap check_910aefe264df_17 x :=
  missing_iff check_910aefe264df_17 x
example : tests check_910aefe264df_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《通化市红色旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a7ccd7f1b3b
原文节选
第十九条（节选）　市、县两级人民政府文化和旅游主管部门应当制定相关政策措施，引导和支持域内外国家机关、企业事业单位、社会组织、公民来通化开展红色研学活动。
并列两项任务
-/
def check_910aefe264df_19 : Rule := ⟨"市、县两级人民政府文化和旅游主管部门", "制定相关政策措施", "引导和支持域内外国家机关、企业事业单位、社会组织、公民来通化开展红色研学活动", []⟩
theorem rule_910aefe264df_19 (x : Record) :
    review check_910aefe264df_19 x = .missing ↔ gap check_910aefe264df_19 x :=
  missing_iff check_910aefe264df_19 x
example : tests check_910aefe264df_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《通化市红色旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a7ccd7f1b3b
原文节选
第二十八条（节选）　市、县两级人民政府交通运输部门应当推进城乡交通一体化，加快通往主要红色旅游景区（点）道路交通建设；
并列两项任务
-/
def check_910aefe264df_28 : Rule := ⟨"市、县两级人民政府交通运输部门", "推进城乡交通一体化", "加快通往主要红色旅游景区（点）道路交通建设", []⟩
theorem rule_910aefe264df_28 (x : Record) :
    review check_910aefe264df_28 x = .missing ↔ gap check_910aefe264df_28 x :=
  missing_iff check_910aefe264df_28 x
example : tests check_910aefe264df_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《通化市红色旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a7ccd7f1b3b
原文节选
第三十条（节选）　市、县两级人民政府应当推进互联网、人工智能、大数据等现代科技手段在红色旅游领域的应用，加强红色旅游信息数据库、公共服务平台等智慧旅游基础设施建设。
并列两项任务
-/
def check_910aefe264df_30 : Rule := ⟨"市、县两级人民政府", "推进互联网、人工智能、大数据等现代科技手段在红色旅游领域的应用", "加强红色旅游信息数据库、公共服务平台等智慧旅游基础设施建设", []⟩
theorem rule_910aefe264df_30 (x : Record) :
    review check_910aefe264df_30 x = .missing ↔ gap check_910aefe264df_30 x :=
  missing_iff check_910aefe264df_30 x
example : tests check_910aefe264df_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《通化市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a78b8f863dc
原文节选
第四条（节选）　市、县两级人民政府应当加强网络虚假信息的治理，建立健全网络虚假信息综合治理体系，协调解决网络虚假信息治理有关重大事项，统筹推进网络虚假信息治理工作。
并列四项任务
-/
def check_c0d975ff62b2_4 : Rule := ⟨"市、县两级人民政府", "加强网络虚假信息的治理", "建立健全网络虚假信息综合治理体系", ["协调解决网络虚假信息治理有关重大事项", "统筹推进网络虚假信息治理工作"]⟩
theorem rule_c0d975ff62b2_4 (x : Record) :
    review check_c0d975ff62b2_4 x = .missing ↔ gap check_c0d975ff62b2_4 x :=
  missing_iff check_c0d975ff62b2_4 x
example : tests check_c0d975ff62b2_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《通化市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a78b8f863dc
原文节选
第六条（节选）　市、县（市、区）、乡镇人民政府及有关部门应当组织开展网络虚假信息治理宣传教育，指导、督促有关方面做好网络虚假信息治理宣传教育工作，推动形成全社会健康文明用网的良好氛围。
并列三项任务
-/
def check_c0d975ff62b2_6 : Rule := ⟨"市、县（市、区）、乡镇人民政府及有关部门", "组织开展网络虚假信息治理宣传教育", "指导、督促有关方面做好网络虚假信息治理宣传教育工作", ["推动形成全社会健康文明用网的良好氛围"]⟩
theorem rule_c0d975ff62b2_6 (x : Record) :
    review check_c0d975ff62b2_6 x = .missing ↔ gap check_c0d975ff62b2_6 x :=
  missing_iff check_c0d975ff62b2_6 x
example : tests check_c0d975ff62b2_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
