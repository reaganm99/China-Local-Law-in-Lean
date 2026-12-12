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

/- 《防城港市京族文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe2dc86d5d8f
原文
第二条　本市行政区域内京族文化的保护、传承和发展，适用本条例。
地域和事项 · 「本市行政区域内京族文化的保护、传承和发展，适用本条例。」
-/
def domain_f631fac10cb9_2 : Domain := ⟨"广西壮族自治区", "防城港市", "京族文化的保护、传承和发展", false⟩
def check_f631fac10cb9_2 := route domain_f631fac10cb9_2
theorem rule_f631fac10cb9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f631fac10cb9_2 p c fact other = .included ↔ territory domain_f631fac10cb9_2 p c ∧
    fact domain_f631fac10cb9_2.subject = .yes ∧ (domain_f631fac10cb9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f631fac10cb9_2 p c fact other
example : check_f631fac10cb9_2 "广西壮族自治区" "防城港市" (fun _ => .yes) .no = .included := by decide
example : check_f631fac10cb9_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f631fac10cb9_2 "广西壮族自治区" "防城港市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《防城港市京族文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe2dc86d5d8f
原文
第六条　市、东兴市人民政府文化主管部门负责本行政区域内京族文化保护工作，履行下列职责：
（一）宣传、实施京族文化保护的法律、法规；
（二）指导、监督京族文化保护工作；
（三）组织开展京族文化调查、保存、研究、传承、传播、交流、利用；
（四）编制、管理京族文化保护名录；
（五）依照职权组织评审、推荐京族文化申报各级文物保护单位、非物质文化遗产代表性项目，认定非物质文化遗产代表性项目保护单位和代表性传承人；
（六）开展与京族文化保护有关的其他工作。
民族工作部门负责京族语言文字管理工作，指导京族语言文字研究和保护工作，指导京族古籍的收集、整理工作。
教育主管部门应当统筹协调对京族聚居地的教育帮扶，配合文化主管部门开展京族文化传承工作。
卫生健康主管部门应当会同科技等有关主管部门开展京族传统医药的调查、研究、保护与利用工作。
发展改革、公安、财政、自然资源、生态环境、住房城乡建设、市场监督等主管部门应当按照各自职责做好京族文化保护工作。
分项义务 · 「市、东兴市人民政府文化主管部门负责本行政区域内京族文化保护工作，履行下列职责：」
-/
def check_f631fac10cb9_6 := review .obligation 6
theorem rule_f631fac10cb9_6 (xs : List Item) :
    check_f631fac10cb9_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f631fac10cb9_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f631fac10cb9_6 (List.replicate 6 .yes) = .clear := by decide
example : check_f631fac10cb9_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_f631fac10cb9_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《防城港市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064
原文
第二十三条　运营企业在线路特许经营协议履行期限内有下列情形之一的，交通运输主管部门可以终止其线路运营权，并解除线路特许经营协议：
（一）运营服务质量连续两年评估不合格，经整改仍不合格或者整改期间又发生社会影响较大生产安全责任事故的；
（二）未履行线路特许经营协议，交通运输主管部门要求整改而未整改的；
（三）因破产、解散等原因无法继续履行特许经营协议的；
（四）有法律法规规定的其他重大违法行为的。
运营企业因前款规定被交通运输主管部门终止线路运营权的，由此造成的损失以及产生的应急处置费用由运营企业独立承担。
列举情形之一 · 「运营企业在线路特许经营协议履行期限内有下列情形之一的，交通运输主管部门可以终止其线路运营权，并解除线路特许经营协议：」
-/
def check_3ef4a50c3a1c_23 := review .alternative 4
theorem rule_3ef4a50c3a1c_23 (xs : List Item) :
    check_3ef4a50c3a1c_23 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_3ef4a50c3a1c_23 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_3ef4a50c3a1c_23 (List.replicate 4 .no) = .clear := by decide
example : check_3ef4a50c3a1c_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_3ef4a50c3a1c_23 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《防城港市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064
原文
第二十六条　运营企业应当遵守下列规定：
（一）配备与运营企业运营规模相适应的管理人员；
（二）落实治安防范措施，协助公安机关做好公共汽车客运治安管理工作；
（三）加强对驾驶员、乘务员等从业人员的职业道德、安全管理、应急处置等方面的培训和考核；
（四）定期对公共汽车客运车辆及其安全设施设备进行检测、维护、更新；
（五）不得强迫驾驶员、乘务员、调度员等从业人员违章作业；
（六）不得擅自将公共汽车客运车辆用于非公共汽车客运运营；
（七）不得擅自调整运营线路、站点、时间和班次；
（八）不得擅自停运、罢运；
（九）不得擅自转让、出租或者以承包、挂靠等方式变相转让、出租线路运营权；
（十）履行法律法规规定的其他义务。
分项义务 · 「运营企业应当遵守下列规定：」
-/
def check_3ef4a50c3a1c_26 := review .obligation 10
theorem rule_3ef4a50c3a1c_26 (xs : List Item) :
    check_3ef4a50c3a1c_26 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_3ef4a50c3a1c_26 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_3ef4a50c3a1c_26 (List.replicate 10 .yes) = .clear := by decide
example : check_3ef4a50c3a1c_26 (List.replicate 10 .unknown) = .pending := by decide
example : check_3ef4a50c3a1c_26 (List.replicate 9 .no) = .wrongCount := by decide

/- 《防城港市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064
原文
第二十七条　运营企业投放的公共汽车客运车辆应当符合下列要求：
（一）车辆性能、尾气排放符合国家有关技术标准；
（二）车辆整洁卫生、标志标识清晰；
（三）配置并使用车辆动态监控系统、车载监控视频、智能指挥调度设备设施；
（四）配置灭火器、安全锤、爆玻器等应急设备；
（五）法律法规规定的其他要求。
新增、更新公共汽车客运车辆应当使用新能源或者清洁能源车辆。
分项义务 · 「运营企业投放的公共汽车客运车辆应当符合下列要求：」
-/
def check_3ef4a50c3a1c_27 := review .obligation 5
theorem rule_3ef4a50c3a1c_27 (xs : List Item) :
    check_3ef4a50c3a1c_27 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_3ef4a50c3a1c_27 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_3ef4a50c3a1c_27 (List.replicate 5 .yes) = .clear := by decide
example : check_3ef4a50c3a1c_27 (List.replicate 5 .unknown) = .pending := by decide
example : check_3ef4a50c3a1c_27 (List.replicate 4 .no) = .wrongCount := by decide

/- 《防城港市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064
原文
第二十九条　乘坐公共汽车的乘客应当遵守下列规定：
（一）文明乘车，礼让老、幼、病、残、孕乘客；
（二）按照规定主动支付乘车费或者出示乘车优惠凭证，不得伪造、冒用乘车优惠凭证；
（三）不得在公共汽车或者场站内饮酒、吸烟、乞讨或者乱扔废弃物；
（四）不得携带犬、猫等宠物乘车，但是采取了保护措施的导盲犬除外；
（五）不得损坏车内设施或者在车内躺卧、蹬踏座位、将身体任何部位伸出窗外；
（六）不得携带易污染车厢环境以及易燃、易爆、剧毒等危险物品和国家规定的管制器具乘车；
（七）不得有强行上下车、辱骂威胁驾驶员、抢夺方向盘等影响运营安全以及妨碍车辆行驶、停靠的行为。
乘客违反前款第二项规定的，驾驶员、乘务员可以要求其补交乘车费；乘客违反前款第二项至第七项规定经劝阻无效的，驾驶员、乘务员可以拒绝为其提供运营服务。
分项义务 · 「乘坐公共汽车的乘客应当遵守下列规定：」
-/
def check_3ef4a50c3a1c_29 := review .obligation 7
theorem rule_3ef4a50c3a1c_29 (xs : List Item) :
    check_3ef4a50c3a1c_29 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_3ef4a50c3a1c_29 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_3ef4a50c3a1c_29 (List.replicate 7 .yes) = .clear := by decide
example : check_3ef4a50c3a1c_29 (List.replicate 7 .unknown) = .pending := by decide
example : check_3ef4a50c3a1c_29 (List.replicate 6 .no) = .wrongCount := by decide

/- 《防城港市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195b7ccd0e76286
原文
第十四条　重点管理区内养犬的，应当符合下列条件：
（一）个人养犬的，具有完全民事行为能力，且有固定居所；
（二）单位养犬的，有文物场所、仓库、施工场地等看护需求或者其他合理用途，配置犬笼、犬舍或者围墙等圈养设施，配备管理人员看管犬只；
（三）所养犬只符合规定的准养种类，并取得有效的犬只狂犬病免疫证明。
重点管理区内，养犬人因违反本规定在两年内累计受到行政处罚三次以上或者放任犬只伤害他人的，三年内不予办理养犬登记。
分项义务 · 「重点管理区内养犬的，应当符合下列条件：」
-/
def check_e51e5c80cafb_14 := review .obligation 3
theorem rule_e51e5c80cafb_14 (xs : List Item) :
    check_e51e5c80cafb_14 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_e51e5c80cafb_14 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_e51e5c80cafb_14 (List.replicate 3 .yes) = .clear := by decide
example : check_e51e5c80cafb_14 (List.replicate 3 .unknown) = .pending := by decide
example : check_e51e5c80cafb_14 (List.replicate 2 .no) = .wrongCount := by decide

/- 《防城港市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195b7ccd0e76286
原文
第十五条　重点管理区内申请犬只准养登记的，应当提交下列材料：
（一）个人或者单位的身份证明；
（二）养犬场所相关证明；
（三）有效的犬只狂犬病免疫证明；
（四）犬只近期照片。
分项义务 · 「重点管理区内申请犬只准养登记的，应当提交下列材料：」
-/
def check_e51e5c80cafb_15 := review .obligation 4
theorem rule_e51e5c80cafb_15 (xs : List Item) :
    check_e51e5c80cafb_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e51e5c80cafb_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e51e5c80cafb_15 (List.replicate 4 .yes) = .clear := by decide
example : check_e51e5c80cafb_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_e51e5c80cafb_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《防城港市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195b7ccd0e76286
原文
第十八条　一般管理区内养犬的，应当遵守下列规范：
（一）饲养危险犬应当圈养或者拴养；
（二）从事犬只经营性养殖的，应当配备犬笼、犬舍或者围墙等封闭安全防护设施，并在醒目位置设置警示标识。
一般管理区内饲养的危险犬，不得进入重点管理区。确因疾病诊疗需要进入重点管理区的，养犬人应当为犬只佩戴嘴套并使用犬绳（链）牵领或者装入犬笼（袋）。
倡导对危险犬以外的其他种类犬只进行圈养或者拴养，每户饲养犬只不超过三只。
分项义务 · 「一般管理区内养犬的，应当遵守下列规范：」
-/
def check_e51e5c80cafb_18 := review .obligation 2
theorem rule_e51e5c80cafb_18 (xs : List Item) :
    check_e51e5c80cafb_18 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_e51e5c80cafb_18 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_e51e5c80cafb_18 (List.replicate 2 .yes) = .clear := by decide
example : check_e51e5c80cafb_18 (List.replicate 2 .unknown) = .pending := by decide
example : check_e51e5c80cafb_18 (List.replicate 1 .no) = .wrongCount := by decide

/- 《防城港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842c645aeb0086
原文
第二条　本市行政区域内农贸市场的规划建设、经营管理等活动，适用本条例。
地域和事项 · 「本市行政区域内农贸市场的规划建设、经营管理等活动，适用本条例。」
-/
def domain_46ffe9ea3ee1_2 : Domain := ⟨"广西壮族自治区", "防城港市", "农贸市场的规划建设、经营管理等活动", false⟩
def check_46ffe9ea3ee1_2 := route domain_46ffe9ea3ee1_2
theorem rule_46ffe9ea3ee1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_46ffe9ea3ee1_2 p c fact other = .included ↔ territory domain_46ffe9ea3ee1_2 p c ∧
    fact domain_46ffe9ea3ee1_2.subject = .yes ∧ (domain_46ffe9ea3ee1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_46ffe9ea3ee1_2 p c fact other
example : check_46ffe9ea3ee1_2 "广西壮族自治区" "防城港市" (fun _ => .yes) .no = .included := by decide
example : check_46ffe9ea3ee1_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_46ffe9ea3ee1_2 "广西壮族自治区" "防城港市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文
第二条　本条例适用于本市行政区域内城市建成区以及市、县（市、区）人民政府划定并公布的其他实行城市化管理区域的市容和环境卫生管理活动。
地域和事项 · 「本条例适用于本市行政区域内城市建成区以及市、县（市、区）人民政府划定并公布的其他实行城市化管理区域的市容和环境卫生管理活动。」
-/
def domain_4ea739918036_2 : Domain := ⟨"广西壮族自治区", "防城港市", "城市建成区以及市、县（市、区）人民政府划定并公布的其他实行城市化管理区域的市容和环境卫生管理活动", false⟩
def check_4ea739918036_2 := route domain_4ea739918036_2
theorem rule_4ea739918036_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4ea739918036_2 p c fact other = .included ↔ territory domain_4ea739918036_2 p c ∧
    fact domain_4ea739918036_2.subject = .yes ∧ (domain_4ea739918036_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4ea739918036_2 p c fact other
example : check_4ea739918036_2 "广西壮族自治区" "防城港市" (fun _ => .yes) .no = .included := by decide
example : check_4ea739918036_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4ea739918036_2 "广西壮族自治区" "防城港市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文
第二十七条　海域及沿海沙滩、河道、湖泊等城市公共水域的容貌应当符合下列要求：
（一）水面漂浮的垃圾、杂物及时清理，保持水面清洁；
（二）驳岸、护栏、涵闸、泵站、亲水平台等设施外观与周围环境相协调，无存积污物、垃圾；
（三）城区河道、海湾驳岸的排水口设置在隐蔽处或者采取措施遮挡，保持驳岸立面整洁。
分项义务 · 「海域及沿海沙滩、河道、湖泊等城市公共水域的容貌应当符合下列要求：」
-/
def check_4ea739918036_27 := review .obligation 3
theorem rule_4ea739918036_27 (xs : List Item) :
    check_4ea739918036_27 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_4ea739918036_27 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_4ea739918036_27 (List.replicate 3 .yes) = .clear := by decide
example : check_4ea739918036_27 (List.replicate 3 .unknown) = .pending := by decide
example : check_4ea739918036_27 (List.replicate 2 .no) = .wrongCount := by decide

/- 《防城港市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f8d94e1e72
原文
第二条　本市行政区域内城市建成区和市、县（市、区）人民政府划定并公布的其他实行城市化管理的区域内建筑垃圾的排放、运输、消纳、利用等处置活动及其监督管理，适用本条例。
地域和事项 · 「本市行政区域内城市建成区和市、县（市、区）人民政府划定并公布的其他实行城市化管理的区域内建筑垃圾的排放、运输、消纳、利用等处置活动及其监督管理，适用本条例。」
-/
def domain_896600d8b3fc_2 : Domain := ⟨"广西壮族自治区", "防城港市", "城市建成区和市、县（市、区）人民政府划定并公布的其他实行城市化管理的区域内建筑垃圾的排放、运输、消纳、利用等处置活动及其监督管理", false⟩
def check_896600d8b3fc_2 := route domain_896600d8b3fc_2
theorem rule_896600d8b3fc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_896600d8b3fc_2 p c fact other = .included ↔ territory domain_896600d8b3fc_2 p c ∧
    fact domain_896600d8b3fc_2.subject = .yes ∧ (domain_896600d8b3fc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_896600d8b3fc_2 p c fact other
example : check_896600d8b3fc_2 "广西壮族自治区" "防城港市" (fun _ => .yes) .no = .included := by decide
example : check_896600d8b3fc_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_896600d8b3fc_2 "广西壮族自治区" "防城港市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《防城港市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f8d94e1e72
原文
第十一条　施工单位应当编制建筑垃圾处理方案，并在工程开工前向项目所在地城市管理主管部门备案。
前款规定的建筑垃圾处理方案，应当包括下列内容：
（一）工程项目名称、建设单位和施工单位；
（二）建筑垃圾产生地点、建筑垃圾种类和数量；
（三）与取得建筑垃圾运输许可的企业签订的建筑垃圾运输合同；
（四）与取得建筑垃圾消纳许可的消纳场或者已备案的回填场地签订的同意消纳合同；
（五）法律、法规规定的其他内容。
分项义务 · 「前款规定的建筑垃圾处理方案，应当包括下列内容：」
-/
def check_896600d8b3fc_11 := review .obligation 5
theorem rule_896600d8b3fc_11 (xs : List Item) :
    check_896600d8b3fc_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_896600d8b3fc_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_896600d8b3fc_11 (List.replicate 5 .yes) = .clear := by decide
example : check_896600d8b3fc_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_896600d8b3fc_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《防城港市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f8d94e1e72
原文
第十五条　土石方作业施工现场应当遵守下列规定：
（一）设置符合标准的围挡设施；
（二）进出路口路面硬化处理；
（三）配备车辆冲洗设施并有效使用；
（四）配备洒水降尘设备并有效使用；
（五）按照规定对裸露地面采取覆盖等防尘措施；
（六）法律、法规规定的其他要求。
分项义务 · 「土石方作业施工现场应当遵守下列规定：」
-/
def check_896600d8b3fc_15 := review .obligation 6
theorem rule_896600d8b3fc_15 (xs : List Item) :
    check_896600d8b3fc_15 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_896600d8b3fc_15 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_896600d8b3fc_15 (List.replicate 6 .yes) = .clear := by decide
example : check_896600d8b3fc_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_896600d8b3fc_15 (List.replicate 5 .no) = .wrongCount := by decide

/- 《防城港市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f8d94e1e72
原文
第十八条　从事建筑垃圾运输的企业和个人，应当向城市管理主管部门申请建筑垃圾运输许可。
企业申请建筑垃圾运输许可，应当符合下列条件：
（一）依法取得道路运输经营资格；
（二）具有健全的运输车辆运营、安全、质量、保养、行政管理制度并得到有效执行；
（三）运输车辆具备全密闭运输机械装置或者密闭苫盖装置，安装行驶记录仪、装卸记录仪、卫星定位等电子装置以及相应的建筑垃圾分类运输设备；
（四）法律、法规规定的其他条件。
个人可以申请承运零星建筑垃圾运输许可，除需符合前款第三项、第四项规定外，运输车辆应当为允许在城市通行的车长小于六米且总质量小于四千五百千克的轻型载货汽车。
城市管理主管部门应当向符合申请条件的企业和个人颁发建筑垃圾运输许可证，并按核准的运输车辆数量配发建筑垃圾运输标识。取得建筑垃圾运输许可的企业和个人应当使用经过核准的车辆从事建筑垃圾运输；增加运输车辆的，应当经城市管理主管部门核准。
分项义务 · 「企业申请建筑垃圾运输许可，应当符合下列条件：」
-/
def check_896600d8b3fc_18 := review .obligation 4
theorem rule_896600d8b3fc_18 (xs : List Item) :
    check_896600d8b3fc_18 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_896600d8b3fc_18 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_896600d8b3fc_18 (List.replicate 4 .yes) = .clear := by decide
example : check_896600d8b3fc_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_896600d8b3fc_18 (List.replicate 3 .no) = .wrongCount := by decide

/- 《防城港市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f8d94e1e72
原文
第十九条　取得建筑垃圾运输许可的企业或者个人从事建筑垃圾运输，应当遵守下列规定：
（一）保持车辆整洁、密闭运输，不得拖泥行驶，不得沿途泄露、遗撒；
（二）运输车辆随车携带建筑垃圾运输标识；
（三）运输车辆的行驶记录仪、装卸记录仪及卫星定位等电子装置确保正常使用；
（四）运输车辆按照规定的路线、时间行驶；
（五）将建筑垃圾运输至取得建筑垃圾消纳许可的消纳场或者已备案的回填场地；
（六）法律、法规规定的其他要求。
分项义务 · 「取得建筑垃圾运输许可的企业或者个人从事建筑垃圾运输，应当遵守下列规定：」
-/
def check_896600d8b3fc_19 := review .obligation 6
theorem rule_896600d8b3fc_19 (xs : List Item) :
    check_896600d8b3fc_19 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_896600d8b3fc_19 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_896600d8b3fc_19 (List.replicate 6 .yes) = .clear := by decide
example : check_896600d8b3fc_19 (List.replicate 6 .unknown) = .pending := by decide
example : check_896600d8b3fc_19 (List.replicate 5 .no) = .wrongCount := by decide

/- 《防城港市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f8d94e1e72
原文
第二十五条　建筑垃圾消纳场应当遵守下列规定：
（一）不得消纳建筑垃圾以外的其他垃圾和含有危险废物的建筑垃圾；
（二）制定环境卫生管理制度，设置符合相关标准的围挡，配备清洁运输车辆的相关设备设施，硬化进出路口、场内道路，采用清洗除尘装置和覆盖措施，防止消纳过程中产生的污染；
（三）制定安全管理制度，安排专人进行现场管理，建立完整的原始记录台帐，如实填报建筑垃圾处置相关报表；
（四）法律、法规的其他规定。
分项义务 · 「建筑垃圾消纳场应当遵守下列规定：」
-/
def check_896600d8b3fc_25 := review .obligation 4
theorem rule_896600d8b3fc_25 (xs : List Item) :
    check_896600d8b3fc_25 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_896600d8b3fc_25 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_896600d8b3fc_25 (List.replicate 4 .yes) = .clear := by decide
example : check_896600d8b3fc_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_896600d8b3fc_25 (List.replicate 3 .no) = .wrongCount := by decide

/- 《防城港市小广告发布管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e5605d80399
原文
第二条　本条例适用于本市行政区域内城市建成区以及市、县（市、区）人民政府划定并公布的其他实行城市化管理区域的小广告发布及其管理等活动。
地域和事项 · 「本条例适用于本市行政区域内城市建成区以及市、县（市、区）人民政府划定并公布的其他实行城市化管理区域的小广告发布及其管理等活动。」
-/
def domain_f2f61df2a5ee_2 : Domain := ⟨"广西壮族自治区", "防城港市", "城市建成区以及市、县（市、区）人民政府划定并公布的其他实行城市化管理区域的小广告发布及其管理等活动", false⟩
def check_f2f61df2a5ee_2 := route domain_f2f61df2a5ee_2
theorem rule_f2f61df2a5ee_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f2f61df2a5ee_2 p c fact other = .included ↔ territory domain_f2f61df2a5ee_2 p c ∧
    fact domain_f2f61df2a5ee_2.subject = .yes ∧ (domain_f2f61df2a5ee_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f2f61df2a5ee_2 p c fact other
example : check_f2f61df2a5ee_2 "广西壮族自治区" "防城港市" (fun _ => .yes) .no = .included := by decide
example : check_f2f61df2a5ee_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f2f61df2a5ee_2 "广西壮族自治区" "防城港市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《防城港市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32c241c51803
原文
第二十六条　有下列情形之一的，应当免收机动车停车费：
（一）在人员密集场所和城市主干道以外，不存在明显停车供需矛盾的道路停车泊位停放的；
（二）执行军（警）务、消防、救护、应急抢险任务以及进行市政维修、环境卫生作业的；
（三）党政机关、群团组织和法律法规授权的具有公共事务管理职能的组织在办公时间内为外来办事车辆提供停车服务的；
（四）发生突发性事件时，按照公安机关交通管理部门要求停放的；
（五）持有残疾人驾驶证的驾驶人停放残疾人专用机动车的；
（六）法律、法规规定的其他情形。
元旦、春节、清明节、劳动节、端午节、中秋节、国庆节、“壮族三月三”放假调休日期间，免收道路停车泊位停车费。
列举情形之一 · 「有下列情形之一的，应当免收机动车停车费：」
-/
def check_834900aadf97_26 := review .alternative 6
theorem rule_834900aadf97_26 (xs : List Item) :
    check_834900aadf97_26 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_834900aadf97_26 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_834900aadf97_26 (List.replicate 6 .no) = .clear := by decide
example : check_834900aadf97_26 (List.replicate 6 .unknown) = .pending := by decide
example : check_834900aadf97_26 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《防城港市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32c241c51803
原文
第二十七条　机动车停车设施经营者应当遵守下列规定：
（一）制定并落实机动车停放、安全生产、环境卫生、配套设施、应急处置和场地维护保养等制度；
（二）在停车设施出入口的显著位置设置停车设施标志和公示牌，公示牌应当标明经营者名称、准停车型、定价方式、收费依据、收费标准、收费时段、车位数量、监督投诉电话等信息；
（三）妥善保管机动车停车信息，不得泄露个人隐私；
（四）按照公示的标准收费并提供收费票据；
（五）工作人员统一佩戴标识或者工作牌证；
（六）引导机动车有序进出和停放，维护停车秩序；
（七）保障无障碍停车泊位和新能源车专用停车泊位的规范使用；
（八）不得将道路停车泊位出租给单位、个人专用或者长期使用；
（九）法律、法规规定的其他情形。
分项义务 · 「机动车停车设施经营者应当遵守下列规定：」
-/
def check_834900aadf97_27 := review .obligation 9
theorem rule_834900aadf97_27 (xs : List Item) :
    check_834900aadf97_27 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_834900aadf97_27 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_834900aadf97_27 (List.replicate 9 .yes) = .clear := by decide
example : check_834900aadf97_27 (List.replicate 9 .unknown) = .pending := by decide
example : check_834900aadf97_27 (List.replicate 8 .no) = .wrongCount := by decide

/- 《防城港市海域污染防治规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a254bfeb05ddf
原文
第六条　在海域、沿海滩涂和入海河口从事水产养殖活动的单位和个人应当遵守下列规定：
（一）养殖范围、规模、密度等符合养殖水域滩涂规划的要求；
（二）按照规定建立养殖生产台账，如实填写并保存生产、用药记录；
（三）按照有关标准使用渔药、饵料、饲料、添加剂等养殖投入品；
（四）对病死的养殖水生动物及时进行无害化处理；
（五）对养殖过程中产生的养殖废弃物集中收集、转运上岸，投放到垃圾集中回收设施；
（六）不得在氮磷浓度严重超标的区域新增或者扩大投饵、投肥海水养殖规模；
（七）不得使用国家或者自治区禁止使用的药品和化合物；
（八）法律、法规规定的其他要求。
分项义务 · 「在海域、沿海滩涂和入海河口从事水产养殖活动的单位和个人应当遵守下列规定：」
-/
def check_0afc9aad1b2a_6 := review .obligation 8
theorem rule_0afc9aad1b2a_6 (xs : List Item) :
    check_0afc9aad1b2a_6 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_0afc9aad1b2a_6 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_0afc9aad1b2a_6 (List.replicate 8 .yes) = .clear := by decide
example : check_0afc9aad1b2a_6 (List.replicate 8 .unknown) = .pending := by decide
example : check_0afc9aad1b2a_6 (List.replicate 7 .no) = .wrongCount := by decide

/- 《防城港市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f3d03e40107
原文
第二条　本市行政区域内海岸带的保护、利用与管理，适用本条例。
本条例所称海岸带，是指海洋与陆地的交汇地带，包括海岸线向海洋一侧延伸的近岸海域和向陆地一侧延伸的滨海陆地。
向海洋一侧延伸的近岸海域范围为自海岸线向海一侧延伸至一千米等距线，向陆地一侧延伸的滨海陆地范围根据本条例的原则划定。
地域和事项 · 「本市行政区域内海岸带的保护、利用与管理，适用本条例。」
-/
def domain_dde4cba85065_2 : Domain := ⟨"广西壮族自治区", "防城港市", "海岸带的保护、利用与管理", false⟩
def check_dde4cba85065_2 := route domain_dde4cba85065_2
theorem rule_dde4cba85065_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dde4cba85065_2 p c fact other = .included ↔ territory domain_dde4cba85065_2 p c ∧
    fact domain_dde4cba85065_2.subject = .yes ∧ (domain_dde4cba85065_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dde4cba85065_2 p c fact other
example : check_dde4cba85065_2 "广西壮族自治区" "防城港市" (fun _ => .yes) .no = .included := by decide
example : check_dde4cba85065_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dde4cba85065_2 "广西壮族自治区" "防城港市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《防城港市防城江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde363bb00ee4
原文
第五条　市、区人民政府有关部门在防城江流域水环境保护中履行下列职责：
（一）生态环境主管部门对水环境保护实施统一监督管理，负责监督指导农业面源污染防治工作；
（二）水行政主管部门负责水资源保护和岸线管理、保护和综合利用等有关工作；
（三）农业农村主管部门负责畜禽养殖、水产养殖、种植等污染防治工作；
（四）林业主管部门负责水源林营造、湿地保护、灌木植被和防护林的保护以及森林安全等监督管理工作；
（五）城镇排水主管部门负责城镇污水处理设施规划建设及其运营监督管理等有关工作；
（六）住房城乡建设主管部门负责乡村污水及垃圾处理设施规划建设及其运营监督管理等有关工作。
发展改革、工业和信息化、公安、财政、自然资源、交通运输、文化和旅游、卫生健康、应急、市场监督管理、海事等主管部门在各自职责范围内，做好水环境保护工作。
分项义务 · 「市、区人民政府有关部门在防城江流域水环境保护中履行下列职责：」
-/
def check_dd01acd33b9b_5 := review .obligation 6
theorem rule_dd01acd33b9b_5 (xs : List Item) :
    check_dd01acd33b9b_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_dd01acd33b9b_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_dd01acd33b9b_5 (List.replicate 6 .yes) = .clear := by decide
example : check_dd01acd33b9b_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_dd01acd33b9b_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《防城港市防城江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde363bb00ee4
原文
第二十二条　在重点保护区，除第二十条、第二十一条规定的禁止行为以外，还禁止下列行为：
（一）设置排污口；
（二）新建、改建、扩建与水环境保护无关的项目或者设施，农村居民自建房屋除外；
（三）法律法规规定的其他可能污染水环境的行为。
分项禁止 · 「在重点保护区，除第二十条、第二十一条规定的禁止行为以外，还禁止下列行为：」
-/
def check_dd01acd33b9b_22 := review .prohibition 3
theorem rule_dd01acd33b9b_22 (xs : List Item) :
    check_dd01acd33b9b_22 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_dd01acd33b9b_22 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_dd01acd33b9b_22 (List.replicate 3 .no) = .clear := by decide
example : check_dd01acd33b9b_22 (List.replicate 3 .unknown) = .pending := by decide
example : check_dd01acd33b9b_22 (List.replicate 2 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
