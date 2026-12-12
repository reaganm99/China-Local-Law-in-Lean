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

/- 《河池市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c75f25b00af
原文
第十条　在限制养犬区内携犬出行应当遵守下列规定：
（一）为犬只佩戴犬牌、用长度一米五以内的犬绳（链）牵引，使犬只保持在可控范围；
（二）采取佩戴嘴套等有效措施防止、制止犬只吠叫、撕咬等扰民和伤人行为，主动避让老年人、残疾人、孕妇和儿童；
（三）随身携带清洁用具，即时清除犬只粪便。
任何单位和个人都有权劝阻或者举报违反上述规定的行为。
分项义务 · 「在限制养犬区内携犬出行应当遵守下列规定：」
-/
def check_02590ca1111b_10 := review .obligation 3
theorem rule_02590ca1111b_10 (xs : List Item) :
    check_02590ca1111b_10 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_02590ca1111b_10 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_02590ca1111b_10 (List.replicate 3 .yes) = .clear := by decide
example : check_02590ca1111b_10 (List.replicate 3 .unknown) = .pending := by decide
example : check_02590ca1111b_10 (List.replicate 2 .no) = .wrongCount := by decide

/- 《河池市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d
原文
第三十二条　集贸市场开办者或者管理人应当遵守下列规定：
（一）实行市容环境卫生责任区制度，设有专职卫生监督员和日常保洁人员；
（二）设置统一的密闭式垃圾收集容器及符合卫生管理规范的废弃物集中收集垃圾房（箱），并定期清洗；
（三）保持市场内地面干燥、清洁，无乱张贴、乱涂写、乱刻画、乱吊挂、乱堆放、乱搭盖及垃圾堆积等现象；
（四）保持公共厕所的清洁卫生及设施的正常使用，达到市政公厕二类及以上标准；
（五）规范市场车辆停放，确保市场道路畅通。
集贸市场内的摊位经营者应当配备垃圾收集容器，不乱扔垃圾、乱排污水，不跨门槛、超摊位、占用公共通道经营，保持摊位和经营场所环境卫生整洁。
分项义务 · 「集贸市场开办者或者管理人应当遵守下列规定：」
-/
def check_95c5dd905a4d_32 := review .obligation 5
theorem rule_95c5dd905a4d_32 (xs : List Item) :
    check_95c5dd905a4d_32 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_95c5dd905a4d_32 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_95c5dd905a4d_32 (List.replicate 5 .yes) = .clear := by decide
example : check_95c5dd905a4d_32 (List.replicate 5 .unknown) = .pending := by decide
example : check_95c5dd905a4d_32 (List.replicate 4 .no) = .wrongCount := by decide

/- 《河池市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c016e7d902db
原文
第十二条　排放建筑垃圾的施工现场应当符合下列规定：
（一）工地周边设置符合相关技术规范的围蔽设施；
（二）硬化施工现场出入口道路，对驶出施工现场的车辆进行除泥除尘处理；
（三）施工期间采取措施避免扬尘，新建、改建、扩建或者拆除建筑物应当采取喷淋除尘措施并设置立体式遮挡尘土的防护设施；
（四）配备施工现场建筑垃圾排放管理人员，监督建筑垃圾装载；
（五）法律、法规、规章规定的其他要求。
分项义务 · 「排放建筑垃圾的施工现场应当符合下列规定：」
-/
def check_409349986b61_12 := review .obligation 5
theorem rule_409349986b61_12 (xs : List Item) :
    check_409349986b61_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_409349986b61_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_409349986b61_12 (List.replicate 5 .yes) = .clear := by decide
example : check_409349986b61_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_409349986b61_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《河池市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c016e7d902db
原文
第十八条　运输企业或者个人在运输建筑垃圾过程中应当遵守下列规定：
（一）不得运输未取得排放许可的建筑垃圾，但符合本条例第十一条规定的除外；
（二）按照规定的线路、时间运至经许可的建筑垃圾消纳场；
（三）保持车辆外部整洁，禁止带泥驶入城市道路；
（四）密闭装载运输，禁止沿途遗撒、泄漏。
分项义务 · 「运输企业或者个人在运输建筑垃圾过程中应当遵守下列规定：」
-/
def check_409349986b61_18 := review .obligation 4
theorem rule_409349986b61_18 (xs : List Item) :
    check_409349986b61_18 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_409349986b61_18 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_409349986b61_18 (List.replicate 4 .yes) = .clear := by decide
example : check_409349986b61_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_409349986b61_18 (List.replicate 3 .no) = .wrongCount := by decide

/- 《河池市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c016e7d902db
原文
第二十五条　建筑垃圾消纳场应当符合下列规定：
（一）不得消纳工业垃圾、生活垃圾或者有毒有害、易燃易爆等危险废物；
（二）设置符合相关标准的围挡以及洗车槽、车辆冲洗设备、沉淀池，保持建筑垃圾消纳场相关设备、设施完好并有效使用；
（三）推平、辗压入场的建筑垃圾；
（四）制定现场运行管理制度，建立完整的原始记录台账，如实填报建筑垃圾处置相关报表；
（五）硬化出入口道路；
（六）配置专人管理；
（七）保持场内环境整洁，无污水流溢；
（八）法律、法规、规章的其他规定。
分项义务 · 「建筑垃圾消纳场应当符合下列规定：」
-/
def check_409349986b61_25 := review .obligation 8
theorem rule_409349986b61_25 (xs : List Item) :
    check_409349986b61_25 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_409349986b61_25 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_409349986b61_25 (List.replicate 8 .yes) = .clear := by decide
example : check_409349986b61_25 (List.replicate 8 .unknown) = .pending := by decide
example : check_409349986b61_25 (List.replicate 7 .no) = .wrongCount := by decide

/- 《河池市文明行为促进规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08e1554d6c01
原文
第二条　本市行政区域内文明行为促进及其相关工作，适用本规定。
地域和事项 · 「本市行政区域内文明行为促进及其相关工作，适用本规定。」
-/
def domain_7d17ccbfc9fd_2 : Domain := ⟨"广西壮族自治区", "河池市", "文明行为促进及其相关工作", false⟩
def check_7d17ccbfc9fd_2 := route domain_7d17ccbfc9fd_2
theorem rule_7d17ccbfc9fd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7d17ccbfc9fd_2 p c fact other = .included ↔ territory domain_7d17ccbfc9fd_2 p c ∧
    fact domain_7d17ccbfc9fd_2.subject = .yes ∧ (domain_7d17ccbfc9fd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7d17ccbfc9fd_2 p c fact other
example : check_7d17ccbfc9fd_2 "广西壮族自治区" "河池市" (fun _ => .yes) .no = .included := by decide
example : check_7d17ccbfc9fd_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7d17ccbfc9fd_2 "广西壮族自治区" "河池市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河池市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3772c55c08
原文
第八条　住宅小区停车场或者停车泊位不能满足业主停车需求的，经业主依法共同决定，可以统筹利用业主共有场地设置停车场或者划设停车泊位，但应当遵守下列规定：
（一）不得违法占用绿化用地；
（二）不得占用消防车通道；
（三）不得占用按照规划配建的专用设施用地；
（四）不得妨碍交通和居民正常生活；
（五）法律、法规的其他规定。
分项义务 · 「住宅小区停车场或者停车泊位不能满足业主停车需求的，经业主依法共同决定，可以统筹利用业主共有场地设置停车场或者划设停车泊位，但应当遵守下列规定：」
-/
def check_73ed7a73f7ae_8 := review .obligation 5
theorem rule_73ed7a73f7ae_8 (xs : List Item) :
    check_73ed7a73f7ae_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_73ed7a73f7ae_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_73ed7a73f7ae_8 (List.replicate 5 .yes) = .clear := by decide
example : check_73ed7a73f7ae_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_73ed7a73f7ae_8 (List.replicate 4 .no) = .wrongCount := by decide

/- 《河池市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3772c55c08
原文
第十七条　机动车停车场经营者应当遵守下列规定：
（一）制定并落实机动车停放、安全保障、设施维护、消防、应急处置等管理制度，确保各项设施设备齐全、运行正常，保持场内环境卫生整洁；
（二）在显著位置公示公共停车场和道路停车泊位名称、泊位数量、运营时间、收费依据、收费对象、收费范围、收费标准、期限和方式以及监督投诉电话等事项；
（三）划设明显的车位标志、停泊方向标志、车辆进出引导标志；
（四）记录车辆出入信息，并妥善保管车辆出入、视频监控等记录；
（五）按照核定的标准收费；
（六）法律、法规规定的其他事项。
临时公共停车场的经营者应当遵守前款规定。
分项义务 · 「机动车停车场经营者应当遵守下列规定：」
-/
def check_73ed7a73f7ae_17 := review .obligation 6
theorem rule_73ed7a73f7ae_17 (xs : List Item) :
    check_73ed7a73f7ae_17 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_73ed7a73f7ae_17 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_73ed7a73f7ae_17 (List.replicate 6 .yes) = .clear := by decide
example : check_73ed7a73f7ae_17 (List.replicate 6 .unknown) = .pending := by decide
example : check_73ed7a73f7ae_17 (List.replicate 5 .no) = .wrongCount := by decide

/- 《河池市秸秆露天焚烧管理和综合利用规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2af42934ebd
原文
第二条　本市行政区域内的秸秆露天焚烧、综合利用及其相关监督管理活动，适用本规定。
本规定所称秸秆，是指水稻、玉米、甘蔗、薯类、豆类、油菜等农作物在采收后的剩余物。
桑枝、落叶、枯草等农林废弃物按照秸秆进行管理。
地域和事项 · 「本市行政区域内的秸秆露天焚烧、综合利用及其相关监督管理活动，适用本规定。」
-/
def domain_fff945b99c09_2 : Domain := ⟨"广西壮族自治区", "河池市", "的秸秆露天焚烧、综合利用及其相关监督管理活动", false⟩
def check_fff945b99c09_2 := route domain_fff945b99c09_2
theorem rule_fff945b99c09_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fff945b99c09_2 p c fact other = .included ↔ territory domain_fff945b99c09_2 p c ∧
    fact domain_fff945b99c09_2.subject = .yes ∧ (domain_fff945b99c09_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fff945b99c09_2 p c fact other
example : check_fff945b99c09_2 "广西壮族自治区" "河池市" (fun _ => .yes) .no = .included := by decide
example : check_fff945b99c09_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fff945b99c09_2 "广西壮族自治区" "河池市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河池市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a725a3a3cec
原文
第二条　本市行政区域内红色文化遗址的调查认定、保护、管理和利用，适用本条例。
本条例所称红色文化遗址，是指能够反映新民主主义革命时期，中国共产党领导各族人民进行革命活动所形成的，具有历史意义、教育意义、纪念意义的旧址、遗迹和纪念设施，主要包括：
（一）重要机构、重要会议、重要事件、重要战斗的旧址或者遗址；
（二）重要人物故居、旧居、活动地、墓地；
（三）具有重要影响的烈士事迹发生地；
（四）烈士陵园和纪念馆、碑亭、雕塑、塔祠等烈士纪念设施；
（五）其他反映新民主主义革命的旧址、遗迹和纪念设施。
已经公布为文物点、文物保护单位或者历史建筑的红色文化遗址，相关法律、法规已有规定的，从其规定。
地域和事项 · 「本市行政区域内红色文化遗址的调查认定、保护、管理和利用，适用本条例。」
-/
def domain_53e49207fe77_2 : Domain := ⟨"广西壮族自治区", "河池市", "红色文化遗址的调查认定、保护、管理和利用", false⟩
def check_53e49207fe77_2 := route domain_53e49207fe77_2
theorem rule_53e49207fe77_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_53e49207fe77_2 p c fact other = .included ↔ territory domain_53e49207fe77_2 p c ∧
    fact domain_53e49207fe77_2.subject = .yes ∧ (domain_53e49207fe77_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_53e49207fe77_2 p c fact other
example : check_53e49207fe77_2 "广西壮族自治区" "河池市" (fun _ => .yes) .no = .included := by decide
example : check_53e49207fe77_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_53e49207fe77_2 "广西壮族自治区" "河池市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河池市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a725a3a3cec
原文
第十条　保护责任人履行下列职责：
（一）开展日常保养、维护；
（二）采取防火、防盗、防雷等安全措施，发现安全隐患，或者发生突发事件，立即报告并采取相应抢救保护措施；
（三）配合有关部门进行日常监测、定期开展消防安全演练、监督检查、维修保养、宣传教育等工作；
（四）法律、法规所明确的其他职责。
分项义务 · 「保护责任人履行下列职责：」
-/
def check_53e49207fe77_10 := review .obligation 4
theorem rule_53e49207fe77_10 (xs : List Item) :
    check_53e49207fe77_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_53e49207fe77_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_53e49207fe77_10 (List.replicate 4 .yes) = .clear := by decide
example : check_53e49207fe77_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_53e49207fe77_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《河池市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c00901bf7d10
原文
第六条　市、县（区）人民政府应当建立非物质文化遗产联席会议制度，统一协调非物质文化遗产保护工作，联席会议主要履行下列职责：
（一）研究制定联合保护措施；
（二）推进重大项目实施；
（三）协调解决突出问题；
（四）指导、督促、检查部门非物质文化遗产保护和管理工作；
（五）协调解决其他重要事项。
联席会议办公室设在文化主管部门。
分项义务 · 「市、县（区）人民政府应当建立非物质文化遗产联席会议制度，统一协调非物质文化遗产保护工作，联席会议主要履行下列职责：」
-/
def check_7554250bfca3_6 := review .obligation 5
theorem rule_7554250bfca3_6 (xs : List Item) :
    check_7554250bfca3_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_7554250bfca3_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_7554250bfca3_6 (List.replicate 5 .yes) = .clear := by decide
example : check_7554250bfca3_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_7554250bfca3_6 (List.replicate 4 .no) = .wrongCount := by decide

end LocalLaw.Supplement
