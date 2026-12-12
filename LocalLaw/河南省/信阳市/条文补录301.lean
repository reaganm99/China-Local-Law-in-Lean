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

/- 《信阳市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e78233e6d6e
原文
第二条　本市行政区域内传统村落的认定、规划、保护和利用，适用本条例。
本条例所称传统村落是指形成较早，拥有物质形态和非物质形态文化遗产，具有较高的历史、文化、科学、艺术、社会、经济价值，经国家级、省级传统村落评审部门或者市人民政府认定，列入国家级、省级、市级传统村落名录的村落。
本条例未作规定的，适用有关法律、法规的规定。
地域和事项 · 「本市行政区域内传统村落的认定、规划、保护和利用，适用本条例。」
-/
def domain_ef7065c37e97_2 : Domain := ⟨"河南省", "信阳市", "传统村落的认定、规划、保护和利用", false⟩
def check_ef7065c37e97_2 := route domain_ef7065c37e97_2
theorem rule_ef7065c37e97_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ef7065c37e97_2 p c fact other = .included ↔ territory domain_ef7065c37e97_2 p c ∧
    fact domain_ef7065c37e97_2.subject = .yes ∧ (domain_ef7065c37e97_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ef7065c37e97_2 p c fact other
example : check_ef7065c37e97_2 "河南省" "信阳市" (fun _ => .yes) .no = .included := by decide
example : check_ef7065c37e97_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ef7065c37e97_2 "河南省" "信阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《信阳市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e78233e6d6e
原文
第六条　传统村落所在地乡（镇）人民政府履行下列职责：
（一）参与编制和实施传统村落保护发展规划；
（二）完善传统村落基础设施、公共服务设施，合理利用传统村落资源，改善人居环境；
（三）挖掘传统民风民俗，鼓励村民按照传统习惯开展乡村文化活动，并保护与之相关的空间场所、物质载体；
（四）落实消防安全责任；
（五）指导、督促村民委员会做好传统村落保护工作。
分项义务 · 「传统村落所在地乡（镇）人民政府履行下列职责：」
-/
def check_ef7065c37e97_6 := review .obligation 5
theorem rule_ef7065c37e97_6 (xs : List Item) :
    check_ef7065c37e97_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ef7065c37e97_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ef7065c37e97_6 (List.replicate 5 .yes) = .clear := by decide
example : check_ef7065c37e97_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_ef7065c37e97_6 (List.replicate 4 .no) = .wrongCount := by decide

/- 《信阳市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e78233e6d6e
原文
第七条　传统村落所在地村民委员会履行下列职责：
（一）宣传传统村落保护的相关法律、法规，参与制定传统村落保护发展规划；
（二）指导、督促村民按照传统村落保护要求，合理使用传统建筑；
（三）对有损毁危险的传统建筑进行登记，并及时向乡（镇）人民政府报告；
（四）收集、保护已经坍塌、散落的传统建筑的构件，并及时向乡（镇）人民政府报告；
（五）对违反传统村落保护规定的行为进行劝阻，并及时向乡（镇）人民政府报告。
分项义务 · 「传统村落所在地村民委员会履行下列职责：」
-/
def check_ef7065c37e97_7 := review .obligation 5
theorem rule_ef7065c37e97_7 (xs : List Item) :
    check_ef7065c37e97_7 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ef7065c37e97_7 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ef7065c37e97_7 (List.replicate 5 .yes) = .clear := by decide
example : check_ef7065c37e97_7 (List.replicate 5 .unknown) = .pending := by decide
example : check_ef7065c37e97_7 (List.replicate 4 .no) = .wrongCount := by decide

/- 《信阳市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e78233e6d6e
原文
第十四条　传统村落保护发展规划应当包括下列内容：
（一）保护原则、保护内容和保护范围；
（二）核心保护区、建设控制地带、风貌协调区的划定与保护控制要求；
（三）保护措施、开发强度和建设控制要求；
（四）传统格局和历史风貌保护要求；
（五）非物质文化遗产、乡土文化保护与传承措施；
（六）保护发展定位与发展规划；
（七）人居环境改善措施；
（八）保护发展规划实施方案。
分项义务 · 「传统村落保护发展规划应当包括下列内容：」
-/
def check_ef7065c37e97_14 := review .obligation 8
theorem rule_ef7065c37e97_14 (xs : List Item) :
    check_ef7065c37e97_14 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_ef7065c37e97_14 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_ef7065c37e97_14 (List.replicate 8 .yes) = .clear := by decide
example : check_ef7065c37e97_14 (List.replicate 8 .unknown) = .pending := by decide
example : check_ef7065c37e97_14 (List.replicate 7 .no) = .wrongCount := by decide

/- 《信阳市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e78233e6d6e
原文
第二十三条　建设控制地带的保护应当遵守下列规定：
（一）进行工程建设的，工程设计方案应当报住房城乡建设、城乡规划部门批准；对与核心保护区风貌不协调的现有建筑，可以进行改造；
（二）各种建筑的翻建、改建、修缮、扩建和整体装饰应当符合保护发展规划的要求，保证建筑形式、体量、风格、色彩以及构造装饰与传统村落整体风格协调一致。
分项义务 · 「建设控制地带的保护应当遵守下列规定：」
-/
def check_ef7065c37e97_23 := review .obligation 2
theorem rule_ef7065c37e97_23 (xs : List Item) :
    check_ef7065c37e97_23 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_ef7065c37e97_23 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_ef7065c37e97_23 (List.replicate 2 .yes) = .clear := by decide
example : check_ef7065c37e97_23 (List.replicate 2 .unknown) = .pending := by decide
example : check_ef7065c37e97_23 (List.replicate 1 .no) = .wrongCount := by decide

/- 《信阳市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e78233e6d6e
原文
第二十四条　风貌协调区的保护应当遵守下列规定：
（一）新建、翻建、改建、扩建房屋的，应当符合传统村落保护发展规划的总体要求；
（二）新建、翻建、改建、扩建的建筑物、构筑物的外观和高度应当按照不影响整个传统村落景观背景的要求进行控制，保证传统村落核心保护区轮廓线和视线走廊不受影响；
（三）做好自然环境控制，为核心保护区和建设控制地带提供良好的保护屏障和景观背景。
分项义务 · 「风貌协调区的保护应当遵守下列规定：」
-/
def check_ef7065c37e97_24 := review .obligation 3
theorem rule_ef7065c37e97_24 (xs : List Item) :
    check_ef7065c37e97_24 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_ef7065c37e97_24 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_ef7065c37e97_24 (List.replicate 3 .yes) = .clear := by decide
example : check_ef7065c37e97_24 (List.replicate 3 .unknown) = .pending := by decide
example : check_ef7065c37e97_24 (List.replicate 2 .no) = .wrongCount := by decide

/- 《信阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f35f15fd08f8
原文
第二条　本条例适用于本市行政区域内住宅小区物业管理及其监督管理活动。
本条例所称住宅小区，是指按照城乡规划，建设达到一定规模，基础设施配套比较齐全，已建成并投入使用的相对封闭、独立的住宅群体或者住宅区域。
实施物业管理的其他住宅区域参照本条例执行。
本条例未作规定的，适用有关法律、法规的规定。
地域和事项 · 「本条例适用于本市行政区域内住宅小区物业管理及其监督管理活动。」
-/
def domain_f56bef3f9b7c_2 : Domain := ⟨"河南省", "信阳市", "住宅小区物业管理及其监督管理活动", false⟩
def check_f56bef3f9b7c_2 := route domain_f56bef3f9b7c_2
theorem rule_f56bef3f9b7c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f56bef3f9b7c_2 p c fact other = .included ↔ territory domain_f56bef3f9b7c_2 p c ∧
    fact domain_f56bef3f9b7c_2.subject = .yes ∧ (domain_f56bef3f9b7c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f56bef3f9b7c_2 p c fact other
example : check_f56bef3f9b7c_2 "河南省" "信阳市" (fun _ => .yes) .no = .included := by decide
example : check_f56bef3f9b7c_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f56bef3f9b7c_2 "河南省" "信阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《信阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f35f15fd08f8
原文
第十四条　业主委员会成员不得有下列行为：
（一）擅自使用业主大会或者业主委员会印章；
（二）未经业主大会决定，擅自签订、修改或者解除物业服务合同；
（三）转移、隐匿、篡改、毁弃物业管理活动中的有关文件资料；
（四）骗取、挪用、侵占建筑物及其附属设施的维修资金或者公共收益等业主共有财产；
（五）利用职务之便接受减免物业费、停车费，以及索取、非法收受建设单位、物业服务人、有利害关系业主提供的利益、报酬等影响履行职责的行为；
（六）泄露业主的个人信息或者将其用于与物业管理无关的活动；
（七）侵害业主合法权益的其他行为。
业主委员会成员有前款行为之一的，街道办事处、乡镇人民政府应当责令业主委员会暂停其履行职责。是否罢免其职务，由业主委员会按照有关规定提请业主大会决定。涉嫌违法的，由相关部门依法查处。
分项禁止 · 「业主委员会成员不得有下列行为：」
-/
def check_f56bef3f9b7c_14 := review .prohibition 7
theorem rule_f56bef3f9b7c_14 (xs : List Item) :
    check_f56bef3f9b7c_14 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_f56bef3f9b7c_14 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_f56bef3f9b7c_14 (List.replicate 7 .no) = .clear := by decide
example : check_f56bef3f9b7c_14 (List.replicate 7 .unknown) = .pending := by decide
example : check_f56bef3f9b7c_14 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《信阳市信阳毛尖茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb1b798e4534c
原文
第十七条　任何单位或者个人不得从事下列行为：
（一）伪造、擅自制造信阳毛尖防伪溯源专用标识；
（二）销售伪造、擅自制造的信阳毛尖防伪溯源专用标识；
（三）为伪造、擅自制造信阳毛尖防伪溯源专用标识提供便利条件或者其他帮助。
分项禁止 · 「任何单位或者个人不得从事下列行为：」
-/
def check_c7aa218003b2_17 := review .prohibition 3
theorem rule_c7aa218003b2_17 (xs : List Item) :
    check_c7aa218003b2_17 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_c7aa218003b2_17 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_c7aa218003b2_17 (List.replicate 3 .no) = .clear := by decide
example : check_c7aa218003b2_17 (List.replicate 3 .unknown) = .pending := by decide
example : check_c7aa218003b2_17 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《信阳市城乡人居环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e774cac793e
原文
第二条　本市行政区域内的城乡人居环境综合治理活动，适用本条例。
本条例所称城乡人居环境综合治理，是指对城镇和乡村的容貌秩序、环境卫生、设施建设、公共服务和绿化生态等进行管理和监督的活动。
本条例未作规定，有关法律、法规已有规定的，适用有关规定。
地域和事项 · 「本市行政区域内的城乡人居环境综合治理活动，适用本条例。」
-/
def domain_37343e54f7f2_2 : Domain := ⟨"河南省", "信阳市", "的城乡人居环境综合治理活动", false⟩
def check_37343e54f7f2_2 := route domain_37343e54f7f2_2
theorem rule_37343e54f7f2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_37343e54f7f2_2 p c fact other = .included ↔ territory domain_37343e54f7f2_2 p c ∧
    fact domain_37343e54f7f2_2.subject = .yes ∧ (domain_37343e54f7f2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_37343e54f7f2_2 p c fact other
example : check_37343e54f7f2_2 "河南省" "信阳市" (fun _ => .yes) .no = .included := by decide
example : check_37343e54f7f2_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_37343e54f7f2_2 "河南省" "信阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《信阳市城乡人居环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e774cac793e
原文
第十二条　城乡人居环境综合治理责任区的责任人应当履行下列职责：
（一）建立健全责任区综合治理制度；
（二）指定专门机构或者人员负责责任区综合治理具体工作；
（三）配备、完善和维护相关设施；
（四）保证责任区容貌秩序、环境卫生等达到规定标准；
（五）完成城乡人居环境综合治理的其他工作。
分项义务 · 「城乡人居环境综合治理责任区的责任人应当履行下列职责：」
-/
def check_37343e54f7f2_12 := review .obligation 5
theorem rule_37343e54f7f2_12 (xs : List Item) :
    check_37343e54f7f2_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_37343e54f7f2_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_37343e54f7f2_12 (List.replicate 5 .yes) = .clear := by decide
example : check_37343e54f7f2_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_37343e54f7f2_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《信阳市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
原文
第二条　本市行政区域内城乡社区建设、服务、治理等活动，适用本条例。
本条例所称城乡社区治理，是指在中国共产党的领导下，以政府为主导，以城乡社区居民委员会、村民委员会为基础，社会力量协同，群众广泛参与，自治、法治、德治相结合，共建共治共享的社会治理活动。
本条例未作规定的，适用有关法律、法规的规定。
地域和事项 · 「本市行政区域内城乡社区建设、服务、治理等活动，适用本条例。」
-/
def domain_dc728825f41d_2 : Domain := ⟨"河南省", "信阳市", "城乡社区建设、服务、治理等活动", false⟩
def check_dc728825f41d_2 := route domain_dc728825f41d_2
theorem rule_dc728825f41d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dc728825f41d_2 p c fact other = .included ↔ territory domain_dc728825f41d_2 p c ∧
    fact domain_dc728825f41d_2.subject = .yes ∧ (domain_dc728825f41d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dc728825f41d_2 p c fact other
example : check_dc728825f41d_2 "河南省" "信阳市" (fun _ => .yes) .no = .included := by decide
example : check_dc728825f41d_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dc728825f41d_2 "河南省" "信阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《信阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838353ab32599f
原文
第二十六条　排水设施运行维护单位应当履行下列职责：
（一）建立巡查、检修等制度，按照国家有关规定对排水设施进行全面检查、维护、清疏，发现堵塞、污水外溢或者设施损坏、丢失等排水设施异常情况的，及时采取警示、围蔽、疏通、维修、导流等处理措施；
（二）制定内涝等突发事件应急预案，成立应急救援队伍，配备救援器材设备，定期组织演练和培训；
（三）在突发事件发生时启动应急预案，采取防护措施，组织抢修，并及时向排水主管部门和有关部门报告；
（四）依法应当履行的其他职责。
分项义务 · 「排水设施运行维护单位应当履行下列职责：」
-/
def check_667813961dc9_26 := review .obligation 4
theorem rule_667813961dc9_26 (xs : List Item) :
    check_667813961dc9_26 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_667813961dc9_26 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_667813961dc9_26 (List.replicate 4 .yes) = .clear := by decide
example : check_667813961dc9_26 (List.replicate 4 .unknown) = .pending := by decide
example : check_667813961dc9_26 (List.replicate 3 .no) = .wrongCount := by decide

/- 《信阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba0f8ab30e9
原文
第二十四条　城市绿化的管理责任人应当履行下列职责：
（一）建立健全养护管理制度；
（二）按照国家相关标准和技术规范实施浇灌、施肥、修剪、病虫害防治、绿化设施日常维护，并做好绿化废弃物处置；
（三）树木花草死亡的，及时补植补种；
（四）发现树木妨碍交通、电力、通信等相关设施，危害建筑物或者人身安全的，及时采取措施消除安全隐患；
（五）在危险区域设置警示标识；
（六）其他法定或者约定职责。
分项义务 · 「城市绿化的管理责任人应当履行下列职责：」
-/
def check_413eaeab29a8_24 := review .obligation 6
theorem rule_413eaeab29a8_24 (xs : List Item) :
    check_413eaeab29a8_24 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_413eaeab29a8_24 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_413eaeab29a8_24 (List.replicate 6 .yes) = .clear := by decide
example : check_413eaeab29a8_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_413eaeab29a8_24 (List.replicate 5 .no) = .wrongCount := by decide

/- 《信阳市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38c63f62635
原文
第二条　在本市行政区域内从事河道采砂及其管理活动，适用本条例。
本条例所称河道采砂，是指在河道管理范围内开采砂石、取土等活动。
本条例所称河道包括水库、行洪区等。
地域和事项 · 「在本市行政区域内从事河道采砂及其管理活动，适用本条例。」
-/
def domain_2438e3e147ed_2 : Domain := ⟨"河南省", "信阳市", "从事河道采砂及其管理活动", false⟩
def check_2438e3e147ed_2 := route domain_2438e3e147ed_2
theorem rule_2438e3e147ed_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2438e3e147ed_2 p c fact other = .included ↔ territory domain_2438e3e147ed_2 p c ∧
    fact domain_2438e3e147ed_2.subject = .yes ∧ (domain_2438e3e147ed_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2438e3e147ed_2 p c fact other
example : check_2438e3e147ed_2 "河南省" "信阳市" (fun _ => .yes) .no = .included := by decide
example : check_2438e3e147ed_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2438e3e147ed_2 "河南省" "信阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《信阳市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38c63f62635
原文
第十一条　河道采砂规划应当包括下列内容：
（一）砂石砂质、分布、储量，可利用砂石总量与补给分析；
（二）禁采区和可采区；
（三）禁采期和可采期；
（四）年度采砂控制总量、开采范围、开采深度和开采高程；
（五）采砂作业方式、采砂机具数量控制；
（六）储砂场的控制数量及布局；
（七）弃料堆放地点、处理方式和现场清理要求；
（八）采砂影响分析；
（九）规划实施与管理；
（十）应当列入规划的其他内容。
分项义务 · 「河道采砂规划应当包括下列内容：」
-/
def check_2438e3e147ed_11 := review .obligation 10
theorem rule_2438e3e147ed_11 (xs : List Item) :
    check_2438e3e147ed_11 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_2438e3e147ed_11 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_2438e3e147ed_11 (List.replicate 10 .yes) = .clear := by decide
example : check_2438e3e147ed_11 (List.replicate 10 .unknown) = .pending := by decide
example : check_2438e3e147ed_11 (List.replicate 9 .no) = .wrongCount := by decide

/- 《信阳市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38c63f62635
原文
第十五条　市、县（区）人民政府水行政主管部门应当根据河道采砂规划，制定本行政区域内可采区的年度采砂实施方案，报上一级人民政府水行政主管部门备案后予以公布。
市管水库管理单位应当根据水库采砂规划，制定采砂实施方案，报市人民政府水行政主管部门备案后予以公布。
采砂实施方案应当包括下列内容：
（一）可采区基本情况，许可方式、期限；
（二）可采区采砂控制量、开采范围和开采高程；
（三）采砂作业方式、船舶（机具）数量及采砂设备种类、功率；
（四）储砂场控制数量、布局；
（五）河道清理、修复方案；
（六）采砂区现场监管方案；
（七）其他需要明确的事项。
分项义务 · 「采砂实施方案应当包括下列内容：」
-/
def check_2438e3e147ed_15 := review .obligation 7
theorem rule_2438e3e147ed_15 (xs : List Item) :
    check_2438e3e147ed_15 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_2438e3e147ed_15 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_2438e3e147ed_15 (List.replicate 7 .yes) = .clear := by decide
example : check_2438e3e147ed_15 (List.replicate 7 .unknown) = .pending := by decide
example : check_2438e3e147ed_15 (List.replicate 6 .no) = .wrongCount := by decide

/- 《信阳市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35433017bf6ddf9c304b9
原文
第十八条　在已列入保护名录，但是尚未登记公布为文物的不可移动红色资源保护范围内，禁止下列行为：
（一）刻划、涂污、损坏不可移动红色资源及其保护标志；
（二）损坏不可移动红色资源保护设施；
（三）其他危害红色资源的行为。
分项禁止 · 「在已列入保护名录，但是尚未登记公布为文物的不可移动红色资源保护范围内，禁止下列行为：」
-/
def check_9d14e8868137_18 := review .prohibition 3
theorem rule_9d14e8868137_18 (xs : List Item) :
    check_9d14e8868137_18 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_9d14e8868137_18 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_9d14e8868137_18 (List.replicate 3 .no) = .clear := by decide
example : check_9d14e8868137_18 (List.replicate 3 .unknown) = .pending := by decide
example : check_9d14e8868137_18 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《信阳市鲇鱼山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e767e1756a9
原文
第二十条　水库管理机构应当履行下列职责：
（一）配合生态环境、水行政主管部门在水库合理布设水质监测点；
（二）负责库区、管理范围内供水工程设施的保护和管理；
（三）依法制止管理范围内损害水源、损毁供水工程设施的行为；
（四）建立巡查机制，对保护区及其相关设施进行日常巡查；
（五）对保护区内违反本条例规定的禁止性行为进行劝阻、制止，并及时向有关部门报告，提供必要的证据资料；
（六）做好饮用水水源保护法律、法规的宣传教育；
（七）其他应当履行的职责。
分项义务 · 「水库管理机构应当履行下列职责：」
-/
def check_d080b10cadfd_20 := review .obligation 7
theorem rule_d080b10cadfd_20 (xs : List Item) :
    check_d080b10cadfd_20 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_d080b10cadfd_20 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_d080b10cadfd_20 (List.replicate 7 .yes) = .clear := by decide
example : check_d080b10cadfd_20 (List.replicate 7 .unknown) = .pending := by decide
example : check_d080b10cadfd_20 (List.replicate 6 .no) = .wrongCount := by decide

end LocalLaw.Supplement
