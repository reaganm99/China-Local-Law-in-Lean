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

/- 《威海市停车管理和服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a58e85a25cd
原文
第二十三条　公共停车场和道路停车泊位的经营者或者管理者应当遵守下列规定：
（一）在显著位置明示停车场名称、停车类型、停车泊位数量、服务电话和监督电话等事项；
（二）遵循车辆先到达先使用原则，无正当理由不得拒绝提供车辆停放服务；
（三）不得出售或者以专用车位形式出租公共停车泊位；
（四）保持停车场内环境卫生整洁干净、标志标线清晰完整、设施设备完好、路面平整；
（五）定期清点停车场内车辆，发现可疑车辆，及时向公安机关报告；
（六）法律、法规规定的其他事项。
经营性停车场和经营性道路停车泊位，除应当遵守前款规定外，还应当在显著位置明示收费标准、收费依据。
公安机关交通管理部门应当定期对停车场的管理制度和设施设备的运行情况进行监督检查，督促停车场经营者或者管理者纠正不符合本条前两款规定的行为。
分项义务 · 「公共停车场和道路停车泊位的经营者或者管理者应当遵守下列规定：」
-/
def check_b1f0c753829c_23 := review .obligation 6
theorem rule_b1f0c753829c_23 (xs : List Item) :
    check_b1f0c753829c_23 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b1f0c753829c_23 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b1f0c753829c_23 (List.replicate 6 .yes) = .clear := by decide
example : check_b1f0c753829c_23 (List.replicate 6 .unknown) = .pending := by decide
example : check_b1f0c753829c_23 (List.replicate 5 .no) = .wrongCount := by decide

/- 《威海市停车管理和服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a58e85a25cd
原文
第二十八条　机动车驾驶人在公共停车场停放车辆时应当遵守下列规定：
（一）遵守管理制度，服从管理人员指挥；
（二）按照停车泊位标示有序停放车辆，不得占用公共通道；
（三）非残疾人驾驶的机动车不得占用无障碍停车泊位；
（四）在非充电状态下不得占用充电停车泊位；
（五）车辆不得装载易燃、易爆、剧毒、放射性或者其他危险物品；
（六）法律、法规规定的其他事项。
分项义务 · 「机动车驾驶人在公共停车场停放车辆时应当遵守下列规定：」
-/
def check_b1f0c753829c_28 := review .obligation 6
theorem rule_b1f0c753829c_28 (xs : List Item) :
    check_b1f0c753829c_28 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b1f0c753829c_28 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b1f0c753829c_28 (List.replicate 6 .yes) = .clear := by decide
example : check_b1f0c753829c_28 (List.replicate 6 .unknown) = .pending := by decide
example : check_b1f0c753829c_28 (List.replicate 5 .no) = .wrongCount := by decide

/- 《威海市停车管理和服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a58e85a25cd
原文
第二十九条　机动车驾驶人在道路停车泊位停车时应当遵守下列规定：
（一）在允许时段停放车辆；
（二）按照标示方向或者顺向停放车辆，不得压线、跨线；
（三）按照标准缴纳道路停车泊位占用费；
（四）因自然灾害、恶劣气象条件或者重大交通事故等严重影响交通安全而采取交通管制措施时，机动车应当按照要求立即驶离；
（五）法律、法规规定的其他事项。
分项义务 · 「机动车驾驶人在道路停车泊位停车时应当遵守下列规定：」
-/
def check_b1f0c753829c_29 := review .obligation 5
theorem rule_b1f0c753829c_29 (xs : List Item) :
    check_b1f0c753829c_29 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b1f0c753829c_29 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b1f0c753829c_29 (List.replicate 5 .yes) = .clear := by decide
example : check_b1f0c753829c_29 (List.replicate 5 .unknown) = .pending := by decide
example : check_b1f0c753829c_29 (List.replicate 4 .no) = .wrongCount := by decide

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文
第二条　本市行政区域内城乡居民基本养老服务保障及其监督管理工作，适用本条例。
地域和事项 · 「本市行政区域内城乡居民基本养老服务保障及其监督管理工作，适用本条例。」
-/
def domain_f9d788f9021c_2 : Domain := ⟨"山东省", "威海市", "城乡居民基本养老服务保障及其监督管理工作", false⟩
def check_f9d788f9021c_2 := route domain_f9d788f9021c_2
theorem rule_f9d788f9021c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f9d788f9021c_2 p c fact other = .included ↔ territory domain_f9d788f9021c_2 p c ∧
    fact domain_f9d788f9021c_2.subject = .yes ∧ (domain_f9d788f9021c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f9d788f9021c_2 p c fact other
example : check_f9d788f9021c_2 "山东省" "威海市" (fun _ => .yes) .no = .included := by decide
example : check_f9d788f9021c_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f9d788f9021c_2 "山东省" "威海市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《威海市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b7ef611f3bea
原文
第二条　本市行政区域内山体的保护、修复、利用、管理以及其他相关活动，适用本条例。
地域和事项 · 「本市行政区域内山体的保护、修复、利用、管理以及其他相关活动，适用本条例。」
-/
def domain_59c3e7be575d_2 : Domain := ⟨"山东省", "威海市", "山体的保护、修复、利用、管理以及其他相关活动", false⟩
def check_59c3e7be575d_2 := route domain_59c3e7be575d_2
theorem rule_59c3e7be575d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_59c3e7be575d_2 p c fact other = .included ↔ territory domain_59c3e7be575d_2 p c ∧
    fact domain_59c3e7be575d_2.subject = .yes ∧ (domain_59c3e7be575d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_59c3e7be575d_2 p c fact other
example : check_59c3e7be575d_2 "山东省" "威海市" (fun _ => .yes) .no = .included := by decide
example : check_59c3e7be575d_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_59c3e7be575d_2 "山东省" "威海市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《威海市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
原文
第五条　市、区（县级市）精神文明建设委员会统筹推进本行政区域内的文明行为促进工作，其所属的精神文明建设工作机构负责文明行为促进工作的组织实施，履行下列职责：
（一）拟订文明行为促进工作规划和计划；
（二）指导开展各类志愿服务活动；
（三）指导各行业主管部门、行业协会制定行业行为规范，并监督落实；
（四）指导、协调相关部门开展文明行为促进工作；
（五）督促、检查文明行为促进工作落实情况；
（六）定期评估和通报本条例的实施情况；
（七）督导相关部门受理并按照规定办理有关举报、投诉；
（八）其他文明行为促进工作。
市、区（县级市）应当建立文明行为促进工作联席会议制度，协调解决有关重大问题。
分项义务 · 「市、区（县级市）精神文明建设委员会统筹推进本行政区域内的文明行为促进工作，其所属的精神文明建设工作机构负责文明行为促进工作的组织实施，履行下列职责：」
-/
def check_7605d4e0e6dc_5 := review .obligation 8
theorem rule_7605d4e0e6dc_5 (xs : List Item) :
    check_7605d4e0e6dc_5 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_7605d4e0e6dc_5 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_7605d4e0e6dc_5 (List.replicate 8 .yes) = .clear := by decide
example : check_7605d4e0e6dc_5 (List.replicate 8 .unknown) = .pending := by decide
example : check_7605d4e0e6dc_5 (List.replicate 7 .no) = .wrongCount := by decide

/- 《威海市文登西洋参保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c548600c55486
原文
第十四条　文登西洋参生产经营者在对文登西洋参进行清洗、烘干、切片等加工过程中，应当遵守下列规范：
（一）使用符合国家生活饮用水卫生标准的水源，不得使用对人体健康有害的添加剂以及其他化学物质进行浸泡、清洗、保鲜；
（二）不得将残、次、病、烂的文登西洋参投入加工流程；
（三）采用科学工艺，防止皂苷、多糖等活性成分流失；
（四）加工场所、设施设备以及工具应当符合食品安全和卫生相关要求，保持清洁卫生，不得使用有毒有害物质或者可能污染产品的材料接触原料以及半成品。
分项义务 · 「文登西洋参生产经营者在对文登西洋参进行清洗、烘干、切片等加工过程中，应当遵守下列规范：」
-/
def check_f1b72052fde5_14 := review .obligation 4
theorem rule_f1b72052fde5_14 (xs : List Item) :
    check_f1b72052fde5_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_f1b72052fde5_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_f1b72052fde5_14 (List.replicate 4 .yes) = .clear := by decide
example : check_f1b72052fde5_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_f1b72052fde5_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《威海市气瓶安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018635325f8b26d3
原文
第二十五条　使用瓶装燃气从事餐饮服务活动的，除了应当遵守本条例第二十四条规定以外，还应当遵守下列规定：
（一）不得在公共用餐区域、大中型商店建筑内的厨房设置燃气气瓶；
（二）不得在用气房间内使用含瓶装燃气在内的两种以上燃料；
（三）安装、放置气瓶和燃气燃烧器具不得影响逃生通道的使用。
分项义务 · 「使用瓶装燃气从事餐饮服务活动的，除了应当遵守本条例第二十四条规定以外，还应当遵守下列规定：」
-/
def check_1dd54055c470_25 := review .obligation 3
theorem rule_1dd54055c470_25 (xs : List Item) :
    check_1dd54055c470_25 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_1dd54055c470_25 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_1dd54055c470_25 (List.replicate 3 .yes) = .clear := by decide
example : check_1dd54055c470_25 (List.replicate 3 .unknown) = .pending := by decide
example : check_1dd54055c470_25 (List.replicate 2 .no) = .wrongCount := by decide

/- 《威海市气瓶安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018635325f8b26d3
原文
第二十六条　燃气机动车所有人或者驾驶人应当遵守下列规定：
（一）需要更换车用气瓶的，应当选择使用符合相关安全技术规范和标准的车用气瓶；
（二）在车用气瓶检验有效期届满前一个月，向气瓶检验机构提出定期检验申请并及时送交检验；
（三）发生交通事故可能影响车用气瓶安全的，应当及时将车用气瓶送交检验，经检验合格的可以继续使用；
（四）配合车用气瓶充装单位录入车用气瓶安装信息和机动车登记信息；
（五）车辆报废时，车用气瓶随同报废，并办理气瓶注销登记。
分项义务 · 「燃气机动车所有人或者驾驶人应当遵守下列规定：」
-/
def check_1dd54055c470_26 := review .obligation 5
theorem rule_1dd54055c470_26 (xs : List Item) :
    check_1dd54055c470_26 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_1dd54055c470_26 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_1dd54055c470_26 (List.replicate 5 .yes) = .clear := by decide
example : check_1dd54055c470_26 (List.replicate 5 .unknown) = .pending := by decide
example : check_1dd54055c470_26 (List.replicate 4 .no) = .wrongCount := by decide

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文
第十四条　水路运输船舶有下列情形之一的，应当向海事管理机构报告船位和动态信息：
（一）进出港、靠离泊、进入报告线；
（二）在港口、锚地水域锚泊；
（三）在港口、锚地、船舶定线制和报告制水域发生故障；
（四）法律、法规和规章规定的其他情形。
渔业船舶进出港时应当向海洋发展行政管理部门报告。
列举情形之一 · 「水路运输船舶有下列情形之一的，应当向海事管理机构报告船位和动态信息：」
-/
def check_8fc48d1f0467_14 := review .alternative 4
theorem rule_8fc48d1f0467_14 (xs : List Item) :
    check_8fc48d1f0467_14 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_8fc48d1f0467_14 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_8fc48d1f0467_14 (List.replicate 4 .no) = .clear := by decide
example : check_8fc48d1f0467_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_8fc48d1f0467_14 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文
第三十四条　休闲船舶经营人应当遵守下列规定：
（一）制定安全营运管理制度和船员岗位职责，编制突发事件应急预案；
（二）配备安全管理人员，定期开展培训和安全生产宣传教育，组织应急演练；
（三）制定乘客安全须知，并张贴于经营场所和休闲船舶显著位置；
（四）为船舶配备足量合格的灭火器、救生衣、救生圈等应急救助设施设备；
（五）建立船舶安全营运档案，做好船舶检修、船员培训和船舶营运情况记录；
（六）法律、法规和规章规定的其他要求。
鼓励休闲船舶经营人投保承运人责任保险和安全生产责任保险。
分项义务 · 「休闲船舶经营人应当遵守下列规定：」
-/
def check_8fc48d1f0467_34 := review .obligation 6
theorem rule_8fc48d1f0467_34 (xs : List Item) :
    check_8fc48d1f0467_34 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_8fc48d1f0467_34 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_8fc48d1f0467_34 (List.replicate 6 .yes) = .clear := by decide
example : check_8fc48d1f0467_34 (List.replicate 6 .unknown) = .pending := by decide
example : check_8fc48d1f0467_34 (List.replicate 5 .no) = .wrongCount := by decide

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文
第三十五条　休闲船舶航行、停泊和作业，应当遵守下列规定：
（一）在经验收合格的码头、临时停泊点或者浮动设施上下乘客；
（二）在核定的数量范围内载客或者乘员；
（三）保持安全航速；
（四）禁止酒后或者服用国家管制的精神药品、麻醉药品后驾驶；
（五）在开航前对乘客进行航前安全教育，并督促乘客按照规范要求穿着救生衣、乘坐船舶；
（六）法律、法规和规章规定的其他安全规定。
分项义务 · 「休闲船舶航行、停泊和作业，应当遵守下列规定：」
-/
def check_8fc48d1f0467_35 := review .obligation 6
theorem rule_8fc48d1f0467_35 (xs : List Item) :
    check_8fc48d1f0467_35 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_8fc48d1f0467_35 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_8fc48d1f0467_35 (List.replicate 6 .yes) = .clear := by decide
example : check_8fc48d1f0467_35 (List.replicate 6 .unknown) = .pending := by decide
example : check_8fc48d1f0467_35 (List.replicate 5 .no) = .wrongCount := by decide

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文
第三十七条　有下列情形之一的，休闲船舶不得出海航行：
（一）能见度低于一千米；
（二）海上风力达到五级以上或者虽然风力没有达到五级以上但是超过船舶抗风浪等级；
（三）其他严重影响船舶航行安全的恶劣天气或者海况。
除遵守前款规定外，不具备夜航条件的休闲旅游船舶和经营性休闲渔业船舶在日落后至次日日出前不得出海航行。
列举情形之一 · 「有下列情形之一的，休闲船舶不得出海航行：」
-/
def check_8fc48d1f0467_37 := review .alternative 3
theorem rule_8fc48d1f0467_37 (xs : List Item) :
    check_8fc48d1f0467_37 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_8fc48d1f0467_37 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_8fc48d1f0467_37 (List.replicate 3 .no) = .clear := by decide
example : check_8fc48d1f0467_37 (List.replicate 3 .unknown) = .pending := by decide
example : check_8fc48d1f0467_37 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《威海市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d725a00a6b
原文
第二十四条　海洋牧场平台临时登乘人员应当遵守下列规定：
（一）遵守管理制度和操作规程，服从平台管理人员管理，接受必要的安全检查；
（二）穿着符合标准的救生衣；
（三）不得携带易燃、易爆等危险物品；
（四）不得从事危及他人和自身安全的危险活动；
（五）不得向海洋中抛投垃圾；
（六）法律、法规规定的其他要求。
分项义务 · 「海洋牧场平台临时登乘人员应当遵守下列规定：」
-/
def check_d5cae19aab85_24 := review .obligation 6
theorem rule_d5cae19aab85_24 (xs : List Item) :
    check_d5cae19aab85_24 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_d5cae19aab85_24 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_d5cae19aab85_24 (List.replicate 6 .yes) = .clear := by decide
example : check_d5cae19aab85_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_d5cae19aab85_24 (List.replicate 5 .no) = .wrongCount := by decide

/- 《威海市温泉资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3580269232e3
原文
第二条　本条例适用于本市行政区域内温泉资源的保护、开发利用和监督管理等活动。
本条例所称温泉资源，是指受地质作用形成，蕴藏在地壳内部或者溢出地表，温度25℃以上的地热水资源。
地域和事项 · 「本条例适用于本市行政区域内温泉资源的保护、开发利用和监督管理等活动。」
-/
def domain_5aebaae81f5b_2 : Domain := ⟨"山东省", "威海市", "温泉资源的保护、开发利用和监督管理等活动", false⟩
def check_5aebaae81f5b_2 := route domain_5aebaae81f5b_2
theorem rule_5aebaae81f5b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5aebaae81f5b_2 p c fact other = .included ↔ territory domain_5aebaae81f5b_2 p c ∧
    fact domain_5aebaae81f5b_2.subject = .yes ∧ (domain_5aebaae81f5b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5aebaae81f5b_2 p c fact other
example : check_5aebaae81f5b_2 "山东省" "威海市" (fun _ => .yes) .no = .included := by decide
example : check_5aebaae81f5b_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5aebaae81f5b_2 "山东省" "威海市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《威海市生活垃圾资源化利用规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02405d73f7d8d
原文
第十六条　厨余垃圾处理单位应当遵守下列规定：
（一）配备符合要求的厨余垃圾处理设施、设备，并保持正常运转；
（二）按照相关标准规范接收、处理厨余垃圾；
（三）采取防止污染环境的措施；
（四）建立处理台账，对每日收集、处理的厨余垃圾进行登记，并定期向环境卫生主管部门报送相关信息；
（五）按照国家有关规定安装使用监测设备，实时监测污染物的排放情况，将污染排放数据实时公开，监测设备应当与生态环境主管部门的监控设备联网。
分项义务 · 「厨余垃圾处理单位应当遵守下列规定：」
-/
def check_4bcd00716b3e_16 := review .obligation 5
theorem rule_4bcd00716b3e_16 (xs : List Item) :
    check_4bcd00716b3e_16 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_4bcd00716b3e_16 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_4bcd00716b3e_16 (List.replicate 5 .yes) = .clear := by decide
example : check_4bcd00716b3e_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_4bcd00716b3e_16 (List.replicate 4 .no) = .wrongCount := by decide

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文
第二条　本市行政区域内的精致城市建设，适用本条例。
本条例所称精致城市，是指秉承励精致远、追求卓越的精神，对城市规划、建设、管理、服务等相关要素进行优化和规制，构建的特色鲜明、包容和谐、宜居宜业、安全韧性的生态文明城市类型。
地域和事项 · 「本市行政区域内的精致城市建设，适用本条例。」
-/
def domain_a351da003a05_2 : Domain := ⟨"山东省", "威海市", "的精致城市建设", false⟩
def check_a351da003a05_2 := route domain_a351da003a05_2
theorem rule_a351da003a05_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a351da003a05_2 p c fact other = .included ↔ territory domain_a351da003a05_2 p c ∧
    fact domain_a351da003a05_2.subject = .yes ∧ (domain_a351da003a05_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a351da003a05_2 p c fact other
example : check_a351da003a05_2 "山东省" "威海市" (fun _ => .yes) .no = .included := by decide
example : check_a351da003a05_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a351da003a05_2 "山东省" "威海市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《威海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce
原文
第二条　本条例适用于本市行政区域内的节约用水（以下简称节水）及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内的节约用水（以下简称节水）及其监督管理活动。」
-/
def domain_96c2df1d4fe3_2 : Domain := ⟨"山东省", "威海市", "的节约用水（以下简称节水）及其监督管理活动", false⟩
def check_96c2df1d4fe3_2 := route domain_96c2df1d4fe3_2
theorem rule_96c2df1d4fe3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_96c2df1d4fe3_2 p c fact other = .included ↔ territory domain_96c2df1d4fe3_2 p c ∧
    fact domain_96c2df1d4fe3_2.subject = .yes ∧ (domain_96c2df1d4fe3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_96c2df1d4fe3_2 p c fact other
example : check_96c2df1d4fe3_2 "山东省" "威海市" (fun _ => .yes) .no = .included := by decide
example : check_96c2df1d4fe3_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_96c2df1d4fe3_2 "山东省" "威海市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《威海市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a024073fc05fb7
原文
第二条　本条例适用于本市行政区域内饮用水水源地的保护与管理工作。
地域和事项 · 「本条例适用于本市行政区域内饮用水水源地的保护与管理工作。」
-/
def domain_ccbaa8488601_2 : Domain := ⟨"山东省", "威海市", "饮用水水源地的保护与管理工作", false⟩
def check_ccbaa8488601_2 := route domain_ccbaa8488601_2
theorem rule_ccbaa8488601_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ccbaa8488601_2 p c fact other = .included ↔ territory domain_ccbaa8488601_2 p c ∧
    fact domain_ccbaa8488601_2.subject = .yes ∧ (domain_ccbaa8488601_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ccbaa8488601_2 p c fact other
example : check_ccbaa8488601_2 "山东省" "威海市" (fun _ => .yes) .no = .included := by decide
example : check_ccbaa8488601_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ccbaa8488601_2 "山东省" "威海市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
