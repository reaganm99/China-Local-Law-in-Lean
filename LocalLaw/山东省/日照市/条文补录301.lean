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

/- 《日照市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a0186352cad5a2610
原文
第十条　市人民政府设立的热线工作机构具体负责全市热线工作，履行下列职责：
（一）拟定热线工作发展规划，制定年度工作计划；
（二）负责本市热线事项的统一受理、分类处置和督办等工作，对热线事项办理情况进行回访；
（三）监督、考核承办单位热线工作；
（四）对热线反映的社情民意进行分析研判，提供决策参考；
（五）负责热线服务平台的运行、管理及智能化建设，推进智能语音、智能客服、智能回访、智能质检等功能应用；
（六）建立和完善本市热线知识库，提升智能化水平；
（七）组织、指导本市热线工作人员的培训；
（八）承担有关国家机关交办的其他事项。
分项义务 · 「市人民政府设立的热线工作机构具体负责全市热线工作，履行下列职责：」
-/
def check_7cec47f9997d_10 := review .obligation 8
theorem rule_7cec47f9997d_10 (xs : List Item) :
    check_7cec47f9997d_10 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_7cec47f9997d_10 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_7cec47f9997d_10 (List.replicate 8 .yes) = .clear := by decide
example : check_7cec47f9997d_10 (List.replicate 8 .unknown) = .pending := by decide
example : check_7cec47f9997d_10 (List.replicate 7 .no) = .wrongCount := by decide

/- 《日照市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a0186352cad5a2610
原文
第十一条　县（区）人民政府设立的热线工作机构负责本行政区域热线工作，履行下列职责：
（一）负责市热线工作机构转办事项的办理或者转办、回访、督办；
（二）指导、监督、评价县（区）人民政府工作部门、街道办事处、乡镇人民政府和其他承担公共管理服务职能的企事业单位的热线事项办理工作；
（三）负责热线知识库涉及本行政区域相关信息的录入、更新；
（四）开展本行政区域热线数据分析，完善工作措施，提高热线事项办理质效；
（五）组织开展本行政区域热线工作人员的培训。
分项义务 · 「县（区）人民政府设立的热线工作机构负责本行政区域热线工作，履行下列职责：」
-/
def check_7cec47f9997d_11 := review .obligation 5
theorem rule_7cec47f9997d_11 (xs : List Item) :
    check_7cec47f9997d_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_7cec47f9997d_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_7cec47f9997d_11 (List.replicate 5 .yes) = .clear := by decide
example : check_7cec47f9997d_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_7cec47f9997d_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《日照市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a0186352cad5a2610
原文
第十二条　县（区）人民政府、市人民政府各部门、市人民政府派出机构以及其他承担公共管理服务职能的企事业单位是热线事项承办单位，履行下列职责：
（一）完善热线事项办理机制，规范工作流程，明确专（兼）职工作人员；
（二）按时办理、答复、反馈热线工作机构转办的事项；
（三）分析涉及本单位的热线事项，对反映相对集中的问题研究治本措施，建立长效机制；
（四）主要负责人定期上线接听服务对象来电，协调解决服务对象反映问题；
（五）负责热线知识库涉及本单位相关信息的录入、更新；
（六）做好其他热线工作事项。
分项义务 · 「县（区）人民政府、市人民政府各部门、市人民政府派出机构以及其他承担公共管理服务职能的企事业单位是热线事项承办单位，履行下列职责：」
-/
def check_7cec47f9997d_12 := review .obligation 6
theorem rule_7cec47f9997d_12 (xs : List Item) :
    check_7cec47f9997d_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_7cec47f9997d_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_7cec47f9997d_12 (List.replicate 6 .yes) = .clear := by decide
example : check_7cec47f9997d_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_7cec47f9997d_12 (List.replicate 5 .no) = .wrongCount := by decide

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文
第二条　本市行政区域内全域旅游的规划建设、产业促进、服务保障、监督管理等活动，适用本条例。
本条例所称全域旅游，是指将本市行政区域作为完整旅游目的地，以旅游业为优势产业，统一规划布局、优化公共服务、推进产业融合、加强综合管理、实施系统营销，更好满足旅游消费需求、促进经济社会协调发展的旅游发展模式。
地域和事项 · 「本市行政区域内全域旅游的规划建设、产业促进、服务保障、监督管理等活动，适用本条例。」
-/
def domain_6d8022041311_2 : Domain := ⟨"山东省", "日照市", "全域旅游的规划建设、产业促进、服务保障、监督管理等活动", false⟩
def check_6d8022041311_2 := route domain_6d8022041311_2
theorem rule_6d8022041311_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6d8022041311_2 p c fact other = .included ↔ territory domain_6d8022041311_2 p c ∧
    fact domain_6d8022041311_2.subject = .yes ∧ (domain_6d8022041311_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6d8022041311_2 p c fact other
example : check_6d8022041311_2 "山东省" "日照市" (fun _ => .yes) .no = .included := by decide
example : check_6d8022041311_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6d8022041311_2 "山东省" "日照市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《日照市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f71cc20bf1775
原文
第二条　本市行政区域内全民健身活动的开展和服务保障，全民健身设施的规划、建设、使用与管理，适用本条例。
本条例所称全民健身设施，包括公共体育设施和其他向公众开放的用于开展全民健身活动的设施。
地域和事项 · 「本市行政区域内全民健身活动的开展和服务保障，全民健身设施的规划、建设、使用与管理，适用本条例。」
-/
def domain_786d8fad970a_2 : Domain := ⟨"山东省", "日照市", "全民健身活动的开展和服务保障，全民健身设施的规划、建设、使用与管理", false⟩
def check_786d8fad970a_2 := route domain_786d8fad970a_2
theorem rule_786d8fad970a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_786d8fad970a_2 p c fact other = .included ↔ territory domain_786d8fad970a_2 p c ∧
    fact domain_786d8fad970a_2.subject = .yes ∧ (domain_786d8fad970a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_786d8fad970a_2 p c fact other
example : check_786d8fad970a_2 "山东省" "日照市" (fun _ => .yes) .no = .included := by decide
example : check_786d8fad970a_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_786d8fad970a_2 "山东省" "日照市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《日照市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f71cc20bf1775
原文
第九条　举办或者参加全民健身活动，应当遵守法律、法规，遵守社会公德、公共秩序和全民健身设施管理单位的规章制度，不得有下列行为：
（一）损毁、破坏全民健身设施；
（二）从事封建迷信、色情、暴力、赌博等活动；
（三）违反噪声污染防治、道路交通安全等法律法规规定，影响其他公民正常工作、生活和学习；
（四）法律法规禁止的其他行为。
举办或者参加全民健身活动，不遵守全民健身设施管理单位规章制度的，管理单位可以拒绝其继续或者再次使用全民健身设施。
分项禁止 · 「举办或者参加全民健身活动，应当遵守法律、法规，遵守社会公德、公共秩序和全民健身设施管理单位的规章制度，不得有下列行为：」
-/
def check_786d8fad970a_9 := review .prohibition 4
theorem rule_786d8fad970a_9 (xs : List Item) :
    check_786d8fad970a_9 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_786d8fad970a_9 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_786d8fad970a_9 (List.replicate 4 .no) = .clear := by decide
example : check_786d8fad970a_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_786d8fad970a_9 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《日照市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f71cc20bf1775
原文
第二十五条　全民健身设施管理单位应当履行下列职责：
（一）建立健全设施使用、维修、安全和卫生管理制度，明确管理和维护责任人；
（二）使用符合国家标准的设施和设备；
（三）按照国家标准配备安全防护人员和监控设备；
（四）标明设施和设备使用方法、注意事项及安全提示；
（五）按照设施使用标准定期进行检查、保养、维护；
（六）损坏的设施，应当在显要位置设置警示标志，并及时组织维修或者拆除；
（七）按照用途管理全民健身设施，防止挪作他用；
（八）在设施所在场所显要位置公示开放时间、收费标准和管理单位联系方式；
（九）其他法律、法规规定的职责。
分项义务 · 「全民健身设施管理单位应当履行下列职责：」
-/
def check_786d8fad970a_25 := review .obligation 9
theorem rule_786d8fad970a_25 (xs : List Item) :
    check_786d8fad970a_25 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_786d8fad970a_25 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_786d8fad970a_25 (List.replicate 9 .yes) = .clear := by decide
example : check_786d8fad970a_25 (List.replicate 9 .unknown) = .pending := by decide
example : check_786d8fad970a_25 (List.replicate 8 .no) = .wrongCount := by decide

/- 《日照市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718
原文
第十一条　编制公园建设与保护专项规划，应当符合下列要求：
（一）各县（区）至少规划建设一个综合公园；
（二）结合历史人文、自然资源以及市民群众多样化需求，规划建设专类公园；
（三）在交通方便、公共服务设施集中的地方以及大型居住区附近规划建设社区公园；
（四）结合城市空间拓展，在城市零星空地和城市道路红线以外规划建设以绿化为主的游园，并配备相应设施；
（五）结合城乡环境整治、城中村改造、弃置地生态修复等，规划建设公园绿地；
（六）城市道路和河道两侧、湖泊周边以及荒滩、荒坡、荒地，有条件的应当结合周边环境规划建设公园；
（七）与城市道路交通等基础设施相协调，公园周边合理设置机动车、自行车停放场地、预留公交车停靠站点，并保障公园内交通微循环与城市绿道绿廊等慢行交通系统有效衔接。
分项义务 · 「编制公园建设与保护专项规划，应当符合下列要求：」
-/
def check_d3134a3c0314_11 := review .obligation 7
theorem rule_d3134a3c0314_11 (xs : List Item) :
    check_d3134a3c0314_11 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_d3134a3c0314_11 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_d3134a3c0314_11 (List.replicate 7 .yes) = .clear := by decide
example : check_d3134a3c0314_11 (List.replicate 7 .unknown) = .pending := by decide
example : check_d3134a3c0314_11 (List.replicate 6 .no) = .wrongCount := by decide

/- 《日照市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718
原文
第二十六条　公园管理单位应当履行下列职责：
（一）依据规划和有关规范、标准对公园进行维护和管理；
（二）建立健全公园管理制度，制定公园管理细则和游园须知；
（三）保持公园设施和绿化景观良好，做好安全管理、卫生保洁、夜间照明，维护正常游览秩序；
（四）管理公园内文娱健身、配套商业服务等活动；
（五）保护公园内种植、养殖的动植物；
（六）制止、劝阻违反公园管理规定的行为；
（七）鼓励、支持并引导公众、志愿者参与公园管理服务志愿活动；
（八）建立健全公园管理档案并予以妥善保存；
（九）公园主管部门规定的其他职责。
分项义务 · 「公园管理单位应当履行下列职责：」
-/
def check_d3134a3c0314_26 := review .obligation 9
theorem rule_d3134a3c0314_26 (xs : List Item) :
    check_d3134a3c0314_26 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_d3134a3c0314_26 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_d3134a3c0314_26 (List.replicate 9 .yes) = .clear := by decide
example : check_d3134a3c0314_26 (List.replicate 9 .unknown) = .pending := by decide
example : check_d3134a3c0314_26 (List.replicate 8 .no) = .wrongCount := by decide

/- 《日照市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718
原文
第二十七条　公园管理单位进行绿化养护、设施维护和环卫保洁，应当符合下列要求：
（一）植物栽培符合园林栽培技术规程，植被长势良好，植物造型美观；
（二）建（构）筑物以及各类公园设施、标牌外观完好，符合规范，及时更换或者补设损毁、缺失的设施；
（三）古树名木、文物古迹和历史建筑保护符合有关法律、法规规定；
（四）公园内有害生物防治工作符合有关规定；
（五）清扫保洁作业符合环境卫生质量标准和城市容貌标准，保持园内环境干净整洁。
分项义务 · 「公园管理单位进行绿化养护、设施维护和环卫保洁，应当符合下列要求：」
-/
def check_d3134a3c0314_27 := review .obligation 5
theorem rule_d3134a3c0314_27 (xs : List Item) :
    check_d3134a3c0314_27 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d3134a3c0314_27 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d3134a3c0314_27 (List.replicate 5 .yes) = .clear := by decide
example : check_d3134a3c0314_27 (List.replicate 5 .unknown) = .pending := by decide
example : check_d3134a3c0314_27 (List.replicate 4 .no) = .wrongCount := by decide

/- 《日照市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d0448e0a1b
原文
第二条　本条例适用于本市行政区域内养老服务以及相关保障激励、监督管理等活动。
地域和事项 · 「本条例适用于本市行政区域内养老服务以及相关保障激励、监督管理等活动。」
-/
def domain_3d1a6aedcaf1_2 : Domain := ⟨"山东省", "日照市", "养老服务以及相关保障激励、监督管理等活动", false⟩
def check_3d1a6aedcaf1_2 := route domain_3d1a6aedcaf1_2
theorem rule_3d1a6aedcaf1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3d1a6aedcaf1_2 p c fact other = .included ↔ territory domain_3d1a6aedcaf1_2 p c ∧
    fact domain_3d1a6aedcaf1_2.subject = .yes ∧ (domain_3d1a6aedcaf1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3d1a6aedcaf1_2 p c fact other
example : check_3d1a6aedcaf1_2 "山东省" "日照市" (fun _ => .yes) .no = .included := by decide
example : check_3d1a6aedcaf1_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3d1a6aedcaf1_2 "山东省" "日照市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《日照市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d0448e0a1b
原文
第四条　市、县（区）人民政府应当加强对本行政区域内养老服务工作的组织领导，履行下列职责：
（一）将养老服务工作纳入国民经济和社会发展规划；
（二）将养老服务工作纳入年度工作计划和绩效考核，对在养老服务工作中作出突出贡献的单位和个人给予褒扬和奖励；
（三）根据职责权限，将养老服务设施建设用地纳入国土空间规划，保障养老服务设施用地；
（四）将养老服务事业发展所需经费列入同级财政预算，建立稳定、有效的经费保障机制；
（五）完善与养老服务相关的社会保障制度；
（六）制定、公布本地基本养老服务清单制度，明确服务对象、服务内容、服务标准和支出责任，根据经济社会发展水平、养老服务需求变化等情况，适时进行调整；
（七）建立养老服务工作联席会议机制，明确各相关部门的职责、任务，统筹协调养老服务工作；
（八）对符合条件的养老机构、养老服务组织给予相应的建设补助和运营补助；
（九）对养老服务场所用水、用电、用气、用热，按照当地居民生活类价格标准收费；
（十）支持国有资本、社会资本等通过多种方式参与养老事业与产业发展，采取政府和社会资本合作、公建民营等方式，推动养老服务业发展；
（十一）鼓励社会力量将闲置的医院、学校、企业厂房、商业设施、农村集体房屋及其他可利用的社会资源，依法改造后用于养老服务；
（十二）其他相关工作。
分项义务 · 「市、县（区）人民政府应当加强对本行政区域内养老服务工作的组织领导，履行下列职责：」
-/
def check_3d1a6aedcaf1_4 := review .obligation 12
theorem rule_3d1a6aedcaf1_4 (xs : List Item) :
    check_3d1a6aedcaf1_4 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_3d1a6aedcaf1_4 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_3d1a6aedcaf1_4 (List.replicate 12 .yes) = .clear := by decide
example : check_3d1a6aedcaf1_4 (List.replicate 12 .unknown) = .pending := by decide
example : check_3d1a6aedcaf1_4 (List.replicate 11 .no) = .wrongCount := by decide

/- 《日照市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d0448e0a1b
原文
第七条　乡镇人民政府、街道办事处应当履行下列职责：
（一）组织实施辖区内养老服务工作；
（二）指导村民委员会、居民委员会开展养老服务工作；
（三）协助有关部门做好养老服务监督管理工作；
（四）引导和支持企业事业单位、社会组织以及个人参与养老服务工作；
（五）市人民政府规定的其他职责。
分项义务 · 「乡镇人民政府、街道办事处应当履行下列职责：」
-/
def check_3d1a6aedcaf1_7 := review .obligation 5
theorem rule_3d1a6aedcaf1_7 (xs : List Item) :
    check_3d1a6aedcaf1_7 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_3d1a6aedcaf1_7 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_3d1a6aedcaf1_7 (List.replicate 5 .yes) = .clear := by decide
example : check_3d1a6aedcaf1_7 (List.replicate 5 .unknown) = .pending := by decide
example : check_3d1a6aedcaf1_7 (List.replicate 4 .no) = .wrongCount := by decide

/- 《日照市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240e180d5fea
原文
第二条　本条例适用于本市行政区域内大气污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内大气污染防治及其监督管理活动。」
-/
def domain_0246cfbb068a_2 : Domain := ⟨"山东省", "日照市", "大气污染防治及其监督管理活动", false⟩
def check_0246cfbb068a_2 := route domain_0246cfbb068a_2
theorem rule_0246cfbb068a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0246cfbb068a_2 p c fact other = .included ↔ territory domain_0246cfbb068a_2 p c ∧
    fact domain_0246cfbb068a_2.subject = .yes ∧ (domain_0246cfbb068a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0246cfbb068a_2 p c fact other
example : check_0246cfbb068a_2 "山东省" "日照市" (fun _ => .yes) .no = .included := by decide
example : check_0246cfbb068a_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0246cfbb068a_2 "山东省" "日照市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《日照市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686000e86b12fc
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_bae0ef3174bd_2 : Domain := ⟨"山东省", "日照市", "的文明行为促进工作", false⟩
def check_bae0ef3174bd_2 := route domain_bae0ef3174bd_2
theorem rule_bae0ef3174bd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bae0ef3174bd_2 p c fact other = .included ↔ territory domain_bae0ef3174bd_2 p c ∧
    fact domain_bae0ef3174bd_2.subject = .yes ∧ (domain_bae0ef3174bd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bae0ef3174bd_2 p c fact other
example : check_bae0ef3174bd_2 "山东省" "日照市" (fun _ => .yes) .no = .included := by decide
example : check_bae0ef3174bd_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bae0ef3174bd_2 "山东省" "日照市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《日照市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017587b03a2d530c
原文
第二条　本市行政区域内文物保护及其有关活动，适用本条例。
地域和事项 · 「本市行政区域内文物保护及其有关活动，适用本条例。」
-/
def domain_02008b6a3c1d_2 : Domain := ⟨"山东省", "日照市", "文物保护及其有关活动", false⟩
def check_02008b6a3c1d_2 := route domain_02008b6a3c1d_2
theorem rule_02008b6a3c1d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_02008b6a3c1d_2 p c fact other = .included ↔ territory domain_02008b6a3c1d_2 p c ∧
    fact domain_02008b6a3c1d_2.subject = .yes ∧ (domain_02008b6a3c1d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_02008b6a3c1d_2 p c fact other
example : check_02008b6a3c1d_2 "山东省" "日照市" (fun _ => .yes) .no = .included := by decide
example : check_02008b6a3c1d_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_02008b6a3c1d_2 "山东省" "日照市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
原文
第三十七条　机动车驾驶人在公共停车场、专用停车场停放车辆，应当遵守下列规定：
（一）遵守停车场的管理制度，听从停车场管理人员的引导，有序停放车辆，不得占用公共通道；
（二）不得损坏停车场设备；
（三）非残疾人机动车不得占用无障碍停车泊位；
（四）停车场收取停车服务费的，按照规定支付停车费用；
（五）不得占用非机动车停放点；
（六）不得占用物流配送车辆等临时停车泊位；
（七）车辆不得装载易燃、易爆、剧毒、放射性或者其他危险物品；
（八）法律、法规规定的其他事项。
分项义务 · 「机动车驾驶人在公共停车场、专用停车场停放车辆，应当遵守下列规定：」
-/
def check_59751a7ced43_37 := review .obligation 8
theorem rule_59751a7ced43_37 (xs : List Item) :
    check_59751a7ced43_37 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_59751a7ced43_37 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_59751a7ced43_37 (List.replicate 8 .yes) = .clear := by decide
example : check_59751a7ced43_37 (List.replicate 8 .unknown) = .pending := by decide
example : check_59751a7ced43_37 (List.replicate 7 .no) = .wrongCount := by decide

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
原文
第三十八条　机动车驾驶人在道路停车泊位停车时应当遵守下列规定：
（一）在限定时段停放车辆；
（二）按照标示方向或者顺向停放车辆，不得压线、跨线；
（三）按照标准支付停车费；
（四）不得占用物流配送、出租车乘降、校车停放等临时停车泊位；
（五）因自然灾害、恶劣气象条件或者重大交通事故等严重影响交通安全而采取交通管制措施时，机动车应当按照要求立即驶离；
（六）法律、法规规定的其他事项。
分项义务 · 「机动车驾驶人在道路停车泊位停车时应当遵守下列规定：」
-/
def check_59751a7ced43_38 := review .obligation 6
theorem rule_59751a7ced43_38 (xs : List Item) :
    check_59751a7ced43_38 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_59751a7ced43_38 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_59751a7ced43_38 (List.replicate 6 .yes) = .clear := by decide
example : check_59751a7ced43_38 (List.replicate 6 .unknown) = .pending := by decide
example : check_59751a7ced43_38 (List.replicate 5 .no) = .wrongCount := by decide

/- 《日照市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
原文
第二十一条　有下列情形之一，对海上交通安全有较大影响的，海事管理机构应当根据具体情况采取停航、限速或者划定交通管制区等相应交通管制措施并向社会公告：
（一）天气、海况恶劣；
（二）发生影响航行的海上险情或者海上交通事故；
（三）进行军事训练、演习或者其他相关活动；
（四）开展大型水上水下活动；
（五）特定海域通航密度接近饱和；
（六）其他对海上交通安全有较大影响的情形。
前款第一、五项采取交通管制措施的相关标准由海事管理机构制定并发布。
列举情形之一 · 「有下列情形之一，对海上交通安全有较大影响的，海事管理机构应当根据具体情况采取停航、限速或者划定交通管制区等相应交通管制措施并向社会公告：」
-/
def check_7d936bc43c44_21 := review .alternative 6
theorem rule_7d936bc43c44_21 (xs : List Item) :
    check_7d936bc43c44_21 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_7d936bc43c44_21 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_7d936bc43c44_21 (List.replicate 6 .no) = .clear := by decide
example : check_7d936bc43c44_21 (List.replicate 6 .unknown) = .pending := by decide
example : check_7d936bc43c44_21 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《日照市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
原文
第三十三条　休闲船舶停泊点、靠泊设施经营者或者管理人应当履行下列职责：
（一）根据恶劣天气预警信息或者禁限航规定，限制船舶离泊；
（二）指派专人在现场维护乘船人员上下船舶秩序，禁止超载；
（三）核对并记录乘船人员身份信息；
（四）督促乘船人员正确穿戴救生衣；
（五）定期开展安全隐患排查治理；
（六）法律、法规规定的其他职责。
分项义务 · 「休闲船舶停泊点、靠泊设施经营者或者管理人应当履行下列职责：」
-/
def check_7d936bc43c44_33 := review .obligation 6
theorem rule_7d936bc43c44_33 (xs : List Item) :
    check_7d936bc43c44_33 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_7d936bc43c44_33 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_7d936bc43c44_33 (List.replicate 6 .yes) = .clear := by decide
example : check_7d936bc43c44_33 (List.replicate 6 .unknown) = .pending := by decide
example : check_7d936bc43c44_33 (List.replicate 5 .no) = .wrongCount := by decide

/- 《日照市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
原文
第三十四条　休闲船舶航行、停泊应当遵守下列规定：
（一）在符合安全条件的靠泊设施或者停泊点停靠和上下人员；
（二）在划定的区域内活动；
（三）出航期间，船舶应当保持自动识别装置处于正常工作状态，与岸基人员通信联络畅通；
（四）核对乘船人员信息，对乘船人员进行安全教育，确保正确穿戴救生衣；
（五）船舶进出港，应及时按照相关规定向海事、海洋发展、公安等部门和机构报告或者报备进出港信息；
（六）法律、法规规定的其他航行、停泊的安全要求。
分项义务 · 「休闲船舶航行、停泊应当遵守下列规定：」
-/
def check_7d936bc43c44_34 := review .obligation 6
theorem rule_7d936bc43c44_34 (xs : List Item) :
    check_7d936bc43c44_34 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_7d936bc43c44_34 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_7d936bc43c44_34 (List.replicate 6 .yes) = .clear := by decide
example : check_7d936bc43c44_34 (List.replicate 6 .unknown) = .pending := by decide
example : check_7d936bc43c44_34 (List.replicate 5 .no) = .wrongCount := by decide

/- 《日照市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
原文
第三十六条　乘坐休闲船舶的人员应当遵守下列规定：
（一）接受安全教育，听从船舶驾驶人员、安全救生人员等的指挥；
（二）按照要求穿戴救生衣，有序上下船舶；
（三）在乘船人员超过船舶核载人数的情况下不得强行登船；
（四）不得携带危险物品登船；
（五）其他船舶安全管理规定。
分项义务 · 「乘坐休闲船舶的人员应当遵守下列规定：」
-/
def check_7d936bc43c44_36 := review .obligation 5
theorem rule_7d936bc43c44_36 (xs : List Item) :
    check_7d936bc43c44_36 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_7d936bc43c44_36 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_7d936bc43c44_36 (List.replicate 5 .yes) = .clear := by decide
example : check_7d936bc43c44_36 (List.replicate 5 .unknown) = .pending := by decide
example : check_7d936bc43c44_36 (List.replicate 4 .no) = .wrongCount := by decide

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文
第二条　本市行政区域内海岸带的保护、利用与管理，适用本条例。
地域和事项 · 「本市行政区域内海岸带的保护、利用与管理，适用本条例。」
-/
def domain_12cac828da32_2 : Domain := ⟨"山东省", "日照市", "海岸带的保护、利用与管理", false⟩
def check_12cac828da32_2 := route domain_12cac828da32_2
theorem rule_12cac828da32_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_12cac828da32_2 p c fact other = .included ↔ territory domain_12cac828da32_2 p c ∧
    fact domain_12cac828da32_2.subject = .yes ∧ (domain_12cac828da32_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_12cac828da32_2 p c fact other
example : check_12cac828da32_2 "山东省" "日照市" (fun _ => .yes) .no = .included := by decide
example : check_12cac828da32_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_12cac828da32_2 "山东省" "日照市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《日照市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d298d11f62
原文
第二十一条　海洋牧场平台运营中，应当遵守下列规定：
（一）配备符合标准的船舶自动识别终端，正确显示号灯、号型，并保持正常运行；
（二）保持进出通道畅通，配备与其规模相适应的救生、消防、通信、定位、视频监控以及防漏电、防雷击等安全设施，且保持完好状态；
（三）建立日常维护保养、安全生产培训等制度，制定岗位安全操作规程，完善安全营运档案，定期排查安全隐患；
（四）在显著位置悬挂或者张贴安全须知、警示标牌，设置并适时开启夜间和大风、大雾、大浪等恶劣气象条件警示信号；
（五）配备垃圾分类回收设备设施，及时清理打捞平台周边垃圾；
（六）法律、法规规定的其他要求。
分项义务 · 「海洋牧场平台运营中，应当遵守下列规定：」
-/
def check_8be92b1744b7_21 := review .obligation 6
theorem rule_8be92b1744b7_21 (xs : List Item) :
    check_8be92b1744b7_21 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_8be92b1744b7_21 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_8be92b1744b7_21 (List.replicate 6 .yes) = .clear := by decide
example : check_8be92b1744b7_21 (List.replicate 6 .unknown) = .pending := by decide
example : check_8be92b1744b7_21 (List.replicate 5 .no) = .wrongCount := by decide

/- 《日照市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d298d11f62
原文
第二十二条　利用海洋牧场平台从事休闲经营活动，除遵守本条例第二十一条规定以外，还应当遵守下列规定：
（一）配备熟练掌握救生、消防、通信、避碰等专业技能的人员，且符合最低安全配员要求；
（二）保持人员值守瞭望；
（三）建立临时登乘人员登离台账；
（四）实际承载人数不得超过船舶检验机构核定人数；
（五）法律、法规规定的其他要求。
分项义务 · 「利用海洋牧场平台从事休闲经营活动，除遵守本条例第二十一条规定以外，还应当遵守下列规定：」
-/
def check_8be92b1744b7_22 := review .obligation 5
theorem rule_8be92b1744b7_22 (xs : List Item) :
    check_8be92b1744b7_22 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_8be92b1744b7_22 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_8be92b1744b7_22 (List.replicate 5 .yes) = .clear := by decide
example : check_8be92b1744b7_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_8be92b1744b7_22 (List.replicate 4 .no) = .wrongCount := by decide

/- 《日照市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d298d11f62
原文
第二十四条　海洋牧场平台临时登乘人员应当遵守下列规定：
（一）遵守安全管理制度和安全操作规程，服从平台管理人员管理，接受必要的安全检查；
（二）穿着符合标准的救生衣；
（三）不得携带易燃、易爆等危险物品；
（四）不得从事危及他人和自身安全的危险活动；
（五）不得向海洋中丢弃垃圾或者倾倒污水；
（六）其他保护海洋环境、保障安全的规定。
分项义务 · 「海洋牧场平台临时登乘人员应当遵守下列规定：」
-/
def check_8be92b1744b7_24 := review .obligation 6
theorem rule_8be92b1744b7_24 (xs : List Item) :
    check_8be92b1744b7_24 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_8be92b1744b7_24 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_8be92b1744b7_24 (List.replicate 6 .yes) = .clear := by decide
example : check_8be92b1744b7_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_8be92b1744b7_24 (List.replicate 5 .no) = .wrongCount := by decide

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文
第二条　本市行政区域内物业的管理、使用、维护、服务以及监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内物业的管理、使用、维护、服务以及监督管理活动，适用本条例。」
-/
def domain_72c390d7a7aa_2 : Domain := ⟨"山东省", "日照市", "物业的管理、使用、维护、服务以及监督管理活动", false⟩
def check_72c390d7a7aa_2 := route domain_72c390d7a7aa_2
theorem rule_72c390d7a7aa_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_72c390d7a7aa_2 p c fact other = .included ↔ territory domain_72c390d7a7aa_2 p c ∧
    fact domain_72c390d7a7aa_2.subject = .yes ∧ (domain_72c390d7a7aa_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_72c390d7a7aa_2 p c fact other
example : check_72c390d7a7aa_2 "山东省" "日照市" (fun _ => .yes) .no = .included := by decide
example : check_72c390d7a7aa_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_72c390d7a7aa_2 "山东省" "日照市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文
第十三条　建设单位应当与选聘的物业服务人订立前期物业服务合同，前期物业服务合同中应当载明下列内容：
（一）物业承接查验费用承担；
（二）物业服务内容、服务标准、收费标准和委托代收费事项；
（三）分项服务的标准（含人员配置）和费用分项测算；
（四）分项费用和主要成本变动联动调整的约定；
（五）是否委托物业服务第三方评估机构，拟采取的评估标准以及方法；
（六）物业服务用房（含业主委员会办公用房）面积和位置；
（七）共用部位、共用设施设备清单；
（八）业主共有资金专用账户的设立、查询方式，以及利用共用部位、共用设施设备开展经营活动所得收益的核算以及分配办法；
（九）合同解除的条件和违约责任；
（十）与前期物业服务有关的其他事项。
普通住宅前期物业服务合同约定的物业费收费标准应当在政府指导价规定的浮动幅度内，并与物业服务规范规定的服务标准相对应。
分项义务 · 「建设单位应当与选聘的物业服务人订立前期物业服务合同，前期物业服务合同中应当载明下列内容：」
-/
def check_72c390d7a7aa_13 := review .obligation 10
theorem rule_72c390d7a7aa_13 (xs : List Item) :
    check_72c390d7a7aa_13 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_72c390d7a7aa_13 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_72c390d7a7aa_13 (List.replicate 10 .yes) = .clear := by decide
example : check_72c390d7a7aa_13 (List.replicate 10 .unknown) = .pending := by decide
example : check_72c390d7a7aa_13 (List.replicate 9 .no) = .wrongCount := by decide

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文
第三十五条　业主委员会履行下列职责：
（一）召集业主大会会议，向业主大会报告工作；
（二）编制业主大会年度预算、决算方案；
（三）拟订需要提交业主大会决定事项的方案；
（四）组织和监督物业专项维修资金的筹集和使用；
（五）制定档案和印章管理制度，制作和保管会议记录、共有物业档案、会计凭证、会计账簿、财务报表等有关文件以及印鉴，并建立相关档案；
（六）每半年至少公示一次公共收益的使用情况；
（七）督促业主、物业使用人遵守管理规约；
（八）协调解决因物业使用、维护和管理产生的纠纷；
（九）法律、法规规定或者业主大会赋予的其他职责。
业主委员会未履行本条例规定相关职责损害业主合法权益的，由物业所在地的乡镇人民政府、街道办事处责令限期履行；逾期未履行的，通告全体业主，必要时组织召开业主大会会议决定有关事项。
分项义务 · 「业主委员会履行下列职责：」
-/
def check_72c390d7a7aa_35 := review .obligation 9
theorem rule_72c390d7a7aa_35 (xs : List Item) :
    check_72c390d7a7aa_35 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_72c390d7a7aa_35 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_72c390d7a7aa_35 (List.replicate 9 .yes) = .clear := by decide
example : check_72c390d7a7aa_35 (List.replicate 9 .unknown) = .pending := by decide
example : check_72c390d7a7aa_35 (List.replicate 8 .no) = .wrongCount := by decide

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文
第六十六条　物业服务区域内有下列情形之一的，可以应急使用住宅专项维修资金：
（一）屋面、外墙防水严重损坏的；
（二）电梯发生故障影响正常使用，需要立即维修的；
（三）消防设施存在严重故障，需要立即维修的；
（四）建筑外立面装饰和公共构件严重脱落松动的；
（五）玻璃幕墙炸裂的；
（六）专用排水设施因坍塌、堵塞、爆裂等造成功能障碍的；
（七）地下车库以及其他地下公共空间雨水倒灌的；
（八）其他危及人身安全、房屋使用安全和公共安全的紧急情况，需要实施应急维修、更新和改造的。
出现需要应急维修情形时，物业服务人应当将有关情况报告业主委员会，经现场查验确认后立即组织维修。
未聘用物业服务人或者物业服务人不履行组织维修责任的，由相关业主将有关情况报告业主委员会确认后组织维修。
应急维修工程竣工验收后，应当将使用维修资金总额，维修、更新、改造方案，工程决算报告，验收合格证明以及业主分摊情况等在物业服务区域内显著位置公示。
列举情形之一 · 「物业服务区域内有下列情形之一的，可以应急使用住宅专项维修资金：」
-/
def check_72c390d7a7aa_66 := review .alternative 8
theorem rule_72c390d7a7aa_66 (xs : List Item) :
    check_72c390d7a7aa_66 xs = .matched ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 8 xs
example : check_72c390d7a7aa_66 (.yes :: List.replicate 7 .unknown) = .matched := by decide
example : check_72c390d7a7aa_66 (List.replicate 8 .no) = .clear := by decide
example : check_72c390d7a7aa_66 (List.replicate 8 .unknown) = .pending := by decide
example : check_72c390d7a7aa_66 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文
第七十条　县（区）人民政府物业主管部门应当履行下列职责：
（一）物业服务行业监督检查，定期开展物业服务质量专项检查；
（二）本辖区内物业服务区域划分、前期物业服务招标投标、业主委员会备案等监督管理工作；
（三）物业服务人信用信息征集、核查和监管工作；
（四）指导、服务乡镇人民政府、街道办事处调处物业管理矛盾纠纷；
（五）房屋安全、房屋租赁等监督检查；
（六）法律、法规规定的其他职责。
分项义务 · 「县（区）人民政府物业主管部门应当履行下列职责：」
-/
def check_72c390d7a7aa_70 := review .obligation 6
theorem rule_72c390d7a7aa_70 (xs : List Item) :
    check_72c390d7a7aa_70 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_72c390d7a7aa_70 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_72c390d7a7aa_70 (List.replicate 6 .yes) = .clear := by decide
example : check_72c390d7a7aa_70 (List.replicate 6 .unknown) = .pending := by decide
example : check_72c390d7a7aa_70 (List.replicate 5 .no) = .wrongCount := by decide

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文
第七十一条　乡镇人民政府、街道办事处应当明确专门机构，履行下列职责：
（一）组织、指导业主大会成立和业主委员会换届工作，监督业主委员会依法履行职责；
（二）组织成立物业管理委员会；
（三）监督选聘物业服务人；
（四）监督物业服务项目的移交、接管；
（五）建立物业管理矛盾投诉调解机制，调解物业管理矛盾纠纷；
（六）指导社区居民委员会建立物业纠纷调解委员会制度；
（七）法律、法规规定的其他职责。
分项义务 · 「乡镇人民政府、街道办事处应当明确专门机构，履行下列职责：」
-/
def check_72c390d7a7aa_71 := review .obligation 7
theorem rule_72c390d7a7aa_71 (xs : List Item) :
    check_72c390d7a7aa_71 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_72c390d7a7aa_71 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_72c390d7a7aa_71 (List.replicate 7 .yes) = .clear := by decide
example : check_72c390d7a7aa_71 (List.replicate 7 .unknown) = .pending := by decide
example : check_72c390d7a7aa_71 (List.replicate 6 .no) = .wrongCount := by decide

/- 《日照市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024103df7691a
原文
第二条　本市行政区域内生活垃圾的源头减量和分类投放、收集、运输、处理以及相关管理活动，适用本条例。
地域和事项 · 「本市行政区域内生活垃圾的源头减量和分类投放、收集、运输、处理以及相关管理活动，适用本条例。」
-/
def domain_39147acbc030_2 : Domain := ⟨"山东省", "日照市", "生活垃圾的源头减量和分类投放、收集、运输、处理以及相关管理活动", false⟩
def check_39147acbc030_2 := route domain_39147acbc030_2
theorem rule_39147acbc030_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_39147acbc030_2 p c fact other = .included ↔ territory domain_39147acbc030_2 p c ∧
    fact domain_39147acbc030_2.subject = .yes ∧ (domain_39147acbc030_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_39147acbc030_2 p c fact other
example : check_39147acbc030_2 "山东省" "日照市" (fun _ => .yes) .no = .included := by decide
example : check_39147acbc030_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_39147acbc030_2 "山东省" "日照市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《日照市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024103df7691a
原文
第十六条　生活垃圾收集、运输单位应当遵守下列规定：
（一）配备符合要求的作业人员和运输车辆，运输车辆应当专车专用，保持功能完好、外观整洁，标注规范、清晰的生活垃圾分类标识；
（二）按照规定时间、地点接收符合分类要求的生活垃圾，分类收集、运输至符合规定的生活垃圾转运站或者处理场所，不得将已分类投放的生活垃圾混合收集、混合运输；
（三）密闭运输生活垃圾，防止异味扩散、滴漏、扬尘等二次污染，不得随意丢弃、遗撒生活垃圾；
（四）及时清理作业场地，复位收集容器，保持生活垃圾收集、转运设施和周边环境卫生整洁；
（五）建立生活垃圾收集、运输管理台账，记录所收集、运输生活垃圾的时间、来源、种类、数量、去向等情况，并定期向县（区）人民政府城市管理主管部门报送相关信息。
市、县（区）人民政府城市管理主管部门应当会同公安机关交通管理等相关部门合理安排生活垃圾运输车辆的作业时间和路线，避免交通拥堵和噪声扰民。
分项义务 · 「生活垃圾收集、运输单位应当遵守下列规定：」
-/
def check_39147acbc030_16 := review .obligation 5
theorem rule_39147acbc030_16 (xs : List Item) :
    check_39147acbc030_16 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_39147acbc030_16 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_39147acbc030_16 (List.replicate 5 .yes) = .clear := by decide
example : check_39147acbc030_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_39147acbc030_16 (List.replicate 4 .no) = .wrongCount := by decide

/- 《日照市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024103df7691a
原文
第十九条　生活垃圾分类处理单位应当遵守下列规定：
（一）配备符合要求的工作人员以及设施、设备，确保设施、设备正常运行；
（二）按照国家、省有关规定，接收、处理生活垃圾；
（三）按照规定处置生活垃圾处理过程中产生的污水、废气、废渣、粉尘等，防止污染周边环境；
（四）建立生活垃圾处理台账，记录每日接收、处理生活垃圾种类、数量以及资源化利用产品销售流向等情况，并按照要求向市、县（区）人民政府城市管理主管部门报送相关信息；
（五）按照国家有关规定安装使用监测设备，并与生态环境主管部门监测设备联网，实时监测污染物的排放情况，实时公开污染物排放数据；
（六）法律、法规的其他规定。
分项义务 · 「生活垃圾分类处理单位应当遵守下列规定：」
-/
def check_39147acbc030_19 := review .obligation 6
theorem rule_39147acbc030_19 (xs : List Item) :
    check_39147acbc030_19 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_39147acbc030_19 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_39147acbc030_19 (List.replicate 6 .yes) = .clear := by decide
example : check_39147acbc030_19 (List.replicate 6 .unknown) = .pending := by decide
example : check_39147acbc030_19 (List.replicate 5 .no) = .wrongCount := by decide

/- 《日照市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02412fd797f3f
原文
第十八条　饮用水水源二级保护区内，除禁止本条例第十七条规定的行为以外，禁止下列行为：
（一）设置排污口；
（二）新建、改建、扩建排放污染物的建设项目；
（三）建设工业固体废物、建筑垃圾、危险废物集中贮存、利用、处置的设施、场所和生活垃圾填埋场；
（四）设立装卸垃圾、粪便、油类和有毒物品的码头；
（五）设置油库等危险化学品仓库、加油站；
（六）在水库、河道等采石、采砂、取土、弃置砂石；
（七）使用农药，丢弃农药、农药包装物或者清洗施药器械；
（八）围垦河道和滩地，从事围网、网箱养殖，建设畜禽养殖场或者进行有污染物排放的集中式畜禽养殖；
（九）法律、法规规定的其他禁止行为。
饮用水水源二级保护区内已建成的排放污染物的建设项目和原有排污口，由市、县（区）人民政府责令拆除或者关闭。
饮用水水源二级保护区内已建成的加油站，经营许可期限届满的，由市、县（区）人民政府组织搬迁。
在饮用水水源二级保护区内从事旅游等活动的，应当按照规定采取措施，防止污染饮用水水体。
分项禁止 · 「饮用水水源二级保护区内，除禁止本条例第十七条规定的行为以外，禁止下列行为：」
-/
def check_bf14dc861168_18 := review .prohibition 9
theorem rule_bf14dc861168_18 (xs : List Item) :
    check_bf14dc861168_18 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_bf14dc861168_18 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_bf14dc861168_18 (List.replicate 9 .no) = .clear := by decide
example : check_bf14dc861168_18 (List.replicate 9 .unknown) = .pending := by decide
example : check_bf14dc861168_18 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《日照市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02412fd797f3f
原文
第十九条　饮用水水源一级保护区内，除禁止本条例第十七条、第十八条规定的行为以外，禁止下列行为：
（一）新建、改建、扩建与供水设施和水源保护无关的建设项目；
（二）堆置和存放工业废渣、城乡垃圾、粪便或者其他废弃物；
（三）从事畜禽养殖活动；
（四）新增经济林、农业种植；
（五）从事旅游、游泳、垂钓、水上训练或者其他可能污染饮用水水体的活动；
（六）法律、法规规定的其他禁止行为。
饮用水水源一级保护区内已建成的与供水设施和水源保护无关的建设项目，由市、县（区）人民政府责令拆除或者关闭。
分项禁止 · 「饮用水水源一级保护区内，除禁止本条例第十七条、第十八条规定的行为以外，禁止下列行为：」
-/
def check_bf14dc861168_19 := review .prohibition 6
theorem rule_bf14dc861168_19 (xs : List Item) :
    check_bf14dc861168_19 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_bf14dc861168_19 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_bf14dc861168_19 (List.replicate 6 .no) = .clear := by decide
example : check_bf14dc861168_19 (List.replicate 6 .unknown) = .pending := by decide
example : check_bf14dc861168_19 (List.replicate 5 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
