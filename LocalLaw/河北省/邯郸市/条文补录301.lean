import LocalLaw.Criteria

/- 核对范围限于文中标出的适用句或编号清单。原文按版本定位，尚未逐条人工复核。
地域按省级地区和市州的规范全称输入，省级立法不限定下属城市。地域指法条要求的联系地点。
事项由外部按完整描述核定，other 仅表示转引条款所说的其他规定是否存在。
清单依次输入第（一）项到最后一项。义务项输入是否履行，禁止项输入行为是否发生，情形项输入是否成立。
适用主体、各项例外、多个行为之间的关系及法律后果另核。条件不适用填 exempt，尚未核实填 unknown。
clear 只表示在适用项中未找到确定的未履行项、禁止行为或触发情形，且没有未知项。
-/

namespace LocalLaw.Supplement
open LocalLaw.Criteria

/- 《邯郸市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d0d145e46
原文
第二十七条　重点管理区内经批准养犬的单位和个人，应当遵守下列规定：
（一）所有犬只应当在户（院）内豢养；
（二）携犬只外出时必须由完全民事行为能力人用不超过1.8米长的犬绳或犬链牵领约束，并携带犬只免疫证、登记证和犬牌；
（三）携犬只外出时必须携带处理犬只排泄物的物具，并及时清除犬只排泄物；
（四）禁止七时至二十时携犬只外出；
（五）携犬只乘坐电梯时，应当为犬只戴嘴套或者采取怀抱、装入犬笼或者犬袋等其他约束措施；
（六）携犬只外出时，必须避让行人，尤其是老年人、残疾人、孕妇和儿童；
（七）养犬人应当及时制止犬吠和犬只的攻击行为；
（八）禁止转让、遗弃疫犬；
（九）单位饲养的犬只除免疫、登记、诊疗外，不得携带外出。
一般管理区内的烈性犬、大型犬必须控养或圈养。
分项义务 · 「重点管理区内经批准养犬的单位和个人，应当遵守下列规定：」
-/
def check_4695495632b4_27 := review .obligation 9
theorem rule_4695495632b4_27 (xs : List Item) :
    check_4695495632b4_27 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_4695495632b4_27 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_4695495632b4_27 (List.replicate 9 .yes) = .clear := by decide
example : check_4695495632b4_27 (List.replicate 9 .unknown) = .pending := by decide
example : check_4695495632b4_27 (List.replicate 8 .no) = .wrongCount := by decide

/- 《邯郸市历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61
原文
第十二条　申报市级历史文化名镇、名村，应当提交下列材料：
（一）历史沿革、地方特色和历史文化价值的说明；
（二）传统格局和历史风貌的现状说明以及相关影像资料；
（三）不可移动文物、历史建筑、古树名木和非物质文化遗产等清单、影像资料及其说明；
（四）保护范围、目标、要求以及采取的保护措施；
（五）村民会议或者村民代表会议同意申报的决议。
分项义务 · 「申报市级历史文化名镇、名村，应当提交下列材料：」
-/
def check_35a9ae37604f_12 := review .obligation 5
theorem rule_35a9ae37604f_12 (xs : List Item) :
    check_35a9ae37604f_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_35a9ae37604f_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_35a9ae37604f_12 (List.replicate 5 .yes) = .clear := by decide
example : check_35a9ae37604f_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_35a9ae37604f_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《邯郸市历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61
原文
第十四条　申报市级传统村落，应当提交下列材料：
（一）历史沿革、传统特色和传统文化价值的说明；
（二）村落选址和村落格局的现状说明以及相关影像资料；
（三）能够体现传统文化、传统生产和生活方式等具有代表性的传统风貌的现状说明以及相关影像资料；
（四）不可移动文物、历史建筑、古树名木和非物质文化遗产等清单、影像资料及其说明；
（五）保护范围、目标、要求以及采取的保护措施；
（六）村民会议或者村民代表会议同意申报的决议。
分项义务 · 「申报市级传统村落，应当提交下列材料：」
-/
def check_35a9ae37604f_14 := review .obligation 6
theorem rule_35a9ae37604f_14 (xs : List Item) :
    check_35a9ae37604f_14 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_35a9ae37604f_14 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_35a9ae37604f_14 (List.replicate 6 .yes) = .clear := by decide
example : check_35a9ae37604f_14 (List.replicate 6 .unknown) = .pending := by decide
example : check_35a9ae37604f_14 (List.replicate 5 .no) = .wrongCount := by decide

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文
第三条　本市立法应当遵循下列原则：
（一）坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，推进中国特色社会主义法治体系建设，保障在法治轨道上全面建设社会主义现代化国家；
（二）符合宪法的规定、原则和精神，依照法定的权限和程序，从国家整体利益出发，维护社会主义法制的统一、尊严、权威，不得与宪法、法律、行政法规相抵触，防止地方保护主义和部门利益倾向；
（三）坚持和发展全过程人民民主，尊重和保障人权，保障和促进社会公平正义，体现人民意志，发扬社会主义民主，坚持立法公开，保障人民通过多种途径参与立法活动；
（四）从本市实际出发，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任；
（五）倡导和弘扬社会主义核心价值观，坚持法治和德治相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设；
（六）适应改革需要，坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在国家治理体系和治理能力现代化中的重要作用。
分项义务 · 「本市立法应当遵循下列原则：」
-/
def check_578ea3df8164_3 := review .obligation 6
theorem rule_578ea3df8164_3 (xs : List Item) :
    check_578ea3df8164_3 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_578ea3df8164_3 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_578ea3df8164_3 (List.replicate 6 .yes) = .clear := by decide
example : check_578ea3df8164_3 (List.replicate 6 .unknown) = .pending := by decide
example : check_578ea3df8164_3 (List.replicate 5 .no) = .wrongCount := by decide

/- 《邯郸市城市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
原文
第二条　本市行政区域内的城市供热用热以及相关管理活动，适用本条例。
地域和事项 · 「本市行政区域内的城市供热用热以及相关管理活动，适用本条例。」
-/
def domain_f0c5a083d1f8_2 : Domain := ⟨"河北省", "邯郸市", "的城市供热用热以及相关管理活动", false⟩
def check_f0c5a083d1f8_2 := route domain_f0c5a083d1f8_2
theorem rule_f0c5a083d1f8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f0c5a083d1f8_2 p c fact other = .included ↔ territory domain_f0c5a083d1f8_2 p c ∧
    fact domain_f0c5a083d1f8_2.subject = .yes ∧ (domain_f0c5a083d1f8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f0c5a083d1f8_2 p c fact other
example : check_f0c5a083d1f8_2 "河北省" "邯郸市" (fun _ => .yes) .no = .included := by decide
example : check_f0c5a083d1f8_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f0c5a083d1f8_2 "河北省" "邯郸市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《邯郸市城市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
原文
第三十二条　热用户不得有下列行为：
（一）在室内供热设施上安装换热装置；
（二）从供热设施中取用供热循环水；
（三）未经供热单位同意，擅自改动供热管道、增设散热器或者改变用热性质；
（四）在供热管道上安装管道泵等改变供热运行方式；
（五）改动、破坏供热计量及温控设施；
（六）擅自扩大用热面积、改变房屋结构影响供热效果；
（七）其他妨碍供热设施正常运行的行为。
热用户实施前款行为导致室温达不到标准的，供热单位不承担责任。给其他热用户或者供热单位造成损失的，依法承担赔偿责任。
分项禁止 · 「热用户不得有下列行为：」
-/
def check_f0c5a083d1f8_32 := review .prohibition 7
theorem rule_f0c5a083d1f8_32 (xs : List Item) :
    check_f0c5a083d1f8_32 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_f0c5a083d1f8_32 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_f0c5a083d1f8_32 (List.replicate 7 .no) = .clear := by decide
example : check_f0c5a083d1f8_32 (List.replicate 7 .unknown) = .pending := by decide
example : check_f0c5a083d1f8_32 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文
第二条　本市行政区域内城市公共汽车客运的规划、建设、运营服务以及相关管理活动，适用本条例。
本条例所称城市公共汽车客运，是指运营企业取得城市公共汽车线路特许经营权，使用符合国家标准的运营车辆和服务设施，按照核准的线路、站点、时间和票价运营，向社会公众提供基本出行服务，具有社会公益性质的活动。
本条例所称城市公共汽车客运设施，是指保障城市公共汽车客运服务的换乘枢纽、停车场、保养场、首末站、加气（油）站、充电站（桩）、站务用房、站台、站牌、候车亭（廊）、港湾式停靠站、专属维修设施、公交专用车道、优先通行信号装置、智能化设备等相关设施。
地域和事项 · 「本市行政区域内城市公共汽车客运的规划、建设、运营服务以及相关管理活动，适用本条例。」
-/
def domain_ff77a28c0f33_2 : Domain := ⟨"河北省", "邯郸市", "城市公共汽车客运的规划、建设、运营服务以及相关管理活动", false⟩
def check_ff77a28c0f33_2 := route domain_ff77a28c0f33_2
theorem rule_ff77a28c0f33_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ff77a28c0f33_2 p c fact other = .included ↔ territory domain_ff77a28c0f33_2 p c ∧
    fact domain_ff77a28c0f33_2.subject = .yes ∧ (domain_ff77a28c0f33_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ff77a28c0f33_2 p c fact other
example : check_ff77a28c0f33_2 "河北省" "邯郸市" (fun _ => .yes) .no = .included := by decide
example : check_ff77a28c0f33_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ff77a28c0f33_2 "河北省" "邯郸市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文
第十九条　运营企业应当遵守下列规定：
（一）建立、健全管理制度，执行相关行业标准、规范；
（二）按照规定的线路、时间、站点、班次组织运营；
（三）公布执行规定的票价标准；
（四）对从业人员进行业务培训；
（五）建立智能化信息管理系统，并且按照要求与行业信息管理系统互联互通；
（六）依法向相关部门提供所需的信息和数据；
（七）城市公共汽车客运的其他规范和标准。
分项义务 · 「运营企业应当遵守下列规定：」
-/
def check_ff77a28c0f33_19 := review .obligation 7
theorem rule_ff77a28c0f33_19 (xs : List Item) :
    check_ff77a28c0f33_19 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_ff77a28c0f33_19 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_ff77a28c0f33_19 (List.replicate 7 .yes) = .clear := by decide
example : check_ff77a28c0f33_19 (List.replicate 7 .unknown) = .pending := by decide
example : check_ff77a28c0f33_19 (List.replicate 6 .no) = .wrongCount := by decide

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文
第三十条　从事城市公共汽车客运服务的驾驶员、乘务员，应当遵守下列规定：
（一）着装整洁，文明、安全行车，规范作业；
（二）按照运营路线、班次、时间发车和行车，不得滞站、甩站、拒载、中途逐客、强行拉客，不得无故半途返回；
（三）按照规定报清线路名称、车辆开往方向和停靠站点名称，正确使用电子报站设备；
（四）在规定的区域停靠，依次进出站；
（五）按照价格主管部门核准的票价和优惠乘车的规定售票；
（六）为老、弱、病、残、孕等特殊乘客提供必要的帮助；
（七）按照规定开启运营车辆装备的空调设施；
（八）发生突发事件时，及时采取相应处置措施；
（九）遵守城市公共交通主管部门制定的其他服务规范。
分项义务 · 「从事城市公共汽车客运服务的驾驶员、乘务员，应当遵守下列规定：」
-/
def check_ff77a28c0f33_30 := review .obligation 9
theorem rule_ff77a28c0f33_30 (xs : List Item) :
    check_ff77a28c0f33_30 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_ff77a28c0f33_30 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_ff77a28c0f33_30 (List.replicate 9 .yes) = .clear := by decide
example : check_ff77a28c0f33_30 (List.replicate 9 .unknown) = .pending := by decide
example : check_ff77a28c0f33_30 (List.replicate 8 .no) = .wrongCount := by decide

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文
第四十一条　任何个人不得从事下列危害城市公共汽车客运安全的行为：
（一）妨碍驾驶员正常驾驶的行为；
（二）非法拦截或者强行上下运营车辆；
（三）非法占用公交车专用道；
（四）在公交车站及其前后三十米范围内非法停放车辆；
（五）在城市公共汽车客运场站及其出入口通道堆放杂物或者摆摊设点等；
（六）擅自操作有警示标志的运营车辆按钮、开关装置，非紧急状态下动用紧急装置或者安全装置；
（七）妨碍乘客正常上下车；
（八）其他可能危害城市公共汽车客运运营安全的行为。
运营企业从业人员发现上述行为时，应当即时制止；制止无效的，报告公安机关。公安机关接到报案后应当依法出警，恢复正常运营秩序，并且对涉案人及时处理。
分项禁止 · 「任何个人不得从事下列危害城市公共汽车客运安全的行为：」
-/
def check_ff77a28c0f33_41 := review .prohibition 8
theorem rule_ff77a28c0f33_41 (xs : List Item) :
    check_ff77a28c0f33_41 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_ff77a28c0f33_41 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_ff77a28c0f33_41 (List.replicate 8 .no) = .clear := by decide
example : check_ff77a28c0f33_41 (List.replicate 8 .unknown) = .pending := by decide
example : check_ff77a28c0f33_41 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文
第四十二条　建筑施工单位在施工时应当遵守下列规定：
（一）施工现场按照规定设置硬质材料连续围档，主干道不得低于2.5米，其他道路不得低于1.8米；属于道路和各类管线施工现场一并设置安全标志和警示灯具；
（二）施工现场保持整洁，设置必要的环境卫生配套设施，施工产生的垃圾应当及时清理；
（三）施工现场的进出道路硬化，进出1∶1设置车辆冲洗设施，防止施工现场进出车辆带泥污染道路；
（四）不得将未经处理的泥浆、杂物直接排入城市雨水或者污水管道；
（五）施工现场的余泥、渣土等固体废弃物运到指定地点排放；
（六）对停工场地及时整理并作必要的覆盖；
（七）施工期间应当采取措施避免扬尘。
分项义务 · 「建筑施工单位在施工时应当遵守下列规定：」
-/
def check_2b7615f24642_42 := review .obligation 7
theorem rule_2b7615f24642_42 (xs : List Item) :
    check_2b7615f24642_42 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_2b7615f24642_42 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_2b7615f24642_42 (List.replicate 7 .yes) = .clear := by decide
example : check_2b7615f24642_42 (List.replicate 7 .unknown) = .pending := by decide
example : check_2b7615f24642_42 (List.replicate 6 .no) = .wrongCount := by decide

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文
第七十七条　城市管理行政执法人员依法履行下列职责：
（一）进入办公和生产、经营、施工现场，向有关单位和个人调查有关情况；
（二）查阅、复制或者录制与调查事项有关的资料；
（三）要求被检查的单位和个人就调查事项涉及的问题作出解释和说明；
（四）制止、纠正违反城市市容和环境卫生管理法律、法规和规章的行为。
分项义务 · 「城市管理行政执法人员依法履行下列职责：」
-/
def check_2b7615f24642_77 := review .obligation 4
theorem rule_2b7615f24642_77 (xs : List Item) :
    check_2b7615f24642_77 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_2b7615f24642_77 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_2b7615f24642_77 (List.replicate 4 .yes) = .clear := by decide
example : check_2b7615f24642_77 (List.replicate 4 .unknown) = .pending := by decide
example : check_2b7615f24642_77 (List.replicate 3 .no) = .wrongCount := by decide

/- 《邯郸市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f499360702de3
原文
第二条　本市行政区域内向城市排水设施排水与污水处理的规划、建设、监督和管理，适用本条例。
地域和事项 · 「本市行政区域内向城市排水设施排水与污水处理的规划、建设、监督和管理，适用本条例。」
-/
def domain_b6fa0ff1c522_2 : Domain := ⟨"河北省", "邯郸市", "向城市排水设施排水与污水处理的规划、建设、监督和管理", false⟩
def check_b6fa0ff1c522_2 := route domain_b6fa0ff1c522_2
theorem rule_b6fa0ff1c522_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b6fa0ff1c522_2 p c fact other = .included ↔ territory domain_b6fa0ff1c522_2 p c ∧
    fact domain_b6fa0ff1c522_2.subject = .yes ∧ (domain_b6fa0ff1c522_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b6fa0ff1c522_2 p c fact other
example : check_b6fa0ff1c522_2 "河北省" "邯郸市" (fun _ => .yes) .no = .included := by decide
example : check_b6fa0ff1c522_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b6fa0ff1c522_2 "河北省" "邯郸市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《邯郸市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
原文
第二条　本条例适用于本市行政区域内的城市更新及其监督管理活动。
本条例所称城市更新，是指对城市建成区内城市空间形态和功能进行持续改善的建设、管理活动，主要包括提升居住品质、完善公共设施、盘活低效资产、传承历史文化、优化开放空间、整治市容市貌，以及市、县（市、区）人民政府确定的其他城市更新活动。
地域和事项 · 「本条例适用于本市行政区域内的城市更新及其监督管理活动。」
-/
def domain_6e7ba13f4f1d_2 : Domain := ⟨"河北省", "邯郸市", "的城市更新及其监督管理活动", false⟩
def check_6e7ba13f4f1d_2 := route domain_6e7ba13f4f1d_2
theorem rule_6e7ba13f4f1d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6e7ba13f4f1d_2 p c fact other = .included ↔ territory domain_6e7ba13f4f1d_2 p c ∧
    fact domain_6e7ba13f4f1d_2.subject = .yes ∧ (domain_6e7ba13f4f1d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6e7ba13f4f1d_2 p c fact other
example : check_6e7ba13f4f1d_2 "河北省" "邯郸市" (fun _ => .yes) .no = .included := by decide
example : check_6e7ba13f4f1d_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6e7ba13f4f1d_2 "河北省" "邯郸市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《邯郸市基本农田保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287cba7f3839
原文
第三条　本市行政区域内对基本农田的划定、保护、管理、使用等，均适用本规定。
地域和事项 · 「本市行政区域内对基本农田的划定、保护、管理、使用等，均适用本规定。」
-/
def domain_057d1334abd3_3 : Domain := ⟨"河北省", "邯郸市", "对基本农田的划定、保护、管理、使用等", false⟩
def check_057d1334abd3_3 := route domain_057d1334abd3_3
theorem rule_057d1334abd3_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_057d1334abd3_3 p c fact other = .included ↔ territory domain_057d1334abd3_3 p c ∧
    fact domain_057d1334abd3_3.subject = .yes ∧ (domain_057d1334abd3_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_057d1334abd3_3 p c fact other
example : check_057d1334abd3_3 "河北省" "邯郸市" (fun _ => .yes) .no = .included := by decide
example : check_057d1334abd3_3 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_057d1334abd3_3 "河北省" "邯郸市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《邯郸市基本农田保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287cba7f3839
原文
第十二条　各级人民政府应当向上一级人民政府签订基本农田保护责任书，乡（镇）人民政府与农村集体经济组织或者村民委员会应当签订基本农田保护责任书。
基本农田保护责任书应当包括下列内容：
（一）基本农田的范围、面积、地块；
（二）基本农田等级；
（三）当事人的权利与义务；
（四）保护措施；
（五）奖励与处罚。
农业承包合同应当载明对基本农田的保护责任。
分项义务 · 「基本农田保护责任书应当包括下列内容：」
-/
def check_057d1334abd3_12 := review .obligation 5
theorem rule_057d1334abd3_12 (xs : List Item) :
    check_057d1334abd3_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_057d1334abd3_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_057d1334abd3_12 (List.replicate 5 .yes) = .clear := by decide
example : check_057d1334abd3_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_057d1334abd3_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《邯郸市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f0de2ec0fd3
原文
第二条　本条例适用于本市行政区域内的大气污染防治。
地域和事项 · 「本条例适用于本市行政区域内的大气污染防治。」
-/
def domain_fe6e45bc579f_2 : Domain := ⟨"河北省", "邯郸市", "的大气污染防治", false⟩
def check_fe6e45bc579f_2 := route domain_fe6e45bc579f_2
theorem rule_fe6e45bc579f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fe6e45bc579f_2 p c fact other = .included ↔ territory domain_fe6e45bc579f_2 p c ∧
    fact domain_fe6e45bc579f_2.subject = .yes ∧ (domain_fe6e45bc579f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fe6e45bc579f_2 p c fact other
example : check_fe6e45bc579f_2 "河北省" "邯郸市" (fun _ => .yes) .no = .included := by decide
example : check_fe6e45bc579f_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fe6e45bc579f_2 "河北省" "邯郸市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《邯郸市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90822ea26954
原文
第二条　本市行政区域内妇女权益的保障工作，适用本条例。
地域和事项 · 「本市行政区域内妇女权益的保障工作，适用本条例。」
-/
def domain_b5fa0ed35a9c_2 : Domain := ⟨"河北省", "邯郸市", "妇女权益的保障工作", false⟩
def check_b5fa0ed35a9c_2 := route domain_b5fa0ed35a9c_2
theorem rule_b5fa0ed35a9c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b5fa0ed35a9c_2 p c fact other = .included ↔ territory domain_b5fa0ed35a9c_2 p c ∧
    fact domain_b5fa0ed35a9c_2.subject = .yes ∧ (domain_b5fa0ed35a9c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b5fa0ed35a9c_2 p c fact other
example : check_b5fa0ed35a9c_2 "河北省" "邯郸市" (fun _ => .yes) .no = .included := by decide
example : check_b5fa0ed35a9c_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b5fa0ed35a9c_2 "河北省" "邯郸市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《邯郸市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c8dc568d
原文
第二条　本市行政区域内国家或者社会力量举办的高等学校、中等专业（技术）学校、中等职业学校、中小学校（含特殊教育学校）、幼儿园（以下统称学校）的安全管理，适用本条例。
地域和事项 · 「本市行政区域内国家或者社会力量举办的高等学校、中等专业（技术）学校、中等职业学校、中小学校（含特殊教育学校）、幼儿园（以下统称学校）的安全管理，适用本条例。」
-/
def domain_a968ed3179a0_2 : Domain := ⟨"河北省", "邯郸市", "国家或者社会力量举办的高等学校、中等专业（技术）学校、中等职业学校、中小学校（含特殊教育学校）、幼儿园（以下统称学校）的安全管理", false⟩
def check_a968ed3179a0_2 := route domain_a968ed3179a0_2
theorem rule_a968ed3179a0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a968ed3179a0_2 p c fact other = .included ↔ territory domain_a968ed3179a0_2 p c ∧
    fact domain_a968ed3179a0_2.subject = .yes ∧ (domain_a968ed3179a0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a968ed3179a0_2 p c fact other
example : check_a968ed3179a0_2 "河北省" "邯郸市" (fun _ => .yes) .no = .included := by decide
example : check_a968ed3179a0_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a968ed3179a0_2 "河北省" "邯郸市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《邯郸市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c8dc568d
原文
第十条　学校安全保卫机构和人员履行下列职责：
（一）落实学校安全工作制度，维护学校治安秩序，预防和制止校内违法犯罪活动；
（二）做好学校防火、防盗、防食物中毒、防治安事故工作；
（三）查验出入学校人员的证件和车辆、物品的有关手续；
（四）管理学校安全防范设施，及时排查、报告安全隐患，并采取整改措施；
（五）保护在学校内发生的刑事、治安案件及各类事故现场，协助公安机关维护现场秩序，配合相关
部门做好调查、处理工作；
（六）负责学校安全防范宣传教育工作，协助相关主管部门做好学校周边的安全管理工作；
（七）学校交办的其他安全管理工作。
分项义务 · 「学校安全保卫机构和人员履行下列职责：」
-/
def check_a968ed3179a0_10 := review .obligation 7
theorem rule_a968ed3179a0_10 (xs : List Item) :
    check_a968ed3179a0_10 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_a968ed3179a0_10 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_a968ed3179a0_10 (List.replicate 7 .yes) = .clear := by decide
example : check_a968ed3179a0_10 (List.replicate 7 .unknown) = .pending := by decide
example : check_a968ed3179a0_10 (List.replicate 6 .no) = .wrongCount := by decide

/- 《邯郸市居住证条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d9081a9ed6948
原文
第二条　本条例适用于本市行政区域内居住证的申领、发放、使用等相关服务管理活动。
地域和事项 · 「本条例适用于本市行政区域内居住证的申领、发放、使用等相关服务管理活动。」
-/
def domain_6a37607592b5_2 : Domain := ⟨"河北省", "邯郸市", "居住证的申领、发放、使用等相关服务管理活动", false⟩
def check_6a37607592b5_2 := route domain_6a37607592b5_2
theorem rule_6a37607592b5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6a37607592b5_2 p c fact other = .included ↔ territory domain_6a37607592b5_2 p c ∧
    fact domain_6a37607592b5_2.subject = .yes ∧ (domain_6a37607592b5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6a37607592b5_2 p c fact other
example : check_6a37607592b5_2 "河北省" "邯郸市" (fun _ => .yes) .no = .included := by decide
example : check_6a37607592b5_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6a37607592b5_2 "河北省" "邯郸市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《邯郸市建筑垃圾处置条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae60848e6679
原文
第十四条　装饰装修建筑垃圾管理责任人应当履行下列义务：
（一）明确装饰装修垃圾投放规范，督促单位和个人按照规定投放，劝阻、制止违法投放行为；对不听劝阻的，及时报告城市管理主管部门；
（二）按照随产随清的要求，及时联系经核准的建筑垃圾运输单位清运，并将相关信息告知城市管理主管部门。
分项义务 · 「装饰装修建筑垃圾管理责任人应当履行下列义务：」
-/
def check_72e9a35c3025_14 := review .obligation 2
theorem rule_72e9a35c3025_14 (xs : List Item) :
    check_72e9a35c3025_14 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_72e9a35c3025_14 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_72e9a35c3025_14 (List.replicate 2 .yes) = .clear := by decide
example : check_72e9a35c3025_14 (List.replicate 2 .unknown) = .pending := by decide
example : check_72e9a35c3025_14 (List.replicate 1 .no) = .wrongCount := by decide

/- 《邯郸市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e60fb26de7
原文
第二条　本条例适用于本市行政区域内开展的志愿服务以及与志愿服务有关的活动。
地域和事项 · 「本条例适用于本市行政区域内开展的志愿服务以及与志愿服务有关的活动。」
-/
def domain_b4b6f1ff7d0c_2 : Domain := ⟨"河北省", "邯郸市", "开展的志愿服务以及与志愿服务有关的活动", false⟩
def check_b4b6f1ff7d0c_2 := route domain_b4b6f1ff7d0c_2
theorem rule_b4b6f1ff7d0c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b4b6f1ff7d0c_2 p c fact other = .included ↔ territory domain_b4b6f1ff7d0c_2 p c ∧
    fact domain_b4b6f1ff7d0c_2.subject = .yes ∧ (domain_b4b6f1ff7d0c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b4b6f1ff7d0c_2 p c fact other
example : check_b4b6f1ff7d0c_2 "河北省" "邯郸市" (fun _ => .yes) .no = .included := by decide
example : check_b4b6f1ff7d0c_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b4b6f1ff7d0c_2 "河北省" "邯郸市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《邯郸市新型墙体材料与建筑保温材料促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128078daa4962
原文
第二条　 
本市行政区域内新型墙体材料、建筑保温材料和相关技术的推广应用以及监督管理，适用本条例。
本条例所称新型墙体材料，是指符合国家、省相关技术标准、产业政策和产业导向，以非粘土为主要原料生产的，具有节能、节土、环保等功能的建筑墙体材料。
本条例所称建筑保温材料，是指用于建造节能建筑的各种保温材料，包括屋面和墙体保温材料等。
地域和事项 · 「本市行政区域内新型墙体材料、建筑保温材料和相关技术的推广应用以及监督管理，适用本条例。」
-/
def domain_7c5832d1aa36_2 : Domain := ⟨"河北省", "邯郸市", "新型墙体材料、建筑保温材料和相关技术的推广应用以及监督管理", false⟩
def check_7c5832d1aa36_2 := route domain_7c5832d1aa36_2
theorem rule_7c5832d1aa36_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7c5832d1aa36_2 p c fact other = .included ↔ territory domain_7c5832d1aa36_2 p c ∧
    fact domain_7c5832d1aa36_2.subject = .yes ∧ (domain_7c5832d1aa36_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7c5832d1aa36_2 p c fact other
example : check_7c5832d1aa36_2 "河北省" "邯郸市" (fun _ => .yes) .no = .included := by decide
example : check_7c5832d1aa36_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7c5832d1aa36_2 "河北省" "邯郸市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《邯郸市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9080f4854bcc
原文
第二条　本条例适用于本市行政区域内的气象灾害防御活动。
本条例所称气象灾害，是指台风、暴雨（雪）、寒潮、大风（沙尘暴）、低温、高温、干旱、雷电、冰雹和大雾等所造成的灾害。
地域和事项 · 「本条例适用于本市行政区域内的气象灾害防御活动。」
-/
def domain_f1b305a135e4_2 : Domain := ⟨"河北省", "邯郸市", "的气象灾害防御活动", false⟩
def check_f1b305a135e4_2 := route domain_f1b305a135e4_2
theorem rule_f1b305a135e4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f1b305a135e4_2 p c fact other = .included ↔ territory domain_f1b305a135e4_2 p c ∧
    fact domain_f1b305a135e4_2.subject = .yes ∧ (domain_f1b305a135e4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f1b305a135e4_2 p c fact other
example : check_f1b305a135e4_2 "河北省" "邯郸市" (fun _ => .yes) .no = .included := by decide
example : check_f1b305a135e4_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f1b305a135e4_2 "河北省" "邯郸市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《邯郸市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9080f4854bcc
原文
第七条　气象灾害防御规划应当包括下列内容：
（一）气象灾害防御的指导思想、原则、目标和任务；
（二）气象灾害现状、影响评估和发展趋势；
（三）气象灾害防御关键时段、重点防御区域和防御标准；
（四）气象灾害的分类防御要求；
（五）气象灾害防御系统及相关基础设施建设；
（六）气象灾害的防御、救援措施；
（七）法律、法规、规章规定应当纳入防御规划的其他内容。
分项义务 · 「气象灾害防御规划应当包括下列内容：」
-/
def check_f1b305a135e4_7 := review .obligation 7
theorem rule_f1b305a135e4_7 (xs : List Item) :
    check_f1b305a135e4_7 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_f1b305a135e4_7 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_f1b305a135e4_7 (List.replicate 7 .yes) = .clear := by decide
example : check_f1b305a135e4_7 (List.replicate 7 .unknown) = .pending := by decide
example : check_f1b305a135e4_7 (List.replicate 6 .no) = .wrongCount := by decide

/- 《邯郸市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9080f4854bcc
原文
第二十三条　气象灾害应急预案应当包括下列内容：
（一）气象灾害的性质和等级；
（二）气象灾害应急组织指挥体系及有关部门职责；
（三）气象灾害预防与预警机制；
（四）气象灾害应急预案启动和响应程序；
（五）气象灾害应急处置和保障措施；
（六）灾害评估及灾后恢复、重建措施。
分项义务 · 「气象灾害应急预案应当包括下列内容：」
-/
def check_f1b305a135e4_23 := review .obligation 6
theorem rule_f1b305a135e4_23 (xs : List Item) :
    check_f1b305a135e4_23 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f1b305a135e4_23 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f1b305a135e4_23 (List.replicate 6 .yes) = .clear := by decide
example : check_f1b305a135e4_23 (List.replicate 6 .unknown) = .pending := by decide
example : check_f1b305a135e4_23 (List.replicate 5 .no) = .wrongCount := by decide

/- 《邯郸市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699018dad1d9e
原文
第三条　在本市行政区域内开发、利用、节约、保护和管理水资源，适用本条例。
地域和事项 · 「在本市行政区域内开发、利用、节约、保护和管理水资源，适用本条例。」
-/
def domain_f0d16e0372f3_3 : Domain := ⟨"河北省", "邯郸市", "开发、利用、节约、保护和管理水资源", false⟩
def check_f0d16e0372f3_3 := route domain_f0d16e0372f3_3
theorem rule_f0d16e0372f3_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f0d16e0372f3_3 p c fact other = .included ↔ territory domain_f0d16e0372f3_3 p c ∧
    fact domain_f0d16e0372f3_3.subject = .yes ∧ (domain_f0d16e0372f3_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_f0d16e0372f3_3 p c fact other
example : check_f0d16e0372f3_3 "河北省" "邯郸市" (fun _ => .yes) .no = .included := by decide
example : check_f0d16e0372f3_3 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f0d16e0372f3_3 "河北省" "邯郸市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《邯郸市消防车通道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761e00b537a5d
原文
第二条　本市行政区域内消防车通道规划、建设、维护和管理工作，适用本条例。
本条例所称消防车通道，是指满足消防救援车辆通行和作业要求，在火灾扑救和应急救援时供消防救援人员、车辆、装备通行的道路以及消防车登高操作场地、消防车取水通道等。
地域和事项 · 「本市行政区域内消防车通道规划、建设、维护和管理工作，适用本条例。」
-/
def domain_27c0784fdc5b_2 : Domain := ⟨"河北省", "邯郸市", "消防车通道规划、建设、维护和管理工作", false⟩
def check_27c0784fdc5b_2 := route domain_27c0784fdc5b_2
theorem rule_27c0784fdc5b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_27c0784fdc5b_2 p c fact other = .included ↔ territory domain_27c0784fdc5b_2 p c ∧
    fact domain_27c0784fdc5b_2.subject = .yes ∧ (domain_27c0784fdc5b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_27c0784fdc5b_2 p c fact other
example : check_27c0784fdc5b_2 "河北省" "邯郸市" (fun _ => .yes) .no = .included := by decide
example : check_27c0784fdc5b_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_27c0784fdc5b_2 "河北省" "邯郸市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《邯郸市烈士纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e19a17e3f2b
原文
第二条　本市行政区域内烈士纪念设施的保护与管理，适用本条例。
地域和事项 · 「本市行政区域内烈士纪念设施的保护与管理，适用本条例。」
-/
def domain_25cd46befd3f_2 : Domain := ⟨"河北省", "邯郸市", "烈士纪念设施的保护与管理", false⟩
def check_25cd46befd3f_2 := route domain_25cd46befd3f_2
theorem rule_25cd46befd3f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_25cd46befd3f_2 p c fact other = .included ↔ territory domain_25cd46befd3f_2 p c ∧
    fact domain_25cd46befd3f_2.subject = .yes ∧ (domain_25cd46befd3f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_25cd46befd3f_2 p c fact other
example : check_25cd46befd3f_2 "河北省" "邯郸市" (fun _ => .yes) .no = .included := by decide
example : check_25cd46befd3f_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_25cd46befd3f_2 "河北省" "邯郸市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文
第三十二条　燃气工作人员应当遵守下列规定：
（一）按照燃气计量装置示值抄收气费，另有合同约定的除外；
（二）按照公示的服务承诺、办理时限处理燃气用户报修等事项；
（三）开展入户维修、收费、安全检查等工作时佩带上岗证；
（四）提供专业、高效、文明、规范的服务。
分项义务 · 「燃气工作人员应当遵守下列规定：」
-/
def check_d2e797ab5d2c_32 := review .obligation 4
theorem rule_d2e797ab5d2c_32 (xs : List Item) :
    check_d2e797ab5d2c_32 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d2e797ab5d2c_32 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d2e797ab5d2c_32 (List.replicate 4 .yes) = .clear := by decide
example : check_d2e797ab5d2c_32 (List.replicate 4 .unknown) = .pending := by decide
example : check_d2e797ab5d2c_32 (List.replicate 3 .no) = .wrongCount := by decide

/- 《邯郸市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebb6044fd6755
原文
第二条　本条例适用于本市行政区域内的爱国卫生工作以及有关监督管理活动。
本条例所称爱国卫生工作，是指为了增强公共卫生意识，改善城乡卫生环境质量，倡导健康文明生活方式，消除危害健康因素，提高人民健康水平，动员全民参与的社会性卫生活动。
地域和事项 · 「本条例适用于本市行政区域内的爱国卫生工作以及有关监督管理活动。」
-/
def domain_6106e8ddad70_2 : Domain := ⟨"河北省", "邯郸市", "的爱国卫生工作以及有关监督管理活动", false⟩
def check_6106e8ddad70_2 := route domain_6106e8ddad70_2
theorem rule_6106e8ddad70_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6106e8ddad70_2 p c fact other = .included ↔ territory domain_6106e8ddad70_2 p c ∧
    fact domain_6106e8ddad70_2.subject = .yes ∧ (domain_6106e8ddad70_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6106e8ddad70_2 p c fact other
example : check_6106e8ddad70_2 "河北省" "邯郸市" (fun _ => .yes) .no = .included := by decide
example : check_6106e8ddad70_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6106e8ddad70_2 "河北省" "邯郸市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《邯郸市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebb6044fd6755
原文
第十五条　城市环境卫生应当符合下列标准：
（一）城市主次干道和街巷路面平整干净，照明设施完善；
（二）生活垃圾分类和收集容器配置齐全，收集运输体系完善，做到日产日清、分类处理；
（三）公共厕所设置规范、布局合理、清洁卫生、设施设备完好；
（四）城市水面、绿地保持洁净美观；
（五）商场、大中型超市、农贸市场、公共文化等场所卫生制度健全，管理规范，卫生设施设备齐全，配备与经营规模相适应的卫生管理和保洁人员；
（六）建筑工地符合国家卫生和环保标准，待建工地按规定管理，围挡规范；
（七）单位和居民小区的庭院、楼道等公共区域或者公共部位保持干净整洁，无乱堆乱放，无违规饲养家畜家禽；
（八）国家、省、市规定的其他城市环境卫生标准。
分项义务 · 「城市环境卫生应当符合下列标准：」
-/
def check_6106e8ddad70_15 := review .obligation 8
theorem rule_6106e8ddad70_15 (xs : List Item) :
    check_6106e8ddad70_15 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_6106e8ddad70_15 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_6106e8ddad70_15 (List.replicate 8 .yes) = .clear := by decide
example : check_6106e8ddad70_15 (List.replicate 8 .unknown) = .pending := by decide
example : check_6106e8ddad70_15 (List.replicate 7 .no) = .wrongCount := by decide

/- 《邯郸市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebb6044fd6755
原文
第十六条　农村环境卫生应当符合下列标准：
（一）道路平整，环境整洁，无明显坑洼积水，无垃圾死角；
（二）墙壁、门面、电线杆、树木无乱贴乱画；
（三）庭院内外卫生清洁，物品堆放整齐，无侵街占道现象；
（四）河道、水塘、水沟等水体无漂浮垃圾；
（五）使用无害化卫生厕所；
（六）推行城乡一体化垃圾处理，对远离城市和垃圾处理场、不具备城乡一体化垃圾处理条件的村庄，应当采取“村收集、乡镇转运、县级处理”的方式处置；
（七）畜禽实行圈养，规模化畜禽养殖场、畜禽养殖户应当远离村庄和人群聚集地；
（八）建立村庄卫生保洁制度，根据人口密度、作业半径、劳动强度等合理配置保洁员；
（九）国家、省、市规定的其他农村环境卫生标准。
分项义务 · 「农村环境卫生应当符合下列标准：」
-/
def check_6106e8ddad70_16 := review .obligation 9
theorem rule_6106e8ddad70_16 (xs : List Item) :
    check_6106e8ddad70_16 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_6106e8ddad70_16 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_6106e8ddad70_16 (List.replicate 9 .yes) = .clear := by decide
example : check_6106e8ddad70_16 (List.replicate 9 .unknown) = .pending := by decide
example : check_6106e8ddad70_16 (List.replicate 8 .no) = .wrongCount := by decide

/- 《邯郸市电动自行车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692bd93d30a1
原文
第四条　市、县级人民政府有关部门应当履行下列职责：
（一）市场监督管理部门负责电动自行车及其零部件等产品生产、销售的产品质量安全监督管理和电动自行车的强制性产品认证的监督管理；
（二）公安机关交通管理部门负责电动自行车的道路通行安全管理，公安派出所对村民委员会、居民委员会、物业服务企业等履行电动自行车消防安全管理责任情况开展监督检查；
（三）消防救援机构负责电动自行车消防安全综合监督管理工作；
（四）自然资源和规划部门或者行政审批部门负责新建公共建筑、住宅小区电动自行车停放、充电场所的规划管理工作；
（五）住房和城乡建设部门负责指导督促既有住宅小区电动自行车停放充电场所建设，监督检查物业服务企业履行电动自行车消防安全管理责任；
（六）教育、工业和信息化、财政、生态环境、交通运输、城市管理、行政审批、商务、应急管理、邮政管理等有关部门和单位应当按照各自职责做好电动自行车安全管理的相关工作。
相关部门和单位应当建立信息共享和协作机制，通过情况通报、联合执法、案件移送等方式，加强电动自行车安全管理工作。
分项义务 · 「市、县级人民政府有关部门应当履行下列职责：」
-/
def check_780e22bf05d0_4 := review .obligation 6
theorem rule_780e22bf05d0_4 (xs : List Item) :
    check_780e22bf05d0_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_780e22bf05d0_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_780e22bf05d0_4 (List.replicate 6 .yes) = .clear := by decide
example : check_780e22bf05d0_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_780e22bf05d0_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文
第二条　在本市行政区域内从事电梯生产（包括制造、安装、改造、修理）、经营、使用、维护保养、检验检测、安全评估、应急处置以及相关安全监督管理活动，适用本条例。
本条例所称电梯，包括载人(货)电梯、自动扶梯和自动人行道等。具体范围按照国家规定的特种设备目录以及特种设备安全技术规范确定。
地域和事项 · 「在本市行政区域内从事电梯生产（包括制造、安装、改造、修理）、经营、使用、维护保养、检验检测、安全评估、应急处置以及相关安全监督管理活动，适用本条例。」
-/
def domain_27b225a0a9f6_2 : Domain := ⟨"河北省", "邯郸市", "从事电梯生产（包括制造、安装、改造、修理）、经营、使用、维护保养、检验检测、安全评估、应急处置以及相关安全监督管理活动", false⟩
def check_27b225a0a9f6_2 := route domain_27b225a0a9f6_2
theorem rule_27b225a0a9f6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_27b225a0a9f6_2 p c fact other = .included ↔ territory domain_27b225a0a9f6_2 p c ∧
    fact domain_27b225a0a9f6_2.subject = .yes ∧ (domain_27b225a0a9f6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_27b225a0a9f6_2 p c fact other
example : check_27b225a0a9f6_2 "河北省" "邯郸市" (fun _ => .yes) .no = .included := by decide
example : check_27b225a0a9f6_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_27b225a0a9f6_2 "河北省" "邯郸市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文
第二十四条　乘客乘用电梯时，应当服从相关人员的管理，不得实施下列行为：
（一）乘坐超过额定载重量等明示处于非正常状态的电梯；
（二）破坏电梯安全警示标志、报警装置或者电梯零部件及电梯附属设施；
（三）采用扒、撞、拍、踢等非正常手段开启电梯层门、轿厢门；
（四）用身体或者物品阻止电梯关门；
（五）在电梯轿厢内吸烟、打闹、蹦跳；
（六）在运行的自动扶梯、自动人行道上逆行或者在其出入口滞留；
（七）其他危及电梯安全运行的行为。
监护人应当履行对被监护人安全、文明乘用电梯的监护义务。
分项禁止 · 「乘客乘用电梯时，应当服从相关人员的管理，不得实施下列行为：」
-/
def check_27b225a0a9f6_24 := review .prohibition 7
theorem rule_27b225a0a9f6_24 (xs : List Item) :
    check_27b225a0a9f6_24 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_27b225a0a9f6_24 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_27b225a0a9f6_24 (List.replicate 7 .no) = .clear := by decide
example : check_27b225a0a9f6_24 (List.replicate 7 .unknown) = .pending := by decide
example : check_27b225a0a9f6_24 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《邯郸市磁州窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae5d5a396664
原文
第二条　本市行政区域内磁州窑文化的保护、传承和利用等活动，适用本条例。
地域和事项 · 「本市行政区域内磁州窑文化的保护、传承和利用等活动，适用本条例。」
-/
def domain_d3dc80683c58_2 : Domain := ⟨"河北省", "邯郸市", "磁州窑文化的保护、传承和利用等活动", false⟩
def check_d3dc80683c58_2 := route domain_d3dc80683c58_2
theorem rule_d3dc80683c58_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d3dc80683c58_2 p c fact other = .included ↔ territory domain_d3dc80683c58_2 p c ∧
    fact domain_d3dc80683c58_2.subject = .yes ∧ (domain_d3dc80683c58_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d3dc80683c58_2 p c fact other
example : check_d3dc80683c58_2 "河北省" "邯郸市" (fun _ => .yes) .no = .included := by decide
example : check_d3dc80683c58_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d3dc80683c58_2 "河北省" "邯郸市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《邯郸市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128167cfc5733
原文
第二条　本条例适用于本市行政区域内职业院校与企业、行业组织的合作。
地域和事项 · 「本条例适用于本市行政区域内职业院校与企业、行业组织的合作。」
-/
def domain_68c7473b2872_2 : Domain := ⟨"河北省", "邯郸市", "职业院校与企业、行业组织的合作", false⟩
def check_68c7473b2872_2 := route domain_68c7473b2872_2
theorem rule_68c7473b2872_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_68c7473b2872_2 p c fact other = .included ↔ territory domain_68c7473b2872_2 p c ∧
    fact domain_68c7473b2872_2.subject = .yes ∧ (domain_68c7473b2872_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_68c7473b2872_2 p c fact other
example : check_68c7473b2872_2 "河北省" "邯郸市" (fun _ => .yes) .no = .included := by decide
example : check_68c7473b2872_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_68c7473b2872_2 "河北省" "邯郸市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《邯郸市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128064a9c47fb
原文
第七条　检察机关在预防职务犯罪工作中应当履行下列职责：
（一）制定和组织实施预防职务犯罪工作计划；
（二）督促和帮助预防单位开展预防职务犯罪宣传教育活动；
（三）向预防单位提出预防职务犯罪检察建议；
（四）研究职务犯罪的特点和规律，提出预防对策；
（五）会同监察、审计机关对预防职务犯罪工作进行检查；
（六）总结推广预防职务犯罪工作经验；
（七）其他应当由检察机关负责的事项。
分项义务 · 「检察机关在预防职务犯罪工作中应当履行下列职责：」
-/
def check_a6cfcb8bb40d_7 := review .obligation 7
theorem rule_a6cfcb8bb40d_7 (xs : List Item) :
    check_a6cfcb8bb40d_7 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_a6cfcb8bb40d_7 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_a6cfcb8bb40d_7 (List.replicate 7 .yes) = .clear := by decide
example : check_a6cfcb8bb40d_7 (List.replicate 7 .unknown) = .pending := by decide
example : check_a6cfcb8bb40d_7 (List.replicate 6 .no) = .wrongCount := by decide

/- 《邯郸市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128064a9c47fb
原文
第八条　预防单位在预防职务犯罪工作中应当履行下列职责：
（一）制定本单位预防职务犯罪工作方案；
（二）对本单位人员进行预防职务犯罪宣传教育；
（三）建立和完善本单位预防职务犯罪制度；
（四）接受检察机关及监察、审计机关对本单位预防职务犯罪工作的指导和监督；
（五）其他应当由预防单位负责办理的事项。
分项义务 · 「预防单位在预防职务犯罪工作中应当履行下列职责：」
-/
def check_a6cfcb8bb40d_8 := review .obligation 5
theorem rule_a6cfcb8bb40d_8 (xs : List Item) :
    check_a6cfcb8bb40d_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_a6cfcb8bb40d_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_a6cfcb8bb40d_8 (List.replicate 5 .yes) = .clear := by decide
example : check_a6cfcb8bb40d_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_a6cfcb8bb40d_8 (List.replicate 4 .no) = .wrongCount := by decide

end LocalLaw.Supplement
