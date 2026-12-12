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

/- 《衡水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056dc87d0ea1
原文
第二十一条　养犬人携带犬只外出的，应当遵守下列规定：
（一）为犬只挂犬牌；
（二）由完全民事行为能力人为犬只束一点五米以内的牵引带带领，或者怀抱、装入犬袋犬笼；
（三）主动避让他人；
（四）乘坐电梯避开高峰时间，并采取怀抱、装入犬袋犬笼或者为其配戴犬嘴套等措施；
（五）即时清除犬只粪便；
（六）不得乘坐公共汽车等大型公共交通工具，乘坐出租汽车等小型交通工具的，应当征得驾驶人同意。
单位饲养的护卫犬只不得离开护卫场所。因免疫、登记、诊疗等原因确需离开护卫场所的，养犬人应当将其装入犬袋犬笼。
分项义务 · 「养犬人携带犬只外出的，应当遵守下列规定：」
-/
def check_12861f829f4b_21 := review .obligation 6
theorem rule_12861f829f4b_21 (xs : List Item) :
    check_12861f829f4b_21 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_12861f829f4b_21 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_12861f829f4b_21 (List.replicate 6 .yes) = .clear := by decide
example : check_12861f829f4b_21 (List.replicate 6 .unknown) = .pending := by decide
example : check_12861f829f4b_21 (List.replicate 5 .no) = .wrongCount := by decide

/- 《衡水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056dc87d0ea1
原文
第三十八条　养犬人有下列行为之一的，由公安机关处以警告，并处以五十元以上二百元以下罚款：
（一）违反本条例第二十一条第一至四项、第六项规定携带犬只外出的；
（二）违反本条例第二十三条第一款规定，携带犬只进入禁止犬只进入的公共场所的。
违反本条例第二十一条第五项规定，养犬人携带犬只外出未即时清除粪便的，由城市管理部门责令改正；拒不改正的，处以五十元以上二百元以下罚款。
列举情形之一 · 「养犬人有下列行为之一的，由公安机关处以警告，并处以五十元以上二百元以下罚款：」
-/
def check_12861f829f4b_38 := review .alternative 2
theorem rule_12861f829f4b_38 (xs : List Item) :
    check_12861f829f4b_38 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_12861f829f4b_38 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_12861f829f4b_38 (List.replicate 2 .no) = .clear := by decide
example : check_12861f829f4b_38 (List.replicate 2 .unknown) = .pending := by decide
example : check_12861f829f4b_38 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《衡水市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a
原文
第二条　本条例适用于本市行政区域内养老服务、相关扶持保障及其监督管理活动。
本条例所称养老服务，是指在家庭成员承担赡养、扶养义务的基础上，由政府和社会为老年人提供的生活照料、医疗保健、康复护理、精神慰藉、学习教育、文体娱乐、紧急救援、安宁疗护、健康管理等服务。
本条例所称的养老服务机构，是指为老年人提供全日集中住宿和照料护理服务的养老机构、为老年人提供居家和社区养老服务的居家社区养老服务机构，以及经营范围和组织章程中包含养老服务内容的其他企业事业单位和社会组织。
地域和事项 · 「本条例适用于本市行政区域内养老服务、相关扶持保障及其监督管理活动。」
-/
def domain_43f60a68e5f4_2 : Domain := ⟨"河北省", "衡水市", "养老服务、相关扶持保障及其监督管理活动", false⟩
def check_43f60a68e5f4_2 := route domain_43f60a68e5f4_2
theorem rule_43f60a68e5f4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_43f60a68e5f4_2 p c fact other = .included ↔ territory domain_43f60a68e5f4_2 p c ∧
    fact domain_43f60a68e5f4_2.subject = .yes ∧ (domain_43f60a68e5f4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_43f60a68e5f4_2 p c fact other
example : check_43f60a68e5f4_2 "河北省" "衡水市" (fun _ => .yes) .no = .included := by decide
example : check_43f60a68e5f4_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_43f60a68e5f4_2 "河北省" "衡水市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《衡水市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f
原文
第二条　本市行政区域内地下水的规划与利用、节约与保护、超采治理、监督管理等活动，适用本条例。
本条例所称地下水，是指赋存于地表以下的水体（含地热水、矿泉水）。
地域和事项 · 「本市行政区域内地下水的规划与利用、节约与保护、超采治理、监督管理等活动，适用本条例。」
-/
def domain_c03a27a1bde6_2 : Domain := ⟨"河北省", "衡水市", "地下水的规划与利用、节约与保护、超采治理、监督管理等活动", false⟩
def check_c03a27a1bde6_2 := route domain_c03a27a1bde6_2
theorem rule_c03a27a1bde6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c03a27a1bde6_2 p c fact other = .included ↔ territory domain_c03a27a1bde6_2 p c ∧
    fact domain_c03a27a1bde6_2.subject = .yes ∧ (domain_c03a27a1bde6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c03a27a1bde6_2 p c fact other
example : check_c03a27a1bde6_2 "河北省" "衡水市" (fun _ => .yes) .no = .included := by decide
example : check_c03a27a1bde6_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c03a27a1bde6_2 "河北省" "衡水市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《衡水市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185762e6b5114bf
原文
第二条　本条例适用于本市行政区域内城市供水、用水及相关管理活动。 
本条例所称城市供水，是指城市公共供水、自建设施供水和二次供水。
本条例所称城市用水，是指城市生活用水、生产用水和其他用水。
地域和事项 · 「本条例适用于本市行政区域内城市供水、用水及相关管理活动。」
-/
def domain_08883c70dd4b_2 : Domain := ⟨"河北省", "衡水市", "城市供水、用水及相关管理活动", false⟩
def check_08883c70dd4b_2 := route domain_08883c70dd4b_2
theorem rule_08883c70dd4b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_08883c70dd4b_2 p c fact other = .included ↔ territory domain_08883c70dd4b_2 p c ∧
    fact domain_08883c70dd4b_2.subject = .yes ∧ (domain_08883c70dd4b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_08883c70dd4b_2 p c fact other
example : check_08883c70dd4b_2 "河北省" "衡水市" (fun _ => .yes) .no = .included := by decide
example : check_08883c70dd4b_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_08883c70dd4b_2 "河北省" "衡水市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《衡水市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8ee713a1429
原文
第二条　本规定适用于本市行政区域内的大气污染防治及其监督管理。
地域和事项 · 「本规定适用于本市行政区域内的大气污染防治及其监督管理。」
-/
def domain_9eefe054f758_2 : Domain := ⟨"河北省", "衡水市", "的大气污染防治及其监督管理", false⟩
def check_9eefe054f758_2 := route domain_9eefe054f758_2
theorem rule_9eefe054f758_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9eefe054f758_2 p c fact other = .included ↔ territory domain_9eefe054f758_2 p c ∧
    fact domain_9eefe054f758_2.subject = .yes ∧ (domain_9eefe054f758_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9eefe054f758_2 p c fact other
example : check_9eefe054f758_2 "河北省" "衡水市" (fun _ => .yes) .no = .included := by decide
example : check_9eefe054f758_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9eefe054f758_2 "河北省" "衡水市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《衡水市快递条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763129b05cc1
原文
第二条　本市行政区域内快递业的规划、服务、安全以及监督管理，适用本条例。
地域和事项 · 「本市行政区域内快递业的规划、服务、安全以及监督管理，适用本条例。」
-/
def domain_fcc82348d1ae_2 : Domain := ⟨"河北省", "衡水市", "快递业的规划、服务、安全以及监督管理", false⟩
def check_fcc82348d1ae_2 := route domain_fcc82348d1ae_2
theorem rule_fcc82348d1ae_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fcc82348d1ae_2 p c fact other = .included ↔ territory domain_fcc82348d1ae_2 p c ∧
    fact domain_fcc82348d1ae_2.subject = .yes ∧ (domain_fcc82348d1ae_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fcc82348d1ae_2 p c fact other
example : check_fcc82348d1ae_2 "河北省" "衡水市" (fun _ => .yes) .no = .included := by decide
example : check_fcc82348d1ae_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fcc82348d1ae_2 "河北省" "衡水市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《衡水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0a20e5597f
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
本条例所称文明行为，是指遵守宪法和法律、法规规定，体现社会主义核心价值观，符合社会主义道德要求，维护公序良俗、弘扬时代新风、推动社会进步的行为。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_a072fd6734b9_2 : Domain := ⟨"河北省", "衡水市", "的文明行为促进工作", false⟩
def check_a072fd6734b9_2 := route domain_a072fd6734b9_2
theorem rule_a072fd6734b9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a072fd6734b9_2 p c fact other = .included ↔ territory domain_a072fd6734b9_2 p c ∧
    fact domain_a072fd6734b9_2.subject = .yes ∧ (domain_a072fd6734b9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a072fd6734b9_2 p c fact other
example : check_a072fd6734b9_2 "河北省" "衡水市" (fun _ => .yes) .no = .included := by decide
example : check_a072fd6734b9_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a072fd6734b9_2 "河北省" "衡水市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《衡水市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb440c56547a
原文
第二条　本市行政区域内文物的保护、利用和管理，适用本条例。
地域和事项 · 「本市行政区域内文物的保护、利用和管理，适用本条例。」
-/
def domain_ccd1e62d2979_2 : Domain := ⟨"河北省", "衡水市", "文物的保护、利用和管理", false⟩
def check_ccd1e62d2979_2 := route domain_ccd1e62d2979_2
theorem rule_ccd1e62d2979_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ccd1e62d2979_2 p c fact other = .included ↔ territory domain_ccd1e62d2979_2 p c ∧
    fact domain_ccd1e62d2979_2.subject = .yes ∧ (domain_ccd1e62d2979_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ccd1e62d2979_2 p c fact other
example : check_ccd1e62d2979_2 "河北省" "衡水市" (fun _ => .yes) .no = .included := by decide
example : check_ccd1e62d2979_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ccd1e62d2979_2 "河北省" "衡水市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《衡水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019761da998e105c
原文
第二条　本条例适用于本市行政区域内海绵城市的规划设计、建设管理、运行维护和监督管理等活动。
本条例所称海绵城市，是指通过加强城市规划建设管理，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式。
地域和事项 · 「本条例适用于本市行政区域内海绵城市的规划设计、建设管理、运行维护和监督管理等活动。」
-/
def domain_a9f786702985_2 : Domain := ⟨"河北省", "衡水市", "海绵城市的规划设计、建设管理、运行维护和监督管理等活动", false⟩
def check_a9f786702985_2 := route domain_a9f786702985_2
theorem rule_a9f786702985_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a9f786702985_2 p c fact other = .included ↔ territory domain_a9f786702985_2 p c ∧
    fact domain_a9f786702985_2.subject = .yes ∧ (domain_a9f786702985_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a9f786702985_2 p c fact other
example : check_a9f786702985_2 "河北省" "衡水市" (fun _ => .yes) .no = .included := by decide
example : check_a9f786702985_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a9f786702985_2 "河北省" "衡水市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《衡水市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018edfc1e15b0d58
原文
第二条　本市行政区域内的爱国卫生工作及其监督管理，适用本条例。
本条例所称爱国卫生工作主要包括卫生城镇创建、健康城市与健康细胞建设、城乡环境卫生综合治理、病媒生物预防控制、健康教育与健康促进等内容。
地域和事项 · 「本市行政区域内的爱国卫生工作及其监督管理，适用本条例。」
-/
def domain_2373aea15ba2_2 : Domain := ⟨"河北省", "衡水市", "的爱国卫生工作及其监督管理", false⟩
def check_2373aea15ba2_2 := route domain_2373aea15ba2_2
theorem rule_2373aea15ba2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2373aea15ba2_2 p c fact other = .included ↔ territory domain_2373aea15ba2_2 p c ∧
    fact domain_2373aea15ba2_2.subject = .yes ∧ (domain_2373aea15ba2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2373aea15ba2_2 p c fact other
example : check_2373aea15ba2_2 "河北省" "衡水市" (fun _ => .yes) .no = .included := by decide
example : check_2373aea15ba2_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2373aea15ba2_2 "河北省" "衡水市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《衡水市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018edfc1e15b0d58
原文
第六条　市、县级爱卫会主要履行下列职责：
（一）宣传、贯彻、实施与爱国卫生工作相关的法律、法规、规章和方针政策；
（二）组织制定爱国卫生工作规划和年度计划；
（三）组织动员全社会参加爱国卫生活动，开展卫生城镇创建、健康城市与健康细胞建设等活动；
（四）指导、协调有关部门开展重大活动保障、重点疾病防控及重大自然灾害后的爱国卫生工作；
（五）监督、检查、考核、评价各单位的爱国卫生工作，受理有关爱国卫生工作的投诉、举报；
（六）组织开展爱国卫生工作培训、交流合作和科学研究；
（七）建立并完善爱国卫生信息管理系统，促进爱国卫生信息共享；
（八）负责本级人民政府交办的其他爱国卫生工作。
爱卫会办公室是爱卫会的办事机构，设在本级人民政府卫生健康行政主管部门，负责爱卫会的日常工作。
分项义务 · 「市、县级爱卫会主要履行下列职责：」
-/
def check_2373aea15ba2_6 := review .obligation 8
theorem rule_2373aea15ba2_6 (xs : List Item) :
    check_2373aea15ba2_6 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_2373aea15ba2_6 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_2373aea15ba2_6 (List.replicate 8 .yes) = .clear := by decide
example : check_2373aea15ba2_6 (List.replicate 8 .unknown) = .pending := by decide
example : check_2373aea15ba2_6 (List.replicate 7 .no) = .wrongCount := by decide

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文
第二条　本市行政区域内的物业管理及其监督管理，适用本条例。
本条例所称物业管理，是指业主通过自行管理或者共同决定委托物业服务人的形式，对物业管理区域内的建筑物、构筑物及其配套的设施设备和相关场地进行维修、养护、管理，维护环境卫生和相关秩序的活动。物业服务人包括物业服务企业和其他管理人。
地域和事项 · 「本市行政区域内的物业管理及其监督管理，适用本条例。」
-/
def domain_56d1cfab6dd6_2 : Domain := ⟨"河北省", "衡水市", "的物业管理及其监督管理", false⟩
def check_56d1cfab6dd6_2 := route domain_56d1cfab6dd6_2
theorem rule_56d1cfab6dd6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_56d1cfab6dd6_2 p c fact other = .included ↔ territory domain_56d1cfab6dd6_2 p c ∧
    fact domain_56d1cfab6dd6_2.subject = .yes ∧ (domain_56d1cfab6dd6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_56d1cfab6dd6_2 p c fact other
example : check_56d1cfab6dd6_2 "河北省" "衡水市" (fun _ => .yes) .no = .included := by decide
example : check_56d1cfab6dd6_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_56d1cfab6dd6_2 "河北省" "衡水市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文
第五条　市、县（市、区）住房和城乡建设主管部门按照属地管理原则，负责辖区内物业监督管理工作，履行下列职责：
（一）研究制定物业管理相关政策和物业服务行业规范；
（二）物业服务企业和从业人员的监督管理；
（三）组织和管理物业管理招标投标活动；
（四）物业服务合同备案和物业承接查验备案；
（五）维修资金的监督管理；
（六）协调处理物业管理矛盾纠纷；
（七）法律、法规规定的其他职责。
分项义务 · 「市、县（市、区）住房和城乡建设主管部门按照属地管理原则，负责辖区内物业监督管理工作，履行下列职责：」
-/
def check_56d1cfab6dd6_5 := review .obligation 7
theorem rule_56d1cfab6dd6_5 (xs : List Item) :
    check_56d1cfab6dd6_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_56d1cfab6dd6_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_56d1cfab6dd6_5 (List.replicate 7 .yes) = .clear := by decide
example : check_56d1cfab6dd6_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_56d1cfab6dd6_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文
第二十六条　业主委员会委员应当遵守法律、法规和管理规约，不得从事下列行为：
（一）阻扰、抗拒业主大会行使职权；
（二）挪用、侵占业主共有财产；
（三）索要、非法收受建设单位、物业服务人或者有利害关系业主提供的财物；
（四）利用职务之便，要求物业服务人减免物业费或者其他费用；
（五）泄露业主资料或者将业主资料用于与物业管理无关的活动；
（六）擅自以业主大会或者业主委员会名义作出决议，侵害业主共同利益或者扰乱正常物业管理秩序；
（七）其他侵害业主共同利益或者可能影响其公正履行职责的行为。
分项禁止 · 「业主委员会委员应当遵守法律、法规和管理规约，不得从事下列行为：」
-/
def check_56d1cfab6dd6_26 := review .prohibition 7
theorem rule_56d1cfab6dd6_26 (xs : List Item) :
    check_56d1cfab6dd6_26 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_56d1cfab6dd6_26 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_56d1cfab6dd6_26 (List.replicate 7 .no) = .clear := by decide
example : check_56d1cfab6dd6_26 (List.replicate 7 .unknown) = .pending := by decide
example : check_56d1cfab6dd6_26 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文
第四十七条　物业服务人应当建立和完善物业管理应急预案，及时处理物业管理中的突发事件。物业管理区域内有下列情形之一的，物业服务人应当按照有关规定及时向街道办事处（乡镇人民政府）或者相关部门、专业运营单位报告：
（一）发生火灾、水患、爆炸或者自然灾害；
（二）发生传染病疫情或者群体性不明原因疾病；
（三）建筑物及其附属设施设备发生安全隐患，严重危及业主、物业使用人及建筑物安全；
（四）发生群体性事件；
（五）其他严重影响业主、物业使用人正常生活的隐患或者事件。
突发事件应对期间，街道办事处（乡镇人民政府）负责落实市人民政府依法采取的各项应急措施，指导物业服务人开展相应级别的应对工作，并提供物资和资金支持。物业服务人应当按照要求服从政府统一指挥，在街道办事处（乡镇人民政府）指导下积极配合居（村）民委员会开展工作，依法落实应急预案和各项应急措施。
实行业主自行管理的小区，由街道办事处（乡镇人民政府）统筹协调领导干部、党员业主、业主志愿者及社会志愿者，建立突发事件应急防控机制，提供应急管理服务。
列举情形之一 · 「物业管理区域内有下列情形之一的，物业服务人应当按照有关规定及时向街道办事处（乡镇人民政府）或者相关部门、专业运营单位报告：」
-/
def check_56d1cfab6dd6_47 := review .alternative 5
theorem rule_56d1cfab6dd6_47 (xs : List Item) :
    check_56d1cfab6dd6_47 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_56d1cfab6dd6_47 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_56d1cfab6dd6_47 (List.replicate 5 .no) = .clear := by decide
example : check_56d1cfab6dd6_47 (List.replicate 5 .unknown) = .pending := by decide
example : check_56d1cfab6dd6_47 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《衡水市生态环境保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019642cf3bce6bf7
原文
第二条　本市行政区域内的生态环境保护及其监督管理活动，适用本规定。
地域和事项 · 「本市行政区域内的生态环境保护及其监督管理活动，适用本规定。」
-/
def domain_30e576357e9a_2 : Domain := ⟨"河北省", "衡水市", "的生态环境保护及其监督管理活动", false⟩
def check_30e576357e9a_2 := route domain_30e576357e9a_2
theorem rule_30e576357e9a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_30e576357e9a_2 p c fact other = .included ↔ territory domain_30e576357e9a_2 p c ∧
    fact domain_30e576357e9a_2.subject = .yes ∧ (domain_30e576357e9a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_30e576357e9a_2 p c fact other
example : check_30e576357e9a_2 "河北省" "衡水市" (fun _ => .yes) .no = .included := by decide
example : check_30e576357e9a_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_30e576357e9a_2 "河北省" "衡水市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《衡水市生态环境保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019642cf3bce6bf7
原文
第十条　鼓励实行环境污染防治协议制度。有下列情形之一的，生态环境主管部门可以与排污单位签订污染防治协议，明确污染物排放要求以及相应的权利和义务：
（一）根据本市生态环境治理、污染防治要求，对排污单位提出严于国家和省有关标准以及排污许可证规定的排放要求的；
（二）排污单位根据自身技术改进情况和污染防治水平，主动提出削减排放要求的；
（三）排污单位申请排放国家、省和本市尚未制定排放标准的污染物的。
排污单位完成协议约定的污染物减排目标的，市、县级人民政府应当依法给予鼓励和支持。
列举情形之一 · 「有下列情形之一的，生态环境主管部门可以与排污单位签订污染防治协议，明确污染物排放要求以及相应的权利和义务：」
-/
def check_30e576357e9a_10 := review .alternative 3
theorem rule_30e576357e9a_10 (xs : List Item) :
    check_30e576357e9a_10 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_30e576357e9a_10 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_30e576357e9a_10 (List.replicate 3 .no) = .clear := by decide
example : check_30e576357e9a_10 (List.replicate 3 .unknown) = .pending := by decide
example : check_30e576357e9a_10 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《衡水市生态环境教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9ff9efc100f
原文
第二条　在本市行政区域内开展生态环境教育活动，适用本条例。
本条例所称生态环境教育，是指通过多种形式向公民普及生态文明建设和环境保护知识，培养公民生态环境保护意识，提高公民生态环境保护技能，树立社会主义生态文明观的教育活动。
地域和事项 · 「在本市行政区域内开展生态环境教育活动，适用本条例。」
-/
def domain_64c2593cbcf4_2 : Domain := ⟨"河北省", "衡水市", "开展生态环境教育活动", false⟩
def check_64c2593cbcf4_2 := route domain_64c2593cbcf4_2
theorem rule_64c2593cbcf4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_64c2593cbcf4_2 p c fact other = .included ↔ territory domain_64c2593cbcf4_2 p c ∧
    fact domain_64c2593cbcf4_2.subject = .yes ∧ (domain_64c2593cbcf4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_64c2593cbcf4_2 p c fact other
example : check_64c2593cbcf4_2 "河北省" "衡水市" (fun _ => .yes) .no = .included := by decide
example : check_64c2593cbcf4_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_64c2593cbcf4_2 "河北省" "衡水市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
原文
第二十五条　电梯乘用人应当安全、文明乘用电梯，遵守电梯安全注意事项和警示标志的要求，不得实施下列行为：
（一）乘用明示停止使用、正在施工等非安全状态的电梯；
（二）超过额定载荷使用电梯；
（三）强行或者采用其他非正常手段开启电梯层门、轿厢门；
（四）拆除、损毁电梯部件、安全警示标志、紧急报警装置或者附属设施；
（五）携带易燃易爆物品、危险物质或者其他可能影响电梯安全的物品；
（六）在电梯轿厢内蹦跳、嬉戏打闹、吸烟，或者在运行的自动扶梯、自动人行道上攀爬、逆行以及在出入口滞留；
（七）使用乘客电梯运载电动摩托车、电动自行车及其蓄电池；
（八）在电梯轿厢内遗撒垃圾、便溺、焚烧物品；
（九）携犬乘用电梯时不遵守养犬管理规定；
（十）其他影响电梯安全运行的行为。
住宅小区业主使用电梯运送装饰装修材料、建筑废弃物或者大件物品的，应当及时与电梯使用单位联系。电梯使用单位应当采取防护措施或者派员进行现场管理。
监护人应当履行对被监护人安全、文明乘用电梯的监护义务。
分项禁止 · 「电梯乘用人应当安全、文明乘用电梯，遵守电梯安全注意事项和警示标志的要求，不得实施下列行为：」
-/
def check_3c3275fb22f5_25 := review .prohibition 10
theorem rule_3c3275fb22f5_25 (xs : List Item) :
    check_3c3275fb22f5_25 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_3c3275fb22f5_25 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_3c3275fb22f5_25 (List.replicate 10 .no) = .clear := by decide
example : check_3c3275fb22f5_25 (List.replicate 10 .unknown) = .pending := by decide
example : check_3c3275fb22f5_25 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《衡水市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
原文
第二条　本市行政区域内的节约用水及其监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内的节约用水及其监督管理活动，适用本条例。」
-/
def domain_3c866d3e024b_2 : Domain := ⟨"河北省", "衡水市", "的节约用水及其监督管理活动", false⟩
def check_3c866d3e024b_2 := route domain_3c866d3e024b_2
theorem rule_3c866d3e024b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3c866d3e024b_2 p c fact other = .included ↔ territory domain_3c866d3e024b_2 p c ∧
    fact domain_3c866d3e024b_2.subject = .yes ∧ (domain_3c866d3e024b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3c866d3e024b_2 p c fact other
example : check_3c866d3e024b_2 "河北省" "衡水市" (fun _ => .yes) .no = .included := by decide
example : check_3c866d3e024b_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3c866d3e024b_2 "河北省" "衡水市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《衡水市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0bc10b5990
原文
第二条　本市行政区域内非物质文化遗产的保护、保存以及相关管理活动，适用本条例。
地域和事项 · 「本市行政区域内非物质文化遗产的保护、保存以及相关管理活动，适用本条例。」
-/
def domain_21ca395ce06e_2 : Domain := ⟨"河北省", "衡水市", "非物质文化遗产的保护、保存以及相关管理活动", false⟩
def check_21ca395ce06e_2 := route domain_21ca395ce06e_2
theorem rule_21ca395ce06e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_21ca395ce06e_2 p c fact other = .included ↔ territory domain_21ca395ce06e_2 p c ∧
    fact domain_21ca395ce06e_2.subject = .yes ∧ (domain_21ca395ce06e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_21ca395ce06e_2 p c fact other
example : check_21ca395ce06e_2 "河北省" "衡水市" (fun _ => .yes) .no = .included := by decide
example : check_21ca395ce06e_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_21ca395ce06e_2 "河北省" "衡水市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《衡水湖水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a7177ae60854
原文
第二十八条　自然保护区管理机构负责制定衡水湖内源污染防治规划。衡水湖内源污染防治规划应当与衡水湖水质保护规划相衔接。
衡水湖内源污染防治规划应当包括下列内容：
（一）防治湖内蒲草、芦苇等水生植物过度生长及腐烂后二次污染；
（二）打捞水面漂浮物、动物尸体等；
（三）治理淤泥；
（四）其他可能造成水体污染的因素。
分项义务 · 「衡水湖内源污染防治规划应当包括下列内容：」
-/
def check_d15d64d8fec7_28 := review .obligation 4
theorem rule_d15d64d8fec7_28 (xs : List Item) :
    check_d15d64d8fec7_28 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d15d64d8fec7_28 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d15d64d8fec7_28 (List.replicate 4 .yes) = .clear := by decide
example : check_d15d64d8fec7_28 (List.replicate 4 .unknown) = .pending := by decide
example : check_d15d64d8fec7_28 (List.replicate 3 .no) = .wrongCount := by decide

/- 《衡水湖水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a7177ae60854
原文
第三十条　任何单位和个人在自然保护区及入湖引水河道不得从事下列行为：
（一）使用炸鱼、毒鱼、电鱼等破坏渔业资源方法进行捕捞，违反关于禁渔区、禁渔期的规定进行捕捞，或者使用禁用的渔具、捕捞方法和小于最小网目尺寸的网具进行捕捞；
（二）在湖泊、河道管理范围内倾倒垃圾、渣土；
（三）擅自占用、围垦、填埋或者排干湿地；
（四）人工水产养殖；
（五）向水体丢弃农药、农药包装物或者清洗施药器械；
（六）法律法规规定的其他可能造成水质污染的行为。
分项禁止 · 「任何单位和个人在自然保护区及入湖引水河道不得从事下列行为：」
-/
def check_d15d64d8fec7_30 := review .prohibition 6
theorem rule_d15d64d8fec7_30 (xs : List Item) :
    check_d15d64d8fec7_30 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_d15d64d8fec7_30 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_d15d64d8fec7_30 (List.replicate 6 .no) = .clear := by decide
example : check_d15d64d8fec7_30 (List.replicate 6 .unknown) = .pending := by decide
example : check_d15d64d8fec7_30 (List.replicate 5 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
