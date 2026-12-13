import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《乌鲁木齐市人大常委会讨论、决定重大事项》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b93c2a52c3f
原文节选
第四条（节选）　下列重大事项应当提请市人大常委会讨论、决定：（一）为保证宪法、法律、法规和市人民代表大会决议、决定的遵守和执行所采取的重大措施；（二）市国民经济和社会发展的中、长期规划的修订方案；（三）市国民经济和社会发展计划、财政预算的部分调整、变更和市本级财政决算；（四）城市总体规划和涉及城市总体规划性质、规模、发展方向、总体布局的重大变更；（五）依法治市、民族团结和社会稳定工作的重大部署；（六）人口、土地、环境资源保护方面的中、长期规划；（七）教育、科学、文化、卫生、民政等事业的中、长期发展规划；（八）撤销市人民政府不适当的决定、命令；撤销下一级人民代表大会及其常委会不适当的决议、决定；（九）组织特定问题调查委员会，根据特定问题调查委员会的报告，做出相应的决议；（十）市人民代表大会换届选举工作中的有关事项；（十一）市人民检察院检察长不同意检察委员会多数人的决定而提请决定的重大案件和其他重大问题；（十二）在市人民代表大会闭会期间，对市人民代表大会代表进行逮捕或者刑事审判以及采取法律规定的其他限制人身自由措施的许可申请；（十三）市人民代表大会交付审议、决定的事项；（十四）授予市级荣誉称号的事项；（十五）法律、法规规定由市人大常委会讨论、决定的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_f41fe4b5c920_4 : Rule :=
  ⟨"下列重大事项应当提请市人大常委会讨论、决定：", .candidate, ["为保证宪法、法律、法规和市人民代表大会决议、决定的遵守和执行所采取的重大措施", "市国民经济和社会发展的中、长期规划的修订方案", "市国民经济和社会发展计划、财政预算的部分调整、变更和市本级财政决算", "城市总体规划和涉及城市总体规划性质、规模、发展方向、总体布局的重大变更", "依法治市、民族团结和社会稳定工作的重大部署", "人口、土地、环境资源保护方面的中、长期规划", "教育、科学、文化、卫生、民政等事业的中、长期发展规划", "撤销市人民政府不适当的决定、命令；撤销下一级人民代表大会及其常委会不适当的决议、决定", "组织特定问题调查委员会，根据特定问题调查委员会的报告，做出相应的决议", "市人民代表大会换届选举工作中的有关事项", "市人民检察院检察长不同意检察委员会多数人的决定而提请决定的重大案件和其他重大问题", "在市人民代表大会闭会期间，对市人民代表大会代表进行逮捕或者刑事审判以及采取法律规定的其他限制人身自由措施的许可申请", "市人民代表大会交付审议、决定的事项", "授予市级荣誉称号的事项", "法律、法规规定由市人大常委会讨论、决定的其他事项"]⟩
theorem rule_f41fe4b5c920_4 (e : Evidence) :
    confirmed check_f41fe4b5c920_4 e = true ↔ e.sameCase = true ∧ e.common check_f41fe4b5c920_4.head = .yes ∧
      (∃ s ∈ check_f41fe4b5c920_4.items, matched check_f41fe4b5c920_4 e s = true) ∧
      (requiresAll check_f41fe4b5c920_4.mode = true → ∀ s ∈ check_f41fe4b5c920_4.items, accounted check_f41fe4b5c920_4 e s = true) :=
  confirmed_iff check_f41fe4b5c920_4 e
set_option maxRecDepth 4096 in
example : tests check_f41fe4b5c920_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《乌鲁木齐市人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f6227de1e2b
原文节选
第六条（节选）　下列事项不应当作为议案提出：（一）自治区人民代表大会及其常务委员会、自治区人民政府职权范围内的事项；（二）市人民政府及其所属部门职权范围内的事项；（三）应当由区（县）人民代表大会及其常务委员会、乡镇人民代表大会主席团、人民政府处理的地方事务；（四）监察委员会和人民法院、人民检察院监察权、审判权、检察权范围内的事项；（五）政党、社会团体、事业组织、企业单位和个人的事务；（六）其他不属于市人民代表大会及其常务委员会职权范围内的事项。
连续编号分项核对·列举事项的分项归属
-/
def check_6c0ccca11d67_6 : Rule :=
  ⟨"下列事项不应当作为议案提出：", .candidate, ["自治区人民代表大会及其常务委员会、自治区人民政府职权范围内的事项", "市人民政府及其所属部门职权范围内的事项", "应当由区（县）人民代表大会及其常务委员会、乡镇人民代表大会主席团、人民政府处理的地方事务", "监察委员会和人民法院、人民检察院监察权、审判权、检察权范围内的事项", "政党、社会团体、事业组织、企业单位和个人的事务", "其他不属于市人民代表大会及其常务委员会职权范围内的事项"]⟩
theorem rule_6c0ccca11d67_6 (e : Evidence) :
    confirmed check_6c0ccca11d67_6 e = true ↔ e.sameCase = true ∧ e.common check_6c0ccca11d67_6.head = .yes ∧
      (∃ s ∈ check_6c0ccca11d67_6.items, matched check_6c0ccca11d67_6 e s = true) ∧
      (requiresAll check_6c0ccca11d67_6.mode = true → ∀ s ∈ check_6c0ccca11d67_6.items, accounted check_6c0ccca11d67_6 e s = true) :=
  confirmed_iff check_6c0ccca11d67_6 e
set_option maxRecDepth 4096 in
example : tests check_6c0ccca11d67_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《乌鲁木齐市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0cd8d35a63ab
原文节选
第七条（节选）　本市倡导下列公共文明行为：（一）爱国守法，自觉遵守社会公德、职业道德、家庭美德、个人品德，遵守居（村）民公约；（二）积极参与公共文明行为建设工作。
连续编号分项核对·列举事项的分项归属
-/
def check_e38a1a1b5c30_7 : Rule :=
  ⟨"本市倡导下列公共文明行为：", .candidate, ["爱国守法，自觉遵守社会公德、职业道德、家庭美德、个人品德，遵守居（村）民公约", "积极参与公共文明行为建设工作"]⟩
theorem rule_e38a1a1b5c30_7 (e : Evidence) :
    confirmed check_e38a1a1b5c30_7 e = true ↔ e.sameCase = true ∧ e.common check_e38a1a1b5c30_7.head = .yes ∧
      (∃ s ∈ check_e38a1a1b5c30_7.items, matched check_e38a1a1b5c30_7 e s = true) ∧
      (requiresAll check_e38a1a1b5c30_7.mode = true → ∀ s ∈ check_e38a1a1b5c30_7.items, accounted check_e38a1a1b5c30_7 e s = true) :=
  confirmed_iff check_e38a1a1b5c30_7 e
set_option maxRecDepth 4096 in
example : tests check_e38a1a1b5c30_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《乌鲁木齐市国民经济和社会发展计划、预算的审批监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fb4246131
原文节选
第九条（节选）　计划草案应当包括以下主要内容：（一）计划主要调控目标，包括地区生产总值、工业增加值、全社会固定资产投资额、地方财政收支、外贸进出口总额、城镇居民人均可支配收入和农牧民人均纯收入、城镇就业率、居民消费价格指数、社会消费品零售总额等;（二）本市的科技、教育、文化、卫生、环境保护、计划生育、社会治安、社会保障等社会事业发展目标；（三）编制计划的依据及说明；（四）实现计划的主要措施；（五）审查必需的其他资料。
连续编号分项核对·列举事项的分项归属
-/
def check_55f0e797b17b_9 : Rule :=
  ⟨"计划草案应当包括以下主要内容：", .candidate, ["计划主要调控目标，包括地区生产总值、工业增加值、全社会固定资产投资额、地方财政收支、外贸进出口总额、城镇居民人均可支配收入和农牧民人均纯收入、城镇就业率、居民消费价格指数、社会消费品零售总额等", "本市的科技、教育、文化、卫生、环境保护、计划生育、社会治安、社会保障等社会事业发展目标", "编制计划的依据及说明", "实现计划的主要措施", "审查必需的其他资料"]⟩
theorem rule_55f0e797b17b_9 (e : Evidence) :
    confirmed check_55f0e797b17b_9 e = true ↔ e.sameCase = true ∧ e.common check_55f0e797b17b_9.head = .yes ∧
      (∃ s ∈ check_55f0e797b17b_9.items, matched check_55f0e797b17b_9 e s = true) ∧
      (requiresAll check_55f0e797b17b_9.mode = true → ∀ s ∈ check_55f0e797b17b_9.items, accounted check_55f0e797b17b_9 e s = true) :=
  confirmed_iff check_55f0e797b17b_9 e
set_option maxRecDepth 4096 in
example : tests check_55f0e797b17b_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《乌鲁木齐市国民经济和社会发展计划、预算的审批监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fb4246131
原文节选
第二十条（节选）　市人大常委会对本级决算草案重点审查下列内：(一)预算收入情况；(二)支出政策实施情况和重点支出、重大投资项目资金的使用及绩效情况；(三)结转资金的使用情况；(四)资金结余情况；(五)本级预算调整及执行情况；(六)财政转移支付安排执行情况；(七)经批准举借债务的规模、结构、使用、偿还等情况；(八)本级预算周转金规模和使用情况；(九)本级预备费使用情况；(十)超收收入安排情况，预算稳定调节基金的规模和使用情况；(十一)本级人民代表大会批准的预算决议落实情况；(十二)其他与决算有关的重要情况。
连续编号分项核对·列举事项的分项归属
-/
def check_55f0e797b17b_20 : Rule :=
  ⟨"市人大常委会对本级决算草案重点审查下列内：", .candidate, ["预算收入情况", "支出政策实施情况和重点支出、重大投资项目资金的使用及绩效情况", "结转资金的使用情况", "资金结余情况", "本级预算调整及执行情况", "财政转移支付安排执行情况", "经批准举借债务的规模、结构、使用、偿还等情况", "本级预算周转金规模和使用情况", "本级预备费使用情况", "超收收入安排情况，预算稳定调节基金的规模和使用情况", "本级人民代表大会批准的预算决议落实情况", "其他与决算有关的重要情况"]⟩
theorem rule_55f0e797b17b_20 (e : Evidence) :
    confirmed check_55f0e797b17b_20 e = true ↔ e.sameCase = true ∧ e.common check_55f0e797b17b_20.head = .yes ∧
      (∃ s ∈ check_55f0e797b17b_20.items, matched check_55f0e797b17b_20 e s = true) ∧
      (requiresAll check_55f0e797b17b_20.mode = true → ∀ s ∈ check_55f0e797b17b_20.items, accounted check_55f0e797b17b_20 e s = true) :=
  confirmed_iff check_55f0e797b17b_20 e
set_option maxRecDepth 4096 in
example : tests check_55f0e797b17b_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
原文节选
第十五条（节选）　城市环境卫生清扫保洁，按下列规定分工负责：（一）街、巷道由所在区和街道办事处组织的保洁队伍清扫保洁；（二）实行自主管理的居民住宅区、单位院落，由管理单位负责清扫保洁；其他居民住宅区，由街道保洁队伍负责清扫保洁；（三）集贸市场由市场开办者设专人清扫保洁；摊点经营者负责占用地段的清扫保洁；（四）机场、车站、停车场、体育场、公园、街心花园、绿化带等公共场所及铁路沿线，由该单位负责清扫保洁。
连续编号分项核对·列举事项的分项归属
-/
def check_c566d4a0ec6d_15 : Rule :=
  ⟨"城市环境卫生清扫保洁，按下列规定分工负责：", .candidate, ["街、巷道由所在区和街道办事处组织的保洁队伍清扫保洁", "实行自主管理的居民住宅区、单位院落，由管理单位负责清扫保洁；其他居民住宅区，由街道保洁队伍负责清扫保洁", "集贸市场由市场开办者设专人清扫保洁；摊点经营者负责占用地段的清扫保洁", "机场、车站、停车场、体育场、公园、街心花园、绿化带等公共场所及铁路沿线，由该单位负责清扫保洁"]⟩
theorem rule_c566d4a0ec6d_15 (e : Evidence) :
    confirmed check_c566d4a0ec6d_15 e = true ↔ e.sameCase = true ∧ e.common check_c566d4a0ec6d_15.head = .yes ∧
      (∃ s ∈ check_c566d4a0ec6d_15.items, matched check_c566d4a0ec6d_15 e s = true) ∧
      (requiresAll check_c566d4a0ec6d_15.mode = true → ∀ s ∈ check_c566d4a0ec6d_15.items, accounted check_c566d4a0ec6d_15 e s = true) :=
  confirmed_iff check_c566d4a0ec6d_15 e
set_option maxRecDepth 4096 in
example : tests check_c566d4a0ec6d_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《乌鲁木齐市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daaa9f59931a5
原文节选
第十四条（节选）　在城市公共排水设施上连接管道排水的，应当向水务行政主管部门提出申请，并提交以下资料：（一）建设项目平面布置图及排水管道、出水口平面图；（二）排放的水质、水量；（三）污水处理工艺；（四）依法应当提交的其他材料。
连续编号分项核对·逐项要求的履行记录
-/
def check_50a753d7c8bd_14 : Rule :=
  ⟨"在城市公共排水设施上连接管道排水的，应当向水务行政主管部门提出申请，并提交以下资料：", .duty, ["建设项目平面布置图及排水管道、出水口平面图", "排放的水质、水量", "污水处理工艺", "依法应当提交的其他材料"]⟩
theorem rule_50a753d7c8bd_14 (e : Evidence) :
    confirmed check_50a753d7c8bd_14 e = true ↔ e.sameCase = true ∧ e.common check_50a753d7c8bd_14.head = .yes ∧
      (∃ s ∈ check_50a753d7c8bd_14.items, matched check_50a753d7c8bd_14 e s = true) ∧
      (requiresAll check_50a753d7c8bd_14.mode = true → ∀ s ∈ check_50a753d7c8bd_14.items, accounted check_50a753d7c8bd_14 e s = true) :=
  confirmed_iff check_50a753d7c8bd_14 e
set_option maxRecDepth 4096 in
example : tests check_50a753d7c8bd_14 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《乌鲁木齐市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f2b031e5f
原文节选
第二十四条（节选）　鼓励发展下列民用建筑节能技术和产品：（一）新型节能墙体和屋面的保温、隔热、阻燃技术与材料，重点推广外墙外保温技术；（二）门窗的保温隔热和密闭节能技术；（三）热电联产联供技术，集中供热、供热采暖系统温度调控和分户热量计量技术与装置；空调制冷节能技术和产品及新风系统技术与产品。
连续编号分项核对·列举事项的分项归属
-/
def check_fcff33f0bec0_24 : Rule :=
  ⟨"鼓励发展下列民用建筑节能技术和产品：", .candidate, ["新型节能墙体和屋面的保温、隔热、阻燃技术与材料，重点推广外墙外保温技术", "门窗的保温隔热和密闭节能技术", "热电联产联供技术，集中供热、供热采暖系统温度调控和分户热量计量技术与装置；空调制冷节能技术和产品及新风系统技术与产品"]⟩
theorem rule_fcff33f0bec0_24 (e : Evidence) :
    confirmed check_fcff33f0bec0_24 e = true ↔ e.sameCase = true ∧ e.common check_fcff33f0bec0_24.head = .yes ∧
      (∃ s ∈ check_fcff33f0bec0_24.items, matched check_fcff33f0bec0_24 e s = true) ∧
      (requiresAll check_fcff33f0bec0_24.mode = true → ∀ s ∈ check_fcff33f0bec0_24.items, accounted check_fcff33f0bec0_24 e s = true) :=
  confirmed_iff check_fcff33f0bec0_24 e
set_option maxRecDepth 4096 in
example : tests check_fcff33f0bec0_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第九条（节选）　政务信息采取以下方式公开：（一）政府网站；（二）政府专刊；（三）政务通报会、新闻发布会；（四）政务信息公开栏、电子屏幕、触摸屏；（五）报刊、广播、电视等新闻媒体；（六）其他便于公众知晓的方式。
连续编号分项核对·列举事项的分项归属
-/
def check_55bb1cc815a9_9 : Rule :=
  ⟨"政务信息采取以下方式公开：", .candidate, ["政府网站", "政府专刊", "政务通报会、新闻发布会", "政务信息公开栏、电子屏幕、触摸屏", "报刊、广播、电视等新闻媒体", "其他便于公众知晓的方式"]⟩
theorem rule_55bb1cc815a9_9 (e : Evidence) :
    confirmed check_55bb1cc815a9_9 e = true ↔ e.sameCase = true ∧ e.common check_55bb1cc815a9_9.head = .yes ∧
      (∃ s ∈ check_55bb1cc815a9_9.items, matched check_55bb1cc815a9_9 e s = true) ∧
      (requiresAll check_55bb1cc815a9_9.mode = true → ∀ s ∈ check_55bb1cc815a9_9.items, accounted check_55bb1cc815a9_9 e s = true) :=
  confirmed_iff check_55bb1cc815a9_9 e
set_option maxRecDepth 4096 in
example : tests check_55bb1cc815a9_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第六十一条（节选）　违反本条例规定，有下列行为之一的，由其上级行政机关或者有关行政管理部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予行政处分：（一）超越职权进行行政执法、司法活动的；（二）违法实施行政处罚的；（三）年度检查计划未报人民政府法制机构审核协调或者未按照行政检查计划实施检查的；（四）行政检查未按照规定登记的；（五）对所属执法机构或者执法人员下达罚款指标的；（六）向企业摊派财物的；（七）为企业指定中介服务机构、商业保险机构或者要求企业在指定的媒体发布广告的。
连续编号分项核对·择一事由的触发
-/
def check_55bb1cc815a9_61 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，由其上级行政机关或者有关行政管理部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予行政处分：", .reason, ["超越职权进行行政执法、司法活动的", "违法实施行政处罚的", "年度检查计划未报人民政府法制机构审核协调或者未按照行政检查计划实施检查的", "行政检查未按照规定登记的", "对所属执法机构或者执法人员下达罚款指标的", "向企业摊派财物的", "为企业指定中介服务机构、商业保险机构或者要求企业在指定的媒体发布广告的"]⟩
theorem rule_55bb1cc815a9_61 (e : Evidence) :
    confirmed check_55bb1cc815a9_61 e = true ↔ e.sameCase = true ∧ e.common check_55bb1cc815a9_61.head = .yes ∧
      (∃ s ∈ check_55bb1cc815a9_61.items, matched check_55bb1cc815a9_61 e s = true) ∧
      (requiresAll check_55bb1cc815a9_61.mode = true → ∀ s ∈ check_55bb1cc815a9_61.items, accounted check_55bb1cc815a9_61 e s = true) :=
  confirmed_iff check_55bb1cc815a9_61 e
set_option maxRecDepth 4096 in
example : tests check_55bb1cc815a9_61 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第六十二条（节选）　违反本条例规定，有下列行为之一的，由其上级行政机关或监察机关责令改正，对直接负责主管人员和其他直接责任人员依法给予行政处分：（一）擅自收费或者不按照法定的项目和标准收费的；（二）利用职权索取、收受他人财物，或者谋取其他利益的；（三）不依法履行监督职责或者监督不力、玩忽职守，造成严重后果的。
连续编号分项核对·择一事由的触发
-/
def check_55bb1cc815a9_62 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，由其上级行政机关或监察机关责令改正，对直接负责主管人员和其他直接责任人员依法给予行政处分：", .reason, ["擅自收费或者不按照法定的项目和标准收费的", "利用职权索取、收受他人财物，或者谋取其他利益的", "不依法履行监督职责或者监督不力、玩忽职守，造成严重后果的"]⟩
theorem rule_55bb1cc815a9_62 (e : Evidence) :
    confirmed check_55bb1cc815a9_62 e = true ↔ e.sameCase = true ∧ e.common check_55bb1cc815a9_62.head = .yes ∧
      (∃ s ∈ check_55bb1cc815a9_62.items, matched check_55bb1cc815a9_62 e s = true) ∧
      (requiresAll check_55bb1cc815a9_62.mode = true → ∀ s ∈ check_55bb1cc815a9_62.items, accounted check_55bb1cc815a9_62 e s = true) :=
  confirmed_iff check_55bb1cc815a9_62 e
set_option maxRecDepth 4096 in
example : tests check_55bb1cc815a9_62 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《乌鲁木齐市高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6739fb99606a
原文节选
第十六条（节选）　高新区内各项基础设施和公共设施的兴建采取下列形式：（一）由高新区兴建或与有关部门共同兴建；（二）投资者与高新区及其企业合资或合作兴建。
连续编号分项核对·列举事项的分项归属
-/
def check_e0ec2a3c178f_16 : Rule :=
  ⟨"高新区内各项基础设施和公共设施的兴建采取下列形式：", .candidate, ["由高新区兴建或与有关部门共同兴建", "投资者与高新区及其企业合资或合作兴建"]⟩
theorem rule_e0ec2a3c178f_16 (e : Evidence) :
    confirmed check_e0ec2a3c178f_16 e = true ↔ e.sameCase = true ∧ e.common check_e0ec2a3c178f_16.head = .yes ∧
      (∃ s ∈ check_e0ec2a3c178f_16.items, matched check_e0ec2a3c178f_16 e s = true) ∧
      (requiresAll check_e0ec2a3c178f_16.mode = true → ∀ s ∈ check_e0ec2a3c178f_16.items, accounted check_e0ec2a3c178f_16 e s = true) :=
  confirmed_iff check_e0ec2a3c178f_16 e
set_option maxRecDepth 4096 in
example : tests check_e0ec2a3c178f_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《乌鲁木齐经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017627435d0b5665
原文节选
第十九条（节选）　经开区管委会创新人才引进、培养、使用和激励机制，鼓励科技人员、高级管理人才、留学归国人员、有国际企业工作经历的人员到经开区工作，并在优化人才宜居宜业环境等方面采取下列措施：（一）建立健全人才安居政策体系，以租赁为主，租赁和出售补贴相结合的方式提供人才安居保障；（二）对人才子女教育、配偶就业、医疗保健等提供便利化服务，落实相关待遇；（三）推进政府、企事业单位公职人员和企业高端人才双向挂职制度；（四）制定其他符合法规政策的人才引进、培养、使用和激励政策。
连续编号分项核对·列举事项的分项归属
-/
def check_ffcc97c95ed1_19 : Rule :=
  ⟨"经开区管委会创新人才引进、培养、使用和激励机制，鼓励科技人员、高级管理人才、留学归国人员、有国际企业工作经历的人员到经开区工作，并在优化人才宜居宜业环境等方面采取下列措施：", .candidate, ["建立健全人才安居政策体系，以租赁为主，租赁和出售补贴相结合的方式提供人才安居保障", "对人才子女教育、配偶就业、医疗保健等提供便利化服务，落实相关待遇", "推进政府、企事业单位公职人员和企业高端人才双向挂职制度", "制定其他符合法规政策的人才引进、培养、使用和激励政策"]⟩
theorem rule_ffcc97c95ed1_19 (e : Evidence) :
    confirmed check_ffcc97c95ed1_19 e = true ↔ e.sameCase = true ∧ e.common check_ffcc97c95ed1_19.head = .yes ∧
      (∃ s ∈ check_ffcc97c95ed1_19.items, matched check_ffcc97c95ed1_19 e s = true) ∧
      (requiresAll check_ffcc97c95ed1_19.mode = true → ∀ s ∈ check_ffcc97c95ed1_19.items, accounted check_ffcc97c95ed1_19 e s = true) :=
  confirmed_iff check_ffcc97c95ed1_19 e
set_option maxRecDepth 4096 in
example : tests check_ffcc97c95ed1_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
