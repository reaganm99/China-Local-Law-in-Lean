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

/- 《泰安市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0
原文
第二条　在本市行政区域内从事供热规划、建设、经营、使用及相关管理活动，适用本条例。
地域和事项 · 「在本市行政区域内从事供热规划、建设、经营、使用及相关管理活动，适用本条例。」
-/
def domain_baf467034e26_2 : Domain := ⟨"山东省", "泰安市", "从事供热规划、建设、经营、使用及相关管理活动", false⟩
def check_baf467034e26_2 := route domain_baf467034e26_2
theorem rule_baf467034e26_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_baf467034e26_2 p c fact other = .included ↔ territory domain_baf467034e26_2 p c ∧
    fact domain_baf467034e26_2.subject = .yes ∧ (domain_baf467034e26_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_baf467034e26_2 p c fact other
example : check_baf467034e26_2 "山东省" "泰安市" (fun _ => .yes) .no = .included := by decide
example : check_baf467034e26_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_baf467034e26_2 "山东省" "泰安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《泰安市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186352f581d269e
原文
第二十五条　在公共停车场或者道路停车泊位停放车辆，应当遵守下列规定：
（一）遵守管理规定，服从管理人员指挥，按照交通标志和标线的指示行驶或者停放，不得占用消防车通道；
（二）不得故意损坏停车设施、设备；
（三）不得停放载有爆炸性、毒害性、放射性、腐蚀性等危险物质的车辆；
（四）非肢体残疾人驾驶或者乘坐的机动车不得占用无障碍停车位；
（五）按照规定标准缴纳停车服务费用；
（六）因突发事件、交通管制、应急抢险等需要车辆立即驶离的，应当驶离；
（七）法律、法规规定的其他事项。
分项义务 · 「在公共停车场或者道路停车泊位停放车辆，应当遵守下列规定：」
-/
def check_7604100afbcc_25 := review .obligation 7
theorem rule_7604100afbcc_25 (xs : List Item) :
    check_7604100afbcc_25 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_7604100afbcc_25 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_7604100afbcc_25 (List.replicate 7 .yes) = .clear := by decide
example : check_7604100afbcc_25 (List.replicate 7 .unknown) = .pending := by decide
example : check_7604100afbcc_25 (List.replicate 6 .no) = .wrongCount := by decide

/- 《泰安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c4509b8113b3
原文
第二十一条　携犬出户，应当遵守下列规定：
（一）在重点管理区内，为犬只佩戴犬牌；
（二）采取有效措施防止犬只随地便溺；
（三）使用不超过一点五米的牵引带（绳）等牵领，不得使用伸缩犬绳；
（四）避开市民出行高峰时段和人员密集区域，并主动避让路人，尤其是老年人、残疾人、妇女和儿童；
（五）乘坐电梯、出租车时，应当将犬只怀抱、装入犬笼（袋）或者为犬只戴犬嘴套，乘坐电梯应当避开高峰时段，乘坐出租车应当征得驾驶人同意；
（六）即时清除犬粪；
（七）不得由无民事行为能力人牵领；
（八）不得携带或者放任犬只进入饮用水水源保护区以及景区、公园、游园内的水域等水体内；
（九）法律、法规规定的其他事项。
分项义务 · 「携犬出户，应当遵守下列规定：」
-/
def check_c99f1a381330_21 := review .obligation 9
theorem rule_c99f1a381330_21 (xs : List Item) :
    check_c99f1a381330_21 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_c99f1a381330_21 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_c99f1a381330_21 (List.replicate 9 .yes) = .clear := by decide
example : check_c99f1a381330_21 (List.replicate 9 .unknown) = .pending := by decide
example : check_c99f1a381330_21 (List.replicate 8 .no) = .wrongCount := by decide

/- 《泰安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c4509b8113b3
原文
第三十一条　从事犬只养殖、销售、诊疗、美容、寄养、训练、展览、表演、比赛等经营活动的经营者，应当遵守下列规定：
（一）除免疫、诊疗、配种和交易外，不得随意将犬只带出经营场所；
（二）不得干扰他人正常生活，对干扰他人正常生活的犬吠，应当采取有效措施即时制止；
（三）定期消毒，不得污染环境；
（四）建立病死犬只处理台账和记录，并至少保存两年。
禁止在住宅小区、居民楼内或者占用道路、桥梁、公园、广场等公共场所从事前款中的犬只经营活动。
禁止在重点管理区和饮用水水源保护区内开办犬类养殖场。
分项义务 · 「从事犬只养殖、销售、诊疗、美容、寄养、训练、展览、表演、比赛等经营活动的经营者，应当遵守下列规定：」
-/
def check_c99f1a381330_31 := review .obligation 4
theorem rule_c99f1a381330_31 (xs : List Item) :
    check_c99f1a381330_31 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_c99f1a381330_31 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_c99f1a381330_31 (List.replicate 4 .yes) = .clear := by decide
example : check_c99f1a381330_31 (List.replicate 4 .unknown) = .pending := by decide
example : check_c99f1a381330_31 (List.replicate 3 .no) = .wrongCount := by decide

/- 《泰安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023f854047d3b
原文
第二条　本条例适用于本市行政区域内大气污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内大气污染防治及其监督管理活动。」
-/
def domain_0e8a7e200f7a_2 : Domain := ⟨"山东省", "泰安市", "大气污染防治及其监督管理活动", false⟩
def check_0e8a7e200f7a_2 := route domain_0e8a7e200f7a_2
theorem rule_0e8a7e200f7a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0e8a7e200f7a_2 p c fact other = .included ↔ territory domain_0e8a7e200f7a_2 p c ∧
    fact domain_0e8a7e200f7a_2.subject = .yes ∧ (domain_0e8a7e200f7a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0e8a7e200f7a_2 p c fact other
example : check_0e8a7e200f7a_2 "山东省" "泰安市" (fun _ => .yes) .no = .included := by decide
example : check_0e8a7e200f7a_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0e8a7e200f7a_2 "山东省" "泰安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《泰安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ff67fd5f91
原文
第二条　本条例适用于本市行政区域内大运河文化遗产的保护、传承和利用等工作。
本条例所称大运河文化遗产，包括：
（一）列入世界文化遗产名录的小汶河泰安段、戴村坝；
（二）会通河泰安段、戴庙闸、安山闸、堽城坝（闸）遗址、禹王庙、上泉古泉群；
（三）与大运河相关的腊山道教音乐、端鼓腔等非物质文化遗产；
（四）列入大运河文化遗产保护名录的其他文化遗产。
地域和事项 · 「本条例适用于本市行政区域内大运河文化遗产的保护、传承和利用等工作。」
-/
def domain_ac8b46ac042b_2 : Domain := ⟨"山东省", "泰安市", "大运河文化遗产的保护、传承和利用等工作", false⟩
def check_ac8b46ac042b_2 := route domain_ac8b46ac042b_2
theorem rule_ac8b46ac042b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ac8b46ac042b_2 p c fact other = .included ↔ territory domain_ac8b46ac042b_2 p c ∧
    fact domain_ac8b46ac042b_2.subject = .yes ∧ (domain_ac8b46ac042b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ac8b46ac042b_2 p c fact other
example : check_ac8b46ac042b_2 "山东省" "泰安市" (fun _ => .yes) .no = .included := by decide
example : check_ac8b46ac042b_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ac8b46ac042b_2 "山东省" "泰安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《泰安市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678
原文
第二条　本市行政区域内的居家和社区养老服务及其监督管理工作，适用本条例。
本条例所称居家和社区养老服务，是指以家庭为基础、城乡社区为依托、社会保障制度为支撑，由政府基本公共服务、企业事业单位和社会组织专业化服务、基层群众性自治组织互助服务和志愿者公益服务共同组成的养老服务。
主要包括以下内容：
（一）助餐、助浴、助洁、助行、代购代缴、短期托养、日间照料等基础生活服务；
（二）健康体检、健康教育、慢性病防护、上门巡诊、助医诊疗等医疗保健服务；
（三）康复训练、家庭病床、辅具适配、家庭陪护等康复护理服务；
（四）生活陪伴、关怀访视、心理咨询、情绪疏导等精神慰藉服务；
（五）文化娱乐、体育健身、休闲养生、特长培训等文体活动服务；
（六）法律咨询、法律援助、人民调解、公证服务、普法宣传等法律保障服务；
（七）安全指导、紧急救援、家庭监护等安全防范服务；
（八）节日庆典、适老改造、智慧家居、安宁疗护等特殊需求服务。
地域和事项 · 「本市行政区域内的居家和社区养老服务及其监督管理工作，适用本条例。」
-/
def domain_640fdb30557a_2 : Domain := ⟨"山东省", "泰安市", "的居家和社区养老服务及其监督管理工作", false⟩
def check_640fdb30557a_2 := route domain_640fdb30557a_2
theorem rule_640fdb30557a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_640fdb30557a_2 p c fact other = .included ↔ territory domain_640fdb30557a_2 p c ∧
    fact domain_640fdb30557a_2.subject = .yes ∧ (domain_640fdb30557a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_640fdb30557a_2 p c fact other
example : check_640fdb30557a_2 "山东省" "泰安市" (fun _ => .yes) .no = .included := by decide
example : check_640fdb30557a_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_640fdb30557a_2 "山东省" "泰安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《泰安市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d4d74c1f82
原文
第十五条　志愿者应当履行下列义务：
（一）遵守法律、法规，遵守志愿服务组织的章程和管理制度；
（二）维护志愿者和志愿服务组织的形象、声誉；
（三）保守志愿服务中接触到的国家秘密、商业秘密或者其他依法受到保护的信息；
（四）参与志愿服务组织安排的志愿服务活动时，服从志愿服务组织管理并接受必要的培训；
（五）履行志愿服务承诺，按照约定提供志愿服务，因故不能按照约定提供志愿服务的，应当及时告知志愿服务组织或者志愿服务对象；
（六）法律、法规规定的其他义务。
分项义务 · 「志愿者应当履行下列义务：」
-/
def check_bac16612ad55_15 := review .obligation 6
theorem rule_bac16612ad55_15 (xs : List Item) :
    check_bac16612ad55_15 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_bac16612ad55_15 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_bac16612ad55_15 (List.replicate 6 .yes) = .clear := by decide
example : check_bac16612ad55_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_bac16612ad55_15 (List.replicate 5 .no) = .wrongCount := by decide

/- 《泰安市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170373bc5054fa9
原文
第二条　本市行政区域内与设置户外广告设施和招牌有关的规划管理、设置规范、安全维护等管理及相关活动，适用本条例。
地域和事项 · 「本市行政区域内与设置户外广告设施和招牌有关的规划管理、设置规范、安全维护等管理及相关活动，适用本条例。」
-/
def domain_95b86cd61084_2 : Domain := ⟨"山东省", "泰安市", "与设置户外广告设施和招牌有关的规划管理、设置规范、安全维护等管理及相关活动", false⟩
def check_95b86cd61084_2 := route domain_95b86cd61084_2
theorem rule_95b86cd61084_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_95b86cd61084_2 p c fact other = .included ↔ territory domain_95b86cd61084_2 p c ∧
    fact domain_95b86cd61084_2.subject = .yes ∧ (domain_95b86cd61084_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_95b86cd61084_2 p c fact other
example : check_95b86cd61084_2 "山东省" "泰安市" (fun _ => .yes) .no = .included := by decide
example : check_95b86cd61084_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_95b86cd61084_2 "山东省" "泰安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《泰安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作。」
-/
def domain_b547e52de0d2_2 : Domain := ⟨"山东省", "泰安市", "的文明行为促进工作", false⟩
def check_b547e52de0d2_2 := route domain_b547e52de0d2_2
theorem rule_b547e52de0d2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b547e52de0d2_2 p c fact other = .included ↔ territory domain_b547e52de0d2_2 p c ∧
    fact domain_b547e52de0d2_2.subject = .yes ∧ (domain_b547e52de0d2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b547e52de0d2_2 p c fact other
example : check_b547e52de0d2_2 "山东省" "泰安市" (fun _ => .yes) .no = .included := by decide
example : check_b547e52de0d2_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b547e52de0d2_2 "山东省" "泰安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《泰安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b
原文
第四条　市、县（市、区）精神文明建设工作机构负责本行政区域内文明行为促进工作的指导、协调、组织和监督，履行下列职责：
（一）拟定文明行为促进工作计划；
（二）指导、协调相关单位开展文明行为促进工作；
（三）督促、检查文明行为促进工作落实情况，并进行评估和通报；
（四）督导相关部门受理并按照规定办理有关举报、投诉；
（五）总结推广文明行为先进典型和经验；
（六）其他有关文明行为促进工作。
分项义务 · 「市、县（市、区）精神文明建设工作机构负责本行政区域内文明行为促进工作的指导、协调、组织和监督，履行下列职责：」
-/
def check_b547e52de0d2_4 := review .obligation 6
theorem rule_b547e52de0d2_4 (xs : List Item) :
    check_b547e52de0d2_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b547e52de0d2_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b547e52de0d2_4 (List.replicate 6 .yes) = .clear := by decide
example : check_b547e52de0d2_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_b547e52de0d2_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《泰安市新型工业化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc9ece214331
原文
第二条　本市行政区域内促进新型工业化的相关活动，适用本条例。
地域和事项 · 「本市行政区域内促进新型工业化的相关活动，适用本条例。」
-/
def domain_54774c10cd03_2 : Domain := ⟨"山东省", "泰安市", "促进新型工业化的相关活动", false⟩
def check_54774c10cd03_2 := route domain_54774c10cd03_2
theorem rule_54774c10cd03_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_54774c10cd03_2 p c fact other = .included ↔ territory domain_54774c10cd03_2 p c ∧
    fact domain_54774c10cd03_2.subject = .yes ∧ (domain_54774c10cd03_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_54774c10cd03_2 p c fact other
example : check_54774c10cd03_2 "山东省" "泰安市" (fun _ => .yes) .no = .included := by decide
example : check_54774c10cd03_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_54774c10cd03_2 "山东省" "泰安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《泰安市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafaecc523120
原文
第二条　本条例适用于本市行政区域内暴雨灾害预警与响应以及与其相关的监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内暴雨灾害预警与响应以及与其相关的监督管理活动。」
-/
def domain_64e73dee8304_2 : Domain := ⟨"山东省", "泰安市", "暴雨灾害预警与响应以及与其相关的监督管理活动", false⟩
def check_64e73dee8304_2 := route domain_64e73dee8304_2
theorem rule_64e73dee8304_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_64e73dee8304_2 p c fact other = .included ↔ territory domain_64e73dee8304_2 p c ∧
    fact domain_64e73dee8304_2.subject = .yes ∧ (domain_64e73dee8304_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_64e73dee8304_2 p c fact other
example : check_64e73dee8304_2 "山东省" "泰安市" (fun _ => .yes) .no = .included := by decide
example : check_64e73dee8304_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_64e73dee8304_2 "山东省" "泰安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《泰安市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a121f0267391
原文
第二条　在本市行政区域内从事水资源规划、开发、配置、保护、集约节约利用及与其相关的监督管理活动，适用本条例。
本条例所称水资源，包括地表水和地下水。
地域和事项 · 「在本市行政区域内从事水资源规划、开发、配置、保护、集约节约利用及与其相关的监督管理活动，适用本条例。」
-/
def domain_f8bb4b746ed3_2 : Domain := ⟨"山东省", "泰安市", "从事水资源规划、开发、配置、保护、集约节约利用及与其相关的监督管理活动", false⟩
def check_f8bb4b746ed3_2 := route domain_f8bb4b746ed3_2
theorem rule_f8bb4b746ed3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f8bb4b746ed3_2 p c fact other = .included ↔ territory domain_f8bb4b746ed3_2 p c ∧
    fact domain_f8bb4b746ed3_2.subject = .yes ∧ (domain_f8bb4b746ed3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f8bb4b746ed3_2 p c fact other
example : check_f8bb4b746ed3_2 "山东省" "泰安市" (fun _ => .yes) .no = .included := by decide
example : check_f8bb4b746ed3_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f8bb4b746ed3_2 "山东省" "泰安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《泰安市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fff7b8312ee
原文
第二条　本市行政区域内烟花爆竹燃放及监督管理活动，适用本条例。
本条例所称烟花爆竹，是指烟花爆竹制品和用于生产烟花爆竹的民用黑火药、烟火药、引火线等物品。
地域和事项 · 「本市行政区域内烟花爆竹燃放及监督管理活动，适用本条例。」
-/
def domain_c8210db2d647_2 : Domain := ⟨"山东省", "泰安市", "烟花爆竹燃放及监督管理活动", false⟩
def check_c8210db2d647_2 := route domain_c8210db2d647_2
theorem rule_c8210db2d647_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c8210db2d647_2 p c fact other = .included ↔ territory domain_c8210db2d647_2 p c ∧
    fact domain_c8210db2d647_2.subject = .yes ∧ (domain_c8210db2d647_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c8210db2d647_2 p c fact other
example : check_c8210db2d647_2 "山东省" "泰安市" (fun _ => .yes) .no = .included := by decide
example : check_c8210db2d647_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c8210db2d647_2 "山东省" "泰安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《泰安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023f9545c68a4
原文
第二条　本市行政区域内生活垃圾的源头减量、资源化利用和分类投放、分类收集、分类运输、分类处理及相关监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内生活垃圾的源头减量、资源化利用和分类投放、分类收集、分类运输、分类处理及相关监督管理活动，适用本条例。」
-/
def domain_0b36fc171dda_2 : Domain := ⟨"山东省", "泰安市", "生活垃圾的源头减量、资源化利用和分类投放、分类收集、分类运输、分类处理及相关监督管理活动", false⟩
def check_0b36fc171dda_2 := route domain_0b36fc171dda_2
theorem rule_0b36fc171dda_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0b36fc171dda_2 p c fact other = .included ↔ territory domain_0b36fc171dda_2 p c ∧
    fact domain_0b36fc171dda_2.subject = .yes ∧ (domain_0b36fc171dda_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0b36fc171dda_2 p c fact other
example : check_0b36fc171dda_2 "山东省" "泰安市" (fun _ => .yes) .no = .included := by decide
example : check_0b36fc171dda_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0b36fc171dda_2 "山东省" "泰安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《泰安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023f9545c68a4
原文
第二十九条　责任人应当建立生活垃圾分类日常管理制度，接受所在地主管部门指导，并履行下列职责：
（一）开展生活垃圾分类宣传、引导，指导、监督责任区内生活垃圾分类投放行为，及时上报和处理有关问题建议；
（二）发现投放人不按照分类标准投放的，有权要求其改正；投放人拒不改正的，可以拒绝其投放，并应当向所在地环境卫生主管部门报告；
（三）及时劝阻、制止翻拣、混合已分类投放的生活垃圾的行为；
（四）按照相关标准设置标志清晰、便于识别的生活垃圾分类收集设施，并及时清洁、维护、更换或者补设；
（五）在显著位置公布本责任区生活垃圾分类投放规范、收运时间、处理去向及责任人信息、监督电话等；
（六）建立生活垃圾分类管理台账，按照规定及时向所在地环境卫生主管部门报告；
（七）将已分类投放的生活垃圾交具备条件的收运单位收集、运输，并签订收运协议，合理确定收运时间、地点、收集次数等；
（八）其他法律法规规定的有关生活垃圾分类管理的责任和义务。
鼓励有条件的责任区采取定时定点、上门收集、集中投放等措施，逐步减少、撤销垃圾收集设施。
分项义务 · 「责任人应当建立生活垃圾分类日常管理制度，接受所在地主管部门指导，并履行下列职责：」
-/
def check_0b36fc171dda_29 := review .obligation 8
theorem rule_0b36fc171dda_29 (xs : List Item) :
    check_0b36fc171dda_29 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_0b36fc171dda_29 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_0b36fc171dda_29 (List.replicate 8 .yes) = .clear := by decide
example : check_0b36fc171dda_29 (List.replicate 8 .unknown) = .pending := by decide
example : check_0b36fc171dda_29 (List.replicate 7 .no) = .wrongCount := by decide

end LocalLaw.Supplement
