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

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文
第六十五条　有下列情形之一的，市人民代表大会常务委员会应当组织对地方性法规进行清理：
（一）全国人民代表大会常务委员会、国务院和省人民代表大会常务委员会明确要求进行清理的；
（二）法律、行政法规和省地方性法规制定、修改或者废止后，地方性法规与其不一致的；
（三）因经济社会发展、重大政策调整，地方性法规存在明显不适应的；
（四）地方性法规之间对同一事项规定不一致或者不协调的；
（五）其他需要进行清理的情形。
对现行有效的地方性法规进行清理，可以采用集中修改或者废止的方式，对多件地方性法规一并提出修改案或者废止案。
法规清理具体工作由市人民代表大会常务委员会法制工作机构负责实施。
列举情形之一 · 「有下列情形之一的，市人民代表大会常务委员会应当组织对地方性法规进行清理：」
-/
def check_7ec78885903d_65 := review .alternative 5
theorem rule_7ec78885903d_65 (xs : List Item) :
    check_7ec78885903d_65 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_7ec78885903d_65 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_7ec78885903d_65 (List.replicate 5 .no) = .clear := by decide
example : check_7ec78885903d_65 (List.replicate 5 .unknown) = .pending := by decide
example : check_7ec78885903d_65 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《铁岭市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b3d3fe702973
原文
第十九条　停车设施经营者应当遵守下列规定：
（一）在停车设施入口处显著位置设置停车场标志和公示牌，公示牌应当标明停车场名称、开放时间、定价方式、收费单位、收费依据、收费标准、泊位数量、免收停车费情况、服务电话和投诉举报电话；
（二）制定并落实经营服务、车辆停放、安全保障等管理制度和突发事件应急预案；
（三）保证停车设施正常使用，保持停车设施内交通标志、标线清晰、准确、醒目和完好；
（四）配备相应的工作人员，维护停车秩序，协助疏导停车设施出入口的交通；
（五）法律、法规的其他规定。
军车（含武警部队车辆）和执行公务时的警车、消防车、救护车、工程抢险车等车辆，免收停车费。
应当保证肢体残疾人驾驶或者乘坐机动车使用无障碍停车位，并免收停车费。
分项义务 · 「停车设施经营者应当遵守下列规定：」
-/
def check_b2fa615ae99b_19 := review .obligation 5
theorem rule_b2fa615ae99b_19 (xs : List Item) :
    check_b2fa615ae99b_19 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b2fa615ae99b_19 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b2fa615ae99b_19 (List.replicate 5 .yes) = .clear := by decide
example : check_b2fa615ae99b_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_b2fa615ae99b_19 (List.replicate 4 .no) = .wrongCount := by decide

/- 《铁岭市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b3d3fe702973
原文
第二十二条　任何单位、个人不得从事下列行为：
（一）擅自在城市道路范围内和城市道路红线与建筑红线之间、广场等公共区域施划停车泊位；
（二）擅自撤除道路停车泊位和公共停车泊位；
（三）擅自在道路停车泊位、公共停车泊位设置地桩、地锁以及放置其他障碍物圈占停车泊位；
（四）擅自占用道路停车泊位、公共停车泊位摆摊设点、堆放物品及从事二手机动车经营以及洗车、修车等经营性活动；
（五）擅自占用道路停车泊位、公共停车泊位从事广告宣传活动；
（六）擅自利用公共免费停车场、停车泊位收取停车费；
（七）在停车设施、设备上涂抹、刻划或者张贴悬挂广告、招牌、标语；
（八）遮挡停车设施、设备；
（九）损坏停车设施、设备；
（十）法律、法规禁止的其他行为。
分项禁止 · 「任何单位、个人不得从事下列行为：」
-/
def check_b2fa615ae99b_22 := review .prohibition 10
theorem rule_b2fa615ae99b_22 (xs : List Item) :
    check_b2fa615ae99b_22 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_b2fa615ae99b_22 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_b2fa615ae99b_22 (List.replicate 10 .no) = .clear := by decide
example : check_b2fa615ae99b_22 (List.replicate 10 .unknown) = .pending := by decide
example : check_b2fa615ae99b_22 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《铁岭市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b3d3fe702973
原文
第二十五条　机动车驾驶人在停车场停车时，应当遵守下列规定：
（一）遵守停车场管理制度，服从停车场工作人员的引导，按指引有序停车，不得占用消防通道和公共通道；
（二）除肢体残疾人驾驶或者乘坐的机动车和法律、法规规定可以使用无障碍停车位的机动车以外的其他机动车，不得占用无障碍停车位；
（三）不得占用非机动车停车点；
（四）在经营性停车场停车的，按照规定支付停车费；
（五）非新能源汽车、不充电的新能源汽车不得占用配备有充电设备的泊位停车；
（六）法律、法规规定的其他事项。
分项义务 · 「机动车驾驶人在停车场停车时，应当遵守下列规定：」
-/
def check_b2fa615ae99b_25 := review .obligation 6
theorem rule_b2fa615ae99b_25 (xs : List Item) :
    check_b2fa615ae99b_25 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b2fa615ae99b_25 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b2fa615ae99b_25 (List.replicate 6 .yes) = .clear := by decide
example : check_b2fa615ae99b_25 (List.replicate 6 .unknown) = .pending := by decide
example : check_b2fa615ae99b_25 (List.replicate 5 .no) = .wrongCount := by decide

/- 《铁岭市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b3d3fe702973
原文
第二十六条　机动车驾驶人在公共停车泊位、道路停车泊位停车，应当遵守下列规定：
（一）在允许时段停车；
（二）在停车泊位标线内停车；
（三）按照箭头标识指示的方向停车；
（四）按照停车泊位设计车型停车；
（五）因交通管制、突发事件处置、应急抢险等需要立即驶离的，应当立即驶离；
（六）法律、法规规定的其他事项。
分项义务 · 「机动车驾驶人在公共停车泊位、道路停车泊位停车，应当遵守下列规定：」
-/
def check_b2fa615ae99b_26 := review .obligation 6
theorem rule_b2fa615ae99b_26 (xs : List Item) :
    check_b2fa615ae99b_26 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b2fa615ae99b_26 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b2fa615ae99b_26 (List.replicate 6 .yes) = .clear := by decide
example : check_b2fa615ae99b_26 (List.replicate 6 .unknown) = .pending := by decide
example : check_b2fa615ae99b_26 (List.replicate 5 .no) = .wrongCount := by decide

/- 《铁岭市新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d70fc9b847fb4
原文
第二条　本条例适用于本市行政区域内新能源的调查、规划、开发、建设、利用、储存及其管理等活动。
本条例所称新能源，是指风能、太阳能、氢能、生物质能等能源。
地域和事项 · 「本条例适用于本市行政区域内新能源的调查、规划、开发、建设、利用、储存及其管理等活动。」
-/
def domain_4799a4c8793f_2 : Domain := ⟨"辽宁省", "铁岭市", "新能源的调查、规划、开发、建设、利用、储存及其管理等活动", false⟩
def check_4799a4c8793f_2 := route domain_4799a4c8793f_2
theorem rule_4799a4c8793f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4799a4c8793f_2 p c fact other = .included ↔ territory domain_4799a4c8793f_2 p c ∧
    fact domain_4799a4c8793f_2.subject = .yes ∧ (domain_4799a4c8793f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4799a4c8793f_2 p c fact other
example : check_4799a4c8793f_2 "辽宁省" "铁岭市" (fun _ => .yes) .no = .included := by decide
example : check_4799a4c8793f_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4799a4c8793f_2 "辽宁省" "铁岭市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《铁岭市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba853dcca109a
原文
第二条　在本市行政区域内从事气象灾害防御活动，适用本条例。
本条例所称气象灾害，是指台风、暴雨（雪）、寒潮、大风（沙尘暴）、龙卷、低温、高温、干旱、雷电、冰雹、霜冻、大雾和霾等造成的灾害。
地域和事项 · 「在本市行政区域内从事气象灾害防御活动，适用本条例。」
-/
def domain_fb081004fcea_2 : Domain := ⟨"辽宁省", "铁岭市", "从事气象灾害防御活动", false⟩
def check_fb081004fcea_2 := route domain_fb081004fcea_2
theorem rule_fb081004fcea_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fb081004fcea_2 p c fact other = .included ↔ territory domain_fb081004fcea_2 p c ∧
    fact domain_fb081004fcea_2.subject = .yes ∧ (domain_fb081004fcea_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fb081004fcea_2 p c fact other
example : check_fb081004fcea_2 "辽宁省" "铁岭市" (fun _ => .yes) .no = .included := by decide
example : check_fb081004fcea_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fb081004fcea_2 "辽宁省" "铁岭市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文
第二条　本条例适用于本市行政区域内住宅物业管理及其监督管理活动。
本条例所称物业管理，是指业主通过选聘物业服务企业，由业主和物业服务企业按照物业服务合同约定，或者业主自行对住宅物业管理区域（以下简称物业管理区域）内的房屋及配套的设施设备和相关场地进行维修、养护、管理，维护环境卫生和相关秩序的活动。
地域和事项 · 「本条例适用于本市行政区域内住宅物业管理及其监督管理活动。」
-/
def domain_834934156f6d_2 : Domain := ⟨"辽宁省", "铁岭市", "住宅物业管理及其监督管理活动", false⟩
def check_834934156f6d_2 := route domain_834934156f6d_2
theorem rule_834934156f6d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_834934156f6d_2 p c fact other = .included ↔ territory domain_834934156f6d_2 p c ∧
    fact domain_834934156f6d_2.subject = .yes ∧ (domain_834934156f6d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_834934156f6d_2 p c fact other
example : check_834934156f6d_2 "辽宁省" "铁岭市" (fun _ => .yes) .no = .included := by decide
example : check_834934156f6d_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_834934156f6d_2 "辽宁省" "铁岭市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文
第二十六条　业主应当履行下列义务：
（一）遵守管理规约、业主大会议事规则；
（二）遵守物业管理区域内共用部位和共用设施设备的使用、公共秩序和环境卫生的维护以及应对突发事件等方面的规章制度；
（三）执行业主大会的决定和业主大会授权业主委员会作出的决定；
（四）配合物业服务企业依照物业服务合同实施的物业管理；
（五）按照国家和省市有关规定交纳住宅专项维修资金；
（六）按照物业服务合同约定支付物业费，不得以未享受或者无需接受相关物业服务为由拒付物业费；
（七）履行房屋安全使用责任；
（八）法律、法规规定的其他义务。
分项义务 · 「业主应当履行下列义务：」
-/
def check_834934156f6d_26 := review .obligation 8
theorem rule_834934156f6d_26 (xs : List Item) :
    check_834934156f6d_26 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_834934156f6d_26 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_834934156f6d_26 (List.replicate 8 .yes) = .clear := by decide
example : check_834934156f6d_26 (List.replicate 8 .unknown) = .pending := by decide
example : check_834934156f6d_26 (List.replicate 7 .no) = .wrongCount := by decide

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文
第三十五条　业主大会会议分为定期会议和临时会议。业主委员会按照议事规则的规定组织召开定期会议。有下列情形之一的，业主委员会应当及时组织召开临时会议：
（一）业主委员会半数以上委员或者百分之二十以上业主提议的；
（二）需要提前解除物业服务合同或者重新选聘物业服务企业的；
（三）发生重大事故或者紧急事件需要及时处理的；
（四）管理规约、业主大会议事规则规定的其他情形。
业主委员会不履行组织召开业主大会会议义务的，街道办事处（乡镇人民政府）应当责令业主委员会三十日内组织召开；业主委员会逾期仍不组织召开的，由街道办事处（乡镇人民政府）组织召开。
列举情形之一 · 「有下列情形之一的，业主委员会应当及时组织召开临时会议：」
-/
def check_834934156f6d_35 := review .alternative 4
theorem rule_834934156f6d_35 (xs : List Item) :
    check_834934156f6d_35 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_834934156f6d_35 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_834934156f6d_35 (List.replicate 4 .no) = .clear := by decide
example : check_834934156f6d_35 (List.replicate 4 .unknown) = .pending := by decide
example : check_834934156f6d_35 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文
第三十七条　业主委员会履行下列职责：
（一）执行业主大会的决定和决议，维护业主合法权益；
（二）召集业主大会会议，报告物业管理实施情况、业主委员会履职情况；
（三）代表业主与业主大会选聘的物业服务企业签订物业服务合同；
（四）及时了解业主、物业使用人的意见和建议，监督和协助物业服务企业履行物业服务合同；
（五）监督管理规约的实施；
（六）督促业主按照物业服务合同约定支付物业费及其他相关费用；
（七）组织和监督住宅专项维修资金的使用和筹集；
（八）制作和保管会议记录、业主共有部分的档案、会计凭证以及账簿、财务报表等有关资料；
（九）调解业主之间、物业服务企业与业主之间因物业使用、维护和管理产生的纠纷；
（十）紧急情况下，依法申请使用住宅专项维修资金；
（十一）业主大会赋予的其他职责。
分项义务 · 「业主委员会履行下列职责：」
-/
def check_834934156f6d_37 := review .obligation 11
theorem rule_834934156f6d_37 (xs : List Item) :
    check_834934156f6d_37 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_834934156f6d_37 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_834934156f6d_37 (List.replicate 11 .yes) = .clear := by decide
example : check_834934156f6d_37 (List.replicate 11 .unknown) = .pending := by decide
example : check_834934156f6d_37 (List.replicate 10 .no) = .wrongCount := by decide

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文
第四十条　业主委员会委员不得有下列行为：
（一）拒绝或者放弃履行委员职责；
（二）挪用、侵占业主共有财产；
（三）利用职务之便接受减免物业费、停车费等相关物业费用，以及索取、非法收受建设单位、物业服务企业或者有利害关系业主提供的利益、报酬；
（四）打击、报复、诽谤、陷害有关投诉、举报人；
（五）泄露业主信息或者将业主信息用于与物业服务无关的活动；
（六）阻挠其他业主委员会委员履行职责；
（七）转移、隐匿、篡改、毁弃或者拒绝向业主委员会提供由其保管的物业管理有关文件、资料；
（八）违反业主大会议事规则或者未经业主大会授权，擅自使用业主大会或者业主委员会印章；
（九）其他损害业主共同利益或者可能影响其公正履行职责的行为。
业主委员会委员违反前款规定的，街道办事处（乡镇人民政府）调查核实后，责令其暂停履行职责，由业主大会决定终止其委员资格。
分项禁止 · 「业主委员会委员不得有下列行为：」
-/
def check_834934156f6d_40 := review .prohibition 9
theorem rule_834934156f6d_40 (xs : List Item) :
    check_834934156f6d_40 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_834934156f6d_40 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_834934156f6d_40 (List.replicate 9 .no) = .clear := by decide
example : check_834934156f6d_40 (List.replicate 9 .unknown) = .pending := by decide
example : check_834934156f6d_40 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文
第五十七条　物业服务企业不得有下列行为：
（一）擅自减少服务内容，降低服务标准和服务质量；
（二）擅自改变物业服务用房的用途；
（三）擅自占用、挖掘物业管理区域内道路、场地，损害业主共同利益；
（四）擅自利用物业共用部位、共用设施设备从事经营性活动；
（五）物业服务合同解除或者终止时，不按照规定移交物业服务用房和有关资料、财物；
（六）采取停用或者以限时限次等方式使用门禁卡、电梯卡，变相阻碍业主进入物业管理区域，或者以中断供水、供电、供气、供热等方式催交物业费；
（七）出售、泄露或者非法提供、使用业主信息；
（八）强制业主通过指纹、人脸识别等生物信息方式使用共用设施设备；
（九）骗取、挪用或者侵占住宅专项维修资金、公共收益等业主共有财产；
（十）擅自扩大收费范围、提高收费标准以及重复收费；
（十一）使用暴力、胁迫手段，强迫业主购买指定的装修材料；
（十二）以不正当方式限制通信运营企业的接入和使用，限制用户自由选择通信业务的权利；
（十三）以不正当理由拒绝业主查看监控视频，妨碍业主行使知情权；在监控设施出现老化或者损坏时，无正当理由拖延维修、拒绝维修；
（十四）其他违反法律、法规规定和合同约定损害业主利益的行为。
分项禁止 · 「物业服务企业不得有下列行为：」
-/
def check_834934156f6d_57 := review .prohibition 14
theorem rule_834934156f6d_57 (xs : List Item) :
    check_834934156f6d_57 xs = .prohibited ↔ xs.length = 14 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 14 xs
example : check_834934156f6d_57 (.yes :: List.replicate 13 .unknown) = .prohibited := by decide
example : check_834934156f6d_57 (List.replicate 14 .no) = .clear := by decide
example : check_834934156f6d_57 (List.replicate 14 .unknown) = .pending := by decide
example : check_834934156f6d_57 (List.replicate 13 .yes) = .wrongCount := by decide

/- 《铁岭市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081729c65d80172a1291db00683
原文
第十六条　电动车驾驶人应当遵守下列规定：
（一）号牌、临时号牌须保持清晰、完整，不得故意遮挡、污损号牌和临时号牌，不得套用、挪用号牌和临时号牌；
（二）遵守交通信号灯、交通标志、交通标线等交通信号，服从交通警察指挥；
（三）遵守通行路段、通行时间的管理规定；
（四）电动自行车、超标电动自行车、电动轮椅车应当在非机动车道行驶，在没有划设非机动车道的道路上应当靠车行道的右侧行驶；电动三轮车、低速电动四轮车应当在最右侧机动车道行驶；
（五）因受阻不能正常行驶时，在可以通行和确保安全的情况下，可以临时借用相邻的车道行驶，待受阻情况消除后立即返回规定车道行驶；
（六）超标电动自行车、非封闭式电动三轮车驾驶人应当佩戴安全头盔；提倡电动自行车骑乘人员佩戴安全头盔；
（七）电动自行车、超标电动自行车、电动轮椅车在非机动车道行驶时，最高时速不得超过15公里；
（八）不得逆向行驶；
（九）饮酒后不得驾驶超标电动自行车、电动三轮车、低速电动四轮车；
（十）禁止利用电动车从事违法经营活动；
（十一）法律法规规定应当遵守的其他事项。
分项义务 · 「电动车驾驶人应当遵守下列规定：」
-/
def check_9eb4f95aee79_16 := review .obligation 11
theorem rule_9eb4f95aee79_16 (xs : List Item) :
    check_9eb4f95aee79_16 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_9eb4f95aee79_16 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_9eb4f95aee79_16 (List.replicate 11 .yes) = .clear := by decide
example : check_9eb4f95aee79_16 (List.replicate 11 .unknown) = .pending := by decide
example : check_9eb4f95aee79_16 (List.replicate 10 .no) = .wrongCount := by decide

end LocalLaw.Supplement
