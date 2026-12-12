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

/- 《拉萨市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79975c1054a
原文
第二条　本市行政区域内的优化营商环境工作，适用本条例。
地域和事项 · 「本市行政区域内的优化营商环境工作，适用本条例。」
-/
def domain_d487ee24f5d7_2 : Domain := ⟨"西藏自治区", "拉萨市", "的优化营商环境工作", false⟩
def check_d487ee24f5d7_2 := route domain_d487ee24f5d7_2
theorem rule_d487ee24f5d7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d487ee24f5d7_2 p c fact other = .included ↔ territory domain_d487ee24f5d7_2 p c ∧
    fact domain_d487ee24f5d7_2.subject = .yes ∧ (domain_d487ee24f5d7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d487ee24f5d7_2 p c fact other
example : check_d487ee24f5d7_2 "西藏自治区" "拉萨市" (fun _ => .yes) .no = .included := by decide
example : check_d487ee24f5d7_2 "西藏自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d487ee24f5d7_2 "西藏自治区" "拉萨市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文
第二条　本市行政区域内全域旅游的规划建设、产业促进、服务保障、监督管理等活动，适用本条例。
本条例所称全域旅游，是指将本市行政区域作为完整旅游目的地，以旅游业为主导产业，通过对区域内旅游资源的有机整合，统一规划布局、优化公共服务、推进产业融合、实施系统营销，实现旅游发展全域化、旅游供给品质化、旅游产业商业化、旅游治理规范化、旅游效益最大化，更好满足旅游消费需求、促进经济社会协调发展的旅游发展模式。
地域和事项 · 「本市行政区域内全域旅游的规划建设、产业促进、服务保障、监督管理等活动，适用本条例。」
-/
def domain_f15b0f499e32_2 : Domain := ⟨"西藏自治区", "拉萨市", "全域旅游的规划建设、产业促进、服务保障、监督管理等活动", false⟩
def check_f15b0f499e32_2 := route domain_f15b0f499e32_2
theorem rule_f15b0f499e32_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f15b0f499e32_2 p c fact other = .included ↔ territory domain_f15b0f499e32_2 p c ∧
    fact domain_f15b0f499e32_2.subject = .yes ∧ (domain_f15b0f499e32_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f15b0f499e32_2 p c fact other
example : check_f15b0f499e32_2 "西藏自治区" "拉萨市" (fun _ => .yes) .no = .included := by decide
example : check_f15b0f499e32_2 "西藏自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f15b0f499e32_2 "西藏自治区" "拉萨市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文
第五十二条　旅游者应当履行下列义务：
（一）遵守社会秩序和社会公德，文明旅游；
（二）尊重当地风俗习惯、文化传统和宗教信仰；
（三）自觉保护旅游资源、历史文化遗产和生态环境；
（四）遵守旅游公共秩序，爱护旅游设施；
（五）对因重大突发事件暂时限制旅游活动的措施以及有关部门、机构或者旅游经营者采取的安全防范和应急处置措施，应当予以配合；
（六）法律、法规规定的其他义务。
分项义务 · 「旅游者应当履行下列义务：」
-/
def check_f15b0f499e32_52 := review .obligation 6
theorem rule_f15b0f499e32_52 (xs : List Item) :
    check_f15b0f499e32_52 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f15b0f499e32_52 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f15b0f499e32_52 (List.replicate 6 .yes) = .clear := by decide
example : check_f15b0f499e32_52 (List.replicate 6 .unknown) = .pending := by decide
example : check_f15b0f499e32_52 (List.replicate 5 .no) = .wrongCount := by decide

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文
第七条　有下列情形之一的，由市人民代表大会制定地方性法规：
（一）法律规定应当由市人民代表大会制定地方性法规；
（二）规范市人民代表大会自身活动；
（三）规定本市特别重大事项。
市人民代表大会常务委员会制定和修改除应当由市人民代表大会制定的地方性法规以外的其他地方性法规；在市人民代表大会闭会期间，对市人民代表大会制定的地方性法规进行部分补充和修改，但不得同该地方性法规的基本原则相抵触。
列举情形之一 · 「有下列情形之一的，由市人民代表大会制定地方性法规：」
-/
def check_44fe35306cd6_7 := review .alternative 3
theorem rule_44fe35306cd6_7 (xs : List Item) :
    check_44fe35306cd6_7 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_44fe35306cd6_7 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_44fe35306cd6_7 (List.replicate 3 .no) = .clear := by decide
example : check_44fe35306cd6_7 (List.replicate 3 .unknown) = .pending := by decide
example : check_44fe35306cd6_7 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《拉萨市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a967b3d1717
原文
第五条　南北山绿化主管部门负责南北山绿化和管护工作，履行下列职责：
（一）研究拟订南北山绿化年度实施计划；
（二）组织、指导、协调和考核南北山绿化工作，督导南北山绿化规划的实施；
（三）划定绿化责任区，确定建设方，签订目标责任书，分解下达绿化任务；
（四）对建设单位提供技术指导、培训和咨询等服务，对承包方的绿化工作进行检查和考核；
（五）协调实施供水、供电、灌溉、道路、通讯等绿化基础设施建设项目。
发展和改革、自然资源、生态环境、水利、交通运输、城市管理和综合执法、公安、应急管理等部门，各园区和相关公共服务企业应当依照有关法律、法规的规定，在各自的职责范围内做好南北山绿化工作。
市、县（区）人民政府应当按照职责分工负责本行政区域内南北山绿化建设和管护工作。
分项义务 · 「南北山绿化主管部门负责南北山绿化和管护工作，履行下列职责：」
-/
def check_3a6084630615_5 := review .obligation 5
theorem rule_3a6084630615_5 (xs : List Item) :
    check_3a6084630615_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_3a6084630615_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_3a6084630615_5 (List.replicate 5 .yes) = .clear := by decide
example : check_3a6084630615_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_3a6084630615_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《拉萨市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a967b3d1717
原文
第八条　南北山绿化规划区域内的土地可以依法承包给企业、社会团体和个人等进行绿化，承包方应当履行下列义务：
（一）根据南北山绿化主管部门下达的绿化任务，确定专职现场负责人，制定具体实施方案并组织实施；
（二）做好林地灌溉、林木抚育管护和防止人畜破坏工作，及时防治林业有害生物，保证林木成活率达到国家相关规定；
（三）维修养护好水、电、路等基础设施；
（四）做好防火、防汛、抗旱及防盗工作，加强安全生产工作；
（五）承包合同中约定的其他义务。
分项义务 · 「南北山绿化规划区域内的土地可以依法承包给企业、社会团体和个人等进行绿化，承包方应当履行下列义务：」
-/
def check_3a6084630615_8 := review .obligation 5
theorem rule_3a6084630615_8 (xs : List Item) :
    check_3a6084630615_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_3a6084630615_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_3a6084630615_8 (List.replicate 5 .yes) = .clear := by decide
example : check_3a6084630615_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_3a6084630615_8 (List.replicate 4 .no) = .wrongCount := by decide

/- 《拉萨市古村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810172019c85522d1a
原文
第十一条　对符合本条例第三条规定的村落，乡（镇）人民政府（街道办事处）应当征求村落所在地村（居）民委员会意见后，报县（区）自然资源行政主管部门，县（区）自然资源行政主管部门经县（区）人民政府同意，向市自然资源行政主管部门申报。市自然资源行政主管部门应当会同文化、文物行政主管部门、住房和城乡建设行政主管部门组织专家评估论证后，报市人民政府批准并公布为拉萨市古村落。
申报拉萨市古村落应当提供下列材料：
（一）古村落历史沿革、地方特色和历史文化价值的说明；
（二）传统格局和历史风貌的现状说明；
（三）文物古迹清单；
（四）非物质文化遗产项目情况说明；
（五）已采取的保护措施和拟定保护范围；
（六）其他需要提供的材料。
分项义务 · 「申报拉萨市古村落应当提供下列材料：」
-/
def check_726544264685_11 := review .obligation 6
theorem rule_726544264685_11 (xs : List Item) :
    check_726544264685_11 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_726544264685_11 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_726544264685_11 (List.replicate 6 .yes) = .clear := by decide
example : check_726544264685_11 (List.replicate 6 .unknown) = .pending := by decide
example : check_726544264685_11 (List.replicate 5 .no) = .wrongCount := by decide

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文
第五十二条　有下列情形之一的，组织编制机关方可按照规定权限和程序对城市总体规划、镇总体规划进行修改：
（一）上级人民政府制定的城乡规划发生变更，提出修改规划要求的；
（二）行政区划调整确需修改规划的；
（三）因国务院批准重大建设工程确需修改规划的；
（四）经有关部门和专家对规划实施情况进行评估，并采取论证会、听证会或者其他方式征求公众意见后，确需修改规划的；
（五）总体规划审批机关认为应当修改的其他情形。
修改城市总体规划、镇总体规划前，组织编制机关应当对原规划的实施情况进行总结，并向原审批机关报告；修改涉及城市总体规划、镇总体规划强制性内容的，应当先向原审批机关提出专题报告，经同意后，方可编制修改方案。
修改后的城市总体规划、镇总体规划，应当按照本条例第十一条、第十二条规定的审批程序报批。
列举情形之一 · 「有下列情形之一的，组织编制机关方可按照规定权限和程序对城市总体规划、镇总体规划进行修改：」
-/
def check_e7117aa80d4e_52 := review .alternative 5
theorem rule_e7117aa80d4e_52 (xs : List Item) :
    check_e7117aa80d4e_52 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_e7117aa80d4e_52 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_e7117aa80d4e_52 (List.replicate 5 .no) = .clear := by decide
example : check_e7117aa80d4e_52 (List.replicate 5 .unknown) = .pending := by decide
example : check_e7117aa80d4e_52 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文
第五十四条　有下列情形之一的，组织编制机关按照规定的权限和程序对控制性详细规划进行修改：
（一）因总体规划修改对城镇布局和功能产生重大影响的；
（二）规划实施中经组织编制机关组织论证认为确需修改并经原审批机关审查同意的；
（三）因实施涉及公共利益的国家、自治区、市重点工程项目需要修改的；
（四）法律、法规规定的其他情形。
修改后的控制性详细规划，应当按照本条例第十五条、第十六条规定的审批程序报批。控制性详细规划修改涉及城市总体规划强制性内容的，应当先修改城市总体规划。
列举情形之一 · 「有下列情形之一的，组织编制机关按照规定的权限和程序对控制性详细规划进行修改：」
-/
def check_e7117aa80d4e_54 := review .alternative 4
theorem rule_e7117aa80d4e_54 (xs : List Item) :
    check_e7117aa80d4e_54 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_e7117aa80d4e_54 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_e7117aa80d4e_54 (List.replicate 4 .no) = .clear := by decide
example : check_e7117aa80d4e_54 (List.replicate 4 .unknown) = .pending := by decide
example : check_e7117aa80d4e_54 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《拉萨市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01962411c3fa3e77
原文
第二条　本条例适用于本市行政区域内城市供水用水及相关监督管理活动。
本条例所称的城市供水，包括城市公共供水、自建设施供水和二次供水。
地域和事项 · 「本条例适用于本市行政区域内城市供水用水及相关监督管理活动。」
-/
def domain_5dca7e863091_2 : Domain := ⟨"西藏自治区", "拉萨市", "城市供水用水及相关监督管理活动", false⟩
def check_5dca7e863091_2 := route domain_5dca7e863091_2
theorem rule_5dca7e863091_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5dca7e863091_2 p c fact other = .included ↔ territory domain_5dca7e863091_2 p c ∧
    fact domain_5dca7e863091_2.subject = .yes ∧ (domain_5dca7e863091_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5dca7e863091_2 p c fact other
example : check_5dca7e863091_2 "西藏自治区" "拉萨市" (fun _ => .yes) .no = .included := by decide
example : check_5dca7e863091_2 "西藏自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5dca7e863091_2 "西藏自治区" "拉萨市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《拉萨市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d869d6986021b
原文
第二十四条　房屋建设、拆除和市政施工等建设施工场地应当遵守下列规定：
（一）制定并实施安全生产规章制度和操作规程；
（二）周边应当按照城市容貌标准设置硬质围挡；
（三）出入口通道应当进行硬化处理；
（四）出口应当配备车辆冲洗设施以及配套的排水、泥浆沉淀设施，并对所有出场的运输车辆进行冲洗，确保净车出场；
（五）建设工程施工或者拆除作业期间，应当采取拦挡、覆盖、固化、洒水、自动喷淋、分段作业、择时施工等降尘措施；
（六）工程完工后至验收前应当及时清除弃物弃料、围挡、垃圾收集设施及其他临时建筑设施，清理和平整场地，并对因施工损坏的周边公共设施、绿化及时进行修复。
分项义务 · 「房屋建设、拆除和市政施工等建设施工场地应当遵守下列规定：」
-/
def check_4cba56d63f79_24 := review .obligation 6
theorem rule_4cba56d63f79_24 (xs : List Item) :
    check_4cba56d63f79_24 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_4cba56d63f79_24 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_4cba56d63f79_24 (List.replicate 6 .yes) = .clear := by decide
example : check_4cba56d63f79_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_4cba56d63f79_24 (List.replicate 5 .no) = .wrongCount := by decide

/- 《拉萨市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201bee76d2e7e
原文
第二十三条　举行集会、游行、示威有下列情形之一的，人民警察应当予以制止：
（一）未依法申请或申请未获许可的；
（二）未按照主管机关许可的目的、方式、标语、口号、起止时间、地点、路线进行的；
（三）违反本办法第十九条、第二十条、第二十一条、第二十二条规定的；
（四）在进行中出现危害公共安全或者严重破坏社会秩序情况的。
有前款所列情形之一，不听制止的，人民警察现场负责人有权命令解散，拒不解散的，人民警察现场负责人有权依照国家有关规定决定采取必要手段强行驱散，并对拒不服从的人员强行带离现场或者立即予以拘留。
任何人不得阻碍或者抗拒人民警察依法执行职务。
居住地不在本市城区的公民在本市城区发动、组织集会、游行、示威的，公安机关有权予以拘留或者强行遣回原地。
列举情形之一 · 「举行集会、游行、示威有下列情形之一的，人民警察应当予以制止：」
-/
def check_4ea976024e74_23 := review .alternative 4
theorem rule_4ea976024e74_23 (xs : List Item) :
    check_4ea976024e74_23 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_4ea976024e74_23 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_4ea976024e74_23 (List.replicate 4 .no) = .clear := by decide
example : check_4ea976024e74_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_4ea976024e74_23 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《拉萨市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b7766fef31ad
原文
第二条　本市行政区域内建筑垃圾产生、收集、贮存、运输、利用、处置及其监督管理等活动，适用本条例。
地域和事项 · 「本市行政区域内建筑垃圾产生、收集、贮存、运输、利用、处置及其监督管理等活动，适用本条例。」
-/
def domain_d62f32ccbf35_2 : Domain := ⟨"西藏自治区", "拉萨市", "建筑垃圾产生、收集、贮存、运输、利用、处置及其监督管理等活动", false⟩
def check_d62f32ccbf35_2 := route domain_d62f32ccbf35_2
theorem rule_d62f32ccbf35_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d62f32ccbf35_2 p c fact other = .included ↔ territory domain_d62f32ccbf35_2 p c ∧
    fact domain_d62f32ccbf35_2.subject = .yes ∧ (domain_d62f32ccbf35_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d62f32ccbf35_2 p c fact other
example : check_d62f32ccbf35_2 "西藏自治区" "拉萨市" (fun _ => .yes) .no = .included := by decide
example : check_d62f32ccbf35_2 "西藏自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d62f32ccbf35_2 "西藏自治区" "拉萨市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《拉萨市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b7766fef31ad
原文
第二十三条　建筑垃圾消纳场所应当遵守下列规定：
（一）不得消纳工业垃圾、生活垃圾或者有毒有害、易燃易爆等危险废物；
（二）不得擅自关闭或者拒绝接收建筑垃圾；
（三）设置符合标准要求的围挡，配备清洁运输车辆的相关设备设施；
（四）制定现场运行管理制度，建立完整的原始记录台帐；
（五）配备管理人员；
（六）法律、法规的其他规定。
分项义务 · 「建筑垃圾消纳场所应当遵守下列规定：」
-/
def check_d62f32ccbf35_23 := review .obligation 6
theorem rule_d62f32ccbf35_23 (xs : List Item) :
    check_d62f32ccbf35_23 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_d62f32ccbf35_23 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_d62f32ccbf35_23 (List.replicate 6 .yes) = .clear := by decide
example : check_d62f32ccbf35_23 (List.replicate 6 .unknown) = .pending := by decide
example : check_d62f32ccbf35_23 (List.replicate 5 .no) = .wrongCount := by decide

/- 《拉萨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ee2d3a8527507
原文
第十一条　在维护公共环境卫生方面，应当遵守下列文明行为规范：
（一）不随地吐痰、便溺，不乱扔垃圾、乱倒污水；
（二）在非禁止吸烟场所吸烟时不得影响他人；
（三）配合执行疾病预防措施，按规定佩戴口罩；
（四）不在公共建筑物、公共设施设备和居民楼内外乱写乱画、乱贴乱挂小广告；
（五）文明如厕，保持公厕卫生，爱护公厕设施；
（六）其他维护公共环境卫生的行为规范。
分项义务 · 「在维护公共环境卫生方面，应当遵守下列文明行为规范：」
-/
def check_4f8c9b50beff_11 := review .obligation 6
theorem rule_4f8c9b50beff_11 (xs : List Item) :
    check_4f8c9b50beff_11 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_4f8c9b50beff_11 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_4f8c9b50beff_11 (List.replicate 6 .yes) = .clear := by decide
example : check_4f8c9b50beff_11 (List.replicate 6 .unknown) = .pending := by decide
example : check_4f8c9b50beff_11 (List.replicate 5 .no) = .wrongCount := by decide

/- 《拉萨市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149acc64b11a6
原文
第二条　本条例适用于本市行政区域内机动车停车场的规划、建设、使用和管理等活动。
地域和事项 · 「本条例适用于本市行政区域内机动车停车场的规划、建设、使用和管理等活动。」
-/
def domain_a19eb95e29a2_2 : Domain := ⟨"西藏自治区", "拉萨市", "机动车停车场的规划、建设、使用和管理等活动", false⟩
def check_a19eb95e29a2_2 := route domain_a19eb95e29a2_2
theorem rule_a19eb95e29a2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a19eb95e29a2_2 p c fact other = .included ↔ territory domain_a19eb95e29a2_2 p c ∧
    fact domain_a19eb95e29a2_2.subject = .yes ∧ (domain_a19eb95e29a2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a19eb95e29a2_2 p c fact other
example : check_a19eb95e29a2_2 "西藏自治区" "拉萨市" (fun _ => .yes) .no = .included := by decide
example : check_a19eb95e29a2_2 "西藏自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a19eb95e29a2_2 "西藏自治区" "拉萨市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《拉萨市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149acc64b11a6
原文
第二十条　车辆停放者在停车场内，应当遵守下列规定：
（一）按照停车场标识、标线有序停放车辆，服从停车场管理人员的指挥调度；
（二）禁止装载易燃、易爆、有毒和有害等危险物品进入停车场；
（三）按照规定缴纳停车费；
（四）维护公共环境卫生，不得随地吐痰、便溺和乱扔垃圾；
（五）法律、法规规定应当遵守的其他规定。
分项义务 · 「车辆停放者在停车场内，应当遵守下列规定：」
-/
def check_a19eb95e29a2_20 := review .obligation 5
theorem rule_a19eb95e29a2_20 (xs : List Item) :
    check_a19eb95e29a2_20 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_a19eb95e29a2_20 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_a19eb95e29a2_20 (List.replicate 5 .yes) = .clear := by decide
example : check_a19eb95e29a2_20 (List.replicate 5 .unknown) = .pending := by decide
example : check_a19eb95e29a2_20 (List.replicate 4 .no) = .wrongCount := by decide

/- 《拉萨市水资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019657baeac76cf0
原文
第二条　在本市行政区域内开发、利用、节约、保护和管理水资源，防止水害，适用本条例。
本条例所称水资源包括地表水和地下水。
地域和事项 · 「在本市行政区域内开发、利用、节约、保护和管理水资源，防止水害，适用本条例。」
-/
def domain_d3f1b09438f5_2 : Domain := ⟨"西藏自治区", "拉萨市", "开发、利用、节约、保护和管理水资源，防止水害", false⟩
def check_d3f1b09438f5_2 := route domain_d3f1b09438f5_2
theorem rule_d3f1b09438f5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d3f1b09438f5_2 p c fact other = .included ↔ territory domain_d3f1b09438f5_2 p c ∧
    fact domain_d3f1b09438f5_2.subject = .yes ∧ (domain_d3f1b09438f5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d3f1b09438f5_2 p c fact other
example : check_d3f1b09438f5_2 "西藏自治区" "拉萨市" (fun _ => .yes) .no = .included := by decide
example : check_d3f1b09438f5_2 "西藏自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d3f1b09438f5_2 "西藏自治区" "拉萨市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《拉萨市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b756bd6e3ee2
原文
第二条　本市行政区域内海绵城市的规划、建设、运行、维护及其保障监督，适用本条例。
本条例所称海绵城市，是指通过加强城市规划建设管理，充分发挥自然山体、建筑、道路和绿地、湿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式。
地域和事项 · 「本市行政区域内海绵城市的规划、建设、运行、维护及其保障监督，适用本条例。」
-/
def domain_f4b7430b8971_2 : Domain := ⟨"西藏自治区", "拉萨市", "海绵城市的规划、建设、运行、维护及其保障监督", false⟩
def check_f4b7430b8971_2 := route domain_f4b7430b8971_2
theorem rule_f4b7430b8971_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f4b7430b8971_2 p c fact other = .included ↔ territory domain_f4b7430b8971_2 p c ∧
    fact domain_f4b7430b8971_2.subject = .yes ∧ (domain_f4b7430b8971_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f4b7430b8971_2 p c fact other
example : check_f4b7430b8971_2 "西藏自治区" "拉萨市" (fun _ => .yes) .no = .included := by decide
example : check_f4b7430b8971_2 "西藏自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f4b7430b8971_2 "西藏自治区" "拉萨市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《拉萨市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b756bd6e3ee2
原文
第二十三条　海绵城市设施运行维护责任人应当履行下列职责：
（一）按照设计要求、竣工资料、运行状况等制定维护管理制度；
（二）配备相应的维护人员和设备；
（三）开展日常巡查、维护和养护，保障设施正常运行；
（四）法律、法规规定的其他职责。
分项义务 · 「海绵城市设施运行维护责任人应当履行下列职责：」
-/
def check_f4b7430b8971_23 := review .obligation 4
theorem rule_f4b7430b8971_23 (xs : List Item) :
    check_f4b7430b8971_23 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_f4b7430b8971_23 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_f4b7430b8971_23 (List.replicate 4 .yes) = .clear := by decide
example : check_f4b7430b8971_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_f4b7430b8971_23 (List.replicate 3 .no) = .wrongCount := by decide

/- 《拉萨市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bed196a812ba
原文
第二条　本市行政区域内开展的爱国卫生工作及其监督管理，适用本条例。
地域和事项 · 「本市行政区域内开展的爱国卫生工作及其监督管理，适用本条例。」
-/
def domain_89b5bd1e1f8d_2 : Domain := ⟨"西藏自治区", "拉萨市", "开展的爱国卫生工作及其监督管理", false⟩
def check_89b5bd1e1f8d_2 := route domain_89b5bd1e1f8d_2
theorem rule_89b5bd1e1f8d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_89b5bd1e1f8d_2 p c fact other = .included ↔ territory domain_89b5bd1e1f8d_2 p c ∧
    fact domain_89b5bd1e1f8d_2.subject = .yes ∧ (domain_89b5bd1e1f8d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_89b5bd1e1f8d_2 p c fact other
example : check_89b5bd1e1f8d_2 "西藏自治区" "拉萨市" (fun _ => .yes) .no = .included := by decide
example : check_89b5bd1e1f8d_2 "西藏自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_89b5bd1e1f8d_2 "西藏自治区" "拉萨市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文
第二条　本条例适用于本市行政区域内物业的管理及监督活动。
地域和事项 · 「本条例适用于本市行政区域内物业的管理及监督活动。」
-/
def domain_6ce3c5d2fad8_2 : Domain := ⟨"西藏自治区", "拉萨市", "物业的管理及监督活动", false⟩
def check_6ce3c5d2fad8_2 := route domain_6ce3c5d2fad8_2
theorem rule_6ce3c5d2fad8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6ce3c5d2fad8_2 p c fact other = .included ↔ territory domain_6ce3c5d2fad8_2 p c ∧
    fact domain_6ce3c5d2fad8_2.subject = .yes ∧ (domain_6ce3c5d2fad8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6ce3c5d2fad8_2 p c fact other
example : check_6ce3c5d2fad8_2 "西藏自治区" "拉萨市" (fun _ => .yes) .no = .included := by decide
example : check_6ce3c5d2fad8_2 "西藏自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6ce3c5d2fad8_2 "西藏自治区" "拉萨市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文
第二十一条　筹备组成员应当符合下列条件：
（一）具有完全民事行为能力，无不良信誉记录；
（二）本人及其近亲属未在为本物业服务区域提供物业服务的企业及其关联企业任职；
（三）不存在索取、非法收受建设单位、物业服务人的利益或者报酬的行为；
（四）不存在泄露业主资料或者将业主资料用于与物业管理无关活动的行为。
除前款规定条件外，筹备组成员中的业主代表还应当是物业服务区域内的业主，街道办事处、乡镇人民政府代表还应当经过县（区）住房和城乡建设主管部门组织的物业管理法律知识培训。
筹备组业主代表不符合本条第一款第一项、第二项规定的，经一半以上筹备组成员签字确认，由筹备组取消其筹备组成员资格并公告全体业主。
街道办事处、乡镇人民政府代表不符合本条第一款第一项、第二项规定条件，以及因工作变动等原因不能履行职责的，街道办事处、乡镇人民政府应当更换。
分项义务 · 「筹备组成员应当符合下列条件：」
-/
def check_6ce3c5d2fad8_21 := review .obligation 4
theorem rule_6ce3c5d2fad8_21 (xs : List Item) :
    check_6ce3c5d2fad8_21 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_6ce3c5d2fad8_21 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_6ce3c5d2fad8_21 (List.replicate 4 .yes) = .clear := by decide
example : check_6ce3c5d2fad8_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_6ce3c5d2fad8_21 (List.replicate 3 .no) = .wrongCount := by decide

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文
第二十二条　筹备组应当履行下列职责：
（一）确定召开首次业主大会会议的时间、地点、形式和内容；
（二）草拟管理规约、业主大会议事规则、业主委员会工作规则；
（三）确认业主身份、业主人数以及所拥有的专有部分面积；
（四）制定业主委员会委员候选人产生办法，确定业主委员会委员候选人名单；
（五）依法确定首次业主大会会议表决规则；
（六）制定业主委员会选举办法；
（七）完成召开首次业主大会会议的其他准备工作。
前款所列内容，筹备组应当在召开首次业主大会会议十五日前以书面形式在物业服务区域内予以公示。业主对公示内容有异议的，筹备组应当记录并做出答复。
分项义务 · 「筹备组应当履行下列职责：」
-/
def check_6ce3c5d2fad8_22 := review .obligation 7
theorem rule_6ce3c5d2fad8_22 (xs : List Item) :
    check_6ce3c5d2fad8_22 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_6ce3c5d2fad8_22 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_6ce3c5d2fad8_22 (List.replicate 7 .yes) = .clear := by decide
example : check_6ce3c5d2fad8_22 (List.replicate 7 .unknown) = .pending := by decide
example : check_6ce3c5d2fad8_22 (List.replicate 6 .no) = .wrongCount := by decide

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文
第三十三条　业主委员会履行下列职责：
（一）召集业主大会会议，报告物业管理实施情况；
（二）执行业主大会的决定和决议，维护业主共同权益；
（三）与业主大会选聘的物业服务人签订物业服务合同；
（四）监督和协助物业服务人履行物业服务合同；
（五）及时了解业主和物业使用人的意见建议；
（六）调解业主与物业服务人之间、业主之间因物业使用、维护和管理产生的纠纷；
（七）监督管理规约的实施；
（八）组织和监督物业专项维修资金的筹集和使用；
（九）配合街道办事处、乡镇人民政府、公安机关、居民委员会做好物业服务区域的社区治理、社会治安和公益宣传等工作；
（十）完成业主大会赋予的其他职责。
分项义务 · 「业主委员会履行下列职责：」
-/
def check_6ce3c5d2fad8_33 := review .obligation 10
theorem rule_6ce3c5d2fad8_33 (xs : List Item) :
    check_6ce3c5d2fad8_33 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_6ce3c5d2fad8_33 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_6ce3c5d2fad8_33 (List.replicate 10 .yes) = .clear := by decide
example : check_6ce3c5d2fad8_33 (List.replicate 10 .unknown) = .pending := by decide
example : check_6ce3c5d2fad8_33 (List.replicate 9 .no) = .wrongCount := by decide

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文
第五十八条　物业服务区域内禁止下列行为：
（一）破坏或者擅自变动房屋承重结构、主体结构、房屋外观；
（二）违章搭建建筑物、构筑物或者其他设施；
（三）堆放易燃、易爆、剧毒、放射性、腐蚀性等危险性物品，排放有毒、有害物质；
（四）高空抛物，乱停乱放，乱拉管线；
（五）超过规定标准排放噪声；
（六）占用、堵塞消防通道和出入口通道的行为；
（七）占用公共绿地以及损害公共设施设备行为；
（八）违反规定饲养动物；
（九）不遵守垃圾分类投放规定的行为；
（十）法律、法规及管理规约禁止的其他行为。
物业服务人应当采取必要的安全保障措施防止从建筑物上坠落物品和从建筑物中抛掷物品。
物业服务人依照法律、法规规定，协助相关部门进行养犬、垃圾分类等管理。
分项禁止 · 「物业服务区域内禁止下列行为：」
-/
def check_6ce3c5d2fad8_58 := review .prohibition 10
theorem rule_6ce3c5d2fad8_58 (xs : List Item) :
    check_6ce3c5d2fad8_58 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_6ce3c5d2fad8_58 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_6ce3c5d2fad8_58 (List.replicate 10 .no) = .clear := by decide
example : check_6ce3c5d2fad8_58 (List.replicate 10 .unknown) = .pending := by decide
example : check_6ce3c5d2fad8_58 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《拉萨市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1348b7c9588b
原文
第二条　本条例适用于本市行政区域内网格化服务管理以及相关活动。
地域和事项 · 「本条例适用于本市行政区域内网格化服务管理以及相关活动。」
-/
def domain_03d3aea62d63_2 : Domain := ⟨"西藏自治区", "拉萨市", "网格化服务管理以及相关活动", false⟩
def check_03d3aea62d63_2 := route domain_03d3aea62d63_2
theorem rule_03d3aea62d63_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_03d3aea62d63_2 p c fact other = .included ↔ territory domain_03d3aea62d63_2 p c ∧
    fact domain_03d3aea62d63_2.subject = .yes ∧ (domain_03d3aea62d63_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_03d3aea62d63_2 p c fact other
example : check_03d3aea62d63_2 "西藏自治区" "拉萨市" (fun _ => .yes) .no = .included := by decide
example : check_03d3aea62d63_2 "西藏自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_03d3aea62d63_2 "西藏自治区" "拉萨市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《拉萨市老城区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963206b9a7600d
原文
第二十八条　对老城区内的传统民居不得有下列行为：
（一）私自拆改、架设电线；
（二）在公共用地或房顶上搭建建（构）筑物；
（三）在外观墙壁、梁柱、门窗上涂写、刻画、张贴、悬挂物品；
（四）其他破坏传统民居的行为。
老城区内传统民居所有权人利用传统民居进行经营活动的，应当向老城区保护机构备案。
分项禁止 · 「对老城区内的传统民居不得有下列行为：」
-/
def check_f03be32c6508_28 := review .prohibition 4
theorem rule_f03be32c6508_28 (xs : List Item) :
    check_f03be32c6508_28 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_f03be32c6508_28 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_f03be32c6508_28 (List.replicate 4 .no) = .clear := by decide
example : check_f03be32c6508_28 (List.replicate 4 .unknown) = .pending := by decide
example : check_f03be32c6508_28 (List.replicate 3 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
