import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c883d90
原文节选
第六条（节选）　综合规划按下列规定进行编制：（一）黄河、辽河、嫩江内蒙古段重要一级支流及自治区重要湖泊的综合规划，由自治区人民政府水行政主管部门会同同级有关部门和有关人民政府编制，报自治区人民政府批准，并报国务院水行政主管部门备案；（二）自治区内跨行政区域的流域、区域综合规划，由共同的上一级人民政府水行政主管部门会同同级有关部门和江河、湖泊所在地的人民政府编制，报本级人民政府批准，并报负责编制规划的上一级水行政主管部门备案；（三）其他江河、湖泊的流域、区域综合规划，由江河、湖泊所在地的旗县级人民政府水行政主管部门会同同级有关部门编制，报本级人民政府批准，并报上一级水行政主管部门备案。
按项核对办理规定
-/
def check_f3810f119ebd_6 : Rule :=
  ⟨"综合规划按下列规定进行编制：", .standard, ["黄河、辽河、嫩江内蒙古段重要一级支流及自治区重要湖泊的综合规划，由自治区人民政府水行政主管部门会同同级有关部门和有关人民政府编制，报自治区人民政府批准，并报国务院水行政主管部门备案", "自治区内跨行政区域的流域、区域综合规划，由共同的上一级人民政府水行政主管部门会同同级有关部门和江河、湖泊所在地的人民政府编制，报本级人民政府批准，并报负责编制规划的上一级水行政主管部门备案", "其他江河、湖泊的流域、区域综合规划，由江河、湖泊所在地的旗县级人民政府水行政主管部门会同同级有关部门编制，报本级人民政府批准，并报上一级水行政主管部门备案"]⟩
theorem rule_f3810f119ebd_6 (i : Nat) (e : Evidence) :
    review check_f3810f119ebd_6 i e = positive check_f3810f119ebd_6.mode ↔
    e.scope check_f3810f119ebd_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f3810f119ebd_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f3810f119ebd_6 i e
example : tests check_f3810f119ebd_6 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国行政复议法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909123cdf572f4
原文节选
第二十四条（节选）　行政复议机构应当依照以下程序组织听证：（一）核对当事人身份，告知当事人权利、义务；（二）当事人陈述事实、理由和依据；（三）当事人举证、质证；（四）听证主持人、听证员询问；（五）当事人辩论；（六）当事人最后陈述。
按项核对办理要求
-/
def check_87f5d04844de_24 : Rule :=
  ⟨"行政复议机构应当依照以下程序组织听证：", .duty, ["核对当事人身份，告知当事人权利、义务", "当事人陈述事实、理由和依据", "当事人举证、质证", "听证主持人、听证员询问", "当事人辩论", "当事人最后陈述"]⟩
theorem rule_87f5d04844de_24 (i : Nat) (e : Evidence) :
    review check_87f5d04844de_24 i e = positive check_87f5d04844de_24.mode ↔
    e.scope check_87f5d04844de_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_87f5d04844de_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_87f5d04844de_24 i e
example : tests check_87f5d04844de_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《内蒙古自治区就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b50e301d94b58
原文节选
第十三条（节选）　旗县级以上人民政府鼓励企业增加就业岗位，扶持失业人员和残疾人就业，对下列企业、人员依法给予税费优惠：（一）吸纳符合国家规定条件失业人员达到规定要求的企业；（二）失业人员创办的中小微企业；（三）安置残疾人员达到规定比例或者集中使用残疾人的企业；（四）从事个体经营的符合国家规定条件的失业人员；（五）从事个体经营的残疾人；（六）按照规定给予税费优惠的其他企业、人员。
按项核对政策支持
-/
def check_2f69495977ac_13 : Rule :=
  ⟨"旗县级以上人民政府鼓励企业增加就业岗位，扶持失业人员和残疾人就业，对下列企业、人员依法给予税费优惠：", .support, ["吸纳符合国家规定条件失业人员达到规定要求的企业", "失业人员创办的中小微企业", "安置残疾人员达到规定比例或者集中使用残疾人的企业", "从事个体经营的符合国家规定条件的失业人员", "从事个体经营的残疾人", "按照规定给予税费优惠的其他企业、人员"]⟩
theorem rule_2f69495977ac_13 (i : Nat) (e : Evidence) :
    review check_2f69495977ac_13 i e = positive check_2f69495977ac_13.mode ↔
    e.scope check_2f69495977ac_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2f69495977ac_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2f69495977ac_13 i e
example : tests check_2f69495977ac_13 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《内蒙古自治区引绰济辽工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1957aee30cb
原文节选
第十一条（节选）　引绰济辽工程保护范围按照下列原则划定：（一）文得根水利枢纽大坝为从管理范围边线向下游延伸至一千米以内的区域，库区为两岸征地线以上至第一道分水岭脊线之间的区域；（二）隧洞、倒虹吸、暗涵为上方地面及从其边线向外延伸至二百米以内的区域，地下输水管道为上方地面及从其边线向外延伸至五十米以内的区域；（三）引绰济辽工程其他主要建筑物为从其管理范围边线向外延伸至二百米以内的区域，一般建筑物为从其管理范围边线向外延伸至五十米以内的区域；（四）通信光缆、输变电线路等工程附属设施的保护范围依照有关规定确定。
按项核对办理规定
-/
def check_41255d3280e0_11 : Rule :=
  ⟨"引绰济辽工程保护范围按照下列原则划定：", .standard, ["文得根水利枢纽大坝为从管理范围边线向下游延伸至一千米以内的区域，库区为两岸征地线以上至第一道分水岭脊线之间的区域", "隧洞、倒虹吸、暗涵为上方地面及从其边线向外延伸至二百米以内的区域，地下输水管道为上方地面及从其边线向外延伸至五十米以内的区域", "引绰济辽工程其他主要建筑物为从其管理范围边线向外延伸至二百米以内的区域，一般建筑物为从其管理范围边线向外延伸至五十米以内的区域", "通信光缆、输变电线路等工程附属设施的保护范围依照有关规定确定"]⟩
theorem rule_41255d3280e0_11 (i : Nat) (e : Evidence) :
    review check_41255d3280e0_11 i e = positive check_41255d3280e0_11.mode ↔
    e.scope check_41255d3280e0_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_41255d3280e0_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_41255d3280e0_11 i e
example : tests check_41255d3280e0_11 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文节选
第二十一条（节选）　建设文明家庭，遵守下列行为规范：（一）树立、传承优良家风家训，弘扬家庭美德；（二）家庭成员之间敬老爱幼，互相关爱，互相包容；（三）成年子女对父母履行赡养、扶助和保护的义务，关心照料和看望问候父母；（四）监护人对未成年人不溺爱、放任、纵容，教育引导其养成良好的文明行为习惯；（五）其他建设文明家庭的行为规范。
按项核对办理规定
-/
def check_65c2a0754ffb_21 : Rule :=
  ⟨"建设文明家庭，遵守下列行为规范：", .standard, ["树立、传承优良家风家训，弘扬家庭美德", "家庭成员之间敬老爱幼，互相关爱，互相包容", "成年子女对父母履行赡养、扶助和保护的义务，关心照料和看望问候父母", "监护人对未成年人不溺爱、放任、纵容，教育引导其养成良好的文明行为习惯", "其他建设文明家庭的行为规范"]⟩
theorem rule_65c2a0754ffb_21 (i : Nat) (e : Evidence) :
    review check_65c2a0754ffb_21 i e = positive check_65c2a0754ffb_21.mode ↔
    e.scope check_65c2a0754ffb_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_65c2a0754ffb_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_65c2a0754ffb_21 i e
example : tests check_65c2a0754ffb_21 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文节选
第二十二条（节选）　建设文明嘎查村，遵守下列行为规范：（一）保持街道卫生、整洁，不乱堆柴草、土石、粪便、垃圾等；（二）圈养家禽家畜，保持圈舍卫生；（三）妥善处理农作物秸秆，不露天焚烧秸秆，不烧荒；（四）不在公路、村道、巷道上打场晒粮；（五）其他建设文明嘎查村的行为规范。
按项核对办理规定
-/
def check_65c2a0754ffb_22 : Rule :=
  ⟨"建设文明嘎查村，遵守下列行为规范：", .standard, ["保持街道卫生、整洁，不乱堆柴草、土石、粪便、垃圾等", "圈养家禽家畜，保持圈舍卫生", "妥善处理农作物秸秆，不露天焚烧秸秆，不烧荒", "不在公路、村道、巷道上打场晒粮", "其他建设文明嘎查村的行为规范"]⟩
theorem rule_65c2a0754ffb_22 (i : Nat) (e : Evidence) :
    review check_65c2a0754ffb_22 i e = positive check_65c2a0754ffb_22.mode ↔
    e.scope check_65c2a0754ffb_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_65c2a0754ffb_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_65c2a0754ffb_22 i e
example : tests check_65c2a0754ffb_22 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文节选
第二十五条（节选）　在勤俭节约、健康文明、绿色低碳生活方面，倡导下列行为：（一）节约粮食和水、电、油、气等资源，杜绝浪费；（二）节俭操办婚丧喜庆事宜，婚事新办、厚养薄葬；（三）适量点餐，分餐进食，使用公勺、公筷，践行“光盘行动”；（四）优先选择步行、骑自行车、乘坐公共交通工具等方式出行；（五）培养运动、音乐、阅读等良好的兴趣爱好，不吸烟、不酗酒、不涉赌，不进行迷信、低俗活动；（六）其他健康文明、绿色低碳生活的行为。
按项核对政策支持
-/
def check_65c2a0754ffb_25 : Rule :=
  ⟨"在勤俭节约、健康文明、绿色低碳生活方面，倡导下列行为：", .support, ["节约粮食和水、电、油、气等资源，杜绝浪费", "节俭操办婚丧喜庆事宜，婚事新办、厚养薄葬", "适量点餐，分餐进食，使用公勺、公筷，践行“光盘行动”", "优先选择步行、骑自行车、乘坐公共交通工具等方式出行", "培养运动、音乐、阅读等良好的兴趣爱好，不吸烟、不酗酒、不涉赌，不进行迷信、低俗活动", "其他健康文明、绿色低碳生活的行为"]⟩
theorem rule_65c2a0754ffb_25 (i : Nat) (e : Evidence) :
    review check_65c2a0754ffb_25 i e = positive check_65c2a0754ffb_25.mode ↔
    e.scope check_65c2a0754ffb_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_65c2a0754ffb_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_65c2a0754ffb_25 i e
example : tests check_65c2a0754ffb_25 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文节选
第四十三条（节选）　各级人民政府及其有关部门应当科学规划、建设、完善与文明行为促进有关的下列设施：（一）道路桥梁、公共交通工具、公交站台、交通标志、标线等交通设施；（二）人行横道、过街天桥、地下通道、街区照明、停车泊位等市政设施；（三）盲道、坡道、电梯等无障碍公共设施；（四）商场、超市、农贸市场、集市市场、智能快件箱等生活设施，合理规划店外售货、摆摊设点的时间节点和场地；（五）公共厕所、垃圾存放清运、污水收集处理等环卫设施；（六）公园、广场、健身步道等休闲、娱乐、健身设施；（七）图书馆、博物馆、文化馆、科技馆、美术馆、影剧院、体育场馆等公共文化体育设施；（八）行政区划、景区景点、居住小区、街道、楼宇、门牌等地名指位设施；（九）广告栏、宣传栏等广告宣传设施；（十）其他与文明行为促进有关的设施。
按项核对办理要求
-/
def check_65c2a0754ffb_43 : Rule :=
  ⟨"各级人民政府及其有关部门应当科学规划、建设、完善与文明行为促进有关的下列设施：", .duty, ["道路桥梁、公共交通工具、公交站台、交通标志、标线等交通设施", "人行横道、过街天桥、地下通道、街区照明、停车泊位等市政设施", "盲道、坡道、电梯等无障碍公共设施", "商场、超市、农贸市场、集市市场、智能快件箱等生活设施，合理规划店外售货、摆摊设点的时间节点和场地", "公共厕所、垃圾存放清运、污水收集处理等环卫设施", "公园、广场、健身步道等休闲、娱乐、健身设施", "图书馆、博物馆、文化馆、科技馆、美术馆、影剧院、体育场馆等公共文化体育设施", "行政区划、景区景点、居住小区、街道、楼宇、门牌等地名指位设施", "广告栏、宣传栏等广告宣传设施", "其他与文明行为促进有关的设施"]⟩
theorem rule_65c2a0754ffb_43 (i : Nat) (e : Evidence) :
    review check_65c2a0754ffb_43 i e = positive check_65c2a0754ffb_43.mode ↔
    e.scope check_65c2a0754ffb_43.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_65c2a0754ffb_43 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_65c2a0754ffb_43 i e
example : tests check_65c2a0754ffb_43 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第十一条（节选）　常务委员会召集本级人民代表大会会议，并做好下列工作：（一）决定召开本级人民代表大会会议日期；（二）提出会议议程草案；（三）提出会议日程草案；（四）提出主席团和秘书长名单草案；（五）提出议案审查委员会组成人员名单草案；（六）提出副秘书长人选；（七）决定列席人员名单；（八）会议的其他准备事项。
按项核对列明工作
-/
def check_af4a7468d5b3_11 : Rule :=
  ⟨"常务委员会召集本级人民代表大会会议，并做好下列工作：", .task, ["决定召开本级人民代表大会会议日期", "提出会议议程草案", "提出会议日程草案", "提出主席团和秘书长名单草案", "提出议案审查委员会组成人员名单草案", "提出副秘书长人选", "决定列席人员名单", "会议的其他准备事项"]⟩
theorem rule_af4a7468d5b3_11 (i : Nat) (e : Evidence) :
    review check_af4a7468d5b3_11 i e = positive check_af4a7468d5b3_11.mode ↔
    e.scope check_af4a7468d5b3_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_af4a7468d5b3_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_af4a7468d5b3_11 i e
example : tests check_af4a7468d5b3_11 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文节选
第五条（节选）　旗县级人民代表大会常务委员会在本级人民代表大会会议举行前，进行下列准备工作：（一）决定会议举行日期；（二）提出会议建议议程草案；（三）提出会议主席团、常务主席、秘书长、副秘书长建议名单草案；（四）提出会议议案审查委员会、计划和预算审查委员会组成人员建议名单草案；（五）提出会议日程草案；（六）审议通过常务委员会代表资格审查委员会关于代表资格的审查报告，并就代表变动情况予以公告；（七）决定会议列席人员名单；（八）决定代表团编组方案；（九）组织代表广泛联系选民和人民群众，征集意见，进行视察、调查，为会议提出审议议案以及建议、批评和意见做好准备；（十）会议的其他准备事项。
按项核对列明工作
-/
def check_b0bcb7d13d80_5 : Rule :=
  ⟨"旗县级人民代表大会常务委员会在本级人民代表大会会议举行前，进行下列准备工作：", .task, ["决定会议举行日期", "提出会议建议议程草案", "提出会议主席团、常务主席、秘书长、副秘书长建议名单草案", "提出会议议案审查委员会、计划和预算审查委员会组成人员建议名单草案", "提出会议日程草案", "审议通过常务委员会代表资格审查委员会关于代表资格的审查报告，并就代表变动情况予以公告", "决定会议列席人员名单", "决定代表团编组方案", "组织代表广泛联系选民和人民群众，征集意见，进行视察、调查，为会议提出审议议案以及建议、批评和意见做好准备", "会议的其他准备事项"]⟩
theorem rule_b0bcb7d13d80_5 (i : Nat) (e : Evidence) :
    review check_b0bcb7d13d80_5 i e = positive check_b0bcb7d13d80_5.mode ↔
    e.scope check_b0bcb7d13d80_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b0bcb7d13d80_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b0bcb7d13d80_5 i e
example : tests check_b0bcb7d13d80_5 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文节选
第十条（节选）　人民代表大会会议举行前，由人民代表大会常务委员会主任召集主席团第一次会议，推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：（一）会议日程；（二）大会副秘书长人选；（三）会议期间代表提出议案的截止时间；（四）主席团、全体会议的表决方式；（五）其他需要由主席团第一次会议决定的事项。
按项核对审议与决定事项
-/
def check_b0bcb7d13d80_10 : Rule :=
  ⟨"人民代表大会会议举行前，由人民代表大会常务委员会主任召集主席团第一次会议，推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：", .agenda, ["会议日程", "大会副秘书长人选", "会议期间代表提出议案的截止时间", "主席团、全体会议的表决方式", "其他需要由主席团第一次会议决定的事项"]⟩
theorem rule_b0bcb7d13d80_10 (i : Nat) (e : Evidence) :
    review check_b0bcb7d13d80_10 i e = positive check_b0bcb7d13d80_10.mode ↔
    e.scope check_b0bcb7d13d80_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b0bcb7d13d80_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b0bcb7d13d80_10 i e
example : tests check_b0bcb7d13d80_10 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《内蒙古自治区水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360334282dd5
原文节选
第二十条（节选）　在山区、丘陵区、风沙区以及水土保持规划确定的容易发生水土流失的其他区域，开办下列可能造成水土流失的生产建设项目，生产建设单位应当编制水土保持方案，报水行政主管部门或者政府确定的具有审批职能的部门审批：（一）矿产和石油天然气开采以及冶炼、电力、化工、建材、输油输气管道等能源、工业项目；（二）公路、铁路、机场、市政、水利水电枢纽等基础设施项目；（三）其他可能造成水土流失的生产建设项目。
按项核对办理要求
-/
def check_5119914f213f_20 : Rule :=
  ⟨"在山区、丘陵区、风沙区以及水土保持规划确定的容易发生水土流失的其他区域，开办下列可能造成水土流失的生产建设项目，生产建设单位应当编制水土保持方案，报水行政主管部门或者政府确定的具有审批职能的部门审批：", .duty, ["矿产和石油天然气开采以及冶炼、电力、化工、建材、输油输气管道等能源、工业项目", "公路、铁路、机场、市政、水利水电枢纽等基础设施项目", "其他可能造成水土流失的生产建设项目"]⟩
theorem rule_5119914f213f_20 (i : Nat) (e : Evidence) :
    review check_5119914f213f_20 i e = positive check_5119914f213f_20.mode ↔
    e.scope check_5119914f213f_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5119914f213f_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5119914f213f_20 i e
example : tests check_5119914f213f_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第四十四条（节选）　招标人应当在发布招标公告或者发出投标邀请书的十日前，向物业项目所在地旗县级人民政府物业行政主管部门提交以下材料：（一）与物业服务有关的物业项目开发建设的政府批件；（二）招标公告或者投标邀请书；（三）招标文件；（四）法律、法规规定的其他材料。
按项核对办理要求
-/
def check_3a4804a65aff_44 : Rule :=
  ⟨"招标人应当在发布招标公告或者发出投标邀请书的十日前，向物业项目所在地旗县级人民政府物业行政主管部门提交以下材料：", .duty, ["与物业服务有关的物业项目开发建设的政府批件", "招标公告或者投标邀请书", "招标文件", "法律、法规规定的其他材料"]⟩
theorem rule_3a4804a65aff_44 (i : Nat) (e : Evidence) :
    review check_3a4804a65aff_44 i e = positive check_3a4804a65aff_44.mode ↔
    e.scope check_3a4804a65aff_44.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3a4804a65aff_44 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3a4804a65aff_44 i e
example : tests check_3a4804a65aff_44 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第四十五条（节选）　通过招投标方式选聘物业服务人的，招标人应当按照下列规定时限完成物业服务招投标工作：（一）新建现售商品房项目应当在现售前三十日完成；（二）预售商品房项目应当在取得《商品房预售许可证》之前完成；（三）非出售的新建物业项目应当在交付使用前九十日完成。
按项核对办理要求
-/
def check_3a4804a65aff_45 : Rule :=
  ⟨"通过招投标方式选聘物业服务人的，招标人应当按照下列规定时限完成物业服务招投标工作：", .duty, ["新建现售商品房项目应当在现售前三十日完成", "预售商品房项目应当在取得《商品房预售许可证》之前完成", "非出售的新建物业项目应当在交付使用前九十日完成"]⟩
theorem rule_3a4804a65aff_45 (i : Nat) (e : Evidence) :
    review check_3a4804a65aff_45 i e = positive check_3a4804a65aff_45.mode ↔
    e.scope check_3a4804a65aff_45.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3a4804a65aff_45 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3a4804a65aff_45 i e
example : tests check_3a4804a65aff_45 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《内蒙古自治区电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c42ef6f5c
原文节选
第二十六条（节选）　电信设施的安全保护区按照下列规定划定：（一）市区内、外架空电信光（电）缆分别向两侧水平延伸0.75米、2米，并垂直于地面所形成的两平行面内的区域；（二）市区内、外地下电信设施分别向两侧水平延伸0.5米、3米；（三）室外电信设备以及配套设施向四至水平延伸1米；（四）野外电信设备以及配套设施向四至水平延伸3米。
按项核对办理规定
-/
def check_4ec95f7c3ceb_26 : Rule :=
  ⟨"电信设施的安全保护区按照下列规定划定：", .standard, ["市区内、外架空电信光（电）缆分别向两侧水平延伸0.75米、2米，并垂直于地面所形成的两平行面内的区域", "市区内、外地下电信设施分别向两侧水平延伸0.5米、3米", "室外电信设备以及配套设施向四至水平延伸1米", "野外电信设备以及配套设施向四至水平延伸3米"]⟩
theorem rule_4ec95f7c3ceb_26 (i : Nat) (e : Evidence) :
    review check_4ec95f7c3ceb_26 i e = positive check_4ec95f7c3ceb_26.mode ↔
    e.scope check_4ec95f7c3ceb_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4ec95f7c3ceb_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4ec95f7c3ceb_26 i e
example : tests check_4ec95f7c3ceb_26 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《内蒙古自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420aa4713230
原文节选
第二十条（节选）　下列行为必须经旗县级以上电力主管部门批准，并采取相应的安全措施后，方可进行：（一）在架空电力线路或者电力电缆线路保护区内进行农田水利基本建设及打桩、钻探、开挖等作业；（二）起重机械的任何部位进入架空电力线路保护区进行施工；（三）超过四米高度的车辆、机械（含车辆、机械上的人员）和物体或者其最高点与架空电力线路的距离小于相应电压等级的安全距离而通过架空电力线路；（四）小于导线距穿越物体之间的安全距离，通过架空电力线路保护区；（五）在电力电缆线路保护区内进行作业。
按项核对办理要求
-/
def check_cf1ce8b61574_20 : Rule :=
  ⟨"下列行为必须经旗县级以上电力主管部门批准，并采取相应的安全措施后，方可进行：", .duty, ["在架空电力线路或者电力电缆线路保护区内进行农田水利基本建设及打桩、钻探、开挖等作业", "起重机械的任何部位进入架空电力线路保护区进行施工", "超过四米高度的车辆、机械（含车辆、机械上的人员）和物体或者其最高点与架空电力线路的距离小于相应电压等级的安全距离而通过架空电力线路", "小于导线距穿越物体之间的安全距离，通过架空电力线路保护区", "在电力电缆线路保护区内进行作业"]⟩
theorem rule_cf1ce8b61574_20 (i : Nat) (e : Evidence) :
    review check_cf1ce8b61574_20 i e = positive check_cf1ce8b61574_20.mode ↔
    e.scope check_cf1ce8b61574_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cf1ce8b61574_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cf1ce8b61574_20 i e
example : tests check_cf1ce8b61574_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第三十三条（节选）　禁止在下列草原建设旱作人工草地：（一）年平均降水量在250毫米以下的；（二）坡度20度以上的；（三）土壤条件不适宜种植的。
按项核对明列禁止
-/
def check_0a9b6a3c3d84_33 : Rule :=
  ⟨"禁止在下列草原建设旱作人工草地：", .ban, ["年平均降水量在250毫米以下的", "坡度20度以上的", "土壤条件不适宜种植的"]⟩
theorem rule_0a9b6a3c3d84_33 (i : Nat) (e : Evidence) :
    review check_0a9b6a3c3d84_33 i e = positive check_0a9b6a3c3d84_33.mode ↔
    e.scope check_0a9b6a3c3d84_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0a9b6a3c3d84_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0a9b6a3c3d84_33 i e
example : tests check_0a9b6a3c3d84_33 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《内蒙古自治区草畜平衡和禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc2bbc63df4
原文节选
第十一条（节选）　下列草原应当划定为禁牧区：（一）重度退化、沙化草原；（二）不适宜放牧利用的中度退化、沙化草原；（三）自然保护区和重要湿地草原；（四）其他需要禁牧的草原。
按项核对办理要求
-/
def check_f8399a4da9b8_11 : Rule :=
  ⟨"下列草原应当划定为禁牧区：", .duty, ["重度退化、沙化草原", "不适宜放牧利用的中度退化、沙化草原", "自然保护区和重要湿地草原", "其他需要禁牧的草原"]⟩
theorem rule_f8399a4da9b8_11 (i : Nat) (e : Evidence) :
    review check_f8399a4da9b8_11 i e = positive check_f8399a4da9b8_11.mode ↔
    e.scope check_f8399a4da9b8_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f8399a4da9b8_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f8399a4da9b8_11 i e
example : tests check_f8399a4da9b8_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《内蒙古自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b7b4861897b93
原文节选
第二十三条（节选）　行政执法监督工作人员执行监督检查公务时，应当由两人以上进行，出示自治区人民政府统一核发的行政执法监督证件，并遵守下列规定：（一）依法进行监督检查；（二）严格履行工作职责；（三）秉公办事、不徇私舞弊；（四）保守工作秘密，保护举报人；（五）其他应当遵守的规定。
按项核对办理要求
-/
def check_b978bc9677f3_23 : Rule :=
  ⟨"行政执法监督工作人员执行监督检查公务时，应当由两人以上进行，出示自治区人民政府统一核发的行政执法监督证件，并遵守下列规定：", .duty, ["依法进行监督检查", "严格履行工作职责", "秉公办事、不徇私舞弊", "保守工作秘密，保护举报人", "其他应当遵守的规定"]⟩
theorem rule_b978bc9677f3_23 (i : Nat) (e : Evidence) :
    review check_b978bc9677f3_23 i e = positive check_b978bc9677f3_23.mode ↔
    e.scope check_b978bc9677f3_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b978bc9677f3_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b978bc9677f3_23 i e
example : tests check_b978bc9677f3_23 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《内蒙古自治区计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d94439bb4454a
原文节选
第十条（节选）　禁止制造、修理、经营、安装下列计量器具：（一）国家明令禁止的；（二）无检定合格印、证的；（三）用残次零配件组装的。
按项核对明列禁止
-/
def check_67c8054eef66_10 : Rule :=
  ⟨"禁止制造、修理、经营、安装下列计量器具：", .ban, ["国家明令禁止的", "无检定合格印、证的", "用残次零配件组装的"]⟩
theorem rule_67c8054eef66_10 (i : Nat) (e : Evidence) :
    review check_67c8054eef66_10 i e = positive check_67c8054eef66_10.mode ↔
    e.scope check_67c8054eef66_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_67c8054eef66_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_67c8054eef66_10 i e
example : tests check_67c8054eef66_10 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文节选
第二十九条（节选）　旗县级以上人民政府文化主管部门根据需要，采取下列措施，支持代表性传承人开展传承、传播活动：（一）提供必要的传承场所；（二）提供必要的经费资助；（三）组织开展交流、培训等活动；（四）支持其参与社会公益性活动；（五）其他支持措施。
按项核对政策支持
-/
def check_6aff1fe5dfaf_29 : Rule :=
  ⟨"旗县级以上人民政府文化主管部门根据需要，采取下列措施，支持代表性传承人开展传承、传播活动：", .support, ["提供必要的传承场所", "提供必要的经费资助", "组织开展交流、培训等活动", "支持其参与社会公益性活动", "其他支持措施"]⟩
theorem rule_6aff1fe5dfaf_29 (i : Nat) (e : Evidence) :
    review check_6aff1fe5dfaf_29 i e = positive check_6aff1fe5dfaf_29.mode ↔
    e.scope check_6aff1fe5dfaf_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6aff1fe5dfaf_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6aff1fe5dfaf_29 i e
example : tests check_6aff1fe5dfaf_29 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《内蒙古自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168eefc8f0e11f8
原文节选
第二十五条（节选）　旗县级以上人民代表大会及其常务委员会应当加强对预算执行的监督，在法定监督内容的基础上，还应当重点监督下列内容：（一）人民代表大会批准预算决议的执行情况；（二）重点支出和重大投资项目资金拨付、使用和绩效情况；（三）政府债务管理及债券资金使用情况；（四）政府与社会资本合作项目的融资方式是否合法合规；（五）转移支付资金管理使用情况；（六）重点审查的部门预算和开发区（园区）预算执行情况；（七）应当重点监督的其他内容。
按项核对审议与决定事项
-/
def check_2d1d29bf5950_25 : Rule :=
  ⟨"旗县级以上人民代表大会及其常务委员会应当加强对预算执行的监督，在法定监督内容的基础上，还应当重点监督下列内容：", .agenda, ["人民代表大会批准预算决议的执行情况", "重点支出和重大投资项目资金拨付、使用和绩效情况", "政府债务管理及债券资金使用情况", "政府与社会资本合作项目的融资方式是否合法合规", "转移支付资金管理使用情况", "重点审查的部门预算和开发区（园区）预算执行情况", "应当重点监督的其他内容"]⟩
theorem rule_2d1d29bf5950_25 (i : Nat) (e : Evidence) :
    review check_2d1d29bf5950_25 i e = positive check_2d1d29bf5950_25.mode ↔
    e.scope check_2d1d29bf5950_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2d1d29bf5950_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2d1d29bf5950_25 i e
example : tests check_2d1d29bf5950_25 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《内蒙古自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168eefc8f0e11f8
原文节选
第三十五条（节选）　旗县级以上人民代表大会常务委员会对本级预算调整方案，重点审查下列内容：（一）预算调整内容的合法性与可行性，是否符合经济社会发展实际；（二）预算调整的理由和依据是否充分；（三）新出台的引起收支预算变化的政策是否科学合理、切实可行；（四）预算调整中新增加的支出是否有切实的资金来源；（五）增加举借债务的，是否有切实可行的偿还计划和稳定的偿还资金来源；（六）债券资金用途安排是否符合规定；（七）部门预算新增支出的必要性；（八）与预算调整有关重要事项的说明是否清楚；（九）应当重点审查的其他内容。
按项核对审议与决定事项
-/
def check_2d1d29bf5950_35 : Rule :=
  ⟨"旗县级以上人民代表大会常务委员会对本级预算调整方案，重点审查下列内容：", .agenda, ["预算调整内容的合法性与可行性，是否符合经济社会发展实际", "预算调整的理由和依据是否充分", "新出台的引起收支预算变化的政策是否科学合理、切实可行", "预算调整中新增加的支出是否有切实的资金来源", "增加举借债务的，是否有切实可行的偿还计划和稳定的偿还资金来源", "债券资金用途安排是否符合规定", "部门预算新增支出的必要性", "与预算调整有关重要事项的说明是否清楚", "应当重点审查的其他内容"]⟩
theorem rule_2d1d29bf5950_35 (i : Nat) (e : Evidence) :
    review check_2d1d29bf5950_35 i e = positive check_2d1d29bf5950_35.mode ↔
    e.scope check_2d1d29bf5950_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2d1d29bf5950_35 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2d1d29bf5950_35 i e
example : tests check_2d1d29bf5950_35 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《内蒙古自治区预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f14aee22764
原文节选
第三十二条（节选）　旗县级以上人民政府财政部门应当定期向本级人民政府报告下列绩效管理结果：（一）重大政策、项目绩效评价结果；（二）对本级部门和预算单位预算绩效管理工作考核情况；（三）对下级人民政府财政部门预算绩效管理工作考核情况；（四）其他需要报告的绩效管理结果。
按项核对办理要求
-/
def check_dab818efd14d_32 : Rule :=
  ⟨"旗县级以上人民政府财政部门应当定期向本级人民政府报告下列绩效管理结果：", .duty, ["重大政策、项目绩效评价结果", "对本级部门和预算单位预算绩效管理工作考核情况", "对下级人民政府财政部门预算绩效管理工作考核情况", "其他需要报告的绩效管理结果"]⟩
theorem rule_dab818efd14d_32 (i : Nat) (e : Evidence) :
    review check_dab818efd14d_32 i e = positive check_dab818efd14d_32.mode ↔
    e.scope check_dab818efd14d_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dab818efd14d_32 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_dab818efd14d_32 i e
example : tests check_dab818efd14d_32 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
