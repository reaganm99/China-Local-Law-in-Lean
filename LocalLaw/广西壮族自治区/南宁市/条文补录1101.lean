import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《南宁市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e0900ffa4710e
原文节选
第九条（节选）　工业和信息化、自然资源、住房和城乡建设、交通运输、商务、文化广电和旅游等有关部门应当支持会展基础设施建设，完善会展场馆周边交通、餐饮、住宿、通信等配套设施。
并列两项任务
-/
def check_b283db976a91_9 : Rule := ⟨"工业和信息化、自然资源、住房和城乡建设、交通运输、商务、文化广电和旅游等有关部门", "支持会展基础设施建设", "完善会展场馆周边交通、餐饮、住宿、通信等配套设施", []⟩
theorem rule_b283db976a91_9 (x : Record) :
    review check_b283db976a91_9 x = .missing ↔ gap check_b283db976a91_9 x :=
  missing_iff check_b283db976a91_9 x
example : tests check_b283db976a91_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南宁市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e0900ffa4710e
原文节选
第十九条（节选）　公安、商务、卫生健康、市场监督管理、行政审批等部门和消防救援机构应当加强协同合作，优化会展政务服务流程。
并列两项任务
-/
def check_b283db976a91_19 : Rule := ⟨"公安、商务、卫生健康、市场监督管理、行政审批等部门和消防救援机构", "加强协同合作", "优化会展政务服务流程", []⟩
theorem rule_b283db976a91_19 (x : Record) :
    review check_b283db976a91_19 x = .missing ↔ gap check_b283db976a91_19 x :=
  missing_iff check_b283db976a91_19 x
example : tests check_b283db976a91_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南宁市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e0900ffa4710e
原文节选
第二十五条（节选）　举办单位应当做好会展活动安全事前风险评估，制定安保方案和相关突发事件应急预案，采取相应人防、物防、技防措施，加强对布展、撤展、用火、用电、用气、机械、展品仓储、易燃易爆危险物品等的安全检查和管理工作。
并列四项任务
-/
def check_b283db976a91_25 : Rule := ⟨"举办单位", "做好会展活动安全事前风险评估", "制定安保方案和相关突发事件应急预案", ["采取相应人防、物防、技防措施", "加强对布展、撤展、用火、用电、用气、机械、展品仓储、易燃易爆危险物品等的安全检查和管理工作"]⟩
theorem rule_b283db976a91_25 (x : Record) :
    review check_b283db976a91_25 x = .missing ↔ gap check_b283db976a91_25 x :=
  missing_iff check_b283db976a91_25 x
example : tests check_b283db976a91_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南宁市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e632c1e03f9
原文节选
第五条（节选）　市、城区人民政府应当加强停车场管理工作的组织领导，建立协调机制，研究解决停车场规划、建设和监督管理等方面的重大问题，加大对停车场建设管理的资金投入。
并列四项任务
-/
def check_22daafd5699d_5 : Rule := ⟨"市、城区人民政府", "加强停车场管理工作的组织领导", "建立协调机制", ["研究解决停车场规划、建设和监督管理等方面的重大问题", "加大对停车场建设管理的资金投入"]⟩
theorem rule_22daafd5699d_5 (x : Record) :
    review check_22daafd5699d_5 x = .missing ↔ gap check_22daafd5699d_5 x :=
  missing_iff check_22daafd5699d_5 x
example : tests check_22daafd5699d_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南宁市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a886a6044a6
原文节选
第十三条（节选）　市、县（市、区）人民政府应当制定并组织实施促进全域旅游持续健康发展的支持政策，推动旅游与相关产业融合发展。
并列两项任务
-/
def check_3a54d505a63c_13 : Rule := ⟨"市、县（市、区）人民政府", "制定并组织实施促进全域旅游持续健康发展的支持政策", "推动旅游与相关产业融合发展", []⟩
theorem rule_3a54d505a63c_13 (x : Record) :
    review check_3a54d505a63c_13 x = .missing ↔ gap check_3a54d505a63c_13 x :=
  missing_iff check_3a54d505a63c_13 x
example : tests check_3a54d505a63c_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南宁市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a886a6044a6
原文节选
第二十二条（节选）　旅游、教育等有关部门应当制定政策措施，鼓励和支持学生参加研学旅游活动。
并列两项任务
-/
def check_3a54d505a63c_22 : Rule := ⟨"旅游、教育等有关部门", "制定政策措施", "鼓励和支持学生参加研学旅游活动", []⟩
theorem rule_3a54d505a63c_22 (x : Record) :
    review check_3a54d505a63c_22 x = .missing ↔ gap check_3a54d505a63c_22 x :=
  missing_iff check_3a54d505a63c_22 x
example : tests check_3a54d505a63c_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南宁市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a886a6044a6
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当加强夜间公共交通服务和城市夜景照明等设施建设，鼓励和支持旅游经营者丰富夜间旅游项目和产品供给，培育夜间旅游消费集聚区。
并列三项任务
-/
def check_3a54d505a63c_24 : Rule := ⟨"市、县（市、区）人民政府", "加强夜间公共交通服务和城市夜景照明等设施建设", "鼓励和支持旅游经营者丰富夜间旅游项目和产品供给", ["培育夜间旅游消费集聚区"]⟩
theorem rule_3a54d505a63c_24 (x : Record) :
    review check_3a54d505a63c_24 x = .missing ↔ gap check_3a54d505a63c_24 x :=
  missing_iff check_3a54d505a63c_24 x
example : tests check_3a54d505a63c_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南宁市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a886a6044a6
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当支持特色农产品优势区、现代农业产业园、农业科技园、农村创业园、休闲农业和乡村旅游重点村镇等的建设，发挥农业农村资源优势，推动乡村旅游发展。
并列三项任务
-/
def check_3a54d505a63c_26 : Rule := ⟨"市、县（市、区）人民政府", "支持特色农产品优势区、现代农业产业园、农业科技园、农村创业园、休闲农业和乡村旅游重点村镇等的建设", "发挥农业农村资源优势", ["推动乡村旅游发展"]⟩
theorem rule_3a54d505a63c_26 (x : Record) :
    review check_3a54d505a63c_26 x = .missing ↔ gap check_3a54d505a63c_26 x :=
  missing_iff check_3a54d505a63c_26 x
example : tests check_3a54d505a63c_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南宁市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a886a6044a6
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当鼓励和支持数字化旅游体验产品开发、数字技术展示和运用，提升旅游数字化水平。
并列两项任务
-/
def check_3a54d505a63c_27 : Rule := ⟨"市、县（市、区）人民政府", "鼓励和支持数字化旅游体验产品开发、数字技术展示和运用", "提升旅游数字化水平", []⟩
theorem rule_3a54d505a63c_27 (x : Record) :
    review check_3a54d505a63c_27 x = .missing ↔ gap check_3a54d505a63c_27 x :=
  missing_iff check_3a54d505a63c_27 x
example : tests check_3a54d505a63c_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南宁市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a886a6044a6
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当加快旅游交通设施建设，加强交通干线与主要旅游景区衔接，完善公路、铁路、水路沿线服务区和交通枢纽、码头等旅游服务设施功能。
并列三项任务
-/
def check_3a54d505a63c_33 : Rule := ⟨"市、县（市、区）人民政府", "加快旅游交通设施建设", "加强交通干线与主要旅游景区衔接", ["完善公路、铁路、水路沿线服务区和交通枢纽、码头等旅游服务设施功能"]⟩
theorem rule_3a54d505a63c_33 (x : Record) :
    review check_3a54d505a63c_33 x = .missing ↔ gap check_3a54d505a63c_33 x :=
  missing_iff check_3a54d505a63c_33 x
example : tests check_3a54d505a63c_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南宁市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a886a6044a6
原文节选
第三十九条（节选）　市、县（市、区）人民政府应当发展旅游职业教育，开展旅游从业人员职业培训，引进和培育适应全域旅游发展要求的旅游策划、管理、营销等专业人才。
并列三项任务
-/
def check_3a54d505a63c_39 : Rule := ⟨"市、县（市、区）人民政府", "发展旅游职业教育", "开展旅游从业人员职业培训", ["引进和培育适应全域旅游发展要求的旅游策划、管理、营销等专业人才"]⟩
theorem rule_3a54d505a63c_39 (x : Record) :
    review check_3a54d505a63c_39 x = .missing ↔ gap check_3a54d505a63c_39 x :=
  missing_iff check_3a54d505a63c_39 x
example : tests check_3a54d505a63c_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南宁市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a886a6044a6
原文节选
第四十条（节选）　市、县（市、区）人民政府应当建立健全旅游市场联合执法机制，建立信息共享、工作通报制度，开展旅游市场联合监督检查、联合执法，保障旅游者、旅游经营者及旅游从业人员的合法权益。
并列四项任务
-/
def check_3a54d505a63c_40 : Rule := ⟨"市、县（市、区）人民政府", "建立健全旅游市场联合执法机制", "建立信息共享、工作通报制度", ["开展旅游市场联合监督检查、联合执法", "保障旅游者、旅游经营者及旅游从业人员的合法权益"]⟩
theorem rule_3a54d505a63c_40 (x : Record) :
    review check_3a54d505a63c_40 x = .missing ↔ gap check_3a54d505a63c_40 x :=
  missing_iff check_3a54d505a63c_40 x
example : tests check_3a54d505a63c_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf06d09b352b
原文节选
第五条（节选）　养犬自律组织应当普及文明养犬知识、倡导文明养犬行为，督促养犬人自觉遵守养犬法规，强化养犬自律意识。
并列三项任务
-/
def check_858182c09009_5 : Rule := ⟨"养犬自律组织", "普及文明养犬知识、倡导文明养犬行为", "督促养犬人自觉遵守养犬法规", ["强化养犬自律意识"]⟩
theorem rule_858182c09009_5 (x : Record) :
    review check_858182c09009_5 x = .missing ↔ gap check_858182c09009_5 x :=
  missing_iff check_858182c09009_5 x
example : tests check_858182c09009_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南宁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1b8cba57f6
原文节选
第五条（节选）　市、县（市、区）人民政府应当制定相关政策措施，扶持、促进农贸市场建设和升级改造。
并列两项任务
-/
def check_2a2244430007_5 : Rule := ⟨"市、县（市、区）人民政府", "制定相关政策措施", "扶持、促进农贸市场建设和升级改造", []⟩
theorem rule_2a2244430007_5 (x : Record) :
    review check_2a2244430007_5 x = .missing ↔ gap check_2a2244430007_5 x :=
  missing_iff check_2a2244430007_5 x
example : tests check_2a2244430007_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文节选
第三十六条（节选）　机场、火车站、公路客运站、港口等交通枢纽的所有者、经营者、管理者应当设置巡游车专用候客通道，实行免费开放，并维护现场秩序。
并列三项任务
-/
def check_402b60b11e76_36 : Rule := ⟨"机场、火车站、公路客运站、港口等交通枢纽的所有者、经营者、管理者", "设置巡游车专用候客通道", "实行免费开放", ["并维护现场秩序"]⟩
theorem rule_402b60b11e76_36 (x : Record) :
    review check_402b60b11e76_36 x = .missing ↔ gap check_402b60b11e76_36 x :=
  missing_iff check_402b60b11e76_36 x
example : tests check_402b60b11e76_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南宁市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b683013dd29a1
原文节选
第八条（节选）　市、县（市、区）人民政府应当加强历史文化街区和历史建筑保护人才队伍建设，建立健全修缮技艺传承人和工匠的培训、评价机制。
并列两项任务
-/
def check_341b2698eb44_8 : Rule := ⟨"市、县（市、区）人民政府", "加强历史文化街区和历史建筑保护人才队伍建设", "建立健全修缮技艺传承人和工匠的培训、评价机制", []⟩
theorem rule_341b2698eb44_8 (x : Record) :
    review check_341b2698eb44_8 x = .missing ↔ gap check_341b2698eb44_8 x :=
  missing_iff check_341b2698eb44_8 x
example : tests check_341b2698eb44_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第六十八条（节选）　县（区）人民代表大会常务委员会、乡镇人民代表大会应当协助做好基层立法联系点的日常管理工作，支持辖区内的基层立法联系点开展相关工作。
并列两项任务
-/
def check_1cf7b48db569_68 : Rule := ⟨"县（区）人民代表大会常务委员会、乡镇人民代表大会", "协助做好基层立法联系点的日常管理工作", "支持辖区内的基层立法联系点开展相关工作", []⟩
theorem rule_1cf7b48db569_68 (x : Record) :
    review check_1cf7b48db569_68 x = .missing ↔ gap check_1cf7b48db569_68 x :=
  missing_iff check_1cf7b48db569_68 x
example : tests check_1cf7b48db569_68 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南宁市城市内河湖泊保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01912ae03f537d1d
原文节选
第六条（节选）　市人民政府生态环境、住房和城乡建设、水行政等主管部门应当加强城市内河湖泊水环境监管和水质监测，定期公布水质监测结果。
并列两项任务
-/
def check_fc0bdabb3c50_6 : Rule := ⟨"市人民政府生态环境、住房和城乡建设、水行政等主管部门", "加强城市内河湖泊水环境监管和水质监测", "定期公布水质监测结果", []⟩
theorem rule_fc0bdabb3c50_6 (x : Record) :
    review check_fc0bdabb3c50_6 x = .missing ↔ gap check_fc0bdabb3c50_6 x :=
  missing_iff check_fc0bdabb3c50_6 x
example : tests check_fc0bdabb3c50_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南宁市大王滩国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc53962f0c01
原文节选
第二十四条（节选）　管理机构应当采取措施恢复消落区自然生态，发挥消落区生物隔离带功能和生态屏障作用。
并列两项任务
-/
def check_73f5c7c48a90_24 : Rule := ⟨"管理机构", "采取措施恢复消落区自然生态", "发挥消落区生物隔离带功能和生态屏障作用", []⟩
theorem rule_73f5c7c48a90_24 (x : Record) :
    review check_73f5c7c48a90_24 x = .missing ↔ gap check_73f5c7c48a90_24 x :=
  missing_iff check_73f5c7c48a90_24 x
example : tests check_73f5c7c48a90_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南宁市宾阳炮龙文化保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a25582c8674d0
原文节选
第十四条（节选）　宾阳县人民政府应当推广统一的宾阳炮龙文化宣传标识，推动单位和个人在开展宾阳炮龙文化活动时使用统一的宾阳炮龙文化宣传标识，提升宾阳炮龙文化的影响力。
并列三项任务
-/
def check_b451cc6968c0_14 : Rule := ⟨"宾阳县人民政府", "推广统一的宾阳炮龙文化宣传标识", "推动单位和个人在开展宾阳炮龙文化活动时使用统一的宾阳炮龙文化宣传标识", ["提升宾阳炮龙文化的影响力"]⟩
theorem rule_b451cc6968c0_14 (x : Record) :
    review check_b451cc6968c0_14 x = .missing ↔ gap check_b451cc6968c0_14 x :=
  missing_iff check_b451cc6968c0_14 x
example : tests check_b451cc6968c0_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南宁市宾阳炮龙文化保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a25582c8674d0
原文节选
第十六条（节选）　宾阳县人民政府应当采取项目补贴、资助、奖励等措施，扶持具有宾阳炮龙文化特色的文化产品和文化服务的开发和推广。
并列两项任务
-/
def check_b451cc6968c0_16 : Rule := ⟨"宾阳县人民政府", "采取项目补贴、资助、奖励等措施", "扶持具有宾阳炮龙文化特色的文化产品和文化服务的开发和推广", []⟩
theorem rule_b451cc6968c0_16 (x : Record) :
    review check_b451cc6968c0_16 x = .missing ↔ gap check_b451cc6968c0_16 x :=
  missing_iff check_b451cc6968c0_16 x
example : tests check_b451cc6968c0_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南宁市宾阳炮龙文化保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a25582c8674d0
原文节选
第十九条（节选）　宾阳县人民政府应当制定宾阳炮龙节活动保障方案，组织开展安全管理、交通引导、通信通讯、应急救援等服务保障工作。
并列两项任务
-/
def check_b451cc6968c0_19 : Rule := ⟨"宾阳县人民政府", "制定宾阳炮龙节活动保障方案", "组织开展安全管理、交通引导、通信通讯、应急救援等服务保障工作", []⟩
theorem rule_b451cc6968c0_19 (x : Record) :
    review check_b451cc6968c0_19 x = .missing ↔ gap check_b451cc6968c0_19 x :=
  missing_iff check_b451cc6968c0_19 x
example : tests check_b451cc6968c0_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南宁市居家社区养老服务规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2849f351e27
原文节选
第六条（节选）　市人民政府应当推进居家社区养老服务领域信息化建设，推动养老服务信息与医疗卫生、社会保障、社会救助等信息资源共享；
并列两项任务
-/
def check_ee41caa27c41_6 : Rule := ⟨"市人民政府", "推进居家社区养老服务领域信息化建设", "推动养老服务信息与医疗卫生、社会保障、社会救助等信息资源共享", []⟩
theorem rule_ee41caa27c41_6 (x : Record) :
    review check_ee41caa27c41_6 x = .missing ↔ gap check_ee41caa27c41_6 x :=
  missing_iff check_ee41caa27c41_6 x
example : tests check_ee41caa27c41_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南宁市居家社区养老服务规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2849f351e27
原文节选
第十五条（节选）　市、县（市、区）人民政府应当健全预防、改善和延缓老年认知症工作机制，普及老年认知症早期社区筛查服务，培育专业照护机构，完善转介服务机制。
并列四项任务
-/
def check_ee41caa27c41_15 : Rule := ⟨"市、县（市、区）人民政府", "健全预防、改善和延缓老年认知症工作机制", "普及老年认知症早期社区筛查服务", ["培育专业照护机构", "完善转介服务机制"]⟩
theorem rule_ee41caa27c41_15 (x : Record) :
    review check_ee41caa27c41_15 x = .missing ↔ gap check_ee41caa27c41_15 x :=
  missing_iff check_ee41caa27c41_15 x
example : tests check_ee41caa27c41_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南宁市扬美古镇保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea0181482fc2173ab2
原文节选
第四条（节选）　江南区人民政府应当建立古镇保护管理协调机制，明确古镇保护管理的机构，协调解决古镇保护管理的重大问题。
并列三项任务
-/
def check_7983f969d207_4 : Rule := ⟨"江南区人民政府", "建立古镇保护管理协调机制", "明确古镇保护管理的机构", ["协调解决古镇保护管理的重大问题"]⟩
theorem rule_7983f969d207_4 (x : Record) :
    review check_7983f969d207_4 x = .missing ↔ gap check_7983f969d207_4 x :=
  missing_iff check_7983f969d207_4 x
example : tests check_7983f969d207_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南宁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ade6ac5f50edb
原文节选
第四条（节选）　市、县（区）人民政府应当建立机动车和非道路移动机械排气污染防治工作协调机制，协调处理污染防治工作中的重大问题；
并列两项任务
-/
def check_3e0acf13b01c_4 : Rule := ⟨"市、县（区）人民政府", "建立机动车和非道路移动机械排气污染防治工作协调机制", "协调处理污染防治工作中的重大问题", []⟩
theorem rule_3e0acf13b01c_4 (x : Record) :
    review check_3e0acf13b01c_4 x = .missing ↔ gap check_3e0acf13b01c_4 x :=
  missing_iff check_3e0acf13b01c_4 x
example : tests check_3e0acf13b01c_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南宁市民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845942604d2
原文节选
第十三条（节选）　市、县(区)人民政府应当加大对民族地区职业教育的统筹领导，健全发展职业教育的协调领导机构，制定促进职业教育发展的措施，协调有关部门共同做好发展职业教育的工作。
并列四项任务
-/
def check_e5cc2164df2d_13 : Rule := ⟨"市、县(区)人民政府", "加大对民族地区职业教育的统筹领导", "健全发展职业教育的协调领导机构", ["制定促进职业教育发展的措施", "协调有关部门共同做好发展职业教育的工作"]⟩
theorem rule_e5cc2164df2d_13 (x : Record) :
    review check_e5cc2164df2d_13 x = .missing ↔ gap check_e5cc2164df2d_13 x :=
  missing_iff check_e5cc2164df2d_13 x
example : tests check_e5cc2164df2d_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南宁市民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845942604d2
原文节选
第十六条（节选）　市属中等职业学校应当发挥自身优势，加强对市辖各县民族职业教育的帮助和服务。
并列两项任务
-/
def check_e5cc2164df2d_16 : Rule := ⟨"市属中等职业学校", "发挥自身优势", "加强对市辖各县民族职业教育的帮助和服务", []⟩
theorem rule_e5cc2164df2d_16 (x : Record) :
    review check_e5cc2164df2d_16 x = .missing ↔ gap check_e5cc2164df2d_16 x :=
  missing_iff check_e5cc2164df2d_16 x
example : tests check_e5cc2164df2d_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南宁市民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845942604d2
原文节选
第二十八条（节选）　市、县（区）人民政府应当采取措施，改善贫困、边远的民族地区的教师住房、医疗等福利待遇。
并列两项任务
-/
def check_e5cc2164df2d_28 : Rule := ⟨"市、县（区）人民政府", "采取措施", "改善贫困、边远的民族地区的教师住房、医疗等福利待遇", []⟩
theorem rule_e5cc2164df2d_28 (x : Record) :
    review check_e5cc2164df2d_28 x = .missing ↔ gap check_e5cc2164df2d_28 x :=
  missing_iff check_e5cc2164df2d_28 x
example : tests check_e5cc2164df2d_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南宁市民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845942604d2
原文节选
第二十九条（节选）　市、县（区）人民政府应当制定优惠政策，鼓励和支持符合任职条件的教师及应届大中专毕业生到贫困、边远的民族地区从事教育教学工作。
并列两项任务
-/
def check_e5cc2164df2d_29 : Rule := ⟨"市、县（区）人民政府", "制定优惠政策", "鼓励和支持符合任职条件的教师及应届大中专毕业生到贫困、边远的民族地区从事教育教学工作", []⟩
theorem rule_e5cc2164df2d_29 (x : Record) :
    review check_e5cc2164df2d_29 x = .missing ↔ gap check_e5cc2164df2d_29 x :=
  missing_iff check_e5cc2164df2d_29 x
example : tests check_e5cc2164df2d_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南宁市民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845942604d2
原文节选
第三十二条（节选）　市、县（区）人民政府应当设立民族教育专项资金，扶持民族教育事业发展。
并列两项任务
-/
def check_e5cc2164df2d_32 : Rule := ⟨"市、县（区）人民政府", "设立民族教育专项资金", "扶持民族教育事业发展", []⟩
theorem rule_e5cc2164df2d_32 (x : Record) :
    review check_e5cc2164df2d_32 x = .missing ↔ gap check_e5cc2164df2d_32 x :=
  missing_iff check_e5cc2164df2d_32 x
example : tests check_e5cc2164df2d_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南宁市水土保持若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e5c5ee4039a
原文节选
第三条（节选）　市、县（区）人民政府应当加强对水土保持工作的统一领导，建立和完善水土保持工作协调机制，研究解决水土保持工作中的重大问题。
并列三项任务
-/
def check_760497c8118b_3 : Rule := ⟨"市、县（区）人民政府", "加强对水土保持工作的统一领导", "建立和完善水土保持工作协调机制", ["研究解决水土保持工作中的重大问题"]⟩
theorem rule_760497c8118b_3 (x : Record) :
    review check_760497c8118b_3 x = .missing ↔ gap check_760497c8118b_3 x :=
  missing_iff check_760497c8118b_3 x
example : tests check_760497c8118b_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南宁市水土保持若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e5c5ee4039a
原文节选
第四条（节选）　发展改革部门应当加强政府投资项目审查，指导项目业主将水土保持资金纳入项目概算。
并列两项任务
-/
def check_760497c8118b_4 : Rule := ⟨"发展改革部门", "加强政府投资项目审查", "指导项目业主将水土保持资金纳入项目概算", []⟩
theorem rule_760497c8118b_4 (x : Record) :
    review check_760497c8118b_4 x = .missing ↔ gap check_760497c8118b_4 x :=
  missing_iff check_760497c8118b_4 x
example : tests check_760497c8118b_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南宁市水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baeffbcc32ca4
原文节选
第五条（节选）　市、县（区）人民政府应当加大公共财政对水库建设、管理和保护的投入，落实安全责任，保障水库安全运行。
并列三项任务
-/
def check_1577178cee66_5 : Rule := ⟨"市、县（区）人民政府", "加大公共财政对水库建设、管理和保护的投入", "落实安全责任", ["保障水库安全运行"]⟩
theorem rule_1577178cee66_5 (x : Record) :
    review check_1577178cee66_5 x = .missing ↔ gap check_1577178cee66_5 x :=
  missing_iff check_1577178cee66_5 x
example : tests check_1577178cee66_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南宁市水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baeffbcc32ca4
原文节选
第二十四条（节选）　水库旅游开发单位应当加强安全管理，制定突发事件应急预案，配备专门的安全生产管理人员和安全保障设施。
并列三项任务
-/
def check_1577178cee66_24 : Rule := ⟨"水库旅游开发单位", "加强安全管理", "制定突发事件应急预案", ["配备专门的安全生产管理人员和安全保障设施"]⟩
theorem rule_1577178cee66_24 (x : Record) :
    review check_1577178cee66_24 x = .missing ↔ gap check_1577178cee66_24 x :=
  missing_iff check_1577178cee66_24 x
example : tests check_1577178cee66_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南宁市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
原文节选
第十一条（节选）　市、县（市、区）人民政府以及有关部门应当组织开展多种形式的爱国卫生运动宣传，普及爱国卫生法律、法规和科学知识，提高公民参加爱国卫生运动的意识和能力。
并列三项任务
-/
def check_5c3f6b84805c_11 : Rule := ⟨"市、县（市、区）人民政府以及有关部门", "组织开展多种形式的爱国卫生运动宣传", "普及爱国卫生法律、法规和科学知识", ["提高公民参加爱国卫生运动的意识和能力"]⟩
theorem rule_5c3f6b84805c_11 (x : Record) :
    review check_5c3f6b84805c_11 x = .missing ↔ gap check_5c3f6b84805c_11 x :=
  missing_iff check_5c3f6b84805c_11 x
example : tests check_5c3f6b84805c_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南宁市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
原文节选
第二十五条（节选）　市、县（市、区）卫生健康行政部门应当完善卫生服务体系，健全疾病预防控制网络，加强疾病监测与管理，实施免疫规划，加强老龄人口和妇幼保健，提高居民人均预期寿命和健康水平。
并列六项任务
-/
def check_5c3f6b84805c_25 : Rule := ⟨"市、县（市、区）卫生健康行政部门", "完善卫生服务体系", "健全疾病预防控制网络", ["加强疾病监测与管理", "实施免疫规划", "加强老龄人口和妇幼保健", "提高居民人均预期寿命和健康水平"]⟩
theorem rule_5c3f6b84805c_25 (x : Record) :
    review check_5c3f6b84805c_25 x = .missing ↔ gap check_5c3f6b84805c_25 x :=
  missing_iff check_5c3f6b84805c_25 x
example : tests check_5c3f6b84805c_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b2017499abbff30357
原文节选
第三十七条（节选）　物业服务、旅馆经营、餐饮、旅游等相关行业协会应当制定本行业生活垃圾分类和减量工作方案，引导、督促会员单位参与生活垃圾源头减量活动。
并列两项任务
-/
def check_6a263c1c4962_37 : Rule := ⟨"物业服务、旅馆经营、餐饮、旅游等相关行业协会", "制定本行业生活垃圾分类和减量工作方案", "引导、督促会员单位参与生活垃圾源头减量活动", []⟩
theorem rule_6a263c1c4962_37 (x : Record) :
    review check_6a263c1c4962_37 x = .missing ↔ gap check_6a263c1c4962_37 x :=
  missing_iff check_6a263c1c4962_37 x
example : tests check_6a263c1c4962_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南宁市科技创新促进规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1f6f385814
原文节选
第十五条（节选）　市、县（市、区）人民政府应当建设高水平农业科技创新平台，支持农业科技园区建设，培育壮大农业高新技术企业，实施农业科技重点工程，鼓励和支持现代农业关键核心技术科技攻关以及应用推广，强化科技创新对乡村振兴和农业农村现代化的支撑作用。
并列六项任务
-/
def check_2148dbf131d9_15 : Rule := ⟨"市、县（市、区）人民政府", "建设高水平农业科技创新平台", "支持农业科技园区建设", ["培育壮大农业高新技术企业", "实施农业科技重点工程", "鼓励和支持现代农业关键核心技术科技攻关以及应用推广", "强化科技创新对乡村振兴和农业农村现代化的支撑作用"]⟩
theorem rule_2148dbf131d9_15 (x : Record) :
    review check_2148dbf131d9_15 x = .missing ↔ gap check_2148dbf131d9_15 x :=
  missing_iff check_2148dbf131d9_15 x
example : tests check_2148dbf131d9_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南宁市科技创新促进规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1f6f385814
原文节选
第十六条（节选）　市、县（市、区）人民政府应当加强社会发展领域的科技创新，组织开展资源节约、生态环境保护、卫生健康、中医药、公共安全与防灾减灾、城镇化与城市发展、智慧社会、交通运输等领域技术研究推广，推进各项社会事业协调发展。
并列三项任务
-/
def check_2148dbf131d9_16 : Rule := ⟨"市、县（市、区）人民政府", "加强社会发展领域的科技创新", "组织开展资源节约、生态环境保护、卫生健康、中医药、公共安全与防灾减灾、城镇化与城市发展、智慧社会、交通运输等领域技术研究推广", ["推进各项社会事业协调发展"]⟩
theorem rule_2148dbf131d9_16 (x : Record) :
    review check_2148dbf131d9_16 x = .missing ↔ gap check_2148dbf131d9_16 x :=
  missing_iff check_2148dbf131d9_16 x
example : tests check_2148dbf131d9_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南宁市科技创新促进规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1f6f385814
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当支持探索知识产权共享机制，鼓励和支持专利权人实施专利开放许可，健全专利开放许可信息发布、供需对接、配套服务、激励和规范措施。
并列三项任务
-/
def check_2148dbf131d9_24 : Rule := ⟨"市、县（市、区）人民政府", "支持探索知识产权共享机制", "鼓励和支持专利权人实施专利开放许可", ["健全专利开放许可信息发布、供需对接、配套服务、激励和规范措施"]⟩
theorem rule_2148dbf131d9_24 (x : Record) :
    review check_2148dbf131d9_24 x = .missing ↔ gap check_2148dbf131d9_24 x :=
  missing_iff check_2148dbf131d9_24 x
example : tests check_2148dbf131d9_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南宁市科技创新促进规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1f6f385814
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当建立健全与新技术、新产业、新业态、新模式发展相适应的监管机制，实行包容审慎监管。
并列两项任务
-/
def check_2148dbf131d9_28 : Rule := ⟨"市、县（市、区）人民政府", "建立健全与新技术、新产业、新业态、新模式发展相适应的监管机制", "实行包容审慎监管", []⟩
theorem rule_2148dbf131d9_28 (x : Record) :
    review check_2148dbf131d9_28 x = .missing ↔ gap check_2148dbf131d9_28 x :=
  missing_iff check_2148dbf131d9_28 x
example : tests check_2148dbf131d9_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南宁市西津国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf04d26032cf
原文节选
第五条（节选）　市人民政府、横县人民政府应当建立湿地公园保护协调机制，协调解决保护范围生态环境保护、生态补偿、资金投入及项目建设等重大问题。
并列两项任务
-/
def check_c5f3aacb4d97_5 : Rule := ⟨"市人民政府、横县人民政府", "建立湿地公园保护协调机制", "协调解决保护范围生态环境保护、生态补偿、资金投入及项目建设等重大问题", []⟩
theorem rule_c5f3aacb4d97_5 (x : Record) :
    review check_c5f3aacb4d97_5 x = .missing ↔ gap check_c5f3aacb4d97_5 x :=
  missing_iff check_c5f3aacb4d97_5 x
example : tests check_c5f3aacb4d97_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南宁横州市茉莉花保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e03b3547d05bb
原文节选
第七条（节选）　南宁市人民政府、横州市人民政府应当制定优惠政策，鼓励和支持茉莉花的保护、利用和发展等工作。
并列两项任务
-/
def check_849bde8cc364_7 : Rule := ⟨"南宁市人民政府、横州市人民政府", "制定优惠政策", "鼓励和支持茉莉花的保护、利用和发展等工作", []⟩
theorem rule_849bde8cc364_7 (x : Record) :
    review check_849bde8cc364_7 x = .missing ↔ gap check_849bde8cc364_7 x :=
  missing_iff check_849bde8cc364_7 x
example : tests check_849bde8cc364_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南宁横州市茉莉花保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e03b3547d05bb
原文节选
第二十五条（节选）　南宁市人民政府、横州市人民政府应当加强茉莉花专业人才队伍建设，引进和培养茉莉花种植、生产加工、研发等专业技术人才。
并列两项任务
-/
def check_849bde8cc364_25 : Rule := ⟨"南宁市人民政府、横州市人民政府", "加强茉莉花专业人才队伍建设", "引进和培养茉莉花种植、生产加工、研发等专业技术人才", []⟩
theorem rule_849bde8cc364_25 (x : Record) :
    review check_849bde8cc364_25 x = .missing ↔ gap check_849bde8cc364_25 x :=
  missing_iff check_849bde8cc364_25 x
example : tests check_849bde8cc364_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
