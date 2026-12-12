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

/- 《安康市中小学劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e92d05121fd9
原文
第二条　本市行政区域内中小学校（含中等职业学校）劳动教育工作，适用本条例。
地域和事项 · 「本市行政区域内中小学校（含中等职业学校）劳动教育工作，适用本条例。」
-/
def domain_5861900f2674_2 : Domain := ⟨"陕西省", "安康市", "中小学校（含中等职业学校）劳动教育工作", false⟩
def check_5861900f2674_2 := route domain_5861900f2674_2
theorem rule_5861900f2674_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5861900f2674_2 p c fact other = .included ↔ territory domain_5861900f2674_2 p c ∧
    fact domain_5861900f2674_2.subject = .yes ∧ (domain_5861900f2674_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5861900f2674_2 p c fact other
example : check_5861900f2674_2 "陕西省" "安康市" (fun _ => .yes) .no = .included := by decide
example : check_5861900f2674_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5861900f2674_2 "陕西省" "安康市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安康市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971b88841abf
原文
第二条　本条例适用于本市行政区域内历史文化街区的规划、保护、管理、传承和利用等活动。
地域和事项 · 「本条例适用于本市行政区域内历史文化街区的规划、保护、管理、传承和利用等活动。」
-/
def domain_32044757cabb_2 : Domain := ⟨"陕西省", "安康市", "历史文化街区的规划、保护、管理、传承和利用等活动", false⟩
def check_32044757cabb_2 := route domain_32044757cabb_2
theorem rule_32044757cabb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_32044757cabb_2 p c fact other = .included ↔ territory domain_32044757cabb_2 p c ∧
    fact domain_32044757cabb_2.subject = .yes ∧ (domain_32044757cabb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_32044757cabb_2 p c fact other
example : check_32044757cabb_2 "陕西省" "安康市" (fun _ => .yes) .no = .included := by decide
example : check_32044757cabb_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_32044757cabb_2 "陕西省" "安康市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安康市反餐饮浪费办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ef87b94278b
原文
第二条　本办法适用于本市行政区域内预防和制止餐饮浪费的宣传教育、监督管理及其相关活动。
地域和事项 · 「本办法适用于本市行政区域内预防和制止餐饮浪费的宣传教育、监督管理及其相关活动。」
-/
def domain_c455d5cc0af8_2 : Domain := ⟨"陕西省", "安康市", "预防和制止餐饮浪费的宣传教育、监督管理及其相关活动", false⟩
def check_c455d5cc0af8_2 := route domain_c455d5cc0af8_2
theorem rule_c455d5cc0af8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c455d5cc0af8_2 p c fact other = .included ↔ territory domain_c455d5cc0af8_2 p c ∧
    fact domain_c455d5cc0af8_2.subject = .yes ∧ (domain_c455d5cc0af8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c455d5cc0af8_2 p c fact other
example : check_c455d5cc0af8_2 "陕西省" "安康市" (fun _ => .yes) .no = .included := by decide
example : check_c455d5cc0af8_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c455d5cc0af8_2 "陕西省" "安康市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安康市城市排水与污水处理管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae649c51b06
原文
第二十一条　排放的污水有下列情形之一的，排水户应当按照要求进行预处理，处理达标后方可排入排水设施，不得通过稀释排放等方式规避预处理要求：
（一）医疗卫生机构产生的污水、传染病病人或者疑似传染病病人的排泄物和含放射性物质的废水；
（二）含难以生物降解的有机污染物的废水；
（三）工业废水；
（四）含重金属和不易生物降解有毒污染物的废水；
（五）含强酸、强碱等腐蚀性物质的污水；
（六）超标或者不能稳定达标需要预处理的其他污水、废水。
含有毒有害水污染物的工业废水应当分类收集和处理，防止渗漏、流失。
从事餐饮、洗车、建材冲洗、工程施工等经营活动的排水户，应当按照国家技术规范建设相应的隔油池、沉砂池等，并定期清疏，保障正常运行。
列举情形之一 · 「排放的污水有下列情形之一的，排水户应当按照要求进行预处理，处理达标后方可排入排水设施，不得通过稀释排放等方式规避预处理要求：」
-/
def check_9aef9bf942a0_21 := review .alternative 6
theorem rule_9aef9bf942a0_21 (xs : List Item) :
    check_9aef9bf942a0_21 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_9aef9bf942a0_21 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_9aef9bf942a0_21 (List.replicate 6 .no) = .clear := by decide
example : check_9aef9bf942a0_21 (List.replicate 6 .unknown) = .pending := by decide
example : check_9aef9bf942a0_21 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《安康市城市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28eeb5280281
原文
第十八条　养犬人应当遵守下列规定：
（一）个人在住（居）所内饲养犬只，单位圈养或者栓养犬只；
（二）携带犬只出户时，为犬只佩戴识别标识，并由完全民事行为能力人使用不超过150厘米的犬绳、犬链等牵领，主动避让他人和车辆，避免犬只接触老年人、残疾人、孕妇和儿童；
（三）携带犬只乘坐电梯时，避开高峰时段，采取为犬只佩戴嘴套等防护器具、怀抱犬只、将犬只装入犬袋（笼）等安全防范措施；
（四）携带犬只乘坐出租车、网约车的，应当征得驾驶员、同乘人员的同意；
（五）携带犬只外出时，即时清除犬只的粪便；
（六）因犬吠等干扰他人正常生活的，及时采取有效措施予以处理；
（七）不得放任、驱使犬只恐吓、伤害他人；
（八）不得遗弃、虐待犬只；
（九）法律法规的其他规定。
分项义务 · 「养犬人应当遵守下列规定：」
-/
def check_8bed1bcc9ebe_18 := review .obligation 9
theorem rule_8bed1bcc9ebe_18 (xs : List Item) :
    check_8bed1bcc9ebe_18 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_8bed1bcc9ebe_18 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_8bed1bcc9ebe_18 (List.replicate 9 .yes) = .clear := by decide
example : check_8bed1bcc9ebe_18 (List.replicate 9 .unknown) = .pending := by decide
example : check_8bed1bcc9ebe_18 (List.replicate 8 .no) = .wrongCount := by decide

/- 《安康市城市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28eeb5280281
原文
第二十条　从事犬只销售、运输、诊疗、展览、美容、寄养、训练等经营活动的，应当遵守下列规定：
（一）禁止在城市道路、立交桥、过街桥、人行地下通道以及其他公共场所从事犬只经营活动；
（二）禁止在住宅小区内、犬只禁入场所内开设犬只经营机构；
（三）采取有效措施防止犬只干扰他人正常生活，不得污染环境；
（四）法律法规的其他规定。
分项义务 · 「从事犬只销售、运输、诊疗、展览、美容、寄养、训练等经营活动的，应当遵守下列规定：」
-/
def check_8bed1bcc9ebe_20 := review .obligation 4
theorem rule_8bed1bcc9ebe_20 (xs : List Item) :
    check_8bed1bcc9ebe_20 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_8bed1bcc9ebe_20 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_8bed1bcc9ebe_20 (List.replicate 4 .yes) = .clear := by decide
example : check_8bed1bcc9ebe_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_8bed1bcc9ebe_20 (List.replicate 3 .no) = .wrongCount := by decide

/- 《安康市城市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28eeb5280281
原文
第二十三条　社区居民委员会、村民委员会应当依法做好本居住区养犬的自治管理工作，履行下列职责：
（一）协助当地公安机关做好养犬登记监督工作；
（二）协助农业农村主管部门做好犬只防疫监督工作；
（三）组织本居住区居民、村民依法制定养犬管理公约，并监督实施；
（四）接受居民、村民对违法养犬行为的举报、投诉，并及时向有关部门报告；
（五）调解因养犬引起的纠纷；
（六）开展依法文明养犬宣传教育，引导、督促养犬人遵守养犬行为规范。
分项义务 · 「社区居民委员会、村民委员会应当依法做好本居住区养犬的自治管理工作，履行下列职责：」
-/
def check_8bed1bcc9ebe_23 := review .obligation 6
theorem rule_8bed1bcc9ebe_23 (xs : List Item) :
    check_8bed1bcc9ebe_23 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_8bed1bcc9ebe_23 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_8bed1bcc9ebe_23 (List.replicate 6 .yes) = .clear := by decide
example : check_8bed1bcc9ebe_23 (List.replicate 6 .unknown) = .pending := by decide
example : check_8bed1bcc9ebe_23 (List.replicate 5 .no) = .wrongCount := by decide

/- 《安康市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841
原文
第二条　本市行政区域内居家养老服务及其监督管理等活动，适用本条例。
本条例所称居家养老服务，是指以家庭为基础、村（社区）为依托、社会保障制度为支撑，由基本公共服务、市场化服务和公益互助服务等共同组成的，为居家老年人提供的养老服务。
地域和事项 · 「本市行政区域内居家养老服务及其监督管理等活动，适用本条例。」
-/
def domain_7b9186209e1a_2 : Domain := ⟨"陕西省", "安康市", "居家养老服务及其监督管理等活动", false⟩
def check_7b9186209e1a_2 := route domain_7b9186209e1a_2
theorem rule_7b9186209e1a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7b9186209e1a_2 p c fact other = .included ↔ territory domain_7b9186209e1a_2 p c ∧
    fact domain_7b9186209e1a_2.subject = .yes ∧ (domain_7b9186209e1a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7b9186209e1a_2 p c fact other
example : check_7b9186209e1a_2 "陕西省" "安康市" (fun _ => .yes) .no = .included := by decide
example : check_7b9186209e1a_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7b9186209e1a_2 "陕西省" "安康市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安康市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b4aa8d8129f
原文
第二条　本市行政区域内的文明行为促进及其相关工作，适用本条例。
本条例所称文明行为，是指遵守宪法、法律和法规，体现社会主义核心价值观，符合社会主义道德和公序良俗要求，推动社会进步的行为。
地域和事项 · 「本市行政区域内的文明行为促进及其相关工作，适用本条例。」
-/
def domain_a08ed858e78d_2 : Domain := ⟨"陕西省", "安康市", "的文明行为促进及其相关工作", false⟩
def check_a08ed858e78d_2 := route domain_a08ed858e78d_2
theorem rule_a08ed858e78d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a08ed858e78d_2 p c fact other = .included ↔ territory domain_a08ed858e78d_2 p c ∧
    fact domain_a08ed858e78d_2.subject = .yes ∧ (domain_a08ed858e78d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a08ed858e78d_2 p c fact other
example : check_a08ed858e78d_2 "陕西省" "安康市" (fun _ => .yes) .no = .included := by decide
example : check_a08ed858e78d_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a08ed858e78d_2 "陕西省" "安康市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安康市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b4aa8d8129f
原文
第十五条　校园文明建设应当遵守下列文明行为规范：
（一）坚持立德树人、尊师重教，树立优良校风、教风、学风；
（二）弘扬中华优秀传统文化，加强学生思想品德教育、健康教育、劳动教育、绿色教育、安全教育，促进文明行为习惯养成；
（三）加强法治宣传教育，防止校园欺凌，建设平安校园；
（四）其他维护校园文明的行为规范。
分项义务 · 「校园文明建设应当遵守下列文明行为规范：」
-/
def check_a08ed858e78d_15 := review .obligation 4
theorem rule_a08ed858e78d_15 (xs : List Item) :
    check_a08ed858e78d_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_a08ed858e78d_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_a08ed858e78d_15 (List.replicate 4 .yes) = .clear := by decide
example : check_a08ed858e78d_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_a08ed858e78d_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《安康市暴雨灾害预警与响应规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e544ed4c17426
原文
第二条　本规定适用于本市行政区域内暴雨灾害的预警与响应及其相关管理活动。
地域和事项 · 「本规定适用于本市行政区域内暴雨灾害的预警与响应及其相关管理活动。」
-/
def domain_4936727d4114_2 : Domain := ⟨"陕西省", "安康市", "暴雨灾害的预警与响应及其相关管理活动", false⟩
def check_4936727d4114_2 := route domain_4936727d4114_2
theorem rule_4936727d4114_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4936727d4114_2 p c fact other = .included ↔ territory domain_4936727d4114_2 p c ∧
    fact domain_4936727d4114_2.subject = .yes ∧ (domain_4936727d4114_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4936727d4114_2 p c fact other
example : check_4936727d4114_2 "陕西省" "安康市" (fun _ => .yes) .no = .included := by decide
example : check_4936727d4114_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4936727d4114_2 "陕西省" "安康市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安康市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa
原文
第十三条　新建、改建、扩建公共停车场、专用停车场应当遵守下列规定：
（一）按照相关标准配置通风、供电、照明、排水、通信、逃生等设施，并保障其正常运行；
（二）按照有关规定和安全技术标准，配建、加装供新能源车辆使用的充电设施；
（三）符合建设工程消防技术标准要求，按照规定配置消防设施、器材、消防安全标识；
（四）按照无障碍设施工程建设标准，设置无障碍停车位；
（五）进行地面硬化和防滑处理，确保地面坚实、平整；
（六）规范设置停车场标志牌、交通标志、弯道安全照视镜等交通安全管理设施，划定交通标线、泊位标线，并对泊位实施编码管理；
（七）设置视频监控、出入口控制、车牌识别等安全技术防范系统，并保障其正常运行；
（八）符合法律法规和相关技术标准规定的其他条件。
本条例施行前建设完成的停车场不符合前款规定，存在安全隐患的，应当及时整改。
分项义务 · 「新建、改建、扩建公共停车场、专用停车场应当遵守下列规定：」
-/
def check_70263bde4585_13 := review .obligation 8
theorem rule_70263bde4585_13 (xs : List Item) :
    check_70263bde4585_13 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_70263bde4585_13 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_70263bde4585_13 (List.replicate 8 .yes) = .clear := by decide
example : check_70263bde4585_13 (List.replicate 8 .unknown) = .pending := by decide
example : check_70263bde4585_13 (List.replicate 7 .no) = .wrongCount := by decide

/- 《安康市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa
原文
第二十八条　公共停车场、经营性专用停车场和临时停车场的经营者，应当遵守下列规定：
（一）制定并落实经营服务、车辆停放、安全保卫、环境卫生、消防、防汛等管理制度和突发事件应急预案；
（二）在停车场入口显著位置明示停车场名称、收费标准、泊位数量、运营时间、监督投诉电话和实时余位数量等信息；
（三）按照规定妥善保管视频监控记录；
（四）按照收费标准收取停车费，出具税务发票或者财政票据；
（五）配备有充电设备的停车泊位应当设置标志、划定标线，保证充电设施正常运行；
（六）负责停车场出入口路面日常维护工作，保证路面完好无损；
（七）法律法规的其他规定。
分项义务 · 「公共停车场、经营性专用停车场和临时停车场的经营者，应当遵守下列规定：」
-/
def check_70263bde4585_28 := review .obligation 7
theorem rule_70263bde4585_28 (xs : List Item) :
    check_70263bde4585_28 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_70263bde4585_28 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_70263bde4585_28 (List.replicate 7 .yes) = .clear := by decide
example : check_70263bde4585_28 (List.replicate 7 .unknown) = .pending := by decide
example : check_70263bde4585_28 (List.replicate 6 .no) = .wrongCount := by decide

/- 《安康市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa
原文
第三十一条　道路停车泊位经营者应当履行下列职责：
（一）设置道路停车泊位标志牌，公布管理单位信息、收费标准、泊位数量、停放时段、停放方向、停放车辆类型和监督投诉电话；
（二）制定道路停车泊位停车秩序巡查和监管制度，并加强巡检巡查；
（三）维护其经营范围内的停车设施，保持道路停车泊位设施正常运行。
分项义务 · 「道路停车泊位经营者应当履行下列职责：」
-/
def check_70263bde4585_31 := review .obligation 3
theorem rule_70263bde4585_31 (xs : List Item) :
    check_70263bde4585_31 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_70263bde4585_31 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_70263bde4585_31 (List.replicate 3 .yes) = .clear := by decide
example : check_70263bde4585_31 (List.replicate 3 .unknown) = .pending := by decide
example : check_70263bde4585_31 (List.replicate 2 .no) = .wrongCount := by decide

/- 《安康市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa
原文
第三十三条　任何单位和个人未经许可不得实施下列行为：
（一）在城市道路范围内设置道路停车泊位；
（二）在公共停车泊位、未取得所有权或者专属使用权的停车泊位设置固定或者可移动障碍物妨碍机动车停放和通行，但因市政公用设施维护改造等需要影响泊位使用的除外；
（三）利用免费的公共停车场、道路停车泊位收费；
（四）通过圈地、划片等方式侵占公共场地，作为停车泊位使用或收费；
（五）违反法律法规规定的其他行为。
分项禁止 · 「任何单位和个人未经许可不得实施下列行为：」
-/
def check_70263bde4585_33 := review .prohibition 5
theorem rule_70263bde4585_33 (xs : List Item) :
    check_70263bde4585_33 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_70263bde4585_33 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_70263bde4585_33 (List.replicate 5 .no) = .clear := by decide
example : check_70263bde4585_33 (List.replicate 5 .unknown) = .pending := by decide
example : check_70263bde4585_33 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《安康市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa
原文
第三十四条　停放机动车辆应当遵守下列规定：
（一）按照标识方向或者道路顺行方向停放，服从停车场工作人员引导，有序停车；
（二）按规定缴纳停车费；
（三）不得损坏停车设施、设备；
（四）不得违法停放装载易燃易爆、有毒有害等危险物品的机动车；
（五）不得占用、堵塞、封闭消防车通道，妨碍消防车通行；
（六）不得占用、堵塞、封闭疏散通道、安全出口或者有其他妨碍安全疏散的行为；
（七）不得在停车场出入口、公交站点及设置有禁止停车标志、标线的路段停车；
（八）不得在禁止机动车停放的公园、广场、绿地等公共区域停放；
（九）因交通管制、现场管制、突发事件处置、应急抢险等特殊情况需要车辆驶离的，应当即时驶离；
（十）法律法规规定的其他情形。
分项义务 · 「停放机动车辆应当遵守下列规定：」
-/
def check_70263bde4585_34 := review .obligation 10
theorem rule_70263bde4585_34 (xs : List Item) :
    check_70263bde4585_34 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_70263bde4585_34 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_70263bde4585_34 (List.replicate 10 .yes) = .clear := by decide
example : check_70263bde4585_34 (List.replicate 10 .unknown) = .pending := by decide
example : check_70263bde4585_34 (List.replicate 9 .no) = .wrongCount := by decide

/- 《安康市汉调二黄艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e50ec274362b6
原文
第二条　本条例适用于本市行政区域内的汉调二黄艺术保护、传承和发展等活动。
地域和事项 · 「本条例适用于本市行政区域内的汉调二黄艺术保护、传承和发展等活动。」
-/
def domain_5b9ac36e4944_2 : Domain := ⟨"陕西省", "安康市", "的汉调二黄艺术保护、传承和发展等活动", false⟩
def check_5b9ac36e4944_2 := route domain_5b9ac36e4944_2
theorem rule_5b9ac36e4944_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5b9ac36e4944_2 p c fact other = .included ↔ territory domain_5b9ac36e4944_2 p c ∧
    fact domain_5b9ac36e4944_2.subject = .yes ∧ (domain_5b9ac36e4944_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5b9ac36e4944_2 p c fact other
example : check_5b9ac36e4944_2 "陕西省" "安康市" (fun _ => .yes) .no = .included := by decide
example : check_5b9ac36e4944_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5b9ac36e4944_2 "陕西省" "安康市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安康市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943abc8346503a
原文
第十一条　市、县级河湖长履行下列职责：
（一）组织领导所负责的河道管理保护工作，落实上级河湖长、本级总河湖长部署的工作；
（二）对所负责河道进行巡查，发现问题的，督促有关单位依法处理；
（三）组织审定并督促实施所负责河道的管理保护方案；
（四）协调跨区域、跨部门的河道管理和保护工作；
（五）组织开展所负责河道突出问题专项整治，协调解决整治中出现的问题；
（六）法律法规规定的其他职责。
分项义务 · 「市、县级河湖长履行下列职责：」
-/
def check_37668a2b39dc_11 := review .obligation 6
theorem rule_37668a2b39dc_11 (xs : List Item) :
    check_37668a2b39dc_11 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_37668a2b39dc_11 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_37668a2b39dc_11 (List.replicate 6 .yes) = .clear := by decide
example : check_37668a2b39dc_11 (List.replicate 6 .unknown) = .pending := by decide
example : check_37668a2b39dc_11 (List.replicate 5 .no) = .wrongCount := by decide

/- 《安康市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943abc8346503a
原文
第十二条　镇级河湖长履行下列职责：
（一）负责责任河道管理保护的具体工作，指导、协调和督促村级河湖长履行职责；
（二）开展河道经常性巡查，组织整改巡查发现的问题，不能解决的问题及时向本级总河湖长、上级河湖长、河长制工作机构或者相关部门报告；
（三）组织开展河道保洁等，配合上级河湖长、相关部门开展河道问题整治或者执法工作；
（四）完成上级河湖长和本级总河湖长交办的任务；
（五）法律法规规定的其他职责。
分项义务 · 「镇级河湖长履行下列职责：」
-/
def check_37668a2b39dc_12 := review .obligation 5
theorem rule_37668a2b39dc_12 (xs : List Item) :
    check_37668a2b39dc_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_37668a2b39dc_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_37668a2b39dc_12 (List.replicate 5 .yes) = .clear := by decide
example : check_37668a2b39dc_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_37668a2b39dc_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《安康市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943abc8346503a
原文
第十三条　市、县（市、区）、镇人民政府、街道办事处所确定的具体负责河湖长制工作的机构，履行下列职责：
（一）负责河湖长制工作的组织实施，研究制定相关管理规定，安排年度工作任务；
（二）对下级河湖长制工作和河湖长履职情况进行检查、评价、考核；
（三）协调处理跨界河流相关河湖长制工作；
（四）负责河湖长公示牌的设置、更新和维护；
（五）组织开展河湖长制工作培训；
（六）总河湖长、河湖长交办的其他事项。
分项义务 · 「市、县（市、区）、镇人民政府、街道办事处所确定的具体负责河湖长制工作的机构，履行下列职责：」
-/
def check_37668a2b39dc_13 := review .obligation 6
theorem rule_37668a2b39dc_13 (xs : List Item) :
    check_37668a2b39dc_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_37668a2b39dc_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_37668a2b39dc_13 (List.replicate 6 .yes) = .clear := by decide
example : check_37668a2b39dc_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_37668a2b39dc_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《安康市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943abc8346503a
原文
第二十五条　河道管理范围内禁止下列行为：
（一）修建围堤、阻水渠道、阻水道路；
（二）倾倒、弃置垃圾、矿渣、石渣、煤灰、泥土和其他废弃物；
（三）种植阻水林木、高秆作物（堤防防护林除外）；
（四）设置拦河渔具；
（五）丢弃船舶和浮动设施；
（六）堆放、倾倒、掩埋、排放污染水体的物体，在河道内清洗装贮过油类或者有毒污染物的车辆、容器；
（七）建设妨碍行洪的建筑物、构筑物以及从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的活动；
（八）在堤防和护堤地建房、放牧、开渠、打井、挖窖、葬坟、晒粮、存放物料、开采地下资源、进行考古发掘以及开展集市贸易活动；
（九）法律法规禁止的其他行为。
分项禁止 · 「河道管理范围内禁止下列行为：」
-/
def check_37668a2b39dc_25 := review .prohibition 9
theorem rule_37668a2b39dc_25 (xs : List Item) :
    check_37668a2b39dc_25 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_37668a2b39dc_25 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_37668a2b39dc_25 (List.replicate 9 .no) = .clear := by decide
example : check_37668a2b39dc_25 (List.replicate 9 .unknown) = .pending := by decide
example : check_37668a2b39dc_25 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《安康市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5a39a1af1
原文
第二条　本市行政区域内烟花爆竹燃放及其管理，适用本条例。
地域和事项 · 「本市行政区域内烟花爆竹燃放及其管理，适用本条例。」
-/
def domain_47d8b8d954ee_2 : Domain := ⟨"陕西省", "安康市", "烟花爆竹燃放及其管理", false⟩
def check_47d8b8d954ee_2 := route domain_47d8b8d954ee_2
theorem rule_47d8b8d954ee_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_47d8b8d954ee_2 p c fact other = .included ↔ territory domain_47d8b8d954ee_2 p c ∧
    fact domain_47d8b8d954ee_2.subject = .yes ∧ (domain_47d8b8d954ee_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_47d8b8d954ee_2 p c fact other
example : check_47d8b8d954ee_2 "陕西省" "安康市" (fun _ => .yes) .no = .included := by decide
example : check_47d8b8d954ee_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_47d8b8d954ee_2 "陕西省" "安康市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文
第二条　本市行政区域内的物业服务、物业管理及其监督管理活动，适用本条例。
本条例所称物业服务，是指物业服务人按照物业服务合同约定向业主提供建筑物及其附属设施设备维修养护、环境卫生和相关秩序的管理维护等服务。
本条例所称物业管理，是指业主对建筑物共有部分行使共同管理权，在物业服务区域内设立业主大会、选举业主委员会、选聘物业服务人、筹集和使用维修资金、使用和维护物业等活动。
本条例所称物业服务人包括物业服务企业和其他管理人。
地域和事项 · 「本市行政区域内的物业服务、物业管理及其监督管理活动，适用本条例。」
-/
def domain_653562bb8a03_2 : Domain := ⟨"陕西省", "安康市", "的物业服务、物业管理及其监督管理活动", false⟩
def check_653562bb8a03_2 := route domain_653562bb8a03_2
theorem rule_653562bb8a03_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_653562bb8a03_2 p c fact other = .included ↔ territory domain_653562bb8a03_2 p c ∧
    fact domain_653562bb8a03_2.subject = .yes ∧ (domain_653562bb8a03_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_653562bb8a03_2 p c fact other
example : check_653562bb8a03_2 "陕西省" "安康市" (fun _ => .yes) .no = .included := by decide
example : check_653562bb8a03_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_653562bb8a03_2 "陕西省" "安康市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文
第三十三条　业主委员会是业主大会的执行机构，由业主大会选举产生，向业主大会负责并报告工作，在村（社区）党组织的指导下工作，受业主大会和业主监督。业主委员会履行下列职责：
（一）召集业主大会会议，报告物业服务的实施情况；
（二）代表业主与物业服务人签订物业服务合同；
（三）及时了解业主、其他物业使用人的意见和建议，监督和协助物业服务人履行物业服务合同；
（四）监督管理规约的实施；
（五）业主大会赋予的其他职责。
分项义务 · 「业主委员会履行下列职责：」
-/
def check_653562bb8a03_33 := review .obligation 5
theorem rule_653562bb8a03_33 (xs : List Item) :
    check_653562bb8a03_33 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_653562bb8a03_33 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_653562bb8a03_33 (List.replicate 5 .yes) = .clear := by decide
example : check_653562bb8a03_33 (List.replicate 5 .unknown) = .pending := by decide
example : check_653562bb8a03_33 (List.replicate 4 .no) = .wrongCount := by decide

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文
第三十七条　业主委员会成员不得有下列行为：
（一）接受本物业服务区域的物业服务人及其利害关系人提供的利益或者财物；
（二）干扰、阻挠、妨碍业主大会行使职权或者不执行业主共同决定事项；
（三）虚构、篡改、隐匿、毁弃物业服务与管理活动中形成的文件资料或者擅自使用业主大会、业主委员会印章；
（四）违反业主大会议事规则或者未经业主大会授权，擅自与物业服务人签订、修改物业服务合同；
（五）泄露或者违法使用业主信息；
（六）承揽本物业服务区域的物业服务人的业务或者推荐他人到该物业服务人处工作；
（七）其他可能妨碍公正履职或者损害业主利益的行为。
街道办事处或者镇人民政府应当对业主委员会及其成员的履职情况予以监督。对于业主委员会及其成员履职中违反法律、法规的行为，应当及时制止和通报全体业主，并向业主大会提出撤销业主委员会成员资格或者重新选举业主委员会的建议。
分项禁止 · 「业主委员会成员不得有下列行为：」
-/
def check_653562bb8a03_37 := review .prohibition 7
theorem rule_653562bb8a03_37 (xs : List Item) :
    check_653562bb8a03_37 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_653562bb8a03_37 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_653562bb8a03_37 (List.replicate 7 .no) = .clear := by decide
example : check_653562bb8a03_37 (List.replicate 7 .unknown) = .pending := by decide
example : check_653562bb8a03_37 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文
第三十八条　业主委员会成员因健康或者其他原因丧失履行职责能力、丧失民事行为能力、物业转让和灭失、被判处刑罚失去人身自由等原因，其成员资格自然终止。
业主委员会成员有下列情形之一的，经业主共同决定，业主委员会成员资格终止：
（一）自行提出辞职的；
（二）不履行业主委员会成员职责或者无正当理由三次不参加业主委员会会议的；
（三）不履行业主义务、不遵守管理规约情节严重的；
（四）本人、配偶及其近亲属在本物业服务区域的物业服务人处任职的；
（五）有违反本条例第三十七条规定的禁止性行为的；
（六）其他原因不宜担任业主委员会成员的。
物业服务区域内占业主总人数百分之二十以上的业主联名，可以向业主大会和业主委员会提出罢免业主委员会成员资格的建议。业主委员会收到罢免建议之日起三十日内组织召开业主大会临时会议。业主委员会收到罢免建议之日起三十日内未组织召开业主大会临时会议的，提出罢免建议的业主可以请求所在地街道办事处或者镇人民政府责令其三十日内组织召开；逾期仍未召开的，由街道办事处或者镇人民政府组织召开临时业主大会。
列举情形之一 · 「业主委员会成员有下列情形之一的，经业主共同决定，业主委员会成员资格终止：」
-/
def check_653562bb8a03_38 := review .alternative 6
theorem rule_653562bb8a03_38 (xs : List Item) :
    check_653562bb8a03_38 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_653562bb8a03_38 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_653562bb8a03_38 (List.replicate 6 .no) = .clear := by decide
example : check_653562bb8a03_38 (List.replicate 6 .unknown) = .pending := by decide
example : check_653562bb8a03_38 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文
第五十四条　物业服务人应当按照法律、法规规定和物业服务合同约定提供物业服务，不得有下列行为：
（一）擅自改变物业服务区域内公共建筑、物业服务用房以及其他共有部分和共用设施设备的用途；
（二）擅自占用或者擅自允许他人占用物业服务区域内道路、绿地、场地等共有部分和共用设施设备开办停车场、设置广告等经营活动；
（三）骗取、挪用或者侵占维修资金；
（四）将应当提供的全部物业服务转委托给第三人，或者将全部物业服务支解后分别转委托给第三人；
（五）物业服务合同终止前，擅自停止物业服务；
（六）擅自增加收费项目、提高收费标准或者重复收费；
（七）借装修管理名义，约束业主或者以指定装修人和限定装修材料等方式变相约束业主；
（八）非法限制业主进出物业服务区域及楼栋，骚扰、恐吓、打击报复业主，擅自停电、停水、停热（冷）、停燃气等；
（九）泄露或违法使用业主信息；
（十）将物业服务人办公、生活的自用水电费用，物业服务区域内地下停车场、绿化养护、水池喷泉、值班室、保安亭或者开展庆祝、宣传等公共活动的水电费用，利用共有部分、共用设施设备开展经营活动的水电费用纳入业主分摊；
（十一）拖欠应承担的园林绿化用水、消防用水、公共照明用电、垃圾清运等费用；
（十二）同意、默许业主破坏或者变动房屋承重结构、主体结构、楼顶加层的；
（十三）法律、法规和管理规约禁止的其他行为。
物业服务人有前款规定行为之一的，按照法律、法规规定或者物业服务合同约定承担法律责任，并由县（市、区）住房和城乡建设主管部门记入物业服务人信用档案。
分项禁止 · 「物业服务人应当按照法律、法规规定和物业服务合同约定提供物业服务，不得有下列行为：」
-/
def check_653562bb8a03_54 := review .prohibition 13
theorem rule_653562bb8a03_54 (xs : List Item) :
    check_653562bb8a03_54 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_653562bb8a03_54 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_653562bb8a03_54 (List.replicate 13 .no) = .clear := by decide
example : check_653562bb8a03_54 (List.replicate 13 .unknown) = .pending := by decide
example : check_653562bb8a03_54 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文
第二条　本市行政区域内的生态文明建设，适用本条例。
本条例所称生态文明建设，是指尊重自然、顺应自然、保护自然，为实现人与自然和谐共生、良性循环、可持续发展而开展的建设及其相关活动。
地域和事项 · 「本市行政区域内的生态文明建设，适用本条例。」
-/
def domain_5d7e0c0b3893_2 : Domain := ⟨"陕西省", "安康市", "的生态文明建设", false⟩
def check_5d7e0c0b3893_2 := route domain_5d7e0c0b3893_2
theorem rule_5d7e0c0b3893_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5d7e0c0b3893_2 p c fact other = .included ↔ territory domain_5d7e0c0b3893_2 p c ∧
    fact domain_5d7e0c0b3893_2.subject = .yes ∧ (domain_5d7e0c0b3893_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5d7e0c0b3893_2 p c fact other
example : check_5d7e0c0b3893_2 "陕西省" "安康市" (fun _ => .yes) .no = .included := by decide
example : check_5d7e0c0b3893_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5d7e0c0b3893_2 "陕西省" "安康市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安康市硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5c7101af3
原文
第二条　本市行政区域内硒资源的保护、利用与管理，适用本条例。
本条例所称硒资源，是指在自然条件下形成的硒含量达到一定指标的土壤、水和岩石等资源。
地域和事项 · 「本市行政区域内硒资源的保护、利用与管理，适用本条例。」
-/
def domain_cb192b0190a6_2 : Domain := ⟨"陕西省", "安康市", "硒资源的保护、利用与管理", false⟩
def check_cb192b0190a6_2 := route domain_cb192b0190a6_2
theorem rule_cb192b0190a6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cb192b0190a6_2 p c fact other = .included ↔ territory domain_cb192b0190a6_2 p c ∧
    fact domain_cb192b0190a6_2.subject = .yes ∧ (domain_cb192b0190a6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cb192b0190a6_2 p c fact other
example : check_cb192b0190a6_2 "陕西省" "安康市" (fun _ => .yes) .no = .included := by decide
example : check_cb192b0190a6_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cb192b0190a6_2 "陕西省" "安康市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安康市硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5c7101af3
原文
第十二条　硒资源保护地内禁止下列行为：
（一）非法开山、采石、挖砂、取土；
（二）未经批准擅自取水或者未依照批准的取水许可规定条件取水的，但是家庭生活和零星散养、圈养畜禽饮用等少量取水的除外；
（三）向农用地排放重金属或者其他有毒有害物质含量超标的污水、污泥，以及可能造成土壤污染的清淤底泥、尾矿、矿渣；
（四）非法建设工业固体废物集中贮存、处置的设施、场所和生活垃圾填埋场；
（五）法律法规禁止的其他破坏硒资源的行为。
分项禁止 · 「硒资源保护地内禁止下列行为：」
-/
def check_cb192b0190a6_12 := review .prohibition 5
theorem rule_cb192b0190a6_12 (xs : List Item) :
    check_cb192b0190a6_12 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_cb192b0190a6_12 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_cb192b0190a6_12 (List.replicate 5 .no) = .clear := by decide
example : check_cb192b0190a6_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_cb192b0190a6_12 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《安康市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e09eea7e2d0c
原文
第二十四条　不可移动红色文化遗存保护管理责任人应当履行下列责任：
（一）做好日常保养、维护和修缮，保持风貌完整；
（二）开展日常巡查检查，采取防火、防盗、防损坏等有效措施，确保遗存安全；
（三）发现重大险情或者隐患，立即向所在地镇人民政府、街道办事处报告并依法采取相应抢救保护措施；
（四）配合有关部门开展监督检查、宣传教育等活动；
（五）对外开放的，组织做好必要的参观人员管理；
（六）法律法规规定的其他责任。
保护管理责任人不具备保护能力的，不可移动红色文化遗存所在地的县（市、区）人民政府应当采取措施予以保护。
分项义务 · 「不可移动红色文化遗存保护管理责任人应当履行下列责任：」
-/
def check_279066df337a_24 := review .obligation 6
theorem rule_279066df337a_24 (xs : List Item) :
    check_279066df337a_24 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_279066df337a_24 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_279066df337a_24 (List.replicate 6 .yes) = .clear := by decide
example : check_279066df337a_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_279066df337a_24 (List.replicate 5 .no) = .wrongCount := by decide

/- 《安康市街道居民议事工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db90a54aa7b36
原文
第二条　本市行政区域内的街道居民议事工作，适用本规定。
地域和事项 · 「本市行政区域内的街道居民议事工作，适用本规定。」
-/
def domain_f027bfb22b4c_2 : Domain := ⟨"陕西省", "安康市", "的街道居民议事工作", false⟩
def check_f027bfb22b4c_2 := route domain_f027bfb22b4c_2
theorem rule_f027bfb22b4c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f027bfb22b4c_2 p c fact other = .included ↔ territory domain_f027bfb22b4c_2 p c ∧
    fact domain_f027bfb22b4c_2.subject = .yes ∧ (domain_f027bfb22b4c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f027bfb22b4c_2 p c fact other
example : check_f027bfb22b4c_2 "陕西省" "安康市" (fun _ => .yes) .no = .included := by decide
example : check_f027bfb22b4c_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f027bfb22b4c_2 "陕西省" "安康市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安康市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943ab983853b30
原文
第十五条　市、县（市、区）人民政府应当对陕南民歌代表性传承人给予场所、经费等支持，保障其开展传承传播活动。鼓励陕南民歌代表性传承人、艺术家设立传习所（工作室）开展传承传播活动。
陕南民歌代表性传承人选按照非物质文化遗产代表性项目的代表性传承人认定程序执行。传承人应当履行下列义务：
（一）开展传承活动，培养后继人才；
（二）妥善保存相关的实物、资料；
（三）配合文化主管部门和其他有关部门进行非物质文化遗产调查；
（四）参与非物质文化遗产公益性宣传。
分项义务 · 「传承人应当履行下列义务：」
-/
def check_335dc8225a58_15 := review .obligation 4
theorem rule_335dc8225a58_15 (xs : List Item) :
    check_335dc8225a58_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_335dc8225a58_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_335dc8225a58_15 (List.replicate 4 .yes) = .clear := by decide
example : check_335dc8225a58_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_335dc8225a58_15 (List.replicate 3 .no) = .wrongCount := by decide

end LocalLaw.Supplement
