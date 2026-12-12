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

/- 《马鞍山优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcfeb47d3469
原文
第二条　本条例适用于本市行政区域内优化营商环境工作。
地域和事项 · 「本条例适用于本市行政区域内优化营商环境工作。」
-/
def domain_1135e221887c_2 : Domain := ⟨"安徽省", "马鞍山市", "优化营商环境工作", false⟩
def check_1135e221887c_2 := route domain_1135e221887c_2
theorem rule_1135e221887c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1135e221887c_2 p c fact other = .included ↔ territory domain_1135e221887c_2 p c ∧
    fact domain_1135e221887c_2.subject = .yes ∧ (domain_1135e221887c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1135e221887c_2 p c fact other
example : check_1135e221887c_2 "安徽省" "马鞍山市" (fun _ => .yes) .no = .included := by decide
example : check_1135e221887c_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1135e221887c_2 "安徽省" "马鞍山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《马鞍山市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd823883652cd
原文
第二条　本条例适用于本市行政区域内的乡村旅游发展、保障及其监督管理等工作。
地域和事项 · 「本条例适用于本市行政区域内的乡村旅游发展、保障及其监督管理等工作。」
-/
def domain_d7957285c5c0_2 : Domain := ⟨"安徽省", "马鞍山市", "的乡村旅游发展、保障及其监督管理等工作", false⟩
def check_d7957285c5c0_2 := route domain_d7957285c5c0_2
theorem rule_d7957285c5c0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d7957285c5c0_2 p c fact other = .included ↔ territory domain_d7957285c5c0_2 p c ∧
    fact domain_d7957285c5c0_2.subject = .yes ∧ (domain_d7957285c5c0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d7957285c5c0_2 p c fact other
example : check_d7957285c5c0_2 "安徽省" "马鞍山市" (fun _ => .yes) .no = .included := by decide
example : check_d7957285c5c0_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d7957285c5c0_2 "安徽省" "马鞍山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《马鞍山市健康影响评估条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a272f1635e3
原文
第二条　本条例适用于本市行政区域内的健康影响评估工作。
地域和事项 · 「本条例适用于本市行政区域内的健康影响评估工作。」
-/
def domain_7ec458a6a509_2 : Domain := ⟨"安徽省", "马鞍山市", "的健康影响评估工作", false⟩
def check_7ec458a6a509_2 := route domain_7ec458a6a509_2
theorem rule_7ec458a6a509_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7ec458a6a509_2 p c fact other = .included ↔ territory domain_7ec458a6a509_2 p c ∧
    fact domain_7ec458a6a509_2.subject = .yes ∧ (domain_7ec458a6a509_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7ec458a6a509_2 p c fact other
example : check_7ec458a6a509_2 "安徽省" "马鞍山市" (fun _ => .yes) .no = .included := by decide
example : check_7ec458a6a509_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7ec458a6a509_2 "安徽省" "马鞍山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《马鞍山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fb4bb4b31f6
原文
第十六条　养犬人饲养犬只，应当遵守下列规定：
（一）不得占用楼顶、楼道、公共场地等业主共有部位饲养犬只；
（二）不得影响他人正常生活，犬吠影响他人时，应当采取有效措施予以制止；
（三）不得放任犬只恐吓他人或者驱使犬只伤害他人；
（四）不得影响环境卫生；
（五）不得虐待、遗弃饲养的犬只；
（六）不得随意抛弃犬只尸体，应当按照规定对犬只尸体进行无害化处理，或者交有关部门进行无害化处理。
分项义务 · 「养犬人饲养犬只，应当遵守下列规定：」
-/
def check_816d71ce1a18_16 := review .obligation 6
theorem rule_816d71ce1a18_16 (xs : List Item) :
    check_816d71ce1a18_16 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_816d71ce1a18_16 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_816d71ce1a18_16 (List.replicate 6 .yes) = .clear := by decide
example : check_816d71ce1a18_16 (List.replicate 6 .unknown) = .pending := by decide
example : check_816d71ce1a18_16 (List.replicate 5 .no) = .wrongCount := by decide

/- 《马鞍山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fb4bb4b31f6
原文
第二十条　养犬人携带犬只外出的，应当遵守下列规定：
（一）为犬只挂犬牌；
（二）由完全民事行为能力人束一点五米以内的犬绳牵领，并主动避让他人；
（三）重点管理区内，乘坐电梯、上下楼梯时，应当采取怀抱、装入犬袋犬笼或者戴犬嘴套等措施防止伤害他人，并错开高峰时间；
（四）重点管理区内，即时清除犬只粪便。
单位饲养的烈性犬只、大型犬只不得离开护卫场所；因免疫、诊疗等原因确需离开护卫场所的，应当装入犬袋犬笼。
分项义务 · 「养犬人携带犬只外出的，应当遵守下列规定：」
-/
def check_816d71ce1a18_20 := review .obligation 4
theorem rule_816d71ce1a18_20 (xs : List Item) :
    check_816d71ce1a18_20 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_816d71ce1a18_20 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_816d71ce1a18_20 (List.replicate 4 .yes) = .clear := by decide
example : check_816d71ce1a18_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_816d71ce1a18_20 (List.replicate 3 .no) = .wrongCount := by decide

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文
第二条　本条例适用于本市行政区域内养老服务及其监督管理工作。
本条例所称养老服务，是指在家庭成员承担赡养、扶养义务的基础上，由政府和社会为老年人提供的生活照料、家政服务、健康管理、康复护理、安宁疗护、精神慰藉、文体娱乐以及紧急救援等服务。
地域和事项 · 「本条例适用于本市行政区域内养老服务及其监督管理工作。」
-/
def domain_9fdd23174186_2 : Domain := ⟨"安徽省", "马鞍山市", "养老服务及其监督管理工作", false⟩
def check_9fdd23174186_2 := route domain_9fdd23174186_2
theorem rule_9fdd23174186_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9fdd23174186_2 p c fact other = .included ↔ territory domain_9fdd23174186_2 p c ∧
    fact domain_9fdd23174186_2.subject = .yes ∧ (domain_9fdd23174186_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9fdd23174186_2 p c fact other
example : check_9fdd23174186_2 "安徽省" "马鞍山市" (fun _ => .yes) .no = .included := by decide
example : check_9fdd23174186_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9fdd23174186_2 "安徽省" "马鞍山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《马鞍山市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ac0a44d07
原文
第二条　本条例适用于本市行政区域内的城市更新及其监督管理工作。
本条例所称城市更新，是指对城市空间形态与城市功能的优化调整和持续完善，具体包括：
（一）既有建筑改造利用；
（二）城镇老旧小区整治改造；
（三）完整社区建设；
（四）老旧街区、厂区和城中村等更新改造；
（五）城市功能完善；
（六）城市基础设施建设改造；
（七）城市生态系统修复；
（八）城市历史文化保护传承；
（九）国家和省、市确定的其他城市更新活动。
地域和事项 · 「本条例适用于本市行政区域内的城市更新及其监督管理工作。」
-/
def domain_3c89a3d34a41_2 : Domain := ⟨"安徽省", "马鞍山市", "的城市更新及其监督管理工作", false⟩
def check_3c89a3d34a41_2 := route domain_3c89a3d34a41_2
theorem rule_3c89a3d34a41_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3c89a3d34a41_2 p c fact other = .included ↔ territory domain_3c89a3d34a41_2 p c ∧
    fact domain_3c89a3d34a41_2.subject = .yes ∧ (domain_3c89a3d34a41_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3c89a3d34a41_2 p c fact other
example : check_3c89a3d34a41_2 "安徽省" "马鞍山市" (fun _ => .yes) .no = .included := by decide
example : check_3c89a3d34a41_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3c89a3d34a41_2 "安徽省" "马鞍山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《马鞍山市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ac0a44d07
原文
第四条　城市更新应当遵守下列要求：
（一）坚持“留改拆”并举、以保留利用提升为主，鼓励小规模、渐进式有机更新，发挥既有建筑功能价值；
（二）以功能复合、土地和建筑物利用效率提升为重点，推动连片更新，合理配置产业服务设施，推进生产生活用地提质增效；
（三）加强对具有城市历史文化价值的建筑、街巷、厂区、矿区等的保护、利用，延续城市记忆，传承历史文化，彰显地域文化特色；
（四）推进城市生态空间修复和环境治理，以建设“十五分钟社区生活圈”为重点，拓展公共空间，完善公共服务体系，提升城市宜居水平；
（五）统筹地上地下空间一体化、集约化提升改造，提高城市空间资源利用效率；
（六）落实绿色发展要求，开展既有建筑节能绿色改造，提升建筑能效水平；
（七）推广先进建筑技术、材料以及设备，支持数字技术创新与集成应用，提升城市建设智慧化水平；
（八）统筹发展与安全，落实海绵城市、韧性城市建设要求，提高城市防涝、防洪等能力，推进新型城市基础设施建设；
（九）国家和省、市规定的其他要求。
分项义务 · 「城市更新应当遵守下列要求：」
-/
def check_3c89a3d34a41_4 := review .obligation 9
theorem rule_3c89a3d34a41_4 (xs : List Item) :
    check_3c89a3d34a41_4 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_3c89a3d34a41_4 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_3c89a3d34a41_4 (List.replicate 9 .yes) = .clear := by decide
example : check_3c89a3d34a41_4 (List.replicate 9 .unknown) = .pending := by decide
example : check_3c89a3d34a41_4 (List.replicate 8 .no) = .wrongCount := by decide

/- 《马鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e754a60073
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作。
本条例所称文明行为，是指遵守宪法和法律、法规规定，符合社会主义道德要求，体现社会主义核心价值观，维护公序良俗、引领社会风尚、推动社会进步的行为。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作。」
-/
def domain_7a374cbff06e_2 : Domain := ⟨"安徽省", "马鞍山市", "的文明行为促进工作", false⟩
def check_7a374cbff06e_2 := route domain_7a374cbff06e_2
theorem rule_7a374cbff06e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7a374cbff06e_2 p c fact other = .included ↔ territory domain_7a374cbff06e_2 p c ∧
    fact domain_7a374cbff06e_2.subject = .yes ∧ (domain_7a374cbff06e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7a374cbff06e_2 p c fact other
example : check_7a374cbff06e_2 "安徽省" "马鞍山市" (fun _ => .yes) .no = .included := by decide
example : check_7a374cbff06e_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7a374cbff06e_2 "安徽省" "马鞍山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《马鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e754a60073
原文
第十八条　驾驶非机动车时，不得有下列行为：
（一）闯红灯、违反规定逆向行驶；
（二）违反规定在机动车道行驶、滞留；
（三）手持使用通讯工具；
（四）违反规定载人载物。
驾驶非机动车行经没有交通信号的交叉路口或者人行横道时，应当主动避让行人。
电动自行车不得违反规定加装车篷。
使用互联网租赁自行车、电动自行车应当规范停放，不得影响通行或者市容市貌。互联网租赁自行车、电动自行车运营企业应当加强车辆停放管理，及时整理随意停放、影响通行或者市容市貌的车辆。
分项禁止 · 「驾驶非机动车时，不得有下列行为：」
-/
def check_7a374cbff06e_18 := review .prohibition 4
theorem rule_7a374cbff06e_18 (xs : List Item) :
    check_7a374cbff06e_18 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_7a374cbff06e_18 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_7a374cbff06e_18 (List.replicate 4 .no) = .clear := by decide
example : check_7a374cbff06e_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_7a374cbff06e_18 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《马鞍山市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c3fec3a540f
原文
第二条　本条例适用于本市行政区域内文物保护、利用和监督管理及其相关活动。
地域和事项 · 「本条例适用于本市行政区域内文物保护、利用和监督管理及其相关活动。」
-/
def domain_ca0e308ea003_2 : Domain := ⟨"安徽省", "马鞍山市", "文物保护、利用和监督管理及其相关活动", false⟩
def check_ca0e308ea003_2 := route domain_ca0e308ea003_2
theorem rule_ca0e308ea003_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ca0e308ea003_2 p c fact other = .included ↔ territory domain_ca0e308ea003_2 p c ∧
    fact domain_ca0e308ea003_2.subject = .yes ∧ (domain_ca0e308ea003_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ca0e308ea003_2 p c fact other
example : check_ca0e308ea003_2 "安徽省" "马鞍山市" (fun _ => .yes) .no = .included := by decide
example : check_ca0e308ea003_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ca0e308ea003_2 "安徽省" "马鞍山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《马鞍山市气象灾害防御规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1eaab665c8
原文
第二条　本市行政区域内的气象灾害防御活动，适用本规定。
地域和事项 · 「本市行政区域内的气象灾害防御活动，适用本规定。」
-/
def domain_b17968234f49_2 : Domain := ⟨"安徽省", "马鞍山市", "的气象灾害防御活动", false⟩
def check_b17968234f49_2 := route domain_b17968234f49_2
theorem rule_b17968234f49_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b17968234f49_2 p c fact other = .included ↔ territory domain_b17968234f49_2 p c ∧
    fact domain_b17968234f49_2.subject = .yes ∧ (domain_b17968234f49_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b17968234f49_2 p c fact other
example : check_b17968234f49_2 "安徽省" "马鞍山市" (fun _ => .yes) .no = .included := by decide
example : check_b17968234f49_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b17968234f49_2 "安徽省" "马鞍山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《马鞍山市气象灾害防御规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1eaab665c8
原文
第八条　气象灾害防御重点单位应当遵守下列规定：
（一）制定、完善本单位应对气象灾害的应急预案，明确气象灾害防御责任人及其职责；
（二）确定气象灾害防御重点部位，设置安全警示标志，定期巡查；
（三）配备必要的救援装备，并根据需要组建救援抢险队伍；
（四）开展气象灾害防御培训，定期组织应急演练，及时传播气象灾害预警及防御等信息；
（五）法律、法规规定的其他气象灾害防御职责。
分项义务 · 「气象灾害防御重点单位应当遵守下列规定：」
-/
def check_b17968234f49_8 := review .obligation 5
theorem rule_b17968234f49_8 (xs : List Item) :
    check_b17968234f49_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b17968234f49_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b17968234f49_8 (List.replicate 5 .yes) = .clear := by decide
example : check_b17968234f49_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_b17968234f49_8 (List.replicate 4 .no) = .wrongCount := by decide

/- 《马鞍山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8490d15f411e
原文
第二条　本条例适用于本市行政区域内的海绵城市建设管理活动。
地域和事项 · 「本条例适用于本市行政区域内的海绵城市建设管理活动。」
-/
def domain_b3a2da714978_2 : Domain := ⟨"安徽省", "马鞍山市", "的海绵城市建设管理活动", false⟩
def check_b3a2da714978_2 := route domain_b3a2da714978_2
theorem rule_b3a2da714978_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b3a2da714978_2 p c fact other = .included ↔ territory domain_b3a2da714978_2 p c ∧
    fact domain_b3a2da714978_2.subject = .yes ∧ (domain_b3a2da714978_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b3a2da714978_2 p c fact other
example : check_b3a2da714978_2 "安徽省" "马鞍山市" (fun _ => .yes) .no = .included := by decide
example : check_b3a2da714978_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b3a2da714978_2 "安徽省" "马鞍山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《马鞍山市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bcfa7e90277
原文
第二条　本条例适用于本市行政区域内烟花爆竹的禁止燃放及其相关监督管理工作。
地域和事项 · 「本条例适用于本市行政区域内烟花爆竹的禁止燃放及其相关监督管理工作。」
-/
def domain_84c167969dd8_2 : Domain := ⟨"安徽省", "马鞍山市", "烟花爆竹的禁止燃放及其相关监督管理工作", false⟩
def check_84c167969dd8_2 := route domain_84c167969dd8_2
theorem rule_84c167969dd8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_84c167969dd8_2 p c fact other = .included ↔ territory domain_84c167969dd8_2 p c ∧
    fact domain_84c167969dd8_2.subject = .yes ∧ (domain_84c167969dd8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_84c167969dd8_2 p c fact other
example : check_84c167969dd8_2 "安徽省" "马鞍山市" (fun _ => .yes) .no = .included := by decide
example : check_84c167969dd8_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_84c167969dd8_2 "安徽省" "马鞍山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《马鞍山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187efdd3efe7640
原文
第十七条　物业服务企业作为电梯使用单位的，还应当遵守下列规定：
（一）电梯发生故障影响正常使用，或者经检验检测存在事故隐患的，及时向电梯所有权人或者业主委员会报告；
（二）在物业管理区域的显著位置及时公开电梯更新、重大修理、改造、动用维修资金等重大事项相关信息。
分项义务 · 「物业服务企业作为电梯使用单位的，还应当遵守下列规定：」
-/
def check_65c545c4f346_17 := review .obligation 2
theorem rule_65c545c4f346_17 (xs : List Item) :
    check_65c545c4f346_17 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_65c545c4f346_17 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_65c545c4f346_17 (List.replicate 2 .yes) = .clear := by decide
example : check_65c545c4f346_17 (List.replicate 2 .unknown) = .pending := by decide
example : check_65c545c4f346_17 (List.replicate 1 .no) = .wrongCount := by decide

/- 《马鞍山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187efdd3efe7640
原文
第十八条　使用电梯应当遵守电梯安全注意事项，服从电梯使用单位的管理，禁止下列行为：
（一）使用明示停止使用的电梯；
（二）强行开启或者阻挡关闭电梯层门、轿厢门；
（三）在电梯轿厢内打闹、蹦跳，使用明火、吸烟或者在运行的自动扶梯、自动人行道上攀爬、逆行；
（四）将电动自行车、摩托车、三轮车带入载人电梯；
（五）携带易燃易爆物品、危险物质或者其他可能影响电梯安全的物品；
（六）在电梯轿厢内遗撒垃圾、杂物；
（七）非紧急状态下使用紧急停止装置；
（八）拆除、损坏电梯零部件、附属设施和标志；
（九）其他影响电梯安全运行的行为。
监护人应当履行对被监护人安全乘用电梯的监护义务。
分项禁止 · 「使用电梯应当遵守电梯安全注意事项，服从电梯使用单位的管理，禁止下列行为：」
-/
def check_65c545c4f346_18 := review .prohibition 9
theorem rule_65c545c4f346_18 (xs : List Item) :
    check_65c545c4f346_18 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_65c545c4f346_18 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_65c545c4f346_18 (List.replicate 9 .no) = .clear := by decide
example : check_65c545c4f346_18 (List.replicate 9 .unknown) = .pending := by decide
example : check_65c545c4f346_18 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《马鞍山市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f5200616370c9
原文
第二条　本条例适用于本市行政区域内的院前医疗急救相关活动及其监督管理。
本条例所称院前医疗急救，是指由市紧急救援中心、急救网络医院、急救站按照统一指挥调度，在患者送达接诊医疗机构救治前，以现场抢救、转运途中紧急救治和医疗监护为主的医疗活动。
地域和事项 · 「本条例适用于本市行政区域内的院前医疗急救相关活动及其监督管理。」
-/
def domain_c13008f716c7_2 : Domain := ⟨"安徽省", "马鞍山市", "的院前医疗急救相关活动及其监督管理", false⟩
def check_c13008f716c7_2 := route domain_c13008f716c7_2
theorem rule_c13008f716c7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c13008f716c7_2 p c fact other = .included ↔ territory domain_c13008f716c7_2 p c ∧
    fact domain_c13008f716c7_2.subject = .yes ∧ (domain_c13008f716c7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c13008f716c7_2 p c fact other
example : check_c13008f716c7_2 "安徽省" "马鞍山市" (fun _ => .yes) .no = .included := by decide
example : check_c13008f716c7_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c13008f716c7_2 "安徽省" "马鞍山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《马鞍山市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f5200616370c9
原文
第八条　市紧急救援中心履行下列职责：
（一）负责全市院前医疗急救工作的业务指导以及质量控制；
（二）负责全市“120”急救电话的集中受理和院前医疗急救任务统一调派；
（三）承担院前医疗急救信息化建设；
（四）参与重大活动医疗保障、突发公共事件的紧急医疗救援工作；
（五）制定本市院前医疗急救工作规范、质量控制标准以及相关管理制度；
（六）组织开展急救培训、演练和科研活动，宣传普及医疗急救知识，推广急救新技术；
（七）法律、法规规定的其他职责。
分项义务 · 「市紧急救援中心履行下列职责：」
-/
def check_c13008f716c7_8 := review .obligation 7
theorem rule_c13008f716c7_8 (xs : List Item) :
    check_c13008f716c7_8 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_c13008f716c7_8 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_c13008f716c7_8 (List.replicate 7 .yes) = .clear := by decide
example : check_c13008f716c7_8 (List.replicate 7 .unknown) = .pending := by decide
example : check_c13008f716c7_8 (List.replicate 6 .no) = .wrongCount := by decide

/- 《马鞍山市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd9146ee2
原文
第二条　本条例适用于本市行政区域内非物质文化遗产的保护、传承与利用等活动。
地域和事项 · 「本条例适用于本市行政区域内非物质文化遗产的保护、传承与利用等活动。」
-/
def domain_db93bfc20414_2 : Domain := ⟨"安徽省", "马鞍山市", "非物质文化遗产的保护、传承与利用等活动", false⟩
def check_db93bfc20414_2 := route domain_db93bfc20414_2
theorem rule_db93bfc20414_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_db93bfc20414_2 p c fact other = .included ↔ territory domain_db93bfc20414_2 p c ∧
    fact domain_db93bfc20414_2.subject = .yes ∧ (domain_db93bfc20414_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_db93bfc20414_2 p c fact other
example : check_db93bfc20414_2 "安徽省" "马鞍山市" (fun _ => .yes) .no = .included := by decide
example : check_db93bfc20414_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_db93bfc20414_2 "安徽省" "马鞍山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《马鞍山市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd9146ee2
原文
第十三条　传承人应当履行下列义务：
（一）开展传承活动，培养后继人才；
（二）收集、整理和保存相关的实物、资料；
（三）配合进行非物质文化遗产调查；
（四）参与非物质文化遗产公益性宣传；
（五）对政府给予的补助按照规定使用。
分项义务 · 「传承人应当履行下列义务：」
-/
def check_db93bfc20414_13 := review .obligation 5
theorem rule_db93bfc20414_13 (xs : List Item) :
    check_db93bfc20414_13 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_db93bfc20414_13 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_db93bfc20414_13 (List.replicate 5 .yes) = .clear := by decide
example : check_db93bfc20414_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_db93bfc20414_13 (List.replicate 4 .no) = .wrongCount := by decide

end LocalLaw.Supplement
