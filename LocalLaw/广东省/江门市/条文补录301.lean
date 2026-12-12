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

/- 《江门市侨乡广府菜传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f9005ab601eb
原文
第二条　本条例适用于本市行政区域内开展侨乡广府菜制作技艺和文化传承、人才培养、交流合作、产业促进等活动。
地域和事项 · 「本条例适用于本市行政区域内开展侨乡广府菜制作技艺和文化传承、人才培养、交流合作、产业促进等活动。」
-/
def domain_a0ddec8975c2_2 : Domain := ⟨"广东省", "江门市", "开展侨乡广府菜制作技艺和文化传承、人才培养、交流合作、产业促进等活动", false⟩
def check_a0ddec8975c2_2 := route domain_a0ddec8975c2_2
theorem rule_a0ddec8975c2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a0ddec8975c2_2 p c fact other = .included ↔ territory domain_a0ddec8975c2_2 p c ∧
    fact domain_a0ddec8975c2_2.subject = .yes ∧ (domain_a0ddec8975c2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a0ddec8975c2_2 p c fact other
example : check_a0ddec8975c2_2 "广东省" "江门市" (fun _ => .yes) .no = .included := by decide
example : check_a0ddec8975c2_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a0ddec8975c2_2 "广东省" "江门市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江门市出租屋治安和消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2e29d0e15c5
原文
第十五条　出租人应当遵守下列规定：
（一）查验承租人以及其他实际居住人的身份证件信息，不得向未提供合法有效身份证件的自然人、未提供营业执照或者其他有效证明的单位出租房屋；
（二）按照规定如实登记、报送承租人以及其他实际居住人信息；
（三）发现有未成年人入住出租屋时，应当询问并记录未成年人的父母或者其他监护人的联系方式、共同入住人员的身份关系等有关情况；
（四）定期检查出租屋，督促承租人以及其他实际居住人遵守出租屋安全管理规定，发现承租人以及其他实际居住人涉嫌违反治安和消防安全管理等规定的，应当立即向公安、消防救援等有关部门报告，并配合查处；
（五）按照消防安全技术标准，设置出租屋的公用疏散通道和安全出口、逃生窗口、消防安全标志，配置消防设施、器材等，定期组织检查、维修，及时消除消防安全隐患，确保完好有效；
（六）未经建设工程规划许可，不得擅自改变出租屋使用功能，不得进行开（堵）外墙门窗、封闭阳台、搭建阁楼或者在建筑物楼顶搭建建筑物、构筑物等行为；
（七）确保出租屋的建筑构件、建筑材料和室内装修、装饰材料的防火性能必须符合国家标准，没有国家标准的，必须符合行业标准；出租屋内电器产品、燃气用具的安装、使用及其线路、管路的设计、敷设、维护保养、检测符合消防技术标准和管理规定；
（八）配合相关单位对出租屋内燃气设施进行检查和对用气、用电安全进行宣传；
（九）法律、法规规定的其他义务。
分项义务 · 「出租人应当遵守下列规定：」
-/
def check_acdd724711be_15 := review .obligation 9
theorem rule_acdd724711be_15 (xs : List Item) :
    check_acdd724711be_15 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_acdd724711be_15 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_acdd724711be_15 (List.replicate 9 .yes) = .clear := by decide
example : check_acdd724711be_15 (List.replicate 9 .unknown) = .pending := by decide
example : check_acdd724711be_15 (List.replicate 8 .no) = .wrongCount := by decide

/- 《江门市华侨华人文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6f6877e3978
原文
第二条　本条例适用于本市行政区域内促进华侨华人文化资源保护与利用、文化交流合作平台建设以及服务保障等相关活动。
地域和事项 · 「本条例适用于本市行政区域内促进华侨华人文化资源保护与利用、文化交流合作平台建设以及服务保障等相关活动。」
-/
def domain_145441482432_2 : Domain := ⟨"广东省", "江门市", "促进华侨华人文化资源保护与利用、文化交流合作平台建设以及服务保障等相关活动", false⟩
def check_145441482432_2 := route domain_145441482432_2
theorem rule_145441482432_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_145441482432_2 p c fact other = .included ↔ territory domain_145441482432_2 p c ∧
    fact domain_145441482432_2.subject = .yes ∧ (domain_145441482432_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_145441482432_2 p c fact other
example : check_145441482432_2 "广东省" "江门市" (fun _ => .yes) .no = .included := by decide
example : check_145441482432_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_145441482432_2 "广东省" "江门市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江门市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176218a33e844c7
原文
第二条　本条例适用于本市行政区域内历史文化街区和历史建筑的保护和管理活动。
地域和事项 · 「本条例适用于本市行政区域内历史文化街区和历史建筑的保护和管理活动。」
-/
def domain_0e2108622560_2 : Domain := ⟨"广东省", "江门市", "历史文化街区和历史建筑的保护和管理活动", false⟩
def check_0e2108622560_2 := route domain_0e2108622560_2
theorem rule_0e2108622560_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0e2108622560_2 p c fact other = .included ↔ territory domain_0e2108622560_2 p c ∧
    fact domain_0e2108622560_2.subject = .yes ∧ (domain_0e2108622560_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0e2108622560_2 p c fact other
example : check_0e2108622560_2 "广东省" "江门市" (fun _ => .yes) .no = .included := by decide
example : check_0e2108622560_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0e2108622560_2 "广东省" "江门市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江门市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176218a33e844c7
原文
第十三条　在历史文化街区核定公布之日起一年内，市、县（市）人民政府城乡规划主管部门应当组织同级住房城乡建设、文物主管部门编制完成历史文化街区保护规划。
保护规划应当包括下列内容：
（一）传统格局和历史文化风貌特色及其保护准则；
（二）核心保护范围和建设控制地带范围；
（三）用地规划以及建筑空间环境、景观保护要求；
（四）建筑物、构筑物维护和修缮要求；
（五）基础设施和公共服务设施配置标准；
（六）户外广告设施和招牌设置要求；
（七）合理利用要求；
（八）规划管理及实施的其他要求和措施。
保护规划由组织编制机关按照有关规定报同级人民政府批准后向社会公布。保护规划报送审批前，保护规划的组织编制机关应当广泛征求有关部门、专家和公众的意见；必要时，可以举行听证。保护规划报送审批文件中应当附具意见采纳情况及理由；经听证的，还应当附具听证笔录。
分项义务 · 「保护规划应当包括下列内容：」
-/
def check_0e2108622560_13 := review .obligation 8
theorem rule_0e2108622560_13 (xs : List Item) :
    check_0e2108622560_13 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_0e2108622560_13 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_0e2108622560_13 (List.replicate 8 .yes) = .clear := by decide
example : check_0e2108622560_13 (List.replicate 8 .unknown) = .pending := by decide
example : check_0e2108622560_13 (List.replicate 7 .no) = .wrongCount := by decide

/- 《江门市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb704c1290358
原文
第四十二条　化粪池、储粪池的所有人或者其委托的管理人应当遵守下列规定：
（一）对粪便经消化后分离出的污水，在达到排入城镇下水道水质标准后，排入城镇排水设施；
（二）定期清捞粪渣，转运至粪便处理厂或集中式处理设施；
（三）按照有关技术规范定期维护、疏通、清掏粪池。
所有人或者其委托的管理人发现粪池堵塞、粪便外溢时，应当及时疏通、清理。不能自行疏通、清理的，应当报告属地县级市容和环境卫生行政主管部门，由其组织处理。
分项义务 · 「化粪池、储粪池的所有人或者其委托的管理人应当遵守下列规定：」
-/
def check_d5a316941c3b_42 := review .obligation 3
theorem rule_d5a316941c3b_42 (xs : List Item) :
    check_d5a316941c3b_42 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_d5a316941c3b_42 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_d5a316941c3b_42 (List.replicate 3 .yes) = .clear := by decide
example : check_d5a316941c3b_42 (List.replicate 3 .unknown) = .pending := by decide
example : check_d5a316941c3b_42 (List.replicate 2 .no) = .wrongCount := by decide

/- 《江门市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c76acbb34dd
原文
第十七条　任何单位和个人不得实施下列行为：
（一）擅自在建筑外立面搭建建（构）筑物；
（二）擅自在建筑外立面开门开窗，改设橱窗；
（三）擅自拆除阳台栏杆、栏板等安全防护设施；
（四）擅自改变建筑外立面造型、色彩；
（五）改造建筑外立面妨碍逃生或者消防救援；
（六）在城市快速路、穿城公路、城市主次干道等城市主要道路，轨道交通线路两侧和重点区域建筑外立面堆放、架设、吊挂影响市容市貌的物品；
（七）擅自在建筑外立面涂写、刻画或者张挂、张贴宣传品；
（八）其他擅自改变建筑外立面的行为。
任何单位和个人有权对影响建筑外立面安全、整洁的行为进行投诉和举报。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_46c3ea00d35f_17 := review .prohibition 8
theorem rule_46c3ea00d35f_17 (xs : List Item) :
    check_46c3ea00d35f_17 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_46c3ea00d35f_17 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_46c3ea00d35f_17 (List.replicate 8 .no) = .clear := by decide
example : check_46c3ea00d35f_17 (List.replicate 8 .unknown) = .pending := by decide
example : check_46c3ea00d35f_17 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《江门市居家社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908385010263a
原文
第二条　本条例适用于本市行政区域内居家社区养老服务及其保障、监督管理工作。
本条例所称居家社区养老服务，是指以家庭为基础、社区为依托，将居家养老和社区养老相结合，向居家老年人提供的多样化、个性化养老服务。
地域和事项 · 「本条例适用于本市行政区域内居家社区养老服务及其保障、监督管理工作。」
-/
def domain_84d14424f208_2 : Domain := ⟨"广东省", "江门市", "居家社区养老服务及其保障、监督管理工作", false⟩
def check_84d14424f208_2 := route domain_84d14424f208_2
theorem rule_84d14424f208_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_84d14424f208_2 p c fact other = .included ↔ territory domain_84d14424f208_2 p c ∧
    fact domain_84d14424f208_2.subject = .yes ∧ (domain_84d14424f208_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_84d14424f208_2 p c fact other
example : check_84d14424f208_2 "广东省" "江门市" (fun _ => .yes) .no = .included := by decide
example : check_84d14424f208_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_84d14424f208_2 "广东省" "江门市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江门市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f218214a1308
原文
第十二条　有下列情形之一的，不得设置户外广告设施：
（一）利用或者遮挡市政公用设施、交通安全设施、消防安全设施、无障碍设施，妨害其正常使用的；
（二）利用涵洞、立交桥、跨线桥、跨道路铁路桥、人行天桥和车行隧道的；
（三）利用危房、违法建筑物与构筑物或者破坏建筑物、构筑物结构安全的；
（四）在河道、防洪堤的安全防护范围的；
（五）在各类地下管线、架空线和其他管线工程保护范围的；
（六）利用行道树、绿化隔离带、绿篱或者损毁绿化，影响绿化景观的；
（七）在经批准的设计方案中未规划广告位的居民住宅楼和商住楼楼顶、外立面；
（八）在国家机关、人民团体、学校、医院、文物保护单位、风景名胜区等的建筑控制地带；
（九）在市政道路红线范围内设置的，但利用公共汽车候车亭、路牌灯箱等设置的附属式户外广告除外；
（十）其他需要禁止设置户外广告设施的情形。
列举情形之一 · 「有下列情形之一的，不得设置户外广告设施：」
-/
def check_4b2525276af1_12 := review .alternative 10
theorem rule_4b2525276af1_12 (xs : List Item) :
    check_4b2525276af1_12 xs = .matched ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 10 xs
example : check_4b2525276af1_12 (.yes :: List.replicate 9 .unknown) = .matched := by decide
example : check_4b2525276af1_12 (List.replicate 10 .no) = .clear := by decide
example : check_4b2525276af1_12 (List.replicate 10 .unknown) = .pending := by decide
example : check_4b2525276af1_12 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《江门市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949358472bb5
原文
第二条　本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。」
-/
def domain_03891d383d89_2 : Domain := ⟨"广东省", "江门市", "扬尘污染防治及其监督管理活动", false⟩
def check_03891d383d89_2 := route domain_03891d383d89_2
theorem rule_03891d383d89_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_03891d383d89_2 p c fact other = .included ↔ territory domain_03891d383d89_2 p c ∧
    fact domain_03891d383d89_2.subject = .yes ∧ (domain_03891d383d89_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_03891d383d89_2 p c fact other
example : check_03891d383d89_2 "广东省" "江门市" (fun _ => .yes) .no = .included := by decide
example : check_03891d383d89_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_03891d383d89_2 "广东省" "江门市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fcfb4353ae7
原文
第二条　本条例适用于本市行政区域内的文明行为促进和保障工作。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进和保障工作。」
-/
def domain_a3288ac936e8_2 : Domain := ⟨"广东省", "江门市", "的文明行为促进和保障工作", false⟩
def check_a3288ac936e8_2 := route domain_a3288ac936e8_2
theorem rule_a3288ac936e8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a3288ac936e8_2 p c fact other = .included ↔ territory domain_a3288ac936e8_2 p c ∧
    fact domain_a3288ac936e8_2.subject = .yes ∧ (domain_a3288ac936e8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a3288ac936e8_2 p c fact other
example : check_a3288ac936e8_2 "广东省" "江门市" (fun _ => .yes) .no = .included := by decide
example : check_a3288ac936e8_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a3288ac936e8_2 "广东省" "江门市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江门市新会陈皮保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4dd99a81d8e
原文
第二条　本条例适用于本市行政区域内新会陈皮的保护以及新会陈皮文化的传承和发展等活动。
本条例所称新会陈皮，是指在国家公告的地理标志产品产地范围内，以新会柑皮为原料，采用特殊的干燥、贮存工艺陈化而成，具有独特风味和品质的柑皮。
本条例所称新会柑，是指在国家公告的地理标志产品产地范围内，采用茶枝柑大种油身、细种油身等品系栽培而成的茶枝柑果实。
地域和事项 · 「本条例适用于本市行政区域内新会陈皮的保护以及新会陈皮文化的传承和发展等活动。」
-/
def domain_ff05701a1763_2 : Domain := ⟨"广东省", "江门市", "新会陈皮的保护以及新会陈皮文化的传承和发展等活动", false⟩
def check_ff05701a1763_2 := route domain_ff05701a1763_2
theorem rule_ff05701a1763_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ff05701a1763_2 p c fact other = .included ↔ territory domain_ff05701a1763_2 p c ∧
    fact domain_ff05701a1763_2.subject = .yes ∧ (domain_ff05701a1763_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ff05701a1763_2 p c fact other
example : check_ff05701a1763_2 "广东省" "江门市" (fun _ => .yes) .no = .included := by decide
example : check_ff05701a1763_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ff05701a1763_2 "广东省" "江门市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江门市新会陈皮保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4dd99a81d8e
原文
第二十条　任何单位和个人不得从事下列行为：
（一）擅自使用或者伪造新会柑、新会陈皮地理标志产品名称及专用标志；
（二）伪造、擅自制造新会陈皮证明商标标识或者销售伪造、擅自制造新会陈皮证明商标标识；
（三）其他侵犯新会柑、新会陈皮知识产权的行为。
分项禁止 · 「任何单位和个人不得从事下列行为：」
-/
def check_ff05701a1763_20 := review .prohibition 3
theorem rule_ff05701a1763_20 (xs : List Item) :
    check_ff05701a1763_20 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_ff05701a1763_20 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_ff05701a1763_20 (List.replicate 3 .no) = .clear := by decide
example : check_ff05701a1763_20 (List.replicate 3 .unknown) = .pending := by decide
example : check_ff05701a1763_20 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《江门市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201695b88d67d393b
原文
第二条　本条例适用于本市行政区域内海上丝绸之路史迹的规划、保护、利用和管理。
本条例所称海上丝绸之路史迹（以下简称"海丝史迹"）是指历史上反映本市与海上丝绸之路相关的，具有历史、艺术、科学价值的遗迹、遗址等。
地域和事项 · 「本条例适用于本市行政区域内海上丝绸之路史迹的规划、保护、利用和管理。」
-/
def domain_a943fb54a33d_2 : Domain := ⟨"广东省", "江门市", "海上丝绸之路史迹的规划、保护、利用和管理", false⟩
def check_a943fb54a33d_2 := route domain_a943fb54a33d_2
theorem rule_a943fb54a33d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a943fb54a33d_2 p c fact other = .included ↔ territory domain_a943fb54a33d_2 p c ∧
    fact domain_a943fb54a33d_2.subject = .yes ∧ (domain_a943fb54a33d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a943fb54a33d_2 p c fact other
example : check_a943fb54a33d_2 "广东省" "江门市" (fun _ => .yes) .no = .included := by decide
example : check_a943fb54a33d_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a943fb54a33d_2 "广东省" "江门市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江门市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201695b88d67d393b
原文
第十二条　海丝史迹保护规划应当包括下列内容：
（一）海丝史迹保护名录；
（二）保护原则、保护内容、保护要求；
（三）分类保护措施；
（四）保护规划实施方案。
列入世界文化遗产名录的海丝史迹应当划定遗产区和缓冲区；已核定公布为文物保护单位的海丝史迹依法划定保护范围和建设控制地带，并符合世界文化遗产遗产区和缓冲区的保护要求；尚未核定公布为文物保护单位的海丝史迹可以根据实际需要划定保护范围。
分项义务 · 「海丝史迹保护规划应当包括下列内容：」
-/
def check_a943fb54a33d_12 := review .obligation 4
theorem rule_a943fb54a33d_12 (xs : List Item) :
    check_a943fb54a33d_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_a943fb54a33d_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_a943fb54a33d_12 (List.replicate 4 .yes) = .clear := by decide
example : check_a943fb54a33d_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_a943fb54a33d_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《江门市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b62e18b699d
原文
第二条　本条例适用于本市行政区域内电动自行车的生产、销售、登记、通行、停放、充电以及其他相关管理活动。
本条例所称电动自行车根据强制性国家标准予以认定。
地域和事项 · 「本条例适用于本市行政区域内电动自行车的生产、销售、登记、通行、停放、充电以及其他相关管理活动。」
-/
def domain_0ad1a04685be_2 : Domain := ⟨"广东省", "江门市", "电动自行车的生产、销售、登记、通行、停放、充电以及其他相关管理活动", false⟩
def check_0ad1a04685be_2 := route domain_0ad1a04685be_2
theorem rule_0ad1a04685be_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0ad1a04685be_2 p c fact other = .included ↔ territory domain_0ad1a04685be_2 p c ∧
    fact domain_0ad1a04685be_2.subject = .yes ∧ (domain_0ad1a04685be_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0ad1a04685be_2 p c fact other
example : check_0ad1a04685be_2 "广东省" "江门市" (fun _ => .yes) .no = .included := by decide
example : check_0ad1a04685be_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0ad1a04685be_2 "广东省" "江门市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江门市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b62e18b699d
原文
第二十条　电动自行车应当在专用充电场所内充电。暂未建设专用充电场所的，充电时应当落实消防安全保障措施。
为电动自行车充电时，不得有下列行为：
（一）在建筑物的公共门厅、疏散通道、安全出口、楼梯间以及不符合消防安全条件的室内场所充电；
（二）私拉乱接电线、插座违规充电；
（三）使用老化、破损的蓄电池、充电器、插座充电；
（四）在没有防火分隔措施的出租屋和人员密集场所内充电；
（五）在未落实防火分隔等防范措施的地下车库、地下室和半地下室充电；
（六）法律法规禁止的其他行为。
禁止携带电动自行车或者电动自行车蓄电池进入电梯轿厢。
村民委员会、居民委员会、业主委员会、物业服务人发现管理区域内有本条第二款、第三款规定行为之一的，应当及时劝阻、制止；劝阻、制止无效的，应当及时报告镇人民政府、街道办事处或者消防救援机构、公安派出所并协助处理。
电动自行车消防安全具体管理办法，由市消防救援机构另行制定。
分项禁止 · 「为电动自行车充电时，不得有下列行为：」
-/
def check_0ad1a04685be_20 := review .prohibition 6
theorem rule_0ad1a04685be_20 (xs : List Item) :
    check_0ad1a04685be_20 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_0ad1a04685be_20 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_0ad1a04685be_20 (List.replicate 6 .no) = .clear := by decide
example : check_0ad1a04685be_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_0ad1a04685be_20 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《江门市谭江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdbf1172e30e3
原文
第二条　本条例适用于本市行政区域内潭江流域的干流、支流、水库、渠道等地表水体和地下水体的水质保护。
本条例所称潭江流域，北起鹤山市宅梧镇云益，南至开平市赤水镇三两银山，东至蓬江区北街水闸，西至恩平市那吉镇蛤坑尾。具体范围由市人民政府确定并向社会公布。
地域和事项 · 「本条例适用于本市行政区域内潭江流域的干流、支流、水库、渠道等地表水体和地下水体的水质保护。」
-/
def domain_ed93aaefa81e_2 : Domain := ⟨"广东省", "江门市", "潭江流域的干流、支流、水库、渠道等地表水体和地下水体的水质保护", false⟩
def check_ed93aaefa81e_2 := route domain_ed93aaefa81e_2
theorem rule_ed93aaefa81e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ed93aaefa81e_2 p c fact other = .included ↔ territory domain_ed93aaefa81e_2 p c ∧
    fact domain_ed93aaefa81e_2.subject = .yes ∧ (domain_ed93aaefa81e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ed93aaefa81e_2 p c fact other
example : check_ed93aaefa81e_2 "广东省" "江门市" (fun _ => .yes) .no = .included := by decide
example : check_ed93aaefa81e_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ed93aaefa81e_2 "广东省" "江门市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江门市门楼号牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533bb9feb7c80
原文
第二条　本市行政区域内建筑物门楼号的编制、使用和门楼牌的设置、管理，适用本条例。
地域和事项 · 「本市行政区域内建筑物门楼号的编制、使用和门楼牌的设置、管理，适用本条例。」
-/
def domain_27c11633c76a_2 : Domain := ⟨"广东省", "江门市", "建筑物门楼号的编制、使用和门楼牌的设置、管理", false⟩
def check_27c11633c76a_2 := route domain_27c11633c76a_2
theorem rule_27c11633c76a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_27c11633c76a_2 p c fact other = .included ↔ territory domain_27c11633c76a_2 p c ∧
    fact domain_27c11633c76a_2.subject = .yes ∧ (domain_27c11633c76a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_27c11633c76a_2 p c fact other
example : check_27c11633c76a_2 "广东省" "江门市" (fun _ => .yes) .no = .included := by decide
example : check_27c11633c76a_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_27c11633c76a_2 "广东省" "江门市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
