import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《泰安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023f854047d3b
原文节选
第十三条（节选）　市、县（市、区）人民政府应当采取有利于燃煤总量削减的经济、技术政策和措施，改进能源结构，鼓励和支持清洁能源的开发利用，引导企业开展清洁能源替代。
并列四项任务
-/
def check_0e8a7e200f7a_13 : Rule := ⟨"市、县（市、区）人民政府", "采取有利于燃煤总量削减的经济、技术政策和措施", "改进能源结构", ["鼓励和支持清洁能源的开发利用", "引导企业开展清洁能源替代"]⟩
theorem rule_0e8a7e200f7a_13 (x : Record) :
    review check_0e8a7e200f7a_13 x = .missing ↔ gap check_0e8a7e200f7a_13 x :=
  missing_iff check_0e8a7e200f7a_13 x
example : tests check_0e8a7e200f7a_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰安市大汶口文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131dc8431df8
原文节选
第七条（节选）　市、县（市、区）文物行政部门应当加强对大汶口文化遗址所在地的居民委员会、村民委员会的培训指导，促进居民、村民依法有序参与文化遗址保护和区域发展。
并列两项任务
-/
def check_99aad82d84eb_7 : Rule := ⟨"市、县（市、区）文物行政部门", "加强对大汶口文化遗址所在地的居民委员会、村民委员会的培训指导", "促进居民、村民依法有序参与文化遗址保护和区域发展", []⟩
theorem rule_99aad82d84eb_7 (x : Record) :
    review check_99aad82d84eb_7 x = .missing ↔ gap check_99aad82d84eb_7 x :=
  missing_iff check_99aad82d84eb_7 x
example : tests check_99aad82d84eb_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰安市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678
原文节选
第二十五条（节选）　县（市、区）人民政府应当构建覆盖城乡、布局合理、共建共享的老年助餐服务网络，完善老年食堂、老年餐桌、老年助餐点等助餐服务设施配置，加大扶持力度，落实就餐补贴，规范服务供给，推动老年助餐服务持续稳定发展。
并列六项任务
-/
def check_640fdb30557a_25 : Rule := ⟨"县（市、区）人民政府", "构建覆盖城乡、布局合理、共建共享的老年助餐服务网络", "完善老年食堂、老年餐桌、老年助餐点等助餐服务设施配置", ["加大扶持力度", "落实就餐补贴", "规范服务供给", "推动老年助餐服务持续稳定发展"]⟩
theorem rule_640fdb30557a_25 (x : Record) :
    review check_640fdb30557a_25 x = .missing ↔ gap check_640fdb30557a_25 x :=
  missing_iff check_640fdb30557a_25 x
example : tests check_640fdb30557a_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b
原文节选
第三十五条（节选）　市、县（市、区）人民政府有关部门和单位应当鼓励和倡导文明行为，加强文明行为宣传教育和引导，推进法治教育和道德教育相结合，建立完善监督检查、投诉举报、奖励惩戒等文明促进工作机制，制止、纠正各领域存在的不文明行为，并依法查处相关违法行为。
并列六项任务
-/
def check_b547e52de0d2_35 : Rule := ⟨"市、县（市、区）人民政府有关部门和单位", "鼓励和倡导文明行为", "加强文明行为宣传教育和引导", ["推进法治教育和道德教育相结合", "建立完善监督检查、投诉举报、奖励惩戒等文明促进工作机制", "制止、纠正各领域存在的不文明行为", "并依法查处相关违法行为"]⟩
theorem rule_b547e52de0d2_35 (x : Record) :
    review check_b547e52de0d2_35 x = .missing ↔ gap check_b547e52de0d2_35 x :=
  missing_iff check_b547e52de0d2_35 x
example : tests check_b547e52de0d2_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰安市新型工业化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc9ece214331
原文节选
第十五条（节选）　市、县（市、区）人民政府工业和信息化部门应当建立激励机制，推动首台（套）重大技术装备、首批次材料、首版次高端软件等示范应用，推广应用新技术、新产品、新服务。
并列三项任务
-/
def check_54774c10cd03_15 : Rule := ⟨"市、县（市、区）人民政府工业和信息化部门", "建立激励机制", "推动首台（套）重大技术装备、首批次材料、首版次高端软件等示范应用", ["推广应用新技术、新产品、新服务"]⟩
theorem rule_54774c10cd03_15 (x : Record) :
    review check_54774c10cd03_15 x = .missing ↔ gap check_54774c10cd03_15 x :=
  missing_iff check_54774c10cd03_15 x
example : tests check_54774c10cd03_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰安市新型工业化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc9ece214331
原文节选
第十六条（节选）　市、县（市、区）人民政府应当推动现代服务业与新型工业化产业深度融合，鼓励发展面向新型工业化企业的生产性金融服务、电子商务、现代物流服务、检验检测认证服务、研发设计等生产性服务业。
并列两项任务
-/
def check_54774c10cd03_16 : Rule := ⟨"市、县（市、区）人民政府", "推动现代服务业与新型工业化产业深度融合", "鼓励发展面向新型工业化企业的生产性金融服务、电子商务、现代物流服务、检验检测认证服务、研发设计等生产性服务业", []⟩
theorem rule_54774c10cd03_16 (x : Record) :
    review check_54774c10cd03_16 x = .missing ↔ gap check_54774c10cd03_16 x :=
  missing_iff check_54774c10cd03_16 x
example : tests check_54774c10cd03_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰安市新型工业化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc9ece214331
原文节选
第十七条（节选）　市、县（市、区）人民政府应当加快布局冷链物流、多式联运、保税物流等业态，推进物流园区建设。
并列两项任务
-/
def check_54774c10cd03_17 : Rule := ⟨"市、县（市、区）人民政府", "加快布局冷链物流、多式联运、保税物流等业态", "推进物流园区建设", []⟩
theorem rule_54774c10cd03_17 (x : Record) :
    review check_54774c10cd03_17 x = .missing ↔ gap check_54774c10cd03_17 x :=
  missing_iff check_54774c10cd03_17 x
example : tests check_54774c10cd03_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰安市新型工业化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc9ece214331
原文节选
第十九条（节选）　市、县（市、区）人民政府应当健全完善企业家队伍建设相关政策，制定培养计划，加强企业家培养工作，培育和树立优秀企业家典型，并依法保护企业家人身和财产权、创新收益权和经营自主权。
并列五项任务
-/
def check_54774c10cd03_19 : Rule := ⟨"市、县（市、区）人民政府", "健全完善企业家队伍建设相关政策", "制定培养计划", ["加强企业家培养工作", "培育和树立优秀企业家典型", "并依法保护企业家人身和财产权、创新收益权和经营自主权"]⟩
theorem rule_54774c10cd03_19 (x : Record) :
    review check_54774c10cd03_19 x = .missing ↔ gap check_54774c10cd03_19 x :=
  missing_iff check_54774c10cd03_19 x
example : tests check_54774c10cd03_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰安市新型工业化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc9ece214331
原文节选
第二十条（节选）　市、县（市、区）人民政府应当组织有关部门推动实施质量强市和品牌战略，完善质量监管体系，引导企业提升技术工艺、产品体系和服务质量，加强品牌培育和宣传推介，优化品牌建设环境。
并列五项任务
-/
def check_54774c10cd03_20 : Rule := ⟨"市、县（市、区）人民政府", "组织有关部门推动实施质量强市和品牌战略", "完善质量监管体系", ["引导企业提升技术工艺、产品体系和服务质量", "加强品牌培育和宣传推介", "优化品牌建设环境"]⟩
theorem rule_54774c10cd03_20 (x : Record) :
    review check_54774c10cd03_20 x = .missing ↔ gap check_54774c10cd03_20 x :=
  missing_iff check_54774c10cd03_20 x
example : tests check_54774c10cd03_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰安市新型工业化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc9ece214331
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当支持新型工业化企业加强国际、国内交流合作，开展产品认证、专利申请、商标注册和制定标准等国际、国内活动，提升新型工业化领域知识产权创造、运用、保护和管理能力。
并列三项任务
-/
def check_54774c10cd03_21 : Rule := ⟨"市、县（市、区）人民政府", "支持新型工业化企业加强国际、国内交流合作", "开展产品认证、专利申请、商标注册和制定标准等国际、国内活动", ["提升新型工业化领域知识产权创造、运用、保护和管理能力"]⟩
theorem rule_54774c10cd03_21 (x : Record) :
    review check_54774c10cd03_21 x = .missing ↔ gap check_54774c10cd03_21 x :=
  missing_iff check_54774c10cd03_21 x
example : tests check_54774c10cd03_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰安市新型工业化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc9ece214331
原文节选
第二十三条（节选）　市、县（市、区）人民政府工业和信息化部门应当建立健全数字化服务体系，培育示范应用场景和标杆企业，支持新型工业数字化、网络化、智能化改造试点项目。
并列三项任务
-/
def check_54774c10cd03_23 : Rule := ⟨"市、县（市、区）人民政府工业和信息化部门", "建立健全数字化服务体系", "培育示范应用场景和标杆企业", ["支持新型工业数字化、网络化、智能化改造试点项目"]⟩
theorem rule_54774c10cd03_23 (x : Record) :
    review check_54774c10cd03_23 x = .missing ↔ gap check_54774c10cd03_23 x :=
  missing_iff check_54774c10cd03_23 x
example : tests check_54774c10cd03_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰安市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafaecc523120
原文节选
第十一条（节选）　教育、自然资源和规划、住房和城乡建设、城市管理、交通运输、水利、农业农村、文化和旅游等部门应当制定相关行业暴雨灾害防御指引，并督促落实。
并列两项任务
-/
def check_64e73dee8304_11 : Rule := ⟨"教育、自然资源和规划、住房和城乡建设、城市管理、交通运输、水利、农业农村、文化和旅游等部门", "制定相关行业暴雨灾害防御指引", "并督促落实", []⟩
theorem rule_64e73dee8304_11 (x : Record) :
    review check_64e73dee8304_11 x = .missing ↔ gap check_64e73dee8304_11 x :=
  missing_iff check_64e73dee8304_11 x
example : tests check_64e73dee8304_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰安市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafaecc523120
原文节选
第十八条（节选）　市、县（市、区）人民政府及有关部门应当加强消防救援队伍、专业应急救援队伍以及其他应急救援队伍建设，配备交通、通信、照明、救生器材等必要的救援装备，保障应急救援需要。
并列三项任务
-/
def check_64e73dee8304_18 : Rule := ⟨"市、县（市、区）人民政府及有关部门", "加强消防救援队伍、专业应急救援队伍以及其他应急救援队伍建设", "配备交通、通信、照明、救生器材等必要的救援装备", ["保障应急救援需要"]⟩
theorem rule_64e73dee8304_18 (x : Record) :
    review check_64e73dee8304_18 x = .missing ↔ gap check_64e73dee8304_18 x :=
  missing_iff check_64e73dee8304_18 x
example : tests check_64e73dee8304_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰安市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a121f0267391
原文节选
第十一条（节选）　市、县（市、区）人民政府农业农村主管部门应当制定并组织实施本辖区农业面源污染综合防治方案，开展对农药、化肥、地膜等农业面源污染的综合治理。
并列两项任务
-/
def check_f8bb4b746ed3_11 : Rule := ⟨"市、县（市、区）人民政府农业农村主管部门", "制定并组织实施本辖区农业面源污染综合防治方案", "开展对农药、化肥、地膜等农业面源污染的综合治理", []⟩
theorem rule_f8bb4b746ed3_11 (x : Record) :
    review check_f8bb4b746ed3_11 x = .missing ↔ gap check_f8bb4b746ed3_11 x :=
  missing_iff check_f8bb4b746ed3_11 x
example : tests check_f8bb4b746ed3_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰安市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a121f0267391
原文节选
第十九条（节选）　市、县（市、区）人民政府水行政主管部门应当加强测试结果应用，提高节水精细化管理水平。
并列两项任务
-/
def check_f8bb4b746ed3_19 : Rule := ⟨"市、县（市、区）人民政府水行政主管部门", "加强测试结果应用", "提高节水精细化管理水平", []⟩
theorem rule_f8bb4b746ed3_19 (x : Record) :
    review check_f8bb4b746ed3_19 x = .missing ↔ gap check_f8bb4b746ed3_19 x :=
  missing_iff check_f8bb4b746ed3_19 x
example : tests check_f8bb4b746ed3_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰安市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a121f0267391
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当推进海绵城市建设，完善雨水滞渗、净化、利用、调蓄和污水处理回用设施，采取雨污分流、渗透路面、地表水径流控制和雨水综合利用等措施，提高雨水和污水资源化利用水平。
并列四项任务
-/
def check_f8bb4b746ed3_23 : Rule := ⟨"市、县（市、区）人民政府", "推进海绵城市建设", "完善雨水滞渗、净化、利用、调蓄和污水处理回用设施", ["采取雨污分流、渗透路面、地表水径流控制和雨水综合利用等措施", "提高雨水和污水资源化利用水平"]⟩
theorem rule_f8bb4b746ed3_23 (x : Record) :
    review check_f8bb4b746ed3_23 x = .missing ↔ gap check_f8bb4b746ed3_23 x :=
  missing_iff check_f8bb4b746ed3_23 x
example : tests check_f8bb4b746ed3_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰安市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a121f0267391
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当建立水资源信息共享机制，推进大汶河流域数字孪生智慧化平台建设，提升水资源管理决策预报、预警、预演、预案能力。
并列三项任务
-/
def check_f8bb4b746ed3_24 : Rule := ⟨"市、县（市、区）人民政府", "建立水资源信息共享机制", "推进大汶河流域数字孪生智慧化平台建设", ["提升水资源管理决策预报、预警、预演、预案能力"]⟩
theorem rule_f8bb4b746ed3_24 (x : Record) :
    review check_f8bb4b746ed3_24 x = .missing ↔ gap check_f8bb4b746ed3_24 x :=
  missing_iff check_f8bb4b746ed3_24 x
example : tests check_f8bb4b746ed3_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰安市汶阳田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b357ce4c90c8b
原文节选
第十二条（节选）　市、县（市、区）人民政府应当加强耕地种植用途管控，落实耕地利用优先序，提升粮食产能，培育粮食种业品牌，推进汶阳田泰山粮仓建设。
并列五项任务
-/
def check_cc68abffa4dd_12 : Rule := ⟨"市、县（市、区）人民政府", "加强耕地种植用途管控", "落实耕地利用优先序", ["提升粮食产能", "培育粮食种业品牌", "推进汶阳田泰山粮仓建设"]⟩
theorem rule_cc68abffa4dd_12 (x : Record) :
    review check_cc68abffa4dd_12 x = .missing ↔ gap check_cc68abffa4dd_12 x :=
  missing_iff check_cc68abffa4dd_12 x
example : tests check_cc68abffa4dd_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰安市汶阳田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b357ce4c90c8b
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当加强汶阳田农业文化遗产保护，鼓励开展农耕文化的挖掘和研究，传承和弘扬优秀农耕文化。
并列三项任务
-/
def check_cc68abffa4dd_21 : Rule := ⟨"市、县（市、区）人民政府", "加强汶阳田农业文化遗产保护", "鼓励开展农耕文化的挖掘和研究", ["传承和弘扬优秀农耕文化"]⟩
theorem rule_cc68abffa4dd_21 (x : Record) :
    review check_cc68abffa4dd_21 x = .missing ↔ gap check_cc68abffa4dd_21 x :=
  missing_iff check_cc68abffa4dd_21 x
example : tests check_cc68abffa4dd_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰山风景名胜区生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad
原文节选
第二十四条（节选）　市、县（市、区）、乡镇（街道）人民政府应当加强对泰山石等地质遗迹的保护，完善保护标志和禁采警示标志，建立保护长效机制。
并列三项任务
-/
def check_5d28ef99fd9b_24 : Rule := ⟨"市、县（市、区）、乡镇（街道）人民政府", "加强对泰山石等地质遗迹的保护", "完善保护标志和禁采警示标志", ["建立保护长效机制"]⟩
theorem rule_5d28ef99fd9b_24 (x : Record) :
    review check_5d28ef99fd9b_24 x = .missing ↔ gap check_5d28ef99fd9b_24 x :=
  missing_iff check_5d28ef99fd9b_24 x
example : tests check_5d28ef99fd9b_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
