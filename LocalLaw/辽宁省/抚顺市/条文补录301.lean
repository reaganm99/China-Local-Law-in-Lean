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

/- 《抚顺市体育市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0736b707d87
原文
第十九条　体育市场管理人员应当遵守下列规定：
（一）忠于职守，依法行政，秉公办事；
（二）不得利用职权收受、索取财物；
（三）不得干涉经营者的合法经营活动；
（四）不得从事体育经营活动。
分项义务 · 「体育市场管理人员应当遵守下列规定：」
-/
def check_cb23beb2c0ac_19 := review .obligation 4
theorem rule_cb23beb2c0ac_19 (xs : List Item) :
    check_cb23beb2c0ac_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_cb23beb2c0ac_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_cb23beb2c0ac_19 (List.replicate 4 .yes) = .clear := by decide
example : check_cb23beb2c0ac_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_cb23beb2c0ac_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《抚顺市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710f5488430ff9
原文
第三十五条　依法保护民营经济组织和经营者的合法权益，任何单位、组织或者个人不得有下列行为：
（一）违法干预民营经济组织经营自主权；
（二）非法侵占民营经济组织和经营者的合法财产；
（三）违法查封企业账册和扣押、冻结企业财产、银行账户；
（四）强制或者变相强制民营经济组织参加考核、评比、评优、达标等活动，或者参加各类社会团体、提供赞助、捐赠；
（五）强制或者变相强制民营经济组织购买指定产品或接受指定服务；
（六）违法收费、罚款、摊派；
（七）实施没有法律、法规、规章依据的监督检查；
（八）在招标采购活动中，强制民营经济组织参与投标或者限制民营经济组织参与公平竞标；
（九）其他侵害民营经济组织合法权益的行为。
对本条前款所列行为，民营经济组织和经营者有权拒绝，向行政管理部门或者监察机关举报、投诉，并可以依法申请行政复议或者提起行政诉讼；对涉及行使公权力的公职人员职务违法、职务犯罪的，向监察机关举报。
依法保护民营经济组织经营者在生产、经营、融资中的合法行为和人身安全。
分项禁止 · 「依法保护民营经济组织和经营者的合法权益，任何单位、组织或者个人不得有下列行为：」
-/
def check_80aaaaa7d9dc_35 := review .prohibition 9
theorem rule_80aaaaa7d9dc_35 (xs : List Item) :
    check_80aaaaa7d9dc_35 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_80aaaaa7d9dc_35 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_80aaaaa7d9dc_35 (List.replicate 9 .no) = .clear := by decide
example : check_80aaaaa7d9dc_35 (List.replicate 9 .unknown) = .pending := by decide
example : check_80aaaaa7d9dc_35 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《抚顺市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016884039c5e1b1a
原文
第三条　制定地方性法规应当遵循下列原则：
（一）遵循宪法的基本原则，以经济建设为中心，坚持四项基本原则，坚持改革开放；
（二）依照法定的权限和程序，从国家整体利益出发，维护社会主义法制的统一和尊严；
（三）体现人民的意志，发扬社会主义民主，保障人民通过多种途径参与立法活动；
（四）根据本行政区域的具体情况和实际需要，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任。
分项义务 · 「制定地方性法规应当遵循下列原则：」
-/
def check_b5313527971d_3 := review .obligation 4
theorem rule_b5313527971d_3 (xs : List Item) :
    check_b5313527971d_3 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b5313527971d_3 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b5313527971d_3 (List.replicate 4 .yes) = .clear := by decide
example : check_b5313527971d_3 (List.replicate 4 .unknown) = .pending := by decide
example : check_b5313527971d_3 (List.replicate 3 .no) = .wrongCount := by decide

/- 《抚顺市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469d156f16d6e
原文
第二条　本条例适用于本市行政区域内噪声污染的防治。
地域和事项 · 「本条例适用于本市行政区域内噪声污染的防治。」
-/
def domain_eddb072bf372_2 : Domain := ⟨"辽宁省", "抚顺市", "噪声污染的防治", false⟩
def check_eddb072bf372_2 := route domain_eddb072bf372_2
theorem rule_eddb072bf372_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_eddb072bf372_2 p c fact other = .included ↔ territory domain_eddb072bf372_2 p c ∧
    fact domain_eddb072bf372_2.subject = .yes ∧ (domain_eddb072bf372_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_eddb072bf372_2 p c fact other
example : check_eddb072bf372_2 "辽宁省" "抚顺市" (fun _ => .yes) .no = .included := by decide
example : check_eddb072bf372_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_eddb072bf372_2 "辽宁省" "抚顺市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《抚顺市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128617aec2097
原文
第二十一条　在地方铁路线路安全保护区内，除必要的铁路施工、作业、抢修外，任何单位和个人不得实施下列行为：
（一）损坏、移动铁路运输设施，设备，以及标桩、围墙、栅栏等防护设施；
（二）在铁路线路上行走、坐卧或者在未设道口、人行过道的铁路线路上通过；
（三）摆设摊点从事集市贸易；
（四）烧荒、放养牲畜、种植影响铁路线路安全和行车瞭望的树木等植物；
（五）排污、倾倒垃圾以及其他危害铁路安全的物质；
（六）其他危害铁路线路安全的行为。
分项禁止 · 「在地方铁路线路安全保护区内，除必要的铁路施工、作业、抢修外，任何单位和个人不得实施下列行为：」
-/
def check_970e82d344b8_21 := review .prohibition 6
theorem rule_970e82d344b8_21 (xs : List Item) :
    check_970e82d344b8_21 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_970e82d344b8_21 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_970e82d344b8_21 (List.replicate 6 .no) = .clear := by decide
example : check_970e82d344b8_21 (List.replicate 6 .unknown) = .pending := by decide
example : check_970e82d344b8_21 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文
第五十一条　违反本条例第二十二条规定，未取得建设工程规划许可证或者未按照建设工程规划许可证进行建设的，由城乡规划主管部门责令停止建设；尚可采取措施消除对规划实施影响的，限期改正，处建设工程造价5%以上10%以下的罚款；无法采取改正措施消除对规划实施影响的，限期拆除，不能拆除的，没收建设工程违法部分，无法没收建设工程违法部分的，没收违法收入，可以并处建设工程造价10%以下罚款。
有下列情形之一的，应当视为无法采取改正措施消除对规划实施影响的情形：
（一）超过建设工程规划许可证确定的建筑面积的（计算容积率部分）；
（二）超过建设工程规划许可证确定的建筑高度的；
（三）已建成的建筑物立面与城乡规划批准的建筑物立面不一致的；
（四）侵占城市道路、消防通道、广场、公共绿地等公共设施、公共场所用地的；
（五）在已竣工验收的建设工程用地范围内或者利用建设工程擅自新建、搭建建筑物的；
（六）建设工程规划许可证规定应当拆除而逾期未拆除建筑物、构筑物的；
（七）其他无法采取措施改正消除影响的情形。
本条第一款规定的违法收入按照该建设工程的销售平均单价或者市场评估价与违法建筑面积确定。
列举情形之一 · 「有下列情形之一的，应当视为无法采取改正措施消除对规划实施影响的情形：」
-/
def check_65f26fa73389_51 := review .alternative 7
theorem rule_65f26fa73389_51 (xs : List Item) :
    check_65f26fa73389_51 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_65f26fa73389_51 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_65f26fa73389_51 (List.replicate 7 .no) = .clear := by decide
example : check_65f26fa73389_51 (List.replicate 7 .unknown) = .pending := by decide
example : check_65f26fa73389_51 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文
第二十五条　供水企业每季度通过新闻媒体向社会发布城市供水公告。公告应当包括下列内容：
（一）供水水质综合合格率；
（二）供水管网压力合格率；
（三）维修及时率；
（四）抄表准确率；
（五）其他需要公告的事项。
分项义务 · 「公告应当包括下列内容：」
-/
def check_80292d0d0b18_25 := review .obligation 5
theorem rule_80292d0d0b18_25 (xs : List Item) :
    check_80292d0d0b18_25 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_80292d0d0b18_25 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_80292d0d0b18_25 (List.replicate 5 .yes) = .clear := by decide
example : check_80292d0d0b18_25 (List.replicate 5 .unknown) = .pending := by decide
example : check_80292d0d0b18_25 (List.replicate 4 .no) = .wrongCount := by decide

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文
第二十七条　二次供水设施管理单位应当遵守下列规定：
（一）负责二次供水设施的管理和维护，保证二次供水设施正常运行，不得擅自停止供水；
（二）对二次供水设施清洗消毒，每半年不得少于一次，并保证水质常年达标；
（三）水质常规检测，每季度不得少于一次；
（四）建立清洗消毒、水质检测档案；
（五）受委托的水质检测单位应当具备相应资质，使用产品必须符合国家有关标准；
（六）二次供水设施清洗消毒后，经检测合格，方可继续使用，检测结果应当向当地用户公示。
分项义务 · 「二次供水设施管理单位应当遵守下列规定：」
-/
def check_80292d0d0b18_27 := review .obligation 6
theorem rule_80292d0d0b18_27 (xs : List Item) :
    check_80292d0d0b18_27 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_80292d0d0b18_27 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_80292d0d0b18_27 (List.replicate 6 .yes) = .clear := by decide
example : check_80292d0d0b18_27 (List.replicate 6 .unknown) = .pending := by decide
example : check_80292d0d0b18_27 (List.replicate 5 .no) = .wrongCount := by decide

/- 《抚顺市城市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbedd93ce3
原文
第二十六条　用户不得有下列行为：
（一）擅自改动室内供热设施或者改变供热方式，确实影响供热质量；
（二）擅自安装放水阀、循环泵；
（三）擅自开启、调节、移动、拆除供热阀门及铅封、计量器具等；
（四）排放和取用供热设施内的热水或者蒸汽；
（五）擅自扩大供热面积；
（六）阻碍供热单位对供热设施进行维护、管理；
（七）其他影响供热设施正常运行和供热质量的行为。
用户出现上述行为造成温度未达标的，由其自行承担责任，但用户已按照供热单位要求改正的除外。
分项禁止 · 「用户不得有下列行为：」
-/
def check_8169b94bbb00_26 := review .prohibition 7
theorem rule_8169b94bbb00_26 (xs : List Item) :
    check_8169b94bbb00_26 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_8169b94bbb00_26 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_8169b94bbb00_26 (List.replicate 7 .no) = .clear := by decide
example : check_8169b94bbb00_26 (List.replicate 7 .unknown) = .pending := by decide
example : check_8169b94bbb00_26 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《抚顺市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa58e34593538
原文
第二条　本条例适用于本市行政区域内从事城市公共汽车客运的服务提供、规划建设、运营管理、安全保障等活动。
本条例所称城市公共汽车客运，是指在市、县人民政府确定的区域内，运用符合国家有关标准和规定的公共汽车车辆和公共汽车客运服务设施，按照核定的线路、站点、时间和票价运营，为社会公众提供基本出行服务的活动。
本条例所称城市公共汽车客运服务设施，是指用于保障城市公共汽车客运服务的换乘枢纽、停车场、保养厂、站务用房、候车亭、站台、站牌、加油（气）站、充电设施以及专用车道、优先通行信号装置、智能化设施设备等相关设施。
地域和事项 · 「本条例适用于本市行政区域内从事城市公共汽车客运的服务提供、规划建设、运营管理、安全保障等活动。」
-/
def domain_3b5b6e0a5ba0_2 : Domain := ⟨"辽宁省", "抚顺市", "从事城市公共汽车客运的服务提供、规划建设、运营管理、安全保障等活动", false⟩
def check_3b5b6e0a5ba0_2 := route domain_3b5b6e0a5ba0_2
theorem rule_3b5b6e0a5ba0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3b5b6e0a5ba0_2 p c fact other = .included ↔ territory domain_3b5b6e0a5ba0_2 p c ∧
    fact domain_3b5b6e0a5ba0_2.subject = .yes ∧ (domain_3b5b6e0a5ba0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3b5b6e0a5ba0_2 p c fact other
example : check_3b5b6e0a5ba0_2 "辽宁省" "抚顺市" (fun _ => .yes) .no = .included := by decide
example : check_3b5b6e0a5ba0_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3b5b6e0a5ba0_2 "辽宁省" "抚顺市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《抚顺市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa58e34593538
原文
第十九条　运营企业投入运营的车辆应当符合下列条件：
（一）设置运营标志标识；
（二）配置车辆视频监控设施和城市公共汽车客运智能指挥调度设备；
（三）配备冬季取暖设施；
（四）在规定位置设置特需乘客专用座位；
（五）规定的其他要求和标准。
运营企业不得将运营车辆用于非城市公共汽车客运。
分项义务 · 「运营企业投入运营的车辆应当符合下列条件：」
-/
def check_3b5b6e0a5ba0_19 := review .obligation 5
theorem rule_3b5b6e0a5ba0_19 (xs : List Item) :
    check_3b5b6e0a5ba0_19 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_3b5b6e0a5ba0_19 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_3b5b6e0a5ba0_19 (List.replicate 5 .yes) = .clear := by decide
example : check_3b5b6e0a5ba0_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_3b5b6e0a5ba0_19 (List.replicate 4 .no) = .wrongCount := by decide

/- 《抚顺市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa58e34593538
原文
第二十一条　从事城市公共汽车客运的驾驶员、乘务员应当遵守下列规定：
（一）衣着整洁、仪表端庄、举止大方、文明礼貌，尊重乘客、态度和蔼，耐心解答乘客的询问；
（二）为老、幼、病、残、孕乘客提供必要的帮助；
（三）车辆发生故障不能运营时，向乘客说明情况，并安排乘客改乘随后同线路运营车辆，后车不得拒载；
（四）合理控制广播及多媒体音量，不得对乘客造成噪音干扰，不得妨碍安全驾驶和车辆报站；
（五）驾驶过程中不得有吸烟、聊天、使用手机等妨碍安全驾驶的行为；
（六）遵守交通运输主管部门制定的其他服务规范。
分项义务 · 「从事城市公共汽车客运的驾驶员、乘务员应当遵守下列规定：」
-/
def check_3b5b6e0a5ba0_21 := review .obligation 6
theorem rule_3b5b6e0a5ba0_21 (xs : List Item) :
    check_3b5b6e0a5ba0_21 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_3b5b6e0a5ba0_21 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_3b5b6e0a5ba0_21 (List.replicate 6 .yes) = .clear := by decide
example : check_3b5b6e0a5ba0_21 (List.replicate 6 .unknown) = .pending := by decide
example : check_3b5b6e0a5ba0_21 (List.replicate 5 .no) = .wrongCount := by decide

/- 《抚顺市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa58e34593538
原文
第二十三条　乘客应当遵守下列规定：
（一）听从驾驶员、乘务员引导，按序乘车；
（二）不得携带易污染车厢环境及易燃、易爆、剧毒等危险品乘车；
（三）不得在车厢内躺卧、蹬踏座位、将身体任何部位伸出窗外；
（四）不得携带宠物、活禽（畜）及影响他人正常乘车的物品（导盲犬等除外）；
（五）高龄老人、行动不便者等自身不具备独立乘车条件的，需由具有监护能力的成年监护人陪同乘车；
（六）遵守乘客乘车规则的其他内容。
违反前款规定，经劝阻拒不改正的，驾驶员、乘务员有权拒绝为其提供运营服务。
分项义务 · 「乘客应当遵守下列规定：」
-/
def check_3b5b6e0a5ba0_23 := review .obligation 6
theorem rule_3b5b6e0a5ba0_23 (xs : List Item) :
    check_3b5b6e0a5ba0_23 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_3b5b6e0a5ba0_23 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_3b5b6e0a5ba0_23 (List.replicate 6 .yes) = .clear := by decide
example : check_3b5b6e0a5ba0_23 (List.replicate 6 .unknown) = .pending := by decide
example : check_3b5b6e0a5ba0_23 (List.replicate 5 .no) = .wrongCount := by decide

/- 《抚顺市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8d1c33978
原文
第二十二条　城市公共水域的容貌应当符合下列要求：
（一）水面保持清洁，无漂浮垃圾、杂物；
（二）岸坡、护栏、涵闸、泵站、亲水平台等设施外观与周围环境相协调，无违章悬挂物品、无违章建筑物、构筑物和存积垃圾、污物；
（三）各类运行、停泊船只以及码头等临水建筑物、构筑物保持容貌整洁，各种废弃物不得排入水体。
分项义务 · 「城市公共水域的容貌应当符合下列要求：」
-/
def check_f03b27fc5762_22 := review .obligation 3
theorem rule_f03b27fc5762_22 (xs : List Item) :
    check_f03b27fc5762_22 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_f03b27fc5762_22 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_f03b27fc5762_22 (List.replicate 3 .yes) = .clear := by decide
example : check_f03b27fc5762_22 (List.replicate 3 .unknown) = .pending := by decide
example : check_f03b27fc5762_22 (List.replicate 2 .no) = .wrongCount := by decide

/- 《抚顺市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8d1c33978
原文
第三十条　设置景观灯饰应当符合下列规定：
（一）设施美观、安全、环保、节能，不影响白昼的景观效果；
（二）规格、效果符合城市容貌标准，与周围环境相协调；
（三）不影响道路交通安全和市民正常生活。
分项义务 · 「设置景观灯饰应当符合下列规定：」
-/
def check_f03b27fc5762_30 := review .obligation 3
theorem rule_f03b27fc5762_30 (xs : List Item) :
    check_f03b27fc5762_30 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_f03b27fc5762_30 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_f03b27fc5762_30 (List.replicate 3 .yes) = .clear := by decide
example : check_f03b27fc5762_30 (List.replicate 3 .unknown) = .pending := by decide
example : check_f03b27fc5762_30 (List.replicate 2 .no) = .wrongCount := by decide

/- 《抚顺市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec078e8997e8f
原文
第七条　新建工程建设项目的绿化用地面积占建设用地面积的比例必须符合下列规定：
（一）居住区不低于30％，旧区改造不低于25％；
（二）主干道不低于25％，次干道不低于20％；
（三）机关团体、部队、学校、科研机构、医疗单位、宾馆、体育场馆不低于35％；
（四）城市商业区、工业企业不低于20%。
分项义务 · 「新建工程建设项目的绿化用地面积占建设用地面积的比例必须符合下列规定：」
-/
def check_f6ee7d367eff_7 := review .obligation 4
theorem rule_f6ee7d367eff_7 (xs : List Item) :
    check_f6ee7d367eff_7 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_f6ee7d367eff_7 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_f6ee7d367eff_7 (List.replicate 4 .yes) = .clear := by decide
example : check_f6ee7d367eff_7 (List.replicate 4 .unknown) = .pending := by decide
example : check_f6ee7d367eff_7 (List.replicate 3 .no) = .wrongCount := by decide

/- 《抚顺市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a
原文
第二条　本条例适用于本市行政区域内城市道路的规划、建设、养护、维修和路政管理。
本条例所称城市道路，是指城市供车辆、行人通行的，具备一定技术条件的道路、桥涵及其附属设施。
地域和事项 · 「本条例适用于本市行政区域内城市道路的规划、建设、养护、维修和路政管理。」
-/
def domain_2a502540e6cd_2 : Domain := ⟨"辽宁省", "抚顺市", "城市道路的规划、建设、养护、维修和路政管理", false⟩
def check_2a502540e6cd_2 := route domain_2a502540e6cd_2
theorem rule_2a502540e6cd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2a502540e6cd_2 p c fact other = .included ↔ territory domain_2a502540e6cd_2 p c ∧
    fact domain_2a502540e6cd_2.subject = .yes ∧ (domain_2a502540e6cd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2a502540e6cd_2 p c fact other
example : check_2a502540e6cd_2 "辽宁省" "抚顺市" (fun _ => .yes) .no = .included := by decide
example : check_2a502540e6cd_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2a502540e6cd_2 "辽宁省" "抚顺市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《抚顺市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a
原文
第十四条　城市道路管理行政部门在所管辖的城市道路养护、维修管理中应当履行下列职责：
（一）制定和组织实施城市道路的养护、维修计划，并按照规定对工程进度和质量进行监督和管理；
（二）对城市道路进行巡视检查，发现缺损及时组织修复；
（三）对城市道路定期进行检测评估，制定城市道路安全抢险应急预案并组织实施；
（四）建立健全城市道路设施档案，准确掌握城市道路状况；
（五）负责其他与城市道路养护、维修管理相关的职责。
分项义务 · 「城市道路管理行政部门在所管辖的城市道路养护、维修管理中应当履行下列职责：」
-/
def check_2a502540e6cd_14 := review .obligation 5
theorem rule_2a502540e6cd_14 (xs : List Item) :
    check_2a502540e6cd_14 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2a502540e6cd_14 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2a502540e6cd_14 (List.replicate 5 .yes) = .clear := by decide
example : check_2a502540e6cd_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_2a502540e6cd_14 (List.replicate 4 .no) = .wrongCount := by decide

/- 《抚顺市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a
原文
第二十三条　经批准占用或者挖掘城市道路的应当遵守下列规定：
（一）不得擅自变更批准的位置、面积、期限和用途，确需变更的，应当提前办理变更手续；
（二）不得损坏市政公用、消防、交通等设施；
（三）挖掘道路应当按照批准的施工方案施工，并在挖掘现场安全距离处设置明显的警示标志，采取安全防护和保障通行的措施；
（四）占用期满后恢复城市道路原状；
（五）挖掘后按照规定标准和期限进行回填和清理现场，并向城市道路管理行政部门申请验收；
（六）批准部门提出的其他管理要求。
分项义务 · 「经批准占用或者挖掘城市道路的应当遵守下列规定：」
-/
def check_2a502540e6cd_23 := review .obligation 6
theorem rule_2a502540e6cd_23 (xs : List Item) :
    check_2a502540e6cd_23 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_2a502540e6cd_23 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_2a502540e6cd_23 (List.replicate 6 .yes) = .clear := by decide
example : check_2a502540e6cd_23 (List.replicate 6 .unknown) = .pending := by decide
example : check_2a502540e6cd_23 (List.replicate 5 .no) = .wrongCount := by decide

/- 《抚顺市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a
原文
第三十二条　市、县（区）人民政府有关部门可以在不影响行人、车辆通行的情况下，按照有关法律、法规规定，在城市道路上施划停车泊位，并规定停车泊位的使用时间。
有下列情形之一的，公安交通管理部门可以决定暂停使用道路停车泊位：
（一）冬季道路清雪；
（二）紧急疏导交通；
（三）经批准的大型群众性活动；
（四）其他依法需要暂停使用的情形。
除突发情况外需要暂停使用道路停车泊位的，公安交通管理部门应当提前予以公告。
列举情形之一 · 「有下列情形之一的，公安交通管理部门可以决定暂停使用道路停车泊位：」
-/
def check_2a502540e6cd_32 := review .alternative 4
theorem rule_2a502540e6cd_32 (xs : List Item) :
    check_2a502540e6cd_32 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_2a502540e6cd_32 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_2a502540e6cd_32 (List.replicate 4 .no) = .clear := by decide
example : check_2a502540e6cd_32 (List.replicate 4 .unknown) = .pending := by decide
example : check_2a502540e6cd_32 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《抚顺市堆场扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf81c76f27e20
原文
第二条　本条例适用于本市行政区域内堆场扬尘污染防治及其监督管理活动。
本条例所称堆场扬尘指各种工业料堆（如煤堆、沙石堆以及矿石堆等）、建筑料堆（如砂石、水泥、石灰等）、工业固体废弃物（如冶炼渣、化工渣、燃煤灰渣、废矿石、尾矿和其他工业固体废物）、建筑渣土及垃圾、生活垃圾等由于堆积、装卸、传送等操作以及风蚀作用等造成的扬尘。此外，采石、采矿等场所和活动中产生的扬尘也归为堆场扬尘。
地域和事项 · 「本条例适用于本市行政区域内堆场扬尘污染防治及其监督管理活动。」
-/
def domain_b6e44c453ae2_2 : Domain := ⟨"辽宁省", "抚顺市", "堆场扬尘污染防治及其监督管理活动", false⟩
def check_b6e44c453ae2_2 := route domain_b6e44c453ae2_2
theorem rule_b6e44c453ae2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b6e44c453ae2_2 p c fact other = .included ↔ territory domain_b6e44c453ae2_2 p c ∧
    fact domain_b6e44c453ae2_2.subject = .yes ∧ (domain_b6e44c453ae2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b6e44c453ae2_2 p c fact other
example : check_b6e44c453ae2_2 "辽宁省" "抚顺市" (fun _ => .yes) .no = .included := by decide
example : check_b6e44c453ae2_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b6e44c453ae2_2 "辽宁省" "抚顺市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《抚顺市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6d6283741
原文
第三条　本条例适用于本市行政区域内客运出租汽车的经营、管理和规划。
地域和事项 · 「本条例适用于本市行政区域内客运出租汽车的经营、管理和规划。」
-/
def domain_b84f5c8a54a7_3 : Domain := ⟨"辽宁省", "抚顺市", "客运出租汽车的经营、管理和规划", false⟩
def check_b84f5c8a54a7_3 := route domain_b84f5c8a54a7_3
theorem rule_b84f5c8a54a7_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b84f5c8a54a7_3 p c fact other = .included ↔ territory domain_b84f5c8a54a7_3 p c ∧
    fact domain_b84f5c8a54a7_3.subject = .yes ∧ (domain_b84f5c8a54a7_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_b84f5c8a54a7_3 p c fact other
example : check_b84f5c8a54a7_3 "辽宁省" "抚顺市" (fun _ => .yes) .no = .included := by decide
example : check_b84f5c8a54a7_3 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b84f5c8a54a7_3 "辽宁省" "抚顺市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《抚顺市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6d6283741
原文
第十一条　驾驶员应当取得市道路运输管理机构核发的客运出租汽车从业资格证并经注册后，方可驾驶客运出租汽车。
申请客运出租汽车驾驶员从业资格的，应当具备下列条件：
（一）取得相应的机动车驾驶证3年以上；
（二）近3年内无重大以上且负同等以上责任的交通事故；
（三）年龄不超过60周岁，身体健康；
（四）法律、法规规定的其他条件。
被取消客运出租汽车从业资格的驾驶员，自取消资格之日起5年内不得重新申请。
分项义务 · 「申请客运出租汽车驾驶员从业资格的，应当具备下列条件：」
-/
def check_b84f5c8a54a7_11 := review .obligation 4
theorem rule_b84f5c8a54a7_11 (xs : List Item) :
    check_b84f5c8a54a7_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b84f5c8a54a7_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b84f5c8a54a7_11 (List.replicate 4 .yes) = .clear := by decide
example : check_b84f5c8a54a7_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_b84f5c8a54a7_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《抚顺市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6d6283741
原文
第十五条　客运出租汽车应当符合下列要求：
（一）符合本市规定的客运出租汽车级型、车身颜色；
（二）在规定位置标明经营单位名称、收费标准及监督电话；
（三）车顶安装道路运输管理机构统一标准的顶灯；
（四）车内指定位置配备安装经检定合格的计价器和空车显示器；
（五）车身、车厢保持整洁，定期消毒，车内座套符合标准、按时更换；
（六）按照行业有关规定安装、使用卫星定位和监控等监督服务设备；
（七）其他法律、法规的相关规定。
分项义务 · 「客运出租汽车应当符合下列要求：」
-/
def check_b84f5c8a54a7_15 := review .obligation 7
theorem rule_b84f5c8a54a7_15 (xs : List Item) :
    check_b84f5c8a54a7_15 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_b84f5c8a54a7_15 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_b84f5c8a54a7_15 (List.replicate 7 .yes) = .clear := by decide
example : check_b84f5c8a54a7_15 (List.replicate 7 .unknown) = .pending := by decide
example : check_b84f5c8a54a7_15 (List.replicate 6 .no) = .wrongCount := by decide

/- 《抚顺市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6d6283741
原文
第二十一条　客运出租汽车经营者应当遵守下列规定：
（一）遵守交通运输法律、法规和规章，建立完善的车辆和驾驶员档案，接受道路运输管理机构和有关部门的监督检查；
（二）执行物价主管部门规定的客运出租汽车运价和收费标准，使用税务部门监制的车费票据；按规定明码标价，公开收费项目、标准、依据；
（三）制定服务标准、规程和驾驶员守则，建立学习及再教育培训制度，对驾驶员进行职业技能、职业道德、交通安全知识教育；
（四）依法与驾驶员签订劳动合同、聘用协议或者经营合同，投保法律、法规规定的车辆强制保险；
（五）依法对客运出租汽车计价器申请计量检定；
（六）发生交通事故、自然灾害以及其他突发事件时，应当服从人民政府的统一指挥、调度；
（七）不得雇用无从业资格驾驶员驾驶客运出租汽车；
（八）不得在上午7时至8时30分和下午16时30分至18时的时段内安排驾驶员交接班；交接班时，不得开启空车标志；
（九）遵守法律、法规和其他有关规定。
分项义务 · 「客运出租汽车经营者应当遵守下列规定：」
-/
def check_b84f5c8a54a7_21 := review .obligation 9
theorem rule_b84f5c8a54a7_21 (xs : List Item) :
    check_b84f5c8a54a7_21 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_b84f5c8a54a7_21 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_b84f5c8a54a7_21 (List.replicate 9 .yes) = .clear := by decide
example : check_b84f5c8a54a7_21 (List.replicate 9 .unknown) = .pending := by decide
example : check_b84f5c8a54a7_21 (List.replicate 8 .no) = .wrongCount := by decide

/- 《抚顺市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6d6283741
原文
第二十二条　客运出租汽车驾驶员在营运时，应当遵守下列规定：
（一）衣着整洁、文明礼貌、服务规范、安全行车；
（二）随车携带客运出租汽车营运的道路运输证、从业资格证，按规定放置服务监督卡；
（三）按照合理路线或者乘客要求的路线行驶；
（四）不得固定线路营运或者强行并客，无正当理由不得拒绝载客；
（五）按规定使用计价器，按计价器显示金额收费；开具税务部门监制的专用车费票据；计价器出现故障、失准、显示不全时，不得营运载客；
（六）在乘降站、宾馆、医院等公共场所应按指定地点停车候客，按序排队、顺序
走车，不得离开驾驶座位招揽乘客；
（七）车内无乘客时应当开启空车显示器，夜间应开启标志灯；
（八）不得吸烟、吃零食和接打手机；
（九）不得利用客运出租汽车进行违法犯罪活动，发现乘客有违法犯罪活动，应当及时报告公安部门；
（十）遵守法律、法规和规章以及道路运输管理机构制定的各项服务管理规范。
分项义务 · 「客运出租汽车驾驶员在营运时，应当遵守下列规定：」
-/
def check_b84f5c8a54a7_22 := review .obligation 10
theorem rule_b84f5c8a54a7_22 (xs : List Item) :
    check_b84f5c8a54a7_22 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_b84f5c8a54a7_22 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_b84f5c8a54a7_22 (List.replicate 10 .yes) = .clear := by decide
example : check_b84f5c8a54a7_22 (List.replicate 10 .unknown) = .pending := by decide
example : check_b84f5c8a54a7_22 (List.replicate 9 .no) = .wrongCount := by decide

/- 《抚顺市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019469d68b4577d5
原文
第二条　本条例适用于本市行政区域内居家养老服务及其监督管理工作。
地域和事项 · 「本条例适用于本市行政区域内居家养老服务及其监督管理工作。」
-/
def domain_2adb98857260_2 : Domain := ⟨"辽宁省", "抚顺市", "居家养老服务及其监督管理工作", false⟩
def check_2adb98857260_2 := route domain_2adb98857260_2
theorem rule_2adb98857260_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2adb98857260_2 p c fact other = .included ↔ territory domain_2adb98857260_2 p c ∧
    fact domain_2adb98857260_2.subject = .yes ∧ (domain_2adb98857260_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2adb98857260_2 p c fact other
example : check_2adb98857260_2 "辽宁省" "抚顺市" (fun _ => .yes) .no = .included := by decide
example : check_2adb98857260_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2adb98857260_2 "辽宁省" "抚顺市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《抚顺市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaa79ca0a57
原文
第十七条　排水户申请领取污水排入排水管网许可证应当具备下列条件：
（一）排放口的设置符合排水与污水处理规划的要求；
（二）按照国家有关规定建设相应的预处理设施和水质、水量检测设施；
（三）排放的污水符合国家或者地方规定的有关排放标准；
（四）法律、法规规定的其他条件。
符合前款规定条件的，由排水主管部门核发污水排入排水管网许可证。
分项义务 · 「排水户申请领取污水排入排水管网许可证应当具备下列条件：」
-/
def check_dab99ad0a425_17 := review .obligation 4
theorem rule_dab99ad0a425_17 (xs : List Item) :
    check_dab99ad0a425_17 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_dab99ad0a425_17 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_dab99ad0a425_17 (List.replicate 4 .yes) = .clear := by decide
example : check_dab99ad0a425_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_dab99ad0a425_17 (List.replicate 3 .no) = .wrongCount := by decide

/- 《抚顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d362c93a53416
原文
第二条　本市行政区域内文明行为促进工作，适用本条例。
地域和事项 · 「本市行政区域内文明行为促进工作，适用本条例。」
-/
def domain_87b01219eacf_2 : Domain := ⟨"辽宁省", "抚顺市", "文明行为促进工作", false⟩
def check_87b01219eacf_2 := route domain_87b01219eacf_2
theorem rule_87b01219eacf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_87b01219eacf_2 p c fact other = .included ↔ territory domain_87b01219eacf_2 p c ∧
    fact domain_87b01219eacf_2.subject = .yes ∧ (domain_87b01219eacf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_87b01219eacf_2 p c fact other
example : check_87b01219eacf_2 "辽宁省" "抚顺市" (fun _ => .yes) .no = .included := by decide
example : check_87b01219eacf_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_87b01219eacf_2 "辽宁省" "抚顺市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《抚顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d362c93a53416
原文
第四条　市、县（区）精神文明建设指导委员会统一领导本行政区域内文明行为促进工作。
市、县（区）精神文明建设指导委员会办事机构具体负责组织实施本行政区域内文明行为促进工作，履行下列职责：
（一）拟定相关工作规划和计划；
（二）指导、协调、督促、检查有关单位文明行为促进工作；
（三）组织社会文明风尚行动，开展文明创建活动，总结推广先进经验；
（四）指导、协调新闻媒体开展文明行为促进的宣传和舆论监督；
（五）监督相关单位受理并按照规定办理有关建议和投诉；
（六）其他文明行为促进工作。
市、县（区）应当建立文明行为促进工作联席会议制度，协调解决有关重大问题。
分项义务 · 「市、县（区）精神文明建设指导委员会办事机构具体负责组织实施本行政区域内文明行为促进工作，履行下列职责：」
-/
def check_87b01219eacf_4 := review .obligation 6
theorem rule_87b01219eacf_4 (xs : List Item) :
    check_87b01219eacf_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_87b01219eacf_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_87b01219eacf_4 (List.replicate 6 .yes) = .clear := by decide
example : check_87b01219eacf_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_87b01219eacf_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《抚顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d362c93a53416
原文
第十三条　饲养犬只，应当遵守下列规定：
（一）应当依法取得《养犬登记证》并进行免疫接种，禁止在城市市区内饲养禁养犬；
（二）不在禁止时间段内出户遛犬，携犬只出户应当给犬戴犬牌，由完全民事行为能力人使用不超过1.5米的牵引带牵领或者陪伴牵领，主动避让路人，并及时清除犬粪，不得遗弃犬只；
（三）不得携犬只进入国家机关和企事业单位办公场所、政务便民服务场所、医疗机构（动物诊疗机构除外）、教育教学机构、公共文化服务场所、公共体育场所及公园、广场、商场、超市、酒店、餐厅等人群聚集的公共场所以及其他设有禁令标识的公共场所；
（四）不得携犬只乘坐公共汽车等公共交通工具，携犬只乘坐出租车时，应当征得驾驶人同意；
（五）饲养犬只不得干扰他人正常生活，不得驱使、放任犬只伤害、恐吓他人；
（六）其他法律法规的相关规定。
分项义务 · 「饲养犬只，应当遵守下列规定：」
-/
def check_87b01219eacf_13 := review .obligation 6
theorem rule_87b01219eacf_13 (xs : List Item) :
    check_87b01219eacf_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_87b01219eacf_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_87b01219eacf_13 (List.replicate 6 .yes) = .clear := by decide
example : check_87b01219eacf_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_87b01219eacf_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《抚顺市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6e5f43754
原文
第四条　未成年人保护工作应当遵循下列原则：
（一）优先保障未成年人的合法权益；
（二）尊重未成年人的人格尊严；
（三）适应未成年人身心发展的规律和特点；
（四）尊重和保护少数民族未成年人的民族习惯；
（五）教育和保护相结合。
分项义务 · 「未成年人保护工作应当遵循下列原则：」
-/
def check_010531181eae_4 := review .obligation 5
theorem rule_010531181eae_4 (xs : List Item) :
    check_010531181eae_4 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_010531181eae_4 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_010531181eae_4 (List.replicate 5 .yes) = .clear := by decide
example : check_010531181eae_4 (List.replicate 5 .unknown) = .pending := by decide
example : check_010531181eae_4 (List.replicate 4 .no) = .wrongCount := by decide

/- 《抚顺市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c501821af13d7708ca
原文
第十条　机动车驾驶人停放机动车时，应当遵守下列规定：
（一）将车辆停放在停车泊位内；
（二）按照标识方向或者道路顺行方向停放；
（三）服从管理人员的指挥；
（四）因交通管制、现场管制、突发事件处置、应急抢险等特殊情况需要即时驶离的，应当立即驶离；
（五）法律、法规关于停车管理的其他规定。
机动车驾驶人应当按照公示的收费标准缴纳停车费，无正当理由拒不缴纳或者逃避缴纳停车费的，停车场（位）的管理者可以依法向其催缴。
装载易燃易爆、有毒有害等危险物品的车辆停放应当严格遵守有关法律法规的规定，停放在专用车辆停车场或者县(区)政府有关部门指定的临时停放点，不得占路停放。
分项义务 · 「机动车驾驶人停放机动车时，应当遵守下列规定：」
-/
def check_6ed75a1ca7b4_10 := review .obligation 5
theorem rule_6ed75a1ca7b4_10 (xs : List Item) :
    check_6ed75a1ca7b4_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_6ed75a1ca7b4_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_6ed75a1ca7b4_10 (List.replicate 5 .yes) = .clear := by decide
example : check_6ed75a1ca7b4_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_6ed75a1ca7b4_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《抚顺市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c501821af13d7708ca
原文
第十一条　有下列情形之一的，免收机动车停车费：
（一）在按政府定价收费的停车场（位）停放时间不超过30分钟的车辆；
（二）执行公务的军（警）、消防、救护、抢险车辆；
（三）党政机关、群团组织和法律法规授权的具有公共事务管理职能的机构设置的停车场（位），办公时间对外来办事车辆提供停车服务的；
（四）发生突发性事件时，道路停车泊位经营者按照公安机关交通管理部门的要求，提供免费停车服务的；
（五）在道路停车泊位夜间标注免费时间段内停放车辆的；
（六）法律、法规规定的其他情形。
鼓励对前款规定以外的短时停车实行免费或者低价收费。
列举情形之一 · 「有下列情形之一的，免收机动车停车费：」
-/
def check_6ed75a1ca7b4_11 := review .alternative 6
theorem rule_6ed75a1ca7b4_11 (xs : List Item) :
    check_6ed75a1ca7b4_11 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_6ed75a1ca7b4_11 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_6ed75a1ca7b4_11 (List.replicate 6 .no) = .clear := by decide
example : check_6ed75a1ca7b4_11 (List.replicate 6 .unknown) = .pending := by decide
example : check_6ed75a1ca7b4_11 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《抚顺市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c501821af13d7708ca
原文
第二十七条　占用城市道路、公共场地设置道路停车泊位的，由市住房和城乡建设主管部门会同公安机关交通管理部门核准后，按照相关规定公示并指导经营者施划。
设置道路停车泊位应当符合下列要求：
（一）不影响行人、车辆通行及消防通道安全；
（二）不得占压盲道、绿地、地下消火栓；
（三）符合区域道路停车总量控制要求；
（四）与区域停放车辆供求状况、车辆通行条件和道路承载能力相适应。
公安机关交通管理部门、市住房和城乡建设主管部门应当在各自职责范围内，在道路和人行道设置醒目的相应标志。
分项义务 · 「设置道路停车泊位应当符合下列要求：」
-/
def check_6ed75a1ca7b4_27 := review .obligation 4
theorem rule_6ed75a1ca7b4_27 (xs : List Item) :
    check_6ed75a1ca7b4_27 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_6ed75a1ca7b4_27 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_6ed75a1ca7b4_27 (List.replicate 4 .yes) = .clear := by decide
example : check_6ed75a1ca7b4_27 (List.replicate 4 .unknown) = .pending := by decide
example : check_6ed75a1ca7b4_27 (List.replicate 3 .no) = .wrongCount := by decide

/- 《抚顺市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c501821af13d7708ca
原文
第二十九条　有下列情形之一的，市、县住房和城乡建设主管部门会同公安机关交通管理部门及时调整道路停车泊位的停车时段或者撤除道路停车泊位：
（一）新建或者改建停车场投入使用并可以满足周边二百米范围内停放需求的；
（二）道路停车泊位不符合施划技术标准或者条件的；
（三）经交通影响评价，道路停车泊位影响车辆、行人通行的；
（四）道路需要改建、扩建或者维修、养护的；
（五）市、县人民政府规定需要撤除的。
市、县住房和城乡建设主管部门应当在道路停车泊位撤除10日前向社会公告，停车泊位撤除后由公告作出部门通知道路养护机构恢复道路设施原状。
列举情形之一 · 「有下列情形之一的，市、县住房和城乡建设主管部门会同公安机关交通管理部门及时调整道路停车泊位的停车时段或者撤除道路停车泊位：」
-/
def check_6ed75a1ca7b4_29 := review .alternative 5
theorem rule_6ed75a1ca7b4_29 (xs : List Item) :
    check_6ed75a1ca7b4_29 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_6ed75a1ca7b4_29 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_6ed75a1ca7b4_29 (List.replicate 5 .no) = .clear := by decide
example : check_6ed75a1ca7b4_29 (List.replicate 5 .unknown) = .pending := by decide
example : check_6ed75a1ca7b4_29 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《抚顺市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ecf524c3
原文
第三条　本条例适用于本市行政区域内的丧葬活动、殡仪服务和殡葬管理。
地域和事项 · 「本条例适用于本市行政区域内的丧葬活动、殡仪服务和殡葬管理。」
-/
def domain_7540a8dd8169_3 : Domain := ⟨"辽宁省", "抚顺市", "的丧葬活动、殡仪服务和殡葬管理", false⟩
def check_7540a8dd8169_3 := route domain_7540a8dd8169_3
theorem rule_7540a8dd8169_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7540a8dd8169_3 p c fact other = .included ↔ territory domain_7540a8dd8169_3 p c ∧
    fact domain_7540a8dd8169_3.subject = .yes ∧ (domain_7540a8dd8169_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_7540a8dd8169_3 p c fact other
example : check_7540a8dd8169_3 "辽宁省" "抚顺市" (fun _ => .yes) .no = .included := by decide
example : check_7540a8dd8169_3 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7540a8dd8169_3 "辽宁省" "抚顺市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文
第二条　本条例适用于本市行政区域内的住宅物业管理及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内的住宅物业管理及其监督管理活动。」
-/
def domain_59f22f234ef8_2 : Domain := ⟨"辽宁省", "抚顺市", "的住宅物业管理及其监督管理活动", false⟩
def check_59f22f234ef8_2 := route domain_59f22f234ef8_2
theorem rule_59f22f234ef8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_59f22f234ef8_2 p c fact other = .included ↔ territory domain_59f22f234ef8_2 p c ∧
    fact domain_59f22f234ef8_2.subject = .yes ∧ (domain_59f22f234ef8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_59f22f234ef8_2 p c fact other
example : check_59f22f234ef8_2 "辽宁省" "抚顺市" (fun _ => .yes) .no = .included := by decide
example : check_59f22f234ef8_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_59f22f234ef8_2 "辽宁省" "抚顺市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文
第五十八条　物业管理区域内禁止下列行为：
（一）装修过程中擅自变动房屋建筑主体和承重结构；
（二）侵占、损坏物业的共用部位、共用设施设备；
（三）违法搭建建筑物、构筑物；
（四）擅自改变建筑物及其附属设施用途；
（五）擅自改变房屋外观；
（六）违反规定在建筑物、构筑物上涂写、刻画或者悬挂、张贴宣传品；
（七）堆放易燃、易爆、剧毒或者含有放射性物质的物品，排放有毒、有害物质或者发出超过规定标准的噪声；
（八）侵占、损坏公共绿地及其附属设施；
（九）违反规定倾倒垃圾、污水和杂物，焚烧垃圾；
（十）违反规定停放车辆；
（十一）违反规定摆摊设点、占道经营；
（十二）违反规定饲养宠物、家畜家禽；
（十三）违反规定种植果树、蔬菜；
（十四）占用、堵塞、封闭疏散通道、安全出口和消防通道；
（十五）在建筑的公共门厅、疏散走道、楼梯间、安全出口停放电动自行车或者为电动自行车充电，用电梯轿厢运载电动自行车；
（十六）法律、法规和管理规约禁止的其他行为。
违反前款规定的，业主委员会、物业服务人应当制止。制止无效的，物业服务人、业主委员会应当及时报告有关主管部门。有关主管部门在接到报告后，应当依法予以处理。
分项禁止 · 「物业管理区域内禁止下列行为：」
-/
def check_59f22f234ef8_58 := review .prohibition 16
theorem rule_59f22f234ef8_58 (xs : List Item) :
    check_59f22f234ef8_58 xs = .prohibited ↔ xs.length = 16 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 16 xs
example : check_59f22f234ef8_58 (.yes :: List.replicate 15 .unknown) = .prohibited := by decide
example : check_59f22f234ef8_58 (List.replicate 16 .no) = .clear := by decide
example : check_59f22f234ef8_58 (List.replicate 16 .unknown) = .pending := by decide
example : check_59f22f234ef8_58 (List.replicate 15 .yes) = .wrongCount := by decide

/- 《抚顺市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5d3c017f205f67746612
原文
第二条　本市行政区域内生活垃圾的源头减量、分类投放、分类收集、分类运输、分类处置、资源化利用、设施规划与建设、监督管理等活动，适用本条例。
地域和事项 · 「本市行政区域内生活垃圾的源头减量、分类投放、分类收集、分类运输、分类处置、资源化利用、设施规划与建设、监督管理等活动，适用本条例。」
-/
def domain_5bd3e7a2b4f3_2 : Domain := ⟨"辽宁省", "抚顺市", "生活垃圾的源头减量、分类投放、分类收集、分类运输、分类处置、资源化利用、设施规划与建设、监督管理等活动", false⟩
def check_5bd3e7a2b4f3_2 := route domain_5bd3e7a2b4f3_2
theorem rule_5bd3e7a2b4f3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5bd3e7a2b4f3_2 p c fact other = .included ↔ territory domain_5bd3e7a2b4f3_2 p c ∧
    fact domain_5bd3e7a2b4f3_2.subject = .yes ∧ (domain_5bd3e7a2b4f3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5bd3e7a2b4f3_2 p c fact other
example : check_5bd3e7a2b4f3_2 "辽宁省" "抚顺市" (fun _ => .yes) .no = .included := by decide
example : check_5bd3e7a2b4f3_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5bd3e7a2b4f3_2 "辽宁省" "抚顺市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《抚顺市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5d3c017f205f67746612
原文
第十七条　县（区）人民政府有关部门在农村生活垃圾分类减量减排及资源化利用工作中应当履行下列职责：
（一）住房和城乡建设部门制定本区域内农村生活垃圾分类减量减排及资源化利用专项工作计划；
（二）商务部门合理布局收购网点，支持、引导市场主体参与可回收垃圾的回收利用；
（三）绩效部门建立农村生活垃圾分类减量减排及资源化利用综合考核制度，纳入本行政区域绩效考评体系。
分项义务 · 「县（区）人民政府有关部门在农村生活垃圾分类减量减排及资源化利用工作中应当履行下列职责：」
-/
def check_5bd3e7a2b4f3_17 := review .obligation 3
theorem rule_5bd3e7a2b4f3_17 (xs : List Item) :
    check_5bd3e7a2b4f3_17 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_5bd3e7a2b4f3_17 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_5bd3e7a2b4f3_17 (List.replicate 3 .yes) = .clear := by decide
example : check_5bd3e7a2b4f3_17 (List.replicate 3 .unknown) = .pending := by decide
example : check_5bd3e7a2b4f3_17 (List.replicate 2 .no) = .wrongCount := by decide

/- 《抚顺市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5d3c017f205f67746612
原文
第二十二条　生活垃圾分类管理责任人应当履行下列职责：
（一）建立责任区生活垃圾分类日常管理制度，并公告不同种类生活垃圾的投放时间、投放地点、投放方式等；
(二)按照规定设置生活垃圾收集容器，单独收集厨余垃圾，保持生活垃圾收集容器整洁完好、标识统一；
（三）按照环保、消防等有关规定设置家具、废旧电器等体积大、整体性强，或者需要拆分再处理的大件垃圾投放区域；
（四）开展生活垃圾分类知识宣传，对责任区生活垃圾分类活动进行指导；
（五）监督责任区生活垃圾分类投放，发现生活垃圾投放不符合分类标准的，可以要求投放人按照标准进行分拣后再行投放；投放人不按标准分拣的，可以拒绝其投放，并及时报告所在地县（区）住房和城乡建设部门；
（六）制止翻拣或者混合已分类投放的生活垃圾的行为；
（七）法律、法规和规章规定的其他职责。
分项义务 · 「生活垃圾分类管理责任人应当履行下列职责：」
-/
def check_5bd3e7a2b4f3_22 := review .obligation 7
theorem rule_5bd3e7a2b4f3_22 (xs : List Item) :
    check_5bd3e7a2b4f3_22 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_5bd3e7a2b4f3_22 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_5bd3e7a2b4f3_22 (List.replicate 7 .yes) = .clear := by decide
example : check_5bd3e7a2b4f3_22 (List.replicate 7 .unknown) = .pending := by decide
example : check_5bd3e7a2b4f3_22 (List.replicate 6 .no) = .wrongCount := by decide

/- 《抚顺市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5d3c017f205f67746612
原文
第二十八条　从事生活垃圾分类处置的单位，应当遵守下列规定：
（一）按照规定配置处理设施以及相应的管理人员；
（二）按照规定接收并分类处置生活垃圾，处置过程中产生的污水、废气、残渣等污染物，应当符合国家、省和本市有关污染物排放标准；
（三）定期进行水、气、噪声、土壤等环境影响监测，对废水、废气、废渣、噪声以及周边土壤污染等进行处理，并按照规定进行环境修复，防止污染周边环境；
（四）国家、省和本市的其他规定。
分项义务 · 「从事生活垃圾分类处置的单位，应当遵守下列规定：」
-/
def check_5bd3e7a2b4f3_28 := review .obligation 4
theorem rule_5bd3e7a2b4f3_28 (xs : List Item) :
    check_5bd3e7a2b4f3_28 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_5bd3e7a2b4f3_28 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_5bd3e7a2b4f3_28 (List.replicate 4 .yes) = .clear := by decide
example : check_5bd3e7a2b4f3_28 (List.replicate 4 .unknown) = .pending := by decide
example : check_5bd3e7a2b4f3_28 (List.replicate 3 .no) = .wrongCount := by decide

/- 《抚顺市矿山地质环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe511c3f73
原文
第八条　矿山地质环境保护与治理规划应当包括下列内容：
（一）矿山地质环境现状及发展趋势；
（二）矿山地质环境保护与治理的原则、目标与主要任务；
（三）矿山地质环境保护与治理规划分区；
（四）矿山地质环境治理的重点工程；
（五）规划实施的保障措施。
分项义务 · 「矿山地质环境保护与治理规划应当包括下列内容：」
-/
def check_c77d50ab62f6_8 := review .obligation 5
theorem rule_c77d50ab62f6_8 (xs : List Item) :
    check_c77d50ab62f6_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c77d50ab62f6_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c77d50ab62f6_8 (List.replicate 5 .yes) = .clear := by decide
example : check_c77d50ab62f6_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_c77d50ab62f6_8 (List.replicate 4 .no) = .wrongCount := by decide

/- 《抚顺市矿山地质环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe511c3f73
原文
第十条　矿山地质环境保护与综合治理方案应当包括下列内容：
（一）矿山的基本情况；
（二）矿山地质环境影响评估；
（三）矿山地质环境保护与治理目标；
（四）治理措施与进度安排；
（五）安全保障及突发事件应对措施；
（六）矿山地质环境保护与治理损益分析。
分项义务 · 「矿山地质环境保护与综合治理方案应当包括下列内容：」
-/
def check_c77d50ab62f6_10 := review .obligation 6
theorem rule_c77d50ab62f6_10 (xs : List Item) :
    check_c77d50ab62f6_10 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c77d50ab62f6_10 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c77d50ab62f6_10 (List.replicate 6 .yes) = .clear := by decide
example : check_c77d50ab62f6_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_c77d50ab62f6_10 (List.replicate 5 .no) = .wrongCount := by decide

/- 《抚顺市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae709f7226e1
原文
第十三条　保护责任人应当履行下列职责：
（一）开展日常保养、维护；
（二）采取防火、防盗、防汛、防雷等安全措施，发现安全隐患或者发生突发事件，立即报告并采取相应抢救保护措施；
（三）配合有关部门进行日常监测、定期开展消防安全演练、监督检查、维修保养、宣传教育等工作；
（四）法律、法规规定的其他职责。
分项义务 · 「保护责任人应当履行下列职责：」
-/
def check_b828ce1a951d_13 := review .obligation 4
theorem rule_b828ce1a951d_13 (xs : List Item) :
    check_b828ce1a951d_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b828ce1a951d_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b828ce1a951d_13 (List.replicate 4 .yes) = .clear := by decide
example : check_b828ce1a951d_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_b828ce1a951d_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《抚顺市职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae74387a7c91
原文
第二条　本市行政区域内与企业（含互联网平台企业和互联网平台用工合作企业）、个体经济组织、民办非企业单位、国家机关、事业单位和社会团体等组织（以下统称用人单位）建立劳动关系的职工的劳动权益保障，适用本条例。
地域和事项 · 「本市行政区域内与企业（含互联网平台企业和互联网平台用工合作企业）、个体经济组织、民办非企业单位、国家机关、事业单位和社会团体等组织（以下统称用人单位）建立劳动关系的职工的劳动权益保障，适用本条例。」
-/
def domain_429bfc4bafa0_2 : Domain := ⟨"辽宁省", "抚顺市", "与企业（含互联网平台企业和互联网平台用工合作企业）、个体经济组织、民办非企业单位、国家机关、事业单位和社会团体等组织（以下统称用人单位）建立劳动关系的职工的劳动权益保障", false⟩
def check_429bfc4bafa0_2 := route domain_429bfc4bafa0_2
theorem rule_429bfc4bafa0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_429bfc4bafa0_2 p c fact other = .included ↔ territory domain_429bfc4bafa0_2 p c ∧
    fact domain_429bfc4bafa0_2.subject = .yes ∧ (domain_429bfc4bafa0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_429bfc4bafa0_2 p c fact other
example : check_429bfc4bafa0_2 "辽宁省" "抚顺市" (fun _ => .yes) .no = .included := by decide
example : check_429bfc4bafa0_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_429bfc4bafa0_2 "辽宁省" "抚顺市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《抚顺市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801566342d1
原文
第三条　本条例适用于本市行政区域内非税收入管理。
地域和事项 · 「本条例适用于本市行政区域内非税收入管理。」
-/
def domain_4b58b5f2d0f0_3 : Domain := ⟨"辽宁省", "抚顺市", "非税收入管理", false⟩
def check_4b58b5f2d0f0_3 := route domain_4b58b5f2d0f0_3
theorem rule_4b58b5f2d0f0_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4b58b5f2d0f0_3 p c fact other = .included ↔ territory domain_4b58b5f2d0f0_3 p c ∧
    fact domain_4b58b5f2d0f0_3.subject = .yes ∧ (domain_4b58b5f2d0f0_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_4b58b5f2d0f0_3 p c fact other
example : check_4b58b5f2d0f0_3 "辽宁省" "抚顺市" (fun _ => .yes) .no = .included := by decide
example : check_4b58b5f2d0f0_3 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4b58b5f2d0f0_3 "辽宁省" "抚顺市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《抚顺市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801566342d1
原文
第二十三条　任何单位和个人不得实施下列行为：
（一）转让、出借、串用、代开非税收入票据；
（二）私自印制、伪造、涂改、买卖非税收入票据；
（三）使用非法票据或者不按照规定开具非税收入票据；
（四）违法销毁非税收入票据；
（五）其他违反非税收入票据管理规定的行为。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_4b58b5f2d0f0_23 := review .prohibition 5
theorem rule_4b58b5f2d0f0_23 (xs : List Item) :
    check_4b58b5f2d0f0_23 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_4b58b5f2d0f0_23 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_4b58b5f2d0f0_23 (List.replicate 5 .no) = .clear := by decide
example : check_4b58b5f2d0f0_23 (List.replicate 5 .unknown) = .pending := by decide
example : check_4b58b5f2d0f0_23 (List.replicate 4 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
