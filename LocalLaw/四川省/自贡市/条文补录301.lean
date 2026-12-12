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

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文
第十条　建设单位对施工现场质量、安全、文明施工、污染防治承担管理责任，并履行下列职责：
（一）依法申请领取施工许可证，未取得施工许可证不得开工建设，临时建设应当取得临时建设工程规划批准文件，未取得不得开工建设；
（二）成立施工现场质量、安全、文明施工、污染防治管理机构，制定相应管理制度和考核办法；
（三）明确总、分包单位的责任，并签订质量、安全、文明施工等相关协议；
（四）定期组织相关单位对施工现场进行检查，督促施工单位及时消除隐患；
（五）实施土石方工程前，应当取得城市建筑垃圾处置许可，监督、审验和落实土石方工程扬尘污染防治措施；
（六）实行项目代建的工程，建设单位与代建单位签署代建合同时应当明确代建单位承担的质量、安全、文明施工及污染防治责任。
分项义务 · 「建设单位对施工现场质量、安全、文明施工、污染防治承担管理责任，并履行下列职责：」
-/
def check_873902405857_10 := review .obligation 6
theorem rule_873902405857_10 (xs : List Item) :
    check_873902405857_10 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_873902405857_10 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_873902405857_10 (List.replicate 6 .yes) = .clear := by decide
example : check_873902405857_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_873902405857_10 (List.replicate 5 .no) = .wrongCount := by decide

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文
第十一条　施工单位对施工现场质量、安全、文明施工及污染防治承担直接责任，并履行下列职责：
（一）设置质量、安全、文明施工管理机构，配备专职管理人员；
（二）落实施工现场质量、安全、文明施工及污染防治的各项措施，推行施工现场标准化管理；
（三）按时足额支付从业人员工资，依法为从业人员办理工伤保险，鼓励购买意外伤害保险；
（四）施工现场实行从业人员实名制管理，进行信息采集、录入和考勤；
（五）按照规定对从业人员进行安全生产、文明施工、绿色施工教育培训。
分项义务 · 「施工单位对施工现场质量、安全、文明施工及污染防治承担直接责任，并履行下列职责：」
-/
def check_873902405857_11 := review .obligation 5
theorem rule_873902405857_11 (xs : List Item) :
    check_873902405857_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_873902405857_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_873902405857_11 (List.replicate 5 .yes) = .clear := by decide
example : check_873902405857_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_873902405857_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文
第十二条　工程监理单位应当依照相关法律、法规以及工程建设强制性标准实施监理，对建设工程施工承担监理责任，并履行下列职责：
（一）履行现场监理责任，配备与工程规模相应数量的监理工程师和监理人员，审核施工单位编制的施工组织设计文件，督促施工单位落实安全文明施工措施，审核确认施工单位安全文明施工措施费使用情况；
（二）将扬尘污染防治纳入工程监理规划，编制相应的监理实施细则；
（三）发现施工单位有扬尘污染行为的，应当要求施工单位立即整改；对不整改或整改不到位的，应当及时报告建设单位和有关主管部门；
（四）发现施工现场存在安全事故隐患的，应当要求施工单位立即整改；情况严重的，应当要求施工单位暂时停止施工，并及时报告建设单位。施工单位拒不整改或者不停止施工的，应当及时向有关主管部门报告。
依法不需要实施监理的工程，由建设单位履行前款规定的监理职责。
分项义务 · 「工程监理单位应当依照相关法律、法规以及工程建设强制性标准实施监理，对建设工程施工承担监理责任，并履行下列职责：」
-/
def check_873902405857_12 := review .obligation 4
theorem rule_873902405857_12 (xs : List Item) :
    check_873902405857_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_873902405857_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_873902405857_12 (List.replicate 4 .yes) = .clear := by decide
example : check_873902405857_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_873902405857_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《自贡市彩灯文化保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0a98fc2379
原文
第十五条　彩灯传统制作技艺代表人应当履行下列义务：
（一）开展传承活动，传授彩灯传统制作技艺，培养后继人才，报告传承情况；
（二）配合相关部门征集、整理和保存列入保护名录的实物、文献资料；
（三）配合相关部门开展彩灯文化资源调查；
（四）参与彩灯文化公益性宣传、展示、传播、交流活动。
分项义务 · 「彩灯传统制作技艺代表人应当履行下列义务：」
-/
def check_0c4a4018ba94_15 := review .obligation 4
theorem rule_0c4a4018ba94_15 (xs : List Item) :
    check_0c4a4018ba94_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_0c4a4018ba94_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_0c4a4018ba94_15 (List.replicate 4 .yes) = .clear := by decide
example : check_0c4a4018ba94_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_0c4a4018ba94_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《自贡市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538d82db34c8
原文
第十二条　设置户外广告应当遵守下列规定：
（一）符合有关技术标准和行业规范；
（二）符合户外广告设置规划以及户外广告设置详细方案；
（三）法律法规规定的其他应当遵守的事项。
分项义务 · 「设置户外广告应当遵守下列规定：」
-/
def check_fc82d0858a7d_12 := review .obligation 3
theorem rule_fc82d0858a7d_12 (xs : List Item) :
    check_fc82d0858a7d_12 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_fc82d0858a7d_12 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_fc82d0858a7d_12 (List.replicate 3 .yes) = .clear := by decide
example : check_fc82d0858a7d_12 (List.replicate 3 .unknown) = .pending := by decide
example : check_fc82d0858a7d_12 (List.replicate 2 .no) = .wrongCount := by decide

/- 《自贡市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538d82db34c8
原文
第二十一条　设置招牌应当遵守下列规定：
（一）符合功能定位，突出文化特征与地域风貌特色，避免样式、色彩、字体等同质化，提升辨别度；
（二）设置位置限于办公、生产经营场所；
（三）采用坚固耐用、不易褪色、节能环保的材料；
（四）长度、高度和厚度符合有关标准；
（五）除临街底层经营性用房外，多个单位共用同一建筑物且需要设置招牌的，由该建筑物的所有权人或者管理人在建筑物及其附属设施或者建筑用地范围内的场地上，统一规划、规范设置。
分项义务 · 「设置招牌应当遵守下列规定：」
-/
def check_fc82d0858a7d_21 := review .obligation 5
theorem rule_fc82d0858a7d_21 (xs : List Item) :
    check_fc82d0858a7d_21 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_fc82d0858a7d_21 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_fc82d0858a7d_21 (List.replicate 5 .yes) = .clear := by decide
example : check_fc82d0858a7d_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_fc82d0858a7d_21 (List.replicate 4 .no) = .wrongCount := by decide

/- 《自贡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538ce23934c1
原文
第十二条　任何人不得在禁止吸烟场所吸烟。
禁止吸烟场所的经营者、管理者应当履行下列职责：
（一）建立健全禁烟管理制度，做好禁烟宣传教育工作；
（二）在醒目位置设置禁止吸烟标识和监管部门电话；
（三）不得设置与吸烟有关的器具；
（四）采取有效措施阻止吸烟者吸烟或者劝其离开该场所。
对不听劝阻的吸烟行为可以采取合法方式进行取证，并及时向监督管理部门举报。
分项义务 · 「禁止吸烟场所的经营者、管理者应当履行下列职责：」
-/
def check_268e43b731d9_12 := review .obligation 4
theorem rule_268e43b731d9_12 (xs : List Item) :
    check_268e43b731d9_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_268e43b731d9_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_268e43b731d9_12 (List.replicate 4 .yes) = .clear := by decide
example : check_268e43b731d9_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_268e43b731d9_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《自贡市机动车公共停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9d6903f5220
原文
第二十条　有下列情形之一，不得收取停车服务费：
（一）在实行政府定价、政府指导价的机动车公共停车场停车时长不足三十分钟的；
（二）执行任务的军车、警车、消防车、救护车、救灾抢险车等特殊车辆；
（三）法律、法规规定的其他情形。
鼓励实行市场调节价的机动车公共停车场对停车时长不足三十分钟的车辆免收停车服务费。
列举情形之一 · 「有下列情形之一，不得收取停车服务费：」
-/
def check_dea53478dd04_20 := review .alternative 3
theorem rule_dea53478dd04_20 (xs : List Item) :
    check_dea53478dd04_20 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_dea53478dd04_20 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_dea53478dd04_20 (List.replicate 3 .no) = .clear := by decide
example : check_dea53478dd04_20 (List.replicate 3 .unknown) = .pending := by decide
example : check_dea53478dd04_20 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《自贡市机动车公共停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9d6903f5220
原文
第二十一条　机动车公共停车场经营管理者应当遵守下列规定：
（一）制定并落实经营服务、车辆停放、卫生保洁、安全保卫、消防、防汛等管理制度和突发事件应急预案；
（二）按照规范标准设置和维护停车场标志牌、出入口标志、行驶导向标志、弯道安全照视镜、坡（通）道防滑线、停车泊位标线、道闸、视频监控等保障设施，确保其正常使用；
（三）在显著位置公示停车场名称、停放车型、泊位数量、收费标准和监督电话等信息，收费标准包括服务项目、服务内容、计价方法和本条例第二十条中免费情形；
（四）引导车辆有序进出和停放，维护停车秩序；
（五）按照规定妥善保管车辆出入登记、视频监控等记录；
（六）按照公示标准收费，出具合法票据；
（七）履行场内安全管理职责，发生洪（涝）灾、火险、毁损、盗抢和场内交通事故等情况时，应当采取紧急处置措施并及时向有关部门报告；
（八）按照有关规定将停车场信息接入智慧化城市停车信息综合管理服务系统，实时准确上传停车泊位动态信息、收费标准等数据；
（九）法律、法规规定的其他情形。
分项义务 · 「机动车公共停车场经营管理者应当遵守下列规定：」
-/
def check_dea53478dd04_21 := review .obligation 9
theorem rule_dea53478dd04_21 (xs : List Item) :
    check_dea53478dd04_21 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_dea53478dd04_21 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_dea53478dd04_21 (List.replicate 9 .yes) = .clear := by decide
example : check_dea53478dd04_21 (List.replicate 9 .unknown) = .pending := by decide
example : check_dea53478dd04_21 (List.replicate 8 .no) = .wrongCount := by decide

/- 《自贡市机动车公共停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9d6903f5220
原文
第二十二条　机动车停放应当遵守下列规定：
（一）遵守机动车公共停车场的管理制度，服从管理人员的调度指挥；
（二）按照机动车公共停车场公示的收费标准支付停车服务费；
（三）按照交通标志、标线、停车泊位标识有序停放；
（四）不得违规占用无障碍停车泊位；
（五）不得违规停放装有易燃、易爆、有毒、有害等危险物品或者其他违禁物品的车辆；
（六）不得在人行通道、消防车通道、疏散通道和安全出口停车；
（七）因消防救援、交通管制、突发事件处置、应急抢险等需要车辆立即驶离的，应当服从处置要求；
（八）法律、法规规定的其他情形。
分项义务 · 「机动车停放应当遵守下列规定：」
-/
def check_dea53478dd04_22 := review .obligation 8
theorem rule_dea53478dd04_22 (xs : List Item) :
    check_dea53478dd04_22 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_dea53478dd04_22 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_dea53478dd04_22 (List.replicate 8 .yes) = .clear := by decide
example : check_dea53478dd04_22 (List.replicate 8 .unknown) = .pending := by decide
example : check_dea53478dd04_22 (List.replicate 7 .no) = .wrongCount := by decide

/- 《自贡市机动车公共停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9d6903f5220
原文
第二十三条　任何单位和个人不得实施下列行为：
（一）擅自将按照规划建成的配建公共停车场、独立公共停车场停止使用或者改作他用；
（二）擅自占用城市道路、广场等城市公共场地设置停车场或者施划停车泊位；
（三）未经住宅小区业主依法决定或者土地使用权人同意，擅自设置停车场或者施划停车泊位；
（四）擅自在机动车公共停车场涂改、毁损、撤除、增设停车泊位的标识、标线、编号及标牌；
（五）设置障碍物、堆放物品占用机动车公共停车场停车泊位、通道，影响车辆停放、通行；
（六）占用道路临时停车泊位从事销售、堆放物品以及车辆清洗、装饰、修理等经营活动；
（七）其他妨碍机动车停放、通行的行为。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_dea53478dd04_23 := review .prohibition 7
theorem rule_dea53478dd04_23 (xs : List Item) :
    check_dea53478dd04_23 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_dea53478dd04_23 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_dea53478dd04_23 (List.replicate 7 .no) = .clear := by decide
example : check_dea53478dd04_23 (List.replicate 7 .unknown) = .pending := by decide
example : check_dea53478dd04_23 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《自贡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
原文
第三十五条　物业服务区域内禁止下列行为：
（一）房屋装饰装修损坏房屋承重结构、主体结构，擅自改变建筑物防火条件；
（二）违章搭建建筑物和构筑物，破坏或者擅自改变房屋外立面；
（三）擅自改变住宅、车库、绿地或者其他附属设施的使用性质；
（四）侵占、损坏楼道、公共园林绿地等物业共有部分；
（五）堆放易燃、易爆、剧毒、放射性、腐蚀性物品，排放有毒、有害物质；
（六）占用、堵塞、封闭避难层、疏散通道、消防车通道和安全出口；
（七）违反规定进行电焊、气焊等具有火灾危险的作业；
（八）毁坏电梯及其安全保护装置、警示标志等相关设施设备；
（九）从建筑物中抛掷物品；
（十）超过规定标准排放噪声、产生振动或者影响其他业主采光、通风；
（十一）随意堆放、倾倒垃圾、杂物；
（十二）违反规定饲养动物；
（十三）法律法规和管理规约禁止的其他行为。
物业服务人应当加强物业服务区域的巡查。有前款所列行为之一的，物业服务人、业主委员会应当及时劝阻、制止；劝阻、制止无效的，应当及时报告有关主管部门处理；业主、物业使用人对侵害其合法权益的行为，有权进行制止，可以依法提起诉讼；业主委员会对侵害业主共同利益的行为，可以依法提起诉讼。
分项禁止 · 「物业服务区域内禁止下列行为：」
-/
def check_7e556fc8ed1b_35 := review .prohibition 13
theorem rule_7e556fc8ed1b_35 (xs : List Item) :
    check_7e556fc8ed1b_35 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_7e556fc8ed1b_35 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_7e556fc8ed1b_35 (List.replicate 13 .no) = .clear := by decide
example : check_7e556fc8ed1b_35 (List.replicate 13 .unknown) = .pending := by decide
example : check_7e556fc8ed1b_35 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《自贡市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d54a43603
原文
第九条　养殖专业户、散养户从事畜禽养殖活动，应当遵守下列规定：
（一）符合设施农业用地备案管理规定；
（二）符合动物防疫要求；
（三）符合生态环境保护管理要求；
（四）符合法律、法规的其他有关规定。
分项义务 · 「养殖专业户、散养户从事畜禽养殖活动，应当遵守下列规定：」
-/
def check_a80637c54d00_9 := review .obligation 4
theorem rule_a80637c54d00_9 (xs : List Item) :
    check_a80637c54d00_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_a80637c54d00_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_a80637c54d00_9 (List.replicate 4 .yes) = .clear := by decide
example : check_a80637c54d00_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_a80637c54d00_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《自贡市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538c30b634b9
原文
第十七条　集中式饮用水水源地准保护区内，应当遵守下列规定：
（一）禁止新建、扩建对水体污染严重的建设项目；改建建设项目，不得增加排污量；
（二）禁止侵占、损坏或者擅自改变集中式饮用水水源地的保护与治理工程设施；
（三）法律、法规禁止的其他行为。
分项义务 · 「集中式饮用水水源地准保护区内，应当遵守下列规定：」
-/
def check_82603b88909e_17 := review .obligation 3
theorem rule_82603b88909e_17 (xs : List Item) :
    check_82603b88909e_17 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_82603b88909e_17 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_82603b88909e_17 (List.replicate 3 .yes) = .clear := by decide
example : check_82603b88909e_17 (List.replicate 3 .unknown) = .pending := by decide
example : check_82603b88909e_17 (List.replicate 2 .no) = .wrongCount := by decide

/- 《自贡市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538c30b634b9
原文
第十八条　集中式饮用水水源地二级保护区内，除遵守本条例第十七条规定外，还应当遵守下列规定：
（一）禁止新建、改建、扩建排放污染物的建设项目；已建成的排放污染物的建设项目，由市、区县人民政府责令拆除或者关闭；
（二）从事网箱养殖、旅游等活动的，应当按照规定采取有效措施，防止污染饮用水水体；
（三）法律、法规禁止的其他行为。
分项义务 · 「集中式饮用水水源地二级保护区内，除遵守本条例第十七条规定外，还应当遵守下列规定：」
-/
def check_82603b88909e_18 := review .obligation 3
theorem rule_82603b88909e_18 (xs : List Item) :
    check_82603b88909e_18 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_82603b88909e_18 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_82603b88909e_18 (List.replicate 3 .yes) = .clear := by decide
example : check_82603b88909e_18 (List.replicate 3 .unknown) = .pending := by decide
example : check_82603b88909e_18 (List.replicate 2 .no) = .wrongCount := by decide

/- 《自贡市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538c30b634b9
原文
第十九条　集中式饮用水水源地一级保护区内，除遵守本条例第十七条和第十八条规定外，还应当遵守下列规定：
（一）禁止新建、改建、扩建与供水设施和保护水源无关的建设项目；已建成的与供水设施和保护水源无关的建设项目，由市、区县人民政府责令拆除或者关闭；
（二）禁止从事网箱养殖、旅游、游泳、垂钓或者其他可能污染饮用水水体的活动；
（三）法律、法规禁止的其他行为。
分项义务 · 「集中式饮用水水源地一级保护区内，除遵守本条例第十七条和第十八条规定外，还应当遵守下列规定：」
-/
def check_82603b88909e_19 := review .obligation 3
theorem rule_82603b88909e_19 (xs : List Item) :
    check_82603b88909e_19 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_82603b88909e_19 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_82603b88909e_19 (List.replicate 3 .yes) = .clear := by decide
example : check_82603b88909e_19 (List.replicate 3 .unknown) = .pending := by decide
example : check_82603b88909e_19 (List.replicate 2 .no) = .wrongCount := by decide

/- 《自贡市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538c30b634b9
原文
第二十二条　市、区县人民政府有关部门在集中式饮用水水源地保护管理中应当履行下列职责：
（一）生态环境主管部门负责组织并会同同级有关部门开展保护规划编制、环境质量评估和环境监测、水污染行为查处、信息化管理与通报以及法律法规规定的其他监督管理职责；
（二）水行政主管部门负责水资源保护、水资源和水域开发利用规范管理、水源工程设施建设与管护、水体污染治理、水土流失治理、有关违法行为的查处以及法律法规规定的其他监督管理职责；
（三）发展改革、经济和信息化、科技、公安、财政、自然资源和规划、住房城乡建设、交通运输、农业农村、林业、卫生健康、文化旅游、城市管理和综合执法等相关部门按照各自职责实施相应监督管理。
分项义务 · 「市、区县人民政府有关部门在集中式饮用水水源地保护管理中应当履行下列职责：」
-/
def check_82603b88909e_22 := review .obligation 3
theorem rule_82603b88909e_22 (xs : List Item) :
    check_82603b88909e_22 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_82603b88909e_22 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_82603b88909e_22 (List.replicate 3 .yes) = .clear := by decide
example : check_82603b88909e_22 (List.replicate 3 .unknown) = .pending := by decide
example : check_82603b88909e_22 (List.replicate 2 .no) = .wrongCount := by decide

/- 《自贡市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538c30b634b9
原文
第二十三条　水源管理机构应当履行下列职责：
（一）负责管理区域的安全巡查、卫生保洁；
（二）负责水源保护与治理工程设施的管理和维护；
（三）对污染水源、毁坏水源地保护与治理工程设施等行为进行劝阻、制止，并及时向市、区县人民政府有关部门报告；
（四）配合市、区县人民政府有关部门开展集中式饮用水水源地保护与治理；
（五）其他应当履行的管理职责。
水源管理机构管理区域以外的水源地保护区，由所在地乡镇人民政府履行前款职责。
分项义务 · 「水源管理机构应当履行下列职责：」
-/
def check_82603b88909e_23 := review .obligation 5
theorem rule_82603b88909e_23 (xs : List Item) :
    check_82603b88909e_23 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_82603b88909e_23 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_82603b88909e_23 (List.replicate 5 .yes) = .clear := by decide
example : check_82603b88909e_23 (List.replicate 5 .unknown) = .pending := by decide
example : check_82603b88909e_23 (List.replicate 4 .no) = .wrongCount := by decide

end LocalLaw.Supplement
