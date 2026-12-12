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

/- 《嘉兴市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce048a1937d9
原文
第二十一条　有下列情形之一的，业主委员会应当聘请专业机构对业主共有收益、业主委员会工作经费等进行审计：
（一）业主委员会换届的；
（二）业主委员会主任、财务负责人任期内离职的；
（三）已交付物业专有部分占总面积百分之二十以上或者占总人数百分之二十以上的业主提议的；
（四）业主代表大会决定的；
（五）管理规约规定的其他情形。
业主委员会未按照前款规定进行审计的，居（村）民委员会应当向街道办事处（镇人民政府）报告。街道办事处（镇人民政府）应当责令其限期改正；逾期仍不改正的，街道办事处（镇人民政府）应当指导聘请。
审计结果应当在物业管理区域内显著位置公告，审计费用可以在共有收益中列支。
列举情形之一 · 「有下列情形之一的，业主委员会应当聘请专业机构对业主共有收益、业主委员会工作经费等进行审计：」
-/
def check_1a4ffbbdf7ea_21 := review .alternative 5
theorem rule_1a4ffbbdf7ea_21 (xs : List Item) :
    check_1a4ffbbdf7ea_21 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_1a4ffbbdf7ea_21 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_1a4ffbbdf7ea_21 (List.replicate 5 .no) = .clear := by decide
example : check_1a4ffbbdf7ea_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_1a4ffbbdf7ea_21 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《嘉兴市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce048a1937d9
原文
第二十三条　有下列情形之一的，物业所在地的街道办事处（镇人民政府）可以组建物业管理委员会，由其代为履行业主委员会职责，推动产生业主委员会，县（市、区）建设主管部门应当予以指导：
（一）首届业主委员会未产生的；
（二）业主委员会任期届满，新一届业主委员会未产生的；
（三）业主委员会因成员人数不足二分之一、被罢免等原因在任期内终止需要重新选举的。
物业管理委员会自成立之日起两年内未能推动成立业主大会、选举产生业主委员会的，街道办事处（镇人民政府）可以重新组建物业管理委员会。业主委员会产生后，物业管理委员会自业主委员会备案之日起停止履行职责。
物业管理委员会组建、运行的具体办法，由市建设主管部门制定，报市人民政府批准后公布实施。
列举情形之一 · 「有下列情形之一的，物业所在地的街道办事处（镇人民政府）可以组建物业管理委员会，由其代为履行业主委员会职责，推动产生业主委员会，县（市、区）建设主管部门应当予以指导：」
-/
def check_1a4ffbbdf7ea_23 := review .alternative 3
theorem rule_1a4ffbbdf7ea_23 (xs : List Item) :
    check_1a4ffbbdf7ea_23 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_1a4ffbbdf7ea_23 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_1a4ffbbdf7ea_23 (List.replicate 3 .no) = .clear := by decide
example : check_1a4ffbbdf7ea_23 (List.replicate 3 .unknown) = .pending := by decide
example : check_1a4ffbbdf7ea_23 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《嘉兴市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f3ba4db0936d3
原文
第二条　本市行政区域内的儿童友好城市建设促进工作，适用本条例。
本条例所称儿童友好城市建设，是指遵循儿童友好理念，以促进儿童全面发展为导向，为儿童更好成长提供适宜的条件、环境和服务，保障儿童的生存权、发展权、受保护权和参与权的城市建设相关活动。
地域和事项 · 「本市行政区域内的儿童友好城市建设促进工作，适用本条例。」
-/
def domain_7c267787f2b9_2 : Domain := ⟨"浙江省", "嘉兴市", "的儿童友好城市建设促进工作", false⟩
def check_7c267787f2b9_2 := route domain_7c267787f2b9_2
theorem rule_7c267787f2b9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7c267787f2b9_2 p c fact other = .included ↔ territory domain_7c267787f2b9_2 p c ∧
    fact domain_7c267787f2b9_2.subject = .yes ∧ (domain_7c267787f2b9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7c267787f2b9_2 p c fact other
example : check_7c267787f2b9_2 "浙江省" "嘉兴市" (fun _ => .yes) .no = .included := by decide
example : check_7c267787f2b9_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7c267787f2b9_2 "浙江省" "嘉兴市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《嘉兴市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f3ba4db0936d3
原文
第二十二条　儿童友好空间管理人应当履行下列职责：
（一）建立安全管理和服务制度；
（二）在醒目位置标明设施的使用方法、注意事项以及安全警示标志；
（三）定期检查、维护，保证设施、场所的完好和正常、安全使用；
（四）其他依法应当履行的职责。
分项义务 · 「儿童友好空间管理人应当履行下列职责：」
-/
def check_7c267787f2b9_22 := review .obligation 4
theorem rule_7c267787f2b9_22 (xs : List Item) :
    check_7c267787f2b9_22 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_7c267787f2b9_22 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_7c267787f2b9_22 (List.replicate 4 .yes) = .clear := by decide
example : check_7c267787f2b9_22 (List.replicate 4 .unknown) = .pending := by decide
example : check_7c267787f2b9_22 (List.replicate 3 .no) = .wrongCount := by decide

/- 《嘉兴市全民健身服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881e4f3ff04ff8
原文
第二条　本市行政区域内的全民健身服务保障工作，适用本条例。
本条例所称全民健身服务，是指由政府主导、社会力量参与，为满足全民健身基本需求而提供的健身设施、健身活动以及其他相关服务。
地域和事项 · 「本市行政区域内的全民健身服务保障工作，适用本条例。」
-/
def domain_fa5b38d0eb39_2 : Domain := ⟨"浙江省", "嘉兴市", "的全民健身服务保障工作", false⟩
def check_fa5b38d0eb39_2 := route domain_fa5b38d0eb39_2
theorem rule_fa5b38d0eb39_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fa5b38d0eb39_2 p c fact other = .included ↔ territory domain_fa5b38d0eb39_2 p c ∧
    fact domain_fa5b38d0eb39_2.subject = .yes ∧ (domain_fa5b38d0eb39_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fa5b38d0eb39_2 p c fact other
example : check_fa5b38d0eb39_2 "浙江省" "嘉兴市" (fun _ => .yes) .no = .included := by decide
example : check_fa5b38d0eb39_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fa5b38d0eb39_2 "浙江省" "嘉兴市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《嘉兴市全民健身服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881e4f3ff04ff8
原文
第七条　全民健身设施的建设，应当符合下列要求：
（一）市、县（市、区）应当建有公共体育场、体育馆、游泳馆、全民健身活动中心、体育公园等全民健身设施；
（二）镇（街道）应当建有符合本地实际需要的全民健身活动中心、多功能运动场等全民健身设施；
（三）村（社区）应当建有室内健身场地、多功能运动场等全民健身设施。全民健身设施可以与文化礼堂、社区养老服务中心、妇女儿童驿站等其他公共设施相结合。
分项义务 · 「全民健身设施的建设，应当符合下列要求：」
-/
def check_fa5b38d0eb39_7 := review .obligation 3
theorem rule_fa5b38d0eb39_7 (xs : List Item) :
    check_fa5b38d0eb39_7 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_fa5b38d0eb39_7 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_fa5b38d0eb39_7 (List.replicate 3 .yes) = .clear := by decide
example : check_fa5b38d0eb39_7 (List.replicate 3 .unknown) = .pending := by decide
example : check_fa5b38d0eb39_7 (List.replicate 2 .no) = .wrongCount := by decide

/- 《嘉兴市全民健身服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881e4f3ff04ff8
原文
第十一条　管理人应当履行下列职责：
（一）建立安全管理和服务制度；
（二）在醒目位置标明设施的使用方法、注意事项以及安全警示标志；
（三）定期检查、维护，保证设施的完好和正常、安全使用；
（四）向未成年人、老年人、残疾人开放的设施，应当采取必要的安全防护措施；
（五）其他依法应当履行的职责。
分项义务 · 「管理人应当履行下列职责：」
-/
def check_fa5b38d0eb39_11 := review .obligation 5
theorem rule_fa5b38d0eb39_11 (xs : List Item) :
    check_fa5b38d0eb39_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_fa5b38d0eb39_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_fa5b38d0eb39_11 (List.replicate 5 .yes) = .clear := by decide
example : check_fa5b38d0eb39_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_fa5b38d0eb39_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《嘉兴市公共文化服务均衡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449be89040717
原文
第二条　本市行政区域内的公共文化服务均衡发展促进工作，适用本条例。
本条例所称公共文化服务均衡发展，是指由政府主导、社会力量参与，构建城乡一体、惠及全民的公共文化设施、文化产品、文化活动以及其他相关服务的供给和保障体系，推进城乡公共文化服务标准化、均等化发展。
地域和事项 · 「本市行政区域内的公共文化服务均衡发展促进工作，适用本条例。」
-/
def domain_261dd8764af0_2 : Domain := ⟨"浙江省", "嘉兴市", "的公共文化服务均衡发展促进工作", false⟩
def check_261dd8764af0_2 := route domain_261dd8764af0_2
theorem rule_261dd8764af0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_261dd8764af0_2 p c fact other = .included ↔ territory domain_261dd8764af0_2 p c ∧
    fact domain_261dd8764af0_2.subject = .yes ∧ (domain_261dd8764af0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_261dd8764af0_2 p c fact other
example : check_261dd8764af0_2 "浙江省" "嘉兴市" (fun _ => .yes) .no = .included := by decide
example : check_261dd8764af0_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_261dd8764af0_2 "浙江省" "嘉兴市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《嘉兴市公共文化服务均衡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449be89040717
原文
第十二条　公共图书馆、文化馆“中心馆-总分馆制”建设应当符合下列要求：
（一）市图书馆、文化馆承担中心馆职能，可根据实际需求代行区总馆职能；
（二）县（市、区）图书馆、文化馆承担总馆职能；
（三）镇（街道）综合文化站承担分馆职能；
（四）村（社区）文化服务中心承担文化馆支馆和图书馆流通点职能，鼓励常住人口一万以上的村（社区）根据需要建设分馆。
鼓励和支持旅游景区、工业园区以及职工二百人以上的企业因地制宜建设文化馆企业分馆。
分项义务 · 「公共图书馆、文化馆“中心馆-总分馆制”建设应当符合下列要求：」
-/
def check_261dd8764af0_12 := review .obligation 4
theorem rule_261dd8764af0_12 (xs : List Item) :
    check_261dd8764af0_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_261dd8764af0_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_261dd8764af0_12 (List.replicate 4 .yes) = .clear := by decide
example : check_261dd8764af0_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_261dd8764af0_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《嘉兴市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d096e43017d0ccf16be04fc
原文
第八条　在重点管理区内，禁止单位饲养犬只，因表演、展览等合理需要的除外。
养犬的单位应当具有独立承担民事责任的能力，配备犬笼、犬舍、围墙等封闭安全防护设施，安排专人饲养和管理犬只。
单位申请办理养犬准养登记的，应当提供下列材料：
（一）统一社会信用代码证和单位负责人身份证明；
（二）养犬用途说明；
（三）养犬安全管理制度；
（四）犬只管理人身份证明；
（五）专门饲养犬只场所证明；
（六）犬只狂犬病免疫证明。
分项义务 · 「单位申请办理养犬准养登记的，应当提供下列材料：」
-/
def check_9afbb6882797_8 := review .obligation 6
theorem rule_9afbb6882797_8 (xs : List Item) :
    check_9afbb6882797_8 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_9afbb6882797_8 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_9afbb6882797_8 (List.replicate 6 .yes) = .clear := by decide
example : check_9afbb6882797_8 (List.replicate 6 .unknown) = .pending := by decide
example : check_9afbb6882797_8 (List.replicate 5 .no) = .wrongCount := by decide

/- 《嘉兴市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d096e43017d0ccf16be04fc
原文
第十四条　在重点管理区内，养犬应当遵守下列规定：
（一）采取有效措施防止犬只自行出户；
（二）犬吠影响他人时，应当即时采取有效措施予以制止；
（三）不得在小区楼道、楼顶、房顶、绿化带等公共区域以及单位集体宿舍、开放式阳台、城市绿地饲养犬只；
（四）不得遗弃、虐待犬只。
分项义务 · 「在重点管理区内，养犬应当遵守下列规定：」
-/
def check_9afbb6882797_14 := review .obligation 4
theorem rule_9afbb6882797_14 (xs : List Item) :
    check_9afbb6882797_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_9afbb6882797_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_9afbb6882797_14 (List.replicate 4 .yes) = .clear := by decide
example : check_9afbb6882797_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_9afbb6882797_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《嘉兴市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d096e43017d0ccf16be04fc
原文
第十五条　在重点管理区内，户外携带犬只应当遵守下列规定：
（一）为犬只佩戴犬牌；
（二）使用两米以内的束犬绳（链）牵领犬只，或者怀抱、装入犬袋犬笼，必要时采取收紧束犬绳（链）等防止伤害他人的有效措施；
（三）不得由无民事行为能力人或者限制民事行为能力人携带；
（四）携带犬只乘坐电梯或者上下楼梯的，应当避开高峰时间并主动避让他人；
（五）为大型犬只佩戴嘴套；
（六）即时清除犬只粪便；
（七）法律、法规的其他规定。
单位饲养的大型犬、烈性犬应当圈（栓）养。犬只的活动不得超出其使用区域，因登记、免疫、诊疗等正当事由需要户外携带犬只的，应当将犬只装入犬笼。
分项义务 · 「在重点管理区内，户外携带犬只应当遵守下列规定：」
-/
def check_9afbb6882797_15 := review .obligation 7
theorem rule_9afbb6882797_15 (xs : List Item) :
    check_9afbb6882797_15 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_9afbb6882797_15 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_9afbb6882797_15 (List.replicate 7 .yes) = .clear := by decide
example : check_9afbb6882797_15 (List.replicate 7 .unknown) = .pending := by decide
example : check_9afbb6882797_15 (List.replicate 6 .no) = .wrongCount := by decide

/- 《嘉兴市南湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e064ea35ba1
原文
第八条　南湖保护规划应当包括下列内容：
（一）南湖保护的总体要求和发展目标；
（二）南湖核心区域和西南湖区域的具体范围；
（三）南湖资源评价和环境承载能力分析；
（四）南湖水域生态的保护方案；
（五）文物保护单位（点）、历史建筑、非物质文化遗产、工业遗产、古树名木名录及其保护要求；
（六）嘉兴南湖中共“一大”会址、南湖革命纪念馆的保护措施；
（七）基础设施、文化设施等建设项目的规模和建设用地范围；
（八）南湖发展的区块功能和业态布局。
分项义务 · 「南湖保护规划应当包括下列内容：」
-/
def check_44e3c0022ed4_8 := review .obligation 8
theorem rule_44e3c0022ed4_8 (xs : List Item) :
    check_44e3c0022ed4_8 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_44e3c0022ed4_8 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_44e3c0022ed4_8 (List.replicate 8 .yes) = .clear := by decide
example : check_44e3c0022ed4_8 (List.replicate 8 .unknown) = .pending := by decide
example : check_44e3c0022ed4_8 (List.replicate 7 .no) = .wrongCount := by decide

/- 《嘉兴市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804efda436040a
原文
第十四条　危险化学品充装单位应当遵守下列规定：
（一）制定并落实充装管理制度和操作规程；
（二）配备符合要求的充装管理检查人员；
（三）及时准确录入充装信息，实行电子运单闭环管理；
（四）充装前对人员、车辆、罐体、介质和运单进行查验，查验结果不符合有关规定的，不得充装；
（五）法律、法规和规章的其他规定。
分项义务 · 「危险化学品充装单位应当遵守下列规定：」
-/
def check_7077e3a24dc4_14 := review .obligation 5
theorem rule_7077e3a24dc4_14 (xs : List Item) :
    check_7077e3a24dc4_14 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_7077e3a24dc4_14 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_7077e3a24dc4_14 (List.replicate 5 .yes) = .clear := by decide
example : check_7077e3a24dc4_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_7077e3a24dc4_14 (List.replicate 4 .no) = .wrongCount := by decide

/- 《嘉兴市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d530651c26381
原文
第二条　本市行政区域内网格化服务管理以及相关活动，适用本条例。
本条例所称网格，是指在城乡社区、行政村以及其他特定区域内划分的基层社会治理单元。
本条例所称网格化服务管理，是指以党建为引领，整合各方力量，确定服务管理人员，在网格内提供服务和进行管理的活动。
地域和事项 · 「本市行政区域内网格化服务管理以及相关活动，适用本条例。」
-/
def domain_e11cdba5adc5_2 : Domain := ⟨"浙江省", "嘉兴市", "网格化服务管理以及相关活动", false⟩
def check_e11cdba5adc5_2 := route domain_e11cdba5adc5_2
theorem rule_e11cdba5adc5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e11cdba5adc5_2 p c fact other = .included ↔ territory domain_e11cdba5adc5_2 p c ∧
    fact domain_e11cdba5adc5_2.subject = .yes ∧ (domain_e11cdba5adc5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e11cdba5adc5_2 p c fact other
example : check_e11cdba5adc5_2 "浙江省" "嘉兴市" (fun _ => .yes) .no = .included := by decide
example : check_e11cdba5adc5_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e11cdba5adc5_2 "浙江省" "嘉兴市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《嘉兴市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0978b3017d0cc80b3904e6
原文
第二条　本市行政区域内的大运河世界文化遗产（以下简称大运河遗产）保护，适用本条例。
本条例所称大运河遗产，包括：
（一）遗产河道：苏州塘、嘉兴环城河、杭州塘、崇长港、上塘河；
（二）遗产点：长虹桥、长安闸。
地域和事项 · 「本市行政区域内的大运河世界文化遗产（以下简称大运河遗产）保护，适用本条例。」
-/
def domain_0731239c3c7e_2 : Domain := ⟨"浙江省", "嘉兴市", "的大运河世界文化遗产（以下简称大运河遗产）保护", false⟩
def check_0731239c3c7e_2 := route domain_0731239c3c7e_2
theorem rule_0731239c3c7e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0731239c3c7e_2 p c fact other = .included ↔ territory domain_0731239c3c7e_2 p c ∧
    fact domain_0731239c3c7e_2.subject = .yes ∧ (domain_0731239c3c7e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0731239c3c7e_2 p c fact other
example : check_0731239c3c7e_2 "浙江省" "嘉兴市" (fun _ => .yes) .no = .included := by decide
example : check_0731239c3c7e_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0731239c3c7e_2 "浙江省" "嘉兴市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《嘉兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e910bc80b6855
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_93a09c89a283_2 : Domain := ⟨"浙江省", "嘉兴市", "的文明行为促进工作", false⟩
def check_93a09c89a283_2 := route domain_93a09c89a283_2
theorem rule_93a09c89a283_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_93a09c89a283_2 p c fact other = .included ↔ territory domain_93a09c89a283_2 p c ∧
    fact domain_93a09c89a283_2.subject = .yes ∧ (domain_93a09c89a283_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_93a09c89a283_2 p c fact other
example : check_93a09c89a283_2 "浙江省" "嘉兴市" (fun _ => .yes) .no = .included := by decide
example : check_93a09c89a283_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_93a09c89a283_2 "浙江省" "嘉兴市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《嘉兴市智能网联车辆道路测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce0118552f83
原文
第二十七条　智能网联车辆道路测试与应用主体有下列情形之一的，由市经济和信息化部门责令暂停相关道路测试、应用活动并限期整改：
（一）未按照安全性自我声明载明的项目、时段、路段或者区域进行道路测试与应用的；
（二）未按照规定配备驾驶人或者安全员的；
（三）未履行风险提示义务或者未采取必要的安全措施的；
（四）未接入市智能网联车辆道路测试与应用服务管理平台的；
（五）未制定应急处置预案或者发生故障、造成事故等特殊情况未有效采取应急措施的；
（六）发生网络安全或者数据安全事故的；
（七）法律、法规规定其他应当暂停道路测试、应用活动的。
智能网联车辆道路测试与应用主体按照要求完成整改后，方可恢复相关道路测试、应用活动。
列举情形之一 · 「智能网联车辆道路测试与应用主体有下列情形之一的，由市经济和信息化部门责令暂停相关道路测试、应用活动并限期整改：」
-/
def check_2a059e1b9798_27 := review .alternative 7
theorem rule_2a059e1b9798_27 (xs : List Item) :
    check_2a059e1b9798_27 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_2a059e1b9798_27 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_2a059e1b9798_27 (List.replicate 7 .no) = .clear := by decide
example : check_2a059e1b9798_27 (List.replicate 7 .unknown) = .pending := by decide
example : check_2a059e1b9798_27 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《嘉兴市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b32a02d3348
原文
第十五条　机动车驾驶人应当遵守下列规定：
（一）按照允许停放的时段、泊位以及规定的车辆类型停放车辆，不得长期占用公共停车资源；
（二）按照规定支付停车费；
（三）错时使用停车位的，应当服从错时开放单位的管理，在规定时段、区域内停放车辆；
（四）因交通管制、突发事件处置等需要，应当驾驶车辆立即驶离；
（五）法律、法规规定的其他事项。
分项义务 · 「机动车驾驶人应当遵守下列规定：」
-/
def check_b6589fee1801_15 := review .obligation 5
theorem rule_b6589fee1801_15 (xs : List Item) :
    check_b6589fee1801_15 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b6589fee1801_15 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b6589fee1801_15 (List.replicate 5 .yes) = .clear := by decide
example : check_b6589fee1801_15 (List.replicate 5 .unknown) = .pending := by decide
example : check_b6589fee1801_15 (List.replicate 4 .no) = .wrongCount := by decide

/- 《嘉兴市科创金融促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197cf1f0240776b
原文
第二条　本市行政区域内的科创金融促进工作，适用本条例。
本条例所称科创金融，是指通过优化金融资源配置，创新金融工具、金融产品和服务模式，为科技创新活动提供全生命周期的金融支持和服务。
地域和事项 · 「本市行政区域内的科创金融促进工作，适用本条例。」
-/
def domain_5af9795e48ed_2 : Domain := ⟨"浙江省", "嘉兴市", "的科创金融促进工作", false⟩
def check_5af9795e48ed_2 := route domain_5af9795e48ed_2
theorem rule_5af9795e48ed_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5af9795e48ed_2 p c fact other = .included ↔ territory domain_5af9795e48ed_2 p c ∧
    fact domain_5af9795e48ed_2.subject = .yes ∧ (domain_5af9795e48ed_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5af9795e48ed_2 p c fact other
example : check_5af9795e48ed_2 "浙江省" "嘉兴市" (fun _ => .yes) .no = .included := by decide
example : check_5af9795e48ed_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5af9795e48ed_2 "浙江省" "嘉兴市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《嘉兴市综合查一次若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a8980cf46ca
原文
第二条　本市行政区域内开展综合查一次及其他相关工作，适用本规定。
本规定所称综合查一次，是指对同一检查对象实施的多项行政检查，由不同行政机关或者同一行政机关同时一次性开展的行政检查模式。
地域和事项 · 「本市行政区域内开展综合查一次及其他相关工作，适用本规定。」
-/
def domain_67aa02b4bbb1_2 : Domain := ⟨"浙江省", "嘉兴市", "开展综合查一次及其他相关工作", false⟩
def check_67aa02b4bbb1_2 := route domain_67aa02b4bbb1_2
theorem rule_67aa02b4bbb1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_67aa02b4bbb1_2 p c fact other = .included ↔ territory domain_67aa02b4bbb1_2 p c ∧
    fact domain_67aa02b4bbb1_2.subject = .yes ∧ (domain_67aa02b4bbb1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_67aa02b4bbb1_2 p c fact other
example : check_67aa02b4bbb1_2 "浙江省" "嘉兴市" (fun _ => .yes) .no = .included := by decide
example : check_67aa02b4bbb1_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_67aa02b4bbb1_2 "浙江省" "嘉兴市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《嘉兴市综合查一次若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a8980cf46ca
原文
第五条　行政检查活动有下列情形之一的，可以开展综合查一次：
（一）不同行政机关对同一检查对象实施的多项行政检查，可以同时一次性开展的；
（二）涉及不同区域或者层级之间职责衔接的；
（三）其他适用综合查一次的情形。
同一行政机关对同一检查对象实施多项行政检查的，原则上应当开展综合查一次。
列举情形之一 · 「行政检查活动有下列情形之一的，可以开展综合查一次：」
-/
def check_67aa02b4bbb1_5 := review .alternative 3
theorem rule_67aa02b4bbb1_5 (xs : List Item) :
    check_67aa02b4bbb1_5 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_67aa02b4bbb1_5 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_67aa02b4bbb1_5 (List.replicate 3 .no) = .clear := by decide
example : check_67aa02b4bbb1_5 (List.replicate 3 .unknown) = .pending := by decide
example : check_67aa02b4bbb1_5 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《嘉兴市西塘古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a5f29f7f74787
原文
第五条　嘉善县人民政府确定的西塘古镇保护机构，负责古镇保护的具体工作，并履行下列职责：
（一）组织实施保护规划；
（二）会同有关部门组织编制和实施古镇建筑维护修缮计划、外部修缮技术导则、古镇户外设施设备设置导则；
（三）建设和维护古镇基础设施、公共服务设施；
（四）统筹推进古镇文化和旅游融合发展；
（五）发掘、研究、保护和传承古镇历史文化遗产；
（六）组织开展古镇的宣传推广、展览展示、对外交流；
（七）其他有关保护工作。
分项义务 · 「嘉善县人民政府确定的西塘古镇保护机构，负责古镇保护的具体工作，并履行下列职责：」
-/
def check_91d68ef1e1d6_5 := review .obligation 7
theorem rule_91d68ef1e1d6_5 (xs : List Item) :
    check_91d68ef1e1d6_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_91d68ef1e1d6_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_91d68ef1e1d6_5 (List.replicate 7 .yes) = .clear := by decide
example : check_91d68ef1e1d6_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_91d68ef1e1d6_5 (List.replicate 6 .no) = .wrongCount := by decide

end LocalLaw.Supplement
