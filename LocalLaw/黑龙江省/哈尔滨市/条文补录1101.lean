import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《哈尔滨市东北抗联文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d2257915c1b48
原文节选
第十二条（节选）　市、区县（市）人民政府应当加强东北抗联文化网络宣传的建设和管理，引导公众自觉抵制损害东北抗联文化的言行。
并列两项任务
-/
def check_99afa30fb275_12 : Rule := ⟨"市、区县（市）人民政府", "加强东北抗联文化网络宣传的建设和管理", "引导公众自觉抵制损害东北抗联文化的言行", []⟩
theorem rule_99afa30fb275_12 (x : Record) :
    review check_99afa30fb275_12 x = .missing ↔ gap check_99afa30fb275_12 x :=
  missing_iff check_99afa30fb275_12 x
example : tests check_99afa30fb275_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈尔滨市中央大街步行街区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185850cc14b11d7
原文节选
第二十八条（节选）　道里区人民政府与公安、交通等部门应当建立健全大客流应对机制，加强对步行街区人群聚集相关安全风险的预防、控制和消除等工作；
并列两项任务
-/
def check_e068ee31c40a_28 : Rule := ⟨"道里区人民政府与公安、交通等部门", "建立健全大客流应对机制", "加强对步行街区人群聚集相关安全风险的预防、控制和消除等工作", []⟩
theorem rule_e068ee31c40a_28 (x : Record) :
    review check_e068ee31c40a_28 x = .missing ↔ gap check_e068ee31c40a_28 x :=
  missing_iff check_e068ee31c40a_28 x
example : tests check_e068ee31c40a_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈尔滨市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762662951f4823
原文节选
第六条（节选）　市和区、县（市）人民政府应当加强对人工影响天气工作的领导，协调有关部门解决人工影响天气工作中遇到的实际困难。
并列两项任务
-/
def check_b2d3751c88c0_6 : Rule := ⟨"市和区、县（市）人民政府", "加强对人工影响天气工作的领导", "协调有关部门解决人工影响天气工作中遇到的实际困难", []⟩
theorem rule_b2d3751c88c0_6 (x : Record) :
    review check_b2d3751c88c0_6 x = .missing ↔ gap check_b2d3751c88c0_6 x :=
  missing_iff check_b2d3751c88c0_6 x
example : tests check_b2d3751c88c0_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈尔滨市全民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9d40bc83597
原文节选
第十条（节选）　机关、企事业单位、社会团体及其他组织应当宣传科学健身知识，推广全民体育健身科技成果和健身方法。
并列两项任务
-/
def check_9caed8fef630_10 : Rule := ⟨"机关、企事业单位、社会团体及其他组织", "宣传科学健身知识", "推广全民体育健身科技成果和健身方法", []⟩
theorem rule_9caed8fef630_10 (x : Record) :
    review check_9caed8fef630_10 x = .missing ↔ gap check_9caed8fef630_10 x :=
  missing_iff check_9caed8fef630_10 x
example : tests check_9caed8fef630_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈尔滨市全民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9d40bc83597
原文节选
第十二条（节选）　市、区、县（市）人民政府应当促进城乡体育资源均衡配置，改善农村的全民体育健身环境和条件，加大农村全民体育健身器材的投放力度。
并列三项任务
-/
def check_9caed8fef630_12 : Rule := ⟨"市、区、县（市）人民政府", "促进城乡体育资源均衡配置", "改善农村的全民体育健身环境和条件", ["加大农村全民体育健身器材的投放力度"]⟩
theorem rule_9caed8fef630_12 (x : Record) :
    review check_9caed8fef630_12 x = .missing ↔ gap check_9caed8fef630_12 x :=
  missing_iff check_9caed8fef630_12 x
example : tests check_9caed8fef630_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈尔滨市全民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9d40bc83597
原文节选
第十六条（节选）　体育行政部门应当加强社会体育指导员的培训、管理和服务工作，提高社会体育指导员的综合素质。
并列两项任务
-/
def check_9caed8fef630_16 : Rule := ⟨"体育行政部门", "加强社会体育指导员的培训、管理和服务工作", "提高社会体育指导员的综合素质", []⟩
theorem rule_9caed8fef630_16 (x : Record) :
    review check_9caed8fef630_16 x = .missing ↔ gap check_9caed8fef630_16 x :=
  missing_iff check_9caed8fef630_16 x
example : tests check_9caed8fef630_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文节选
第四条（节选）　市、区、县（市）人民政府应当建立由公安、畜牧兽医、城管行政执法、工商、卫生、财政、价格等部门参加的养犬管理协调工作机制，组织协调本辖区内的养犬管理工作。
并列两项任务
-/
def check_fe3a14d16910_4 : Rule := ⟨"市、区、县（市）人民政府", "建立由公安、畜牧兽医、城管行政执法、工商、卫生、财政、价格等部门参加的养犬管理协调工作机制", "组织协调本辖区内的养犬管理工作", []⟩
theorem rule_fe3a14d16910_4 (x : Record) :
    review check_fe3a14d16910_4 x = .missing ↔ gap check_fe3a14d16910_4 x :=
  missing_iff check_fe3a14d16910_4 x
example : tests check_fe3a14d16910_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈尔滨市农村环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894950beeb2296
原文节选
第二十二条（节选）　市、区县（市）人民政府应当制定扶持政策，鼓励畜禽分散养殖向集中养殖方式转变，鼓励有机肥生产企业、种植合作社、种植大户等对农业种植废弃物进行集中收集、无害化处理和资源化利用，鼓励农户施用农家肥。
并列四项任务
-/
def check_88a5f9195744_22 : Rule := ⟨"市、区县（市）人民政府", "制定扶持政策", "鼓励畜禽分散养殖向集中养殖方式转变", ["鼓励有机肥生产企业、种植合作社、种植大户等对农业种植废弃物进行集中收集、无害化处理和资源化利用", "鼓励农户施用农家肥"]⟩
theorem rule_88a5f9195744_22 (x : Record) :
    review check_88a5f9195744_22 x = .missing ↔ gap check_88a5f9195744_22 x :=
  missing_iff check_88a5f9195744_22 x
example : tests check_88a5f9195744_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文节选
第七十一条（节选）　市容环卫部门、城市管理行政执法部门（以下简称城管执法部门）、镇（乡）人民政府和有关主管部门、管理机构应当加强城乡容貌和环境卫生的监督检查，依法查处违法行为；
并列两项任务
-/
def check_3dc8d3147aba_71 : Rule := ⟨"市容环卫部门、城市管理行政执法部门（以下简称城管执法部门）、镇（乡）人民政府和有关主管部门、管理机构", "加强城乡容貌和环境卫生的监督检查", "依法查处违法行为", []⟩
theorem rule_3dc8d3147aba_71 (x : Record) :
    review check_3dc8d3147aba_71 x = .missing ↔ gap check_3dc8d3147aba_71 x :=
  missing_iff check_3dc8d3147aba_71 x
example : tests check_3dc8d3147aba_71 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈尔滨市城市环卫作业人员安全保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c98715dc5
原文节选
第十条（节选）　环卫部门、环卫作业单位应当制定环卫作业人员安全培训计划，建立安全教育档案，定期组织环卫作业人员安全培训。
并列三项任务
-/
def check_9f4c47e96ee3_10 : Rule := ⟨"环卫部门、环卫作业单位", "制定环卫作业人员安全培训计划", "建立安全教育档案", ["定期组织环卫作业人员安全培训"]⟩
theorem rule_9f4c47e96ee3_10 (x : Record) :
    review check_9f4c47e96ee3_10 x = .missing ↔ gap check_9f4c47e96ee3_10 x :=
  missing_iff check_9f4c47e96ee3_10 x
example : tests check_9f4c47e96ee3_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
原文节选
第八条（节选）　自然人、法人和非法人组织应当支持城市轨道交通发展，保护城市轨道交通设施，维护城市轨道交通安全运营秩序。
并列三项任务
-/
def check_8bb90a4ad258_8 : Rule := ⟨"自然人、法人和非法人组织", "支持城市轨道交通发展", "保护城市轨道交通设施", ["维护城市轨道交通安全运营秩序"]⟩
theorem rule_8bb90a4ad258_8 (x : Record) :
    review check_8bb90a4ad258_8 x = .missing ↔ gap check_8bb90a4ad258_8 x :=
  missing_iff check_8bb90a4ad258_8 x
example : tests check_8bb90a4ad258_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
原文节选
第三十九条（节选）　市住房和城乡建设、交通运输主管部门应当建立城市轨道交通安全管理制度，加强对城市轨道交通建设和运营有关安全事项的检查和指导。
并列两项任务
-/
def check_8bb90a4ad258_39 : Rule := ⟨"市住房和城乡建设、交通运输主管部门", "建立城市轨道交通安全管理制度", "加强对城市轨道交通建设和运营有关安全事项的检查和指导", []⟩
theorem rule_8bb90a4ad258_39 (x : Record) :
    review check_8bb90a4ad258_39 x = .missing ↔ gap check_8bb90a4ad258_39 x :=
  missing_iff check_8bb90a4ad258_39 x
example : tests check_8bb90a4ad258_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文节选
第十七条（节选）　参加城市道路建设工程建管交接的相关部门和单位应当签订交接书，明确交接事项。
并列两项任务
-/
def check_764f5b15458f_17 : Rule := ⟨"参加城市道路建设工程建管交接的相关部门和单位", "签订交接书", "明确交接事项", []⟩
theorem rule_764f5b15458f_17 (x : Record) :
    review check_764f5b15458f_17 x = .missing ↔ gap check_764f5b15458f_17 x :=
  missing_iff check_764f5b15458f_17 x
example : tests check_764f5b15458f_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈尔滨市学校食品安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be000ad663148
原文节选
第八条（节选）　学校应当监督受委托方落实食品安全管理制度，履行食品安全责任。
并列两项任务
-/
def check_1d5d10721ebf_8 : Rule := ⟨"学校", "监督受委托方落实食品安全管理制度", "履行食品安全责任", []⟩
theorem rule_1d5d10721ebf_8 (x : Record) :
    review check_1d5d10721ebf_8 x = .missing ↔ gap check_1d5d10721ebf_8 x :=
  missing_iff check_1d5d10721ebf_8 x
example : tests check_1d5d10721ebf_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈尔滨市学校食品安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be000ad663148
原文节选
第十三条（节选）　学校、配餐单位应当建立学生用餐信息公开制度，公布学生餐食的主要原料来源、供餐食谱等信息。
并列两项任务
-/
def check_1d5d10721ebf_13 : Rule := ⟨"学校、配餐单位", "建立学生用餐信息公开制度", "公布学生餐食的主要原料来源、供餐食谱等信息", []⟩
theorem rule_1d5d10721ebf_13 (x : Record) :
    review check_1d5d10721ebf_13 x = .missing ↔ gap check_1d5d10721ebf_13 x :=
  missing_iff check_1d5d10721ebf_13 x
example : tests check_1d5d10721ebf_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈尔滨市学生身心健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0050d9d64e76
原文节选
第四十二条（节选）　教育行政部门、学校应当采取多种形式加强体育教师和心理健康教育教师的岗位培训，帮助教师提升专业素养、实践技能和科研能力。
并列两项任务
-/
def check_a8eb9c3d8121_42 : Rule := ⟨"教育行政部门、学校", "采取多种形式加强体育教师和心理健康教育教师的岗位培训", "帮助教师提升专业素养、实践技能和科研能力", []⟩
theorem rule_a8eb9c3d8121_42 (x : Record) :
    review check_a8eb9c3d8121_42 x = .missing ↔ gap check_a8eb9c3d8121_42 x :=
  missing_iff check_a8eb9c3d8121_42 x
example : tests check_a8eb9c3d8121_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈尔滨市学生身心健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0050d9d64e76
原文节选
第四十八条（节选）　新闻出版、教育、文化广电和旅游、网信等部门应当定期开展学生健康使用网络的宣传教育，监督网络产品和服务提供者履行预防学生沉迷网络的义务，指导家庭、学校对学生沉迷网络进行预防和干预。
并列三项任务
-/
def check_a8eb9c3d8121_48 : Rule := ⟨"新闻出版、教育、文化广电和旅游、网信等部门", "定期开展学生健康使用网络的宣传教育", "监督网络产品和服务提供者履行预防学生沉迷网络的义务", ["指导家庭、学校对学生沉迷网络进行预防和干预"]⟩
theorem rule_a8eb9c3d8121_48 (x : Record) :
    review check_a8eb9c3d8121_48 x = .missing ↔ gap check_a8eb9c3d8121_48 x :=
  missing_iff check_a8eb9c3d8121_48 x
example : tests check_a8eb9c3d8121_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈尔滨市学生身心健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0050d9d64e76
原文节选
第五十条（节选）　市、区县（市）人民代表大会常务委员会应当确定每年的学生身心健康促进工作监督专题，听取本级人民政府、人民法院、人民检察院关于经费保障、司法保障、师资队伍建设、学生健康监测等工作情况的报告，加强对学生身心健康促进工作的监督。
并列三项任务
-/
def check_a8eb9c3d8121_50 : Rule := ⟨"市、区县（市）人民代表大会常务委员会", "确定每年的学生身心健康促进工作监督专题", "听取本级人民政府、人民法院、人民检察院关于经费保障、司法保障、师资队伍建设、学生健康监测等工作情况的报告", ["加强对学生身心健康促进工作的监督"]⟩
theorem rule_a8eb9c3d8121_50 (x : Record) :
    review check_a8eb9c3d8121_50 x = .missing ↔ gap check_a8eb9c3d8121_50 x :=
  missing_iff check_a8eb9c3d8121_50 x
example : tests check_a8eb9c3d8121_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈尔滨市居家养老服务设施条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf09190d01aa4
原文节选
第四条（节选）　市、区县（市）人民政府应当统筹规划和配置居家养老服务设施，加强对居家养老服务设施相关工作的监督管理，引导、鼓励社会资本参与居家养老服务设施建设和运营。
并列三项任务
-/
def check_4e8c88a4fc02_4 : Rule := ⟨"市、区县（市）人民政府", "统筹规划和配置居家养老服务设施", "加强对居家养老服务设施相关工作的监督管理", ["引导、鼓励社会资本参与居家养老服务设施建设和运营"]⟩
theorem rule_4e8c88a4fc02_4 (x : Record) :
    review check_4e8c88a4fc02_4 x = .missing ↔ gap check_4e8c88a4fc02_4 x :=
  missing_iff check_4e8c88a4fc02_4 x
example : tests check_4e8c88a4fc02_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈尔滨市应用散装水泥和预拌混凝土管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176266df2bc54a1
原文节选
第六条（节选）　市、县（市）建设主管部门应当采取多种形式开展散装水泥和预拌混凝土发展应用的宣传、信息交流、技术培训等活动，推广应用散装水泥和预拌混凝土新技术、新工艺、新设备、新材料。
并列两项任务
-/
def check_09fb2516b39b_6 : Rule := ⟨"市、县（市）建设主管部门", "采取多种形式开展散装水泥和预拌混凝土发展应用的宣传、信息交流、技术培训等活动", "推广应用散装水泥和预拌混凝土新技术、新工艺、新设备、新材料", []⟩
theorem rule_09fb2516b39b_6 (x : Record) :
    review check_09fb2516b39b_6 x = .missing ↔ gap check_09fb2516b39b_6 x :=
  missing_iff check_09fb2516b39b_6 x
example : tests check_09fb2516b39b_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈尔滨市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df9656e0b3041
原文节选
第六条（节选）　市、区县（市）人民政府应当加强房地产经纪管理工作的领导和统筹协调，建立健全有关信息共享机制，组织、督促有关部门依法履行房地产经纪管理职责。
并列三项任务
-/
def check_149080b38a14_6 : Rule := ⟨"市、区县（市）人民政府", "加强房地产经纪管理工作的领导和统筹协调", "建立健全有关信息共享机制", ["组织、督促有关部门依法履行房地产经纪管理职责"]⟩
theorem rule_149080b38a14_6 (x : Record) :
    review check_149080b38a14_6 x = .missing ↔ gap check_149080b38a14_6 x :=
  missing_iff check_149080b38a14_6 x
example : tests check_149080b38a14_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈尔滨市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cbd7c3380b
原文节选
第六条（节选）　市、区县（市）住房和城乡建设主管部门应当加强房屋使用安全知识和相关法律、法规的宣传、教育，提高社会公众的房屋使用安全意识和能力。
并列两项任务
-/
def check_5c720787244a_6 : Rule := ⟨"市、区县（市）住房和城乡建设主管部门", "加强房屋使用安全知识和相关法律、法规的宣传、教育", "提高社会公众的房屋使用安全意识和能力", []⟩
theorem rule_5c720787244a_6 (x : Record) :
    review check_5c720787244a_6 x = .missing ↔ gap check_5c720787244a_6 x :=
  missing_iff check_5c720787244a_6 x
example : tests check_5c720787244a_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈尔滨市松花江新发饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a6cdd625684
原文节选
第二十四条（节选）　市人民政府和道里区、双城区人民政府应当组织编制饮用水安全突发事件应急预案，做好应急物资储备，配备应急处置设施设备。
并列三项任务
-/
def check_56d712278cb2_24 : Rule := ⟨"市人民政府和道里区、双城区人民政府", "组织编制饮用水安全突发事件应急预案", "做好应急物资储备", ["配备应急处置设施设备"]⟩
theorem rule_56d712278cb2_24 (x : Record) :
    review check_56d712278cb2_24 x = .missing ↔ gap check_56d712278cb2_24 x :=
  missing_iff check_56d712278cb2_24 x
example : tests check_56d712278cb2_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈尔滨市松花江沿江旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019366728ee21b50
原文节选
第七条（节选）　市人民政府应当组织沿江区、县人民政府建立健全区域旅游合作机制，加强旅游资源开发、旅游线路设计和市场联合推广等方面的交流合作，推动松花江沿江旅游协同发展。
并列三项任务
-/
def check_f97717d27600_7 : Rule := ⟨"市人民政府", "组织沿江区、县人民政府建立健全区域旅游合作机制", "加强旅游资源开发、旅游线路设计和市场联合推广等方面的交流合作", ["推动松花江沿江旅游协同发展"]⟩
theorem rule_f97717d27600_7 (x : Record) :
    review check_f97717d27600_7 x = .missing ↔ gap check_f97717d27600_7 x :=
  missing_iff check_f97717d27600_7 x
example : tests check_f97717d27600_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈尔滨市松花江沿江旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019366728ee21b50
原文节选
第八条（节选）　市人民政府和沿江区、县人民政府应当培育沿江旅游新业态，推动沿江旅游产业与文化、康养、农业、体育等领域的深度融合，完善吃、住、行、游、购、娱一体的旅游产业链，促进沿江旅游全域全季全业发展。
并列四项任务
-/
def check_f97717d27600_8 : Rule := ⟨"市人民政府和沿江区、县人民政府", "培育沿江旅游新业态", "推动沿江旅游产业与文化、康养、农业、体育等领域的深度融合", ["完善吃、住、行、游、购、娱一体的旅游产业链", "促进沿江旅游全域全季全业发展"]⟩
theorem rule_f97717d27600_8 (x : Record) :
    review check_f97717d27600_8 x = .missing ↔ gap check_f97717d27600_8 x :=
  missing_iff check_f97717d27600_8 x
example : tests check_f97717d27600_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈尔滨市松花江沿江旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019366728ee21b50
原文节选
第三十二条（节选）　市人民政府和沿江区、县人民政府及其有关部门应当推动沿江公共活动空间内漫步道、跑步道、骑行道连续贯通，建设安全舒适、景观协调、畅通便捷的公共慢行系统。
并列两项任务
-/
def check_f97717d27600_32 : Rule := ⟨"市人民政府和沿江区、县人民政府及其有关部门", "推动沿江公共活动空间内漫步道、跑步道、骑行道连续贯通", "建设安全舒适、景观协调、畅通便捷的公共慢行系统", []⟩
theorem rule_f97717d27600_32 (x : Record) :
    review check_f97717d27600_32 x = .missing ↔ gap check_f97717d27600_32 x :=
  missing_iff check_f97717d27600_32 x
example : tests check_f97717d27600_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈尔滨市松花江沿江旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019366728ee21b50
原文节选
第三十九条（节选）　市人民政府和沿江区、县人民政府应当加强文明旅游宣传，发挥志愿者作用，引导游客遵守文明旅游规范，维护旅游秩序，保护旅游资源和生态环境。
并列五项任务
-/
def check_f97717d27600_39 : Rule := ⟨"市人民政府和沿江区、县人民政府", "加强文明旅游宣传", "发挥志愿者作用", ["引导游客遵守文明旅游规范", "维护旅游秩序", "保护旅游资源和生态环境"]⟩
theorem rule_f97717d27600_39 (x : Record) :
    review check_f97717d27600_39 x = .missing ↔ gap check_f97717d27600_39 x :=
  missing_iff check_f97717d27600_39 x
example : tests check_f97717d27600_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈尔滨市校车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f3e306e92803
原文节选
第四条（节选）　市、区县（市）人民政府应当建立健全校车安全管理工作协调机制，建立校车安全管理联席会议制度，统筹研究和解决校车安全管理工作中的重大事项。
并列三项任务
-/
def check_ed2472ebe6fb_4 : Rule := ⟨"市、区县（市）人民政府", "建立健全校车安全管理工作协调机制", "建立校车安全管理联席会议制度", ["统筹研究和解决校车安全管理工作中的重大事项"]⟩
theorem rule_ed2472ebe6fb_4 (x : Record) :
    review check_ed2472ebe6fb_4 x = .missing ↔ gap check_ed2472ebe6fb_4 x :=
  missing_iff check_ed2472ebe6fb_4 x
example : tests check_ed2472ebe6fb_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈尔滨市民营企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c20fa656a1797
原文节选
第三十二条（节选）　市和区县（市）人民政府、人民法院应当建立企业破产联动协调机制，统筹协调破产程序中存在的企业注销、涉税事项处理、资产处置、职工权益保护等问题，提高民营企业破产办理便利化程度。
并列三项任务
-/
def check_afde33c0db01_32 : Rule := ⟨"市和区县（市）人民政府、人民法院", "建立企业破产联动协调机制", "统筹协调破产程序中存在的企业注销、涉税事项处理、资产处置、职工权益保护等问题", ["提高民营企业破产办理便利化程度"]⟩
theorem rule_afde33c0db01_32 (x : Record) :
    review check_afde33c0db01_32 x = .missing ↔ gap check_afde33c0db01_32 x :=
  missing_iff check_afde33c0db01_32 x
example : tests check_afde33c0db01_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈尔滨市水生态监测条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b49bbb158d3
原文节选
第五条（节选）　市和区、县（市）人民政府应当加强水生态监测系统建设，逐步完善水生态评估体系，发挥水生态监测工作在政府决策、经济社会发展和服务社会公众中的作用。
并列三项任务
-/
def check_06f057ae29d9_5 : Rule := ⟨"市和区、县（市）人民政府", "加强水生态监测系统建设", "逐步完善水生态评估体系", ["发挥水生态监测工作在政府决策、经济社会发展和服务社会公众中的作用"]⟩
theorem rule_06f057ae29d9_5 (x : Record) :
    review check_06f057ae29d9_5 x = .missing ↔ gap check_06f057ae29d9_5 x :=
  missing_iff check_06f057ae29d9_5 x
example : tests check_06f057ae29d9_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈尔滨市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f1321a34e4
原文节选
第十五条（节选）　市、区县（市）人民政府应当推广可循环、易回收、可降解的塑料制品及替代产品的应用，引导组织和个人减少使用一次性塑料制品，规范塑料废弃物的回收、利用及处理。
并列三项任务
-/
def check_1f3345a79058_15 : Rule := ⟨"市、区县（市）人民政府", "推广可循环、易回收、可降解的塑料制品及替代产品的应用", "引导组织和个人减少使用一次性塑料制品", ["规范塑料废弃物的回收、利用及处理"]⟩
theorem rule_1f3345a79058_15 (x : Record) :
    review check_1f3345a79058_15 x = .missing ↔ gap check_1f3345a79058_15 x :=
  missing_iff check_1f3345a79058_15 x
example : tests check_1f3345a79058_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈尔滨市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f1321a34e4
原文节选
第十七条（节选）　市、区县（市）人民政府应当制定和实施农村厕所建设改造规划和年度工作计划，明确相关部门职责，推进农村卫生厕所建设和改造。
并列三项任务
-/
def check_1f3345a79058_17 : Rule := ⟨"市、区县（市）人民政府", "制定和实施农村厕所建设改造规划和年度工作计划", "明确相关部门职责", ["推进农村卫生厕所建设和改造"]⟩
theorem rule_1f3345a79058_17 (x : Record) :
    review check_1f3345a79058_17 x = .missing ↔ gap check_1f3345a79058_17 x :=
  missing_iff check_1f3345a79058_17 x
example : tests check_1f3345a79058_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈尔滨市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f1321a34e4
原文节选
第十九条（节选）　市、区县（市）人民政府应当加强城乡生活饮用水水源保护，完善供水设施建设，开展水质卫生监测，加强对集中式供水和二次供水的卫生监督，保障城乡生活饮用水安全。
并列五项任务
-/
def check_1f3345a79058_19 : Rule := ⟨"市、区县（市）人民政府", "加强城乡生活饮用水水源保护", "完善供水设施建设", ["开展水质卫生监测", "加强对集中式供水和二次供水的卫生监督", "保障城乡生活饮用水安全"]⟩
theorem rule_1f3345a79058_19 (x : Record) :
    review check_1f3345a79058_19 x = .missing ↔ gap check_1f3345a79058_19 x :=
  missing_iff check_1f3345a79058_19 x
example : tests check_1f3345a79058_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈尔滨市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177050a262b1c64
原文节选
第八条（节选）　市、区县（市）人民政府应当开展公职人员守法、诚信教育，提升公职人员法律和诚信意识。
并列两项任务
-/
def check_94544702489d_8 : Rule := ⟨"市、区县（市）人民政府", "开展公职人员守法、诚信教育", "提升公职人员法律和诚信意识", []⟩
theorem rule_94544702489d_8 (x : Record) :
    review check_94544702489d_8 x = .missing ↔ gap check_94544702489d_8 x :=
  missing_iff check_94544702489d_8 x
example : tests check_94544702489d_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈尔滨市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177050a262b1c64
原文节选
第十八条（节选）　企业事业单位、社会团体等社会组织应当加强自身社会信用建设，遵守法律、法规和行业规约。
并列两项任务
-/
def check_94544702489d_18 : Rule := ⟨"企业事业单位、社会团体等社会组织", "加强自身社会信用建设", "遵守法律、法规和行业规约", []⟩
theorem rule_94544702489d_18 (x : Record) :
    review check_94544702489d_18 x = .missing ↔ gap check_94544702489d_18 x :=
  missing_iff check_94544702489d_18 x
example : tests check_94544702489d_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈尔滨市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177050a262b1c64
原文节选
第十九条（节选）　市、区县（市）人民政府应当加强自然人诚信建设，完善自然人信用记录。
并列两项任务
-/
def check_94544702489d_19 : Rule := ⟨"市、区县（市）人民政府", "加强自然人诚信建设", "完善自然人信用记录", []⟩
theorem rule_94544702489d_19 (x : Record) :
    review check_94544702489d_19 x = .missing ↔ gap check_94544702489d_19 x :=
  missing_iff check_94544702489d_19 x
example : tests check_94544702489d_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈尔滨市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177050a262b1c64
原文节选
第二十二条（节选）　教育行政部门应当指导学校开展校园诚信教育，加强学生诚信品德培育。
并列两项任务
-/
def check_94544702489d_22 : Rule := ⟨"教育行政部门", "指导学校开展校园诚信教育", "加强学生诚信品德培育", []⟩
theorem rule_94544702489d_22 (x : Record) :
    review check_94544702489d_22 x = .missing ↔ gap check_94544702489d_22 x :=
  missing_iff check_94544702489d_22 x
example : tests check_94544702489d_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
