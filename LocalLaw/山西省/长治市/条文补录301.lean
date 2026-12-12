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

/- 《长治市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd4f4e00a1541
原文
第二条　本市行政区域内中小学校、幼儿园的规划和建设、配建和移交等，适用本条例。
本条例所称中小学校，包括各级人民政府和社会力量依法举办的小学、初中、普通高中、中等职业学校、特殊教育学校。
地域和事项 · 「本市行政区域内中小学校、幼儿园的规划和建设、配建和移交等，适用本条例。」
-/
def domain_0262f14c67f1_2 : Domain := ⟨"山西省", "长治市", "中小学校、幼儿园的规划和建设、配建和移交等", false⟩
def check_0262f14c67f1_2 := route domain_0262f14c67f1_2
theorem rule_0262f14c67f1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0262f14c67f1_2 p c fact other = .included ↔ territory domain_0262f14c67f1_2 p c ∧
    fact domain_0262f14c67f1_2.subject = .yes ∧ (domain_0262f14c67f1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0262f14c67f1_2 p c fact other
example : check_0262f14c67f1_2 "山西省" "长治市" (fun _ => .yes) .no = .included := by decide
example : check_0262f14c67f1_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0262f14c67f1_2 "山西省" "长治市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文
第十九条　在重点管理区域内，携带犬只外出应当遵守下列规定：
（一）为犬只束牵引带，牵引带长度不得超过一点五米，在人员密集场合应自觉收紧牵引带；
（二）为犬只挂犬牌或者持养犬登记证，并由完全民事行为能力人牵领；
（三）及时制止犬吠；
（四）携带清洁用具，即时清除犬只粪便；
（五）主动避让他人，特别是老年人、残疾人、孕妇和儿童；
（六）乘坐电梯、上下楼梯避开高峰时段，并为犬只佩戴嘴套或者怀抱犬只；
（七）禁止携犬进入办公场所、广场、河道、学校、幼儿园、医院（宠物医院除外）、图书馆、博物馆、纪念馆、文物保护单位、体育场馆、影剧院、文化娱乐场所、餐饮场所、候车（机、船）室、商场、宾馆、商业步行街等公共场所或者乘坐除出租汽车以外的公共交通工具。携带犬只乘坐出租汽车时，应当征得驾驶员同意。盲人携带导盲犬或者肢体重残携带扶助犬的除外。
前款第七项规定以外其他场所的管理者可以决定其管理场所是否允许携带犬只进入。禁止犬只进入的，应当设置明显的禁入标识。
在一般管理区域内养犬的，应当实行圈养、拴养。
分项义务 · 「在重点管理区域内，携带犬只外出应当遵守下列规定：」
-/
def check_9dc1ad2a1490_19 := review .obligation 7
theorem rule_9dc1ad2a1490_19 (xs : List Item) :
    check_9dc1ad2a1490_19 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_9dc1ad2a1490_19 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_9dc1ad2a1490_19 (List.replicate 7 .yes) = .clear := by decide
example : check_9dc1ad2a1490_19 (List.replicate 7 .unknown) = .pending := by decide
example : check_9dc1ad2a1490_19 (List.replicate 6 .no) = .wrongCount := by decide

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文
第二条　本条例适用于本市行政区域内的养老服务以及相关监督管理活动。
本条例所称养老服务，是指在家庭成员以及其他赡养人、扶养人承担赡养、扶养义务的基础上，由政府和社会为老年人提供的生活照料、康复护理、健康管理、精神慰藉、文体活动、法律服务、紧急救援、安宁疗护等服务。
地域和事项 · 「本条例适用于本市行政区域内的养老服务以及相关监督管理活动。」
-/
def domain_2a31c16b0e0b_2 : Domain := ⟨"山西省", "长治市", "的养老服务以及相关监督管理活动", false⟩
def check_2a31c16b0e0b_2 := route domain_2a31c16b0e0b_2
theorem rule_2a31c16b0e0b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2a31c16b0e0b_2 p c fact other = .included ↔ territory domain_2a31c16b0e0b_2 p c ∧
    fact domain_2a31c16b0e0b_2.subject = .yes ∧ (domain_2a31c16b0e0b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2a31c16b0e0b_2 p c fact other
example : check_2a31c16b0e0b_2 "山西省" "长治市" (fun _ => .yes) .no = .included := by decide
example : check_2a31c16b0e0b_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2a31c16b0e0b_2 "山西省" "长治市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长治市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea018147a21f142c5f
原文
第二条　在本市行政区域内国家湿地公园的保护、利用、修复及管理等相关活动，适用本条例。
本条例所称国家湿地公园，是指经国务院林业草原主管部门批准设立的国家湿地公园。
地域和事项 · 「在本市行政区域内国家湿地公园的保护、利用、修复及管理等相关活动，适用本条例。」
-/
def domain_812771473c87_2 : Domain := ⟨"山西省", "长治市", "国家湿地公园的保护、利用、修复及管理等相关活动", false⟩
def check_812771473c87_2 := route domain_812771473c87_2
theorem rule_812771473c87_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_812771473c87_2 p c fact other = .included ↔ territory domain_812771473c87_2 p c ∧
    fact domain_812771473c87_2.subject = .yes ∧ (domain_812771473c87_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_812771473c87_2 p c fact other
example : check_812771473c87_2 "山西省" "长治市" (fun _ => .yes) .no = .included := by decide
example : check_812771473c87_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_812771473c87_2 "山西省" "长治市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长治市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101
原文
第十八条　新建城市照明设施需要移交城市照明主管部门进行运行维护的，应当符合下列条件：
（一）符合城市照明专项规划和《城市道路照明设计标准》《城市道路照明施工及验收规程》等技术规范要求；
（二）具备纳入城市照明智能控制系统的技术和安全条件；
（三）提供完整的竣工验收资料；
（四）已结清电费并承诺完成过户等用电变更手续；
（五）市、县（区）人民政府规定的其他条件和范围。
移交城市照明设施的，建设单位应当与城市照明主管部门签订书面交接协议，并协助办理资产移交、产权变更等手续。
分项义务 · 「新建城市照明设施需要移交城市照明主管部门进行运行维护的，应当符合下列条件：」
-/
def check_d4a65dce4aa6_18 := review .obligation 5
theorem rule_d4a65dce4aa6_18 (xs : List Item) :
    check_d4a65dce4aa6_18 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d4a65dce4aa6_18 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d4a65dce4aa6_18 (List.replicate 5 .yes) = .clear := by decide
example : check_d4a65dce4aa6_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_d4a65dce4aa6_18 (List.replicate 4 .no) = .wrongCount := by decide

/- 《长治市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101
原文
第二十条　城市功能照明设施和景观照明设施的运行和维护应当遵守下列规定：
（一）属于政府投资建设和非政府投资建设但已移交城市照明主管部门的，由城市照明主管部门负责；未移交的城市照明设施，建设单位和产权单位应当及时维护或者按照规定要求改造；
（二）广场、公园、河道、游园、公共绿地、涵洞、隧道等范围内的照明设施，由其主管部门或者相关管理机构负责；
（三）住宅小区内属于业主共有的照明设施的维护，按照法律、法规的规定或者业主公约的约定执行。
城市照明设施维护单位应当严格执行城市照明设施维护技术规范，及时排除照明设施隐患、故障，保障城市照明设施安全、正常运行。
分项义务 · 「城市功能照明设施和景观照明设施的运行和维护应当遵守下列规定：」
-/
def check_d4a65dce4aa6_20 := review .obligation 3
theorem rule_d4a65dce4aa6_20 (xs : List Item) :
    check_d4a65dce4aa6_20 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_d4a65dce4aa6_20 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_d4a65dce4aa6_20 (List.replicate 3 .yes) = .clear := by decide
example : check_d4a65dce4aa6_20 (List.replicate 3 .unknown) = .pending := by decide
example : check_d4a65dce4aa6_20 (List.replicate 2 .no) = .wrongCount := by decide

/- 《长治市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345e331db47cc
原文
第二条　本条例适用于本市行政区域内大气污染防治及其监督管理。
地域和事项 · 「本条例适用于本市行政区域内大气污染防治及其监督管理。」
-/
def domain_7d1c0d672e3e_2 : Domain := ⟨"山西省", "长治市", "大气污染防治及其监督管理", false⟩
def check_7d1c0d672e3e_2 := route domain_7d1c0d672e3e_2
theorem rule_7d1c0d672e3e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7d1c0d672e3e_2 p c fact other = .included ↔ territory domain_7d1c0d672e3e_2 p c ∧
    fact domain_7d1c0d672e3e_2.subject = .yes ∧ (domain_7d1c0d672e3e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7d1c0d672e3e_2 p c fact other
example : check_7d1c0d672e3e_2 "山西省" "长治市" (fun _ => .yes) .no = .included := by decide
example : check_7d1c0d672e3e_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7d1c0d672e3e_2 "山西省" "长治市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长治市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345e331db47cc
原文
第三十二条　非道路移动机械所有人或者使用人应当遵守下列规定：
（一）非道路移动机械的所有人应当在新增非道路移动机械的三十日内向所在地县（区）人民政府生态环境主管部门报送非道路移动机械的名称、类别、数量、污染物排放等数据和资料，农用非道路移动机械的名称、类别、数量、污染物排放等数据和资料由所有人所在地人民政府农机管理主管部门每季度末向县（区）人民政府生态环境主管部门集中申报；
（二）对超标排放且经维修或者采用排放控制技术后仍不达标的机械，应当停止使用。
工业企业、施工单位、货运企业、城市环境卫生管理单位等拥有非道路移动机械的单位和个人，不得使用非道路移动机械从事道路运输业务。
分项义务 · 「非道路移动机械所有人或者使用人应当遵守下列规定：」
-/
def check_7d1c0d672e3e_32 := review .obligation 2
theorem rule_7d1c0d672e3e_32 (xs : List Item) :
    check_7d1c0d672e3e_32 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_7d1c0d672e3e_32 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_7d1c0d672e3e_32 (List.replicate 2 .yes) = .clear := by decide
example : check_7d1c0d672e3e_32 (List.replicate 2 .unknown) = .pending := by decide
example : check_7d1c0d672e3e_32 (List.replicate 1 .no) = .wrongCount := by decide

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_44829883b391_2 : Domain := ⟨"山西省", "长治市", "的文明行为促进工作", false⟩
def check_44829883b391_2 := route domain_44829883b391_2
theorem rule_44829883b391_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_44829883b391_2 p c fact other = .included ↔ territory domain_44829883b391_2 p c ∧
    fact domain_44829883b391_2.subject = .yes ∧ (domain_44829883b391_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_44829883b391_2 p c fact other
example : check_44829883b391_2 "山西省" "长治市" (fun _ => .yes) .no = .included := by decide
example : check_44829883b391_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_44829883b391_2 "山西省" "长治市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长治市漳河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a
原文
第二条　本市行政区域内漳河流域的流域规划、生态修复与保护以及监督管理等活动，适用本条例。
本条例所称漳河流域是指位于本市境内的浊漳河、清漳河干流及其支流汇水面积内的水域和陆域。
地域和事项 · 「本市行政区域内漳河流域的流域规划、生态修复与保护以及监督管理等活动，适用本条例。」
-/
def domain_c4f8107887d8_2 : Domain := ⟨"山西省", "长治市", "漳河流域的流域规划、生态修复与保护以及监督管理等活动", false⟩
def check_c4f8107887d8_2 := route domain_c4f8107887d8_2
theorem rule_c4f8107887d8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c4f8107887d8_2 p c fact other = .included ↔ territory domain_c4f8107887d8_2 p c ∧
    fact domain_c4f8107887d8_2.subject = .yes ∧ (domain_c4f8107887d8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c4f8107887d8_2 p c fact other
example : check_c4f8107887d8_2 "山西省" "长治市" (fun _ => .yes) .no = .included := by decide
example : check_c4f8107887d8_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c4f8107887d8_2 "山西省" "长治市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文
第二条　本市行政区域内生活垃圾的分类投放、分类收集、分类运输、分类处理以及相关监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内生活垃圾的分类投放、分类收集、分类运输、分类处理以及相关监督管理活动，适用本条例。」
-/
def domain_49cfae28f287_2 : Domain := ⟨"山西省", "长治市", "生活垃圾的分类投放、分类收集、分类运输、分类处理以及相关监督管理活动", false⟩
def check_49cfae28f287_2 := route domain_49cfae28f287_2
theorem rule_49cfae28f287_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_49cfae28f287_2 p c fact other = .included ↔ territory domain_49cfae28f287_2 p c ∧
    fact domain_49cfae28f287_2.subject = .yes ∧ (domain_49cfae28f287_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_49cfae28f287_2 p c fact other
example : check_49cfae28f287_2 "山西省" "长治市" (fun _ => .yes) .no = .included := by decide
example : check_49cfae28f287_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_49cfae28f287_2 "山西省" "长治市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文
第四十二条　生活垃圾处理单位处理生活垃圾应当遵守下列规定：
（一）按照主管部门规定的时间和要求接收生活垃圾；
（二）
健全安全管理制度，配备安全设施并定期保养和维护，保持设施正常运行；
（三）配备污染物治理设施并保持其正常运行，按照规定及时处理废水、废气、废渣、噪声等，防止对周边环境造成污染；
（四）在处理设施运营场所安装污染物排放在线监测系统，并保持在线监测系统与生态环境主管部门的监管系统互联互通；
（五）建立环境信息公开制度，定期向社会公开排放的主要污染物名称、排放方式、排放浓度和总量、超标排放情况，以及生活垃圾处理设施的运行情况等；
（六）建立台账，定期向生活垃圾分类管理部门报送接收、处理生活垃圾的来源、数量、类别等信息；
（七）制定应急预案，应对设施故障、事故等突发事件；
（八）按照规定接受有关部门监管。
分项义务 · 「生活垃圾处理单位处理生活垃圾应当遵守下列规定：」
-/
def check_49cfae28f287_42 := review .obligation 8
theorem rule_49cfae28f287_42 (xs : List Item) :
    check_49cfae28f287_42 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_49cfae28f287_42 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_49cfae28f287_42 (List.replicate 8 .yes) = .clear := by decide
example : check_49cfae28f287_42 (List.replicate 8 .unknown) = .pending := by decide
example : check_49cfae28f287_42 (List.replicate 7 .no) = .wrongCount := by decide

/- 《长治市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce
原文
第二条　本市行政区域内电动车的生产、销售、维修、回收、登记、通行等相关管理活动，适用本条例。
地域和事项 · 「本市行政区域内电动车的生产、销售、维修、回收、登记、通行等相关管理活动，适用本条例。」
-/
def domain_f3ddab4cf500_2 : Domain := ⟨"山西省", "长治市", "电动车的生产、销售、维修、回收、登记、通行等相关管理活动", false⟩
def check_f3ddab4cf500_2 := route domain_f3ddab4cf500_2
theorem rule_f3ddab4cf500_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f3ddab4cf500_2 p c fact other = .included ↔ territory domain_f3ddab4cf500_2 p c ∧
    fact domain_f3ddab4cf500_2.subject = .yes ∧ (domain_f3ddab4cf500_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f3ddab4cf500_2 p c fact other
example : check_f3ddab4cf500_2 "山西省" "长治市" (fun _ => .yes) .no = .included := by decide
example : check_f3ddab4cf500_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f3ddab4cf500_2 "山西省" "长治市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长治市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce
原文
第二十七条　驾驶电动车上道路行驶，应当遵守下列规定：
（一）在规定位置悬挂号牌并保持清晰、完整，不得故意遮挡、污损号牌，不得伪造、变造电动车号牌或者套用、挪用其他电动车号牌；
（二）遵守交通信号灯、交通标志、交通标线，服从交通警察指挥或者交通协管员引导；
（三）遵守通行路段、通行时间的管理规定；
（四）行经人行横道时减速慢行,遇行人正在通过人行横道的,停车让行；
（五）法律、法规关于车辆道路通行的其他规定。
分项义务 · 「驾驶电动车上道路行驶，应当遵守下列规定：」
-/
def check_f3ddab4cf500_27 := review .obligation 5
theorem rule_f3ddab4cf500_27 (xs : List Item) :
    check_f3ddab4cf500_27 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_f3ddab4cf500_27 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_f3ddab4cf500_27 (List.replicate 5 .yes) = .clear := by decide
example : check_f3ddab4cf500_27 (List.replicate 5 .unknown) = .pending := by decide
example : check_f3ddab4cf500_27 (List.replicate 4 .no) = .wrongCount := by decide

/- 《长治市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b746ecf79a4
原文
第二条　本市行政区域内电梯的选型配置、生产（包括设计、制造、安装、改造、修理）、经营、使用、维护保养、检验、检测、安全评估、监督管理和应急处置等活动，适用本条例。
本条例所称电梯包括载人（货）电梯、自动扶梯、自动人行道等，具体范围按照国务院批准的特种设备目录确定。
地域和事项 · 「本市行政区域内电梯的选型配置、生产（包括设计、制造、安装、改造、修理）、经营、使用、维护保养、检验、检测、安全评估、监督管理和应急处置等活动，适用本条例。」
-/
def domain_c8d1b7493e21_2 : Domain := ⟨"山西省", "长治市", "电梯的选型配置、生产（包括设计、制造、安装、改造、修理）、经营、使用、维护保养、检验、检测、安全评估、监督管理和应急处置等活动", false⟩
def check_c8d1b7493e21_2 := route domain_c8d1b7493e21_2
theorem rule_c8d1b7493e21_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c8d1b7493e21_2 p c fact other = .included ↔ territory domain_c8d1b7493e21_2 p c ∧
    fact domain_c8d1b7493e21_2.subject = .yes ∧ (domain_c8d1b7493e21_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c8d1b7493e21_2 p c fact other
example : check_c8d1b7493e21_2 "山西省" "长治市" (fun _ => .yes) .no = .included := by decide
example : check_c8d1b7493e21_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c8d1b7493e21_2 "山西省" "长治市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长治市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b746ecf79a4
原文
第二十二条　电梯维护保养单位发现电梯使用单位有下列情形之一的，应当及时向所在地市场监督管理部门报告：
（一）使用未办理使用登记的电梯；
（二）使用未经检验、检测或检验不合格、检测存在严重不符合安全要求的电梯；
（三）使用存在严重事故隐患、报停、报废的电梯；
（四）违法进行电梯维护保养、修理、改造的；
（五）其他危及电梯安全使用行为的。
接到报告的市场监督管理部门应当按照有关规定及时予以处理。
列举情形之一 · 「电梯维护保养单位发现电梯使用单位有下列情形之一的，应当及时向所在地市场监督管理部门报告：」
-/
def check_c8d1b7493e21_22 := review .alternative 5
theorem rule_c8d1b7493e21_22 (xs : List Item) :
    check_c8d1b7493e21_22 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_c8d1b7493e21_22 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_c8d1b7493e21_22 (List.replicate 5 .no) = .clear := by decide
example : check_c8d1b7493e21_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_c8d1b7493e21_22 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《长治市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b746ecf79a4
原文
第二十三条　电梯维护保养单位不得实施下列行为：
（一）未经电梯使用单位同意，转包、分包维护保养业务，或者以授权、委托、挂靠等方式变相转包、分包；
（二）以恶意低价、商业贿赂等不正当竞争手段获取维护保养业务，降低维护保养质量，影响电梯安全；
（三）采用更改软件程序、变动硬件设施等方式设置技术障碍，影响电梯正常运行；
（四）出租、出借相关资质证书。
分项禁止 · 「电梯维护保养单位不得实施下列行为：」
-/
def check_c8d1b7493e21_23 := review .prohibition 4
theorem rule_c8d1b7493e21_23 (xs : List Item) :
    check_c8d1b7493e21_23 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_c8d1b7493e21_23 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_c8d1b7493e21_23 (List.replicate 4 .no) = .clear := by decide
example : check_c8d1b7493e21_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_c8d1b7493e21_23 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《长治市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b746ecf79a4
原文
第二十七条　电梯有下列情形之一的，电梯使用单位应当委托具有资质的电梯检验、检测机构进行安全性能技术评估，并根据评估意见确定是否继续使用电梯或者对电梯进行修理、改造、更新：
（一）电梯使用年限达到或者超过十五年的；
（二）曾遭受水浸、火灾、雷击、地震等灾害影响的；
（三）故障频率高，影响电梯正常使用或者经业主大会决议通过认为需要安全评估的；
（四）因人为因素造成电梯严重损坏的；
（五）主要零部件达到设计使用年限或者次数的；
（六）其他需要进行安全评估的情形。
电梯使用单位应当将评估结论在电梯出入口处的显著位置公示。
列举情形之一 · 「电梯有下列情形之一的，电梯使用单位应当委托具有资质的电梯检验、检测机构进行安全性能技术评估，并根据评估意见确定是否继续使用电梯或者对电梯进行修理、改造、更新：」
-/
def check_c8d1b7493e21_27 := review .alternative 6
theorem rule_c8d1b7493e21_27 (xs : List Item) :
    check_c8d1b7493e21_27 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_c8d1b7493e21_27 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_c8d1b7493e21_27 (List.replicate 6 .no) = .clear := by decide
example : check_c8d1b7493e21_27 (List.replicate 6 .unknown) = .pending := by decide
example : check_c8d1b7493e21_27 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《长治市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9
原文
第二条　本市行政区域内见义勇为人员的奖励和保障，适用本条例。
本条例所称见义勇为人员，是指非因法定职责、法定或约定义务，为保护国家利益、集体利益、社会公共利益或者他人人身、财产安全，挺身而出同正在实施的违法犯罪行为作斗争或者抢险、救灾、救人，事迹突出的人员。
对见义勇为群体的奖励和保障，适用本条例。
地域和事项 · 「本市行政区域内见义勇为人员的奖励和保障，适用本条例。」
-/
def domain_510a1c28f8af_2 : Domain := ⟨"山西省", "长治市", "见义勇为人员的奖励和保障", false⟩
def check_510a1c28f8af_2 := route domain_510a1c28f8af_2
theorem rule_510a1c28f8af_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_510a1c28f8af_2 p c fact other = .included ↔ territory domain_510a1c28f8af_2 p c ∧
    fact domain_510a1c28f8af_2.subject = .yes ∧ (domain_510a1c28f8af_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_510a1c28f8af_2 p c fact other
example : check_510a1c28f8af_2 "山西省" "长治市" (fun _ => .yes) .no = .included := by decide
example : check_510a1c28f8af_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_510a1c28f8af_2 "山西省" "长治市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
