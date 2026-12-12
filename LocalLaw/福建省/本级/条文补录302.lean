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

/- 《福建省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dcb381e2e1b
原文
第二条　在本省行政区域内开展的志愿服务以及与志愿服务有关的活动，适用本条例。
本条例所称志愿服务，是指志愿者、志愿服务组织和其他组织自愿、无偿向社会或者他人提供的公益服务。
地域和事项 · 「在本省行政区域内开展的志愿服务以及与志愿服务有关的活动，适用本条例。」
-/
def domain_6a930fcade2b_2 : Domain := ⟨"福建省", "", "开展的志愿服务以及与志愿服务有关的活动", false⟩
def check_6a930fcade2b_2 := route domain_6a930fcade2b_2
theorem rule_6a930fcade2b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6a930fcade2b_2 p c fact other = .included ↔ territory domain_6a930fcade2b_2 p c ∧
    fact domain_6a930fcade2b_2.subject = .yes ∧ (domain_6a930fcade2b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6a930fcade2b_2 p c fact other
example : check_6a930fcade2b_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_6a930fcade2b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6a930fcade2b_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dcb381e2e1b
原文
第十一条　志愿者应当履行下列义务：
（一）接受所在的志愿服务组织的管理；
（二）按照约定提供志愿服务，因故不能按照约定提供志愿服务的，应当及时告知志愿服务组织或者志愿服务对象；
（三）维护志愿者、志愿服务组织的形象和声誉；
（四）保守志愿服务中接触到的国家秘密、商业秘密、自然人的隐私和个人信息；
（五）尊重志愿服务对象的人格尊严，不得损害其合法权益；
（六）法律、法规规定的其他义务。
分项义务 · 「志愿者应当履行下列义务：」
-/
def check_6a930fcade2b_11 := review .obligation 6
theorem rule_6a930fcade2b_11 (xs : List Item) :
    check_6a930fcade2b_11 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_6a930fcade2b_11 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_6a930fcade2b_11 (List.replicate 6 .yes) = .clear := by decide
example : check_6a930fcade2b_11 (List.replicate 6 .unknown) = .pending := by decide
example : check_6a930fcade2b_11 (List.replicate 5 .no) = .wrongCount := by decide

/- 《福建省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dcb381e2e1b
原文
第十三条　志愿服务组织应当履行下列职责：
（一）依照章程制定志愿服务工作制度和志愿服务计划并组织实施；
（二）发布志愿服务信息；
（三）招募、登记、培训、管理志愿者并做好志愿者的注册、志愿服务记录等工作；
（四）建立志愿服务档案并为志愿者无偿、如实、及时出具志愿服务记录证明；
（五）依法筹集、使用和管理志愿服务活动资金、物资；
（六）维护志愿者的合法权益，保护志愿者个人信息，为志愿者参加志愿服务活动提供必要的条件和帮助；
（七）组织志愿服务宣传、合作与交流活动；
（八）法律、法规和志愿服务组织章程规定的其他职责。
分项义务 · 「志愿服务组织应当履行下列职责：」
-/
def check_6a930fcade2b_13 := review .obligation 8
theorem rule_6a930fcade2b_13 (xs : List Item) :
    check_6a930fcade2b_13 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_6a930fcade2b_13 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_6a930fcade2b_13 (List.replicate 8 .yes) = .clear := by decide
example : check_6a930fcade2b_13 (List.replicate 8 .unknown) = .pending := by decide
example : check_6a930fcade2b_13 (List.replicate 7 .no) = .wrongCount := by decide

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文
第九条　设区的市、县（市、区）人民政府履行下列职责：
（一）建立房屋使用安全管理工作责任制；
（二）建立房屋使用安全管理协调联动机制；
（三）建立常态化房屋使用安全网格巡查管理机制；
（四）组织应对处置房屋使用安全突发事件；
（五）组织有关部门对存在安全隐患的房屋根据建成年代、承重结构类型制定改造、修缮等指导意见，实施差异化分类管理；
（六）组织推广新技术，应用科技手段加强房屋安全动态监测；
（七）将房屋使用安全管理工作经费纳入财政预算，做好资金、物资、技术、人员的投入保障；
（八）法律、法规、规章规定的其他职责。
分项义务 · 「设区的市、县（市、区）人民政府履行下列职责：」
-/
def check_acc8978a5a84_9 := review .obligation 8
theorem rule_acc8978a5a84_9 (xs : List Item) :
    check_acc8978a5a84_9 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_acc8978a5a84_9 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_acc8978a5a84_9 (List.replicate 8 .yes) = .clear := by decide
example : check_acc8978a5a84_9 (List.replicate 8 .unknown) = .pending := by decide
example : check_acc8978a5a84_9 (List.replicate 7 .no) = .wrongCount := by decide

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文
第十一条　乡（镇）人民政府、街道办事处应当落实属地管理责任，协助、配合上级人民政府和有关部门对本辖区内房屋使用安全进行日常监督管理，履行下列职责：
（一）落实常态化房屋使用安全网格巡查管理机制，对本辖区内房屋安全状况进行定期排查和日常巡查；
（二）对房屋使用安全责任人进行动态登记管理，督促房屋使用安全责任人对房屋进行检查修缮、鉴定和安全隐患治理；
（三）对既有房屋擅自加层、改变功能结构布局等违法改建、扩建行为实施监督管理，依法查处或者移送有关部门；
（四）按照规定做好地质灾害风险排查；
（五）指导督促村（居）民委员会、物业服务人开展房屋使用安全管理相关工作；
（六）开展危险房屋的治理督促和协调工作；
（七）依法处置房屋安全突发事件；
（八）开展房屋安全管理宣传培训工作；
（九）法律、法规、规章规定的其他职责。
村（居）民委员会应当协助、配合乡（镇）人民政府、街道办事处做好相关工作。
分项义务 · 「乡（镇）人民政府、街道办事处应当落实属地管理责任，协助、配合上级人民政府和有关部门对本辖区内房屋使用安全进行日常监督管理，履行下列职责：」
-/
def check_acc8978a5a84_11 := review .obligation 9
theorem rule_acc8978a5a84_11 (xs : List Item) :
    check_acc8978a5a84_11 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_acc8978a5a84_11 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_acc8978a5a84_11 (List.replicate 9 .yes) = .clear := by decide
example : check_acc8978a5a84_11 (List.replicate 9 .unknown) = .pending := by decide
example : check_acc8978a5a84_11 (List.replicate 8 .no) = .wrongCount := by decide

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文
第二十条　禁止实施下列危害房屋使用安全的行为：
（一）损坏或者擅自拆除、变动房屋基础、梁、柱、楼板、承重墙、外墙等建筑主体、承重结构；
（二）损坏或者擅自变动抗震、消防、人防等功能设施；
（三）擅自超过原设计标准增加房屋使用荷载；
（四）违法搭盖建筑物、构筑物，擅自挖掘地下空间；
（五）擅自设置设施、障碍物，占用、堵塞、封闭疏散通道、安全出口；
（六）违规存放爆炸性、毒害性、放射性、腐蚀性等危险物品；
（七）影响毗邻房屋使用安全的改造与施工；
（八）法律、法规、规章禁止的其他危害房屋使用安全的行为。
任何单位或者个人不得承接前款规定禁止情形的勘察、设计、施工等工程。
分项禁止 · 「禁止实施下列危害房屋使用安全的行为：」
-/
def check_acc8978a5a84_20 := review .prohibition 8
theorem rule_acc8978a5a84_20 (xs : List Item) :
    check_acc8978a5a84_20 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_acc8978a5a84_20 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_acc8978a5a84_20 (List.replicate 8 .no) = .clear := by decide
example : check_acc8978a5a84_20 (List.replicate 8 .unknown) = .pending := by decide
example : check_acc8978a5a84_20 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文
第三十二条　房屋有下列情形之一的，应当由房屋使用安全责任人或者相关责任人委托进行房屋安全鉴定：
（一）在超过合理使用年限后需要继续使用的；
（二）教育用房、医疗卫生用房、养老服务用房、交通场站、商场、体育场馆、文化娱乐场所、乡村公共设施和公益事业用房等公共建筑实际使用年限达到合理使用年限三分之二，经检测存在安全隐患的；
（三）法律、法规规定需要鉴定的其他情形。
房屋所有权人、使用人、管理人应当配合进行房屋安全鉴定，为鉴定提供必要的作业条件。
按照本条规定需要鉴定的，鉴定费用由房屋使用安全责任人承担，可以依法从维修资金中列支。经济特别困难的可以申请政府补助。
列举情形之一 · 「房屋有下列情形之一的，应当由房屋使用安全责任人或者相关责任人委托进行房屋安全鉴定：」
-/
def check_acc8978a5a84_32 := review .alternative 3
theorem rule_acc8978a5a84_32 (xs : List Item) :
    check_acc8978a5a84_32 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_acc8978a5a84_32 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_acc8978a5a84_32 (List.replicate 3 .no) = .clear := by decide
example : check_acc8978a5a84_32 (List.replicate 3 .unknown) = .pending := by decide
example : check_acc8978a5a84_32 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文
第三十九条　有下列情形之一的，应当视为虚假鉴定报告：
（一）未经现场检测或者现场检测部位、数量与报告明显不一致，或者不按规定的关键检测程序及方法进行检测的；
（二）未进行必要的承载力验算分析直接评定安全，或者结构形式判断明显有误、结构建模计算与实际情况明显不符的；
（三）伪造、变造数据或者结论的；
（四）减少、遗漏、变更标准等规定的关键检验检测项目、计算分析项目，或者改变关键检验检测条件的；
（五）调换检验检测样品或者改变其原有状态进行检验检测的；
（六）伪造鉴定机构公章、鉴定专用章，或者伪造报告签字人签名的；
（七）由不符合国家和省有关规定的机构出具的；
（八）其他法律、法规规定的情形。
委托人不得明示或者暗示房屋安全鉴定机构违反相关标准，出具虚假鉴定报告。
列举情形之一 · 「有下列情形之一的，应当视为虚假鉴定报告：」
-/
def check_acc8978a5a84_39 := review .alternative 8
theorem rule_acc8978a5a84_39 (xs : List Item) :
    check_acc8978a5a84_39 xs = .matched ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 8 xs
example : check_acc8978a5a84_39 (.yes :: List.replicate 7 .unknown) = .matched := by decide
example : check_acc8978a5a84_39 (List.replicate 8 .no) = .clear := by decide
example : check_acc8978a5a84_39 (List.replicate 8 .unknown) = .pending := by decide
example : check_acc8978a5a84_39 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文
第二条　在本省行政区域内进行招标投标活动，适用本条例。
地域和事项 · 「在本省行政区域内进行招标投标活动，适用本条例。」
-/
def domain_e6718b0a6d5c_2 : Domain := ⟨"福建省", "", "进行招标投标活动", false⟩
def check_e6718b0a6d5c_2 := route domain_e6718b0a6d5c_2
theorem rule_e6718b0a6d5c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e6718b0a6d5c_2 p c fact other = .included ↔ territory domain_e6718b0a6d5c_2 p c ∧
    fact domain_e6718b0a6d5c_2.subject = .yes ∧ (domain_e6718b0a6d5c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e6718b0a6d5c_2 p c fact other
example : check_e6718b0a6d5c_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_e6718b0a6d5c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e6718b0a6d5c_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文
第十九条　评标专家应当依法履行下列义务：
（一）客观、公正地履行职责；
（二）必须回避的，应当主动提出回避申请；
（三）对评标过程及相关内容保密；
（四）不得私下接触投标人及其利害关系人，不得收受投标人财物或者其他好处；
（五）对提出的评审意见承担个人责任；
（六）对有关行政监督部门的监督、检查活动予以协助和配合。
分项义务 · 「评标专家应当依法履行下列义务：」
-/
def check_e6718b0a6d5c_19 := review .obligation 6
theorem rule_e6718b0a6d5c_19 (xs : List Item) :
    check_e6718b0a6d5c_19 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_e6718b0a6d5c_19 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_e6718b0a6d5c_19 (List.replicate 6 .yes) = .clear := by decide
example : check_e6718b0a6d5c_19 (List.replicate 6 .unknown) = .pending := by decide
example : check_e6718b0a6d5c_19 (List.replicate 5 .no) = .wrongCount := by decide

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文
第二十四条　招标人发布招标公告或者发出投标邀请书，应当载明下列事项：
（一）招标人的名称和地址；
（二）招标项目范围、性质、数量规模和质量总要求；
（三）招标项目实施的地点和时间；
（四）获取招标文件的办法；
（五）投标人的资格条件及审查办法；
（六）法律、法规规定应当载明的其他事项。
分项义务 · 「招标人发布招标公告或者发出投标邀请书，应当载明下列事项：」
-/
def check_e6718b0a6d5c_24 := review .obligation 6
theorem rule_e6718b0a6d5c_24 (xs : List Item) :
    check_e6718b0a6d5c_24 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_e6718b0a6d5c_24 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_e6718b0a6d5c_24 (List.replicate 6 .yes) = .clear := by decide
example : check_e6718b0a6d5c_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_e6718b0a6d5c_24 (List.replicate 5 .no) = .wrongCount := by decide

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文
第五十三条　中标人应当履行下列义务：
（一）按照合同约定和投标文件承诺完成中标项目，不得向他人转让中标项目，不得擅自调换投标文件中承诺的项目负责人及主要技术人员，不得擅自更换投标文件中承诺使用的机械设备；
（二）对分包项目承担连带责任；
（三）按照招标文件要求提交履约保证金或者其他形式履约担保。
因出现特殊情况，确需调换投标文件中承诺的项目负责人及主要技术人员、更换投标文件中承诺使用的机械设备的，应当经招标人同意，调换后的项目负责人及主要技术人员的资格、业绩和信誉，或者更换后的机械设备的性能、规格和数量不得低于投标文件中承诺的条件。
分项义务 · 「中标人应当履行下列义务：」
-/
def check_e6718b0a6d5c_53 := review .obligation 3
theorem rule_e6718b0a6d5c_53 (xs : List Item) :
    check_e6718b0a6d5c_53 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_e6718b0a6d5c_53 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_e6718b0a6d5c_53 (List.replicate 3 .yes) = .clear := by decide
example : check_e6718b0a6d5c_53 (List.replicate 3 .unknown) = .pending := by decide
example : check_e6718b0a6d5c_53 (List.replicate 2 .no) = .wrongCount := by decide

/- 《福建省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811443551b5
原文
第二条　本省行政区域内旅游业的促进与发展、规划编制、资源保护利用、旅游经营、旅游者的旅游活动及其监督管理，适用本条例。
地域和事项 · 「本省行政区域内旅游业的促进与发展、规划编制、资源保护利用、旅游经营、旅游者的旅游活动及其监督管理，适用本条例。」
-/
def domain_50df47bf24e8_2 : Domain := ⟨"福建省", "", "旅游业的促进与发展、规划编制、资源保护利用、旅游经营、旅游者的旅游活动及其监督管理", false⟩
def check_50df47bf24e8_2 := route domain_50df47bf24e8_2
theorem rule_50df47bf24e8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_50df47bf24e8_2 p c fact other = .included ↔ territory domain_50df47bf24e8_2 p c ∧
    fact domain_50df47bf24e8_2.subject = .yes ∧ (domain_50df47bf24e8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_50df47bf24e8_2 p c fact other
example : check_50df47bf24e8_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_50df47bf24e8_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_50df47bf24e8_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811443551b5
原文
第三十六条　旅行社、导游、领队、旅游车辆驾驶员不得从事下列行为：
（一）向旅游者索取包价旅游合同以外的费用；
（二）擅自委托旅游业务或者并团、转团；
（三）擅自增加、减少或者变更旅游合同约定的服务项目；
（四）降低旅游服务质量标准或者提供的旅游服务不符合规范要求；
（五）强行滞留旅游团队或者在旅途中甩团、甩客；
（六）强迫旅游者购买旅游商品和服务，或者利用虚假宣传诱骗旅游者进行消费；
（七）法律、法规规定的其他行为。
分项禁止 · 「旅行社、导游、领队、旅游车辆驾驶员不得从事下列行为：」
-/
def check_50df47bf24e8_36 := review .prohibition 7
theorem rule_50df47bf24e8_36 (xs : List Item) :
    check_50df47bf24e8_36 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_50df47bf24e8_36 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_50df47bf24e8_36 (List.replicate 7 .no) = .clear := by decide
example : check_50df47bf24e8_36 (List.replicate 7 .unknown) = .pending := by decide
example : check_50df47bf24e8_36 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《福建省机关效能建设工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f09b0ce84692a
原文
第二条　本省行政区域内各级人民政府及有关部门和法律、法规授权的具有行政管理职能的组织（以下简称各级机关）的效能建设，适用本条例。
地域和事项 · 「本省行政区域内各级人民政府及有关部门和法律、法规授权的具有行政管理职能的组织（以下简称各级机关）的效能建设，适用本条例。」
-/
def domain_711703063382_2 : Domain := ⟨"福建省", "", "各级人民政府及有关部门和法律、法规授权的具有行政管理职能的组织（以下简称各级机关）的效能建设", false⟩
def check_711703063382_2 := route domain_711703063382_2
theorem rule_711703063382_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_711703063382_2 p c fact other = .included ↔ territory domain_711703063382_2 p c ∧
    fact domain_711703063382_2.subject = .yes ∧ (domain_711703063382_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_711703063382_2 p c fact other
example : check_711703063382_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_711703063382_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_711703063382_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省机关效能建设工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f09b0ce84692a
原文
第六条　省、设区的市、县（市、区）机关效能建设工作机构（以下简称机关效能建设工作机构），履行下列职责：
（一）组织、协调和监督同级机关和下级政府及其部门的机关效能建设工作；
（二）制订机关效能建设有关制度；
（三）组织开展绩效管理工作；
（四）组织开展效能督查工作；
（五）监督12345政务服务便民热线工作质效；
（六）办理效能投诉；
（七）实施效能问责和受理不服效能问责的申诉；
（八）办理机关效能建设的其他事项。
分项义务 · 「省、设区的市、县（市、区）机关效能建设工作机构（以下简称机关效能建设工作机构），履行下列职责：」
-/
def check_711703063382_6 := review .obligation 8
theorem rule_711703063382_6 (xs : List Item) :
    check_711703063382_6 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_711703063382_6 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_711703063382_6 (List.replicate 8 .yes) = .clear := by decide
example : check_711703063382_6 (List.replicate 8 .unknown) = .pending := by decide
example : check_711703063382_6 (List.replicate 7 .no) = .wrongCount := by decide

/- 《福建省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9ded7400047
原文
第八条　县（市、区）、乡、民族乡、镇的村民委员会选举指导组履行下列职责：
（一）宣传和执行《中华人民共和国村民委员会组织法》、《福建省实施〈中华人民共和国村民委员会组织法〉办法》和本办法；
（二）部署、指导和监督村民委员会选举工作，协助村民选举委员会依法对村民委员会成员候选人资格和所得票数符合当选要求者的资格进行审查确认；
（三）确定选举试点和培训选举工作人员；
（四）统筹协调处理选举工作中的有关申诉；
（五）制定选举工作指导方案，指导和督促村民选举委员会确定、公布村民委员会选举方式、选举日等事项；
（六）总结交流换届选举工作经验；
（七）指导建立健全选举工作档案。
分项义务 · 「县（市、区）、乡、民族乡、镇的村民委员会选举指导组履行下列职责：」
-/
def check_ef70b5ebcc81_8 := review .obligation 7
theorem rule_ef70b5ebcc81_8 (xs : List Item) :
    check_ef70b5ebcc81_8 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_ef70b5ebcc81_8 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_ef70b5ebcc81_8 (List.replicate 7 .yes) = .clear := by decide
example : check_ef70b5ebcc81_8 (List.replicate 7 .unknown) = .pending := by decide
example : check_ef70b5ebcc81_8 (List.replicate 6 .no) = .wrongCount := by decide

/- 《福建省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c57250a82fef
原文
第二条　在本省行政区域内从事林业有害生物预防、检疫、除治及其监督管理活动，适用本条例。
地域和事项 · 「在本省行政区域内从事林业有害生物预防、检疫、除治及其监督管理活动，适用本条例。」
-/
def domain_cdf282c000bd_2 : Domain := ⟨"福建省", "", "从事林业有害生物预防、检疫、除治及其监督管理活动", false⟩
def check_cdf282c000bd_2 := route domain_cdf282c000bd_2
theorem rule_cdf282c000bd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cdf282c000bd_2 p c fact other = .included ↔ territory domain_cdf282c000bd_2 p c ∧
    fact domain_cdf282c000bd_2.subject = .yes ∧ (domain_cdf282c000bd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cdf282c000bd_2 p c fact other
example : check_cdf282c000bd_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_cdf282c000bd_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cdf282c000bd_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省林木林地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1a2333170
原文
第二条　本省行政区域内林木林地权属争议处理，适用本条例。
本条例所称林木林地权属争议，是指因林木林地所有权或者使用权的归属而产生的争议。
地域和事项 · 「本省行政区域内林木林地权属争议处理，适用本条例。」
-/
def domain_4d05489d519a_2 : Domain := ⟨"福建省", "", "林木林地权属争议处理", false⟩
def check_4d05489d519a_2 := route domain_4d05489d519a_2
theorem rule_4d05489d519a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4d05489d519a_2 p c fact other = .included ↔ territory domain_4d05489d519a_2 p c ∧
    fact domain_4d05489d519a_2.subject = .yes ∧ (domain_4d05489d519a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4d05489d519a_2 p c fact other
example : check_4d05489d519a_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_4d05489d519a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4d05489d519a_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省林权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128026bb34407
原文
第六条　申请林权登记的，应当提交下列材料：
(一)林权登记申请表；
(二)申请人的身份证明；
(三)申请登记事项的证明材料；
(四)法律、法规规定的其他有关材料。
申请变更、注销登记的，还应当提交《中华人民共和国林权证》。
分项义务 · 「申请林权登记的，应当提交下列材料：」
-/
def check_b1c0ba6a5e92_6 := review .obligation 4
theorem rule_b1c0ba6a5e92_6 (xs : List Item) :
    check_b1c0ba6a5e92_6 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b1c0ba6a5e92_6 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b1c0ba6a5e92_6 (List.replicate 4 .yes) = .clear := by decide
example : check_b1c0ba6a5e92_6 (List.replicate 4 .unknown) = .pending := by decide
example : check_b1c0ba6a5e92_6 (List.replicate 3 .no) = .wrongCount := by decide

/- 《福建省林权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128026bb34407
原文
第十九条　《中华人民共和国林权证》记载的内容有下列情形之一的，应当申请变更登记：
(一)林权权利人发生变化的；
(二)林地面积发生变化的；
(三)林地使用期发生变化的；
(四)林种、主要树种等记载内容发生变化的。
林权权利人、利害关系人认为林权登记事项错误的，可以申请更正登记。
列举情形之一 · 「《中华人民共和国林权证》记载的内容有下列情形之一的，应当申请变更登记：」
-/
def check_b1c0ba6a5e92_19 := review .alternative 4
theorem rule_b1c0ba6a5e92_19 (xs : List Item) :
    check_b1c0ba6a5e92_19 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_b1c0ba6a5e92_19 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_b1c0ba6a5e92_19 (List.replicate 4 .no) = .clear := by decide
example : check_b1c0ba6a5e92_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_b1c0ba6a5e92_19 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《福建省林权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128026bb34407
原文
第三十条　申请林权抵押登记的，应当提交下列材料：
(一)林权抵押登记申请表；
(二)申请人的身份证明；
(三)主合同、抵押合同；
(四)《中华人民共和国林权证》；
(五)法律、法规规定的其他有关材料。
当事人申请抵押变更、注销登记的，还应当提交相应的证明材料。
共有林权权利人就全部共有林权申请抵押登记的，还应当提交其他共有人同意抵押的证明材料。
分项义务 · 「申请林权抵押登记的，应当提交下列材料：」
-/
def check_b1c0ba6a5e92_30 := review .obligation 5
theorem rule_b1c0ba6a5e92_30 (xs : List Item) :
    check_b1c0ba6a5e92_30 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b1c0ba6a5e92_30 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b1c0ba6a5e92_30 (List.replicate 5 .yes) = .clear := by decide
example : check_b1c0ba6a5e92_30 (List.replicate 5 .unknown) = .pending := by decide
example : check_b1c0ba6a5e92_30 (List.replicate 4 .no) = .wrongCount := by decide

/- 《福建省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5532e3580
原文
第二条　本条例适用于本省行政区域内森林火灾的预防和扑救。
地域和事项 · 「本条例适用于本省行政区域内森林火灾的预防和扑救。」
-/
def domain_7241dc953955_2 : Domain := ⟨"福建省", "", "森林火灾的预防和扑救", false⟩
def check_7241dc953955_2 := route domain_7241dc953955_2
theorem rule_7241dc953955_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7241dc953955_2 p c fact other = .included ↔ territory domain_7241dc953955_2 p c ∧
    fact domain_7241dc953955_2.subject = .yes ∧ (domain_7241dc953955_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7241dc953955_2 p c fact other
example : check_7241dc953955_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_7241dc953955_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7241dc953955_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省武夷山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f328955ed1834
原文
第二条　本条例适用于本省行政区域内列入联合国教科文组织《世界遗产名录》的武夷山世界文化和自然遗产(以下简称武夷山世界遗产)的保护和管理。
本条例所称的武夷山世界遗产的保护范围包括风景名胜区(文化和自然景观保护区)、城村汉城遗址保护区、自然保护区(生物多样性保护区)和九曲溪生态保护区。
地域和事项 · 「本条例适用于本省行政区域内列入联合国教科文组织《世界遗产名录》的武夷山世界文化和自然遗产(以下简称武夷山世界遗产)的保护和管理。」
-/
def domain_0bc4ca759e9e_2 : Domain := ⟨"福建省", "", "列入联合国教科文组织《世界遗产名录》的武夷山世界文化和自然遗产(以下简称武夷山世界遗产)的保护和管理", false⟩
def check_0bc4ca759e9e_2 := route domain_0bc4ca759e9e_2
theorem rule_0bc4ca759e9e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0bc4ca759e9e_2 p c fact other = .included ↔ territory domain_0bc4ca759e9e_2 p c ∧
    fact domain_0bc4ca759e9e_2.subject = .yes ∧ (domain_0bc4ca759e9e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0bc4ca759e9e_2 p c fact other
example : check_0bc4ca759e9e_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_0bc4ca759e9e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0bc4ca759e9e_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文
第二条　本省行政区域内武夷山国家公园的保护、建设和管理，适用本条例。
本条例所称的武夷山国家公园是指武夷山国家公园福建片区，具体范围以国家公布的为准。
地域和事项 · 「本省行政区域内武夷山国家公园的保护、建设和管理，适用本条例。」
-/
def domain_3111ea86d4ef_2 : Domain := ⟨"福建省", "", "武夷山国家公园的保护、建设和管理", false⟩
def check_3111ea86d4ef_2 := route domain_3111ea86d4ef_2
theorem rule_3111ea86d4ef_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3111ea86d4ef_2 p c fact other = .included ↔ territory domain_3111ea86d4ef_2 p c ∧
    fact domain_3111ea86d4ef_2.subject = .yes ∧ (domain_3111ea86d4ef_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3111ea86d4ef_2 p c fact other
example : check_3111ea86d4ef_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_3111ea86d4ef_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3111ea86d4ef_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文
第二条　本省行政区域内促进民营经济发展工作，适用本条例。
地域和事项 · 「本省行政区域内促进民营经济发展工作，适用本条例。」
-/
def domain_7598e0f34fdd_2 : Domain := ⟨"福建省", "", "促进民营经济发展工作", false⟩
def check_7598e0f34fdd_2 := route domain_7598e0f34fdd_2
theorem rule_7598e0f34fdd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7598e0f34fdd_2 p c fact other = .included ↔ territory domain_7598e0f34fdd_2 p c ∧
    fact domain_7598e0f34fdd_2.subject = .yes ∧ (domain_7598e0f34fdd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7598e0f34fdd_2 p c fact other
example : check_7598e0f34fdd_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_7598e0f34fdd_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7598e0f34fdd_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文
第二条　本条例适用于本省行政区域内的江河、湖泊、水库、渠道等地表水体以及地下水体的污染防治。
地域和事项 · 「本条例适用于本省行政区域内的江河、湖泊、水库、渠道等地表水体以及地下水体的污染防治。」
-/
def domain_b68f96ee18c7_2 : Domain := ⟨"福建省", "", "的江河、湖泊、水库、渠道等地表水体以及地下水体的污染防治", false⟩
def check_b68f96ee18c7_2 := route domain_b68f96ee18c7_2
theorem rule_b68f96ee18c7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b68f96ee18c7_2 p c fact other = .included ↔ territory domain_b68f96ee18c7_2 p c ∧
    fact domain_b68f96ee18c7_2.subject = .yes ∧ (domain_b68f96ee18c7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b68f96ee18c7_2 p c fact other
example : check_b68f96ee18c7_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_b68f96ee18c7_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b68f96ee18c7_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c121726aeb
原文
第二条　在本省行政区域内保护、开发、利用、配置、节约、管理水资源，适用本条例。
本条例所称水资源，包括地表水和地下水。
地域和事项 · 「在本省行政区域内保护、开发、利用、配置、节约、管理水资源，适用本条例。」
-/
def domain_2cd644869775_2 : Domain := ⟨"福建省", "", "保护、开发、利用、配置、节约、管理水资源", false⟩
def check_2cd644869775_2 := route domain_2cd644869775_2
theorem rule_2cd644869775_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2cd644869775_2 p c fact other = .included ↔ territory domain_2cd644869775_2 p c ∧
    fact domain_2cd644869775_2.subject = .yes ∧ (domain_2cd644869775_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2cd644869775_2 p c fact other
example : check_2cd644869775_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_2cd644869775_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2cd644869775_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省治理公路货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a214e42310d94
原文
第十三条　从事煤炭、建材、土石方等货物装载以及物流园区、货运站（场）、港口码头、火车站等经营者（以下统称货物装载源头单位），应当遵守下列规定：
（一）建立货物运输安全生产责任制度；
（二）明确装载、计量、放行等有关从业人员职责；
（三）配置符合国家标准的称重用计量器具和监控设备，确保正常使用，称重用计量器具应当依法取得计量检定证书；
（四）建立健全货物运输车辆装载、配载的登记、统计台账，如实出具装载、配载证明，登记、统计台账至少保存一年；
（五）接受监管部门的监督检查，如实提供有关情况和资料。
货物运输车辆驾驶人应当随车携带装载、配载证明或者其他有关证明。
设区的市、县级人民政府应当确定本行政区域货物装载源头单位名录，向社会公布并定期更新。
分项义务 · 「从事煤炭、建材、土石方等货物装载以及物流园区、货运站（场）、港口码头、火车站等经营者（以下统称货物装载源头单位），应当遵守下列规定：」
-/
def check_a068e8f87dec_13 := review .obligation 5
theorem rule_a068e8f87dec_13 (xs : List Item) :
    check_a068e8f87dec_13 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_a068e8f87dec_13 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_a068e8f87dec_13 (List.replicate 5 .yes) = .clear := by decide
example : check_a068e8f87dec_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_a068e8f87dec_13 (List.replicate 4 .no) = .wrongCount := by decide

/- 《福建省治理公路货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a214e42310d94
原文
第十四条　货物装载源头单位不得有下列行为：
（一）为无号牌或者无合法有效证件的货物运输车辆装载、配载货物；
（二）放行违法超限超载车辆出站（场）。
任何单位和个人不得提供、出具虚假装载、配载证明，指使、强令货物运输车辆驾驶人违法超限超载运输。
分项禁止 · 「货物装载源头单位不得有下列行为：」
-/
def check_a068e8f87dec_14 := review .prohibition 2
theorem rule_a068e8f87dec_14 (xs : List Item) :
    check_a068e8f87dec_14 xs = .prohibited ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 2 xs
example : check_a068e8f87dec_14 (.yes :: List.replicate 1 .unknown) = .prohibited := by decide
example : check_a068e8f87dec_14 (List.replicate 2 .no) = .clear := by decide
example : check_a068e8f87dec_14 (List.replicate 2 .unknown) = .pending := by decide
example : check_a068e8f87dec_14 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《福建省治理公路货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a214e42310d94
原文
第二十七条　货物运输车辆驾驶人经过车辆路面动态检测技术监控区域时，不得有下列行为：
（一）不按照规定车道、违反信号指示标识、超过规定速度行驶以及逆向行驶、违反规定停车等；
（二）遮挡、污损、未悬挂车辆号牌，或者使用伪造、变造的车辆号牌；
（三）故意采取急刹车、多车辆并排、首尾紧随或者偏离称重装置等方式逃避检测。
货物运输车辆驾驶人经过固定站点检测区域时，应当按照超限超载检测指示标志或者执法人员的指挥接受检测，不得故意堵塞通行车道、强行通行或者以其他方式扰乱检测秩序。
分项禁止 · 「货物运输车辆驾驶人经过车辆路面动态检测技术监控区域时，不得有下列行为：」
-/
def check_a068e8f87dec_27 := review .prohibition 3
theorem rule_a068e8f87dec_27 (xs : List Item) :
    check_a068e8f87dec_27 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_a068e8f87dec_27 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_a068e8f87dec_27 (List.replicate 3 .no) = .clear := by decide
example : check_a068e8f87dec_27 (List.replicate 3 .unknown) = .pending := by decide
example : check_a068e8f87dec_27 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《福建省沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcd4f2704b4e
原文
第十九条　采伐防风固沙林应当遵守下列规定：
（一）沿海岸线内侧向外划分三个以上相同宽度的采伐带，每条采伐带最大宽度不得超过五十米，实行隔带采伐； 
（二）采伐片林，沿主风害垂直方向划分采伐带，每条采伐带最大宽度不得超过五十米，面积不得超过十五亩，实行隔带采伐；
（三）防风固沙林采伐后应当于当年或者次年造林更新，更新林带的幼树高不足五米的，不得采伐其他老林带。
分项义务 · 「采伐防风固沙林应当遵守下列规定：」
-/
def check_dadd7591e1dd_19 := review .obligation 3
theorem rule_dadd7591e1dd_19 (xs : List Item) :
    check_dadd7591e1dd_19 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_dadd7591e1dd_19 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_dadd7591e1dd_19 (List.replicate 3 .yes) = .clear := by decide
example : check_dadd7591e1dd_19 (List.replicate 3 .unknown) = .pending := by decide
example : check_dadd7591e1dd_19 (List.replicate 2 .no) = .wrongCount := by decide

/- 《福建省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5f866f78
原文
第六条　县级以上地方人民政府司法行政部门主管本行政区域法治宣传教育工作，履行下列职责：
（一）组织、指导、协调法治宣传教育工作；
（二）建立健全法治宣传教育工作制度；
（三）制定并组织实施法治宣传教育中长期规划和年度计划；
（四）推动法治实践活动；
（五）检查、考核法治宣传教育工作；
（六）办理法治宣传教育的其他事项。
乡（镇）、街道司法所在人民调解、安置帮教、社区矫正等工作中应当开展有针对性的法治宣传教育。
分项义务 · 「县级以上地方人民政府司法行政部门主管本行政区域法治宣传教育工作，履行下列职责：」
-/
def check_a256317e1ab8_6 := review .obligation 6
theorem rule_a256317e1ab8_6 (xs : List Item) :
    check_a256317e1ab8_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_a256317e1ab8_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_a256317e1ab8_6 (List.replicate 6 .yes) = .clear := by decide
example : check_a256317e1ab8_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_a256317e1ab8_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《福建省浅海滩涂水产增养殖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c62af26b15
原文
第二十条　从事浅海、滩涂水产增养殖活动应当遵守下列规定：
（一）按照水产养殖证核定的用途、范围、面积、期限进行生产；
（二）增养殖密度和种类应当符合布局规划的要求；
（三）不得向养殖海域投放剧毒的化学药品；
（四）不得向养殖海域倾倒生产、生活垃圾；
（五）不得将废弃的养殖设施弃置于养殖海域；
（六）病、死鱼体和贝体应当及时处理，不得污染环境。
严格控制直接向养殖场所投喂鱼糜制品，推广使用浮性配合饲料，防止海水水质富营养化。
分项义务 · 「从事浅海、滩涂水产增养殖活动应当遵守下列规定：」
-/
def check_c9b5488f0aca_20 := review .obligation 6
theorem rule_c9b5488f0aca_20 (xs : List Item) :
    check_c9b5488f0aca_20 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c9b5488f0aca_20 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c9b5488f0aca_20 (List.replicate 6 .yes) = .clear := by decide
example : check_c9b5488f0aca_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_c9b5488f0aca_20 (List.replicate 5 .no) = .wrongCount := by decide

/- 《福建省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c02f486adb
原文
第五条　沿海县级以上地方人民政府海洋行政主管部门应当会同同级有关部门，依据上一级海洋功能区划，依法编制、报批本级海洋功能区划。
任何单位和个人不得擅自改变海洋功能区划。但有下列情形之一的，经原批准机关批准可以修改海洋功能区划：
（一）海域自然资源和自然环境等发生重大变化的；
（二）公共利益、国家安全需要的；
（三）大型能源、交通等基础设施建设和临港产业发展需要的。
修改海洋功能区划，由原编制机关会同同级有关部门组织专家进行科学论证并提出修改方案，报原批准机关批准。法律、法规另有规定的从其规定。
列举情形之一 · 「但有下列情形之一的，经原批准机关批准可以修改海洋功能区划：」
-/
def check_5d90097a694d_5 := review .alternative 3
theorem rule_5d90097a694d_5 (xs : List Item) :
    check_5d90097a694d_5 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_5d90097a694d_5 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_5d90097a694d_5 (List.replicate 3 .no) = .clear := by decide
example : check_5d90097a694d_5 (List.replicate 3 .unknown) = .pending := by decide
example : check_5d90097a694d_5 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《福建省海岸治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05a1a30e6df4
原文
第二十二条　未经有关部门批准，出海船舶和人员不得有下列行为：
（一）进入、停靠国家禁止或者限制进入的海域、岛屿；
（二）搭靠外国船舶和港澳台船舶（以下统称境外船舶）；
（三）将境外船舶引领到未向其开放的港口、锚地。
出海船舶和人员因不可抗力等原因发生前款情形的，原因消除后应当及时离开，并在返港后二十四小时内向当地公安机关报告。
分项禁止 · 「未经有关部门批准，出海船舶和人员不得有下列行为：」
-/
def check_2a297d8fe7c6_22 := review .prohibition 3
theorem rule_2a297d8fe7c6_22 (xs : List Item) :
    check_2a297d8fe7c6_22 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_2a297d8fe7c6_22 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_2a297d8fe7c6_22 (List.replicate 3 .no) = .clear := by decide
example : check_2a297d8fe7c6_22 (List.replicate 3 .unknown) = .pending := by decide
example : check_2a297d8fe7c6_22 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文
第二条　本省行政区域内的消防工作以及相关应急救援工作，适用本条例。
地域和事项 · 「本省行政区域内的消防工作以及相关应急救援工作，适用本条例。」
-/
def domain_ef8e53219b83_2 : Domain := ⟨"福建省", "", "的消防工作以及相关应急救援工作", false⟩
def check_ef8e53219b83_2 := route domain_ef8e53219b83_2
theorem rule_ef8e53219b83_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ef8e53219b83_2 p c fact other = .included ↔ territory domain_ef8e53219b83_2 p c ∧
    fact domain_ef8e53219b83_2.subject = .yes ∧ (domain_ef8e53219b83_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ef8e53219b83_2 p c fact other
example : check_ef8e53219b83_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_ef8e53219b83_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ef8e53219b83_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800d7d84242
原文
第二条　在本省行政区域内从事港口规划、建设、维护、经营、管理及其相关的活动，适用本条例。
地域和事项 · 「在本省行政区域内从事港口规划、建设、维护、经营、管理及其相关的活动，适用本条例。」
-/
def domain_5ab1fd097ab2_2 : Domain := ⟨"福建省", "", "从事港口规划、建设、维护、经营、管理及其相关的活动", false⟩
def check_5ab1fd097ab2_2 := route domain_5ab1fd097ab2_2
theorem rule_5ab1fd097ab2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5ab1fd097ab2_2 p c fact other = .included ↔ territory domain_5ab1fd097ab2_2 p c ∧
    fact domain_5ab1fd097ab2_2.subject = .yes ∧ (domain_5ab1fd097ab2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5ab1fd097ab2_2 p c fact other
example : check_5ab1fd097ab2_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_5ab1fd097ab2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5ab1fd097ab2_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800d7d84242
原文
第十四条　申请使用港口岸线，应当提交下列材料：
（一）使用港口岸线申请书；
（二）使用港口岸线项目工程可行性研究报告批复文件或核准文件；
（三）建设项目选址意见书；
（四）法律、法规规定的需要提交的其他材料。
分项义务 · 「申请使用港口岸线，应当提交下列材料：」
-/
def check_5ab1fd097ab2_14 := review .obligation 4
theorem rule_5ab1fd097ab2_14 (xs : List Item) :
    check_5ab1fd097ab2_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_5ab1fd097ab2_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_5ab1fd097ab2_14 (List.replicate 4 .yes) = .clear := by decide
example : check_5ab1fd097ab2_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_5ab1fd097ab2_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《福建省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800d7d84242
原文
第二十九条　对码头、堆场等合法享有独占地位的港口经营人，不得实施下列行为：
（一）限制船舶代理、货运代理、理货、船舶物料供应等港口配套服务经营人及其交通工具进入港区从事合法经营活动；
（二）强迫其服务对象接受指定服务；
（三）违背服务对象的意愿附加其他条件。
分项禁止 · 「对码头、堆场等合法享有独占地位的港口经营人，不得实施下列行为：」
-/
def check_5ab1fd097ab2_29 := review .prohibition 3
theorem rule_5ab1fd097ab2_29 (xs : List Item) :
    check_5ab1fd097ab2_29 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_5ab1fd097ab2_29 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_5ab1fd097ab2_29 (List.replicate 3 .no) = .clear := by decide
example : check_5ab1fd097ab2_29 (List.replicate 3 .unknown) = .pending := by decide
example : check_5ab1fd097ab2_29 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文
第二十七条　管道燃气经营者应当遵守下列规定：
（一）按照特许经营协议约定，开展投资、建设、经营和服务；
（二）具有符合国家标准、行业标准的储气能力；
（三）对管理的燃气设施进行运行、维护、抢修和更新改造；
（四）对从业人员开展燃气安全知识和操作技能培训；
（五）接受有关部门对经营成本、产品、价格、安全生产和服务质量的监督检查和审计；
（六）将年度经营计划及经营情况等报告所在地燃气管理部门；
（七）法律、法规和规章的其他规定。
分项义务 · 「管道燃气经营者应当遵守下列规定：」
-/
def check_1289ae3a3fe4_27 := review .obligation 7
theorem rule_1289ae3a3fe4_27 (xs : List Item) :
    check_1289ae3a3fe4_27 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_1289ae3a3fe4_27 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_1289ae3a3fe4_27 (List.replicate 7 .yes) = .clear := by decide
example : check_1289ae3a3fe4_27 (List.replicate 7 .unknown) = .pending := by decide
example : check_1289ae3a3fe4_27 (List.replicate 6 .no) = .wrongCount := by decide

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文
第三十条　瓶装燃气经营者应当遵守下列规定：
（一）保障燃气正常供应，不得擅自停止供气、更换气种或者迁移燃气供应站；
（二）建立用户服务信息制度，实行实名制销售，建立用户档案；
（三）燃气气瓶灌装作业进行全程监督，重点部位实行二十四小时视频监控；
（四）燃气气瓶充气量的误差不得超过国家规定标准；
（五）加强对燃气气瓶运输、配送车辆安全管理和服务人员培训；
（六）法律、法规和规章的其他规定。
瓶装燃气经营者因突发情况确需停止供气的，应当及时向当地人民政府燃气管理部门报告，并对用户后续燃气供应做出妥善安排。
分项义务 · 「瓶装燃气经营者应当遵守下列规定：」
-/
def check_1289ae3a3fe4_30 := review .obligation 6
theorem rule_1289ae3a3fe4_30 (xs : List Item) :
    check_1289ae3a3fe4_30 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_1289ae3a3fe4_30 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_1289ae3a3fe4_30 (List.replicate 6 .yes) = .clear := by decide
example : check_1289ae3a3fe4_30 (List.replicate 6 .unknown) = .pending := by decide
example : check_1289ae3a3fe4_30 (List.replicate 5 .no) = .wrongCount := by decide

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文
第三十三条　燃气经营者不得有下列行为：
（一）拒绝向市政燃气管网覆盖范围内符合用气条件的单位或者个人供气；
（二）倒卖、抵押、出租、出借、转让、涂改燃气经营许可证；
（三）擅自停止供气、调整供气量，或者未经审批擅自停业或者歇业；
（四）向未取得燃气经营许可证的单位或者个人提供用于销售的燃气；
（五）在不具备安全条件的场所储存燃气；
（六）向不具备安全条件的场所供应燃气；
（七）要求用户购买其指定的燃气产品或者接受其提供的服务；
（八）向餐饮用气场所提供气液两相气瓶；
（九）销售未经许可的充装单位充装的瓶装燃气；
（十）擅自为非自有气瓶充装燃气；
（十一）直接用燃气槽车充装燃气气瓶；
（十二）冒用其他企业名称或者标识从事燃气经营、服务活动；
（十三）拒绝或者以其他理由变相拒绝有关部门对其供应配送的燃气或者燃气设施、燃气燃烧器具及配件进行抽检；
（十四）委托未依法取得相应危险货物运输资质的企业承运燃气；
（十五）法律、法规规定的其他情形。
分项禁止 · 「燃气经营者不得有下列行为：」
-/
def check_1289ae3a3fe4_33 := review .prohibition 15
theorem rule_1289ae3a3fe4_33 (xs : List Item) :
    check_1289ae3a3fe4_33 xs = .prohibited ↔ xs.length = 15 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 15 xs
example : check_1289ae3a3fe4_33 (.yes :: List.replicate 14 .unknown) = .prohibited := by decide
example : check_1289ae3a3fe4_33 (List.replicate 15 .no) = .clear := by decide
example : check_1289ae3a3fe4_33 (List.replicate 15 .unknown) = .pending := by decide
example : check_1289ae3a3fe4_33 (List.replicate 14 .yes) = .wrongCount := by decide

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文
第二十二条　业主委员会按照业主大会议事规则、管理规约、业主委员会章程，依法维护业主合法权益，促进小区和谐，履行下列职责：
（一）执行业主大会的决定和决议；
（二）召集业主大会会议，报告物业管理的实施情况；
（三）代表业主与物业服务企业签订物业服务合同；
（四）协调业主之间、业主与物业服务企业之间的关系；
（五）督促业主履行管理规约，交纳物业服务费、专项维修资金和水电公摊费等相关费用；
（六）及时了解业主、物业使用人的意见和建议，监督物业服务企业履行物业服务合同，并定期审核由业主分摊的公共费用；
（七）就涉及全体业主的物业管理纠纷依法参加诉讼；
（八）根据业主大会授权在金融机构开设专项维修资金和业主大会专户，并按照法律、法规以及国家和本省的有关规定使用和管理；
（九）审议业主和物业服务企业提出的维修、更新、改造物业共用部位、共用设施设备的申请；
（十）定期公布专项维修资金使用和利用共用部位、共用设施设备的经营性收支情况；
（十一）对任意弃置垃圾、排放污染物或者噪声、违反规定饲养动物、违章搭建、侵占通道、拒付物业服务费等损害他人合法权益的行为，有权依照法律、法规以及管理规约，请求行为人停止侵害、排除妨碍、消除危险、恢复原状、赔偿损失；
（十二）业主大会赋予的其他职责。
业主委员会作出涉及业主权益或者基层治理事项的决定，应当依法召开业主委员会会议。
业主委员会会议召集程序、表决方式或者作出的决定内容违反法律、法规、管理规约、业主委员会章程的，所在地的县（市、区）人民政府物业管理主管部门或者乡（镇）人民政府、街道办事处，应当责令限期改正或者撤销其决定，并通告全体业主。
业主大会已成立但未选举产生业主委员会，或者业主委员会任期届满未如期换届改选的，可以由乡（镇）人民政府或者街道办事处、村（居）民委员会、建设单位、业主代表等组成临时物业管理委员会，就住宅小区共同管理事项征求业主意见，形成业主共同决定，并代为履行协调业主之间及业主与物业服务企业之间关系、督促业主履行有关交费义务、监督物业服务企业履行物业服务合同等业主委员会的职责。业主大会选举产生业主委员会或者改选新的业主委员会后，临时物业管理委员会解散。临时物业管理委员会产生办法由省人民政府物业管理主管部门制定，报省人民政府批准后执行。
分项义务 · 「业主委员会按照业主大会议事规则、管理规约、业主委员会章程，依法维护业主合法权益，促进小区和谐，履行下列职责：」
-/
def check_52156570acf2_22 := review .obligation 12
theorem rule_52156570acf2_22 (xs : List Item) :
    check_52156570acf2_22 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_52156570acf2_22 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_52156570acf2_22 (List.replicate 12 .yes) = .clear := by decide
example : check_52156570acf2_22 (List.replicate 12 .unknown) = .pending := by decide
example : check_52156570acf2_22 (List.replicate 11 .no) = .wrongCount := by decide

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文
第三十八条　物业服务企业在物业服务活动中应当履行下列义务：
（一）按照物业服务合同、国家和本省有关物业服务的规范提供物业服务；
（二）定期对物业的共用部位、共用设施设备进行养护，按照物业服务合同约定组织维修，并将物业的共用部位、共用设施设备的使用方法、维护要求、注意事项等在物业服务区域内醒目位置予以公示；
（三）做好物业维修、养护、更新及其费用收支记录，妥善保管物业档案资料和有关财务账册，建立物业服务信息平台，为业主提供免费查询服务；
（四）落实安防人员、设施及安保措施，确保安防监控设施正常运转；
（五）维护物业服务区域环境卫生，引导业主进行垃圾分类处理；
（六）实行二十四小时值班制，建立和完善物业服务工作应急预案，及时处理物业服务中的突发事件及日常纠纷；
（七）听取业主委员会、业主、物业使用人的意见，改进和完善物业服务；
（八）法律、法规规定和物业服务合同约定的其他义务。
除有关国家机关依法调取外，未经业主、物业使用人书面同意，物业服务企业不得向其他单位和个人出售或者提供业主、物业使用人的个人信息。
分项义务 · 「物业服务企业在物业服务活动中应当履行下列义务：」
-/
def check_52156570acf2_38 := review .obligation 8
theorem rule_52156570acf2_38 (xs : List Item) :
    check_52156570acf2_38 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_52156570acf2_38 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_52156570acf2_38 (List.replicate 8 .yes) = .clear := by decide
example : check_52156570acf2_38 (List.replicate 8 .unknown) = .pending := by decide
example : check_52156570acf2_38 (List.replicate 7 .no) = .wrongCount := by decide

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文
第五十条　业主或者物业使用人对物业的使用与维护，应当遵守法律、法规、管理规约或者临时管理规约的规定，以及业主大会、业主委员会、临时物业管理委员会的决定，遵守公序良俗，维护良好邻里关系，不得损害公共利益和他人合法权益，禁止在物业服务区域内从事下列行为：
（一）擅自拆改房屋承重结构，在外墙开设门窗、破坏外立面，改变设计图纸确定的卫生间、厨房位置；
（二）侵占或者损坏公共场地、共用部位、共用设施设备；
（三）违章搭盖建筑物、构筑物，挖掘房屋地下空间；
（四）擅自改变规划用途，将住宅、车位（库）、储藏间改变为经营性用房；
（五）违反规定弃置垃圾、排放污染物和抛掷杂物，高空抛物；
（六）在建筑物、构筑物上涂写、刻画或者违反规定悬挂、张贴宣传品；
（七）堆放杂物以及易燃、易爆、剧毒或者含有放射性物质的物品，排放有毒、有害物质或者噪声；
（八）损坏消防设施，占用、堵塞、封闭消防通道或者消防车登高操作场地；
（九）损坏公共安全技术防范装置或者治安防范设施；
（十）从事妨碍业主正常生活的经营活动；
（十一）乱停放机动车和非机动车，违规布设电动汽车、电动自行车、电动摩托车充电装置；
（十二）违反法律、法规和管理规约的规定饲养动物；
（十三）法律、法规禁止的其他行为。
业主、物业使用人饲养犬只的，不得干扰他人正常生活，不得破坏环境卫生和公共设施；携犬出户时，应当束犬链牵引，携大型犬出户时，还应当为大型犬配戴嘴套。
分项禁止 · 「业主或者物业使用人对物业的使用与维护，应当遵守法律、法规、管理规约或者临时管理规约的规定，以及业主大会、业主委员会、临时物业管理委员会的决定，遵守公序良俗，维护良好邻里关系，不得损害公共利益和他人合法权益，禁止在物业服务区域内从事下列行为：」
-/
def check_52156570acf2_50 := review .prohibition 13
theorem rule_52156570acf2_50 (xs : List Item) :
    check_52156570acf2_50 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_52156570acf2_50 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_52156570acf2_50 (List.replicate 13 .no) = .clear := by decide
example : check_52156570acf2_50 (List.replicate 13 .unknown) = .pending := by decide
example : check_52156570acf2_50 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文
第六十六条　省人民政府物业管理主管部门履行下列职责：
（一）研究制定全省物业管理活动相关政策；
（二）建立全省物业管理行业监管和信用信息平台；
（三）负责全省专项维修资金管理工作；
（四）制定临时管理规约、管理规约、业主大会议事规则、物业服务合同（前期物业服务合同）示范文本；
（五）制定物业行业服务规范；
（六）法律、法规规定的其他职责。
分项义务 · 「省人民政府物业管理主管部门履行下列职责：」
-/
def check_52156570acf2_66 := review .obligation 6
theorem rule_52156570acf2_66 (xs : List Item) :
    check_52156570acf2_66 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_52156570acf2_66 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_52156570acf2_66 (List.replicate 6 .yes) = .clear := by decide
example : check_52156570acf2_66 (List.replicate 6 .unknown) = .pending := by decide
example : check_52156570acf2_66 (List.replicate 5 .no) = .wrongCount := by decide

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文
第六十七条　设区的市、县（市、区）人民政府物业管理主管部门或者其委托的物业管理机构履行下列职责：
（一）组织实施物业管理的法律法规；
（二）负责制定本辖区物业管理相关政策；
（三）负责本辖区物业管理行业信用信息的征集、考核、评价、汇总和核查工作；
（四）负责物业服务区域核定和物业服务合同备案，指导和监督前期物业承接查验；
（五）负责前期物业管理项目招标投标管理和专项维修资金监管；
（六）定期开展物业服务质量、服务行为和日常监管检查；
（七）建立、维护物业服务和管理电子信息平台；
（八）建立物业管理投诉登记制度，公布投诉电话；
（九）建立本辖区物业管理项目档案。
分项义务 · 「设区的市、县（市、区）人民政府物业管理主管部门或者其委托的物业管理机构履行下列职责：」
-/
def check_52156570acf2_67 := review .obligation 9
theorem rule_52156570acf2_67 (xs : List Item) :
    check_52156570acf2_67 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_52156570acf2_67 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_52156570acf2_67 (List.replicate 9 .yes) = .clear := by decide
example : check_52156570acf2_67 (List.replicate 9 .unknown) = .pending := by decide
example : check_52156570acf2_67 (List.replicate 8 .no) = .wrongCount := by decide

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文
第七十一条　村（居）民委员会应当协助和配合乡（镇）人民政府或者街道办事处做好物业管理相关工作，并履行下列职责：
（一）组织开展社区物业管理政策法规宣传；
（二）教育引导居民参与支持物业管理，按时交纳物业服务费；
（三）指导监督业主大会、业主委员会依法开展工作；
（四）协助乡（镇）人民政府或者街道办事处组织成立业主大会和业主委员会换届选举工作；
（五）及时协调化解物业管理矛盾和纠纷；
（六）配合有关部门对社区物业服务企业或者老旧小区管理服务单位物业服务情况进行考评。
分项义务 · 「村（居）民委员会应当协助和配合乡（镇）人民政府或者街道办事处做好物业管理相关工作，并履行下列职责：」
-/
def check_52156570acf2_71 := review .obligation 6
theorem rule_52156570acf2_71 (xs : List Item) :
    check_52156570acf2_71 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_52156570acf2_71 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_52156570acf2_71 (List.replicate 6 .yes) = .clear := by decide
example : check_52156570acf2_71 (List.replicate 6 .unknown) = .pending := by decide
example : check_52156570acf2_71 (List.replicate 5 .no) = .wrongCount := by decide

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文
第二条　在本省行政区域内从事牲畜屠宰及其监督管理活动，适用本条例。
本条例所称牲畜，是指猪、牛、羊。
本条例所称牲畜产品，是指牲畜屠宰后未经加工的胴体、肉、脂、脏器、血液、骨、头、蹄、皮。
地域和事项 · 「在本省行政区域内从事牲畜屠宰及其监督管理活动，适用本条例。」
-/
def domain_f61940fa982d_2 : Domain := ⟨"福建省", "", "从事牲畜屠宰及其监督管理活动", false⟩
def check_f61940fa982d_2 := route domain_f61940fa982d_2
theorem rule_f61940fa982d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f61940fa982d_2 p c fact other = .included ↔ territory domain_f61940fa982d_2 p c ∧
    fact domain_f61940fa982d_2.subject = .yes ∧ (domain_f61940fa982d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f61940fa982d_2 p c fact other
example : check_f61940fa982d_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_f61940fa982d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f61940fa982d_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd1d52474cf0
原文
第二条　在本省行政区域内从事国家级、省级生态公益林规划、建设、保护、利用和监督管理及其他相关活动，适用本条例。
本条例所称生态公益林，是指以维护和改善生态环境、保护生态平衡和生物多样性为主体功能，以提供公益性生态产品和服务为主要利用方向，按照国家规定和有关标准划定的森林、林木和林地，包括防护林和特种用途林。
地域和事项 · 「在本省行政区域内从事国家级、省级生态公益林规划、建设、保护、利用和监督管理及其他相关活动，适用本条例。」
-/
def domain_f4396bc09c9d_2 : Domain := ⟨"福建省", "", "从事国家级、省级生态公益林规划、建设、保护、利用和监督管理及其他相关活动", false⟩
def check_f4396bc09c9d_2 := route domain_f4396bc09c9d_2
theorem rule_f4396bc09c9d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f4396bc09c9d_2 p c fact other = .included ↔ territory domain_f4396bc09c9d_2 p c ∧
    fact domain_f4396bc09c9d_2.subject = .yes ∧ (domain_f4396bc09c9d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f4396bc09c9d_2 p c fact other
example : check_f4396bc09c9d_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_f4396bc09c9d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f4396bc09c9d_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd1d52474cf0
原文
第二十二条　生态公益林管护单位应当履行下列职责：
（一）根据生态公益林的分布特点、保护等级和管护难易程度，划定管护责任区；
（二）建立健全护林员的业务培训、指导、监督、管理、考核和奖励制度；
（三）维护生态公益林标志牌、检测仪器等护林设施；
（四）建立防火责任制，划定防火责任区，确定防火责任人，配备和维护防火设施设备；
（五）协助开展生态公益林的营造、抚育、防火和有害生物防治等工作；
（六）制止破坏生态公益林的行为；
（七）其他法律法规规定的管理保护职责。
鼓励采取政府购买服务的方式，向社会组织购买专业管护服务。
分项义务 · 「生态公益林管护单位应当履行下列职责：」
-/
def check_f4396bc09c9d_22 := review .obligation 7
theorem rule_f4396bc09c9d_22 (xs : List Item) :
    check_f4396bc09c9d_22 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_f4396bc09c9d_22 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_f4396bc09c9d_22 (List.replicate 7 .yes) = .clear := by decide
example : check_f4396bc09c9d_22 (List.replicate 7 .unknown) = .pending := by decide
example : check_f4396bc09c9d_22 (List.replicate 6 .no) = .wrongCount := by decide

/- 《福建省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bda2b8785d
原文
第二条　本省行政区域内的生态文明建设，适用本条例。
本条例所称生态文明建设，是指树立尊重自然、顺应自然、保护自然的生态文明理念，坚定走生产发展、生活富裕、生态良好的文明发展道路，为建设美丽福建，实现人与自然和谐共生而从事的各项建设及其相关活动。
地域和事项 · 「本省行政区域内的生态文明建设，适用本条例。」
-/
def domain_a6d04900bfbf_2 : Domain := ⟨"福建省", "", "的生态文明建设", false⟩
def check_a6d04900bfbf_2 := route domain_a6d04900bfbf_2
theorem rule_a6d04900bfbf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a6d04900bfbf_2 p c fact other = .included ↔ territory domain_a6d04900bfbf_2 p c ∧
    fact domain_a6d04900bfbf_2.subject = .yes ∧ (domain_a6d04900bfbf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a6d04900bfbf_2 p c fact other
example : check_a6d04900bfbf_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_a6d04900bfbf_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a6d04900bfbf_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b7e9566ac5
原文
第二条　本条例适用于本省行政区域内生态环境保护及其监督管理活动。
地域和事项 · 「本条例适用于本省行政区域内生态环境保护及其监督管理活动。」
-/
def domain_476cf185ee3b_2 : Domain := ⟨"福建省", "", "生态环境保护及其监督管理活动", false⟩
def check_476cf185ee3b_2 := route domain_476cf185ee3b_2
theorem rule_476cf185ee3b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_476cf185ee3b_2 p c fact other = .included ↔ territory domain_476cf185ee3b_2 p c ∧
    fact domain_476cf185ee3b_2.subject = .yes ∧ (domain_476cf185ee3b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_476cf185ee3b_2 p c fact other
example : check_476cf185ee3b_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_476cf185ee3b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_476cf185ee3b_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b7e9566ac5
原文
第四十八条　居民住宅楼、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层内禁止新建、改建、扩建排放油烟、异味、废气的餐饮服务项目。
经营餐饮服务的单位和个人应当遵守下列规定：
（一）设置餐饮业专用烟道，专用烟道的排放口高度和位置应当符合规范要求；
（二）噪声、振动排放符合规定标准；
（三）配备油烟净化装置和油水分离等设施，保证正常运行，实现污染物达标排放；
（四）将其产生的厨余垃圾交由具备法定条件的单位收集运输处理，不得直接排入公共水域、厕所、市政管道或者混入其他类型生活垃圾。
分项义务 · 「经营餐饮服务的单位和个人应当遵守下列规定：」
-/
def check_476cf185ee3b_48 := review .obligation 4
theorem rule_476cf185ee3b_48 (xs : List Item) :
    check_476cf185ee3b_48 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_476cf185ee3b_48 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_476cf185ee3b_48 (List.replicate 4 .yes) = .clear := by decide
example : check_476cf185ee3b_48 (List.replicate 4 .unknown) = .pending := by decide
example : check_476cf185ee3b_48 (List.replicate 3 .no) = .wrongCount := by decide

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文
第二十一条　禁止实施下列危害电力设施的行为：
(一)扰乱发电厂、变电站等生产区域的生产秩序，或者移动、损坏发电厂、变电站等场所内用于生产的设施、器材和安全警示标志；
(二)在危及发电设施附属的专用管沟(线)的保护区内，擅自取土、挖沙、采石、打桩、钻探、修坟和进行其他挖掘作业，兴建建筑物、构筑物，倾倒含有化学腐蚀物质的液体和其他废弃物；
(三)在发电厂、热电厂、变电站附近从事焚烧或者堆放易燃易爆物品、漂浮物，搭盖遮盖物等可能危及电力设施安全的；
(四)在火力发电厂的灰坝或者用于水力发电的水库大坝上挖掘取土，兴建建筑物、构筑物或者种植农作物等危害坝体安全的；
(五)损坏、封堵电力专用铁路、公路、桥梁、码头、航道和检修道路；
(六)放飞可能影响电力线路设施安全的升空物体或者在线路周围搭盖可能危及线路运行安全的遮盖物、垃圾场；
(七)挖掘、破坏、堵塞、占压架空电力线路接地装置；
(八)移动、损坏、拆卸电力线路的杆塔、变压器材、导线、拉线、控制信号传输线缆等设施或其标志；
(九)擅自攀登杆塔、搭接电力线路以及在杆塔上架设其他线路、安装其他设施；
(十)擅自开启、进入电力电缆沟、工井、隧道或者在地下电缆上浇灌水泥；
(十一)损坏海底、江河电缆或者管道,以及实施其他影响海底、江河电缆正常使用的；
(十二)其他危害电力设施的行为。
分项禁止 · 「禁止实施下列危害电力设施的行为：」
-/
def check_e3195043a382_21 := review .prohibition 12
theorem rule_e3195043a382_21 (xs : List Item) :
    check_e3195043a382_21 xs = .prohibited ↔ xs.length = 12 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 12 xs
example : check_e3195043a382_21 (.yes :: List.replicate 11 .unknown) = .prohibited := by decide
example : check_e3195043a382_21 (List.replicate 12 .no) = .clear := by decide
example : check_e3195043a382_21 (List.replicate 12 .unknown) = .pending := by decide
example : check_e3195043a382_21 (List.replicate 11 .yes) = .wrongCount := by decide

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文
第二十二条　禁止在法定的电力线路保护区内实施下列行为：
(一)在架空电力线路保护区内从事影响导线对地安全距离的填埋、铺垫，堆放、悬挂易漂浮的物体，垂钓，以及危及电力设施安全的野外用火；
(二)在架空电力线路保护区内堆放、储存易燃、易爆物品；
(三)在电力电缆线路保护区内钻探、打桩、挖掘或者超电缆盖板限荷碾压；
(四)在海底、江河电缆保护区内挖砂、钻探、打桩、抛锚、拖锚、底拖捕捞、养殖、超设计水深通航，港口和航道设施的正常建设维护除外；损坏海底电缆警示标志；
(五)其他危害电力线路安全的行为。
在架空电力线路保护区内的建筑物、构筑物上设置广告设施应当符合安全距离，并采取安全防范措施。
分项禁止 · 「禁止在法定的电力线路保护区内实施下列行为：」
-/
def check_e3195043a382_22 := review .prohibition 5
theorem rule_e3195043a382_22 (xs : List Item) :
    check_e3195043a382_22 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_e3195043a382_22 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_e3195043a382_22 (List.replicate 5 .no) = .clear := by decide
example : check_e3195043a382_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_e3195043a382_22 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文
第二十条　住宅小区的电梯使用管理单位除应当遵守本条例其他规定外，还应当遵守下列规定：
（一）在管理规约（包括临时管理规约）中应当规定电梯维护保养、检验、检测等日常运行费用和电梯更新、改造、修理等所需费用的筹集和使用规则；
（二）在物业服务合同（包括前期物业服务合同）中应当约定电梯安全使用管理方面的权利、义务和责任；
（三）物业服务费用中电梯费用的收支情况应当定期公布，接受业主的监督；
（四）电梯发生故障影响正常使用或者经检验、检测存在事故隐患的，使用管理单位应当及时组织修理。已成立业主委员会的，应当及时将修理情况报告业主委员会；未成立业主委员会的，应当在小区醒目位置公告相关情况。
电梯属于所有权人共有且未委托物业服务企业或者其他管理人管理的，共有人应当书面约定电梯管理人，负责电梯的日常使用管理工作。
分项义务 · 「住宅小区的电梯使用管理单位除应当遵守本条例其他规定外，还应当遵守下列规定：」
-/
def check_28cf3d04b0e9_20 := review .obligation 4
theorem rule_28cf3d04b0e9_20 (xs : List Item) :
    check_28cf3d04b0e9_20 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_28cf3d04b0e9_20 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_28cf3d04b0e9_20 (List.replicate 4 .yes) = .clear := by decide
example : check_28cf3d04b0e9_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_28cf3d04b0e9_20 (List.replicate 3 .no) = .wrongCount := by decide

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文
第三十一条　电梯维护保养单位发现电梯使用管理单位有下列情形之一的，应当及时向所在地特种设备安全监督管理部门报告：
（一）使用未办理使用登记的电梯；
（二）使用未经定期检验或者检验不合格的电梯；
（三）使用存在严重事故隐患、报停、报废的电梯；
（四）违法进行电梯维护保养、修理、改造或者其他危及电梯安全使用行为的。
接到报告的特种设备安全监督管理部门应当按照有关规定及时予以处理。
列举情形之一 · 「电梯维护保养单位发现电梯使用管理单位有下列情形之一的，应当及时向所在地特种设备安全监督管理部门报告：」
-/
def check_28cf3d04b0e9_31 := review .alternative 4
theorem rule_28cf3d04b0e9_31 (xs : List Item) :
    check_28cf3d04b0e9_31 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_28cf3d04b0e9_31 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_28cf3d04b0e9_31 (List.replicate 4 .no) = .clear := by decide
example : check_28cf3d04b0e9_31 (List.replicate 4 .unknown) = .pending := by decide
example : check_28cf3d04b0e9_31 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《福建省知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df5425e21adf
原文
第二条　本省行政区域内知识产权保护和促进以及相关活动，适用本条例。
本条例所称知识产权，是指权利人依法就下列客体享有的专有的权利：
（一）作品；
（二）发明、实用新型、外观设计；
（三）商标；
（四）地理标志；
（五）商业秘密；
（六）集成电路布图设计；
（七）植物新品种；
（八）法律规定的其他客体。
地域和事项 · 「本省行政区域内知识产权保护和促进以及相关活动，适用本条例。」
-/
def domain_1a181ee11d8c_2 : Domain := ⟨"福建省", "", "知识产权保护和促进以及相关活动", false⟩
def check_1a181ee11d8c_2 := route domain_1a181ee11d8c_2
theorem rule_1a181ee11d8c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1a181ee11d8c_2 p c fact other = .included ↔ territory domain_1a181ee11d8c_2 p c ∧
    fact domain_1a181ee11d8c_2.subject = .yes ∧ (domain_1a181ee11d8c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1a181ee11d8c_2 p c fact other
example : check_1a181ee11d8c_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_1a181ee11d8c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1a181ee11d8c_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460e1fb01f7b
原文
第八条　取得探矿权必须具备下列条件：
（一）有明确的申请勘查作业范围和勘查矿种；
（二）有与申请的勘查作业范围、勘查矿种相适应的资金；
（三）有勘查项目总体设计和年度实施计划；
（四）法律、法规规定的其他条件。
从事区域地质调查及其他公益性地质勘查工作的，按国家有关规定执行。
分项义务 · 「取得探矿权必须具备下列条件：」
-/
def check_db10386e0afb_8 := review .obligation 4
theorem rule_db10386e0afb_8 (xs : List Item) :
    check_db10386e0afb_8 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_db10386e0afb_8 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_db10386e0afb_8 (List.replicate 4 .yes) = .clear := by decide
example : check_db10386e0afb_8 (List.replicate 4 .unknown) = .pending := by decide
example : check_db10386e0afb_8 (List.replicate 3 .no) = .wrongCount := by decide

/- 《福建省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460e1fb01f7b
原文
第十九条　申请开采矿产资源必须具备下列条件：
（一）有与所申请的开采矿种和采矿规模相适应的资金、技术条件；
（二）有矿产储量审批机构审批的勘查报告；
（三）矿界范围明确，权属无争议；
（四）法律、法规规定的其他条件。
开采零星分散矿产资源和用作普通建筑材料的砂、石、粘土矿产资源的，除符合前款第一项、第三项、第四项规定条件外，应具有相应的地质资料。
分项义务 · 「申请开采矿产资源必须具备下列条件：」
-/
def check_db10386e0afb_19 := review .obligation 4
theorem rule_db10386e0afb_19 (xs : List Item) :
    check_db10386e0afb_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_db10386e0afb_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_db10386e0afb_19 (List.replicate 4 .yes) = .clear := by decide
example : check_db10386e0afb_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_db10386e0afb_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《福建省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04272295553e9
原文
第二条　本省行政区域内开展重点领域信用建设、信用信息服务和管理、守信激励和失信惩戒、信用服务行业规范和发展、信用主体权益保护等社会信用体系建设相关活动，适用本条例。
地域和事项 · 「本省行政区域内开展重点领域信用建设、信用信息服务和管理、守信激励和失信惩戒、信用服务行业规范和发展、信用主体权益保护等社会信用体系建设相关活动，适用本条例。」
-/
def domain_57dff31da651_2 : Domain := ⟨"福建省", "", "开展重点领域信用建设、信用信息服务和管理、守信激励和失信惩戒、信用服务行业规范和发展、信用主体权益保护等社会信用体系建设相关活动", false⟩
def check_57dff31da651_2 := route domain_57dff31da651_2
theorem rule_57dff31da651_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_57dff31da651_2 p c fact other = .included ↔ territory domain_57dff31da651_2 p c ∧
    fact domain_57dff31da651_2.subject = .yes ∧ (domain_57dff31da651_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_57dff31da651_2 p c fact other
example : check_57dff31da651_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_57dff31da651_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_57dff31da651_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f386743382
原文
第二条　本条例适用于本省行政区域内的禁毒工作。
地域和事项 · 「本条例适用于本省行政区域内的禁毒工作。」
-/
def domain_573f0acfc483_2 : Domain := ⟨"福建省", "", "的禁毒工作", false⟩
def check_573f0acfc483_2 := route domain_573f0acfc483_2
theorem rule_573f0acfc483_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_573f0acfc483_2 p c fact other = .included ↔ territory domain_573f0acfc483_2 p c ∧
    fact domain_573f0acfc483_2.subject = .yes ∧ (domain_573f0acfc483_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_573f0acfc483_2 p c fact other
example : check_573f0acfc483_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_573f0acfc483_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_573f0acfc483_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省种子条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ebdf05a1094
原文
第二条　本省行政区域内从事种质资源保护与利用、品种选育、种子生产经营和监督管理等活动，适用本条例。
地域和事项 · 「本省行政区域内从事种质资源保护与利用、品种选育、种子生产经营和监督管理等活动，适用本条例。」
-/
def domain_8bdf4ba8a836_2 : Domain := ⟨"福建省", "", "从事种质资源保护与利用、品种选育、种子生产经营和监督管理等活动", false⟩
def check_8bdf4ba8a836_2 := route domain_8bdf4ba8a836_2
theorem rule_8bdf4ba8a836_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8bdf4ba8a836_2 p c fact other = .included ↔ territory domain_8bdf4ba8a836_2 p c ∧
    fact domain_8bdf4ba8a836_2.subject = .yes ∧ (domain_8bdf4ba8a836_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8bdf4ba8a836_2 p c fact other
example : check_8bdf4ba8a836_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_8bdf4ba8a836_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8bdf4ba8a836_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省种子条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ebdf05a1094
原文
第十五条　在本省审定通过的品种有下列情形之一的，由省品种审定委员会审核确认后，撤销审定，并由省人民政府农业农村或者林业主管部门予以公告：
（一）在使用过程中出现不可克服严重缺陷的；
（二）种性严重退化的；
（三）失去生产利用价值的；
（四）以欺骗、伪造试验数据等不正当方式通过审定的；
（五）审定通过后未按照要求提供品种标准样品或者样品不真实的；
（六）法律、法规规定的其他情形。
撤销审定的品种，自撤销审定公告发布之日起停止生产、发布广告；农作物品种自撤销审定公告发布一个生产周期后停止推广、销售；林木品种自撤销审定公告发布之日起三十日后停止推广、销售。品种审定委员会认为有必要的，经审核确认，可以决定自撤销审定公告发布之日起停止推广、销售。
列举情形之一 · 「在本省审定通过的品种有下列情形之一的，由省品种审定委员会审核确认后，撤销审定，并由省人民政府农业农村或者林业主管部门予以公告：」
-/
def check_8bdf4ba8a836_15 := review .alternative 6
theorem rule_8bdf4ba8a836_15 (xs : List Item) :
    check_8bdf4ba8a836_15 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_8bdf4ba8a836_15 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_8bdf4ba8a836_15 (List.replicate 6 .no) = .clear := by decide
example : check_8bdf4ba8a836_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_8bdf4ba8a836_15 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《福建省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460b4bbf1f5d
原文
第二条　在本省行政区域内开展科学技术普及（以下简称科普）活动，适用本条例。
本条例所称科普活动，包括普及科学技术知识、倡导科学方法、传播科学思想、弘扬科学精神。
地域和事项 · 「在本省行政区域内开展科学技术普及（以下简称科普）活动，适用本条例。」
-/
def domain_d253e906b541_2 : Domain := ⟨"福建省", "", "开展科学技术普及（以下简称科普）活动", false⟩
def check_d253e906b541_2 := route domain_d253e906b541_2
theorem rule_d253e906b541_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d253e906b541_2 p c fact other = .included ↔ territory domain_d253e906b541_2 p c ∧
    fact domain_d253e906b541_2.subject = .yes ∧ (domain_d253e906b541_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d253e906b541_2 p c fact other
example : check_d253e906b541_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_d253e906b541_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d253e906b541_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ba324997
原文
第二条　本省行政区域内从事科学技术进步活动，适用本条例。
地域和事项 · 「本省行政区域内从事科学技术进步活动，适用本条例。」
-/
def domain_4463078aba46_2 : Domain := ⟨"福建省", "", "从事科学技术进步活动", false⟩
def check_4463078aba46_2 := route domain_4463078aba46_2
theorem rule_4463078aba46_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4463078aba46_2 p c fact other = .included ↔ territory domain_4463078aba46_2 p c ∧
    fact domain_4463078aba46_2.subject = .yes ∧ (domain_4463078aba46_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4463078aba46_2 p c fact other
example : check_4463078aba46_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_4463078aba46_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4463078aba46_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3a5f9c30ebb
原文
第二条　本省行政区域内从事粮食生产、储备、流通、质量保障、应急、监督管理等粮食安全保障活动，适用本条例。
地域和事项 · 「本省行政区域内从事粮食生产、储备、流通、质量保障、应急、监督管理等粮食安全保障活动，适用本条例。」
-/
def domain_3eec6a90b5bc_2 : Domain := ⟨"福建省", "", "从事粮食生产、储备、流通、质量保障、应急、监督管理等粮食安全保障活动", false⟩
def check_3eec6a90b5bc_2 := route domain_3eec6a90b5bc_2
theorem rule_3eec6a90b5bc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3eec6a90b5bc_2 p c fact other = .included ↔ territory domain_3eec6a90b5bc_2 p c ∧
    fact domain_3eec6a90b5bc_2.subject = .yes ∧ (domain_3eec6a90b5bc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3eec6a90b5bc_2 p c fact other
example : check_3eec6a90b5bc_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_3eec6a90b5bc_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3eec6a90b5bc_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3a5f9c30ebb
原文
第二十五条　有下列情形之一的，经本级人民政府批准，可以动用本级政府储备粮：
（一）本行政区域粮食市场供给明显紧张或者价格出现异常波动的；
（二）发生重大自然灾害等突发事件，需要动用政府储备粮应急的；
（三）县级以上地方人民政府认为需要动用的其他情形。
上级人民政府可以根据粮食调控和应急需要，指令下级人民政府动用、调用政府储备粮。
列举情形之一 · 「有下列情形之一的，经本级人民政府批准，可以动用本级政府储备粮：」
-/
def check_3eec6a90b5bc_25 := review .alternative 3
theorem rule_3eec6a90b5bc_25 (xs : List Item) :
    check_3eec6a90b5bc_25 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_3eec6a90b5bc_25 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_3eec6a90b5bc_25 (List.replicate 3 .no) = .clear := by decide
example : check_3eec6a90b5bc_25 (List.replicate 3 .unknown) = .pending := by decide
example : check_3eec6a90b5bc_25 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《福建省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017443d41e0804b8
原文
第二条　本条例适用于本省行政区域内的红十字会工作及其相关活动。
地域和事项 · 「本条例适用于本省行政区域内的红十字会工作及其相关活动。」
-/
def domain_73a95ddf73e6_2 : Domain := ⟨"福建省", "", "的红十字会工作及其相关活动", false⟩
def check_73a95ddf73e6_2 := route domain_73a95ddf73e6_2
theorem rule_73a95ddf73e6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_73a95ddf73e6_2 p c fact other = .included ↔ territory domain_73a95ddf73e6_2 p c ∧
    fact domain_73a95ddf73e6_2.subject = .yes ∧ (domain_73a95ddf73e6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_73a95ddf73e6_2 p c fact other
example : check_73a95ddf73e6_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_73a95ddf73e6_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_73a95ddf73e6_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529f0d12d6c6c
原文
第十九条　不可移动红色文化遗存保护责任人应当履行下列职责：
（一）进行日常保养、维护和必要修缮，保持遗存整洁；
（二）落实防火、防盗、防自然灾害等安全措施，发现危害遗存安全的险情时，应当立即采取抢救措施并向红色文化遗存管理部门报告；
（三）保持遗存原状，不得损毁或者擅自改建、拆除不可移动红色文化遗存所依存的建筑物、构筑物以及其他设施；
（四）配合有关部门对遗存进行日常检查、宣传教育、保护利用；
（五）法律、行政法规规定的其他保护管理责任。
保护责任人不具备保护能力的，所在地的县级人民政府应当采取措施予以保护。
分项义务 · 「不可移动红色文化遗存保护责任人应当履行下列职责：」
-/
def check_3e274fecfd86_19 := review .obligation 5
theorem rule_3e274fecfd86_19 (xs : List Item) :
    check_3e274fecfd86_19 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_3e274fecfd86_19 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_3e274fecfd86_19 (List.replicate 5 .yes) = .clear := by decide
example : check_3e274fecfd86_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_3e274fecfd86_19 (List.replicate 4 .no) = .wrongCount := by decide

/- 《福建省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2158b4230ab1
原文
第二条　本条例适用于本省行政区域内县级以上地方人民政府及其统计机构、有关部门，乡（镇）人民政府、街道办事处组织实施的统计活动。
地域和事项 · 「本条例适用于本省行政区域内县级以上地方人民政府及其统计机构、有关部门，乡（镇）人民政府、街道办事处组织实施的统计活动。」
-/
def domain_94ec5413429e_2 : Domain := ⟨"福建省", "", "县级以上地方人民政府及其统计机构、有关部门，乡（镇）人民政府、街道办事处组织实施的统计活动", false⟩
def check_94ec5413429e_2 := route domain_94ec5413429e_2
theorem rule_94ec5413429e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_94ec5413429e_2 p c fact other = .included ↔ territory domain_94ec5413429e_2 p c ∧
    fact domain_94ec5413429e_2.subject = .yes ∧ (domain_94ec5413429e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_94ec5413429e_2 p c fact other
example : check_94ec5413429e_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_94ec5413429e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_94ec5413429e_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b61206b1801f0
原文
第二条　本省行政区域内从事与绿色建筑相关的规划、设计、建设、运营、改造、技术应用等活动，以及对绿色建筑活动的监督管理和引导激励，适用本条例。
本条例所称绿色建筑，是指在建筑全寿命期内，节约资源、保护环境和减少污染，为人们提供健康、适用和高效的使用空间，最大限度地实现人与自然和谐共生的高质量建筑。
地域和事项 · 「本省行政区域内从事与绿色建筑相关的规划、设计、建设、运营、改造、技术应用等活动，以及对绿色建筑活动的监督管理和引导激励，适用本条例。」
-/
def domain_86fe564a3c5e_2 : Domain := ⟨"福建省", "", "从事与绿色建筑相关的规划、设计、建设、运营、改造、技术应用等活动，以及对绿色建筑活动的监督管理和引导激励", false⟩
def check_86fe564a3c5e_2 := route domain_86fe564a3c5e_2
theorem rule_86fe564a3c5e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_86fe564a3c5e_2 p c fact other = .included ↔ territory domain_86fe564a3c5e_2 p c ∧
    fact domain_86fe564a3c5e_2.subject = .yes ∧ (domain_86fe564a3c5e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_86fe564a3c5e_2 p c fact other
example : check_86fe564a3c5e_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_86fe564a3c5e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_86fe564a3c5e_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b61206b1801f0
原文
第十八条　绿色建筑的运营应当符合下列要求：
（一）节能、节水、绿化等管理制度完备；
（二）供暖、通风、空调、照明、供热水、电梯等设施设备及监控系统运行正常、记录完整；
（三）建筑外墙、外窗等围护结构以及有关设施设备日常维护维修到位；
（四）运行过程中产生的废气、污水等污染物排放达标，生活污水不得排入雨水管道；
（五）分类收集生活垃圾，生活垃圾收集点、收集容器和标识设置规范。
分项义务 · 「绿色建筑的运营应当符合下列要求：」
-/
def check_86fe564a3c5e_18 := review .obligation 5
theorem rule_86fe564a3c5e_18 (xs : List Item) :
    check_86fe564a3c5e_18 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_86fe564a3c5e_18 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_86fe564a3c5e_18 (List.replicate 5 .yes) = .clear := by decide
example : check_86fe564a3c5e_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_86fe564a3c5e_18 (List.replicate 4 .no) = .wrongCount := by decide

/- 《福建省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf633aae4ea1
原文
第二条　本条例适用于本省行政区域内节约能源（以下简称节能）及其相关的管理活动。
地域和事项 · 「本条例适用于本省行政区域内节约能源（以下简称节能）及其相关的管理活动。」
-/
def domain_d3d7983851b4_2 : Domain := ⟨"福建省", "", "节约能源（以下简称节能）及其相关的管理活动", false⟩
def check_d3d7983851b4_2 := route domain_d3d7983851b4_2
theorem rule_d3d7983851b4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d3d7983851b4_2 p c fact other = .included ↔ territory domain_d3d7983851b4_2 p c ∧
    fact domain_d3d7983851b4_2.subject = .yes ∧ (domain_d3d7983851b4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d3d7983851b4_2 p c fact other
example : check_d3d7983851b4_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_d3d7983851b4_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d3d7983851b4_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文
第三十条　具有下列情形之一的，行政执法机关在作出行政执法决定之前应当举行听证：
（一）行政执法事项属于法律、法规、规章规定应当举行听证的；
（二）行政执法事项属于行政执法机关依法应当告知听证权利的，在告知权利后，当事人、利害关系人申请听证的；
（三）行政执法机关认为有必要举行听证的其他情形。
举行涉及重大公共利益的听证，应当公开征选社会公众代表参加。行政执法机关应当将举行听证的案由、时间、地点等在听证举行的七个工作日前予以公告。
当事人、利害关系人不承担听证费用。
列举情形之一 · 「具有下列情形之一的，行政执法机关在作出行政执法决定之前应当举行听证：」
-/
def check_10af3cef6da8_30 := review .alternative 3
theorem rule_10af3cef6da8_30 (xs : List Item) :
    check_10af3cef6da8_30 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_10af3cef6da8_30 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_10af3cef6da8_30 (List.replicate 3 .no) = .clear := by decide
example : check_10af3cef6da8_30 (List.replicate 3 .unknown) = .pending := by decide
example : check_10af3cef6da8_30 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文
第五十八条　行政执法机关拟作出的重大执法决定提交法制审核时，应当提供下列材料：
（一）案件基本情况；
（二）相关证据；
（三）相关依据；
（四）重大执法决定建议意见；
（五）经过听证的提供听证笔录；
（六）其他相关材料。
分项义务 · 「行政执法机关拟作出的重大执法决定提交法制审核时，应当提供下列材料：」
-/
def check_10af3cef6da8_58 := review .obligation 6
theorem rule_10af3cef6da8_58 (xs : List Item) :
    check_10af3cef6da8_58 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_10af3cef6da8_58 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_10af3cef6da8_58 (List.replicate 6 .yes) = .clear := by decide
example : check_10af3cef6da8_58 (List.replicate 6 .unknown) = .pending := by decide
example : check_10af3cef6da8_58 (List.replicate 5 .no) = .wrongCount := by decide

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文
第六十三条　行政执法监督机关依法履行下列职责：
（一）拟定有关行政执法监督工作制度和计划；
（二）对违反法律、法规、规章规定的行政执法行为依职权进行处理或者提出处理建议；
（三）开展专项行政执法检查、指导、督促；
（四）对行政执法主体和行政执法人员资格、行政执法证件实施管理；
（五）组织开展行政执法案卷评查；
（六）组织开展行政执法评议考核；
（七）通报行政执法违法案例；
（八）其他依法承担的监督职责。
分项义务 · 「行政执法监督机关依法履行下列职责：」
-/
def check_10af3cef6da8_63 := review .obligation 8
theorem rule_10af3cef6da8_63 (xs : List Item) :
    check_10af3cef6da8_63 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_10af3cef6da8_63 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_10af3cef6da8_63 (List.replicate 8 .yes) = .clear := by decide
example : check_10af3cef6da8_63 (List.replicate 8 .unknown) = .pending := by decide
example : check_10af3cef6da8_63 (List.replicate 7 .no) = .wrongCount := by decide

/- 《福建省违法建设处置若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dec785f38
原文
第十六条　城镇违法建筑有下列情形之一，应当认定为不能拆除的，由违法建设处置部门依法处置：
（一）实施拆除可能对公共利益造成重大损失；
（二）现有拆除技术条件和地理环境无法实施拆除；
（三）部分拆除会影响合法建筑物、构筑物主体结构安全以及整体拆除会严重影响相邻建筑物、构筑物主体结构安全。
前款第三项规定不能拆除的情形，由违法建设处置部门根据所委托的具有相应建设工程设计或者建设工程质量检测资质单位的鉴定意见作出认定。
违法建设处置部门应当将违法建筑不能实施拆除的认定向社会公示，并报本级人民政府备案。
列举情形之一 · 「城镇违法建筑有下列情形之一，应当认定为不能拆除的，由违法建设处置部门依法处置：」
-/
def check_bb9214469b24_16 := review .alternative 3
theorem rule_bb9214469b24_16 (xs : List Item) :
    check_bb9214469b24_16 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_bb9214469b24_16 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_bb9214469b24_16 (List.replicate 3 .no) = .clear := by decide
example : check_bb9214469b24_16 (List.replicate 3 .unknown) = .pending := by decide
example : check_bb9214469b24_16 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文
第二条　在本省行政区域内从事道路运输经营、道路运输相关业务和道路运输管理活动的，适用本条例。
本条例所称道路运输经营是指为社会公众提供汽车运输有偿服务的活动，包括道路旅客运输经营（以下简称客运经营）和道路货物运输经营（以下简称货运经营）。道路运输相关业务包括道路运输站（场）、机动车维修、机动车驾驶员培训、汽车租赁等业务。
地域和事项 · 「在本省行政区域内从事道路运输经营、道路运输相关业务和道路运输管理活动的，适用本条例。」
-/
def domain_5a4237eca946_2 : Domain := ⟨"福建省", "", "从事道路运输经营、道路运输相关业务和道路运输管理活动的", false⟩
def check_5a4237eca946_2 := route domain_5a4237eca946_2
theorem rule_5a4237eca946_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5a4237eca946_2 p c fact other = .included ↔ territory domain_5a4237eca946_2 p c ∧
    fact domain_5a4237eca946_2.subject = .yes ∧ (domain_5a4237eca946_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5a4237eca946_2 p c fact other
example : check_5a4237eca946_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_5a4237eca946_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5a4237eca946_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文
第二十六条　出租汽车客运经营者应当遵守下列规定：
（一）按照国家、行业和地方的有关标准和规定，对营运车辆进行定期维护、检测检验，保证营运车辆符合本条例第二十七条规定的条件；
（二）不得聘用无《出租汽车驾驶员从业资格证》的人员驾驶出租汽车从事经营活动；
（三）变更法定代表人、更新车辆的，向所在地人民政府交通运输主管部门备案；
（四）合理设置出租汽车交接班时间，满足公众出行需求；
（五）不得非法转让出租汽车客运经营许可；
（六）法律、法规规定的其他情形。
分项义务 · 「出租汽车客运经营者应当遵守下列规定：」
-/
def check_5a4237eca946_26 := review .obligation 6
theorem rule_5a4237eca946_26 (xs : List Item) :
    check_5a4237eca946_26 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5a4237eca946_26 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5a4237eca946_26 (List.replicate 6 .yes) = .clear := by decide
example : check_5a4237eca946_26 (List.replicate 6 .unknown) = .pending := by decide
example : check_5a4237eca946_26 (List.replicate 5 .no) = .wrongCount := by decide

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文
第三十四条　货运经营者不得有下列行为：
（一）混合装载性质相抵触、运输条件要求不同的货物；
（二）使用非集装箱专用卡车运送集装箱；
（三）使用移动罐体（罐式集装箱除外）从事危险货物运输；
（四）使用罐式专用车辆或者运输有毒、腐蚀、放射性危险货物的专用车辆运输普通货物。
分项禁止 · 「货运经营者不得有下列行为：」
-/
def check_5a4237eca946_34 := review .prohibition 4
theorem rule_5a4237eca946_34 (xs : List Item) :
    check_5a4237eca946_34 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_5a4237eca946_34 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_5a4237eca946_34 (List.replicate 4 .no) = .clear := by decide
example : check_5a4237eca946_34 (List.replicate 4 .unknown) = .pending := by decide
example : check_5a4237eca946_34 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文
第三十九条　道路货物运输站（场）经营者应当遵守下列规定：
（一）公平对待使用货运站（场）的道路货物运输经营者；
（二）不得允许无证经营的车辆在站（场）内从事经营活动；
（三）无正当理由不得拒绝合法货运车辆进站（场）经营；
（四）不得垄断货源、抢装货物、扣押货物；
（五）不得擅自改变站（场）用途和服务功能；
（六）法律、法规规定的其他情形。
分项义务 · 「道路货物运输站（场）经营者应当遵守下列规定：」
-/
def check_5a4237eca946_39 := review .obligation 6
theorem rule_5a4237eca946_39 (xs : List Item) :
    check_5a4237eca946_39 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5a4237eca946_39 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5a4237eca946_39 (List.replicate 6 .yes) = .clear := by decide
example : check_5a4237eca946_39 (List.replicate 6 .unknown) = .pending := by decide
example : check_5a4237eca946_39 (List.replicate 5 .no) = .wrongCount := by decide

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文
第四十四条　机动车驾驶员培训机构应当遵守下列规定：
（一）按照备案的经营类别、培训范围开展培训活动；
（二）按照规定的教学大纲和培训教材进行培训，真实准确地填写教学日志和培训记录；
（三）向培训结业的学员颁发全国统一式样的机动车驾驶培训结业证书；
（四）教学车辆应当符合国家、行业标准的规定，配置学时计时仪；
（五）不得在备案的训练场地外开展场地训练；
（六）不得采取哄抬价格、欺骗学员等不正当手段开展培训活动；
（七）不得允许非本机构车辆以其名义开展培训活动；
（八）法律、法规、规章关于聘用教练员的相关规定。
分项义务 · 「机动车驾驶员培训机构应当遵守下列规定：」
-/
def check_5a4237eca946_44 := review .obligation 8
theorem rule_5a4237eca946_44 (xs : List Item) :
    check_5a4237eca946_44 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_5a4237eca946_44 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_5a4237eca946_44 (List.replicate 8 .yes) = .clear := by decide
example : check_5a4237eca946_44 (List.replicate 8 .unknown) = .pending := by decide
example : check_5a4237eca946_44 (List.replicate 7 .no) = .wrongCount := by decide

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文
第四十八条　汽车租赁经营者应当遵守下列规定：
（一）汽车租赁经营者应当向承租人提供技术状况良好，《机动车行驶证》和机动车第三者责任强制保险单均合法有效的车辆；
（二）按照有关规定加强车辆日常维护，定期进行安全技术检验；
（三）保持租赁车辆技术状况良好，建立健全车辆档案；
（四）按规定报送统计报表；
（五）不得伪造、变造、出租、转让汽车租赁经营手续；
（六）不得将车辆租给未持相应机动车驾驶证的承租人；
（七）法律、法规规定的其他情形。
分项义务 · 「汽车租赁经营者应当遵守下列规定：」
-/
def check_5a4237eca946_48 := review .obligation 7
theorem rule_5a4237eca946_48 (xs : List Item) :
    check_5a4237eca946_48 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_5a4237eca946_48 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_5a4237eca946_48 (List.replicate 7 .yes) = .clear := by decide
example : check_5a4237eca946_48 (List.replicate 7 .unknown) = .pending := by decide
example : check_5a4237eca946_48 (List.replicate 6 .no) = .wrongCount := by decide

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文
第四十九条　汽车承租人应当遵守下列规定：
（一）不得利用承租车辆从事违法活动；
（二）不得将承租车辆进行抵押、变卖；
（三）不得将承租车辆转交给未持有效机动车驾驶证的人驾驶；
（四）法律、法规规定的其他情形。
分项义务 · 「汽车承租人应当遵守下列规定：」
-/
def check_5a4237eca946_49 := review .obligation 4
theorem rule_5a4237eca946_49 (xs : List Item) :
    check_5a4237eca946_49 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_5a4237eca946_49 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_5a4237eca946_49 (List.replicate 4 .yes) = .clear := by decide
example : check_5a4237eca946_49 (List.replicate 4 .unknown) = .pending := by decide
example : check_5a4237eca946_49 (List.replicate 3 .no) = .wrongCount := by decide

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文
第五十二条　道路运输以及道路运输相关业务经营者应当遵守下列规定：
（一）建立和完善安全生产责任制度；
（二）建立和完善从业人员安全生产教育、培训和考核上岗制度，未经安全生产教育和培训考核合格的道路客货运输驾驶员不得上岗作业；
（三）建立和完善安全生产事故隐患排查治理制度；
（四）建立和完善营运车辆安全检查制度，未经安全检查或者安全检查不合格的车辆不得参加营运；
（五）建立和完善安全事故报告制度，按照规定向道路运输管理机构报告道路运输事故情况。
分项义务 · 「道路运输以及道路运输相关业务经营者应当遵守下列规定：」
-/
def check_5a4237eca946_52 := review .obligation 5
theorem rule_5a4237eca946_52 (xs : List Item) :
    check_5a4237eca946_52 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_5a4237eca946_52 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_5a4237eca946_52 (List.replicate 5 .yes) = .clear := by decide
example : check_5a4237eca946_52 (List.replicate 5 .unknown) = .pending := by decide
example : check_5a4237eca946_52 (List.replicate 4 .no) = .wrongCount := by decide

/- 《福建省遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877643a3558
原文
第二条　本条例适用于本省行政区域内遗体、器官的捐献及其相关活动。
本条例所称的遗体是指自然人死亡后的躯体。
本条例所称的器官是指自然人除血液、精子、卵子、胚胎之外的人体器官和人体组织。
地域和事项 · 「本条例适用于本省行政区域内遗体、器官的捐献及其相关活动。」
-/
def domain_4c08378a8bc7_2 : Domain := ⟨"福建省", "", "遗体、器官的捐献及其相关活动", false⟩
def check_4c08378a8bc7_2 := route domain_4c08378a8bc7_2
theorem rule_4c08378a8bc7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4c08378a8bc7_2 p c fact other = .included ↔ territory domain_4c08378a8bc7_2 p c ∧
    fact domain_4c08378a8bc7_2.subject = .yes ∧ (domain_4c08378a8bc7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4c08378a8bc7_2 p c fact other
example : check_4c08378a8bc7_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_4c08378a8bc7_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4c08378a8bc7_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省闽台关系档案保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916e1f640542ea
原文
第二条　在本省行政区域内开展闽台关系档案调查、认定、收集、整理、保护、利用、服务等活动，适用本条例。
地域和事项 · 「在本省行政区域内开展闽台关系档案调查、认定、收集、整理、保护、利用、服务等活动，适用本条例。」
-/
def domain_ed8422b99659_2 : Domain := ⟨"福建省", "", "开展闽台关系档案调查、认定、收集、整理、保护、利用、服务等活动", false⟩
def check_ed8422b99659_2 := route domain_ed8422b99659_2
theorem rule_ed8422b99659_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ed8422b99659_2 p c fact other = .included ↔ territory domain_ed8422b99659_2 p c ∧
    fact domain_ed8422b99659_2.subject = .yes ∧ (domain_ed8422b99659_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ed8422b99659_2 p c fact other
example : check_ed8422b99659_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_ed8422b99659_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ed8422b99659_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文
第二条　在本省行政区域内闽江、九龙江流域从事生态环境保护和修复以及各类生产生活、开发建设活动，适用本条例。
地域和事项 · 「在本省行政区域内闽江、九龙江流域从事生态环境保护和修复以及各类生产生活、开发建设活动，适用本条例。」
-/
def domain_c69bb6a47609_2 : Domain := ⟨"福建省", "", "闽江、九龙江流域从事生态环境保护和修复以及各类生产生活、开发建设活动", false⟩
def check_c69bb6a47609_2 := route domain_c69bb6a47609_2
theorem rule_c69bb6a47609_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c69bb6a47609_2 p c fact other = .included ↔ territory domain_c69bb6a47609_2 p c ∧
    fact domain_c69bb6a47609_2.subject = .yes ∧ (domain_c69bb6a47609_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c69bb6a47609_2 p c fact other
example : check_c69bb6a47609_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_c69bb6a47609_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c69bb6a47609_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文
第四十四条　省人民政府组织有关部门会同闽江、九龙江流域所在设区的市人民政府建立开发区绿色发展评估机制，并组织对现有各类开发区的资源能源节约集约利用、生态环境保护等情况开展定期评估，评估报告应当包括下列内容：
（一）资源、能源投入产出状况；
（二）实际经济收益状况；
（三）技术应用成果情况；
（四）资源、能源利用效率情况；
（五）开发区、工业园区发展趋势；
（六）产业以及产品竞争力；
（七）生态环境保护情况等其他需要评估、论证的项目。
闽江、九龙江流域县级以上地方人民政府应当根据评估报告对开发区和工业园区产业以及应用技术进行优化调整。
分项义务 · 「省人民政府组织有关部门会同闽江、九龙江流域所在设区的市人民政府建立开发区绿色发展评估机制，并组织对现有各类开发区的资源能源节约集约利用、生态环境保护等情况开展定期评估，评估报告应当包括下列内容：」
-/
def check_c69bb6a47609_44 := review .obligation 7
theorem rule_c69bb6a47609_44 (xs : List Item) :
    check_c69bb6a47609_44 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_c69bb6a47609_44 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_c69bb6a47609_44 (List.replicate 7 .yes) = .clear := by decide
example : check_c69bb6a47609_44 (List.replicate 7 .unknown) = .pending := by decide
example : check_c69bb6a47609_44 (List.replicate 6 .no) = .wrongCount := by decide

/- 《福建省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bedf4690cd9
原文
第十二条　河道采砂规划应当服从防洪安全，符合流域综合规划及防洪、河道整治和航道整治等专业规划，并与矿产资源规划相衔接。河道采砂规划应当包括下列内容：
（一）禁采区和可采区；
（二）禁采期和可采期；
（三）年度采砂控制总量；
（四）可采区内采砂船只的控制数量；
（五）沿河两岸堆砂场的控制数量及布局。
分项义务 · 「河道采砂规划应当包括下列内容：」
-/
def check_f0948cd3f72e_12 := review .obligation 5
theorem rule_f0948cd3f72e_12 (xs : List Item) :
    check_f0948cd3f72e_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_f0948cd3f72e_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_f0948cd3f72e_12 (List.replicate 5 .yes) = .clear := by decide
example : check_f0948cd3f72e_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_f0948cd3f72e_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《福建省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bedf4690cd9
原文
第三十二条　有下列情形之一的，县级以上地方人民政府防汛指挥机构可以宣布本行政区域进入紧急防汛期，并报告上一级人民政府防汛指挥机构：
（一）江河水位接近危险水位且在上涨；
（二）水库蓄水位接近设计洪水位，且水库上游出现暴雨；
（三）防洪防潮工程设施出现重大险情；
（四）预报二十四小时内有台风正面登陆；
（五）出现其他影响安全的紧急汛情。
在紧急防汛期，县级以上地方人民政府防汛指挥机构可以根据防汛抗洪的需要，对本行政区域内壅水、阻水严重的建筑物、构筑物以及严重威胁桥梁、堤防、闸坝等设施安全的漂船、漂木等漂流物采取必要的紧急措施。
列举情形之一 · 「有下列情形之一的，县级以上地方人民政府防汛指挥机构可以宣布本行政区域进入紧急防汛期，并报告上一级人民政府防汛指挥机构：」
-/
def check_f0948cd3f72e_32 := review .alternative 5
theorem rule_f0948cd3f72e_32 (xs : List Item) :
    check_f0948cd3f72e_32 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_f0948cd3f72e_32 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_f0948cd3f72e_32 (List.replicate 5 .no) = .clear := by decide
example : check_f0948cd3f72e_32 (List.replicate 5 .unknown) = .pending := by decide
example : check_f0948cd3f72e_32 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《福建省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd00fbf54bfd
原文
第二条　在本省行政区域内及毗邻海域从事地震监测预报、地震灾害预防、地震应急救援、地震灾后过渡性安置和恢复重建等防震减灾活动，适用本条例。
地域和事项 · 「在本省行政区域内及毗邻海域从事地震监测预报、地震灾害预防、地震应急救援、地震灾后过渡性安置和恢复重建等防震减灾活动，适用本条例。」
-/
def domain_184ed64d7549_2 : Domain := ⟨"福建省", "", "及毗邻海域从事地震监测预报、地震灾害预防、地震应急救援、地震灾后过渡性安置和恢复重建等防震减灾活动", false⟩
def check_184ed64d7549_2 := route domain_184ed64d7549_2
theorem rule_184ed64d7549_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_184ed64d7549_2 p c fact other = .included ↔ territory domain_184ed64d7549_2 p c ∧
    fact domain_184ed64d7549_2.subject = .yes ∧ (domain_184ed64d7549_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_184ed64d7549_2 p c fact other
example : check_184ed64d7549_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_184ed64d7549_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_184ed64d7549_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a43174cee011b
原文
第二条　本省行政区域内非物质文化遗产的保护、保存，适用本条例。
地域和事项 · 「本省行政区域内非物质文化遗产的保护、保存，适用本条例。」
-/
def domain_a7b32e078eb1_2 : Domain := ⟨"福建省", "", "非物质文化遗产的保护、保存", false⟩
def check_a7b32e078eb1_2 := route domain_a7b32e078eb1_2
theorem rule_a7b32e078eb1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a7b32e078eb1_2 p c fact other = .included ↔ territory domain_a7b32e078eb1_2 p c ∧
    fact domain_a7b32e078eb1_2.subject = .yes ∧ (domain_a7b32e078eb1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a7b32e078eb1_2 p c fact other
example : check_a7b32e078eb1_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_a7b32e078eb1_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a7b32e078eb1_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a43174cee011b
原文
第十七条　县级以上地方人民政府文化主管部门对本级人民政府批准、公布的代表性项目，可以认定代表性项目的代表性传承人（以下简称代表性传承人）。对其中濒临消失的代表性项目，可以优先认定代表性传承人。代表性传承人应当符合下列条件：
（一）完整掌握其传承的代表性项目的传统知识和特殊技艺，并具有传承能力；
（二）具有传承谱系或者在特定领域和一定区域具有代表性、权威性影响力；
（三）积极开展传承活动，培养后继人才。
认定代表性传承人的程序，应当参照本条例有关代表性项目评审的规定执行。
县级以上地方人民政府文化主管部门应当将认定的代表性传承人名单向社会公布，并建立代表性传承人档案。
分项义务 · 「代表性传承人应当符合下列条件：」
-/
def check_a7b32e078eb1_17 := review .obligation 3
theorem rule_a7b32e078eb1_17 (xs : List Item) :
    check_a7b32e078eb1_17 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_a7b32e078eb1_17 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_a7b32e078eb1_17 (List.replicate 3 .yes) = .clear := by decide
example : check_a7b32e078eb1_17 (List.replicate 3 .unknown) = .pending := by decide
example : check_a7b32e078eb1_17 (List.replicate 2 .no) = .wrongCount := by decide

/- 《福建省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a43174cee011b
原文
第二十三条　保护单位履行下列职责：
（一）制定并实施项目保护计划，落实保护措施；
（二）收集、整理代表性项目的资料、实物，对有关资料、实物和场所等予以保护，并记录、分类、编目，建立档案；
（三）培养传承人，开展项目的传承、传播和研究；
（四）参加非物质文化遗产保护的宣传、展示、交流等公益性活动；
（五）规范使用项目保护经费，确保专款专用；
（六）定期向文化主管部门书面报告项目保护情况。
分项义务 · 「保护单位履行下列职责：」
-/
def check_a7b32e078eb1_23 := review .obligation 6
theorem rule_a7b32e078eb1_23 (xs : List Item) :
    check_a7b32e078eb1_23 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_a7b32e078eb1_23 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_a7b32e078eb1_23 (List.replicate 6 .yes) = .clear := by decide
example : check_a7b32e078eb1_23 (List.replicate 6 .unknown) = .pending := by decide
example : check_a7b32e078eb1_23 (List.replicate 5 .no) = .wrongCount := by decide

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文
第十四条　省、设区的市人民政府财政部门、县（市、区）人民政府应当在本级人民代表大会会议举行的三十日前，将本级预算草案初步方案提交本级人大财经委、县（市、区）人大常委会，进行初步审查。
预算草案初步方案应当包括下列内容：
（一）上一年度预算执行基本情况；
（二）地方政府债务有关情况；
（三）预算的指导思想、编制原则、政策要求；
（四）预算收入测算情况；
（五）支出预算总量与结构基本情况；
（六）重点支出和重大投资项目安排情况；
（七）上级转移支付和对下级转移支付提前告知情况；
（八）其他与预算有关的重要事项。
分项义务 · 「预算草案初步方案应当包括下列内容：」
-/
def check_d4eef2272051_14 := review .obligation 8
theorem rule_d4eef2272051_14 (xs : List Item) :
    check_d4eef2272051_14 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_d4eef2272051_14 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_d4eef2272051_14 (List.replicate 8 .yes) = .clear := by decide
example : check_d4eef2272051_14 (List.replicate 8 .unknown) = .pending := by decide
example : check_d4eef2272051_14 (List.replicate 7 .no) = .wrongCount := by decide

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文
第二十一条　县级以上人民代表大会会议期间，负责预算审查的机构向本级人民代表大会主席团提出关于预算草案及上一年度预算执行情况的审查结果报告。审查结果报告经大会主席团通过后，印发会议。
审查结果报告应当包括下列内容：
（一）对上一年度预算执行和落实本级人民代表大会预算决议的情况作出评价；
（二）对本年度预算草案是否符合预算法等法律法规的规定、是否可行作出评价；
（三）对本级人民代表大会批准预算草案和预算报告提出建议；
（四）对执行年度预算、改进预算管理、提高预算绩效、加强预算监督等提出意见和建议。
分项义务 · 「审查结果报告应当包括下列内容：」
-/
def check_d4eef2272051_21 := review .obligation 4
theorem rule_d4eef2272051_21 (xs : List Item) :
    check_d4eef2272051_21 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d4eef2272051_21 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d4eef2272051_21 (List.replicate 4 .yes) = .clear := by decide
example : check_d4eef2272051_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_d4eef2272051_21 (List.replicate 3 .no) = .wrongCount := by decide

end LocalLaw.Supplement
