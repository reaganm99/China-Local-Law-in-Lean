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

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文
第二条　本市行政区域内促进东海水晶产业发展的相关活动，适用本条例。
本条例所称东海水晶产业，是指以东海县为主要集聚区，涵盖水晶原材料交易、产品设计、创意研发、生产加工、品牌建设、文化传播、市场销售等活动的产业集群。
地域和事项 · 「本市行政区域内促进东海水晶产业发展的相关活动，适用本条例。」
-/
def domain_8bf48785989b_2 : Domain := ⟨"江苏省", "连云港市", "促进东海水晶产业发展的相关活动", false⟩
def check_8bf48785989b_2 := route domain_8bf48785989b_2
theorem rule_8bf48785989b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8bf48785989b_2 p c fact other = .included ↔ territory domain_8bf48785989b_2 p c ∧
    fact domain_8bf48785989b_2.subject = .yes ∧ (domain_8bf48785989b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8bf48785989b_2 p c fact other
example : check_8bf48785989b_2 "江苏省" "连云港市" (fun _ => .yes) .no = .included := by decide
example : check_8bf48785989b_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8bf48785989b_2 "江苏省" "连云港市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文
第二条　本市行政区域内优化营商环境工作，适用本条例。
地域和事项 · 「本市行政区域内优化营商环境工作，适用本条例。」
-/
def domain_ee3cb8939a94_2 : Domain := ⟨"江苏省", "连云港市", "优化营商环境工作", false⟩
def check_ee3cb8939a94_2 := route domain_ee3cb8939a94_2
theorem rule_ee3cb8939a94_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ee3cb8939a94_2 p c fact other = .included ↔ territory domain_ee3cb8939a94_2 p c ∧
    fact domain_ee3cb8939a94_2.subject = .yes ∧ (domain_ee3cb8939a94_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ee3cb8939a94_2 p c fact other
example : check_ee3cb8939a94_2 "江苏省" "连云港市" (fun _ => .yes) .no = .included := by decide
example : check_ee3cb8939a94_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ee3cb8939a94_2 "江苏省" "连云港市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《连云港市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b31b0c51193b
原文
第二十三条　养犬人养犬不得有下列行为：
（一）干扰他人正常生活；
（二）放任、驱使犬只恐吓、伤害他人；
（三）影响交通秩序和安全；
（四）影响环境卫生、破坏公共设施；
（五）中小学和幼儿园上学放学时在校园周边遛犬；
（六）在住宅楼、商住楼、办公楼的公共楼道、楼顶、架空层、地下车库等共有部分饲养犬只；
（七）遗弃犬只；
（八）法律、法规规定的其他禁止行为。
任何单位和个人不得虐待犬只，不得组织、参与“斗犬”等可能伤害犬只的活动。
分项禁止 · 「养犬人养犬不得有下列行为：」
-/
def check_16c8fa65eeb1_23 := review .prohibition 8
theorem rule_16c8fa65eeb1_23 (xs : List Item) :
    check_16c8fa65eeb1_23 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_16c8fa65eeb1_23 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_16c8fa65eeb1_23 (List.replicate 8 .no) = .clear := by decide
example : check_16c8fa65eeb1_23 (List.replicate 8 .unknown) = .pending := by decide
example : check_16c8fa65eeb1_23 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《连云港市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b31b0c51193b
原文
第二十四条　养犬人应当采取有效措施防止犬只自行出户。
携犬出户的，应当遵守下列规定：
（一）为犬只佩戴犬牌；
（二）由完全民事行为能力人为犬只束二米以内的束犬链（绳）全程牵领，或者怀抱、装入犬袋犬笼等；
（三）遇到行人、车辆提前收紧束犬链（绳），并主动避让；
（四）进入公共楼道、电梯以及其他人员密集场所，避开出行高峰时间，并采取收紧束犬链（绳）、为犬只戴嘴套、怀抱、装入犬袋犬笼等安全防范措施；
（五）即时清理犬只粪便等排泄物；
（六）法律、法规的其他规定。
分项义务 · 「携犬出户的，应当遵守下列规定：」
-/
def check_16c8fa65eeb1_24 := review .obligation 6
theorem rule_16c8fa65eeb1_24 (xs : List Item) :
    check_16c8fa65eeb1_24 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_16c8fa65eeb1_24 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_16c8fa65eeb1_24 (List.replicate 6 .yes) = .clear := by decide
example : check_16c8fa65eeb1_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_16c8fa65eeb1_24 (List.replicate 5 .no) = .wrongCount := by decide

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文
第二条　本市行政区域内养老服务及其发展促进工作，适用本条例。
本条例所称养老服务，是指政府、社会组织和企业为老年人提供的基本公共服务、公益性服务、互助性服务和市场化服务，包括生活照料、家政服务、健康管理、康复护理、精神慰藉、文体娱乐以及紧急救援等。
地域和事项 · 「本市行政区域内养老服务及其发展促进工作，适用本条例。」
-/
def domain_fa42ff21b7f9_2 : Domain := ⟨"江苏省", "连云港市", "养老服务及其发展促进工作", false⟩
def check_fa42ff21b7f9_2 := route domain_fa42ff21b7f9_2
theorem rule_fa42ff21b7f9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fa42ff21b7f9_2 p c fact other = .included ↔ territory domain_fa42ff21b7f9_2 p c ∧
    fact domain_fa42ff21b7f9_2.subject = .yes ∧ (domain_fa42ff21b7f9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fa42ff21b7f9_2 p c fact other
example : check_fa42ff21b7f9_2 "江苏省" "连云港市" (fun _ => .yes) .no = .included := by decide
example : check_fa42ff21b7f9_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fa42ff21b7f9_2 "江苏省" "连云港市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《连云港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017a9da764c00bca
原文
第二条　本市行政区域内市和县的中心城区农贸市场的规划、建设、经营和管理活动，适用本条例。
地域和事项 · 「本市行政区域内市和县的中心城区农贸市场的规划、建设、经营和管理活动，适用本条例。」
-/
def domain_066b49700ce5_2 : Domain := ⟨"江苏省", "连云港市", "市和县的中心城区农贸市场的规划、建设、经营和管理活动", false⟩
def check_066b49700ce5_2 := route domain_066b49700ce5_2
theorem rule_066b49700ce5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_066b49700ce5_2 p c fact other = .included ↔ territory domain_066b49700ce5_2 p c ∧
    fact domain_066b49700ce5_2.subject = .yes ∧ (domain_066b49700ce5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_066b49700ce5_2 p c fact other
example : check_066b49700ce5_2 "江苏省" "连云港市" (fun _ => .yes) .no = .included := by decide
example : check_066b49700ce5_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_066b49700ce5_2 "江苏省" "连云港市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《连云港市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08510fe8011db
原文
第十八条　道路、桥梁及其附属设施的容貌应当符合下列要求：
（一）路面平坦、洁净，井盖完好，路牙和无障碍设施整洁、完好；
（二）立交桥、人行过街桥、地下过街通道整洁、完好；
（三）道路和桥梁上设置的隔离墩、交通指示牌、防护栏、防护墙、隔音板以及照明、排水等设施整洁、完好；
（四）在道路、公共广场和其他公共场地设置的交通、安防、消防、通讯、邮政、供水、供电、供气、供热、环境卫生等各类设施、标志符合有关规定，保持整洁、美观。
道路、桥梁以及无障碍设施等附属设施出现损毁、污染的，所有人或者管理人应当及时修复、更换、清洗。
分项义务 · 「道路、桥梁及其附属设施的容貌应当符合下列要求：」
-/
def check_0159163edfa0_18 := review .obligation 4
theorem rule_0159163edfa0_18 (xs : List Item) :
    check_0159163edfa0_18 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_0159163edfa0_18 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_0159163edfa0_18 (List.replicate 4 .yes) = .clear := by decide
example : check_0159163edfa0_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_0159163edfa0_18 (List.replicate 3 .no) = .wrongCount := by decide

/- 《连云港市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f192fc1e0626
原文
第二条　本市行政区域内的文明行为促进活动，适用本条例。
本条例所称文明行为，是指遵守宪法和法律、法规规定，符合社会主义道德要求，体现社会主义核心价值观，维护公序良俗、引领社会风尚、推动社会文明进步的行为。
地域和事项 · 「本市行政区域内的文明行为促进活动，适用本条例。」
-/
def domain_f27d0c44ca15_2 : Domain := ⟨"江苏省", "连云港市", "的文明行为促进活动", false⟩
def check_f27d0c44ca15_2 := route domain_f27d0c44ca15_2
theorem rule_f27d0c44ca15_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f27d0c44ca15_2 p c fact other = .included ↔ territory domain_f27d0c44ca15_2 p c ∧
    fact domain_f27d0c44ca15_2.subject = .yes ∧ (domain_f27d0c44ca15_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f27d0c44ca15_2 p c fact other
example : check_f27d0c44ca15_2 "江苏省" "连云港市" (fun _ => .yes) .no = .included := by decide
example : check_f27d0c44ca15_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f27d0c44ca15_2 "江苏省" "连云港市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《连云港市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f192fc1e0626
原文
第四条　市、县（区）精神文明建设指导委员会统筹推进本行政区域内的文明行为促进工作。
市、县（区）精神文明建设工作机构具体负责文明行为促进工作，履行下列职责：
（一）拟定文明行为促进工作规划和计划；
（二）指导、协调相关单位开展文明行为促进工作；
（三）督促、检查文明行为促进工作落实情况，定期对本条例的实施情况进行评估和通报；
（四）督导相关单位受理并按照规定办理文明行为促进工作有关建议、投诉；
（五）指导新闻媒体开展宣传引导和舆论监督工作；
（六）其他有关文明行为促进工作。
分项义务 · 「市、县（区）精神文明建设工作机构具体负责文明行为促进工作，履行下列职责：」
-/
def check_f27d0c44ca15_4 := review .obligation 6
theorem rule_f27d0c44ca15_4 (xs : List Item) :
    check_f27d0c44ca15_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f27d0c44ca15_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f27d0c44ca15_4 (List.replicate 6 .yes) = .clear := by decide
example : check_f27d0c44ca15_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_f27d0c44ca15_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《连云港市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08511e8823851
原文
第二条　在本市行政区域内实施河长制，适用本条例。
地域和事项 · 「在本市行政区域内实施河长制，适用本条例。」
-/
def domain_57a5cf561ff8_2 : Domain := ⟨"江苏省", "连云港市", "实施河长制", false⟩
def check_57a5cf561ff8_2 := route domain_57a5cf561ff8_2
theorem rule_57a5cf561ff8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_57a5cf561ff8_2 p c fact other = .included ↔ territory domain_57a5cf561ff8_2 p c ∧
    fact domain_57a5cf561ff8_2.subject = .yes ∧ (domain_57a5cf561ff8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_57a5cf561ff8_2 p c fact other
example : check_57a5cf561ff8_2 "江苏省" "连云港市" (fun _ => .yes) .no = .included := by decide
example : check_57a5cf561ff8_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_57a5cf561ff8_2 "江苏省" "连云港市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《连云港市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08511e8823851
原文
第十二条　各级总河长是本行政区域河长制工作的第一责任人，负责管辖区域内河长制工作的组织领导和推进工作。
各级总河长主要履行下列职责：
（一）审定管辖区域内幸福河湖建设、河湖管理保护中的重大事项以及河长制重要制度；
（二）部署河湖管理保护重大任务，协调解决河长制实施和河湖管理保护中的重大问题；
（三）督导本级河长、河长制责任单位和下一级总河长履行职责；
（四）对管辖区域内的河湖开展巡查调研；
（五）落实上一级总河长决策和交办事项；
（六）国家、省规定的其他职责。
副总河长协助总河长做好河长制工作的实施和河湖管理保护工作。
分项义务 · 「各级总河长主要履行下列职责：」
-/
def check_57a5cf561ff8_12 := review .obligation 6
theorem rule_57a5cf561ff8_12 (xs : List Item) :
    check_57a5cf561ff8_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_57a5cf561ff8_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_57a5cf561ff8_12 (List.replicate 6 .yes) = .clear := by decide
example : check_57a5cf561ff8_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_57a5cf561ff8_12 (List.replicate 5 .no) = .wrongCount := by decide

/- 《连云港市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08511e8823851
原文
第十三条　市、县（区）级河长主要履行下列职责：
（一）组织协调和监督落实责任河湖的管理保护工作；
（二）协调解决责任河湖管理保护中的重大问题；
（三）审定并组织实施责任河湖“一河一策”方案，协调和督促相关部门制定和实施责任河湖管理保护规划；
（四）明确跨行政区域河湖管理保护责任，协调河湖上下游、左右岸实行联防联控；
（五）对责任河湖开展巡查调研；
（六）组织对本级河长制责任单位和下一级河长履职情况进行督导；
（七）落实上一级河长和本级总河长交办的事项；
（八）国家、省规定的其他职责。
分项义务 · 「市、县（区）级河长主要履行下列职责：」
-/
def check_57a5cf561ff8_13 := review .obligation 8
theorem rule_57a5cf561ff8_13 (xs : List Item) :
    check_57a5cf561ff8_13 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_57a5cf561ff8_13 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_57a5cf561ff8_13 (List.replicate 8 .yes) = .clear := by decide
example : check_57a5cf561ff8_13 (List.replicate 8 .unknown) = .pending := by decide
example : check_57a5cf561ff8_13 (List.replicate 7 .no) = .wrongCount := by decide

/- 《连云港市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08511e8823851
原文
第十四条　乡镇（街道）级河长主要履行下列职责：
（一）组织协调和监督落实责任河湖的管理保护工作；
（二）对责任河湖开展经常性巡查，对巡查发现的问题组织整改，对超出职责范围无权处理的问题及时向上一级河长或者河长制工作办公室、河长制责任单位报告；
（三）组织开展责任河湖日常管护和保洁工作，配合上一级河长、责任单位开展清理整治或者执法行动；
（四）监督指导本级相关部门履行职责；
（五）落实本级总河长和上一级河长交办的事项；
（六）国家、省规定的其他职责。
分项义务 · 「乡镇（街道）级河长主要履行下列职责：」
-/
def check_57a5cf561ff8_14 := review .obligation 6
theorem rule_57a5cf561ff8_14 (xs : List Item) :
    check_57a5cf561ff8_14 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_57a5cf561ff8_14 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_57a5cf561ff8_14 (List.replicate 6 .yes) = .clear := by decide
example : check_57a5cf561ff8_14 (List.replicate 6 .unknown) = .pending := by decide
example : check_57a5cf561ff8_14 (List.replicate 5 .no) = .wrongCount := by decide

/- 《连云港市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08511e8823851
原文
第十五条　各级河长制工作办公室主要履行下列职责：
（一）承担本行政区域河长制工作的组织协调、督查指导、表彰奖励以及社会监督等工作；
（二）组织编制“一河一策”方案，建立和维护“一河一档”，填报和完善河长制信息系统；
（三）落实上一级河长制工作办公室、本级总河长、河长交办事项和下一级河长上报事项，督促有关部门落实工作任务；
（四）组织拟定河长制工作制度、年度工作任务并推动落实；
（五）组织开展河长制宣传、教育、培训工作；
（六）组织召开河长制工作推进会；
（七）协助本级总河长、副总河长、河长做好日常履职工作；
（八）国家、省规定的其他职责。
分项义务 · 「各级河长制工作办公室主要履行下列职责：」
-/
def check_57a5cf561ff8_15 := review .obligation 8
theorem rule_57a5cf561ff8_15 (xs : List Item) :
    check_57a5cf561ff8_15 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_57a5cf561ff8_15 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_57a5cf561ff8_15 (List.replicate 8 .yes) = .clear := by decide
example : check_57a5cf561ff8_15 (List.replicate 8 .unknown) = .pending := by decide
example : check_57a5cf561ff8_15 (List.replicate 7 .no) = .wrongCount := by decide

/- 《连云港市海岛保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cad1f8b444221
原文
第十二条　无居民海岛保护和利用规划应当包括下列内容：
（一）海岛的地形、地貌和需要保护的野生动植物、自然资源及景观；
（二）海岛的用途和环境承载力；
（三）海岛各区域、岸线和周边海域的使用性质及界线；
（四）航道、码头（驳岸）、电力、通讯等基础设施；
（五）开发利用活动中需要采取的保护措施。
分项义务 · 「无居民海岛保护和利用规划应当包括下列内容：」
-/
def check_6cff3ba4926c_12 := review .obligation 5
theorem rule_6cff3ba4926c_12 (xs : List Item) :
    check_6cff3ba4926c_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_6cff3ba4926c_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_6cff3ba4926c_12 (List.replicate 5 .yes) = .clear := by decide
example : check_6cff3ba4926c_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_6cff3ba4926c_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《连云港市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dff9fb1943cc
原文
第二十五条　投资经营主体在海洋牧场海域内从事渔业生产和休闲渔业等经营活动时，应当履行下列义务：
（一）从事海水养殖的，应当科学确定养殖密度，合理投饵，防止造成海洋环境的污染；
（二）从事渔业捕捞的，应当遵守捕捞量低于渔业资源增长量的原则，采取渔具准入、捕捞限额等管理措施；
（三）从事垂钓、体验式捕捞等休闲渔业活动的，应当防止破坏渔业资源和生态环境；
（四）法律、法规规定的其他义务。
分项义务 · 「投资经营主体在海洋牧场海域内从事渔业生产和休闲渔业等经营活动时，应当履行下列义务：」
-/
def check_a6b684cc7f61_25 := review .obligation 4
theorem rule_a6b684cc7f61_25 (xs : List Item) :
    check_a6b684cc7f61_25 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_a6b684cc7f61_25 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_a6b684cc7f61_25 (List.replicate 4 .yes) = .clear := by decide
example : check_a6b684cc7f61_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_a6b684cc7f61_25 (List.replicate 3 .no) = .wrongCount := by decide

/- 《连云港市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b869f206874
原文
第四条　消防救援机构按照国家和省有关规定依法履行下列职责：
（一）负责所属国家综合性消防救援队伍建设、管理和指挥调度；
（二）按照规定负责政府专职消防救援队伍人员管理、力量调度、现场指挥和执勤训练，对单位专职消防队和志愿消防队进行业务指导；
（三）组织开展城乡综合性消防救援，按照规定参与森林、内河火灾扑救和抢险救援、特种灾害事故救援；
（四）承担消防监督管理职责，组织开展火灾预防、消防监督执法、消防宣传教育以及火灾事故调查处理相关工作；
（五）法律、法规、规章规定的其他工作职责。
分项义务 · 「消防救援机构按照国家和省有关规定依法履行下列职责：」
-/
def check_e341f0e8bb79_4 := review .obligation 5
theorem rule_e341f0e8bb79_4 (xs : List Item) :
    check_e341f0e8bb79_4 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_e341f0e8bb79_4 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_e341f0e8bb79_4 (List.replicate 5 .yes) = .clear := by decide
example : check_e341f0e8bb79_4 (List.replicate 5 .unknown) = .pending := by decide
example : check_e341f0e8bb79_4 (List.replicate 4 .no) = .wrongCount := by decide

/- 《连云港市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b869f206874
原文
第五条　住房和城乡建设部门按照国家和省有关规定依法履行下列职责：
（一）对特殊建设工程进行消防设计审查和消防验收，对其他建设工程进行消防验收备案和抽查；
（二）参与建设工程火灾事故调查处理；
（三）监督、指导消防审验技术服务活动；
（四）依法处理违反建设工程消防设计审查、消防验收、备案管理和违法从事消防审验技术服务的行为；
（五）指导、督促物业服务人按照有关规定和合同约定做好建（构）筑物共用消防设施的维护管理工作，督促物业服务人依法依约开展消防安全管理服务工作；
（六）法律、法规、规章规定的其他消防工作职责。
分项义务 · 「住房和城乡建设部门按照国家和省有关规定依法履行下列职责：」
-/
def check_e341f0e8bb79_5 := review .obligation 6
theorem rule_e341f0e8bb79_5 (xs : List Item) :
    check_e341f0e8bb79_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_e341f0e8bb79_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_e341f0e8bb79_5 (List.replicate 6 .yes) = .clear := by decide
example : check_e341f0e8bb79_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_e341f0e8bb79_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《连云港市滨海湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b389e6e2f
原文
第二条　在本市行政区域内从事滨海湿地的保护、修复、利用和管理等活动，适用本条例。
地域和事项 · 「在本市行政区域内从事滨海湿地的保护、修复、利用和管理等活动，适用本条例。」
-/
def domain_d34e704fd617_2 : Domain := ⟨"江苏省", "连云港市", "从事滨海湿地的保护、修复、利用和管理等活动", false⟩
def check_d34e704fd617_2 := route domain_d34e704fd617_2
theorem rule_d34e704fd617_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d34e704fd617_2 p c fact other = .included ↔ territory domain_d34e704fd617_2 p c ∧
    fact domain_d34e704fd617_2.subject = .yes ∧ (domain_d34e704fd617_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d34e704fd617_2 p c fact other
example : check_d34e704fd617_2 "江苏省" "连云港市" (fun _ => .yes) .no = .included := by decide
example : check_d34e704fd617_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d34e704fd617_2 "江苏省" "连云港市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《连云港市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b8171356847
原文
第五条　市、县（区）卫生健康部门负责监督管理本辖区的献血工作，履行下列职责：
（一）制定献血、医疗临床用血等有关管理制度；
（二）组织协调相关部门开展献血工作；
（三）普及血液知识、开展献血宣传；
（四）法律、法规规定的其他职责。
分项义务 · 「市、县（区）卫生健康部门负责监督管理本辖区的献血工作，履行下列职责：」
-/
def check_2a7c3c549887_5 := review .obligation 4
theorem rule_2a7c3c549887_5 (xs : List Item) :
    check_2a7c3c549887_5 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_2a7c3c549887_5 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_2a7c3c549887_5 (List.replicate 4 .yes) = .clear := by decide
example : check_2a7c3c549887_5 (List.replicate 4 .unknown) = .pending := by decide
example : check_2a7c3c549887_5 (List.replicate 3 .no) = .wrongCount := by decide

/- 《连云港市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b8171356847
原文
第十九条　血站应当履行下列职责：
（一）优化献血流程，改善献血环境，为无偿献血者提供安全、卫生、便利的条件和良好的服务；
（二）在规定范围内开展献血者的招募、血液的采集与制备、临床用血供应以及医疗临床用血的业务指导等工作；
（三）承担供血区域范围内血液储存的质量控制；
（四）法律、法规规定的其他职责。
分项义务 · 「血站应当履行下列职责：」
-/
def check_2a7c3c549887_19 := review .obligation 4
theorem rule_2a7c3c549887_19 (xs : List Item) :
    check_2a7c3c549887_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_2a7c3c549887_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_2a7c3c549887_19 (List.replicate 4 .yes) = .clear := by decide
example : check_2a7c3c549887_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_2a7c3c549887_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《连云港市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0851184c811e7
原文
第二条　本市行政区域内生活垃圾的源头减量，分类投放、收集、运输、处理，以及相关监督管理活动，适用本条例。
本条例所称生活垃圾，是指日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物。
地域和事项 · 「本市行政区域内生活垃圾的源头减量，分类投放、收集、运输、处理，以及相关监督管理活动，适用本条例。」
-/
def domain_27144837d422_2 : Domain := ⟨"江苏省", "连云港市", "生活垃圾的源头减量，分类投放、收集、运输、处理，以及相关监督管理活动", false⟩
def check_27144837d422_2 := route domain_27144837d422_2
theorem rule_27144837d422_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_27144837d422_2 p c fact other = .included ↔ territory domain_27144837d422_2 p c ∧
    fact domain_27144837d422_2.subject = .yes ∧ (domain_27144837d422_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_27144837d422_2 p c fact other
example : check_27144837d422_2 "江苏省" "连云港市" (fun _ => .yes) .no = .included := by decide
example : check_27144837d422_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_27144837d422_2 "江苏省" "连云港市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《连云港市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0851184c811e7
原文
第十八条　管理责任人应当履行下列义务：
（一）建立责任区生活垃圾分类投放日常管理制度，并公告不同类别生活垃圾的投放时间、地点、方式等；
（二）规范设置分类投放点，配置分类收集容器，并保障生活垃圾分类设施的正常使用，及时维护、更换；
（三）指导、监督责任区生活垃圾分类投放，按照规定将收集容器分类归集到垃圾房或者收集容器归集点；
（四）不得将已分类的生活垃圾混合归集；
（五）及时制止将已分类的生活垃圾混合的行为；
（六）将已分类的生活垃圾移交给有相应条件的单位收集、运输；
（七）对生活垃圾分类设施及时进行卫生清洁和消毒，防止污染环境；
（八）开展生活垃圾分类知识宣传，张贴宣传生活垃圾分类标准、指南、方法的图文资料等；
（九）法律、法规规定的其他义务。
管理责任人按照规定履行职责的，有关单位和个人应当予以配合。
管理责任人可以通过奖励、积分等方式，促进单位和个人开展生活垃圾源头减量和分类投放。
分项义务 · 「管理责任人应当履行下列义务：」
-/
def check_27144837d422_18 := review .obligation 9
theorem rule_27144837d422_18 (xs : List Item) :
    check_27144837d422_18 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_27144837d422_18 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_27144837d422_18 (List.replicate 9 .yes) = .clear := by decide
example : check_27144837d422_18 (List.replicate 9 .unknown) = .pending := by decide
example : check_27144837d422_18 (List.replicate 8 .no) = .wrongCount := by decide

/- 《连云港市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f902c17f1c67
原文
第二条　本市行政区域内电梯的生产（包括制造、安装、改造、修理）、销售、使用、维护保养、检验、检测、监督管理和应急处置等活动，适用本条例。
本条例所称电梯包括乘客电梯、载货电梯、自动扶梯、自动人行道等，具体范围按照国务院批准的特种设备目录确定。
个人或者单个家庭自用电梯改作公共使用的，适用本条例。
地域和事项 · 「本市行政区域内电梯的生产（包括制造、安装、改造、修理）、销售、使用、维护保养、检验、检测、监督管理和应急处置等活动，适用本条例。」
-/
def domain_27f5de6fba15_2 : Domain := ⟨"江苏省", "连云港市", "电梯的生产（包括制造、安装、改造、修理）、销售、使用、维护保养、检验、检测、监督管理和应急处置等活动", false⟩
def check_27f5de6fba15_2 := route domain_27f5de6fba15_2
theorem rule_27f5de6fba15_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_27f5de6fba15_2 p c fact other = .included ↔ territory domain_27f5de6fba15_2 p c ∧
    fact domain_27f5de6fba15_2.subject = .yes ∧ (domain_27f5de6fba15_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_27f5de6fba15_2 p c fact other
example : check_27f5de6fba15_2 "江苏省" "连云港市" (fun _ => .yes) .no = .included := by decide
example : check_27f5de6fba15_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_27f5de6fba15_2 "江苏省" "连云港市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《连云港市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a29bb927d32
原文
第二条　本市行政区域内知识产权创造、运用、保护以及服务、管理等相关活动，适用本条例。
本条例所称知识产权，是指权利人依法就作品、发明、实用新型、外观设计、商标、地理标志、商业秘密、集成电路布图设计、植物新品种以及法律规定的其他客体享有的专有权利。
地域和事项 · 「本市行政区域内知识产权创造、运用、保护以及服务、管理等相关活动，适用本条例。」
-/
def domain_6a915530506b_2 : Domain := ⟨"江苏省", "连云港市", "知识产权创造、运用、保护以及服务、管理等相关活动", false⟩
def check_6a915530506b_2 := route domain_6a915530506b_2
theorem rule_6a915530506b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6a915530506b_2 p c fact other = .included ↔ territory domain_6a915530506b_2 p c ∧
    fact domain_6a915530506b_2.subject = .yes ∧ (domain_6a915530506b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6a915530506b_2 p c fact other
example : check_6a915530506b_2 "江苏省" "连云港市" (fun _ => .yes) .no = .included := by decide
example : check_6a915530506b_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6a915530506b_2 "江苏省" "连云港市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
