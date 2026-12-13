import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《太原市关于集会游行示威的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287832ad3608
原文节选
第十七条（节选）　游行示威队伍在下列地点不得停留:（一）交叉路口、铁道路口、桥梁、隧道；（二）电车、汽车停车站、消防队门前、医院门前；（三）人民警察现场负责人认为不宜停留的地段。
连续编号分项核对·列举禁令的行为命中
-/
def check_833d1365f39a_17 : Rule :=
  ⟨"游行示威队伍在下列地点不得停留:", .prohibited, ["交叉路口、铁道路口、桥梁、隧道", "电车、汽车停车站、消防队门前、医院门前", "人民警察现场负责人认为不宜停留的地段"]⟩
theorem rule_833d1365f39a_17 (e : Evidence) :
    confirmed check_833d1365f39a_17 e = true ↔ e.sameCase = true ∧ e.common check_833d1365f39a_17.head = .yes ∧
      (∃ s ∈ check_833d1365f39a_17.items, matched check_833d1365f39a_17 e s = true) ∧
      (requiresAll check_833d1365f39a_17.mode = true → ∀ s ∈ check_833d1365f39a_17.items, accounted check_833d1365f39a_17 e s = true) :=
  confirmed_iff check_833d1365f39a_17 e
set_option maxRecDepth 4096 in
example : tests check_833d1365f39a_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《太原市农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128170abc57a6
原文节选
第二十九条（节选）　农民专业合作社从事下列活动，有关部门应当给予支持和优惠：（一）种植业、养殖业，其产前、产中、产后等各个环节用电，执行农业生产电价；（二）按照国家和省的有关规定优先发放鲜活农产品“绿色通道”通行证，减免车辆通行费，跨区作业的农业机械免收道路通行费；（三）申请办理环境影响评价的，开辟绿色通道，减免相关费用；（四）申请办理卫生许可证、健康证等相关证件及卫生场所检测，减免相关费用；（五）自产粮食销售、储存、运输、加工等经营活动，不需要办理粮食经营许可证；（六）申请办理组织机构代码证及年检，减免相关费用；（七）金融机构对农民专业合作社信用等级评估，减免相关费用。
连续编号分项核对·列举事项的分项归属
-/
def check_e843eefbe43f_29 : Rule :=
  ⟨"农民专业合作社从事下列活动，有关部门应当给予支持和优惠：", .candidate, ["种植业、养殖业，其产前、产中、产后等各个环节用电，执行农业生产电价", "按照国家和省的有关规定优先发放鲜活农产品“绿色通道”通行证，减免车辆通行费，跨区作业的农业机械免收道路通行费", "申请办理环境影响评价的，开辟绿色通道，减免相关费用", "申请办理卫生许可证、健康证等相关证件及卫生场所检测，减免相关费用", "自产粮食销售、储存、运输、加工等经营活动，不需要办理粮食经营许可证", "申请办理组织机构代码证及年检，减免相关费用", "金融机构对农民专业合作社信用等级评估，减免相关费用"]⟩
theorem rule_e843eefbe43f_29 (e : Evidence) :
    confirmed check_e843eefbe43f_29 e = true ↔ e.sameCase = true ∧ e.common check_e843eefbe43f_29.head = .yes ∧
      (∃ s ∈ check_e843eefbe43f_29.items, matched check_e843eefbe43f_29 e s = true) ∧
      (requiresAll check_e843eefbe43f_29.mode = true → ∀ s ∈ check_e843eefbe43f_29.items, accounted check_e843eefbe43f_29 e s = true) :=
  confirmed_iff check_e843eefbe43f_29 e
set_option maxRecDepth 4096 in
example : tests check_e843eefbe43f_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《太原市区（市）人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281375755405
原文节选
第三条（节选）　街道工作委员会履行以下职责：（一）宣传宪法、法律、行政法规、地方性法规和上级人民代表大会及其常务委员会的决议、决定，会同有关部门抓好基层民主和法制建设；（二）按照区（市）人民代表大会常务委员会的工作计划和部署，组织辖区内的区（市）人民代表大会代表开展视察活动、执法检查和评议工作；（三）联系辖区内的区（市）人民代表大会代表和上级人民代表大会代表，接待代表的来访，反映代表的意见和要求，督促街道办事处及有关单位认真办理代表提出的建议、批评和意见；（四）组织和指导代表小组进行学习，开展活动，联系选民，反映人民群众的意见和要求；（五）对街道办事处和区（市）人民政府所属部门派驻街道的工作机构的工作，提出意见和建议；（六）对辖区内经济建设、社会治安、社会保障和人民群众关心的问题进行调查研究，向区（市）人民代表大会常务委员会和有关部门反映情况，提出意见和建议；（七）指导城市居民委员会和村民委员会依照《中华人民共和国城市居民委员会组织法》、《中华人民共和国村民委员会组织法》与《山西省实施〈中华人民共和国城市居民委员会组织法〉办法》、《山西省实施〈中华人民共和国村民委员会组织法〉办法》开展自治活动；（八）在区(市)人民代表大会常务委员会和选举委员会的领导下，承办辖区内区（市）人民代表大会代表选举的有关工作；（九）办理区（市）人民代表大会常务委员会及其主任会议交办的有关事项。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_88cca4dc22a5_3 : Rule :=
  ⟨"街道工作委员会履行以下职责：", .role, ["宣传宪法、法律、行政法规、地方性法规和上级人民代表大会及其常务委员会的决议、决定，会同有关部门抓好基层民主和法制建设", "按照区（市）人民代表大会常务委员会的工作计划和部署，组织辖区内的区（市）人民代表大会代表开展视察活动、执法检查和评议工作", "联系辖区内的区（市）人民代表大会代表和上级人民代表大会代表，接待代表的来访，反映代表的意见和要求，督促街道办事处及有关单位认真办理代表提出的建议、批评和意见", "组织和指导代表小组进行学习，开展活动，联系选民，反映人民群众的意见和要求", "对街道办事处和区（市）人民政府所属部门派驻街道的工作机构的工作，提出意见和建议", "对辖区内经济建设、社会治安、社会保障和人民群众关心的问题进行调查研究，向区（市）人民代表大会常务委员会和有关部门反映情况，提出意见和建议", "指导城市居民委员会和村民委员会依照《中华人民共和国城市居民委员会组织法》、《中华人民共和国村民委员会组织法》与《山西省实施〈中华人民共和国城市居民委员会组织法〉办法》、《山西省实施〈中华人民共和国村民委员会组织法〉办法》开展自治活动", "在区(市)人民代表大会常务委员会和选举委员会的领导下，承办辖区内区（市）人民代表大会代表选举的有关工作", "办理区（市）人民代表大会常务委员会及其主任会议交办的有关事项"]⟩
theorem rule_88cca4dc22a5_3 (e : Evidence) :
    confirmed check_88cca4dc22a5_3 e = true ↔ e.sameCase = true ∧ e.common check_88cca4dc22a5_3.head = .yes ∧
      (∃ s ∈ check_88cca4dc22a5_3.items, matched check_88cca4dc22a5_3 e s = true) ∧
      (requiresAll check_88cca4dc22a5_3.mode = true → ∀ s ∈ check_88cca4dc22a5_3.items, accounted check_88cca4dc22a5_3 e s = true) :=
  confirmed_iff check_88cca4dc22a5_3 e
set_option maxRecDepth 4096 in
example : tests check_88cca4dc22a5_3 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《太原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e3462fef
原文节选
第十五条（节选）　供热设施维修、养护责任按下列规定划分：（一）热源单位厂区内的供热设施由热源单位负责维修、养护；（二）实行间接供热的供热设施，从热源厂出墙一米至供热单位所属热力站出墙一米，由供热单位负责维修、养护；热力站出墙一米至热用户室外即二次管网、庭院网，有单位的由单位负责维修、养护，无单位的由供热单位维修、养护或者由政府责成有关方面维修、养护；（三）实行直接供热的供热设施由供热单位负责维修、养护；（四）居民热用户室内的供热设施由居民维修、养护。
连续编号分项核对·列举事项的分项归属
-/
def check_0d7fe684ef23_15 : Rule :=
  ⟨"供热设施维修、养护责任按下列规定划分：", .candidate, ["热源单位厂区内的供热设施由热源单位负责维修、养护", "实行间接供热的供热设施，从热源厂出墙一米至供热单位所属热力站出墙一米，由供热单位负责维修、养护；热力站出墙一米至热用户室外即二次管网、庭院网，有单位的由单位负责维修、养护，无单位的由供热单位维修、养护或者由政府责成有关方面维修、养护", "实行直接供热的供热设施由供热单位负责维修、养护", "居民热用户室内的供热设施由居民维修、养护"]⟩
theorem rule_0d7fe684ef23_15 (e : Evidence) :
    confirmed check_0d7fe684ef23_15 e = true ↔ e.sameCase = true ∧ e.common check_0d7fe684ef23_15.head = .yes ∧
      (∃ s ∈ check_0d7fe684ef23_15.items, matched check_0d7fe684ef23_15 e s = true) ∧
      (requiresAll check_0d7fe684ef23_15.mode = true → ∀ s ∈ check_0d7fe684ef23_15.items, accounted check_0d7fe684ef23_15 e s = true) :=
  confirmed_iff check_0d7fe684ef23_15 e
set_option maxRecDepth 4096 in
example : tests check_0d7fe684ef23_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第四十二条（节选）　综合管廊的建成区域，已经预留管线位置的，除有以下情况外，市城市管理主管部门不得批准地下管线产权单位或者管理单位挖掘道路建设管线：（一）因技术要求不符，无法纳入综合管廊的管线；（二）综合管廊与外部用户的连接管线。
连续编号分项核对·列举禁令的行为命中
-/
def check_95e8e9156565_42 : Rule :=
  ⟨"综合管廊的建成区域，已经预留管线位置的，除有以下情况外，市城市管理主管部门不得批准地下管线产权单位或者管理单位挖掘道路建设管线：", .prohibited, ["因技术要求不符，无法纳入综合管廊的管线", "综合管廊与外部用户的连接管线"]⟩
theorem rule_95e8e9156565_42 (e : Evidence) :
    confirmed check_95e8e9156565_42 e = true ↔ e.sameCase = true ∧ e.common check_95e8e9156565_42.head = .yes ∧
      (∃ s ∈ check_95e8e9156565_42.items, matched check_95e8e9156565_42 e s = true) ∧
      (requiresAll check_95e8e9156565_42.mode = true → ∀ s ∈ check_95e8e9156565_42.items, accounted check_95e8e9156565_42 e s = true) :=
  confirmed_iff check_95e8e9156565_42 e
set_option maxRecDepth 4096 in
example : tests check_95e8e9156565_42 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
原文节选
第四十七条（节选）　对未取得建设工程规划许可证或者违反建设工程规划许可证内容的建设项目，规划主管部门按照下列规定进行处罚：（一）严重影响城市规划的，责令停止建设，限期拆除或者没收违法建筑物、构筑物和其他设施；（二）影响城市规划，尚可采取改正措施的，责令限期改正，并处违法建设工程总造价百分之五至百分之十五的罚款。
连续编号分项核对·列举事项的分项归属
-/
def check_177735afc76c_47 : Rule :=
  ⟨"对未取得建设工程规划许可证或者违反建设工程规划许可证内容的建设项目，规划主管部门按照下列规定进行处罚：", .candidate, ["严重影响城市规划的，责令停止建设，限期拆除或者没收违法建筑物、构筑物和其他设施", "影响城市规划，尚可采取改正措施的，责令限期改正，并处违法建设工程总造价百分之五至百分之十五的罚款"]⟩
theorem rule_177735afc76c_47 (e : Evidence) :
    confirmed check_177735afc76c_47 e = true ↔ e.sameCase = true ∧ e.common check_177735afc76c_47.head = .yes ∧
      (∃ s ∈ check_177735afc76c_47.items, matched check_177735afc76c_47 e s = true) ∧
      (requiresAll check_177735afc76c_47.mode = true → ∀ s ∈ check_177735afc76c_47.items, accounted check_177735afc76c_47 e s = true) :=
  confirmed_iff check_177735afc76c_47 e
set_option maxRecDepth 4096 in
example : tests check_177735afc76c_47 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《太原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b57490095
原文节选
第十条（节选）　公民应当遵守法律法规、社会公德、文明礼仪等行为规范，倡导下列文明行为：（一）遵守公共礼仪，在公共场所着装整洁，轻声接打电话，言行举止文明；（二）节约水、粮食、电力、燃油、天然气等资源，减少使用塑料购物袋、一次性餐具、一次性洗浴用具等，减少废气、废水、固体废弃物等各类污染物排放，保护生态环境；（三）文明节庆、文明办理婚丧事宜、文明祭扫；（四）使用电梯时先下后上，使用自动扶梯时依次有序，等候服务时依次排队，乘坐公共交通工具自觉排队，先下后上，主动为特需乘客让座；（五）遵循文明旅游规范，服从景区景点引导、管理，爱护文物古迹，尊重当地宗教信仰、文化传统、风俗习惯；（六）做文明观众，在纪念馆、博物馆、图书馆、美术馆、体育馆、影剧院等公共场馆，遵守场馆管理规定、秩序和礼仪规范；（七）文明就医，尊重医务人员，配合开展诊疗活动，通过合法途径处理医疗纠纷；（八）建设文明家庭，培育良好家风，家庭成员做到尊老爱幼、男女平等、相互尊重、相互帮助、平等相待；（九）助残、助老、助学、助医、救孤、济困；（十）自觉遵守居民公约、业主公约和其他相关规定，积极参与楼院、社区的绿化、美化、净化活动；（十一）自觉遵守互联网租赁自行车服务协议约定，规范用车、文明骑行、有序停放；（十二）国家倡导的其他文明行为。
连续编号分项核对·列举事项的分项归属
-/
def check_d817394c7037_10 : Rule :=
  ⟨"公民应当遵守法律法规、社会公德、文明礼仪等行为规范，倡导下列文明行为：", .candidate, ["遵守公共礼仪，在公共场所着装整洁，轻声接打电话，言行举止文明", "节约水、粮食、电力、燃油、天然气等资源，减少使用塑料购物袋、一次性餐具、一次性洗浴用具等，减少废气、废水、固体废弃物等各类污染物排放，保护生态环境", "文明节庆、文明办理婚丧事宜、文明祭扫", "使用电梯时先下后上，使用自动扶梯时依次有序，等候服务时依次排队，乘坐公共交通工具自觉排队，先下后上，主动为特需乘客让座", "遵循文明旅游规范，服从景区景点引导、管理，爱护文物古迹，尊重当地宗教信仰、文化传统、风俗习惯", "做文明观众，在纪念馆、博物馆、图书馆、美术馆、体育馆、影剧院等公共场馆，遵守场馆管理规定、秩序和礼仪规范", "文明就医，尊重医务人员，配合开展诊疗活动，通过合法途径处理医疗纠纷", "建设文明家庭，培育良好家风，家庭成员做到尊老爱幼、男女平等、相互尊重、相互帮助、平等相待", "助残、助老、助学、助医、救孤、济困", "自觉遵守居民公约、业主公约和其他相关规定，积极参与楼院、社区的绿化、美化、净化活动", "自觉遵守互联网租赁自行车服务协议约定，规范用车、文明骑行、有序停放", "国家倡导的其他文明行为"]⟩
theorem rule_d817394c7037_10 (e : Evidence) :
    confirmed check_d817394c7037_10 e = true ↔ e.sameCase = true ∧ e.common check_d817394c7037_10.head = .yes ∧
      (∃ s ∈ check_d817394c7037_10.items, matched check_d817394c7037_10 e s = true) ∧
      (requiresAll check_d817394c7037_10.mode = true → ∀ s ∈ check_d817394c7037_10.items, accounted check_d817394c7037_10 e s = true) :=
  confirmed_iff check_d817394c7037_10 e
set_option maxRecDepth 4096 in
example : tests check_d817394c7037_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《太原市森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc
原文节选
第三十五条（节选）　护林员职责：（一）宣传森林防火法律、法规和有关规定；（二）执行入山、巡山森林防火管理制度；（三）巡护责任区内的森林、林木；（四）报告火情；（五）制止违章用火行为；（六）协助调查森林火灾情况；（七）法律法规规定的其他职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_79e935a19015_35 : Rule :=
  ⟨"护林员职责：", .role, ["宣传森林防火法律、法规和有关规定", "执行入山、巡山森林防火管理制度", "巡护责任区内的森林、林木", "报告火情", "制止违章用火行为", "协助调查森林火灾情况", "法律法规规定的其他职责"]⟩
theorem rule_79e935a19015_35 (e : Evidence) :
    confirmed check_79e935a19015_35 e = true ↔ e.sameCase = true ∧ e.common check_79e935a19015_35.head = .yes ∧
      (∃ s ∈ check_79e935a19015_35.items, matched check_79e935a19015_35 e s = true) ∧
      (requiresAll check_79e935a19015_35.mode = true → ∀ s ∈ check_79e935a19015_35.items, accounted check_79e935a19015_35 e s = true) :=
  confirmed_iff check_79e935a19015_35 e
set_option maxRecDepth 4096 in
example : tests check_79e935a19015_35 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《太原市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c5ce35d83
原文节选
第十三条（节选）　法律援助的方式：（一）提供法律咨询、法律意见、代拟法律文书；（二）刑事案件的辩护、代理及其他法律帮助；（三）民事诉讼代理、行政诉讼代理；（四）劳动争议仲裁代理、行政复议和其他非诉讼法律事务代理；（五）办理公证证明、司法鉴定；（六）法律、法规、规章规定的其他法律援助方式。
连续编号分项核对·列举事项的分项归属
-/
def check_7b021c09fea8_13 : Rule :=
  ⟨"法律援助的方式：", .candidate, ["提供法律咨询、法律意见、代拟法律文书", "刑事案件的辩护、代理及其他法律帮助", "民事诉讼代理、行政诉讼代理", "劳动争议仲裁代理、行政复议和其他非诉讼法律事务代理", "办理公证证明、司法鉴定", "法律、法规、规章规定的其他法律援助方式"]⟩
theorem rule_7b021c09fea8_13 (e : Evidence) :
    confirmed check_7b021c09fea8_13 e = true ↔ e.sameCase = true ∧ e.common check_7b021c09fea8_13.head = .yes ∧
      (∃ s ∈ check_7b021c09fea8_13.items, matched check_7b021c09fea8_13 e s = true) ∧
      (requiresAll check_7b021c09fea8_13.mode = true → ∀ s ∈ check_7b021c09fea8_13.items, accounted check_7b021c09fea8_13 e s = true) :=
  confirmed_iff check_7b021c09fea8_13 e
set_option maxRecDepth 4096 in
example : tests check_7b021c09fea8_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《太原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a1649e1560
原文节选
第二十六条（节选）　生活垃圾分类管理责任人应当按照下列规定确定：（一）党政机关、企业事业单位、群团组织等单位的办公管理区域和自管住宅区，本单位为责任人；（二）实行物业管理服务的住宅区，物业服务企业为责任人；未实行物业管理服务的住宅区，居民委员会为责任人；（三）集贸市场、商场、宾馆、酒店、商铺等经营场所，经营管理单位为责任人；（四）机场、车站、公交站场、文化场馆、体育场馆、公园、河湖水域、旅游景点等场所，管理单位为责任人；（五）建设工程的施工现场，施工单位为责任人；（六）公路、城市道路以及人行过街通道等附属设施，清扫保洁单位为责任人；（七）农村地区，村（居）民委员会为责任人；（八）其他不能确定生活垃圾分类管理责任人的，所在地乡（镇）人民政府、街道办事处为责任人。
连续编号分项核对·列举事项的分项归属
-/
def check_785c70d9d9af_26 : Rule :=
  ⟨"生活垃圾分类管理责任人应当按照下列规定确定：", .candidate, ["党政机关、企业事业单位、群团组织等单位的办公管理区域和自管住宅区，本单位为责任人", "实行物业管理服务的住宅区，物业服务企业为责任人；未实行物业管理服务的住宅区，居民委员会为责任人", "集贸市场、商场、宾馆、酒店、商铺等经营场所，经营管理单位为责任人", "机场、车站、公交站场、文化场馆、体育场馆、公园、河湖水域、旅游景点等场所，管理单位为责任人", "建设工程的施工现场，施工单位为责任人", "公路、城市道路以及人行过街通道等附属设施，清扫保洁单位为责任人", "农村地区，村（居）民委员会为责任人", "其他不能确定生活垃圾分类管理责任人的，所在地乡（镇）人民政府、街道办事处为责任人"]⟩
theorem rule_785c70d9d9af_26 (e : Evidence) :
    confirmed check_785c70d9d9af_26 e = true ↔ e.sameCase = true ∧ e.common check_785c70d9d9af_26.head = .yes ∧
      (∃ s ∈ check_785c70d9d9af_26.items, matched check_785c70d9d9af_26 e s = true) ∧
      (requiresAll check_785c70d9d9af_26.mode = true → ∀ s ∈ check_785c70d9d9af_26.items, accounted check_785c70d9d9af_26 e s = true) :=
  confirmed_iff check_785c70d9d9af_26 e
set_option maxRecDepth 4096 in
example : tests check_785c70d9d9af_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《太原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a1649e1560
原文节选
第二十七条（节选）　生活垃圾分类管理责任人负责以下工作：（一）建立责任区内生活垃圾分类投放日常管理制度，公告不同类别生活垃圾的投放时间、投放地点、投放方式等；（二）在责任区内进行生活垃圾分类宣传，对生活垃圾分类投放活动进行指导；（三）监督检查责任区内生活垃圾分类投放情况，纠正不符合生活垃圾分类投放要求的行为；（四）保持收集容器完好及周边环境整洁；（五）除可回收物可以直接交售外，有害垃圾、厨余垃圾和其他垃圾应当移交给有资质的运输单位进行收运；（六）建立管理台账，记录生活垃圾的种类、运输者、去向等情况，留存备查；（七）法律法规规定的其他工作。
连续编号分项核对·列举事项的分项归属
-/
def check_785c70d9d9af_27 : Rule :=
  ⟨"生活垃圾分类管理责任人负责以下工作：", .candidate, ["建立责任区内生活垃圾分类投放日常管理制度，公告不同类别生活垃圾的投放时间、投放地点、投放方式等", "在责任区内进行生活垃圾分类宣传，对生活垃圾分类投放活动进行指导", "监督检查责任区内生活垃圾分类投放情况，纠正不符合生活垃圾分类投放要求的行为", "保持收集容器完好及周边环境整洁", "除可回收物可以直接交售外，有害垃圾、厨余垃圾和其他垃圾应当移交给有资质的运输单位进行收运", "建立管理台账，记录生活垃圾的种类、运输者、去向等情况，留存备查", "法律法规规定的其他工作"]⟩
theorem rule_785c70d9d9af_27 (e : Evidence) :
    confirmed check_785c70d9d9af_27 e = true ↔ e.sameCase = true ∧ e.common check_785c70d9d9af_27.head = .yes ∧
      (∃ s ∈ check_785c70d9d9af_27.items, matched check_785c70d9d9af_27 e s = true) ∧
      (requiresAll check_785c70d9d9af_27.mode = true → ∀ s ∈ check_785c70d9d9af_27.items, accounted check_785c70d9d9af_27 e s = true) :=
  confirmed_iff check_785c70d9d9af_27 e
set_option maxRecDepth 4096 in
example : tests check_785c70d9d9af_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《太原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a1649e1560
原文节选
第三十八条（节选）　违反本条例规定，有下列情形之一的，由市容环境卫生管理机构或者有关部门依法将相关信息纳入社会信用信息共享平台：（一）违反生活垃圾分类有关规定且拒不改正的；（二）阻碍执法部门履行职责的；（三）打击、报复投诉举报人的；（四）法律、法规规定的其他情形。
连续编号分项核对·择一事由的触发
-/
def check_785c70d9d9af_38 : Rule :=
  ⟨"违反本条例规定，有下列情形之一的，由市容环境卫生管理机构或者有关部门依法将相关信息纳入社会信用信息共享平台：", .reason, ["违反生活垃圾分类有关规定且拒不改正的", "阻碍执法部门履行职责的", "打击、报复投诉举报人的", "法律、法规规定的其他情形"]⟩
theorem rule_785c70d9d9af_38 (e : Evidence) :
    confirmed check_785c70d9d9af_38 e = true ↔ e.sameCase = true ∧ e.common check_785c70d9d9af_38.head = .yes ∧
      (∃ s ∈ check_785c70d9d9af_38.items, matched check_785c70d9d9af_38 e s = true) ∧
      (requiresAll check_785c70d9d9af_38.mode = true → ∀ s ∈ check_785c70d9d9af_38.items, accounted check_785c70d9d9af_38 e s = true) :=
  confirmed_iff check_785c70d9d9af_38 e
set_option maxRecDepth 4096 in
example : tests check_785c70d9d9af_38 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《太原市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ac8256dbb
原文节选
第四十一条（节选）　违反本条例规定，驾驶电动自行车有下列情形之一的，由公安机关交通管理部门处五十元罚款：（一）醉酒驾驶的；（二）驾驶拼装、改装、加装等改变电动自行车外形结构影响车辆安全行驶的；（三）驾驶电动自行车超速行驶的；（四）故意遮挡、污损号牌的；（五）在城市快速路行驶的；（六）驾驶未依法办理登记上牌的电动自行车上道路行驶的；（七）逆向行驶或者不按规定掉头的；（八）使用其他电动自行车号牌和行驶证的；（九）使用伪造、变造电动自行车号牌和行驶证的。
连续编号分项核对·择一事由的触发
-/
def check_034014c7c57e_41 : Rule :=
  ⟨"违反本条例规定，驾驶电动自行车有下列情形之一的，由公安机关交通管理部门处五十元罚款：", .reason, ["醉酒驾驶的", "驾驶拼装、改装、加装等改变电动自行车外形结构影响车辆安全行驶的", "驾驶电动自行车超速行驶的", "故意遮挡、污损号牌的", "在城市快速路行驶的", "驾驶未依法办理登记上牌的电动自行车上道路行驶的", "逆向行驶或者不按规定掉头的", "使用其他电动自行车号牌和行驶证的", "使用伪造、变造电动自行车号牌和行驶证的"]⟩
theorem rule_034014c7c57e_41 (e : Evidence) :
    confirmed check_034014c7c57e_41 e = true ↔ e.sameCase = true ∧ e.common check_034014c7c57e_41.head = .yes ∧
      (∃ s ∈ check_034014c7c57e_41.items, matched check_034014c7c57e_41 e s = true) ∧
      (requiresAll check_034014c7c57e_41.mode = true → ∀ s ∈ check_034014c7c57e_41.items, accounted check_034014c7c57e_41 e s = true) :=
  confirmed_iff check_034014c7c57e_41 e
set_option maxRecDepth 4096 in
example : tests check_034014c7c57e_41 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《太原市老年人权益保障办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e815501695b22d53b3853
原文节选
第三十条（节选）　老年人可以享受下列优待：(一)乘坐公路、铁路、民航等交通运输工具优先买票、托运行李、进出站(港)；(二)进行婚姻登记免收工本费；(三)就医挂号、化验、检查、交费、取药、住院优先；(四)进入本市国有及国有控股的旅游景区免头道门票，进入其他旅游景区享受头道门票半价优惠;(五)免费进入公园、公共图书馆、文化馆、博物馆、美术馆、科技馆、纪念馆、纪念性陵园等公共文化设施;(六)免费使用公共厕所;(七)免除乡村公益事业的劳务和出资义务;(八)因合法权益受到侵害提起诉讼，交纳诉讼费确有困难的，可以缓交、减交或者免交；符合法律援助条件的，优先获得法律援助；（九）法律、法规规定的其他优待事项。
连续编号分项核对·列举事项的分项归属
-/
def check_8a3ff8ccc4bd_30 : Rule :=
  ⟨"老年人可以享受下列优待：", .candidate, ["乘坐公路、铁路、民航等交通运输工具优先买票、托运行李、进出站(港)", "进行婚姻登记免收工本费", "就医挂号、化验、检查、交费、取药、住院优先", "进入本市国有及国有控股的旅游景区免头道门票，进入其他旅游景区享受头道门票半价优惠", "免费进入公园、公共图书馆、文化馆、博物馆、美术馆、科技馆、纪念馆、纪念性陵园等公共文化设施", "免费使用公共厕所", "免除乡村公益事业的劳务和出资义务", "因合法权益受到侵害提起诉讼，交纳诉讼费确有困难的，可以缓交、减交或者免交；符合法律援助条件的，优先获得法律援助", "法律、法规规定的其他优待事项"]⟩
theorem rule_8a3ff8ccc4bd_30 (e : Evidence) :
    confirmed check_8a3ff8ccc4bd_30 e = true ↔ e.sameCase = true ∧ e.common check_8a3ff8ccc4bd_30.head = .yes ∧
      (∃ s ∈ check_8a3ff8ccc4bd_30.items, matched check_8a3ff8ccc4bd_30 e s = true) ∧
      (requiresAll check_8a3ff8ccc4bd_30.mode = true → ∀ s ∈ check_8a3ff8ccc4bd_30.items, accounted check_8a3ff8ccc4bd_30 e s = true) :=
  confirmed_iff check_8a3ff8ccc4bd_30 e
set_option maxRecDepth 4096 in
example : tests check_8a3ff8ccc4bd_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第四十一条（节选）　有下列情形之一的，公安机关交通管理部门可以设置时段性道路停车泊位：（一）停车泊位与停车需求矛盾突出的住宅小区，其周边道路具备夜间等时段性停车条件的;（二）停车需求集中但现有停车资源无法满足的中小学、幼儿园和医院，其周边道路条件允许的;（三）夜间停车需求集中但现有停车资源无法满足的商业街区，其周边道路条件允许的;（四）停车资源严重不足区域的人行道范围内，条件允许且不影响行人正常行走的；（五）时段性临时停车需求突出的路段，可以设置禁止长时停车泊位。
连续编号分项核对·择一事由的触发
-/
def check_58a46af76686_41 : Rule :=
  ⟨"有下列情形之一的，公安机关交通管理部门可以设置时段性道路停车泊位：", .reason, ["停车泊位与停车需求矛盾突出的住宅小区，其周边道路具备夜间等时段性停车条件的", "停车需求集中但现有停车资源无法满足的中小学、幼儿园和医院，其周边道路条件允许的", "夜间停车需求集中但现有停车资源无法满足的商业街区，其周边道路条件允许的", "停车资源严重不足区域的人行道范围内，条件允许且不影响行人正常行走的", "时段性临时停车需求突出的路段，可以设置禁止长时停车泊位"]⟩
theorem rule_58a46af76686_41 (e : Evidence) :
    confirmed check_58a46af76686_41 e = true ↔ e.sameCase = true ∧ e.common check_58a46af76686_41.head = .yes ∧
      (∃ s ∈ check_58a46af76686_41.items, matched check_58a46af76686_41 e s = true) ∧
      (requiresAll check_58a46af76686_41.mode = true → ∀ s ∈ check_58a46af76686_41.items, accounted check_58a46af76686_41 e s = true) :=
  confirmed_iff check_58a46af76686_41 e
set_option maxRecDepth 4096 in
example : tests check_58a46af76686_41 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
