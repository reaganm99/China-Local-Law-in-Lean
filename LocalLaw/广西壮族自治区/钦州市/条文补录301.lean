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

/- 《钦州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017dfb08c3d204e4
原文
第二十三条　绿化管理责任人应当履行下列职责：
（一）按照绿化养护的相关标准和技术规范实施浇灌、施肥、修剪、有害生物防治、绿化设施日常维护等，植物枯死的及时予以补植，并做好绿化废弃物的处置；
（二）每年台风来临前应当完成管辖范围内树木的修剪和加固工作，并及时处理台风造成的树木倒伏、倾斜和断枝等；
（三）建立安全检查制度，避免树木妨碍交通，危害建筑物、设施和人身安全；
（四）加强巡查，发现损害绿化行为的，及时劝阻、制止或者报告绿化主管部门；
（五）其他法定和约定的义务。
绿化主管部门应当对绿化管理责任人履行管理养护责任情况进行监督，并给予技术指导。
分项义务 · 「绿化管理责任人应当履行下列职责：」
-/
def check_e36e2f459f74_23 := review .obligation 5
theorem rule_e36e2f459f74_23 (xs : List Item) :
    check_e36e2f459f74_23 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_e36e2f459f74_23 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_e36e2f459f74_23 (List.replicate 5 .yes) = .clear := by decide
example : check_e36e2f459f74_23 (List.replicate 5 .unknown) = .pending := by decide
example : check_e36e2f459f74_23 (List.replicate 4 .no) = .wrongCount := by decide

/- 《钦州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e672e130431
原文
第二条　本市行政区域内传统村落的保护与利用，适用本条例。
地域和事项 · 「本市行政区域内传统村落的保护与利用，适用本条例。」
-/
def domain_7e4f1afb9755_2 : Domain := ⟨"广西壮族自治区", "钦州市", "传统村落的保护与利用", false⟩
def check_7e4f1afb9755_2 := route domain_7e4f1afb9755_2
theorem rule_7e4f1afb9755_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7e4f1afb9755_2 p c fact other = .included ↔ territory domain_7e4f1afb9755_2 p c ∧
    fact domain_7e4f1afb9755_2.subject = .yes ∧ (domain_7e4f1afb9755_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7e4f1afb9755_2 p c fact other
example : check_7e4f1afb9755_2 "广西壮族自治区" "钦州市" (fun _ => .yes) .no = .included := by decide
example : check_7e4f1afb9755_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7e4f1afb9755_2 "广西壮族自治区" "钦州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《钦州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e672e130431
原文
第七条　传统村落所在地镇人民政府、街道办事处应当依法做好本行政区域内传统村落保护与利用的相关工作，履行下列职责：
（一）组织宣传传统村落保护与利用的有关法律法规和知识；
（二）参与传统村落保护发展规划的编制并组织实施；
（三）组织开展对有损毁危险的传统建筑和不符合传统村落整体风貌的建（构）筑物的调查登记；
（四）协助有关部门做好传统村落民风民俗等历史文化遗产的收集、整理、研究和推介等工作；
（五）落实消防安全相关措施，协助有关部门做好白蚁防治、地质灾害防治等工作；
（六）指导、督促村（居）民委员会做好传统村落保护与利用工作；
（七）依法制止违反传统村落保护与利用有关规定的行为；
（八）做好传统村落保护与利用的其他工作。
分项义务 · 「传统村落所在地镇人民政府、街道办事处应当依法做好本行政区域内传统村落保护与利用的相关工作，履行下列职责：」
-/
def check_7e4f1afb9755_7 := review .obligation 8
theorem rule_7e4f1afb9755_7 (xs : List Item) :
    check_7e4f1afb9755_7 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_7e4f1afb9755_7 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_7e4f1afb9755_7 (List.replicate 8 .yes) = .clear := by decide
example : check_7e4f1afb9755_7 (List.replicate 8 .unknown) = .pending := by decide
example : check_7e4f1afb9755_7 (List.replicate 7 .no) = .wrongCount := by decide

/- 《钦州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e672e130431
原文
第十七条　传统村落核心保护区的保护应当遵守下列规定：
（一）保持村落的传统格局、传统风貌、传统文化和自然景观的整体协调和衔接；
（二）传统建筑应当完整保留，对传统建筑进行保护性维修和功能利用时不得改建或者拆除，确需拆除重建的，应当在原址上按照原建筑风格和规模进行；
（三）对与传统风貌不协调的建筑应当进行整治和重新装饰，严格控制高度、造型与色彩。
分项义务 · 「传统村落核心保护区的保护应当遵守下列规定：」
-/
def check_7e4f1afb9755_17 := review .obligation 3
theorem rule_7e4f1afb9755_17 (xs : List Item) :
    check_7e4f1afb9755_17 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_7e4f1afb9755_17 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_7e4f1afb9755_17 (List.replicate 3 .yes) = .clear := by decide
example : check_7e4f1afb9755_17 (List.replicate 3 .unknown) = .pending := by decide
example : check_7e4f1afb9755_17 (List.replicate 2 .no) = .wrongCount := by decide

/- 《钦州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0826802d2ae3
原文
第二十一条　车辆停放者在公共停车场、经营性专用停车场停放车辆应当遵守下列规定：
（一）遵守停车场管理制度，服从管理人员的引导，按照场内交通标志、标线有序行驶和停放车辆，不得逆向行驶或者逆向、压线、跨线停车；
（二）按照规定或者约定支付停车费；
（三）不得损坏停车场设施、设备等；
（四）肢体残疾人驾驶或者乘坐的机动车以外的机动车不得占用无障碍停车泊位；
（五）非新能源汽车不得占用新能源汽车专用充能停车泊位；
（六）不得停放装载有易燃、易爆、有毒、有害等危险物品或者其他违禁物品的车辆；
（七）法律、法规规定的其他事项。
分项义务 · 「车辆停放者在公共停车场、经营性专用停车场停放车辆应当遵守下列规定：」
-/
def check_4110ab6fce75_21 := review .obligation 7
theorem rule_4110ab6fce75_21 (xs : List Item) :
    check_4110ab6fce75_21 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_4110ab6fce75_21 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_4110ab6fce75_21 (List.replicate 7 .yes) = .clear := by decide
example : check_4110ab6fce75_21 (List.replicate 7 .unknown) = .pending := by decide
example : check_4110ab6fce75_21 (List.replicate 6 .no) = .wrongCount := by decide

/- 《钦州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0826802d2ae3
原文
第二十八条　道路停车泊位经营者应当遵守下列规定：
（一）工作人员佩戴统一标识和工作牌证；
（二）确保停车设施、设备的正常运行；
（三）按照公示的停车种类提供停车服务；
（四）严格执行价格主管部门核定的计费时段、计费方式和收费标准；
（五）建立健全安全管理制度，对车辆停放秩序和安全进行管理；发生火情、交通事故以及治安、刑事案件等紧急情况时，采取应急措施并及时向消防救援机构、公安机关等有关部门报告；
（六）按照智能化管理规定，向停车信息管理和服务系统上传停车泊位实时变化等相关信息；
（七）法律、法规规定的其他事项。
分项义务 · 「道路停车泊位经营者应当遵守下列规定：」
-/
def check_4110ab6fce75_28 := review .obligation 7
theorem rule_4110ab6fce75_28 (xs : List Item) :
    check_4110ab6fce75_28 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_4110ab6fce75_28 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_4110ab6fce75_28 (List.replicate 7 .yes) = .clear := by decide
example : check_4110ab6fce75_28 (List.replicate 7 .unknown) = .pending := by decide
example : check_4110ab6fce75_28 (List.replicate 6 .no) = .wrongCount := by decide

/- 《钦州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847a78233f3683
原文
第二条　本市行政区域内农贸市场的规划、建设、经营和监督管理等活动，适用本条例。
地域和事项 · 「本市行政区域内农贸市场的规划、建设、经营和监督管理等活动，适用本条例。」
-/
def domain_9e8259f8f749_2 : Domain := ⟨"广西壮族自治区", "钦州市", "农贸市场的规划、建设、经营和监督管理等活动", false⟩
def check_9e8259f8f749_2 := route domain_9e8259f8f749_2
theorem rule_9e8259f8f749_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9e8259f8f749_2 p c fact other = .included ↔ territory domain_9e8259f8f749_2 p c ∧
    fact domain_9e8259f8f749_2.subject = .yes ∧ (domain_9e8259f8f749_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9e8259f8f749_2 p c fact other
example : check_9e8259f8f749_2 "广西壮族自治区" "钦州市" (fun _ => .yes) .no = .included := by decide
example : check_9e8259f8f749_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9e8259f8f749_2 "广西壮族自治区" "钦州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《钦州市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198caea4fd23b18
原文
第十六条　养犬人携带犬只外出时，应当遵守下列规定：
（一）由完全民事行为能力人使用长度不超过1.5米的犬绳（链）牵引或者将犬只装入犬笼（袋）；
（二）携带养犬登记证或者为犬只佩戴犬牌；
（三）在公共楼道、电梯以及其他狭窄空间或者人员密集场所为犬只佩戴嘴套、爪套，怀抱犬只或者采取其他安全措施；
（四）乘坐出租汽车的，应当经驾驶人、同乘人员同意；
（五）主动避让他人，防止犬只攻击行为；
（六）及时清除犬只排泄物；
（七）法律、法规的其他规定。
分项义务 · 「养犬人携带犬只外出时，应当遵守下列规定：」
-/
def check_ac45902f3a66_16 := review .obligation 7
theorem rule_ac45902f3a66_16 (xs : List Item) :
    check_ac45902f3a66_16 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_ac45902f3a66_16 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_ac45902f3a66_16 (List.replicate 7 .yes) = .clear := by decide
example : check_ac45902f3a66_16 (List.replicate 7 .unknown) = .pending := by decide
example : check_ac45902f3a66_16 (List.replicate 6 .no) = .wrongCount := by decide

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文
第十条　城市市容和环境卫生责任区的责任人应当履行下列义务：
（一）按照规定配备环境卫生设施，并保持完好；
（二）保持责任区内整洁；
（三）劝说、制止责任区内违反城市市容和环境卫生管理规定的行为，劝说、制止无效的，及时报告市容和环境卫生行政主管部门或者有关部门；
（四）法律、法规规定的其他城市市容和环境卫生义务。
分项义务 · 「城市市容和环境卫生责任区的责任人应当履行下列义务：」
-/
def check_b837ab368e97_10 := review .obligation 4
theorem rule_b837ab368e97_10 (xs : List Item) :
    check_b837ab368e97_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b837ab368e97_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b837ab368e97_10 (List.replicate 4 .yes) = .clear := by decide
example : check_b837ab368e97_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_b837ab368e97_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《钦州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c475dd18c0d2e
原文
第二条　本市行政区域内适用和参照《中华人民共和国公务员法》管理其工作人员的单位履行职责的绩效管理，适用本条例。
本条例所称绩效管理，是指根据本行政区域的发展目标和部门职责设定绩效目标，实施日常监督管理，并对目标完成情况和实际效果进行考核评价。
地域和事项 · 「本市行政区域内适用和参照《中华人民共和国公务员法》管理其工作人员的单位履行职责的绩效管理，适用本条例。」
-/
def domain_92d9d18e5196_2 : Domain := ⟨"广西壮族自治区", "钦州市", "适用和参照《中华人民共和国公务员法》管理其工作人员的单位履行职责的绩效管理", false⟩
def check_92d9d18e5196_2 := route domain_92d9d18e5196_2
theorem rule_92d9d18e5196_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_92d9d18e5196_2 p c fact other = .included ↔ territory domain_92d9d18e5196_2 p c ∧
    fact domain_92d9d18e5196_2.subject = .yes ∧ (domain_92d9d18e5196_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_92d9d18e5196_2 p c fact other
example : check_92d9d18e5196_2 "广西壮族自治区" "钦州市" (fun _ => .yes) .no = .included := by decide
example : check_92d9d18e5196_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_92d9d18e5196_2 "广西壮族自治区" "钦州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《钦州市青年水闸东西干渠管理利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa05f7a10697
原文
第八条　青年水闸东西干渠管理范围、保护范围的划定应当遵循下列原则：
（一）青年水闸东西干渠渠道有边坡脚的，渠道左右外边坡脚线之间为管理范围；无边坡脚的，其管理范围根据青年水闸东西干渠渠道工程以及附属土地的实际情况确定；
（二）青年水闸东西干渠的保护范围，在管理范围的外缘线向外延伸，具体边界根据青年水闸东西干渠保护管理功能的需要，并结合青年水闸东西干渠建设规划控制实际确定。
分项义务 · 「青年水闸东西干渠管理范围、保护范围的划定应当遵循下列原则：」
-/
def check_47ceeebc13d5_8 := review .obligation 2
theorem rule_47ceeebc13d5_8 (xs : List Item) :
    check_47ceeebc13d5_8 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_47ceeebc13d5_8 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_47ceeebc13d5_8 (List.replicate 2 .yes) = .clear := by decide
example : check_47ceeebc13d5_8 (List.replicate 2 .unknown) = .pending := by decide
example : check_47ceeebc13d5_8 (List.replicate 1 .no) = .wrongCount := by decide

/- 《钦州市青年水闸东西干渠管理利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa05f7a10697
原文
第二十五条　青年水闸东西干渠的生态景观和休闲娱乐等配套设施建设和设置应当符合下列要求：
（一）花架、亭榭、回廊等景观休闲设施，应当突出文化内涵，讲求文化品位，注重艺术效果；
（二）公共停车场、公共厕所、果皮箱、园灯、园椅、健身器材等设施应当按照公园相关设计规范设置；
（三）茶座、咖啡厅、小卖部等商业服务设施应当统一规划，控制规模。
分项义务 · 「青年水闸东西干渠的生态景观和休闲娱乐等配套设施建设和设置应当符合下列要求：」
-/
def check_47ceeebc13d5_25 := review .obligation 3
theorem rule_47ceeebc13d5_25 (xs : List Item) :
    check_47ceeebc13d5_25 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_47ceeebc13d5_25 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_47ceeebc13d5_25 (List.replicate 3 .yes) = .clear := by decide
example : check_47ceeebc13d5_25 (List.replicate 3 .unknown) = .pending := by decide
example : check_47ceeebc13d5_25 (List.replicate 2 .no) = .wrongCount := by decide

/- 《钦州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166536c692d03e3
原文
第二条　在本市行政区域内保护和管理饮用水水源，防治饮用水水源污染和其他公害，适用本条例。
地域和事项 · 「在本市行政区域内保护和管理饮用水水源，防治饮用水水源污染和其他公害，适用本条例。」
-/
def domain_6f5d7de4f754_2 : Domain := ⟨"广西壮族自治区", "钦州市", "保护和管理饮用水水源，防治饮用水水源污染和其他公害", false⟩
def check_6f5d7de4f754_2 := route domain_6f5d7de4f754_2
theorem rule_6f5d7de4f754_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6f5d7de4f754_2 p c fact other = .included ↔ territory domain_6f5d7de4f754_2 p c ∧
    fact domain_6f5d7de4f754_2.subject = .yes ∧ (domain_6f5d7de4f754_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6f5d7de4f754_2 p c fact other
example : check_6f5d7de4f754_2 "广西壮族自治区" "钦州市" (fun _ => .yes) .no = .included := by decide
example : check_6f5d7de4f754_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6f5d7de4f754_2 "广西壮族自治区" "钦州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《钦州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166536c692d03e3
原文
第十二条　在地表水饮用水水源一级保护区内，除遵守相关法律、法规的规定外，还禁止下列行为：
（一）养殖畜禽；
（二）新建、改建、扩建与供水设施和保护水源无关的建设项目或者设施。
在地表水饮用水水源一级保护区内已建成的与供水设施和保护水源无关的建设项目和设施，由县级以上人民政府责令限期拆除或者关闭。
分项禁止 · 「在地表水饮用水水源一级保护区内，除遵守相关法律、法规的规定外，还禁止下列行为：」
-/
def check_6f5d7de4f754_12 := review .prohibition 2
theorem rule_6f5d7de4f754_12 (xs : List Item) :
    check_6f5d7de4f754_12 xs = .prohibited ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 2 xs
example : check_6f5d7de4f754_12 (.yes :: List.replicate 1 .unknown) = .prohibited := by decide
example : check_6f5d7de4f754_12 (List.replicate 2 .no) = .clear := by decide
example : check_6f5d7de4f754_12 (List.replicate 2 .unknown) = .pending := by decide
example : check_6f5d7de4f754_12 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《钦州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166536c692d03e3
原文
第十六条　在农村饮用水水源保护范围内，除遵守法律、法规的规定外，还禁止下列行为：
（一）修建渗水厕所、渗水粪坑、排污明渠；
（二）新种植速生桉等轮伐期不足十年的用材林；
（三）采砂、采矿、冶炼；
（四）其他污染农村饮用水水源的行为。
违反前款规定的，所在地村民委员会、居民委员会可以要求立即停止违法行为，消除危害，并可以向当地人民政府和有关主管部门报告。当地人民政府和有关主管部门接到报告或者发现违反前款规定的行为，应当及时采取措施予以处理。
分项禁止 · 「在农村饮用水水源保护范围内，除遵守法律、法规的规定外，还禁止下列行为：」
-/
def check_6f5d7de4f754_16 := review .prohibition 4
theorem rule_6f5d7de4f754_16 (xs : List Item) :
    check_6f5d7de4f754_16 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_6f5d7de4f754_16 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_6f5d7de4f754_16 (List.replicate 4 .no) = .clear := by decide
example : check_6f5d7de4f754_16 (List.replicate 4 .unknown) = .pending := by decide
example : check_6f5d7de4f754_16 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《钦州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166536c692d03e3
原文
第二十三条　市、县（区）人民政府应当建立由环境保护、水行政、财政、国土资源、住房和城乡建设、市政管理、农业、林业、卫生、水产、畜牧等主管部门组成的饮用水水源保护联席会议制度，定期召开工作联席会议，履行下列职责：
（一）研究制订饮用水水源保护工作的规划、计划；
（二）协调解决饮用水水源保护工作的重大问题；
（三）组织、协调和督促各部门开展饮用水水源保护工作；
（四）研究决定开展联合执法相关工作；
（五）研究部署饮用水水源保护的其他工作。
饮用水水源保护工作联席会议日常机构设在同级人民政府环境保护主管部门。
分项义务 · 「市、县（区）人民政府应当建立由环境保护、水行政、财政、国土资源、住房和城乡建设、市政管理、农业、林业、卫生、水产、畜牧等主管部门组成的饮用水水源保护联席会议制度，定期召开工作联席会议，履行下列职责：」
-/
def check_6f5d7de4f754_23 := review .obligation 5
theorem rule_6f5d7de4f754_23 (xs : List Item) :
    check_6f5d7de4f754_23 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_6f5d7de4f754_23 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_6f5d7de4f754_23 (List.replicate 5 .yes) = .clear := by decide
example : check_6f5d7de4f754_23 (List.replicate 5 .unknown) = .pending := by decide
example : check_6f5d7de4f754_23 (List.replicate 4 .no) = .wrongCount := by decide

end LocalLaw.Supplement
