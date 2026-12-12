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

/- 《咸阳市东庄水库库区周边管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e92026b8198e
原文
第六条　市、库区周边县（市）水行政主管部门在库区周边管理工作中履行下列职责：
（一）水资源的开发、利用、节约和保护工作；
（二）水旱灾害防御的指导、监督、管理工作；
（三）水域岸线管控和保护工作；
（四）水生态修复治理工作；
（五）水土流失综合防治工作；
（六）建立水库生态流量监测预警体系；
（七）法律、法规规定的其他职责。
分项义务 · 「市、库区周边县（市）水行政主管部门在库区周边管理工作中履行下列职责：」
-/
def check_02bd70752234_6 := review .obligation 7
theorem rule_02bd70752234_6 (xs : List Item) :
    check_02bd70752234_6 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_02bd70752234_6 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_02bd70752234_6 (List.replicate 7 .yes) = .clear := by decide
example : check_02bd70752234_6 (List.replicate 7 .unknown) = .pending := by decide
example : check_02bd70752234_6 (List.replicate 6 .no) = .wrongCount := by decide

/- 《咸阳市中小学校幼儿园周边交通安全治理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196aa2612175a14
原文
第五条　公安机关交通管理部门对中小学校幼儿园周边道路交通安全治理工作履行下列职责：
（一）建立校园周边道路交通安全管理工作机制、突发交通事件应急处置机制和警校合作工作机制；
（二）维护校园周边道路交通秩序，依法查处各类交通违法行为，处理校园周边涉学生突发交通事件，会同教育、住建、交通、应急管理等部门排查校园周边交通安全隐患；
（三）优化校园周边道路交通组织，依法依规管理校园周边道路交通安全设施，在校园周边设立护学岗位，建立日常巡逻和高峰勤务制度，在地处交通复杂路段的学校上下学时间，根据需要部署警力或者交通协管人员维护道路交通秩序；
（四）指导中小学校幼儿园开展交通安全宣传教育和涉学生突发交通安全事件应急演练，组织对校园负责人、安全保卫人员进行交通安全培训；
（五）组织校园周边国家机关、企事业单位、个体商户与校园合作，建立交通联防组织，共同维护校园周边道路交通环境；
（六）法律、法规规定的其他工作职责。
分项义务 · 「公安机关交通管理部门对中小学校幼儿园周边道路交通安全治理工作履行下列职责：」
-/
def check_c9327c69fa52_5 := review .obligation 6
theorem rule_c9327c69fa52_5 (xs : List Item) :
    check_c9327c69fa52_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c9327c69fa52_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c9327c69fa52_5 (List.replicate 6 .yes) = .clear := by decide
example : check_c9327c69fa52_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_c9327c69fa52_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《咸阳市中小学校幼儿园周边交通安全治理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196aa2612175a14
原文
第六条　教育部门对中小学校幼儿园周边交通安全治理工作履行下列职责：
（一）指导中小学校幼儿园加强对周边交通安全隐患的排查，发现交通安全隐患，及时向本级政府报告，配合公安机关交通管理部门建立警校合作工作机制；
（二）组织校园参与护学岗位管理，将护学岗位工作纳入教育督导评估体系；
（三）组织校园开展交通安全宣传教育；
（四）履行校车安全管理的相关职责；
（五）法律、法规规定的其他工作职责。
分项义务 · 「教育部门对中小学校幼儿园周边交通安全治理工作履行下列职责：」
-/
def check_c9327c69fa52_6 := review .obligation 5
theorem rule_c9327c69fa52_6 (xs : List Item) :
    check_c9327c69fa52_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c9327c69fa52_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c9327c69fa52_6 (List.replicate 5 .yes) = .clear := by decide
example : check_c9327c69fa52_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_c9327c69fa52_6 (List.replicate 4 .no) = .wrongCount := by decide

/- 《咸阳市中小学校幼儿园周边交通安全治理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196aa2612175a14
原文
第七条　住建、交通、城管执法、自然资源、应急管理、财政部门对校园周边交通安全治理工作履行下列职责：
（一）住建、交通部门应当提高校园周边道路管养水平，优化交通安全设施，改善安全通行条件；
（二）交通部门应当合理规划校园周边营运客车及公交站点、线路，定时加大公交供给，鼓励校园定制公交班车，规划点对点公交路线；
（三）城管执法部门应当对影响校园周边交通安全环境的市容环卫违法、违规行为进行管理，依法拆除影响校园周边交通安全的违法、违规建（构）筑物；
（四）自然资源部门和住建部门应当按照相关法律法规，加强校园周边道路的规划和建设，合理设置各类交通安全设施；
（五）应急管理部门应当指导有关单位和校园开展涉学生突发交通安全事件的应急处置工作；
（六）财政部门应当保障校园周边交通安全治理工作经费，优先安排校园周边道路、交通安全风险防控经费的支出。
分项义务 · 「住建、交通、城管执法、自然资源、应急管理、财政部门对校园周边交通安全治理工作履行下列职责：」
-/
def check_c9327c69fa52_7 := review .obligation 6
theorem rule_c9327c69fa52_7 (xs : List Item) :
    check_c9327c69fa52_7 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c9327c69fa52_7 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c9327c69fa52_7 (List.replicate 6 .yes) = .clear := by decide
example : check_c9327c69fa52_7 (List.replicate 6 .unknown) = .pending := by decide
example : check_c9327c69fa52_7 (List.replicate 5 .no) = .wrongCount := by decide

/- 《咸阳市中小学校幼儿园周边交通安全治理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196aa2612175a14
原文
第八条　镇人民政府、街道办事处对校园周边交通安全治理工作履行下列职责：
（一）对学生监护人进行交通安全宣传，督促其履行监护职责，提高交通安全意识；
（二）配合职能部门和校园做好辖区校园周边交通安全治理，加强对周边矛盾纠纷和风险隐患排查化解，创造安全的教育教学环境；
（三）积极发挥村、社区工作职能，配合职能部门和校园做好校园周边交通安全宣传教育及隐患排查工作。
分项义务 · 「镇人民政府、街道办事处对校园周边交通安全治理工作履行下列职责：」
-/
def check_c9327c69fa52_8 := review .obligation 3
theorem rule_c9327c69fa52_8 (xs : List Item) :
    check_c9327c69fa52_8 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_c9327c69fa52_8 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_c9327c69fa52_8 (List.replicate 3 .yes) = .clear := by decide
example : check_c9327c69fa52_8 (List.replicate 3 .unknown) = .pending := by decide
example : check_c9327c69fa52_8 (List.replicate 2 .no) = .wrongCount := by decide

/- 《咸阳市中小学校幼儿园周边交通安全治理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196aa2612175a14
原文
第九条　中小学校幼儿园对周边交通安全治理工作履行下列职责：
（一）在上学、放学期间，中小学校幼儿园应当在校门口进行交通护导，配合公安机关交通管理部门做好交通秩序维护和护学岗位制度落实；
（二）主动排查校园周边交通安全隐患，发现问题应当立即上报同级教育主管部门，由教育主管部门及时提请本级人民政府协调解决；
（三）加强校园内部交通安全管理，禁止无关人员和校外机动车入内，校内机动车和学生实行物理隔离，不得利用教育用地建设、出租场地停放校外机动车辆；
（四）对校园学生、教职工进行交通安全教育，引导师生遵守交通规则，合理安排学生上学、放学时间，避免学生长时间在校门外等候入校（园），发生交通安全事故时，应当按照应急预案及时采取措施救助受伤害学生。
分项义务 · 「中小学校幼儿园对周边交通安全治理工作履行下列职责：」
-/
def check_c9327c69fa52_9 := review .obligation 4
theorem rule_c9327c69fa52_9 (xs : List Item) :
    check_c9327c69fa52_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_c9327c69fa52_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_c9327c69fa52_9 (List.replicate 4 .yes) = .clear := by decide
example : check_c9327c69fa52_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_c9327c69fa52_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《咸阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f
原文
第二条　本市行政区域内优化营商环境工作，适用本条例。
本条例所称营商环境，是指企业等经营主体在市场经济活动中所涉及的体制机制性因素和条件。
地域和事项 · 「本市行政区域内优化营商环境工作，适用本条例。」
-/
def domain_5ba6611f49a4_2 : Domain := ⟨"陕西省", "咸阳市", "优化营商环境工作", false⟩
def check_5ba6611f49a4_2 := route domain_5ba6611f49a4_2
theorem rule_5ba6611f49a4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5ba6611f49a4_2 p c fact other = .included ↔ territory domain_5ba6611f49a4_2 p c ∧
    fact domain_5ba6611f49a4_2.subject = .yes ∧ (domain_5ba6611f49a4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5ba6611f49a4_2 p c fact other
example : check_5ba6611f49a4_2 "陕西省" "咸阳市" (fun _ => .yes) .no = .included := by decide
example : check_5ba6611f49a4_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5ba6611f49a4_2 "陕西省" "咸阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《咸阳市促进中医药发展若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa29b4a52d12
原文
第二条　本市行政区域内中医药医疗、保健、产业、科研、教育、文化、对外交流等活动，适用本规定。
地域和事项 · 「本市行政区域内中医药医疗、保健、产业、科研、教育、文化、对外交流等活动，适用本规定。」
-/
def domain_40391aadfa6d_2 : Domain := ⟨"陕西省", "咸阳市", "中医药医疗、保健、产业、科研、教育、文化、对外交流等活动", false⟩
def check_40391aadfa6d_2 := route domain_40391aadfa6d_2
theorem rule_40391aadfa6d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_40391aadfa6d_2 p c fact other = .included ↔ territory domain_40391aadfa6d_2 p c ∧
    fact domain_40391aadfa6d_2.subject = .yes ∧ (domain_40391aadfa6d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_40391aadfa6d_2 p c fact other
example : check_40391aadfa6d_2 "陕西省" "咸阳市" (fun _ => .yes) .no = .included := by decide
example : check_40391aadfa6d_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_40391aadfa6d_2 "陕西省" "咸阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文
第二条　本市行政区域内的科技成果转化及其相关活动，适用本条例。
地域和事项 · 「本市行政区域内的科技成果转化及其相关活动，适用本条例。」
-/
def domain_736701d5a470_2 : Domain := ⟨"陕西省", "咸阳市", "的科技成果转化及其相关活动", false⟩
def check_736701d5a470_2 := route domain_736701d5a470_2
theorem rule_736701d5a470_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_736701d5a470_2 p c fact other = .included ↔ territory domain_736701d5a470_2 p c ∧
    fact domain_736701d5a470_2.subject = .yes ∧ (domain_736701d5a470_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_736701d5a470_2 p c fact other
example : check_736701d5a470_2 "陕西省" "咸阳市" (fun _ => .yes) .no = .included := by decide
example : check_736701d5a470_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_736701d5a470_2 "陕西省" "咸阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《咸阳市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361
原文
第十五条　个人饲养犬只的，应当具有完全民事行为能力，在本市有固定居住的场所且独户居住。在办理养犬登记时应当提供下列材料：
（一）个人身份证明；
（二）房产证明或者房屋租赁证明；
（三）居民户口簿或居住证明；
（四）犬狂犬病免疫证明；
（五）犬只站立侧面全身彩色照片。
分项义务 · 「在办理养犬登记时应当提供下列材料：」
-/
def check_8c3326efec32_15 := review .obligation 5
theorem rule_8c3326efec32_15 (xs : List Item) :
    check_8c3326efec32_15 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_8c3326efec32_15 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_8c3326efec32_15 (List.replicate 5 .yes) = .clear := by decide
example : check_8c3326efec32_15 (List.replicate 5 .unknown) = .pending := by decide
example : check_8c3326efec32_15 (List.replicate 4 .no) = .wrongCount := by decide

/- 《咸阳市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361
原文
第二十五条　养犬人应当遵守下列规定：
（一）采取有效措施防止犬只自行出户；
（二）不得放任犬吠影响他人正常生活；
（三）不得伪造、变造、冒用、转让、买卖养犬管理相关证件；
（四）不得在小区楼道、楼顶、绿化带等公共区域以及集体宿舍、开放式阳台、城市绿地饲养犬只。
分项义务 · 「养犬人应当遵守下列规定：」
-/
def check_8c3326efec32_25 := review .obligation 4
theorem rule_8c3326efec32_25 (xs : List Item) :
    check_8c3326efec32_25 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_8c3326efec32_25 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_8c3326efec32_25 (List.replicate 4 .yes) = .clear := by decide
example : check_8c3326efec32_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_8c3326efec32_25 (List.replicate 3 .no) = .wrongCount := by decide

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文
第二条　本条例适用于本市行政区域内的大气污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内的大气污染防治及其监督管理活动。」
-/
def domain_56768805f4ca_2 : Domain := ⟨"陕西省", "咸阳市", "的大气污染防治及其监督管理活动", false⟩
def check_56768805f4ca_2 := route domain_56768805f4ca_2
theorem rule_56768805f4ca_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_56768805f4ca_2 p c fact other = .included ↔ territory domain_56768805f4ca_2 p c ∧
    fact domain_56768805f4ca_2.subject = .yes ∧ (domain_56768805f4ca_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_56768805f4ca_2 p c fact other
example : check_56768805f4ca_2 "陕西省" "咸阳市" (fun _ => .yes) .no = .included := by decide
example : check_56768805f4ca_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_56768805f4ca_2 "陕西省" "咸阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文
第二条　本市行政区域内生活垃圾源头减量、分类投放、分类收集、分类运输、分类处理及其相关监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内生活垃圾源头减量、分类投放、分类收集、分类运输、分类处理及其相关监督管理活动，适用本条例。」
-/
def domain_ae5fe15a34b6_2 : Domain := ⟨"陕西省", "咸阳市", "生活垃圾源头减量、分类投放、分类收集、分类运输、分类处理及其相关监督管理活动", false⟩
def check_ae5fe15a34b6_2 := route domain_ae5fe15a34b6_2
theorem rule_ae5fe15a34b6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ae5fe15a34b6_2 p c fact other = .included ↔ territory domain_ae5fe15a34b6_2 p c ∧
    fact domain_ae5fe15a34b6_2.subject = .yes ∧ (domain_ae5fe15a34b6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ae5fe15a34b6_2 p c fact other
example : check_ae5fe15a34b6_2 "陕西省" "咸阳市" (fun _ => .yes) .no = .included := by decide
example : check_ae5fe15a34b6_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ae5fe15a34b6_2 "陕西省" "咸阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文
第三十九条　生活垃圾分类投放管理责任人应当履行下列职责：
（一）建立生活垃圾分类日常管理制度；
（二）建立生活垃圾分类投放管理台账，记录生活垃圾种类、数量、去向等情况，定期向镇人民政府、街道办事处报告；
（三）开展生活垃圾分类知识宣传，公示垃圾收集点布局、分类投放指南、投放时段、投放方式、责任人和预约收集单位名称、联系人信息；
（四）规范放置垃圾收集容器，保持收集容器完好、整洁，出现破旧、污损或者数量不足的，及时维修、更换、清洗或者补设；
（五）指导、监督责任区生活垃圾分类投放行为，发现违反投放要求的行为，予以劝告、制止；对仍不按照规定分类投放的，报告所在地的县（市、区）环境卫生主管部门；
（六）劝告翻拣或者混合已分类投放的生活垃圾的行为；
（七）将生活垃圾交由有资质的单位收集、运输；
（八）对生活垃圾分类设施及时进行卫生清洁和消毒，防止污染环境；
（九）国家、省和本市的其他规定。
管理责任人按照规定履行职责的，有关单位和个人应当予以配合。
分项义务 · 「生活垃圾分类投放管理责任人应当履行下列职责：」
-/
def check_ae5fe15a34b6_39 := review .obligation 9
theorem rule_ae5fe15a34b6_39 (xs : List Item) :
    check_ae5fe15a34b6_39 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_ae5fe15a34b6_39 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_ae5fe15a34b6_39 (List.replicate 9 .yes) = .clear := by decide
example : check_ae5fe15a34b6_39 (List.replicate 9 .unknown) = .pending := by decide
example : check_ae5fe15a34b6_39 (List.replicate 8 .no) = .wrongCount := by decide

end LocalLaw.Supplement
