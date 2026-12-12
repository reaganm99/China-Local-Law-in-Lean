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

/- 《包头市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5cf4c14ce
原文
第二条　本条例适用于本市行政区域内各部门、企业事业单位专业技术人员的继续教育工作。
地域和事项 · 「本条例适用于本市行政区域内各部门、企业事业单位专业技术人员的继续教育工作。」
-/
def domain_5b2e5c24f544_2 : Domain := ⟨"内蒙古自治区", "包头市", "各部门、企业事业单位专业技术人员的继续教育工作", false⟩
def check_5b2e5c24f544_2 := route domain_5b2e5c24f544_2
theorem rule_5b2e5c24f544_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5b2e5c24f544_2 p c fact other = .included ↔ territory domain_5b2e5c24f544_2 p c ∧
    fact domain_5b2e5c24f544_2.subject = .yes ∧ (domain_5b2e5c24f544_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5b2e5c24f544_2 p c fact other
example : check_5b2e5c24f544_2 "内蒙古自治区" "包头市" (fun _ => .yes) .no = .included := by decide
example : check_5b2e5c24f544_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5b2e5c24f544_2 "内蒙古自治区" "包头市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《包头市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f8bf87304
原文
第二条　在本市行政区域内从事专利促进与保护有关的活动，适用本条例。
地域和事项 · 「在本市行政区域内从事专利促进与保护有关的活动，适用本条例。」
-/
def domain_511dfeb2afa4_2 : Domain := ⟨"内蒙古自治区", "包头市", "从事专利促进与保护有关的活动", false⟩
def check_511dfeb2afa4_2 := route domain_511dfeb2afa4_2
theorem rule_511dfeb2afa4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_511dfeb2afa4_2 p c fact other = .included ↔ territory domain_511dfeb2afa4_2 p c ∧
    fact domain_511dfeb2afa4_2.subject = .yes ∧ (domain_511dfeb2afa4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_511dfeb2afa4_2 p c fact other
example : check_511dfeb2afa4_2 "内蒙古自治区" "包头市" (fun _ => .yes) .no = .included := by decide
example : check_511dfeb2afa4_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_511dfeb2afa4_2 "内蒙古自治区" "包头市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文
第二条　本市行政区域内优化营商环境工作，适用本条例。
地域和事项 · 「本市行政区域内优化营商环境工作，适用本条例。」
-/
def domain_bdab6769688f_2 : Domain := ⟨"内蒙古自治区", "包头市", "优化营商环境工作", false⟩
def check_bdab6769688f_2 := route domain_bdab6769688f_2
theorem rule_bdab6769688f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bdab6769688f_2 p c fact other = .included ↔ territory domain_bdab6769688f_2 p c ∧
    fact domain_bdab6769688f_2.subject = .yes ∧ (domain_bdab6769688f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bdab6769688f_2 p c fact other
example : check_bdab6769688f_2 "内蒙古自治区" "包头市" (fun _ => .yes) .no = .included := by decide
example : check_bdab6769688f_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bdab6769688f_2 "内蒙古自治区" "包头市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《包头市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c69e972578f
原文
第七条　个人养犬，应当具备下列条件：
（一）具有本市户籍或者居住证；
（二）有完全民事行为能力；
（三）有固定住所且独户居住。
养犬重点管理区内不得饲养大型犬（导盲犬、扶助犬等工作犬除外）、烈性犬。
分项义务 · 「个人养犬，应当具备下列条件：」
-/
def check_b1f6bf4449de_7 := review .obligation 3
theorem rule_b1f6bf4449de_7 (xs : List Item) :
    check_b1f6bf4449de_7 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_b1f6bf4449de_7 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_b1f6bf4449de_7 (List.replicate 3 .yes) = .clear := by decide
example : check_b1f6bf4449de_7 (List.replicate 3 .unknown) = .pending := by decide
example : check_b1f6bf4449de_7 (List.replicate 2 .no) = .wrongCount := by decide

/- 《包头市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c69e972578f
原文
第十九条　在养犬重点管理区携犬出户时应当遵守下列规定：
（一）为犬只佩戴犬牌；
（二）由完全民事行为能力人用犬链（绳）牵领；
（三）在楼道、电梯及其他拥挤场合，应当收紧犬绳贴身携带犬只；
（四）主动避让他人，尤其是老年人、残疾人、孕妇和儿童等特殊人群；
（五）即时清理犬只粪便；
（六）有效制止犬只吠叫、追咬等攻击他人的行为；
（七）法律、法规的其他规定。
分项义务 · 「在养犬重点管理区携犬出户时应当遵守下列规定：」
-/
def check_b1f6bf4449de_19 := review .obligation 7
theorem rule_b1f6bf4449de_19 (xs : List Item) :
    check_b1f6bf4449de_19 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_b1f6bf4449de_19 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_b1f6bf4449de_19 (List.replicate 7 .yes) = .clear := by decide
example : check_b1f6bf4449de_19 (List.replicate 7 .unknown) = .pending := by decide
example : check_b1f6bf4449de_19 (List.replicate 6 .no) = .wrongCount := by decide

/- 《包头市再生水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf345c332a9c
原文
第二条　本市行政区域内从事再生水规划、建设、利用、管理和经营活动，适用本条例。
本条例所称再生水，是指雨水、施工降水、污水经净化处理后，水质达到国家再生水水质标准，可在一定范围内使用的非饮用水。
本条例所称再生水利用设施，是指再生水厂、输配水管网、加压泵站以及其他附属设施和用水单位自建的再生水利用设施。
地域和事项 · 「本市行政区域内从事再生水规划、建设、利用、管理和经营活动，适用本条例。」
-/
def domain_17accc1d7e15_2 : Domain := ⟨"内蒙古自治区", "包头市", "从事再生水规划、建设、利用、管理和经营活动", false⟩
def check_17accc1d7e15_2 := route domain_17accc1d7e15_2
theorem rule_17accc1d7e15_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_17accc1d7e15_2 p c fact other = .included ↔ territory domain_17accc1d7e15_2 p c ∧
    fact domain_17accc1d7e15_2.subject = .yes ∧ (domain_17accc1d7e15_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_17accc1d7e15_2 p c fact other
example : check_17accc1d7e15_2 "内蒙古自治区" "包头市" (fun _ => .yes) .no = .included := by decide
example : check_17accc1d7e15_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_17accc1d7e15_2 "内蒙古自治区" "包头市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《包头市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dd5d3c76ff
原文
第二条　本市行政区域内地名的命名、更名、使用、文化保护及其相关管理活动，适用本条例。
地域和事项 · 「本市行政区域内地名的命名、更名、使用、文化保护及其相关管理活动，适用本条例。」
-/
def domain_be39493878b4_2 : Domain := ⟨"内蒙古自治区", "包头市", "地名的命名、更名、使用、文化保护及其相关管理活动", false⟩
def check_be39493878b4_2 := route domain_be39493878b4_2
theorem rule_be39493878b4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_be39493878b4_2 p c fact other = .included ↔ territory domain_be39493878b4_2 p c ∧
    fact domain_be39493878b4_2.subject = .yes ∧ (domain_be39493878b4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_be39493878b4_2 p c fact other
example : check_be39493878b4_2 "内蒙古自治区" "包头市" (fun _ => .yes) .no = .included := by decide
example : check_be39493878b4_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_be39493878b4_2 "内蒙古自治区" "包头市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《包头市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dd5d3c76ff
原文
第七条　地名由专名和通名两部分组成。地名的命名应当遵循下列规定：
（一）含义明确、健康，不违背公序良俗；
（二）符合地理实体的实际地域、规模、性质等特征；
（三）使用国家通用语言文字，避免使用生僻字；
（四）一般不以人名作地名，不以国家领导人的名字作地名；
（五）不以外国人名、地名作地名；
（六）不以企业名称或者商标名称作地名；
（七）本市著名的自然地理实体名称，市、旗县区行政区划名称，不应重名，并避免同音；
（八）本市行政区域内的苏木乡镇名称，同一个旗县区行政区域内的嘎查村民委员会、居民委员会所在地名称，同一个建成区内的街路巷名称，同一个建成区内的具有重要地理方位意义的住宅区、楼宇名称，不应重名，并避免同音；
（九）不以国内著名的自然地理实体、历史文化遗产遗址、超出本市行政区域范围的地理实体名称作行政区划专名；
（十）具有重要地理方位意义的交通运输、水利、电力、通信、气象等设施名称，一般应当与所在地地名统一。
分项义务 · 「地名的命名应当遵循下列规定：」
-/
def check_be39493878b4_7 := review .obligation 10
theorem rule_be39493878b4_7 (xs : List Item) :
    check_be39493878b4_7 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_be39493878b4_7 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_be39493878b4_7 (List.replicate 10 .yes) = .clear := by decide
example : check_be39493878b4_7 (List.replicate 10 .unknown) = .pending := by decide
example : check_be39493878b4_7 (List.replicate 9 .no) = .wrongCount := by decide

/- 《包头市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dd5d3c76ff
原文
第九条　新建城镇道路使用的通名，一般应当符合下列规定：
（一）道路红线为四十米以上称为街（大街）；
（二）道路红线为三十至四十（不含四十米）米称为路（大路）；
（三）道路红线为二十二至三十（不含三十米）米称为道（大道）；
（四）其他街坊、小区的区间道路可以称为巷。
分项义务 · 「新建城镇道路使用的通名，一般应当符合下列规定：」
-/
def check_be39493878b4_9 := review .obligation 4
theorem rule_be39493878b4_9 (xs : List Item) :
    check_be39493878b4_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_be39493878b4_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_be39493878b4_9 (List.replicate 4 .yes) = .clear := by decide
example : check_be39493878b4_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_be39493878b4_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文
第十九条　控制性详细规划应当包括下列内容：
（一）土地使用性质及其兼容性等用地功能控制要求；
（二）容积率、建筑高度、建筑密度、绿地率等用地指标；
（三）基础设施、公共服务设施、公共安全设施的用地规模、范围及具体控制要求，地下管线控制要求；
（四）基础设施用地的控制界限、各类绿地范围的控制线、历史文化街区和历史建筑的保护范围界线、地表水体保护和控制的地域界线及控制要求。
地块的主要用途，建筑密度、建筑高度、容积率、绿地率、基础设施和公共服务设施配套规定应当作为控制性详细规划的强制性内容。
分项义务 · 「控制性详细规划应当包括下列内容：」
-/
def check_4bcc27febdad_19 := review .obligation 4
theorem rule_4bcc27febdad_19 (xs : List Item) :
    check_4bcc27febdad_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_4bcc27febdad_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_4bcc27febdad_19 (List.replicate 4 .yes) = .clear := by decide
example : check_4bcc27febdad_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_4bcc27febdad_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文
第六十条　有下列情形之一的，组织编制机关方可按照规定的权限和程序修改城市总体规划、镇总体规划：
（一）上级人民政府制定的城乡规划发生变更，提出修改规划要求的；
（二）行政区划调整确需修改规划的；
（三）因国务院、自治区批准重大建设工程确需修改规划的；
（四）经评估确需修改规划的；
（五）城乡规划的审批机关认为应当修改规划的其他情形。
修改城市总体规划、镇总体规划前，组织编制机关应当对原规划的实施情况进行总结，并向原审批机关报告；修改涉及城市总体规划、镇总体规划强制性内容的，应当先向原审批机关提出专题报告，经同意后，方可编制修改方案。修改后的城市总体规划、镇总体规划，应当按照原审批程序报批。
列举情形之一 · 「有下列情形之一的，组织编制机关方可按照规定的权限和程序修改城市总体规划、镇总体规划：」
-/
def check_4bcc27febdad_60 := review .alternative 5
theorem rule_4bcc27febdad_60 (xs : List Item) :
    check_4bcc27febdad_60 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_4bcc27febdad_60 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_4bcc27febdad_60 (List.replicate 5 .no) = .clear := by decide
example : check_4bcc27febdad_60 (List.replicate 5 .unknown) = .pending := by decide
example : check_4bcc27febdad_60 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文
第六十二条　有下列情形之一的，组织编制机关方可按照规定权限和程序修改控制性详细规划：
（一）因总体规划修改对城镇布局和功能产生重大影响的；
（二）规划实施中经论证认为确需修改并经原审批机关审查同意的；
（三）因实施国家、自治区、市重点工程项目涉及公共利益需要修改的；
（四）法律、法规规定的其他情形。
修改控制性详细规划的，组织编制机关应当对修改的必要性进行论证，征求规划地段内利害关系人的意见，并向原审批机关提出专题报告，经原审批机关同意后，方可编制修改方案。修改后的控制性详细规划报原审批机关批准，备案机关备案。控制性详细规划修改涉及城市总体规划、镇总体规划的强制性内容的，应当先修改总体规划。
列举情形之一 · 「有下列情形之一的，组织编制机关方可按照规定权限和程序修改控制性详细规划：」
-/
def check_4bcc27febdad_62 := review .alternative 4
theorem rule_4bcc27febdad_62 (xs : List Item) :
    check_4bcc27febdad_62 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_4bcc27febdad_62 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_4bcc27febdad_62 (List.replicate 4 .no) = .clear := by decide
example : check_4bcc27febdad_62 (List.replicate 4 .unknown) = .pending := by decide
example : check_4bcc27febdad_62 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文
第二条　本市行政区域内城市公共汽车客运的规划、建设、管理、运营等相关活动，适用本条例。
地域和事项 · 「本市行政区域内城市公共汽车客运的规划、建设、管理、运营等相关活动，适用本条例。」
-/
def domain_843d252c2bb0_2 : Domain := ⟨"内蒙古自治区", "包头市", "城市公共汽车客运的规划、建设、管理、运营等相关活动", false⟩
def check_843d252c2bb0_2 := route domain_843d252c2bb0_2
theorem rule_843d252c2bb0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_843d252c2bb0_2 p c fact other = .included ↔ territory domain_843d252c2bb0_2 p c ∧
    fact domain_843d252c2bb0_2.subject = .yes ∧ (domain_843d252c2bb0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_843d252c2bb0_2 p c fact other
example : check_843d252c2bb0_2 "内蒙古自治区" "包头市" (fun _ => .yes) .no = .included := by decide
example : check_843d252c2bb0_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_843d252c2bb0_2 "内蒙古自治区" "包头市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文
第二十九条　运营企业应当遵守下列规定：
（一）按照核定的线路、班次、站点、时间、车辆数和车型运营；
（二）按照行业发展需求，对从业人员进行职业培训与考核，加强法治教育和职业道德培训；
（三）执行行业服务标准和规范，保证服务质量；
（四）执行政府价格主管部门依法核准的票价；
（五）建立实时查询、车辆运营调度、安全监控、应急处置等智能化信息管理系统；
（六）加强对运营车辆的维护和检测，保证车辆技术、安全性能符合有关标准；
（七）城市公共汽车客运的其他规范和标准。
分项义务 · 「运营企业应当遵守下列规定：」
-/
def check_843d252c2bb0_29 := review .obligation 7
theorem rule_843d252c2bb0_29 (xs : List Item) :
    check_843d252c2bb0_29 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_843d252c2bb0_29 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_843d252c2bb0_29 (List.replicate 7 .yes) = .clear := by decide
example : check_843d252c2bb0_29 (List.replicate 7 .unknown) = .pending := by decide
example : check_843d252c2bb0_29 (List.replicate 6 .no) = .wrongCount := by decide

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文
第三十二条　从事城市公共汽车客运服务的驾驶人员以及其他随车工作人员应当遵守下列规定：
（一）着装整洁、礼貌待客、规范服务、准确播报线路、站点名称，为老、幼、病、残、孕乘客提供必要的乘车帮助；
（二）按照价格主管部门核准的票价收费，并执行有关优惠乘车的规定；
（三）按照规定的线路、站点和时间运营，不得到站不停、拒载乘客、中途甩客或者在站点外随意停车上下客；
（四）维护车内设施，保持车辆整洁；
（五）维护车内秩序，发现违法犯罪行为应当及时报告公安部门并协助调查取证；
（六）发生突发事件时应当及时处置，保护乘客安全，不得先于乘客弃车逃离；
（七）其他有关运营服务的行业规范。
分项义务 · 「从事城市公共汽车客运服务的驾驶人员以及其他随车工作人员应当遵守下列规定：」
-/
def check_843d252c2bb0_32 := review .obligation 7
theorem rule_843d252c2bb0_32 (xs : List Item) :
    check_843d252c2bb0_32 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_843d252c2bb0_32 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_843d252c2bb0_32 (List.replicate 7 .yes) = .clear := by decide
example : check_843d252c2bb0_32 (List.replicate 7 .unknown) = .pending := by decide
example : check_843d252c2bb0_32 (List.replicate 6 .no) = .wrongCount := by decide

/- 《包头市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740efe257d5513
原文
第七条　房地产开发企业在领取营业执照三十日内，应当到市房产行政主管部门备案。
备案必须提交下列文件：（一）营业执照复印件（加盖登记机关公章）；（二）章程；（三）有关部门出具的验资证明；
（四）法定代表人的身份证明；
（五）专业技术人员的资格证书、任职文件或者聘用合同；（六）法律、法规规定的其他文件。
分项义务 · 「备案必须提交下列文件：」
-/
def check_8b7e46a3ca14_7 := review .obligation 6
theorem rule_8b7e46a3ca14_7 (xs : List Item) :
    check_8b7e46a3ca14_7 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_8b7e46a3ca14_7 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_8b7e46a3ca14_7 (List.replicate 6 .yes) = .clear := by decide
example : check_8b7e46a3ca14_7 (List.replicate 6 .unknown) = .pending := by decide
example : check_8b7e46a3ca14_7 (List.replicate 5 .no) = .wrongCount := by decide

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文
第二条　本市行政区域内的城市更新及其监督管理，适用本条例。
本条例所称城市更新，是指在本市城镇开发边界内，对城市空间形态和城市功能持续完善和优化调整的活动。
地域和事项 · 「本市行政区域内的城市更新及其监督管理，适用本条例。」
-/
def domain_ece0151f5db6_2 : Domain := ⟨"内蒙古自治区", "包头市", "的城市更新及其监督管理", false⟩
def check_ece0151f5db6_2 := route domain_ece0151f5db6_2
theorem rule_ece0151f5db6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ece0151f5db6_2 p c fact other = .included ↔ territory domain_ece0151f5db6_2 p c ∧
    fact domain_ece0151f5db6_2.subject = .yes ∧ (domain_ece0151f5db6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ece0151f5db6_2 p c fact other
example : check_ece0151f5db6_2 "内蒙古自治区" "包头市" (fun _ => .yes) .no = .included := by decide
example : check_ece0151f5db6_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ece0151f5db6_2 "内蒙古自治区" "包头市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《包头市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d9f6d034df
原文
第二条　本条例适用于本市行政区域内的大气污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内的大气污染防治及其监督管理活动。」
-/
def domain_c5a1cc5473a8_2 : Domain := ⟨"内蒙古自治区", "包头市", "的大气污染防治及其监督管理活动", false⟩
def check_c5a1cc5473a8_2 := route domain_c5a1cc5473a8_2
theorem rule_c5a1cc5473a8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c5a1cc5473a8_2 p c fact other = .included ↔ territory domain_c5a1cc5473a8_2 p c ∧
    fact domain_c5a1cc5473a8_2.subject = .yes ∧ (domain_c5a1cc5473a8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c5a1cc5473a8_2 p c fact other
example : check_c5a1cc5473a8_2 "内蒙古自治区" "包头市" (fun _ => .yes) .no = .included := by decide
example : check_c5a1cc5473a8_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c5a1cc5473a8_2 "内蒙古自治区" "包头市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《包头市实施《内蒙古自治区文明行为促进条例》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196610dd39a14af
原文
第二条　本办法适用于本市行政区域内文明行为促进及其相关工作。
地域和事项 · 「本办法适用于本市行政区域内文明行为促进及其相关工作。」
-/
def domain_c2caa68dc84c_2 : Domain := ⟨"内蒙古自治区", "包头市", "文明行为促进及其相关工作", false⟩
def check_c2caa68dc84c_2 := route domain_c2caa68dc84c_2
theorem rule_c2caa68dc84c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c2caa68dc84c_2 p c fact other = .included ↔ territory domain_c2caa68dc84c_2 p c ∧
    fact domain_c2caa68dc84c_2.subject = .yes ∧ (domain_c2caa68dc84c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c2caa68dc84c_2 p c fact other
example : check_c2caa68dc84c_2 "内蒙古自治区" "包头市" (fun _ => .yes) .no = .included := by decide
example : check_c2caa68dc84c_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c2caa68dc84c_2 "内蒙古自治区" "包头市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《包头市实施《内蒙古自治区文明行为促进条例》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196610dd39a14af
原文
第十四条　公民应当遵守下列文明行为规范：
（一）遵守市民公约、居民公约、村规民约，树立文明新风；
（二）尊老爱幼、男女平等、夫妻和睦、勤俭持家、团结邻里，培育传承优良家风家训；
（三）拥军优属，尊敬道德模范等先进典型；
（四）尊崇英雄烈士，保护烈士陵园、烈士故居等烈士纪念设施，弘扬革命精神，赓续红色血脉；
（五）关爱扶助残疾人；
（六）植树造林，保护森林、草地等自然资源；
（七）爱护野生动植物，维护生物多样性。
分项义务 · 「公民应当遵守下列文明行为规范：」
-/
def check_c2caa68dc84c_14 := review .obligation 7
theorem rule_c2caa68dc84c_14 (xs : List Item) :
    check_c2caa68dc84c_14 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_c2caa68dc84c_14 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_c2caa68dc84c_14 (List.replicate 7 .yes) = .clear := by decide
example : check_c2caa68dc84c_14 (List.replicate 7 .unknown) = .pending := by decide
example : check_c2caa68dc84c_14 (List.replicate 6 .no) = .wrongCount := by decide

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文
第二条　本市行政区域内市政设施的规划、建设、养护、维修、使用和监督管理，适用本条例。
本条例所称市政设施是指城市道路、城市道路空间、城市桥涵、城市排水、城市照明设施及其附属设施。
依附于城市道路的其他设施的管理按照有关法律、法规规定执行。
地域和事项 · 「本市行政区域内市政设施的规划、建设、养护、维修、使用和监督管理，适用本条例。」
-/
def domain_2adbdcce9b70_2 : Domain := ⟨"内蒙古自治区", "包头市", "市政设施的规划、建设、养护、维修、使用和监督管理", false⟩
def check_2adbdcce9b70_2 := route domain_2adbdcce9b70_2
theorem rule_2adbdcce9b70_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2adbdcce9b70_2 p c fact other = .included ↔ territory domain_2adbdcce9b70_2 p c ∧
    fact domain_2adbdcce9b70_2.subject = .yes ∧ (domain_2adbdcce9b70_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2adbdcce9b70_2 p c fact other
example : check_2adbdcce9b70_2 "内蒙古自治区" "包头市" (fun _ => .yes) .no = .included := by decide
example : check_2adbdcce9b70_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2adbdcce9b70_2 "内蒙古自治区" "包头市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文
第二十六条　在城市道路范围内，禁止从事下列行为：
（一）擅自占用或者挖掘城市道路；
（二）履带车、铁轮车或者超重、超高、超长车辆擅自在城市道路上行驶；
（三）机动车在非指定的城市道路上试刹车；
（四）擅自在城市道路上建设建筑物、构筑物；
（五）擅自设置广告牌或者其他挂浮物；
（六）擅自开设通道或者设置坡道；
（七）擅自设置隔离护栏、隔离桩、墩，移动附属设施（交通安全管理设施除外）；
（八）从事各类经营活动；
（九）倾倒垃圾（渣土）、撒漏其他液（固）体物质、排放污（废）水；
（十）埋设地锚，焊接、切割、破碎金属和焚烧物品；
（十一）直接搅拌水泥砂浆、混凝土及其他拌合物；
（十二）其他损害、侵占城市道路的行为。
分项禁止 · 「在城市道路范围内，禁止从事下列行为：」
-/
def check_2adbdcce9b70_26 := review .prohibition 12
theorem rule_2adbdcce9b70_26 (xs : List Item) :
    check_2adbdcce9b70_26 xs = .prohibited ↔ xs.length = 12 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 12 xs
example : check_2adbdcce9b70_26 (.yes :: List.replicate 11 .unknown) = .prohibited := by decide
example : check_2adbdcce9b70_26 (List.replicate 12 .no) = .clear := by decide
example : check_2adbdcce9b70_26 (List.replicate 12 .unknown) = .pending := by decide
example : check_2adbdcce9b70_26 (List.replicate 11 .yes) = .wrongCount := by decide

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文
第二十八条　占用、挖掘、穿越、养护、维修城市道路的单位和个人应当遵守下列规定：
（一）采取有效措施降低噪声、控制扬尘；
（二）涉及供水、排水、燃气、电力、通信等地下管线安全的，查明地下管线情况，并会同管线产权单位制定相应保护措施；
（三）影响道路交通的，按照交通组织方案采取临时措施保障通行、维护交通秩序，并接受公安交通管理部门的监督指导；
（四）期限届满或者作业结束后及时清理现场，拆除临时设施；
（五）法律、法规、规章规定的其他要求。
分项义务 · 「占用、挖掘、穿越、养护、维修城市道路的单位和个人应当遵守下列规定：」
-/
def check_2adbdcce9b70_28 := review .obligation 5
theorem rule_2adbdcce9b70_28 (xs : List Item) :
    check_2adbdcce9b70_28 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2adbdcce9b70_28 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2adbdcce9b70_28 (List.replicate 5 .yes) = .clear := by decide
example : check_2adbdcce9b70_28 (List.replicate 5 .unknown) = .pending := by decide
example : check_2adbdcce9b70_28 (List.replicate 4 .no) = .wrongCount := by decide

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文
第五十九条　任何单位和个人都应当保护城市照明设施，不得实施下列行为：
（一）在城市照明设施上刻划、涂污；
（二）在城市照明设施安全距离内，擅自植树、挖坑取土或者设置其他物体，或者倾倒含酸、碱、盐等腐蚀物或者具有腐蚀性的废渣、废液，或者堆放物品、修建建（构）筑物；
（三）擅自在城市照明设施上张贴、悬挂、设置宣传品、广告；
（四）擅自在城市照明设施上架设线缆、安置其他设施或者接用电源；
（五）擅自迁移、拆除、利用、停用、改动城市照明设施；
（六）其他可能影响城市照明设施正常运行的行为。
分项禁止 · 「任何单位和个人都应当保护城市照明设施，不得实施下列行为：」
-/
def check_2adbdcce9b70_59 := review .prohibition 6
theorem rule_2adbdcce9b70_59 (xs : List Item) :
    check_2adbdcce9b70_59 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_2adbdcce9b70_59 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_2adbdcce9b70_59 (List.replicate 6 .no) = .clear := by decide
example : check_2adbdcce9b70_59 (List.replicate 6 .unknown) = .pending := by decide
example : check_2adbdcce9b70_59 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《包头市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056dae1fc34ea
原文
第二条　本市行政区域内建筑垃圾产生、收集、贮存、运输、消纳、利用及其监督管理等活动，适用本条例。
地域和事项 · 「本市行政区域内建筑垃圾产生、收集、贮存、运输、消纳、利用及其监督管理等活动，适用本条例。」
-/
def domain_93474a5f59a9_2 : Domain := ⟨"内蒙古自治区", "包头市", "建筑垃圾产生、收集、贮存、运输、消纳、利用及其监督管理等活动", false⟩
def check_93474a5f59a9_2 := route domain_93474a5f59a9_2
theorem rule_93474a5f59a9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_93474a5f59a9_2 p c fact other = .included ↔ territory domain_93474a5f59a9_2 p c ∧
    fact domain_93474a5f59a9_2.subject = .yes ∧ (domain_93474a5f59a9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_93474a5f59a9_2 p c fact other
example : check_93474a5f59a9_2 "内蒙古自治区" "包头市" (fun _ => .yes) .no = .included := by decide
example : check_93474a5f59a9_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_93474a5f59a9_2 "内蒙古自治区" "包头市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《包头市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056dae1fc34ea
原文
第十二条　装饰装修垃圾产生单位和个人应当遵守下列规定：
（一）装饰装修前将装饰装修时间、地点、规模等信息告知管理责任人；
（二）不得将装饰装修垃圾和生活垃圾混放处置；
（三）装饰装修垃圾袋装收集，及时交由经依法核准的运输单位运送或者堆放到管理责任人确定的暂存设施、场所。
分项义务 · 「装饰装修垃圾产生单位和个人应当遵守下列规定：」
-/
def check_93474a5f59a9_12 := review .obligation 3
theorem rule_93474a5f59a9_12 (xs : List Item) :
    check_93474a5f59a9_12 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_93474a5f59a9_12 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_93474a5f59a9_12 (List.replicate 3 .yes) = .clear := by decide
example : check_93474a5f59a9_12 (List.replicate 3 .unknown) = .pending := by decide
example : check_93474a5f59a9_12 (List.replicate 2 .no) = .wrongCount := by decide

/- 《包头市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056dae1fc34ea
原文
第十五条　建筑垃圾运输单位应当遵守下列规定：
（一）建立建筑垃圾运输管理台账；
（二）使用密封的专用车辆运输建筑垃圾；
（三）运输过程中保持运输工具整洁，防止遗撒建筑垃圾，不得擅自倾倒建筑垃圾；
（四）将使用的专用车辆报旗县区人民政府市容环境卫生主管部门进行统一登记，并领取载明所属单位、车型、牌号的《建筑垃圾运输车辆登记证》；
（五）运输车辆统一标识，统一安装、使用记录路线、时间和建筑垃圾处置地点的电子信息装置；
（六）随车携带所属单位《建筑垃圾收集运输证》复印件和《建筑垃圾运输车辆登记证》；
（七）运输车辆按照建筑垃圾处理方案中公安机关交通管理部门规定的路线、时间行驶。
分项义务 · 「建筑垃圾运输单位应当遵守下列规定：」
-/
def check_93474a5f59a9_15 := review .obligation 7
theorem rule_93474a5f59a9_15 (xs : List Item) :
    check_93474a5f59a9_15 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_93474a5f59a9_15 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_93474a5f59a9_15 (List.replicate 7 .yes) = .clear := by decide
example : check_93474a5f59a9_15 (List.replicate 7 .unknown) = .pending := by decide
example : check_93474a5f59a9_15 (List.replicate 6 .no) = .wrongCount := by decide

/- 《包头市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056dae1fc34ea
原文
第十八条　建筑垃圾消纳场应当符合下列规定：
（一）有与处理建筑垃圾规模相适应的分类、分拣、堆放和作业场地，硬化出入口道路；
（二）设置消防、排水、防渗、封闭围挡、视频监控以及车辆冲洗等设施；
（三）配备称重、摊铺、碾压、消杀、除尘、照明等设备；
（四）建立健全环境卫生和安全管理制度；
（五）编制封场绿化、复垦或者平整方案；
（六）法律、法规规定的其他要求。
建筑垃圾消纳场不得接收生活垃圾、工业固体废物、农业固体废物。
分项义务 · 「建筑垃圾消纳场应当符合下列规定：」
-/
def check_93474a5f59a9_18 := review .obligation 6
theorem rule_93474a5f59a9_18 (xs : List Item) :
    check_93474a5f59a9_18 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_93474a5f59a9_18 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_93474a5f59a9_18 (List.replicate 6 .yes) = .clear := by decide
example : check_93474a5f59a9_18 (List.replicate 6 .unknown) = .pending := by decide
example : check_93474a5f59a9_18 (List.replicate 5 .no) = .wrongCount := by decide

/- 《包头市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056dae1fc34ea
原文
第二十一条　建筑垃圾综合利用场处理建筑垃圾，应当遵守下列规定：
（一）在作业区域内按照设计方案、相关技术标准堆放建筑垃圾，不得超高超量堆放；
（二）制定并落实建筑垃圾分类、安全防护、水土保持、扬尘防治、消防安全等管理措施；
（三）建立生产质量管理体系，生产及产出应当符合国家和地方的产业政策和产品质量标准。
建筑垃圾综合利用场不得采用列入国家淘汰名录的技术、工艺和设备生产建筑垃圾综合利用产品。
分项义务 · 「建筑垃圾综合利用场处理建筑垃圾，应当遵守下列规定：」
-/
def check_93474a5f59a9_21 := review .obligation 3
theorem rule_93474a5f59a9_21 (xs : List Item) :
    check_93474a5f59a9_21 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_93474a5f59a9_21 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_93474a5f59a9_21 (List.replicate 3 .yes) = .clear := by decide
example : check_93474a5f59a9_21 (List.replicate 3 .unknown) = .pending := by decide
example : check_93474a5f59a9_21 (List.replicate 2 .no) = .wrongCount := by decide

/- 《包头市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814467454e6
原文
第二条　在本市行政区域内以志愿服务组织形式实施的志愿服务活动，适用本条例。
地域和事项 · 「在本市行政区域内以志愿服务组织形式实施的志愿服务活动，适用本条例。」
-/
def domain_194f17f0e88d_2 : Domain := ⟨"内蒙古自治区", "包头市", "以志愿服务组织形式实施的志愿服务活动", false⟩
def check_194f17f0e88d_2 := route domain_194f17f0e88d_2
theorem rule_194f17f0e88d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_194f17f0e88d_2 p c fact other = .included ↔ territory domain_194f17f0e88d_2 p c ∧
    fact domain_194f17f0e88d_2.subject = .yes ∧ (domain_194f17f0e88d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_194f17f0e88d_2 p c fact other
example : check_194f17f0e88d_2 "内蒙古自治区" "包头市" (fun _ => .yes) .no = .included := by decide
example : check_194f17f0e88d_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_194f17f0e88d_2 "内蒙古自治区" "包头市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《包头市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814467454e6
原文
第四条　志愿服务指导委员会履行下列职责：
（一）制定志愿服务工作规划、年度计划及相关管理制度并组织实施；
（二）指导、协调成员单位及志愿服务组织开展志愿服务活动、建立志愿服务站（点）；
（三）建立志愿服务组织、志愿者、志愿服务对象和服务项目平台；
（四）受理志愿服务组织的备案，制作志愿服务证、志愿服务记录册和志愿服务标识；
（五）受理志愿服务组织、志愿者和志愿服务对象的投诉、举报；
（六）组织宣传有关志愿服务的法律、法规、规章和政策，并对其贯彻实施情况进行监督检查；参与制定和修改志愿服务的法律、法规、规章和政策；
（七）对表现突出的志愿服务组织、志愿者以及对志愿服务事业有突出贡献的组织和个人，向市、旗县区人民政府申报给予表彰和奖励；
（八）应当履行的与志愿服务工作有关的其他职责。
分项义务 · 「志愿服务指导委员会履行下列职责：」
-/
def check_194f17f0e88d_4 := review .obligation 8
theorem rule_194f17f0e88d_4 (xs : List Item) :
    check_194f17f0e88d_4 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_194f17f0e88d_4 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_194f17f0e88d_4 (List.replicate 8 .yes) = .clear := by decide
example : check_194f17f0e88d_4 (List.replicate 8 .unknown) = .pending := by decide
example : check_194f17f0e88d_4 (List.replicate 7 .no) = .wrongCount := by decide

/- 《包头市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814467454e6
原文
第八条　志愿服务组织应当履行下列职责：
（一）制定志愿服务组织章程；
（二）制定志愿服务工作制度；
（三）制定志愿服务计划和项目，组织开展志愿服务活动；
（四）负责志愿者招募、登记、注册、培训、记录、评价、表彰等工作，发布志愿服务相关信息；
（五）对志愿服务的内容进行风险评估，为志愿者参与志愿服务活动提供必要的帮助，维护其合法权益；
（六）筹集、接受、使用和管理志愿服务的资金、物资；
（七）开展志愿服务的宣传与交流活动；
（八）志愿服务组织章程规定的其他职责。
分项义务 · 「志愿服务组织应当履行下列职责：」
-/
def check_194f17f0e88d_8 := review .obligation 8
theorem rule_194f17f0e88d_8 (xs : List Item) :
    check_194f17f0e88d_8 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_194f17f0e88d_8 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_194f17f0e88d_8 (List.replicate 8 .yes) = .clear := by decide
example : check_194f17f0e88d_8 (List.replicate 8 .unknown) = .pending := by decide
example : check_194f17f0e88d_8 (List.replicate 7 .no) = .wrongCount := by decide

/- 《包头市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814467454e6
原文
第十九条　志愿者应当履行下列义务：
（一）向志愿服务组织提供本人真实准确的服务技能等基本信息；
（二）履行志愿服务承诺并完成志愿服务活动；
（三）参加志愿服务组织的知识和技能培训，接受志愿服务组织的指导和安排；
（四）按照规定佩戴和使用志愿服务标识；
（五）因故中止或者终止志愿服务活动时，及时告知志愿服务组织和志愿服务对象；
（六）维护志愿服务组织和志愿者的声誉和形象，不得以志愿者或者志愿服务组织的名义组织或者参与违反志愿服务宗旨、原则的活动；
（七）不得向志愿服务对象提出或者变相提出支付报酬的要求；
（八）尊重志愿服务对象的意愿和人格、隐私等权利，依法保守志愿服务对象的个人隐私和商业秘密；
（九）法律、法规及志愿服务组织章程规定的其他义务。
分项义务 · 「志愿者应当履行下列义务：」
-/
def check_194f17f0e88d_19 := review .obligation 9
theorem rule_194f17f0e88d_19 (xs : List Item) :
    check_194f17f0e88d_19 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_194f17f0e88d_19 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_194f17f0e88d_19 (List.replicate 9 .yes) = .clear := by decide
example : check_194f17f0e88d_19 (List.replicate 9 .unknown) = .pending := by decide
example : check_194f17f0e88d_19 (List.replicate 8 .no) = .wrongCount := by decide

/- 《包头市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dc1f7676d6
原文
第二条　在本市行政区域内保护、开发、利用、节约和管理水资源，适用本条例。
地域和事项 · 「在本市行政区域内保护、开发、利用、节约和管理水资源，适用本条例。」
-/
def domain_58721e56d333_2 : Domain := ⟨"内蒙古自治区", "包头市", "保护、开发、利用、节约和管理水资源", false⟩
def check_58721e56d333_2 := route domain_58721e56d333_2
theorem rule_58721e56d333_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_58721e56d333_2 p c fact other = .included ↔ territory domain_58721e56d333_2 p c ∧
    fact domain_58721e56d333_2.subject = .yes ∧ (domain_58721e56d333_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_58721e56d333_2 p c fact other
example : check_58721e56d333_2 "内蒙古自治区" "包头市" (fun _ => .yes) .no = .included := by decide
example : check_58721e56d333_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_58721e56d333_2 "内蒙古自治区" "包头市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《包头市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192c9ada11888
原文
第二条　本市行政区域内河道（包括堤防、行洪区、湖泊、蓄滞洪区、人工水道）的整治、保护及其监督管理，适用本条例。
地域和事项 · 「本市行政区域内河道（包括堤防、行洪区、湖泊、蓄滞洪区、人工水道）的整治、保护及其监督管理，适用本条例。」
-/
def domain_882f73f9d970_2 : Domain := ⟨"内蒙古自治区", "包头市", "河道（包括堤防、行洪区、湖泊、蓄滞洪区、人工水道）的整治、保护及其监督管理", false⟩
def check_882f73f9d970_2 := route domain_882f73f9d970_2
theorem rule_882f73f9d970_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_882f73f9d970_2 p c fact other = .included ↔ territory domain_882f73f9d970_2 p c ∧
    fact domain_882f73f9d970_2.subject = .yes ∧ (domain_882f73f9d970_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_882f73f9d970_2 p c fact other
example : check_882f73f9d970_2 "内蒙古自治区" "包头市" (fun _ => .yes) .no = .included := by decide
example : check_882f73f9d970_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_882f73f9d970_2 "内蒙古自治区" "包头市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《包头市治理货物运输超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd73aa080350
原文
第十一条　货物装载源头单位应当遵守下列规定：
（一）落实安全生产主体责任，明确有关从业人员职责，建立并落实责任追究制度；
（二）按照规定配置符合国家标准的货运计量称重和监控设备，并与治理货物运输车辆超限超载信息平台联网；
（三）对货物装载、计重、开票等有关从业人员进行培训；
（四）对货物运输车辆及驾驶人员的车辆行驶证、道路运输证和道路运输从业资格证进行登记；
（五）建立健全治理超限超载登记、统计和档案管理制度，并按照有关规定向交通运输主管部门报送相关信息；
（六）接受执法人员的监督检查，为巡查和进驻人员提供必要的便利条件，如实提供有关情况和资料。
分项义务 · 「货物装载源头单位应当遵守下列规定：」
-/
def check_9192bddd54e8_11 := review .obligation 6
theorem rule_9192bddd54e8_11 (xs : List Item) :
    check_9192bddd54e8_11 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_9192bddd54e8_11 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_9192bddd54e8_11 (List.replicate 6 .yes) = .clear := by decide
example : check_9192bddd54e8_11 (List.replicate 6 .unknown) = .pending := by decide
example : check_9192bddd54e8_11 (List.replicate 5 .no) = .wrongCount := by decide

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文
第十七条　燃气经营企业不得有下列行为：
（一）拒绝向市政燃气管网覆盖范围内符合用气条件的单位或者个人供气；
（二）倒卖、抵押、出租、出借、转让、涂改燃气经营许可证；
（三）未履行必要告知义务擅自停止供气、调整供气量，或者未经审批擅自停业或者歇业；
（四）向未取得燃气经营许可证的单位或者个人提供用于经营的燃气；
（五）在不具备安全条件的场所储存燃气；
（六）要求燃气用户购买其指定的产品或者接受其提供的服务；
（七）擅自为非自有气瓶充装燃气；
（八）销售未经许可的充装单位充装的瓶装燃气或者销售充装单位擅自为非自有气瓶充装的瓶装燃气；
（九）冒用其他企业名称或者标识从事燃气经营、服务活动；
（十）为过期未检验的燃气气瓶、不合格气瓶和报废气瓶充装燃气；
（十一）未按照国家标准和规定充装燃气、抽取残液；
（十二）出站瓶装燃气没有警示标签、充装标签或者标签不清晰、不规范；
（十三）在民用液化石油气中掺入二甲醚或者擅自加入其他危险化学品；
（十四）从燃气槽车直接向燃气气瓶充装燃气、向其他燃气槽车倒气或者使用气瓶相互倒灌燃气；
（十五）向地下室、半地下室、高层民用建筑供应瓶装燃气，或者使用电梯运输瓶装燃气；
（十六）法律、法规规定的其他禁止性行为。
分项禁止 · 「燃气经营企业不得有下列行为：」
-/
def check_7ab5320e6888_17 := review .prohibition 16
theorem rule_7ab5320e6888_17 (xs : List Item) :
    check_7ab5320e6888_17 xs = .prohibited ↔ xs.length = 16 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 16 xs
example : check_7ab5320e6888_17 (.yes :: List.replicate 15 .unknown) = .prohibited := by decide
example : check_7ab5320e6888_17 (List.replicate 16 .no) = .clear := by decide
example : check_7ab5320e6888_17 (List.replicate 16 .unknown) = .pending := by decide
example : check_7ab5320e6888_17 (List.replicate 15 .yes) = .wrongCount := by decide

/- 《包头市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543dae81d4fad
原文
第三条　市人民政府物业行政主管部门履行下列职责：
（一）制定全市物业管理相关政策并负责组织实施；
（二）制定全市物业管理活动的总体规划，推动智能化管理工作；
（三）制定物业管理相关制度，建立物业管理综合协调机制；
（四）对全市各地区物业管理工作进行监督检查和考核；
（五）制定和发布物业服务项目、内容和等级；
（六）建立和管理全市物业服务人信用评价信息公示系统及信用档案，评定物业服务人信用等级，对物业服务人信用评价内容进行随机抽查，公布评价结果；
（七）指导、监督本市行政区域内房屋专项维修资金的筹集、管理和使用；
（八）制定城镇老旧小区改造规划及年度计划，指导督促各地区城镇老旧小区更新改造工作，对配套设施不全、不具备物业服务条件的物业区域进行综合治理，逐步实现住宅区域物业管理全覆盖。
分项义务 · 「市人民政府物业行政主管部门履行下列职责：」
-/
def check_e2279b50fbf3_3 := review .obligation 8
theorem rule_e2279b50fbf3_3 (xs : List Item) :
    check_e2279b50fbf3_3 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_e2279b50fbf3_3 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_e2279b50fbf3_3 (List.replicate 8 .yes) = .clear := by decide
example : check_e2279b50fbf3_3 (List.replicate 8 .unknown) = .pending := by decide
example : check_e2279b50fbf3_3 (List.replicate 7 .no) = .wrongCount := by decide

/- 《包头市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543dae81d4fad
原文
第四条　旗县区人民政府履行下列职责：
（一）对物业管理工作进行监督检查和考核；
（二）组织物业行政主管部门、苏木乡镇人民政府、街道办事处开展物业管理工作；
（三）建立物业管理资金投入保障机制，加强老旧小区改造，对配套设施不全、不具备物业服务条件的物业区域进行综合治理。
包头稀土高新技术产业开发区管委会根据市人民政府规定，负责本区域内物业管理活动的监督管理工作。
分项义务 · 「旗县区人民政府履行下列职责：」
-/
def check_e2279b50fbf3_4 := review .obligation 3
theorem rule_e2279b50fbf3_4 (xs : List Item) :
    check_e2279b50fbf3_4 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_e2279b50fbf3_4 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_e2279b50fbf3_4 (List.replicate 3 .yes) = .clear := by decide
example : check_e2279b50fbf3_4 (List.replicate 3 .unknown) = .pending := by decide
example : check_e2279b50fbf3_4 (List.replicate 2 .no) = .wrongCount := by decide

/- 《包头市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543dae81d4fad
原文
第五条　旗县区人民政府物业行政主管部门履行下列职责：
（一）贯彻执行物业管理相关政策、制度；
（二）指导苏木乡镇人民政府、街道办事处物业管理工作；
（三）划定和调整物业管理区域范围；
（四）对物业管理活动进行监督检查，查处违法行为；
（五）监督检查物业收费公示情况；
（六）制定并组织实施辖区城镇老旧小区改造计划；
（七）对房屋专项维修资金进行管理；
（八）对物业从业人员开展法律法规知识和职业培训；
（九）处理物业服务纠纷；
（十）对物业服务人信用评价内容进行审核。
分项义务 · 「旗县区人民政府物业行政主管部门履行下列职责：」
-/
def check_e2279b50fbf3_5 := review .obligation 10
theorem rule_e2279b50fbf3_5 (xs : List Item) :
    check_e2279b50fbf3_5 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_e2279b50fbf3_5 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_e2279b50fbf3_5 (List.replicate 10 .yes) = .clear := by decide
example : check_e2279b50fbf3_5 (List.replicate 10 .unknown) = .pending := by decide
example : check_e2279b50fbf3_5 (List.replicate 9 .no) = .wrongCount := by decide

/- 《包头市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543dae81d4fad
原文
第六条　市和旗县区人民政府相关部门履行下列职责：
（一）旗县区人民政府发展和改革部门会同物业行政主管部门制定和调整保障性住房物业服务收费政府指导价和普通住宅及同一区域内非住宅等物业服务收费参考价格；
（二）市和旗县区人民政府公安机关对治安防范、犬只饲养等进行监督检查和管理；公安派出所对住宅小区消防设施、消防通道进行监督管理和安全检查，宣传和培训消防安全知识；
（三）市人民政府财政部门落实物业管理工作中需要由市本级安排的相关专项资金，监督房屋专项维修资金筹集、管理和使用，对各类物业管理活动中安排的专项资金进行绩效评价；
（四）市和旗县区人民政府自然资源部门审查住宅小区物业服务用房规划设计；
（五）市和旗县区人民政府市场监督管理部门对物业服务收费明码标价、无照经营以及电梯安全管理情况实施监督管理；
（六）市和旗县区人民政府体育部门有计划配置住宅小区体育设施，并对使用情况进行监督管理；
（七）市人民政府城市管理综合执法部门查处住宅小区内未按照建设工程规划许可证进行建设的行为；旗县区人民政府城市管理综合执法部门查处住宅小区内未取得建设工程规划许可证进行建设、擅自砍伐树木、侵占毁坏绿地以及违法饲养家畜（犬只除外）家禽的行为。
市和旗县区人民政府民政、生态环境、卫生健康、应急管理、人防、水务等部门按照各自职责，做好相关的物业监督管理工作；供水、供电、供热、供气、通信、有线电视等单位应当按照各自职责，做好相关物业服务工作。
分项义务 · 「市和旗县区人民政府相关部门履行下列职责：」
-/
def check_e2279b50fbf3_6 := review .obligation 7
theorem rule_e2279b50fbf3_6 (xs : List Item) :
    check_e2279b50fbf3_6 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_e2279b50fbf3_6 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_e2279b50fbf3_6 (List.replicate 7 .yes) = .clear := by decide
example : check_e2279b50fbf3_6 (List.replicate 7 .unknown) = .pending := by decide
example : check_e2279b50fbf3_6 (List.replicate 6 .no) = .wrongCount := by decide

/- 《包头市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543dae81d4fad
原文
第七条　苏木乡镇人民政府、街道办事处履行下列职责：
（一）协助旗县区人民政府物业行政主管部门科学划定和调整物业管理区域；
（二）对已成立业主委员会的物业管理区域和项目进行指导和管理，保障和监督业主委员会的正常运转，发挥业主自治作用；
（三）对本区域物业管理工作进行监督和检查，依法查处违法行为；
（四）协调公安等部门加强对社区物业治安防范工作的监督和检查；
（五）组织召开物业管理联席会议；
（六）组织、指导、协调本辖区内物业管理区域成立业主大会、选举产生业主委员会以及必要时依法组建物业管理委员会等工作；
（七）督促业主大会、业主委员会或者物业管理委员会依法履行职责；
（八）配合做好物业服务人信用等级评价工作；
（九）协调社区建设与物业服务的关系，处理物业服务纠纷。
分项义务 · 「苏木乡镇人民政府、街道办事处履行下列职责：」
-/
def check_e2279b50fbf3_7 := review .obligation 9
theorem rule_e2279b50fbf3_7 (xs : List Item) :
    check_e2279b50fbf3_7 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_e2279b50fbf3_7 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_e2279b50fbf3_7 (List.replicate 9 .yes) = .clear := by decide
example : check_e2279b50fbf3_7 (List.replicate 9 .unknown) = .pending := by decide
example : check_e2279b50fbf3_7 (List.replicate 8 .no) = .wrongCount := by decide

/- 《包头市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600ac182a0e61
原文
第三条　本条例适用于本市行政区域内的国家机关、社会团体、企事业单位及其他组织和公民。
地域和事项 · 「本条例适用于本市行政区域内的国家机关、社会团体、企事业单位及其他组织和公民。」
-/
def domain_db1eac3e8e24_3 : Domain := ⟨"内蒙古自治区", "包头市", "的国家机关、社会团体、企事业单位及其他组织和公民", false⟩
def check_db1eac3e8e24_3 := route domain_db1eac3e8e24_3
theorem rule_db1eac3e8e24_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_db1eac3e8e24_3 p c fact other = .included ↔ territory domain_db1eac3e8e24_3 p c ∧
    fact domain_db1eac3e8e24_3.subject = .yes ∧ (domain_db1eac3e8e24_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_db1eac3e8e24_3 p c fact other
example : check_db1eac3e8e24_3 "内蒙古自治区" "包头市" (fun _ => .yes) .no = .included := by decide
example : check_db1eac3e8e24_3 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_db1eac3e8e24_3 "内蒙古自治区" "包头市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《包头市赛汗塔拉城中草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6d5333c5165c
原文
第二十四条　在控制保护区内从事经营活动，应当遵守下列规定：
（一）符合《赛汗塔拉城中草原保护规划》要求；
（二）及时清运各种经营活动所产生的垃圾，做好经营场所内的清扫和保洁工作，实施垃圾分类处理；
（三）不得对城中草原造成污染或者损害动植物；
（四）不得改变或者扩大入园时的经营性质和范围；
（五）其他管理规定。
分项义务 · 「在控制保护区内从事经营活动，应当遵守下列规定：」
-/
def check_36e36358ffd1_24 := review .obligation 5
theorem rule_36e36358ffd1_24 (xs : List Item) :
    check_36e36358ffd1_24 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_36e36358ffd1_24 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_36e36358ffd1_24 (List.replicate 5 .yes) = .clear := by decide
example : check_36e36358ffd1_24 (List.replicate 5 .unknown) = .pending := by decide
example : check_36e36358ffd1_24 (List.replicate 4 .no) = .wrongCount := by decide

/- 《包头市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056da80ac34e4
原文
第十三条　在饮用水水源二级保护区内，除饮用水水源准保护区内禁止的行为外，还禁止下列行为：
（一）设置排污口；
（二）新建、改建、扩建排放污染物的建设项目；
（三）影响水源补给的活动以及与饮用水供水无关的勘查、开采活动；
（四）新建、扩建油库、加油站；
（五）建立火葬场、墓地；
（六）利用未经净化处理达标的污水灌溉农田；
（七）掩埋、弃置动物尸体；
（八）法律、法规规定的其他可能污染饮用水水源的行为。
已建成的排放污染物的建设项目，由市、旗县区人民政府责令拆除或者关闭。
分项禁止 · 「在饮用水水源二级保护区内，除饮用水水源准保护区内禁止的行为外，还禁止下列行为：」
-/
def check_bf934df222ff_13 := review .prohibition 8
theorem rule_bf934df222ff_13 (xs : List Item) :
    check_bf934df222ff_13 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_bf934df222ff_13 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_bf934df222ff_13 (List.replicate 8 .no) = .clear := by decide
example : check_bf934df222ff_13 (List.replicate 8 .unknown) = .pending := by decide
example : check_bf934df222ff_13 (List.replicate 7 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
