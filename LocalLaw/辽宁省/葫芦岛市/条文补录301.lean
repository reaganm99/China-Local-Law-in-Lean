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

/- 《葫芦岛市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c54c47340870
原文
第二条　本市行政区域内城市供热用热及相关管理活动，适用本条例。
地域和事项 · 「本市行政区域内城市供热用热及相关管理活动，适用本条例。」
-/
def domain_f36863c622a0_2 : Domain := ⟨"辽宁省", "葫芦岛市", "城市供热用热及相关管理活动", false⟩
def check_f36863c622a0_2 := route domain_f36863c622a0_2
theorem rule_f36863c622a0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f36863c622a0_2 p c fact other = .included ↔ territory domain_f36863c622a0_2 p c ∧
    fact domain_f36863c622a0_2.subject = .yes ∧ (domain_f36863c622a0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f36863c622a0_2 p c fact other
example : check_f36863c622a0_2 "辽宁省" "葫芦岛市" (fun _ => .yes) .no = .included := by decide
example : check_f36863c622a0_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f36863c622a0_2 "辽宁省" "葫芦岛市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《葫芦岛市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c54c47340870
原文
第三十三条　用户不得有下列行为：
（一）擅自改动室内供热设施，确实影响供热质量；
（二）擅自安装放水阀、循环泵；
（三）擅自开启、调节、移动、拆除供热阀门及铅封、计量器具等；
（四）排放和取用供热设施内的热水或者蒸汽；
（五）擅自扩大供热面积；
（六）阻碍供热单位对供热设施进行维护、管理；
（七）其他影响供热设施正常运行和供热质量的行为。
用户出现上述行为造成温度未达标的，由其自行承担责任，但用户已按照供热单位要求改正的除外。
分项禁止 · 「用户不得有下列行为：」
-/
def check_f36863c622a0_33 := review .prohibition 7
theorem rule_f36863c622a0_33 (xs : List Item) :
    check_f36863c622a0_33 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_f36863c622a0_33 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_f36863c622a0_33 (List.replicate 7 .no) = .clear := by decide
example : check_f36863c622a0_33 (List.replicate 7 .unknown) = .pending := by decide
example : check_f36863c622a0_33 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《葫芦岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3f9124b
原文
第二条　本市行政区域内的文明行为促进及相关工作，适用本条例。
本条例所称文明行为，是指遵守宪法和法律、法规规定，体现社会主义核心价值观，符合社会主义道德和公序良俗要求，树立新风正气，推动社会文明进步的行为。
地域和事项 · 「本市行政区域内的文明行为促进及相关工作，适用本条例。」
-/
def domain_23b6aaa64ac6_2 : Domain := ⟨"辽宁省", "葫芦岛市", "的文明行为促进及相关工作", false⟩
def check_23b6aaa64ac6_2 := route domain_23b6aaa64ac6_2
theorem rule_23b6aaa64ac6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_23b6aaa64ac6_2 p c fact other = .included ↔ territory domain_23b6aaa64ac6_2 p c ∧
    fact domain_23b6aaa64ac6_2.subject = .yes ∧ (domain_23b6aaa64ac6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_23b6aaa64ac6_2 p c fact other
example : check_23b6aaa64ac6_2 "辽宁省" "葫芦岛市" (fun _ => .yes) .no = .included := by decide
example : check_23b6aaa64ac6_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_23b6aaa64ac6_2 "辽宁省" "葫芦岛市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《葫芦岛市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7b7c9ba0cc0
原文
第二十三条　经营性停车设施经营者应当遵守下列规定：
（一）在停车设施入口处显著位置设置停车场标志和公示牌，公示牌应当标明停车场名称、开放时间、定价方式、收费单位、收费依据、收费标准、泊位数量、免收停车费情况、服务电话和投诉举报电话；
（二）制定并落实经营服务、车辆停放、安全保障等管理制度和突发事件应急预案；
（三）保证停车设施正常使用，保持停车设施内交通标志、标线清晰、准确、醒目和完好；
（四）按照公示的收费标准收费，并且出具合法票据；
（五）配备相应的工作人员，维护停车秩序，协助疏导停车设施出入口的交通；
（六）法律、法规的其他规定。
军车（含武警部队车辆）和执行公务时的警车、消防车、救护车、工程抢险车等车辆，免收停车费。
肢体残疾人驾驶或者乘坐机动车使用无障碍停车位，免收停车费。
分项义务 · 「经营性停车设施经营者应当遵守下列规定：」
-/
def check_5ddcb8b48d9d_23 := review .obligation 6
theorem rule_5ddcb8b48d9d_23 (xs : List Item) :
    check_5ddcb8b48d9d_23 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5ddcb8b48d9d_23 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5ddcb8b48d9d_23 (List.replicate 6 .yes) = .clear := by decide
example : check_5ddcb8b48d9d_23 (List.replicate 6 .unknown) = .pending := by decide
example : check_5ddcb8b48d9d_23 (List.replicate 5 .no) = .wrongCount := by decide

/- 《葫芦岛市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7b7c9ba0cc0
原文
第三十二条　机动车驾驶人在道路停车泊位、公共停车泊位停放车辆，应当遵守下列规定：
（一）在允许时段停放；
（二）在停车泊位标线内停放；
（三）按照标识指示的方向停放，没有标识的，按照顺行方向停放；
（四）按照停车泊位设计车型停放；
（五）因交通管制、突发事件处置、应急抢险等需要立即驶离的，应当立即驶离；
（六）法律、法规的其他规定。
分项义务 · 「机动车驾驶人在道路停车泊位、公共停车泊位停放车辆，应当遵守下列规定：」
-/
def check_5ddcb8b48d9d_32 := review .obligation 6
theorem rule_5ddcb8b48d9d_32 (xs : List Item) :
    check_5ddcb8b48d9d_32 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5ddcb8b48d9d_32 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5ddcb8b48d9d_32 (List.replicate 6 .yes) = .clear := by decide
example : check_5ddcb8b48d9d_32 (List.replicate 6 .unknown) = .pending := by decide
example : check_5ddcb8b48d9d_32 (List.replicate 5 .no) = .wrongCount := by decide

/- 《葫芦岛市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7b7c9ba0cc0
原文
第三十三条　机动车驾驶人在停车场停放车辆，应当遵守下列规定：
（一）遵守停车场的管理制度，听从停车场工作人员的引导，有序停放车辆，不得占用消防通道和公共通道；
（二）不得损坏停车场设施、设备；
（三）肢体残疾人驾驶或者乘坐的机动车和法律、法规规定可以使用无障碍停车位的机动车以外的机动车不得占用无障碍停车位；
（四）在经营性停车场停放的，按照规定支付停车费用；
（五）不得占用非机动车停放点；
（六）车辆不得装载易燃、易爆、剧毒、放射性或者其他危险物品；
（七）非新能源汽车、不充电的新能源汽车不得占用配备有充电设备的泊位停放；
（八）法律、法规规定的其他事项。
分项义务 · 「机动车驾驶人在停车场停放车辆，应当遵守下列规定：」
-/
def check_5ddcb8b48d9d_33 := review .obligation 8
theorem rule_5ddcb8b48d9d_33 (xs : List Item) :
    check_5ddcb8b48d9d_33 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_5ddcb8b48d9d_33 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_5ddcb8b48d9d_33 (List.replicate 8 .yes) = .clear := by decide
example : check_5ddcb8b48d9d_33 (List.replicate 8 .unknown) = .pending := by decide
example : check_5ddcb8b48d9d_33 (List.replicate 7 .no) = .wrongCount := by decide

/- 《葫芦岛市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b8f406e8a
原文
第二条　本条例适用于本市行政区域内的殡葬活动及管理。
地域和事项 · 「本条例适用于本市行政区域内的殡葬活动及管理。」
-/
def domain_2973d5493536_2 : Domain := ⟨"辽宁省", "葫芦岛市", "的殡葬活动及管理", false⟩
def check_2973d5493536_2 := route domain_2973d5493536_2
theorem rule_2973d5493536_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2973d5493536_2 p c fact other = .included ↔ territory domain_2973d5493536_2 p c ∧
    fact domain_2973d5493536_2.subject = .yes ∧ (domain_2973d5493536_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2973d5493536_2 p c fact other
example : check_2973d5493536_2 "辽宁省" "葫芦岛市" (fun _ => .yes) .no = .included := by decide
example : check_2973d5493536_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2973d5493536_2 "辽宁省" "葫芦岛市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《葫芦岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101946a005bcd196c
原文
第二条　本市行政区域内海绵城市的规划、建设、运行、维护和管理活动，适用本条例。
地域和事项 · 「本市行政区域内海绵城市的规划、建设、运行、维护和管理活动，适用本条例。」
-/
def domain_a7647e004743_2 : Domain := ⟨"辽宁省", "葫芦岛市", "海绵城市的规划、建设、运行、维护和管理活动", false⟩
def check_a7647e004743_2 := route domain_a7647e004743_2
theorem rule_a7647e004743_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a7647e004743_2 p c fact other = .included ↔ territory domain_a7647e004743_2 p c ∧
    fact domain_a7647e004743_2.subject = .yes ∧ (domain_a7647e004743_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a7647e004743_2 p c fact other
example : check_a7647e004743_2 "辽宁省" "葫芦岛市" (fun _ => .yes) .no = .included := by decide
example : check_a7647e004743_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a7647e004743_2 "辽宁省" "葫芦岛市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《葫芦岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101946a005bcd196c
原文
第二十二条　海绵城市设施的运行维护责任主体应当履行下列责任：
（一）建立健全海绵城市设施维护管理制度和操作规程，配备专人管理；
（二）对海绵城市设施进行登记，对隐蔽工程和存在安全风险的海绵城市设施进行标识；
（三）开展日常巡查、养护和维修，保障海绵城市设施正常运行；
（四）暴雨、台风等特殊天气来临前后对海绵城市设施进行巡查，及时维护；
（五）法律、法规规定的其他责任。
分项义务 · 「海绵城市设施的运行维护责任主体应当履行下列责任：」
-/
def check_a7647e004743_22 := review .obligation 5
theorem rule_a7647e004743_22 (xs : List Item) :
    check_a7647e004743_22 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_a7647e004743_22 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_a7647e004743_22 (List.replicate 5 .yes) = .clear := by decide
example : check_a7647e004743_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_a7647e004743_22 (List.replicate 4 .no) = .wrongCount := by decide

/- 《葫芦岛市渔港和海洋渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018944be21ce1370
原文
第二条　在本市行政区域内从事渔港规划、建设、管理和海洋渔业船舶使用、管理等活动，适用本条例。
地域和事项 · 「在本市行政区域内从事渔港规划、建设、管理和海洋渔业船舶使用、管理等活动，适用本条例。」
-/
def domain_2a5e490a7b2b_2 : Domain := ⟨"辽宁省", "葫芦岛市", "从事渔港规划、建设、管理和海洋渔业船舶使用、管理等活动", false⟩
def check_2a5e490a7b2b_2 := route domain_2a5e490a7b2b_2
theorem rule_2a5e490a7b2b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2a5e490a7b2b_2 p c fact other = .included ↔ territory domain_2a5e490a7b2b_2 p c ∧
    fact domain_2a5e490a7b2b_2.subject = .yes ∧ (domain_2a5e490a7b2b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2a5e490a7b2b_2 p c fact other
example : check_2a5e490a7b2b_2 "辽宁省" "葫芦岛市" (fun _ => .yes) .no = .included := by decide
example : check_2a5e490a7b2b_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2a5e490a7b2b_2 "辽宁省" "葫芦岛市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《葫芦岛市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d860d3600534
原文
第二十四条　生活垃圾分类管理责任人应当履行下列职责：
（一）建立健全生活垃圾分类投放、分类收集、分类运输、分类处理的日常管理制度，并公告不同种类生活垃圾的投放时间、投放地点、投放方式等；
（二）负责生活垃圾分类设施的设置和日常维护，发现破旧、污损或者数量不足的，及时维修、更换、清洗或者补设；
（三）在责任区范围内开展生活垃圾分类投放的宣传、指导和监督，对不符合分类投放要求的行为予以劝告、制止；
（四）将生活垃圾交由符合规定的单位分类收集、分类运输、分类处理；
（五）建立生活垃圾分类投放管理台账，据实记录责任区内产生的生活垃圾种类、数量、去向等情况；
（六）法律、法规规定的其他职责。
管理责任人按照上述规定履行管理职责的，有关单位、家庭和个人应当予以配合。
分项义务 · 「生活垃圾分类管理责任人应当履行下列职责：」
-/
def check_9309fe406a6e_24 := review .obligation 6
theorem rule_9309fe406a6e_24 (xs : List Item) :
    check_9309fe406a6e_24 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_9309fe406a6e_24 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_9309fe406a6e_24 (List.replicate 6 .yes) = .clear := by decide
example : check_9309fe406a6e_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_9309fe406a6e_24 (List.replicate 5 .no) = .wrongCount := by decide

/- 《葫芦岛市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d860d3600534
原文
第三十二条　从事生活垃圾分类处置单位应当遵守下列规定：
（一）按照主管部门规定的时间和要求接收生活垃圾；
（二）健全安全管理制度，配备安全设施并定期保养和维护，保持设施正常运行；
（三）配备污染物治理设施并保持其正常运行，按照规定及时处理废水、废气、废渣、噪声等，防止对周边环境造成污染；
（四）在处理设施运营场所安装污染物排放在线监测系统，并保持在线监测系统与生态环境主管部门的监管系统互联互通；
（五）建立环境信息公开制度，定期向社会公开排放的主要污染物名称、排放方式、排放浓度和总量、超标排放情况，以及生活垃圾处理设施的运行情况等；
（六）建立台账，定期向环境卫生主管部门报送接收、处理生活垃圾的来源、数量、类别等信息；
（七）制定应急预案，应对设施故障、事故等突发事件；
（八）按照规定接受有关部门监管；
（九）有关生活垃圾分类处置的其他规定。
分项义务 · 「从事生活垃圾分类处置单位应当遵守下列规定：」
-/
def check_9309fe406a6e_32 := review .obligation 9
theorem rule_9309fe406a6e_32 (xs : List Item) :
    check_9309fe406a6e_32 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_9309fe406a6e_32 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_9309fe406a6e_32 (List.replicate 9 .yes) = .clear := by decide
example : check_9309fe406a6e_32 (List.replicate 9 .unknown) = .pending := by decide
example : check_9309fe406a6e_32 (List.replicate 8 .no) = .wrongCount := by decide

/- 《葫芦岛市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816b0b79611e3a
原文
第八条　电动自行车销售者，应当遵守下列规定：
（一）建立进货台账和实名制销售台账；
（二）履行进货查验义务，核验电动自行车合格证明和其他标识；
（三）在销售场所醒目位置公示所销售电动自行车符合国家标准并获得强制性产品认证的相关信息，承诺符合登记上牌条件；
（四）向消费者提供产品合格证和购车发票，并在发票中载明所销售电动自行车的品牌、型号、整车编码、电动机编码等相关信息，告知电动自行车安全驾驶知识和注意事项。
本条例施行后购置的电动自行车不符合强制性国家标准或者未获得强制性产品认证的，消费者可以要求销售者退货或者换货。
分项义务 · 「电动自行车销售者，应当遵守下列规定：」
-/
def check_0e10219e9434_8 := review .obligation 4
theorem rule_0e10219e9434_8 (xs : List Item) :
    check_0e10219e9434_8 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_0e10219e9434_8 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_0e10219e9434_8 (List.replicate 4 .yes) = .clear := by decide
example : check_0e10219e9434_8 (List.replicate 4 .unknown) = .pending := by decide
example : check_0e10219e9434_8 (List.replicate 3 .no) = .wrongCount := by decide

/- 《葫芦岛市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816b0b79611e3a
原文
第九条　电动自行车维修者，应当遵守下列规定：
（一）使用质量检验合格、符合相应标准的电动自行车零配件、材料；
（二）维修或者更换的电动机符合原车出厂设置的额定功率；更换电动机的，在发票中载明更换的电动机编码；
（三）维修或者更换的蓄电池符合原车出厂设置的额定电压。
分项义务 · 「电动自行车维修者，应当遵守下列规定：」
-/
def check_0e10219e9434_9 := review .obligation 3
theorem rule_0e10219e9434_9 (xs : List Item) :
    check_0e10219e9434_9 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_0e10219e9434_9 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_0e10219e9434_9 (List.replicate 3 .yes) = .clear := by decide
example : check_0e10219e9434_9 (List.replicate 3 .unknown) = .pending := by decide
example : check_0e10219e9434_9 (List.replicate 2 .no) = .wrongCount := by decide

/- 《葫芦岛市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816b0b79611e3a
原文
第十条　任何单位和个人不得实施下列行为：
（一）拼装电动自行车或者将无动力装置的非机动车加装动力装置；
（二）改变或者拆除电动自行车动力装置、限速装置和脚踏骑行设备；
（三）非法改装或者拆解电动机、充电器、蓄电池等影响车辆安全性能的零部件；
（四）加装车篷、伞具、车厢、支架、座位（儿童安全座椅除外）等改变外形结构影响驾驶安全的装置；
（五）改装、加装高强度照明装置、反光装置、高分贝喇叭、音响等影响通行安全的设备；
（六）改变电动自行车整车编码；
（七）法律、法规禁止的其他情形。
禁止销售和驾驶前款规定的电动自行车。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_0e10219e9434_10 := review .prohibition 7
theorem rule_0e10219e9434_10 (xs : List Item) :
    check_0e10219e9434_10 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_0e10219e9434_10 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_0e10219e9434_10 (List.replicate 7 .no) = .clear := by decide
example : check_0e10219e9434_10 (List.replicate 7 .unknown) = .pending := by decide
example : check_0e10219e9434_10 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《葫芦岛市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816b0b79611e3a
原文
第二十二条　驾驶电动自行车上道路行驶，应当遵守下列规定：
（一）在非机动车道内行驶，时速不得超过十五公里；在没有非机动车道的道路上，应当靠车行道的右侧行驶；
（二）行驶受阻不能正常行驶时，在可以通行并确保安全的情况下，可临时借用相邻的车道行驶，待行车道正常后应当立即返回规定行驶的车道；
（三）遵守交通信号灯、交通标志、交通标线，服从交通警察指挥或者交通协管人员引导；
（四）遵守通行路段、通行时间的管理规定；
（五）转弯前减速慢行、注意观察、伸手示意，转弯时让直行车辆、行人优先通行；
（六）行经人行横道时减速慢行，遇行人正在通过人行横道的，停车让行；
（七）行经没有交通信号的道路时，遇行人横过道路的，应当避让；
（八）在路段上横过机动车道，应当下车推行；有人行横道或者行人过街设施的，应当从人行横道或者行人过街设施通过；没有人行横道或者行人过街设施的，应当在确认安全后直行通过；
（九）在夜间或者遇有雨、雪、雾、霾等低能见度情况行驶时，应当开启照明灯，减速慢行；
（十）法律、法规关于电动自行车道路通行的其他规定。
分项义务 · 「驾驶电动自行车上道路行驶，应当遵守下列规定：」
-/
def check_0e10219e9434_22 := review .obligation 10
theorem rule_0e10219e9434_22 (xs : List Item) :
    check_0e10219e9434_22 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_0e10219e9434_22 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_0e10219e9434_22 (List.replicate 10 .yes) = .clear := by decide
example : check_0e10219e9434_22 (List.replicate 10 .unknown) = .pending := by decide
example : check_0e10219e9434_22 (List.replicate 9 .no) = .wrongCount := by decide

/- 《葫芦岛市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816b0b79611e3a
原文
第二十三条　电动自行车载人载物，应当遵守下列规定：
（一）成年人在道路上驾驶电动自行车只能搭载一名十二周岁以下的未成年人，搭载六周岁以下未成年人的应当使用安全座椅；
（二）十六周岁以上的未成年人驾驶电动自行车不得载人；
（三）电动自行车乘车人应当在驾驶人后方正向骑坐；
（四）电动自行车载物，高度从地面起不得超过1.5米，宽度左右各不得超出车把0.15米，长度前端不得超出车轮，后端不得超出车身0.3米；
（五）法律、法规关于电动自行车载人载物的其他规定。
分项义务 · 「电动自行车载人载物，应当遵守下列规定：」
-/
def check_0e10219e9434_23 := review .obligation 5
theorem rule_0e10219e9434_23 (xs : List Item) :
    check_0e10219e9434_23 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_0e10219e9434_23 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_0e10219e9434_23 (List.replicate 5 .yes) = .clear := by decide
example : check_0e10219e9434_23 (List.replicate 5 .unknown) = .pending := by decide
example : check_0e10219e9434_23 (List.replicate 4 .no) = .wrongCount := by decide

/- 《葫芦岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3e37ffb
原文
第二条　本条例适用于本市行政区域内饮用水水源的保护和相关管理活动。
本条例所称饮用水水源，是指通过输水管网送到用户，且供水人口在一千人以上的地表水水源和地下水水源，包括在用、备用和规划水源。
地域和事项 · 「本条例适用于本市行政区域内饮用水水源的保护和相关管理活动。」
-/
def domain_b237cb2ebe48_2 : Domain := ⟨"辽宁省", "葫芦岛市", "饮用水水源的保护和相关管理活动", false⟩
def check_b237cb2ebe48_2 := route domain_b237cb2ebe48_2
theorem rule_b237cb2ebe48_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b237cb2ebe48_2 p c fact other = .included ↔ territory domain_b237cb2ebe48_2 p c ∧
    fact domain_b237cb2ebe48_2.subject = .yes ∧ (domain_b237cb2ebe48_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b237cb2ebe48_2 p c fact other
example : check_b237cb2ebe48_2 "辽宁省" "葫芦岛市" (fun _ => .yes) .no = .included := by decide
example : check_b237cb2ebe48_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b237cb2ebe48_2 "辽宁省" "葫芦岛市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《葫芦岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3e37ffb
原文
第八条　饮用水水源二级保护区内除适用本条例第七条外，还禁止下列行为：
（一）新建、改建、扩建排放污染物的建设项目；
（二）设置排污口；
（三）处置城镇生活垃圾；
（四）设置化工原料、危险化学品、矿物油类及有毒有害矿产品的堆放场所；
（五）设置未采取防渗漏措施的生活垃圾转运站；
（六）建设畜禽养殖场、养殖小区；
（七）建造坟墓，丢弃、掩埋动物尸体；
（八）使用农药，丢弃农药、农药包装物或者清洗施药器械；
（九）从事污染饮用水水体的网箱养殖、餐饮经营、洗车经营、旅游等活动；
（十）法律、法规禁止的其他行为。
已建成的排放污染物的建设项目，由市、县（市）区人民政府责令拆除或者关闭。
市、县（市）区人民政府及其有关部门应当组织对饮用水水源二级保护区内的分散式畜禽养殖废弃物进行资源化利用；实施生态养殖，逐步减少网箱养殖总量；集中收集并无害化处置农村生活垃圾；集中收集并在保护区外无害化处置城镇生活垃圾。
分项禁止 · 「饮用水水源二级保护区内除适用本条例第七条外，还禁止下列行为：」
-/
def check_b237cb2ebe48_8 := review .prohibition 10
theorem rule_b237cb2ebe48_8 (xs : List Item) :
    check_b237cb2ebe48_8 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_b237cb2ebe48_8 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_b237cb2ebe48_8 (List.replicate 10 .no) = .clear := by decide
example : check_b237cb2ebe48_8 (List.replicate 10 .unknown) = .pending := by decide
example : check_b237cb2ebe48_8 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《葫芦岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3e37ffb
原文
第九条　饮用水水源一级保护区内除适用本条例第八条外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）从事畜禽养殖、网箱养殖、投饵式养殖、餐饮经营、旅游、露营、野炊、游泳、垂钓、水上训练、放生、清洗车辆或者容器等可能污染饮用水水体的活动；
（三）新增农业种植和经济林；
（四）采石、挖砂、取土；
（五）法律、法规禁止的其他行为。
已建成的与供水设施和保护水源无关的建设项目，由市、县（市）区人民政府责令拆除或者关闭；已有的农业种植和经济林，市、县（市）区人民政府及其有关部门应当严格控制化肥等非点源污染，并引导其逐步退出。
分项禁止 · 「饮用水水源一级保护区内除适用本条例第八条外，还禁止下列行为：」
-/
def check_b237cb2ebe48_9 := review .prohibition 5
theorem rule_b237cb2ebe48_9 (xs : List Item) :
    check_b237cb2ebe48_9 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_b237cb2ebe48_9 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_b237cb2ebe48_9 (List.replicate 5 .no) = .clear := by decide
example : check_b237cb2ebe48_9 (List.replicate 5 .unknown) = .pending := by decide
example : check_b237cb2ebe48_9 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《葫芦岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3e37ffb
原文
第十条　地下水饮用水水源准保护区内除适用本条例第七条外，还禁止下列行为：
（一）利用渗井、渗坑、裂隙和溶洞排放水污染物和其他废弃物；
（二）利用透水层孔隙、裂隙、溶洞及废弃矿坑储存油类、放射性物质、有毒化学品、农药等；
（三）法律、法规禁止的其他行为。
地下水饮用水水源二级保护区、一级保护区内，除分别适用本条例第八条、第九条和适用前款规定外，还禁止在承压含水层地下水饮用水水源地混合开采承压水和潜水的行为。
分项禁止 · 「地下水饮用水水源准保护区内除适用本条例第七条外，还禁止下列行为：」
-/
def check_b237cb2ebe48_10 := review .prohibition 3
theorem rule_b237cb2ebe48_10 (xs : List Item) :
    check_b237cb2ebe48_10 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_b237cb2ebe48_10 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_b237cb2ebe48_10 (List.replicate 3 .no) = .clear := by decide
example : check_b237cb2ebe48_10 (List.replicate 3 .unknown) = .pending := by decide
example : check_b237cb2ebe48_10 (List.replicate 2 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
