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

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文
第二十六条　西安历史文化名城、历史文化街区、历史地段、历史文化名镇、名村的保护规划应当包括下列内容：
（一）保护目标、原则、历史文化价值与特色、保护内容和保护范围；
（二）保护措施、开发强度、建设控制要求和保障措施；
（三）传统格局和历史风貌保护要求；
（四）历史城区保护范围，历史文化街区、历史地段、历史文化名镇、名村的核心保护范围和建设控制地带；
（五）基础设施、公共服务设施、人居环境改善要求和措施；
（六）防灾减灾救灾要求和应急措施；
（七）传承利用建议和措施；
（八）保护规划分期实施方案。
西安历史文化名城保护规划的内容还应当包括城址环境保护要求。传统村落保护规划的内容参照历史文化名村保护规划。
分项义务 · 「西安历史文化名城、历史文化街区、历史地段、历史文化名镇、名村的保护规划应当包括下列内容：」
-/
def check_d27836e9ba4b_26 := review .obligation 8
theorem rule_d27836e9ba4b_26 (xs : List Item) :
    check_d27836e9ba4b_26 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_d27836e9ba4b_26 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_d27836e9ba4b_26 (List.replicate 8 .yes) = .clear := by decide
example : check_d27836e9ba4b_26 (List.replicate 8 .unknown) = .pending := by decide
example : check_d27836e9ba4b_26 (List.replicate 7 .no) = .wrongCount := by decide

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文
第二十七条　历史建筑的保护方案应当包括下列内容：
（一）历史沿革和基本信息；
（二）保护范围、保护内容、重要管控措施；
（三）维护修缮、使用和消防安全要求。
分项义务 · 「历史建筑的保护方案应当包括下列内容：」
-/
def check_d27836e9ba4b_27 := review .obligation 3
theorem rule_d27836e9ba4b_27 (xs : List Item) :
    check_d27836e9ba4b_27 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_d27836e9ba4b_27 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_d27836e9ba4b_27 (List.replicate 3 .yes) = .clear := by decide
example : check_d27836e9ba4b_27 (List.replicate 3 .unknown) = .pending := by decide
example : check_d27836e9ba4b_27 (List.replicate 2 .no) = .wrongCount := by decide

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文
第五十一条　历史文化街区、历史地段、历史文化名镇、名村、传统村落核心保护范围内的建设活动，应当遵守下列规定：
（一）除建设必要的基础设施、公共服务设施和人居环境改善项目外，不得进行新建、扩建活动；
（二）修建道路、桥梁、地下工程等市政公用设施，应当采取有效的保护措施，不得损害保护对象；
（三）设置户外广告、牌匾、雨棚、空调、连廊、雕塑、环境卫生设施等外部设施或者进行室外装饰装修，应当与历史风貌相协调；
（四）新建、改造城市管线应当入地埋设，因条件限制无法入地埋设或者需要采用沿墙敷设方式的，应当进行隐蔽或者技术处理，确保符合历史风貌保护要求；
（五）法律法规规定的其他要求。
历史文化街区、历史地段、历史文化名镇、名村、传统村落建设控制地带内新建建筑物、构筑物，应当符合保护规划确定的建设控制要求，并与核心保护范围历史风貌相协调。
分项义务 · 「历史文化街区、历史地段、历史文化名镇、名村、传统村落核心保护范围内的建设活动，应当遵守下列规定：」
-/
def check_d27836e9ba4b_51 := review .obligation 5
theorem rule_d27836e9ba4b_51 (xs : List Item) :
    check_d27836e9ba4b_51 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d27836e9ba4b_51 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d27836e9ba4b_51 (List.replicate 5 .yes) = .clear := by decide
example : check_d27836e9ba4b_51 (List.replicate 5 .unknown) = .pending := by decide
example : check_d27836e9ba4b_51 (List.replicate 4 .no) = .wrongCount := by decide

/- 《西安市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf3943a55
原文
第二条　在本市行政区域内的中小学校（以下简称学校）实施的教育教学活动或者学校组织的校外活动中，以及在学校负有管理责任的校舍、场地、其他教育教学设施、生活设施内，在校学生人身伤害事故（以下简称学生伤害事故）的预防与处理，适用本条例。
地域和事项 · 「在本市行政区域内的中小学校（以下简称学校）实施的教育教学活动或者学校组织的校外活动中，以及在学校负有管理责任的校舍、场地、其他教育教学设施、生活设施内，在校学生人身伤害事故（以下简称学生伤害事故）的预防与处理，适用本条例。」
-/
def domain_143a44566586_2 : Domain := ⟨"陕西省", "西安市", "的中小学校（以下简称学校）实施的教育教学活动或者学校组织的校外活动中，以及在学校负有管理责任的校舍、场地、其他教育教学设施、生活设施内，在校学生人身伤害事故（以下简称学生伤害事故）的预防与处理", false⟩
def check_143a44566586_2 := route domain_143a44566586_2
theorem rule_143a44566586_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_143a44566586_2 p c fact other = .included ↔ territory domain_143a44566586_2 p c ∧
    fact domain_143a44566586_2.subject = .yes ∧ (domain_143a44566586_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_143a44566586_2 p c fact other
example : check_143a44566586_2 "陕西省" "西安市" (fun _ => .yes) .no = .included := by decide
example : check_143a44566586_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_143a44566586_2 "陕西省" "西安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西安市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf3943a55
原文
第十条　学校应当加强对学生伤害事故的防范，并履行下列职责：
（一）根据不同年龄学生的认知能力、身心特点、民事行为能力，经常对学生进行必要的安全教育、心理健康教育、自我保护和自救知识教育，增强学生的安全意识，提高防范能力；
（二）建立健全学校安全管理和学生伤害事故预防的组织机构、工作制度，落实学校安全管理和学生伤害事故的预防措施；
（三）保证使用中的教育教学和生活设施的安全，对存在安全隐患的设施和设备应当有防护措施和警示标志，并及时维修或者更换；对存在重大安全隐患的应当立即停止使用；
（四）提供、推荐的教育教学和生活设施设备以及其他与学生的学习、生活有关的物品和服务，应当符合安全、卫生标准；
（五）按照规定配备消防设备，保持安全通道畅通；对易燃易爆及有毒有害物品加强管理；
（六）安排学生乘坐的交通工具必须符合国家安全技术标准，驾驶人必须具备相应的驾驶条件；
（七）对患有不适宜从事教育教学及辅助工作的疾病的教职员工，不得安排其担任相应的工作；
（八）对已知有特异体质或者特定疾病不适宜参加某种教育教学活动的学生，给予必要的照顾；
（九）对在校期间突发疾病的学生及时救助；
（十）学生未到校或者擅自离校，应当及时告知其父母或者其他监护人；发现或者知道危及学生人身安全情形时，应当采取相应措施；
（十一）加强学校门卫管理和学生住宿区的安全保卫工作。
分项义务 · 「学校应当加强对学生伤害事故的防范，并履行下列职责：」
-/
def check_143a44566586_10 := review .obligation 11
theorem rule_143a44566586_10 (xs : List Item) :
    check_143a44566586_10 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_143a44566586_10 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_143a44566586_10 (List.replicate 11 .yes) = .clear := by decide
example : check_143a44566586_10 (List.replicate 11 .unknown) = .pending := by decide
example : check_143a44566586_10 (List.replicate 10 .no) = .wrongCount := by decide

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文
第十五条　职工代表应当履行下列义务：
（一）参加职工代表大会组织的各项活动，执行职工代表大会决议、决定，完成职工代表大会交付的工作；
（二）密切联系职工，如实反映职工意见和要求；
（三）定期向本选举单位报告参加职工代表大会活动和履行职责的情况，接受职工的评议和监督；
（四）保守履职期间知悉的企业商业和技术秘密；
（五）法律、法规规定的其他义务。
分项义务 · 「职工代表应当履行下列义务：」
-/
def check_fbb1087d55a0_15 := review .obligation 5
theorem rule_fbb1087d55a0_15 (xs : List Item) :
    check_fbb1087d55a0_15 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_fbb1087d55a0_15 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_fbb1087d55a0_15 (List.replicate 5 .yes) = .clear := by decide
example : check_fbb1087d55a0_15 (List.replicate 5 .unknown) = .pending := by decide
example : check_fbb1087d55a0_15 (List.replicate 4 .no) = .wrongCount := by decide

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文
第二十五条　企业工会委员会是职工代表大会的工作机构，履行下列职责：
（一）负责职工代表大会和其他民主管理活动的筹备和组织工作；
（二）拟定职工代表选举和罢免办法，组织职工选举职工代表；
（三）组织职工代表检查职工代表大会决议、决定执行情况和职工代表提案及合理化建议落实情况；
（四）组织职工代表检查监督企业厂务公开情况，集体合同履行情况；
（五）提名公司制企业董事会、监事会的职工代表和参加平等协商职工代表候选人；
（六）受理职工的申诉和建议，维护职工的合法权益；
（七）组织职工和职工代表学习法律、法规和有关政策；
（八）负责召集职工代表大会团（组）长联席会议；
（九）职工代表大会授权的其他工作。
分项义务 · 「企业工会委员会是职工代表大会的工作机构，履行下列职责：」
-/
def check_fbb1087d55a0_25 := review .obligation 9
theorem rule_fbb1087d55a0_25 (xs : List Item) :
    check_fbb1087d55a0_25 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_fbb1087d55a0_25 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_fbb1087d55a0_25 (List.replicate 9 .yes) = .clear := by decide
example : check_fbb1087d55a0_25 (List.replicate 9 .unknown) = .pending := by decide
example : check_fbb1087d55a0_25 (List.replicate 8 .no) = .wrongCount := by decide

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文
第二条　本条例适用于本市行政区域内住房公积金的缴存、提取、使用、监督和管理。
地域和事项 · 「本条例适用于本市行政区域内住房公积金的缴存、提取、使用、监督和管理。」
-/
def domain_aa3fb0c3dd9d_2 : Domain := ⟨"陕西省", "西安市", "住房公积金的缴存、提取、使用、监督和管理", false⟩
def check_aa3fb0c3dd9d_2 := route domain_aa3fb0c3dd9d_2
theorem rule_aa3fb0c3dd9d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_aa3fb0c3dd9d_2 p c fact other = .included ↔ territory domain_aa3fb0c3dd9d_2 p c ∧
    fact domain_aa3fb0c3dd9d_2.subject = .yes ∧ (domain_aa3fb0c3dd9d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_aa3fb0c3dd9d_2 p c fact other
example : check_aa3fb0c3dd9d_2 "陕西省" "西安市" (fun _ => .yes) .no = .included := by decide
example : check_aa3fb0c3dd9d_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_aa3fb0c3dd9d_2 "陕西省" "西安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文
第八条　西安住房公积金管理委员会履行下列职责：
（一）审议决定住房公积金的具体管理办法，并监督实施；
（二）拟订住房公积金的具体缴存比例，经市人民政府审核后，报省人民政府批准，向社会公布执行；
（三）确定住房公积金缴存基数上下限，并向社会公布执行；
（四）确定住房公积金住房贷款最高额度；
（五）审批住房公积金归集、使用计划及其执行情况的报告；
（六）审议住房公积金年度预算、决算；
（七）审议住房公积金增值收益分配方案；
（八）审议住房公积金呆账核销申请；
（九）审议管理中心拟向社会公布的住房公积金年度公报；
（十）审批缓缴住房公积金或者降低住房公积金缴存比例的
申请；
（十一）择优指定具有经营金融业务资格的银行办理住房公积金金融业务；
（十二）听取财政部门对住房公积金监督情况的通报、人民银行对受委托银行办理的住房公积金金融业务监管的通报、管理中心根据审计报告进行整改的汇报，并做出相应的决议或处理意见。
分项义务 · 「西安住房公积金管理委员会履行下列职责：」
-/
def check_aa3fb0c3dd9d_8 := review .obligation 12
theorem rule_aa3fb0c3dd9d_8 (xs : List Item) :
    check_aa3fb0c3dd9d_8 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_aa3fb0c3dd9d_8 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_aa3fb0c3dd9d_8 (List.replicate 12 .yes) = .clear := by decide
example : check_aa3fb0c3dd9d_8 (List.replicate 12 .unknown) = .pending := by decide
example : check_aa3fb0c3dd9d_8 (List.replicate 11 .no) = .wrongCount := by decide

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文
第十条　管理中心履行下列职责：
（一）拟订住房公积金具体管理办法，经西安住房公积金管理委员会审议通过后实施；
（二）编制住房公积金的归集、使用计划，并组织执行，编报计划执行情况的报告；
（三）编制住房公积金的年度预决算，经市财政部门审核，提交西安住房公积金管理委员会审议后组织执行；
（四）与西安住房公积金管理委员会指定的银行签订委托协议，办理住房公积金金融业务；
（五）负责住房公积金的统一核算，指导、监督分中心的内
部核算；
（六）审批个人住房公积金的提取和个人住房委托贷款的发放，按照西安住房公积金管理委员会审议批准的比例购买国债；
（七）负责住房公积金的保值和归还；
（八）提出住房公积金增值收益分配方案，经市财政部门审核，报西安住房公积金管理委员会审议通过后执行；
（九）审核单位降低住房公积金缴存比例或者缓缴的申请，报西安住房公积金管理委员会批准后执行；
（十）与职工、单位和受委托银行定期对账；
（十一）建立职工住房公积金个人明细账，向职工发放缴存住房公积金的有效凭证；
（十二）建立管理中心及其分中心的业务管理信息系统和监督管理信息系统；
（十三）向市财政部门和西安住房公积金管理委员会报送住房公积金财务报告，经西安住房公积金管理委员会审议通过后定期向社会公布；
（十四）向市财政部门提出住房公积金呆账核销申请，经西安住房公积金管理委员会审议通过后，根据省财政部门的审批意见办理呆账核销；
（十五）承办西安住房公积金管理委员会决定的其他事项。
分项义务 · 「管理中心履行下列职责：」
-/
def check_aa3fb0c3dd9d_10 := review .obligation 15
theorem rule_aa3fb0c3dd9d_10 (xs : List Item) :
    check_aa3fb0c3dd9d_10 xs = .unmet ↔ xs.length = 15 ∧ Item.no ∈ xs :=
  finding_iff .obligation 15 xs
example : check_aa3fb0c3dd9d_10 (.no :: List.replicate 14 .unknown) = .unmet := by decide
example : check_aa3fb0c3dd9d_10 (List.replicate 15 .yes) = .clear := by decide
example : check_aa3fb0c3dd9d_10 (List.replicate 15 .unknown) = .pending := by decide
example : check_aa3fb0c3dd9d_10 (List.replicate 14 .no) = .wrongCount := by decide

/- 《西安市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79add58a5ca3
原文
第十七条　体育活动的经营者应当履行下列义务：
（一）遵纪守法，文明经营；
（二）明码标价，公平交易；
（三）维护经营场所秩序；
（四）提供的服务符合保障消费者人身、财产安全的要求；
（五）保持经营场所的环境卫生；
（六）法律、法规规定的其他义务。
分项义务 · 「体育活动的经营者应当履行下列义务：」
-/
def check_70f79fc066e5_17 := review .obligation 6
theorem rule_70f79fc066e5_17 (xs : List Item) :
    check_70f79fc066e5_17 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_70f79fc066e5_17 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_70f79fc066e5_17 (List.replicate 6 .yes) = .clear := by decide
example : check_70f79fc066e5_17 (List.replicate 6 .unknown) = .pending := by decide
example : check_70f79fc066e5_17 (List.replicate 5 .no) = .wrongCount := by decide

/- 《西安市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79add58a5ca3
原文
第二十一条　消费者应当履行下列义务：
（一）文明礼貌，遵守社会公德；
（二）遵守体育经营场所的管理、安全规定，服从工作人员的指挥；
（三）爱护体育经营场所的设施、设备、器材；
（四）保持体育经营场所的环境卫生。
分项义务 · 「消费者应当履行下列义务：」
-/
def check_70f79fc066e5_21 := review .obligation 4
theorem rule_70f79fc066e5_21 (xs : List Item) :
    check_70f79fc066e5_21 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_70f79fc066e5_21 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_70f79fc066e5_21 (List.replicate 4 .yes) = .clear := by decide
example : check_70f79fc066e5_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_70f79fc066e5_21 (List.replicate 3 .no) = .wrongCount := by decide

/- 《西安市保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f
原文
第十五条　经营者应当遵守下列规定：
（一）不得将包装物的重量计入商品净重；
（二）不得拒绝消费者对商品计量的复核；
（三）对按规定应当当场开封调试的商品，不得拒绝开封调试；
（四）不得阻挠、拒绝对消费者申诉和投诉的调查。
分项义务 · 「经营者应当遵守下列规定：」
-/
def check_7193f0a2cdcc_15 := review .obligation 4
theorem rule_7193f0a2cdcc_15 (xs : List Item) :
    check_7193f0a2cdcc_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_7193f0a2cdcc_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_7193f0a2cdcc_15 (List.replicate 4 .yes) = .clear := by decide
example : check_7193f0a2cdcc_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_7193f0a2cdcc_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文
第二条　本市行政区域内公共汽车客运的规划、建设、运营、服务及相关活动，适用本条例。
地域和事项 · 「本市行政区域内公共汽车客运的规划、建设、运营、服务及相关活动，适用本条例。」
-/
def domain_deb1de553f84_2 : Domain := ⟨"陕西省", "西安市", "公共汽车客运的规划、建设、运营、服务及相关活动", false⟩
def check_deb1de553f84_2 := route domain_deb1de553f84_2
theorem rule_deb1de553f84_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_deb1de553f84_2 p c fact other = .included ↔ territory domain_deb1de553f84_2 p c ∧
    fact domain_deb1de553f84_2.subject = .yes ∧ (domain_deb1de553f84_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_deb1de553f84_2 p c fact other
example : check_deb1de553f84_2 "陕西省" "西安市" (fun _ => .yes) .no = .included := by decide
example : check_deb1de553f84_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_deb1de553f84_2 "陕西省" "西安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文
第三十七条　运营企业应当遵守下列规定：
（一）执行国家和行业标准、规范；
（二）建立健全安全生产和服务质量保障制度；
（三）定期组织从业人员进行职业道德、交通安全、服务规范、应急处置等方面的教育和培训；
（四）按照核准的票价收费，使用统一有效的票证；
（五）定期维修和检测运营车辆，确保车辆符合行车安全和环保标准；
（六）法律法规的其他有关规定。
分项义务 · 「运营企业应当遵守下列规定：」
-/
def check_deb1de553f84_37 := review .obligation 6
theorem rule_deb1de553f84_37 (xs : List Item) :
    check_deb1de553f84_37 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_deb1de553f84_37 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_deb1de553f84_37 (List.replicate 6 .yes) = .clear := by decide
example : check_deb1de553f84_37 (List.replicate 6 .unknown) = .pending := by decide
example : check_deb1de553f84_37 (List.replicate 5 .no) = .wrongCount := by decide

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文
第三十八条　运营企业投入运营的车辆应当符合下列要求：
（一）车辆技术性能符合相关标准；
（二）在规定的位置标明乘坐规则、收费标准、运营企业名称、线路走向示意图、警示标志、儿童免费乘车的身高标尺和服务监督电话号码等信息；
（三）在规定的位置设置线路标识牌、电子读卡器、投币机等设备；
（四）配备中英文语音报站系统和行驶记录定位装置；
（五）设置老、幼、病、残、孕的乘客专用座位和必要的急救备用药品；
（六）车容车貌整洁卫生，设施齐全完好；
（七）配置符合标准的安全锤、灭火器等安全应急设备，安装视频监控设备和车载终端；
（八）其他的车辆服务设施和标识。
分项义务 · 「运营企业投入运营的车辆应当符合下列要求：」
-/
def check_deb1de553f84_38 := review .obligation 8
theorem rule_deb1de553f84_38 (xs : List Item) :
    check_deb1de553f84_38 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_deb1de553f84_38 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_deb1de553f84_38 (List.replicate 8 .yes) = .clear := by decide
example : check_deb1de553f84_38 (List.replicate 8 .unknown) = .pending := by decide
example : check_deb1de553f84_38 (List.replicate 7 .no) = .wrongCount := by decide

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文
第四十一条　驾驶员、乘务员在提供运营服务时，应当遵守下列规定：
（一）遵守交通安全法律法规；
（二）按照规定的线路、站点和时间运营，不得到站不停、拒载乘客、中途甩客或者在站点外随意停车上下客；
（三）不得在车辆运行时闲谈、吸烟、使用手持电话；
（四）按照价格主管部门核准的票价收费，执行优惠乘车的有关规定；
（五）按照规定播报线路名称、走向和停靠站名称，提示安全注意事项，引导乘客有序乘车、文明让座；
（六）维护车内设施，保持车辆整洁；
（七）统一着装、文明服务，为老、幼、病、残、孕乘客提供必要的帮助；
（八）对车辆运行过程中出现的突发事件进行应急处置；
（九）按照相关规定使用车辆空调设施；
（十）其他有关运营服务的规定。
分项义务 · 「驾驶员、乘务员在提供运营服务时，应当遵守下列规定：」
-/
def check_deb1de553f84_41 := review .obligation 10
theorem rule_deb1de553f84_41 (xs : List Item) :
    check_deb1de553f84_41 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_deb1de553f84_41 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_deb1de553f84_41 (List.replicate 10 .yes) = .clear := by decide
example : check_deb1de553f84_41 (List.replicate 10 .unknown) = .pending := by decide
example : check_deb1de553f84_41 (List.replicate 9 .no) = .wrongCount := by decide

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文
第四十二条　乘客应当遵守下列规定：
（一）按照规定的票价支付费用或者主动出示有效乘车凭证；
（二）遵守乘车规则，爱护公共汽车服务设施；
（三）不得吸烟、饮酒、随意吐痰、乱扔废弃物等；
（四）不得携带易燃、易爆、剧毒等危险品或者易污染车厢环境和损伤他人的物品；
（五）不得在车厢内从事营销、乞讨、卖艺或者发放宣传品等活动；
（六）学龄前儿童、醉酒者、精神疾病患者和行动不便者，应当在他人陪同下乘车；
（七）不得携带宠物；
（八）不得有其他侵害司乘人员和乘客人身安全或者妨碍车辆正常运行的行为。
分项义务 · 「乘客应当遵守下列规定：」
-/
def check_deb1de553f84_42 := review .obligation 8
theorem rule_deb1de553f84_42 (xs : List Item) :
    check_deb1de553f84_42 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_deb1de553f84_42 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_deb1de553f84_42 (List.replicate 8 .yes) = .clear := by decide
example : check_deb1de553f84_42 (List.replicate 8 .unknown) = .pending := by decide
example : check_deb1de553f84_42 (List.replicate 7 .no) = .wrongCount := by decide

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文
第十六条　公园设计应当符合下列要求：
（一）设计方案符合国家有关技术规范、安全标准、本市城市绿地系统规划和公园建设与保护专项规划；
（二）公园基础设施的设置符合相关设计标准；
（三）公园出入口的设置符合道路交通规划要求。
政府投资建设管理的公园，建设单位应当将设计方案报市公园行政主管部门审查。大型及重点区域公园设计方案经市公园行政主管部门审查后报市人民政府批准。
经依法批准的公园设计方案非经法定程序不得擅自变更；确需变更的，应当按照原审批程序报批。经批准的公园设计方案总平面图，应当在公园显著位置公布，接受公众监督。
建设单位应当委托具有相应资质的单位承担公园设计。
分项义务 · 「公园设计应当符合下列要求：」
-/
def check_429505fb179b_16 := review .obligation 3
theorem rule_429505fb179b_16 (xs : List Item) :
    check_429505fb179b_16 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_429505fb179b_16 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_429505fb179b_16 (List.replicate 3 .yes) = .clear := by decide
example : check_429505fb179b_16 (List.replicate 3 .unknown) = .pending := by decide
example : check_429505fb179b_16 (List.replicate 2 .no) = .wrongCount := by decide

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文
第三十条　公园管理单位应当履行下列职责：
（一）依据规划和有关规范对公园进行建设、维护和管理；
（二）建立健全公园管理制度；
（三）建立公园档案并依法予以妥善保存；
（四）保持公园设备设施、绿化景观和园容园貌良好，维护正常游览秩序；
（五）管理公园内文化健身娱乐、经营服务等活动；
（六）执行安全管理规范，保障公园经营、游览等活动安全；
（七）制止破坏公园设施、景观的行为，依法要求责任人赔偿；
（八）引导公众、志愿者参与公园管理服务活动；
（九）公园行政主管部门规定的其他职责。
分项义务 · 「公园管理单位应当履行下列职责：」
-/
def check_429505fb179b_30 := review .obligation 9
theorem rule_429505fb179b_30 (xs : List Item) :
    check_429505fb179b_30 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_429505fb179b_30 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_429505fb179b_30 (List.replicate 9 .yes) = .clear := by decide
example : check_429505fb179b_30 (List.replicate 9 .unknown) = .pending := by decide
example : check_429505fb179b_30 (List.replicate 8 .no) = .wrongCount := by decide

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文
第四十三条　游客在公园内应当遵守下列规定：
（一）文明游园，遵守公园管理规定，不得妨碍公园管理活动；
（二）注意公园安全警示，不得在非开放时间进园，不得放飞孔明灯、燃放烟花爆竹，不得在非指定区域游泳、垂钓、宿营等；
（三）维护公园游览秩序，不得携带危险品入园，不得在非吸烟区吸烟或者在禁火区使用明火，不得在公园内乞讨，不得擅自散发宣传品、张贴广告、悬挂标语、贩卖物品，不得圈占场地；
（四）维护公园环境卫生，不得随地吐痰、便溺，不得乱扔果皮、纸屑、烟蒂、口香糖及其他物品；
（五）维护公园休憩环境，不得大声喧哗妨碍他人游憩；
（六）爱护公园财物，不得损毁花草树木，不得捕捉或者伤害动物，不得损坏各类设施、设备或者乱涂写、乱刻画；
（七）未经公园管理单位允许，不得放生动物或者种植植物；
（八）不得进行算命、占卜等封建迷信等活动；
（九）不得在非宗教场所进行宗教活动；
（十）不得从事其他违反法律、法规和公序良俗的活动。
分项义务 · 「游客在公园内应当遵守下列规定：」
-/
def check_429505fb179b_43 := review .obligation 10
theorem rule_429505fb179b_43 (xs : List Item) :
    check_429505fb179b_43 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_429505fb179b_43 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_429505fb179b_43 (List.replicate 10 .yes) = .clear := by decide
example : check_429505fb179b_43 (List.replicate 10 .unknown) = .pending := by decide
example : check_429505fb179b_43 (List.replicate 9 .no) = .wrongCount := by decide

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文
第二条　本市行政区域内的养老服务及其监督管理工作，适用本条例。
地域和事项 · 「本市行政区域内的养老服务及其监督管理工作，适用本条例。」
-/
def domain_9d9c457ca49c_2 : Domain := ⟨"陕西省", "西安市", "的养老服务及其监督管理工作", false⟩
def check_9d9c457ca49c_2 := route domain_9d9c457ca49c_2
theorem rule_9d9c457ca49c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9d9c457ca49c_2 p c fact other = .included ↔ territory domain_9d9c457ca49c_2 p c ∧
    fact domain_9d9c457ca49c_2.subject = .yes ∧ (domain_9d9c457ca49c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9d9c457ca49c_2 p c fact other
example : check_9d9c457ca49c_2 "陕西省" "西安市" (fun _ => .yes) .no = .included := by decide
example : check_9d9c457ca49c_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9d9c457ca49c_2 "陕西省" "西安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文
第二条　本条例适用于本市行政区域内出租汽车的经营和管理活动。
地域和事项 · 「本条例适用于本市行政区域内出租汽车的经营和管理活动。」
-/
def domain_64a2967834fa_2 : Domain := ⟨"陕西省", "西安市", "出租汽车的经营和管理活动", false⟩
def check_64a2967834fa_2 := route domain_64a2967834fa_2
theorem rule_64a2967834fa_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_64a2967834fa_2 p c fact other = .included ↔ territory domain_64a2967834fa_2 p c ∧
    fact domain_64a2967834fa_2.subject = .yes ∧ (domain_64a2967834fa_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_64a2967834fa_2 p c fact other
example : check_64a2967834fa_2 "陕西省" "西安市" (fun _ => .yes) .no = .included := by decide
example : check_64a2967834fa_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_64a2967834fa_2 "陕西省" "西安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文
第三十条　出租汽车经营者应当遵守下列规定：
（一）遵守法律法规和有关规定，接受出租汽车行业管理机构的监督、检查和指导；
（二）定期对出租汽车驾驶员进行业务素质、安全营运、规范服务教育；
（三）按照规定对计价器进行周期检定；
（四）依法缴纳税费；
（五）按时向出租汽车行业管理机构报送有关报表；
（六）承包经营或者聘用驾驶员，应当依法签订合同；
（七）不得将出租汽车交由无出租汽车驾驶员从业资格证者营运；
（八）不得随意在出租汽车车体上设置、张贴或者悬挂广告；
（九）配合出租汽车行业管理机构做好乘客投诉的调查处理工作。
分项义务 · 「出租汽车经营者应当遵守下列规定：」
-/
def check_64a2967834fa_30 := review .obligation 9
theorem rule_64a2967834fa_30 (xs : List Item) :
    check_64a2967834fa_30 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_64a2967834fa_30 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_64a2967834fa_30 (List.replicate 9 .yes) = .clear := by decide
example : check_64a2967834fa_30 (List.replicate 9 .unknown) = .pending := by decide
example : check_64a2967834fa_30 (List.replicate 8 .no) = .wrongCount := by decide

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文
第三十二条　出租汽车驾驶员营运服务时应当遵守下列规定：
（一）符合行业规范服务标准，文明礼貌、规范服务；
（二）符合行业车容车貌标准，保持车辆整洁卫生；
（三）服从管理和调度，做到安全行车、文明驾驶；
（四）选定最佳行驶路线，不得在营运途中故意绕行；
（五）正确使用计价器，按照计价器显示金额收费，并主动出具清晰可辨的专用票据；专用票据不得转借、撕毁、混用，丢失应立即上报所属经营企业；
（六）提醒乘客不要遗忘携带的物品，发现乘客遗失物品的，应当归还失主或者交出租汽车行业管理机构，不得隐匿、丢弃；
（七）不得拒绝载客，交接班或者暂停营运时，应当使用交接班导向牌或者停运牌；
（八）未经乘客同意不得招徕其他乘客；
（九）遇抢险救灾、重大活动等特殊情况时，应当服从出租汽车行业管理机构的统一调度和指挥。
分项义务 · 「出租汽车驾驶员营运服务时应当遵守下列规定：」
-/
def check_64a2967834fa_32 := review .obligation 9
theorem rule_64a2967834fa_32 (xs : List Item) :
    check_64a2967834fa_32 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_64a2967834fa_32 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_64a2967834fa_32 (List.replicate 9 .yes) = .clear := by decide
example : check_64a2967834fa_32 (List.replicate 9 .unknown) = .pending := by decide
example : check_64a2967834fa_32 (List.replicate 8 .no) = .wrongCount := by decide

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文
第三十六条　乘客应当遵守下列规定：
（一）文明乘车，不乱扔废弃物、不污损车辆；
（二）按计价器显示金额付费，支付乘车途中的过桥、过路及停车费用；
（三）不携带易燃易爆等危害公共安全和环境卫生的物品上车；
（四）不向驾驶员提出违反道路交通管理、治安管理规定的要求。
分项义务 · 「乘客应当遵守下列规定：」
-/
def check_64a2967834fa_36 := review .obligation 4
theorem rule_64a2967834fa_36 (xs : List Item) :
    check_64a2967834fa_36 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_64a2967834fa_36 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_64a2967834fa_36 (List.replicate 4 .yes) = .clear := by decide
example : check_64a2967834fa_36 (List.replicate 4 .unknown) = .pending := by decide
example : check_64a2967834fa_36 (List.replicate 3 .no) = .wrongCount := by decide

/- 《西安市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860bb8e4aa3e61
原文
第二条　本条例适用于本市行政区域内反餐饮浪费的宣传教育、监督管理及相关活动。
地域和事项 · 「本条例适用于本市行政区域内反餐饮浪费的宣传教育、监督管理及相关活动。」
-/
def domain_c8d13dc5f9ba_2 : Domain := ⟨"陕西省", "西安市", "反餐饮浪费的宣传教育、监督管理及相关活动", false⟩
def check_c8d13dc5f9ba_2 := route domain_c8d13dc5f9ba_2
theorem rule_c8d13dc5f9ba_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c8d13dc5f9ba_2 p c fact other = .included ↔ territory domain_c8d13dc5f9ba_2 p c ∧
    fact domain_c8d13dc5f9ba_2.subject = .yes ∧ (domain_c8d13dc5f9ba_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c8d13dc5f9ba_2 p c fact other
example : check_c8d13dc5f9ba_2 "陕西省" "西安市" (fun _ => .yes) .no = .included := by decide
example : check_c8d13dc5f9ba_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c8d13dc5f9ba_2 "陕西省" "西安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西安市地下水条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d40d5fa282b
原文
第二条　本市行政区域内地下水的调查与规划、保护与利用、监测和监督管理等活动，适用本条例。
本条例所称地下水，是指赋存于地表以下的水。
地域和事项 · 「本市行政区域内地下水的调查与规划、保护与利用、监测和监督管理等活动，适用本条例。」
-/
def domain_c565a1d273ee_2 : Domain := ⟨"陕西省", "西安市", "地下水的调查与规划、保护与利用、监测和监督管理等活动", false⟩
def check_c565a1d273ee_2 := route domain_c565a1d273ee_2
theorem rule_c565a1d273ee_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c565a1d273ee_2 p c fact other = .included ↔ territory domain_c565a1d273ee_2 p c ∧
    fact domain_c565a1d273ee_2.subject = .yes ∧ (domain_c565a1d273ee_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c565a1d273ee_2 p c fact other
example : check_c565a1d273ee_2 "陕西省" "西安市" (fun _ => .yes) .no = .included := by decide
example : check_c565a1d273ee_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c565a1d273ee_2 "陕西省" "西安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西安市地下水条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d40d5fa282b
原文
第二十二条　市水行政主管部门会同市资源规划主管部门，根据水文地质条件和地下水保护要求，划定需要取水的地热能开发利用项目的禁止和限制取水范围，并根据资源开发利用强度、水位变化、环境地质条件变化等，实行动态调整。
需要取水的地热能开发利用项目，应当遵守下列规定：
（一）地下水供水管、回灌管不得与系统外的管道连接；
（二）取水应当全部回灌到同一含水层；
（三）合理布置井数和井间距，水井的设置应当避开有污染的地面和地层，抽水井和回灌井口应当设置水位监测口、水样采集口等；
（四）项目投入运行后，应当对抽水量、回灌量及其水质、水位进行定期监测，并将监测结果报水行政主管部门；
（五）法律法规规定的其他要求。
分项义务 · 「需要取水的地热能开发利用项目，应当遵守下列规定：」
-/
def check_c565a1d273ee_22 := review .obligation 5
theorem rule_c565a1d273ee_22 (xs : List Item) :
    check_c565a1d273ee_22 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c565a1d273ee_22 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c565a1d273ee_22 (List.replicate 5 .yes) = .clear := by decide
example : check_c565a1d273ee_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_c565a1d273ee_22 (List.replicate 4 .no) = .wrongCount := by decide

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文
第二条　本条例适用于本市行政区域内城乡建设档案的收集、整理、报送、接收、保护、利用和管理活动。
地域和事项 · 「本条例适用于本市行政区域内城乡建设档案的收集、整理、报送、接收、保护、利用和管理活动。」
-/
def domain_9c186aef0df5_2 : Domain := ⟨"陕西省", "西安市", "城乡建设档案的收集、整理、报送、接收、保护、利用和管理活动", false⟩
def check_9c186aef0df5_2 := route domain_9c186aef0df5_2
theorem rule_9c186aef0df5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9c186aef0df5_2 p c fact other = .included ↔ territory domain_9c186aef0df5_2 p c ∧
    fact domain_9c186aef0df5_2.subject = .yes ∧ (domain_9c186aef0df5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9c186aef0df5_2 p c fact other
example : check_9c186aef0df5_2 "陕西省" "西安市" (fun _ => .yes) .no = .included := by decide
example : check_9c186aef0df5_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9c186aef0df5_2 "陕西省" "西安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文
第十七条　城乡建设档案应当符合下列规定：
（一）内容真实、准确、完整；
（二）档案材料应当为原件，依照有关规定可以报送副本或者复制件的，复制件上应当注明原件的保存处，并加盖原件保存单位印章；
（三）建设工程竣工图图样清晰，与工程实体相符，签章手续完备；
（四）按照有关规范整理立卷，使用符合国家标准的档案装具；
（五）符合有关技术规范的其他要求。
分项义务 · 「城乡建设档案应当符合下列规定：」
-/
def check_9c186aef0df5_17 := review .obligation 5
theorem rule_9c186aef0df5_17 (xs : List Item) :
    check_9c186aef0df5_17 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_9c186aef0df5_17 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_9c186aef0df5_17 (List.replicate 5 .yes) = .clear := by decide
example : check_9c186aef0df5_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_9c186aef0df5_17 (List.replicate 4 .no) = .wrongCount := by decide

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文
第五十三条　在村庄规划区内进行企业、乡村基础设施、公共设施、公益事业和农村集中住宅建设的，建设单位或者个人应当向街道办事处提出申请，由街道办事处报街道办事处所在地的县规划行政管理部门批准后，核发乡村建设规划许可证。
村庄属街道办事处管辖的，建设单位或者个人应当向街道办事处提出申请，由街道办事处报所在区规划分局核发乡村建设规划许可证。
申请乡村建设规划许可证应当提交下列材料：
（一）申请书；
（二）建设项目批准文件；
（三）农民集体土地建设用地权属证明；
（四）经村民会议或者村民代表会议讨论通过的建设用地使用协议；
（五）建设工程设计方案；
（六）法律、法规规定的其他材料。
规划行政管理部门经审查对符合村庄规划要求的，应当核发乡村建设规划许可证。
建设单位或者个人取得乡村建设规划许可证后，方可办理用地审批手续。
分项义务 · 「申请乡村建设规划许可证应当提交下列材料：」
-/
def check_c9ea1e6622f2_53 := review .obligation 6
theorem rule_c9ea1e6622f2_53 (xs : List Item) :
    check_c9ea1e6622f2_53 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c9ea1e6622f2_53 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c9ea1e6622f2_53 (List.replicate 6 .yes) = .clear := by decide
example : check_c9ea1e6622f2_53 (List.replicate 6 .unknown) = .pending := by decide
example : check_c9ea1e6622f2_53 (List.replicate 5 .no) = .wrongCount := by decide

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文
第三十七条　城市供水企业应当履行下列义务：
（一）供水应当符合国家规定的压力和水质标准，保障安全正常供水；
（二）依照价格主管部门批准的水价标准计量收费；
（三）定期检查、维护供水设施；
（四）设立服务电话，并向社会公布；
（五）按规定向水行政主管部门报告供水、用水相关数据；
（六）接受水行政主管部门及卫生健康、生态环境、发改、市场监管等有关部门的监督检查。
分项义务 · 「城市供水企业应当履行下列义务：」
-/
def check_ae05c865e4a8_37 := review .obligation 6
theorem rule_ae05c865e4a8_37 (xs : List Item) :
    check_ae05c865e4a8_37 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_ae05c865e4a8_37 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_ae05c865e4a8_37 (List.replicate 6 .yes) = .clear := by decide
example : check_ae05c865e4a8_37 (List.replicate 6 .unknown) = .pending := by decide
example : check_ae05c865e4a8_37 (List.replicate 5 .no) = .wrongCount := by decide

/- 《西安市城市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79d566f8545c
原文
第二条　本市行政区域内城市地下综合管廊的规划、建设、运营和管理等活动，适用本条例。
地域和事项 · 「本市行政区域内城市地下综合管廊的规划、建设、运营和管理等活动，适用本条例。」
-/
def domain_917b78c19c03_2 : Domain := ⟨"陕西省", "西安市", "城市地下综合管廊的规划、建设、运营和管理等活动", false⟩
def check_917b78c19c03_2 := route domain_917b78c19c03_2
theorem rule_917b78c19c03_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_917b78c19c03_2 p c fact other = .included ↔ territory domain_917b78c19c03_2 p c ∧
    fact domain_917b78c19c03_2.subject = .yes ∧ (domain_917b78c19c03_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_917b78c19c03_2 p c fact other
example : check_917b78c19c03_2 "陕西省" "西安市" (fun _ => .yes) .no = .included := by decide
example : check_917b78c19c03_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_917b78c19c03_2 "陕西省" "西安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西安市城市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79d566f8545c
原文
第二十六条　综合管廊运营单位应当遵守下列规定：
（一）建立运营、维护和安全管理制度，配备专业技术人员和专职安全管理人员，实时监控和定期巡查运行情况；
（二）养护和维修共用设施设备，建立养护维修档案，保障设施设备正常运转；
（三）统筹安排管线单位日常维护管理，配合管线单位的巡查、养护和维修；
（四）加强综合管廊隐患排查治理，定期对运行情况进行检测和安全评估，并向住房建设行政主管部门报告；
（五）组织制定综合管廊安全应急预案，定期组织演练，发生险情时采取紧急措施，及时通知相关管线单位抢修；
（六）保障综合管廊正常运营的其他规定。
分项义务 · 「综合管廊运营单位应当遵守下列规定：」
-/
def check_917b78c19c03_26 := review .obligation 6
theorem rule_917b78c19c03_26 (xs : List Item) :
    check_917b78c19c03_26 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_917b78c19c03_26 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_917b78c19c03_26 (List.replicate 6 .yes) = .clear := by decide
example : check_917b78c19c03_26 (List.replicate 6 .unknown) = .pending := by decide
example : check_917b78c19c03_26 (List.replicate 5 .no) = .wrongCount := by decide

/- 《西安市城市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79d566f8545c
原文
第二十七条　管线单位应当遵守下列规定：
（一）建立管线维护管理和安全责任制度，确保管线正常运行；
（二）按照标准敷设管线，严格执行安全技术规程，在综合管廊内实施明火等危险作业的，需征得综合管廊运营单位的同意；
（三）施工时对综合管廊及既有管线采取有效的保护措施；
（四）及时清理废弃管线及管线作业产生的垃圾、废水；
（五）向综合管廊运营单位提供本单位管线安全运营须知，明确故障类型以及处置方式；
（六）制定管线安全应急预案，配合综合管廊运营单位做好安全运行工作；
（七）保障管线正常运行的其他规定。
分项义务 · 「管线单位应当遵守下列规定：」
-/
def check_917b78c19c03_27 := review .obligation 7
theorem rule_917b78c19c03_27 (xs : List Item) :
    check_917b78c19c03_27 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_917b78c19c03_27 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_917b78c19c03_27 (List.replicate 7 .yes) = .clear := by decide
example : check_917b78c19c03_27 (List.replicate 7 .unknown) = .pending := by decide
example : check_917b78c19c03_27 (List.replicate 6 .no) = .wrongCount := by decide

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文
第四十三条　任何单位和个人必须遵守下列规定：
（一）不得随地吐痰、便溺，乱扔瓜果皮核、包装物、纸屑、烟头、口香糖等废弃物；
（二）不得在街道、树坑、绿篱、花坛、草坪、公厕乱堆乱倒垃圾、渣土、污水、粪便及其他污物；
（三）不得在城市道路、绿地、广场、垃圾收集容器内焚烧垃圾、枝叶及其他杂物；
（四）不得在城市道路和广场抛撒、焚烧纸钱冥票；
（五）因教学、科研以及其他特殊需要饲养的外，不得在城区和近郊居民区饲养鸡、鸭、鹅、兔、猪、羊等家禽家畜；
（六）不得在沿街店铺门外摆放炉灶、吊挂堆放杂物及其他影响城市环境卫生的物品；
（七）不得擅自在建筑物、公共设施、树干上涂写、刻画和贴挂；
（八）不得擅自在城市道路和公共场所散发宣传品、广告；
（九）不得乱弃动物尸体；
（十）不得有损害市容和环境卫生的其他行为。
分项义务 · 「任何单位和个人必须遵守下列规定：」
-/
def check_1ea097c8c981_43 := review .obligation 10
theorem rule_1ea097c8c981_43 (xs : List Item) :
    check_1ea097c8c981_43 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_1ea097c8c981_43 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_1ea097c8c981_43 (List.replicate 10 .yes) = .clear := by decide
example : check_1ea097c8c981_43 (List.replicate 10 .unknown) = .pending := by decide
example : check_1ea097c8c981_43 (List.replicate 9 .no) = .wrongCount := by decide

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文
第五十九条　城市管理工作人员执行职务时，应当遵守下列规定：
（一）须佩戴标志，出示执法证件，并有两名以上执法人员在场；
（二）罚款须开具统一印制的收据；
（三）严禁侮辱、殴打行政管理相对人。
分项义务 · 「城市管理工作人员执行职务时，应当遵守下列规定：」
-/
def check_1ea097c8c981_59 := review .obligation 3
theorem rule_1ea097c8c981_59 (xs : List Item) :
    check_1ea097c8c981_59 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_1ea097c8c981_59 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_1ea097c8c981_59 (List.replicate 3 .yes) = .clear := by decide
example : check_1ea097c8c981_59 (List.replicate 3 .unknown) = .pending := by decide
example : check_1ea097c8c981_59 (List.replicate 2 .no) = .wrongCount := by decide

/- 《西安市城市房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f794a88c443da
原文
第七条　申请房屋租赁登记备案应当提交下列文件：
（一）房屋租赁登记申请书；
（二）房地产权属证书或者证明其房屋产权、使用权合法的有效证件；
（三）出租人、承租人的身份证件或者其他合法证件；
（四）出租共有房屋，须提供其他共有人同意出租的证明；
（五）出租委托代管房屋，须提供委托人授权出租的证明；
（六）书面租赁合同；
（七）转租房屋，转租人应当提供出租人同意的书面证明；
（八）法律、法规规定房屋租赁应当提交的其他证明文件。
分项义务 · 「申请房屋租赁登记备案应当提交下列文件：」
-/
def check_43c3ff0b4ddb_7 := review .obligation 8
theorem rule_43c3ff0b4ddb_7 (xs : List Item) :
    check_43c3ff0b4ddb_7 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_43c3ff0b4ddb_7 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_43c3ff0b4ddb_7 (List.replicate 8 .yes) = .clear := by decide
example : check_43c3ff0b4ddb_7 (List.replicate 8 .unknown) = .pending := by decide
example : check_43c3ff0b4ddb_7 (List.replicate 7 .no) = .wrongCount := by decide

/- 《西安市城市房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f794a88c443da
原文
第十七条　有下列情形之一的，房屋租赁当事人可以变更或者解除租赁合同：
（一）法律、法规规定或者合同约定可以变更或者解除合同的；
（二）因不可抗力致使租赁合同无法继续履行的；
（三）当事人双方协商一致的。
因变更或者解除租赁合同，使一方当事人遭受损失的，除依法可以免除责任的外，应当由责任方承担相应的赔偿责任。
列举情形之一 · 「有下列情形之一的，房屋租赁当事人可以变更或者解除租赁合同：」
-/
def check_43c3ff0b4ddb_17 := review .alternative 3
theorem rule_43c3ff0b4ddb_17 (xs : List Item) :
    check_43c3ff0b4ddb_17 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_43c3ff0b4ddb_17 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_43c3ff0b4ddb_17 (List.replicate 3 .no) = .clear := by decide
example : check_43c3ff0b4ddb_17 (List.replicate 3 .unknown) = .pending := by decide
example : check_43c3ff0b4ddb_17 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文
第二条　本市行政区域内城市污水处理和再生水利用的规划、建设、运营和管理等活动，适用本条例。
地域和事项 · 「本市行政区域内城市污水处理和再生水利用的规划、建设、运营和管理等活动，适用本条例。」
-/
def domain_c71cad8116bb_2 : Domain := ⟨"陕西省", "西安市", "城市污水处理和再生水利用的规划、建设、运营和管理等活动", false⟩
def check_c71cad8116bb_2 := route domain_c71cad8116bb_2
theorem rule_c71cad8116bb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c71cad8116bb_2 p c fact other = .included ↔ territory domain_c71cad8116bb_2 p c ∧
    fact domain_c71cad8116bb_2.subject = .yes ∧ (domain_c71cad8116bb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c71cad8116bb_2 p c fact other
example : check_c71cad8116bb_2 "陕西省" "西安市" (fun _ => .yes) .no = .included := by decide
example : check_c71cad8116bb_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c71cad8116bb_2 "陕西省" "西安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西安市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863d5025e1041
原文
第十九条　有下列情形之一的，经城管执法部门负责人批准，可以查封、扣押涉嫌违法的工具、物品：
（一）适用先行登记保存不足以防止当事人销毁或者转移证据的；
（二）当事人拒不改正或者有证据证明其转移财产逃避义务的；
（三）有可能危害人身健康、威胁公共安全、破坏环境资源的物品；
（四）有法律、法规规定的其他情形的。
城管执法部门实施查封、扣押措施的，应当依照法律法规规定的条件、程序和期限执行。不及时实施查封、扣押，可能影响公共利益或者案件查处的，经城管执法部门负责人同意，可以先行查封、扣押，但应当在二十四小时内补办查封、扣押的批准手续。
列举情形之一 · 「有下列情形之一的，经城管执法部门负责人批准，可以查封、扣押涉嫌违法的工具、物品：」
-/
def check_48651fa8bb4e_19 := review .alternative 4
theorem rule_48651fa8bb4e_19 (xs : List Item) :
    check_48651fa8bb4e_19 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_48651fa8bb4e_19 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_48651fa8bb4e_19 (List.replicate 4 .no) = .clear := by decide
example : check_48651fa8bb4e_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_48651fa8bb4e_19 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《西安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db
原文
第二条　本条例适用于本市行政区域内城市绿化的规划、建设、保护和管理。
地域和事项 · 「本条例适用于本市行政区域内城市绿化的规划、建设、保护和管理。」
-/
def domain_b6800c02fabb_2 : Domain := ⟨"陕西省", "西安市", "城市绿化的规划、建设、保护和管理", false⟩
def check_b6800c02fabb_2 := route domain_b6800c02fabb_2
theorem rule_b6800c02fabb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b6800c02fabb_2 p c fact other = .included ↔ territory domain_b6800c02fabb_2 p c ∧
    fact domain_b6800c02fabb_2.subject = .yes ∧ (domain_b6800c02fabb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b6800c02fabb_2 p c fact other
example : check_b6800c02fabb_2 "陕西省" "西安市" (fun _ => .yes) .no = .included := by decide
example : check_b6800c02fabb_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b6800c02fabb_2 "陕西省" "西安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文
第二条　本市行政区域内城市轨道交通的规划、建设、运营、设施保护及其管理等相关活动，适用本条例。
地域和事项 · 「本市行政区域内城市轨道交通的规划、建设、运营、设施保护及其管理等相关活动，适用本条例。」
-/
def domain_8b2372de0ece_2 : Domain := ⟨"陕西省", "西安市", "城市轨道交通的规划、建设、运营、设施保护及其管理等相关活动", false⟩
def check_8b2372de0ece_2 := route domain_8b2372de0ece_2
theorem rule_8b2372de0ece_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8b2372de0ece_2 p c fact other = .included ↔ territory domain_8b2372de0ece_2 p c ∧
    fact domain_8b2372de0ece_2.subject = .yes ∧ (domain_8b2372de0ece_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8b2372de0ece_2 p c fact other
example : check_8b2372de0ece_2 "陕西省" "西安市" (fun _ => .yes) .no = .included := by decide
example : check_8b2372de0ece_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8b2372de0ece_2 "陕西省" "西安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西安市居民住宅区消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cf4cb8fd265be
原文
第二条　本市行政区域内居民住宅区有关的消防安全责任、消防安全管理及其监督活动，适用本规定。
本规定所称居民住宅区，是指供居民居住使用的建筑及其配套设施、设备所在的区域和相关场地，包括城镇居民住宅区、农村居民居住区域。
地域和事项 · 「本市行政区域内居民住宅区有关的消防安全责任、消防安全管理及其监督活动，适用本规定。」
-/
def domain_077758eb21d3_2 : Domain := ⟨"陕西省", "西安市", "居民住宅区有关的消防安全责任、消防安全管理及其监督活动", false⟩
def check_077758eb21d3_2 := route domain_077758eb21d3_2
theorem rule_077758eb21d3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_077758eb21d3_2 p c fact other = .included ↔ territory domain_077758eb21d3_2 p c ∧
    fact domain_077758eb21d3_2.subject = .yes ∧ (domain_077758eb21d3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_077758eb21d3_2 p c fact other
example : check_077758eb21d3_2 "陕西省" "西安市" (fun _ => .yes) .no = .included := by decide
example : check_077758eb21d3_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_077758eb21d3_2 "陕西省" "西安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西安市居民住宅区消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cf4cb8fd265be
原文
第二十五条　禁止在居民住宅区实施下列行为：
（一）占用、堵塞、封闭疏散通道、安全出口或者其他妨碍安全疏散的行为；
（二）占用、堵塞、封闭消防车通道，妨碍消防车通行；
（三）占用、堵塞、封闭消防车登高操作场地，在消防车通道上方、登高操作面设置妨碍消防车作业的障碍物；
（四）损坏、挪用或者擅自拆除、停用消防设施、器材；
（五）埋压、圈占、遮挡消火栓或者占用防火间距；
（六）违反规定将常闭式防火门处于开启状态；
（七）擅自变更建筑的使用性质、用途，擅自改变防火防烟分区；
（八）侵占、损坏建筑共用部位、共用设施设备影响消防安全；
（九）损坏建筑内楼层间电缆井、管道井的防火分隔，或者在电缆井、管道井等竖向管井内堆放杂物；
（十）损坏、遮挡、覆盖消防安全疏散指示标志；
（十一）违反燃气安全使用规定，擅自安装、改装、拆除燃气设备和用具，或者在高层住宅建筑内使用瓶装液化石油气；
（十二）违反规定进行电焊、气焊、气割等明火作业；
（十三）违反规定对建筑物外立面进行装饰装修，影响建筑防火、防烟性能和灭火救援；
（十四）违反法律法规和国家有关规定停放电动车或者为电动车充电；
（十五）使用住宅建筑的电梯运载电动车或者携带电动车蓄电池进入电梯；
（十六）法律法规和国家有关规定明确的其他影响消防安全的行为。
分项禁止 · 「禁止在居民住宅区实施下列行为：」
-/
def check_077758eb21d3_25 := review .prohibition 16
theorem rule_077758eb21d3_25 (xs : List Item) :
    check_077758eb21d3_25 xs = .prohibited ↔ xs.length = 16 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 16 xs
example : check_077758eb21d3_25 (.yes :: List.replicate 15 .unknown) = .prohibited := by decide
example : check_077758eb21d3_25 (List.replicate 16 .no) = .clear := by decide
example : check_077758eb21d3_25 (List.replicate 16 .unknown) = .pending := by decide
example : check_077758eb21d3_25 (List.replicate 15 .yes) = .wrongCount := by decide

/- 《西安市工业节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb92018359fee54f40f6
原文
第三十二条　市节能监察机构履行下列职责：
（一）监督检查被监察单位执行节能法律、法规和强制性节能标准的情况；
（二）依法处理被监察单位违反节能法律、法规的行为；
（三）受理违法违规工业用能行为的举报和投诉；
（四）开展工业节能领域相关法律、法规的宣传和培训；
（五）节能法律、法规规定的其他职责。
分项义务 · 「市节能监察机构履行下列职责：」
-/
def check_a705fd01a9b7_32 := review .obligation 5
theorem rule_a705fd01a9b7_32 (xs : List Item) :
    check_a705fd01a9b7_32 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_a705fd01a9b7_32 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_a705fd01a9b7_32 (List.replicate 5 .yes) = .clear := by decide
example : check_a705fd01a9b7_32 (List.replicate 5 .unknown) = .pending := by decide
example : check_a705fd01a9b7_32 (List.replicate 4 .no) = .wrongCount := by decide

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文
第二条　本条例适用于本市行政区域内市政工程设施的规划、建设、使用和管理等活动。
地域和事项 · 「本条例适用于本市行政区域内市政工程设施的规划、建设、使用和管理等活动。」
-/
def domain_138cc67b1861_2 : Domain := ⟨"陕西省", "西安市", "市政工程设施的规划、建设、使用和管理等活动", false⟩
def check_138cc67b1861_2 := route domain_138cc67b1861_2
theorem rule_138cc67b1861_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_138cc67b1861_2 p c fact other = .included ↔ territory domain_138cc67b1861_2 p c ∧
    fact domain_138cc67b1861_2.subject = .yes ∧ (domain_138cc67b1861_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_138cc67b1861_2 p c fact other
example : check_138cc67b1861_2 "陕西省" "西安市" (fun _ => .yes) .no = .included := by decide
example : check_138cc67b1861_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_138cc67b1861_2 "陕西省" "西安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文
第二条　本条例适用于本市行政区域内建筑垃圾的排放、运输、消纳、综合利用等处置活动。
本条例所称建筑垃圾，是指单位和个人新建、改建、扩建、拆除各类建筑物、构筑物、管网，道路施工，装饰装修房屋等所产生的渣土、弃料及其他废弃物。
地域和事项 · 「本条例适用于本市行政区域内建筑垃圾的排放、运输、消纳、综合利用等处置活动。」
-/
def domain_d115a318d2bd_2 : Domain := ⟨"陕西省", "西安市", "建筑垃圾的排放、运输、消纳、综合利用等处置活动", false⟩
def check_d115a318d2bd_2 := route domain_d115a318d2bd_2
theorem rule_d115a318d2bd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d115a318d2bd_2 p c fact other = .included ↔ territory domain_d115a318d2bd_2 p c ∧
    fact domain_d115a318d2bd_2.subject = .yes ∧ (domain_d115a318d2bd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d115a318d2bd_2 p c fact other
example : check_d115a318d2bd_2 "陕西省" "西安市" (fun _ => .yes) .no = .included := by decide
example : check_d115a318d2bd_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d115a318d2bd_2 "陕西省" "西安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文
第十条　排放建筑垃圾的施工工地应当符合下列条件：
（一）设置符合相关技术规范的围蔽设施；
（二）出口道路硬化处理，设置车辆冲洗设备并有效使用；
（三）设置洗车槽和沉淀池并有效使用；
（四）采取措施避免扬尘，拆除建筑物应当采取喷淋除尘措施并设置立体式遮挡尘土防护设施；
（五）建筑垃圾分类堆放，及时清运。
因施工场地限制，无法达到前款第三项条件的，经所在区县城市管理部门批准，可以采取其他相应措施。
分项义务 · 「排放建筑垃圾的施工工地应当符合下列条件：」
-/
def check_d115a318d2bd_10 := review .obligation 5
theorem rule_d115a318d2bd_10 (xs : List Item) :
    check_d115a318d2bd_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d115a318d2bd_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d115a318d2bd_10 (List.replicate 5 .yes) = .clear := by decide
example : check_d115a318d2bd_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_d115a318d2bd_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文
第十九条　建筑垃圾运输人在运输过程中应当遵守下列规定：
（一）承运经批准排放的建筑垃圾；
（二）实行分类运输；
（三）按照规定的时间、速度和路线行驶；
（四）运输至经批准的消纳、综合利用场地；
（五）保持车辆整洁，采取密闭或者其他措施防止泄漏、遗撒。
分项义务 · 「建筑垃圾运输人在运输过程中应当遵守下列规定：」
-/
def check_d115a318d2bd_19 := review .obligation 5
theorem rule_d115a318d2bd_19 (xs : List Item) :
    check_d115a318d2bd_19 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d115a318d2bd_19 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d115a318d2bd_19 (List.replicate 5 .yes) = .clear := by decide
example : check_d115a318d2bd_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_d115a318d2bd_19 (List.replicate 4 .no) = .wrongCount := by decide

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文
第二条　本市行政区域内建筑装饰装修活动，对建筑装饰装修活动的监督管理，适用本条例。
地域和事项 · 「本市行政区域内建筑装饰装修活动，对建筑装饰装修活动的监督管理，适用本条例。」
-/
def domain_f4013dba9c85_2 : Domain := ⟨"陕西省", "西安市", "建筑装饰装修活动，对建筑装饰装修活动的监督管理", false⟩
def check_f4013dba9c85_2 := route domain_f4013dba9c85_2
theorem rule_f4013dba9c85_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f4013dba9c85_2 p c fact other = .included ↔ territory domain_f4013dba9c85_2 p c ∧
    fact domain_f4013dba9c85_2.subject = .yes ∧ (domain_f4013dba9c85_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f4013dba9c85_2 p c fact other
example : check_f4013dba9c85_2 "陕西省" "西安市" (fun _ => .yes) .no = .included := by decide
example : check_f4013dba9c85_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f4013dba9c85_2 "陕西省" "西安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文
第十七条　建筑装饰装修施工应当遵守下列规定：
（一）不得擅自拆除、破坏建筑物的承重墙体、梁、板、墩、柱等结构或者超标准加大建筑物荷载；
（二）不得擅自拆改室内供热、燃气管道；
（三）需要改动防水层的，应当按照防水标准进行施工，并做闭水试验；
（四）禁止十二时至十四时、十八时至次日八时之间及高考日、中考日、法定节假日全天在居住区内进行产生噪声、振动的建筑装饰装修作业；
（五）按照安全操作规范施工，保证施工作业人员及相邻权利人的人身和财产安全；
（六）采取环境保护措施，控制和处理施工现场粉尘、废气、废水、固体废物以及噪声、振动等造成的污染和危害；
（七）依照相关法律、法规规定分类堆放、清运建筑垃圾；
（八）按照国家规定购买意外伤害、安全生产责任等保险。
分项义务 · 「建筑装饰装修施工应当遵守下列规定：」
-/
def check_f4013dba9c85_17 := review .obligation 8
theorem rule_f4013dba9c85_17 (xs : List Item) :
    check_f4013dba9c85_17 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_f4013dba9c85_17 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_f4013dba9c85_17 (List.replicate 8 .yes) = .clear := by decide
example : check_f4013dba9c85_17 (List.replicate 8 .unknown) = .pending := by decide
example : check_f4013dba9c85_17 (List.replicate 7 .no) = .wrongCount := by decide

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文
第四十九条　区县住房建设行政主管部门在建筑装饰装修管理中履行下列职责：
（一）实施建筑装饰装修工程施工许可，以及竣工验收和备案的监督管理；
（二）负责建筑装饰装修工程质量安全的监督管理；
（三）受理建筑装饰装修举报和投诉；
（四）查处建筑装饰装修活动中的违法行为；
（五）法律、法规规定的其他职责。
分项义务 · 「区县住房建设行政主管部门在建筑装饰装修管理中履行下列职责：」
-/
def check_f4013dba9c85_49 := review .obligation 5
theorem rule_f4013dba9c85_49 (xs : List Item) :
    check_f4013dba9c85_49 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_f4013dba9c85_49 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_f4013dba9c85_49 (List.replicate 5 .yes) = .clear := by decide
example : check_f4013dba9c85_49 (List.replicate 5 .unknown) = .pending := by decide
example : check_f4013dba9c85_49 (List.replicate 4 .no) = .wrongCount := by decide

/- 《西安市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d
原文
第三条　本条例适用于本市行政区域内的建设工程勘察、设计活动。
地域和事项 · 「本条例适用于本市行政区域内的建设工程勘察、设计活动。」
-/
def domain_09679902a487_3 : Domain := ⟨"陕西省", "西安市", "的建设工程勘察、设计活动", false⟩
def check_09679902a487_3 := route domain_09679902a487_3
theorem rule_09679902a487_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_09679902a487_3 p c fact other = .included ↔ territory domain_09679902a487_3 p c ∧
    fact domain_09679902a487_3.subject = .yes ∧ (domain_09679902a487_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_09679902a487_3 p c fact other
example : check_09679902a487_3 "陕西省" "西安市" (fun _ => .yes) .no = .included := by decide
example : check_09679902a487_3 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_09679902a487_3 "陕西省" "西安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西安市开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fda6f0e4c2395
原文
第九条　开发区管理委员会履行下列职责：
（一）依据西安市城市总体规划和经济社会发展计划，编制开发区建设规划和经济社会发展计划，经批准后组织实施；
（二）依据法律、法规、规章，制定开发区管理规定；
（三）领导、协调有关部门设在开发区的派出机构或者分支机构的工作；
（四）对开发区的企业事业组织进行协调和服务。
分项义务 · 「开发区管理委员会履行下列职责：」
-/
def check_55d766e71e23_9 := review .obligation 4
theorem rule_55d766e71e23_9 (xs : List Item) :
    check_55d766e71e23_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_55d766e71e23_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_55d766e71e23_9 (List.replicate 4 .yes) = .clear := by decide
example : check_55d766e71e23_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_55d766e71e23_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文
第九条　户外广告设置规划应当包括下列内容：
（一）禁止设置区、重点控制区、一般控制区，明确禁止、限制或者允许设置户外广告的区域、街道和建筑物；
（二）户外广告布局、总量、密度、种类的控制原则；
（三）户外广告设置的地点、位置、形式、规模、规格、色彩、材料、照明等具体要求；
（四）公益广告设置点位。
分项义务 · 「户外广告设置规划应当包括下列内容：」
-/
def check_99a294d7202d_9 := review .obligation 4
theorem rule_99a294d7202d_9 (xs : List Item) :
    check_99a294d7202d_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_99a294d7202d_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_99a294d7202d_9 (List.replicate 4 .yes) = .clear := by decide
example : check_99a294d7202d_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_99a294d7202d_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文
第二条　本条例适用于本市行政区域内扬尘污染防治活动。
地域和事项 · 「本条例适用于本市行政区域内扬尘污染防治活动。」
-/
def domain_725e4391ea74_2 : Domain := ⟨"陕西省", "西安市", "扬尘污染防治活动", false⟩
def check_725e4391ea74_2 := route domain_725e4391ea74_2
theorem rule_725e4391ea74_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_725e4391ea74_2 p c fact other = .included ↔ territory domain_725e4391ea74_2 p c ∧
    fact domain_725e4391ea74_2.subject = .yes ∧ (domain_725e4391ea74_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_725e4391ea74_2 p c fact other
example : check_725e4391ea74_2 "陕西省" "西安市" (fun _ => .yes) .no = .included := by decide
example : check_725e4391ea74_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_725e4391ea74_2 "陕西省" "西安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文
第三十五条　堆放易产生扬尘污染物料的堆场、露天仓库等场所，以及预拌混凝土和预拌砂浆生产企业，应当符合下列要求：
（一）地面硬化；
（二）采用围挡或者其他封闭仓储设施，配备喷淋或者其他抑尘设备；
（三）生产用原料需要频繁装卸作业的，在密闭车间进行，堆场露天装卸作业的，采取洒水等抑尘措施；
（四）采用密闭输送设备作业的，在装料、卸料处配备吸尘、喷淋等防尘设施，并保持防尘设施的正常使用；
（五）长期性的废弃物堆，在表面、四周种植植物或者砌筑围墙，加以覆盖；
（六）在出口处设置运输车辆冲洗保洁设施，并保持冲洗保洁设施的正常使用。
不符合前款规定要求的场所，应当在本条例实施之日起6个月内，按照前款的规定进行改造。
分项义务 · 「堆放易产生扬尘污染物料的堆场、露天仓库等场所，以及预拌混凝土和预拌砂浆生产企业，应当符合下列要求：」
-/
def check_725e4391ea74_35 := review .obligation 6
theorem rule_725e4391ea74_35 (xs : List Item) :
    check_725e4391ea74_35 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_725e4391ea74_35 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_725e4391ea74_35 (List.replicate 6 .yes) = .clear := by decide
example : check_725e4391ea74_35 (List.replicate 6 .unknown) = .pending := by decide
example : check_725e4391ea74_35 (List.replicate 5 .no) = .wrongCount := by decide

/- 《西安市改革创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796b75db7dc9
原文
第七条　市人民政府负责体制改革工作的部门，承担统筹、指导、协调和监督本市政府职责内的改革创新工作，履行下列职责：
（一）草拟全市性改革创新工作规划和计划，经市人民政府批准后组织实施；
（二）组织编制重大改革创新方案；
（三）指导、监督全市性改革创新工作计划和重大改革创新方案的实施；
（四）设立专项资金，扶持、支持重大改革创新项目；
（五）组织、指导改革创新评估工作；
（六）跟踪国内外经济社会体制改革和发展动态，对重大改革理论和政策进行研究，提出改革创新对策；
（七）推进农村综合改革，创新农村基层行政管理体制，加快农村科技创新和成果转化；
（八）建立城市建设管理新体制，深化投融资体制改革；
（九）法律、法规以及市人民政府规定的其他改革创新工作。
分项义务 · 「市人民政府负责体制改革工作的部门，承担统筹、指导、协调和监督本市政府职责内的改革创新工作，履行下列职责：」
-/
def check_9d14d03d1de7_7 := review .obligation 9
theorem rule_9d14d03d1de7_7 (xs : List Item) :
    check_9d14d03d1de7_7 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_9d14d03d1de7_7 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_9d14d03d1de7_7 (List.replicate 9 .yes) = .clear := by decide
example : check_9d14d03d1de7_7 (List.replicate 9 .unknown) = .pending := by decide
example : check_9d14d03d1de7_7 (List.replicate 8 .no) = .wrongCount := by decide

/- 《西安市改革创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796b75db7dc9
原文
第八条　市人民政府各部门负责本部门职责范围内的改革创新工作，履行下列职责：
（一）制定本部门改革创新工作计划、方案并组织实施；
（二）组织实施市人民政府确定的重大改革创新方案；
（三）指导区、县人民政府相关部门和街道办事处、镇的改革创新工作；
（四）市人民政府规定的其他改革创新工作。
分项义务 · 「市人民政府各部门负责本部门职责范围内的改革创新工作，履行下列职责：」
-/
def check_9d14d03d1de7_8 := review .obligation 4
theorem rule_9d14d03d1de7_8 (xs : List Item) :
    check_9d14d03d1de7_8 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_9d14d03d1de7_8 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_9d14d03d1de7_8 (List.replicate 4 .yes) = .clear := by decide
example : check_9d14d03d1de7_8 (List.replicate 4 .unknown) = .pending := by decide
example : check_9d14d03d1de7_8 (List.replicate 3 .no) = .wrongCount := by decide

/- 《西安市改革创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796b75db7dc9
原文
第九条　开发区管理委员会在改革创新工作中履行下列职责：
（一）制定本区域内的改革创新工作计划、方案并组织实施；
（二）设立专项资金，支持改革创新工作；
（三）组织、指导本区域内的科技创新的效果评估；
（四）制定出台资金、技术等方面的优惠政策，支持企业自主创新；
（五）创新社会化、网络化的科技中介服务体系；
（六）市人民政府规定的其他改革创新工作。
分项义务 · 「开发区管理委员会在改革创新工作中履行下列职责：」
-/
def check_9d14d03d1de7_9 := review .obligation 6
theorem rule_9d14d03d1de7_9 (xs : List Item) :
    check_9d14d03d1de7_9 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_9d14d03d1de7_9 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_9d14d03d1de7_9 (List.replicate 6 .yes) = .clear := by decide
example : check_9d14d03d1de7_9 (List.replicate 6 .unknown) = .pending := by decide
example : check_9d14d03d1de7_9 (List.replicate 5 .no) = .wrongCount := by decide

/- 《西安市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79a12cc1041b
原文
第三条　本市行政区域内散装水泥的生产、经营、运输、使用及监督管理，适用本条例。
地域和事项 · 「本市行政区域内散装水泥的生产、经营、运输、使用及监督管理，适用本条例。」
-/
def domain_dda4074896c1_3 : Domain := ⟨"陕西省", "西安市", "散装水泥的生产、经营、运输、使用及监督管理", false⟩
def check_dda4074896c1_3 := route domain_dda4074896c1_3
theorem rule_dda4074896c1_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dda4074896c1_3 p c fact other = .included ↔ territory domain_dda4074896c1_3 p c ∧
    fact domain_dda4074896c1_3.subject = .yes ∧ (domain_dda4074896c1_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_dda4074896c1_3 p c fact other
example : check_dda4074896c1_3 "陕西省" "西安市" (fun _ => .yes) .no = .included := by decide
example : check_dda4074896c1_3 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dda4074896c1_3 "陕西省" "西安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作。」
-/
def domain_b941546247ee_2 : Domain := ⟨"陕西省", "西安市", "的文明行为促进工作", false⟩
def check_b941546247ee_2 := route domain_b941546247ee_2
theorem rule_b941546247ee_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b941546247ee_2 p c fact other = .included ↔ territory domain_b941546247ee_2 p c ∧
    fact domain_b941546247ee_2.subject = .yes ∧ (domain_b941546247ee_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b941546247ee_2 p c fact other
example : check_b941546247ee_2 "陕西省" "西安市" (fun _ => .yes) .no = .included := by decide
example : check_b941546247ee_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b941546247ee_2 "陕西省" "西安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文
第五十条　有下列行为之一的，由有关行政管理部门依照法律、法规的规定予以处罚：
（一）在禁止吸烟的场所吸烟；
（二）随地吐痰、便溺，或者乱扔瓜果皮、包装物、纸屑、烟头、口香糖等废弃物；
（三）乱倒垃圾、污水、粪便，乱弃动物尸体，或者在露天场所和垃圾收集容器内焚烧树叶、垃圾或者其他废弃物；
（四）乱涂、乱画、乱刻，或者随意张贴（喷涂）广告、散发传单；
（五）违反规定销售、燃放烟花爆竹；
（六）驾驶机动车随意变道、穿插、加塞，违规使用灯光和喇叭，行经人行横道时未减速行驶，遇到行人正在通过人行横道时未停车让行；
（七）机动车、非机动车驾驶人违反规定停车；
（八）驾驶和乘坐机动车时，向车外抛撒物品；
（九）出租车驾驶人甩客、欺客、拒载；
（十）驾驶非机动车违反交通信号灯指示通行，违反规定进入机动车道、人行道行驶，违反规定载人、载物；
（十一）行人违反交通信号灯指示通行，乱穿马路，跨越、倚坐道路隔离设施，或者在车行道上拦车、停留、乞讨或者从事散发广告、兜售物品等妨碍交通安全的活动；
（十二）在室内进行装修装饰作业，使用电器、乐器或者进行其他娱乐、体育锻炼等活动，干扰周边居民正常生活；
（十三）携犬出户时，未用牵引带牵领，未及时清理犬只粪便，或者携犬乘坐电梯、上下楼梯时未主动避让他人；
（十四）在文物古迹上刻划、涂画、张贴。
列举情形之一 · 「有下列行为之一的，由有关行政管理部门依照法律、法规的规定予以处罚：」
-/
def check_b941546247ee_50 := review .alternative 14
theorem rule_b941546247ee_50 (xs : List Item) :
    check_b941546247ee_50 xs = .matched ↔ xs.length = 14 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 14 xs
example : check_b941546247ee_50 (.yes :: List.replicate 13 .unknown) = .matched := by decide
example : check_b941546247ee_50 (List.replicate 14 .no) = .clear := by decide
example : check_b941546247ee_50 (List.replicate 14 .unknown) = .pending := by decide
example : check_b941546247ee_50 (List.replicate 13 .yes) = .wrongCount := by decide

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文
第二条　本市行政区域内的旅游活动，以及旅游的规划建设、资源保护、产业促进、经营服务及相关监督管理等活动，适用本条例。
地域和事项 · 「本市行政区域内的旅游活动，以及旅游的规划建设、资源保护、产业促进、经营服务及相关监督管理等活动，适用本条例。」
-/
def domain_14146639e4df_2 : Domain := ⟨"陕西省", "西安市", "的旅游活动，以及旅游的规划建设、资源保护、产业促进、经营服务及相关监督管理等活动", false⟩
def check_14146639e4df_2 := route domain_14146639e4df_2
theorem rule_14146639e4df_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_14146639e4df_2 p c fact other = .included ↔ territory domain_14146639e4df_2 p c ∧
    fact domain_14146639e4df_2.subject = .yes ∧ (domain_14146639e4df_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_14146639e4df_2 p c fact other
example : check_14146639e4df_2 "陕西省" "西安市" (fun _ => .yes) .no = .included := by decide
example : check_14146639e4df_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_14146639e4df_2 "陕西省" "西安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文
第二十七条　设置道路路内停车泊位应当遵守下列规定：
（一）保障行人、车辆通行及安全；
（二）符合区域道路车辆停放总量控制要求；
（三）符合防汛工作相关要求；
（四）与区域停放车辆供求状况、车辆通行条件和道路承载能力相适应；
（五）符合法律、法规规定的其他要求。
分项义务 · 「设置道路路内停车泊位应当遵守下列规定：」
-/
def check_e298ba20766e_27 := review .obligation 5
theorem rule_e298ba20766e_27 (xs : List Item) :
    check_e298ba20766e_27 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_e298ba20766e_27 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_e298ba20766e_27 (List.replicate 5 .yes) = .clear := by decide
example : check_e298ba20766e_27 (List.replicate 5 .unknown) = .pending := by decide
example : check_e298ba20766e_27 (List.replicate 4 .no) = .wrongCount := by decide

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文
第四十六条　公共停车场经营单位或者专用停车场管理单位应当遵守下列规定：
（一）在显著位置设置统一的停车场标志牌，标明停车场名称、车位数量、开放时间、监督电话，属于经营性质的，应按照相关要求明示收费标准；
（二）制定车辆停放、安全保卫、消防、防汛等管理制度；
（三）配置智能化停车管理系统和完备的照明、消防、监控等设施，并确保正常使用；
（四）维护车辆停放和行驶秩序，规范设置停车标志、标线，并保持标志、标线清晰、完整；
（五）禁止载有易燃、易爆、有毒、有害等危险品的车辆入场停放；
（六）保持停车场环境卫生整洁；
（七）法律、法规规定的其他要求。
分项义务 · 「公共停车场经营单位或者专用停车场管理单位应当遵守下列规定：」
-/
def check_e298ba20766e_46 := review .obligation 7
theorem rule_e298ba20766e_46 (xs : List Item) :
    check_e298ba20766e_46 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_e298ba20766e_46 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_e298ba20766e_46 (List.replicate 7 .yes) = .clear := by decide
example : check_e298ba20766e_46 (List.replicate 7 .unknown) = .pending := by decide
example : check_e298ba20766e_46 (List.replicate 6 .no) = .wrongCount := by decide

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文
第五十一条　停车人应当遵守下列规定：
（一）服从管理人员指挥，停车入位；
（二）按规定缴纳停车费用；
（三）不得损坏停车设施、设备；
（四）不得违法停放载有易燃、易爆、有毒、有害等危险品的机动车；
（五）不得占用、堵塞、封闭消防通道；
（六）不得在盲道、公交站点及设置有禁止停车标志、标线的路段停放；
（七）肢体残疾人驾驶或者乘坐的机动车以外的车辆不得占用无障碍专用停车泊位；
（八）法律、法规规定的其他要求。
分项义务 · 「停车人应当遵守下列规定：」
-/
def check_e298ba20766e_51 := review .obligation 8
theorem rule_e298ba20766e_51 (xs : List Item) :
    check_e298ba20766e_51 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_e298ba20766e_51 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_e298ba20766e_51 (List.replicate 8 .yes) = .clear := by decide
example : check_e298ba20766e_51 (List.replicate 8 .unknown) = .pending := by decide
example : check_e298ba20766e_51 (List.replicate 7 .no) = .wrongCount := by decide

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文
第三十一条　从事机动车排气污染治理的维修企业，应当遵守下列规定：
（一）按照机动车排气污染治理的要求和技术规范从事维修业务；
（二）配备维修技术人员和符合标准的检测、维修设备；
（三）建立完整的维修档案，详细记录机动车号牌、维修项目及维修情况，及时向市交通运输主管部门传输相关信息；
（四）对维修竣工的车辆出具出厂合格证，并承担质量保证责任。
分项义务 · 「从事机动车排气污染治理的维修企业，应当遵守下列规定：」
-/
def check_ae33cec9d551_31 := review .obligation 4
theorem rule_ae33cec9d551_31 (xs : List Item) :
    check_ae33cec9d551_31 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_ae33cec9d551_31 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_ae33cec9d551_31 (List.replicate 4 .yes) = .clear := by decide
example : check_ae33cec9d551_31 (List.replicate 4 .unknown) = .pending := by decide
example : check_ae33cec9d551_31 (List.replicate 3 .no) = .wrongCount := by decide

/- 《西安市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d662aa72c93
原文
第二十条　向市、区县综合档案馆移交相关资料和物品，应当遵守下列规定：
（一）授予或者赠送市、区县人民政府的奖牌、奖杯、奖状、锦旗、荣誉证、礼品等有纪念意义和凭证性实物五年内移交；
（二）国家领导人来本市、区县视察活动，外国政要和国际知名人士来本市、本区县参观访问以及友好城市与本市相互来往活动，在本市、区县召开的国际性、全国性和地区性重要会议、重大活动中形成的题词和音像档案，以及反映本市、本区县经济社会各项事业发展情况和具有历史性保存价值的照片等资料五年内移交；
（三）市、区县公开出版或者内部编印的各类期刊、报纸、各种政策法规汇编、文集、史志、年鉴等资料出版后一年内移交。
分项义务 · 「向市、区县综合档案馆移交相关资料和物品，应当遵守下列规定：」
-/
def check_99e3e5a0c876_20 := review .obligation 3
theorem rule_99e3e5a0c876_20 (xs : List Item) :
    check_99e3e5a0c876_20 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_99e3e5a0c876_20 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_99e3e5a0c876_20 (List.replicate 3 .yes) = .clear := by decide
example : check_99e3e5a0c876_20 (List.replicate 3 .unknown) = .pending := by decide
example : check_99e3e5a0c876_20 (List.replicate 2 .no) = .wrongCount := by decide

/- 《西安市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d662aa72c93
原文
第三十条　企业事业单位产权变动时的档案处置，应当遵守下列规定：
（一）向市、区县综合档案馆移交；
（二）向有关部门移交；
（三）由相关单位代为保管；
（四）依法转让。
对属于国家所有的档案归属和流向有异议的，由档案主管部门认定。
分项义务 · 「企业事业单位产权变动时的档案处置，应当遵守下列规定：」
-/
def check_99e3e5a0c876_30 := review .obligation 4
theorem rule_99e3e5a0c876_30 (xs : List Item) :
    check_99e3e5a0c876_30 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_99e3e5a0c876_30 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_99e3e5a0c876_30 (List.replicate 4 .yes) = .clear := by decide
example : check_99e3e5a0c876_30 (List.replicate 4 .unknown) = .pending := by decide
example : check_99e3e5a0c876_30 (List.replicate 3 .no) = .wrongCount := by decide

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文
第二条　本市行政区域内从事民用建筑节能规划、设计、建设、改造、监理、使用和监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内从事民用建筑节能规划、设计、建设、改造、监理、使用和监督管理活动，适用本条例。」
-/
def domain_954c46650cc6_2 : Domain := ⟨"陕西省", "西安市", "从事民用建筑节能规划、设计、建设、改造、监理、使用和监督管理活动", false⟩
def check_954c46650cc6_2 := route domain_954c46650cc6_2
theorem rule_954c46650cc6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_954c46650cc6_2 p c fact other = .included ↔ territory domain_954c46650cc6_2 p c ∧
    fact domain_954c46650cc6_2.subject = .yes ∧ (domain_954c46650cc6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_954c46650cc6_2 p c fact other
example : check_954c46650cc6_2 "陕西省" "西安市" (fun _ => .yes) .no = .included := by decide
example : check_954c46650cc6_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_954c46650cc6_2 "陕西省" "西安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西安市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f793025803d8c
原文
第三条　在本市行政区域内从事气象灾害防御活动，适用本条例。
地域和事项 · 「在本市行政区域内从事气象灾害防御活动，适用本条例。」
-/
def domain_d54a50f9525d_3 : Domain := ⟨"陕西省", "西安市", "从事气象灾害防御活动", false⟩
def check_d54a50f9525d_3 := route domain_d54a50f9525d_3
theorem rule_d54a50f9525d_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d54a50f9525d_3 p c fact other = .included ↔ territory domain_d54a50f9525d_3 p c ∧
    fact domain_d54a50f9525d_3.subject = .yes ∧ (domain_d54a50f9525d_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_d54a50f9525d_3 p c fact other
example : check_d54a50f9525d_3 "陕西省" "西安市" (fun _ => .yes) .no = .included := by decide
example : check_d54a50f9525d_3 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d54a50f9525d_3 "陕西省" "西安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文
第二条　本条例适用于本市行政区域内的河流、湖泊、水库、渠道等地表水体和地下水体的水环境保护。
地域和事项 · 「本条例适用于本市行政区域内的河流、湖泊、水库、渠道等地表水体和地下水体的水环境保护。」
-/
def domain_13c7196527c7_2 : Domain := ⟨"陕西省", "西安市", "的河流、湖泊、水库、渠道等地表水体和地下水体的水环境保护", false⟩
def check_13c7196527c7_2 := route domain_13c7196527c7_2
theorem rule_13c7196527c7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_13c7196527c7_2 p c fact other = .included ↔ territory domain_13c7196527c7_2 p c ∧
    fact domain_13c7196527c7_2.subject = .yes ∧ (domain_13c7196527c7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_13c7196527c7_2 p c fact other
example : check_13c7196527c7_2 "陕西省" "西安市" (fun _ => .yes) .no = .included := by decide
example : check_13c7196527c7_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_13c7196527c7_2 "陕西省" "西安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西安市流动人口计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6fa847231a
原文
第九条　各级卫生计生行政管理部门应当履行下列职责：
（一）宣传、贯彻执行国家和省、市有关流动人口计划生育管理的法律、法规和规章；
（二）制定流动人口计划生育管理与服务的具体措施和目标责任考核办法，并负责组织实施；
（三）指导、监督、检查和评估有关部门落实流动人口计划生育管理职责情况，严格执行计划生育奖惩制度；
（四）指导、监督、检查镇人民政府、街道办事处计划生育工作机构开展流动人口计划生育日常管理与服务工作；
（五）考核下一级卫生计生行政管理部门的流动人口计划生育管理与服务工作；
（六）查处流动人口违反计划生育法律、法规和规章的行为。
分项义务 · 「各级卫生计生行政管理部门应当履行下列职责：」
-/
def check_4c967de3368c_9 := review .obligation 6
theorem rule_4c967de3368c_9 (xs : List Item) :
    check_4c967de3368c_9 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_4c967de3368c_9 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_4c967de3368c_9 (List.replicate 6 .yes) = .clear := by decide
example : check_4c967de3368c_9 (List.replicate 6 .unknown) = .pending := by decide
example : check_4c967de3368c_9 (List.replicate 5 .no) = .wrongCount := by decide

/- 《西安市流动人口计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6fa847231a
原文
第十条　流动人口现居住地镇人民政府、街道办事处应当履行下列职责：
（一）对流动人口进行人口和计划生育宣传教育；
（二）查验婚育证明，建立育龄流动人口计划生育档案；
（三）及时掌握流动人口生育变动信息，与育龄流动人口户籍所在地镇人民政府、街道办事处建立经常性信息交流和协调制度，做好流动人口计划生育管理服务的信息沟通和反馈工作；
（四）将流动人口计划生育工作纳入村民委员会或者社区居民委员会计划生育宣传教育、日常管理服务和统计评估考核；
（五）落实流动人口计划生育综合治理各项制度，将流动人口计划生育工作纳入社会治安管理、房屋出租管理、物业管理、市场管理和劳动用工管理等相关工作中；
（六）组织计划生育技术服务机构或者指定的医疗、保健机构为流动人口已婚育龄妇女提供避孕节育、生殖保健服务，出具《流动人口避孕节育情况报告单》，并建立档案；
（七）与企业和事业单位签订流动人口计划生育管理责任书，指导、督促辖区有关单位做好流动人口计划生育管理和服务工作；
（八）依法应当履行的其他职责。
分项义务 · 「流动人口现居住地镇人民政府、街道办事处应当履行下列职责：」
-/
def check_4c967de3368c_10 := review .obligation 8
theorem rule_4c967de3368c_10 (xs : List Item) :
    check_4c967de3368c_10 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_4c967de3368c_10 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_4c967de3368c_10 (List.replicate 8 .yes) = .clear := by decide
example : check_4c967de3368c_10 (List.replicate 8 .unknown) = .pending := by decide
example : check_4c967de3368c_10 (List.replicate 7 .no) = .wrongCount := by decide

/- 《西安市流动人口计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6fa847231a
原文
第十一条　户籍在本市的流动人口，其户籍所在地镇人民政府、街道办事处应当履行下列职责：
（一）对流动人口进行人口和计划生育宣传教育；
（二）指导已婚流动人口在离开户籍所在地前落实避孕节育措施；
（三）与流动人口已婚育龄妇女签订计划生育管理与服务合同；
（四）为流动人口办理婚育证明、生育证明材料，建立流动人口计划生育档案；
（五）与流动人口现居住地镇人民政府、街道办事处建立经常性信息交流和协调制度，做好流动人口计划生育管理服务的信息沟通和反馈工作；
（六）帮助实行计划生育的流动人口家庭，解决生产、生活、生育方面的实际困难，落实有关法律、法规规定的奖励和优惠政策；
（七）依法应当履行的其他职责。
分项义务 · 「户籍在本市的流动人口，其户籍所在地镇人民政府、街道办事处应当履行下列职责：」
-/
def check_4c967de3368c_11 := review .obligation 7
theorem rule_4c967de3368c_11 (xs : List Item) :
    check_4c967de3368c_11 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_4c967de3368c_11 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_4c967de3368c_11 (List.replicate 7 .yes) = .clear := by decide
example : check_4c967de3368c_11 (List.replicate 7 .unknown) = .pending := by decide
example : check_4c967de3368c_11 (List.replicate 6 .no) = .wrongCount := by decide

/- 《西安市流动人口计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6fa847231a
原文
第十四条　本条例第十三条规定的单位应当履行下列职责：
（一）与所在镇人民政府、街道办事处签订计划生育管理责任书，确定专人负责流动人口计划生育工作；
（二）配合查验婚育证明，建立流动人口计划生育档案；
（三）督促已婚流动人口接受镇人民政府、街道办事处开展的避孕节育技术服务和生殖保健服务；
（四）发现流动人口育龄妇女计划外怀孕或者生育的，应当及时向镇人民政府、街道办事处报告。
分项义务 · 「本条例第十三条规定的单位应当履行下列职责：」
-/
def check_4c967de3368c_14 := review .obligation 4
theorem rule_4c967de3368c_14 (xs : List Item) :
    check_4c967de3368c_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_4c967de3368c_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_4c967de3368c_14 (List.replicate 4 .yes) = .clear := by decide
example : check_4c967de3368c_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_4c967de3368c_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文
第二条　本市行政区域内湿地的规划、保护、利用及管理活动，适用本条例。
地域和事项 · 「本市行政区域内湿地的规划、保护、利用及管理活动，适用本条例。」
-/
def domain_216763adea20_2 : Domain := ⟨"陕西省", "西安市", "湿地的规划、保护、利用及管理活动", false⟩
def check_216763adea20_2 := route domain_216763adea20_2
theorem rule_216763adea20_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_216763adea20_2 p c fact other = .included ↔ territory domain_216763adea20_2 p c ∧
    fact domain_216763adea20_2.subject = .yes ∧ (domain_216763adea20_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_216763adea20_2 p c fact other
example : check_216763adea20_2 "陕西省" "西安市" (fun _ => .yes) .no = .included := by decide
example : check_216763adea20_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_216763adea20_2 "陕西省" "西安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文
第十五条　湿地保护规划应当包括下列内容：
（一）湿地分布情况、类型、特点、生态功能和水资源、野生生物资源状况；
（二）湿地保护和利用的总体要求、目标任务、保障措施；
（三）湿地保护范围、湿地生态保护红线及禁止开发建设区域和限制开发建设区域；
（四）湿地生态、社会及经济效益分析和评价。
分项义务 · 「湿地保护规划应当包括下列内容：」
-/
def check_216763adea20_15 := review .obligation 4
theorem rule_216763adea20_15 (xs : List Item) :
    check_216763adea20_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_216763adea20_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_216763adea20_15 (List.replicate 4 .yes) = .clear := by decide
example : check_216763adea20_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_216763adea20_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文
第四十八条　市湿地保护行政主管部门应当履行下列职责：
（一）制定湿地保护管理的相关政策、措施；
（二）组织编制本市湿地保护规划；
（三）核准占用湿地的保护与恢复建设方案和临时占用方案；
（四）建立湿地管理信息系统，会同有关部门定期对全市湿地资源、湿地利用状况和湿地生态系统进行调查、评价；
（五）监督、指导区县及开发区的湿地保护管理工作；
（六）组织、开展湿地保护的宣传教育和培训工作；
（七）法律法规规定的其他职责。
分项义务 · 「市湿地保护行政主管部门应当履行下列职责：」
-/
def check_216763adea20_48 := review .obligation 7
theorem rule_216763adea20_48 (xs : List Item) :
    check_216763adea20_48 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_216763adea20_48 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_216763adea20_48 (List.replicate 7 .yes) = .clear := by decide
example : check_216763adea20_48 (List.replicate 7 .unknown) = .pending := by decide
example : check_216763adea20_48 (List.replicate 6 .no) = .wrongCount := by decide

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文
第四十九条　湿地保护管理机构应当履行下列职责：
（一）制定并实施湿地保护的管理制度；
（二）调查湿地资源并建立档案，组织开展湿地动态监测；
（三）组织、开展湿地保护修复和科普教育宣传；
（四）协助有关部门开展湿地科学研究工作；
（五）制定湿地生态保护突发事件应急预案，做好湿地保护的安全生产工作；
（六）制止、报告或者配合有关部门查处破坏湿地的违法行为；
（七）开展其他湿地保护活动。
分项义务 · 「湿地保护管理机构应当履行下列职责：」
-/
def check_216763adea20_49 := review .obligation 7
theorem rule_216763adea20_49 (xs : List Item) :
    check_216763adea20_49 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_216763adea20_49 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_216763adea20_49 (List.replicate 7 .yes) = .clear := by decide
example : check_216763adea20_49 (List.replicate 7 .unknown) = .pending := by decide
example : check_216763adea20_49 (List.replicate 6 .no) = .wrongCount := by decide

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文
第二十一条　从事燃气经营的企业，不得有下列行为：
（一）向不具备安全条件的用户供气；
（二）向未取得燃气经营许可证的站点提供用于经营的燃气；
（三）在不具备安全条件的场所储存燃气；
（四）超过价格主管部门批准或者备案的服务项目和收费标准，收取额外费用；
（五）限定用户购买指定的燃气器具和相关产品，或者限定用户委托指定的安装单位安装燃气器具；
（六）向无压力容器使用证或者与使用证登记信息不一致的汽车储气瓶加气；
（七）擅自为非自有气瓶充装燃气；
（八）销售未经许可的充装单位充装的瓶装燃气；
（九）销售充装单位擅自为非自有气瓶充装的瓶装燃气；
（十）气瓶充装的燃气超过国家规定的允许误差；
（十一）用汽车罐车（槽车）直接向气瓶充装燃气或者用气瓶相互倒灌燃气；
（十二）给报废、改装的气瓶充装燃气；
（十三）给超期限未检验或者检验不合格的气瓶充装燃气；
（十四）给残液量超标准的气瓶充装燃气；
（十五）给其他不符合国家标准的气瓶充装燃气。
分项禁止 · 「从事燃气经营的企业，不得有下列行为：」
-/
def check_4e370f67cd8c_21 := review .prohibition 15
theorem rule_4e370f67cd8c_21 (xs : List Item) :
    check_4e370f67cd8c_21 xs = .prohibited ↔ xs.length = 15 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 15 xs
example : check_4e370f67cd8c_21 (.yes :: List.replicate 14 .unknown) = .prohibited := by decide
example : check_4e370f67cd8c_21 (List.replicate 15 .no) = .clear := by decide
example : check_4e370f67cd8c_21 (List.replicate 15 .unknown) = .pending := by decide
example : check_4e370f67cd8c_21 (List.replicate 14 .yes) = .wrongCount := by decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文
第二条　本市行政区域内的物业管理及其监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内的物业管理及其监督管理活动，适用本条例。」
-/
def domain_299bd6a0a564_2 : Domain := ⟨"陕西省", "西安市", "的物业管理及其监督管理活动", false⟩
def check_299bd6a0a564_2 := route domain_299bd6a0a564_2
theorem rule_299bd6a0a564_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_299bd6a0a564_2 p c fact other = .included ↔ territory domain_299bd6a0a564_2 p c ∧
    fact domain_299bd6a0a564_2.subject = .yes ∧ (domain_299bd6a0a564_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_299bd6a0a564_2 p c fact other
example : check_299bd6a0a564_2 "陕西省" "西安市" (fun _ => .yes) .no = .included := by decide
example : check_299bd6a0a564_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_299bd6a0a564_2 "陕西省" "西安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文
第十三条　业主大会筹备组履行下列职责：
（一）确定召开首次业主大会会议的时间、地点、形式和内容；
（二）拟定管理规约草案和业主大会议事规则草案；
（三）确认业主身份，确定业主在首次业主大会会议上的投票权数；
（四）拟定业主委员会选举办法；
（五）提出业主委员会组成人员候选人名单；
（六）承担召开首次业主大会会议的其他准备工作。
业主大会筹备组应当在首次业主大会会议召开的十五日前，将前款第一项至第五项规定的事项在物业管理区域内显著位置公示。
分项义务 · 「业主大会筹备组履行下列职责：」
-/
def check_299bd6a0a564_13 := review .obligation 6
theorem rule_299bd6a0a564_13 (xs : List Item) :
    check_299bd6a0a564_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_299bd6a0a564_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_299bd6a0a564_13 (List.replicate 6 .yes) = .clear := by decide
example : check_299bd6a0a564_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_299bd6a0a564_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文
第二十七条　业主委员会履行下列职责：
（一）执行业主大会的决定；
（二）召集业主大会会议，报告物业管理的实施情况；
（三）代表业主与业主大会选聘的物业服务企业签订物业服务合同；
（四）及时了解业主、物业使用人的意见和建议，监督和协助物业服务企业履行物业服务合同；
（五）监督管理业主共有收益；
（六）监督管理规约、物业管理制度的实施；
（七）审核需要业主分摊的费用；
（八）督促业主交纳物业服务费及其他相关费用；
（九）组织续筹和监督使用住宅专项维修资金；
（十）调解物业使用纠纷；
（十一）受业主委托代表业主提起或者参与涉及业主共同利益的仲裁和诉讼；
（十二）业主大会赋予的其他职责。
分项义务 · 「业主委员会履行下列职责：」
-/
def check_299bd6a0a564_27 := review .obligation 12
theorem rule_299bd6a0a564_27 (xs : List Item) :
    check_299bd6a0a564_27 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_299bd6a0a564_27 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_299bd6a0a564_27 (List.replicate 12 .yes) = .clear := by decide
example : check_299bd6a0a564_27 (List.replicate 12 .unknown) = .pending := by decide
example : check_299bd6a0a564_27 (List.replicate 11 .no) = .wrongCount := by decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文
第六十二条　物业服务合同应当包括下列内容：
（一）物业的基本情况；
（二）委托方和受托方的权利义务；
（三）物业管理服务事项和服务标准要求；
（四）物业服务费的标准和收取办法；
（五）物业的维修和养护要求；
（六）公共秩序维护、安全防范等事项的协助管理服务；
（七）合同的期限、变更和解除；
（八）合同终止时物业资料、财物的移交方式；
（九）违约责任及解决纠纷的途径；
（十）住宅专项维修资金的管理使用；
（十一）物业管理服务用房；
（十二）双方当事人约定的其他事项。
分项义务 · 「物业服务合同应当包括下列内容：」
-/
def check_299bd6a0a564_62 := review .obligation 12
theorem rule_299bd6a0a564_62 (xs : List Item) :
    check_299bd6a0a564_62 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_299bd6a0a564_62 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_299bd6a0a564_62 (List.replicate 12 .yes) = .clear := by decide
example : check_299bd6a0a564_62 (List.replicate 12 .unknown) = .pending := by decide
example : check_299bd6a0a564_62 (List.replicate 11 .no) = .wrongCount := by decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文
第七十九条　物业管理区域内禁止下列行为：
（一）将没有防水要求的房间或者阳台改为卫生间、厨房；
（二）在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目；
（三）占用或者损坏共用部位、共用设施设备，擅自移动共用设施设备；
（四）违法搭建建筑物、构筑物，开挖、扩建地下室；
（五）违反规定饲养动物；
（六）存放不符合安全标准的易燃、易爆和剧毒等危险性物品；
（七）损坏或者擅自停用公共消防设施和器材，占用、堵塞、封闭消防通道、消防登高面等消防场地，妨碍公共疏散通道、安全出口畅通；
（八）擅自在建筑物、构筑物上悬挂、张贴、涂写、刻画；
（九）超过规定标准排放噪声；
（十）法律法规和临时管理规约、管理规约禁止的其他行为。
有前款所列行为之一的，物业服务企业应当及时劝阻、制止，并向相关部门和业主委员会报告。物业服务企业、业主委员会、业主有权依照法律法规以及临时管理规约、管理规约，要求行为人停止侵害、消除危险、排除妨害、恢复原状、赔偿损失；业主、物业使用人有权向相关行政管理部门投诉和举报，对侵害自己合法权益的行为，可以依法申请仲裁或者提起诉讼；业主委员会可以按照管理规约或者业主大会的决定，对侵害业主共同利益的行为依法申请仲裁或者提起诉讼。
分项禁止 · 「物业管理区域内禁止下列行为：」
-/
def check_299bd6a0a564_79 := review .prohibition 10
theorem rule_299bd6a0a564_79 (xs : List Item) :
    check_299bd6a0a564_79 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_299bd6a0a564_79 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_299bd6a0a564_79 (List.replicate 10 .no) = .clear := by decide
example : check_299bd6a0a564_79 (List.replicate 10 .unknown) = .pending := by decide
example : check_299bd6a0a564_79 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文
第九十五条　市物业管理行政主管部门应当履行下列职责：
（一）制定物业管理相关政策措施；
（二）建立物业管理行政监督管理综合平台和物业管理信用信息平台；
（三）统筹住宅专项维修资金监督管理工作；
（四）监督指导各区县、开发区物业管理行政监管工作；
（五）组织物业管理相关培训；
（六）法律法规规定的其他职责。
分项义务 · 「市物业管理行政主管部门应当履行下列职责：」
-/
def check_299bd6a0a564_95 := review .obligation 6
theorem rule_299bd6a0a564_95 (xs : List Item) :
    check_299bd6a0a564_95 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_299bd6a0a564_95 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_299bd6a0a564_95 (List.replicate 6 .yes) = .clear := by decide
example : check_299bd6a0a564_95 (List.replicate 6 .unknown) = .pending := by decide
example : check_299bd6a0a564_95 (List.replicate 5 .no) = .wrongCount := by decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文
第九十六条　区县物业管理行政主管部门应当履行下列职责：
（一）指导街道办事处、镇人民政府履行物业管理监管职责；
（二）指导和监督前期物业管理招投标活动；
（三）前期物业服务合同、临时管理规约、物业服务合同、承接查验、业主委员会备案；
（四）按照职权划分监督管理住宅专项维修资金；
（五）划分物业管理区域；
（六）征集、核查和监管物业服务企业、项目负责人的信用信息，并接受查询；
（七）建立相关物业管理档案；
（八）定期培训街道办事处、镇人民政府、居民委员会物业管理相关工作人员和业主委员会组成人员；
（九）法律法规规定的其他职责。
分项义务 · 「区县物业管理行政主管部门应当履行下列职责：」
-/
def check_299bd6a0a564_96 := review .obligation 9
theorem rule_299bd6a0a564_96 (xs : List Item) :
    check_299bd6a0a564_96 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_299bd6a0a564_96 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_299bd6a0a564_96 (List.replicate 9 .yes) = .clear := by decide
example : check_299bd6a0a564_96 (List.replicate 9 .unknown) = .pending := by decide
example : check_299bd6a0a564_96 (List.replicate 8 .no) = .wrongCount := by decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文
第九十七条　街道办事处、镇人民政府应当设置专门机构，配备专职人员，并履行下列职责：
（一）组织、指导成立业主大会、选举业主委员会，指导和监督业主大会、业主委员会履行职责；
（二）组织成立物业管理委员会；
（三）业主委员会、物业交接备案；
（四）调解物业管理纠纷；
（五）采集物业服务企业、项目负责人信用信息，调查业主满意度；
（六）指导和监督辖区内物业管理项目的移交；
（七）按照本条例第三十二条第一款、第二款规定代管相关档案资料、印章及财物；
（八）法律法规规定的其他职责。
分项义务 · 「街道办事处、镇人民政府应当设置专门机构，配备专职人员，并履行下列职责：」
-/
def check_299bd6a0a564_97 := review .obligation 8
theorem rule_299bd6a0a564_97 (xs : List Item) :
    check_299bd6a0a564_97 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_299bd6a0a564_97 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_299bd6a0a564_97 (List.replicate 8 .yes) = .clear := by decide
example : check_299bd6a0a564_97 (List.replicate 8 .unknown) = .pending := by decide
example : check_299bd6a0a564_97 (List.replicate 7 .no) = .wrongCount := by decide

/- 《西安市特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e4347f0c87f4e
原文
第二十条　旅馆业经营者应当遵守下列规定：
（一）如实登记住宿人员姓名、住址、身份证件等信息，并实时向公安机关特种行业治安管理信息系统传输；
（二）执行住宿人员财物保管制度；
（三）不得从事卖淫、嫖娼、赌博、吸毒、传播淫秽物品及其他违法犯罪活动或者为其提供条件。
分项义务 · 「旅馆业经营者应当遵守下列规定：」
-/
def check_89ac5b2ca3da_20 := review .obligation 3
theorem rule_89ac5b2ca3da_20 (xs : List Item) :
    check_89ac5b2ca3da_20 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_89ac5b2ca3da_20 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_89ac5b2ca3da_20 (List.replicate 3 .yes) = .clear := by decide
example : check_89ac5b2ca3da_20 (List.replicate 3 .unknown) = .pending := by decide
example : check_89ac5b2ca3da_20 (List.replicate 2 .no) = .wrongCount := by decide

/- 《西安市特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e4347f0c87f4e
原文
第二十五条　开锁业经营者应当遵守下列规定：
（一）承接开锁业务，确认委托人拥有闭锁物的所有权或者使用权，不能确认的不得承接；
（二）现场开锁时，如实填写开锁服务记录单，由委托开锁人、开锁技术人员分别签名、注明联系方式，并留存备查；
（三）对委托人的身份和财产信息予以保密；
（四）不得向未经公安机关备案的开锁人员出售、出借专用开锁工具；
（五）未经公安机关同意，不得进行开锁技术培训或者传授开锁技术。
分项义务 · 「开锁业经营者应当遵守下列规定：」
-/
def check_89ac5b2ca3da_25 := review .obligation 5
theorem rule_89ac5b2ca3da_25 (xs : List Item) :
    check_89ac5b2ca3da_25 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_89ac5b2ca3da_25 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_89ac5b2ca3da_25 (List.replicate 5 .yes) = .clear := by decide
example : check_89ac5b2ca3da_25 (List.replicate 5 .unknown) = .pending := by decide
example : check_89ac5b2ca3da_25 (List.replicate 4 .no) = .wrongCount := by decide

/- 《西安市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e49b188531a3
原文
第二条　本条例适用于本市行政区域内的献血及相关管理活动。
地域和事项 · 「本条例适用于本市行政区域内的献血及相关管理活动。」
-/
def domain_9bda1af5ee4e_2 : Domain := ⟨"陕西省", "西安市", "的献血及相关管理活动", false⟩
def check_9bda1af5ee4e_2 := route domain_9bda1af5ee4e_2
theorem rule_9bda1af5ee4e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9bda1af5ee4e_2 p c fact other = .included ↔ territory domain_9bda1af5ee4e_2 p c ∧
    fact domain_9bda1af5ee4e_2.subject = .yes ∧ (domain_9bda1af5ee4e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9bda1af5ee4e_2 p c fact other
example : check_9bda1af5ee4e_2 "陕西省" "西安市" (fun _ => .yes) .no = .included := by decide
example : check_9bda1af5ee4e_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9bda1af5ee4e_2 "陕西省" "西安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文
第二条　本市行政区域内的环境噪声污染防治，适用本条例。
地域和事项 · 「本市行政区域内的环境噪声污染防治，适用本条例。」
-/
def domain_0ca721803c3d_2 : Domain := ⟨"陕西省", "西安市", "的环境噪声污染防治", false⟩
def check_0ca721803c3d_2 := route domain_0ca721803c3d_2
theorem rule_0ca721803c3d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0ca721803c3d_2 p c fact other = .included ↔ territory domain_0ca721803c3d_2 p c ∧
    fact domain_0ca721803c3d_2.subject = .yes ∧ (domain_0ca721803c3d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0ca721803c3d_2 p c fact other
example : check_0ca721803c3d_2 "陕西省" "西安市" (fun _ => .yes) .no = .included := by decide
example : check_0ca721803c3d_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0ca721803c3d_2 "陕西省" "西安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文
第二条　本市行政区域内生活垃圾的分类投放、分类收集、分类运输、分类处理及其相关监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内生活垃圾的分类投放、分类收集、分类运输、分类处理及其相关监督管理活动，适用本条例。」
-/
def domain_bd90f033091b_2 : Domain := ⟨"陕西省", "西安市", "生活垃圾的分类投放、分类收集、分类运输、分类处理及其相关监督管理活动", false⟩
def check_bd90f033091b_2 := route domain_bd90f033091b_2
theorem rule_bd90f033091b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bd90f033091b_2 p c fact other = .included ↔ territory domain_bd90f033091b_2 p c ∧
    fact domain_bd90f033091b_2.subject = .yes ∧ (domain_bd90f033091b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bd90f033091b_2 p c fact other
example : check_bd90f033091b_2 "陕西省" "西安市" (fun _ => .yes) .no = .included := by decide
example : check_bd90f033091b_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bd90f033091b_2 "陕西省" "西安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文
第二十四条　生活垃圾分类投放管理责任人应当遵守下列规定：
（一）制定生活垃圾分类日常管理制度；
（二）建立管理台账，记录管理区内产生的生活垃圾类别、数量、去向等情况；
（三）开展生活垃圾分类知识宣传，在投放点张贴分类标准、指南等图文资料，派发宣传品，指导投放人分类投放；
（四）规范设置生活垃圾分类收集容器，保持收集容器完好和整洁，出现污损或者数量不足的，及时维修、更换、清洗或者补充；
（五）明确不同种类生活垃圾的投放时间、地点，分类收集、贮存生活垃圾；
（六）将生活垃圾交由有资质的单位收集运输；
（七）对不符合投放要求的行为，予以劝告、制止；对仍不按照规定分类投放的，报告所在地城市管理部门；
（八）制止混合已分类投放的生活垃圾的行为；
（九）国家和省市的其他规定。
分项义务 · 「生活垃圾分类投放管理责任人应当遵守下列规定：」
-/
def check_bd90f033091b_24 := review .obligation 9
theorem rule_bd90f033091b_24 (xs : List Item) :
    check_bd90f033091b_24 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_bd90f033091b_24 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_bd90f033091b_24 (List.replicate 9 .yes) = .clear := by decide
example : check_bd90f033091b_24 (List.replicate 9 .unknown) = .pending := by decide
example : check_bd90f033091b_24 (List.replicate 8 .no) = .wrongCount := by decide

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文
第二十九条　生活垃圾收集、运输单位应当遵守下列规定：
（一）作业车辆分类标识标志明显，并保持车辆密闭、功能完好、外观整洁；
（二）作业车辆安装在线监管装置，按照确定的运输路线行驶，将生活垃圾分类运输至符合规定的转运、处理设施；
（三）收集、运输生活垃圾后，将生活垃圾收集容器复位，清洁作业场地；
（四）建立管理台账，根据区域生活垃圾的产生量确定收集频率，记录生活垃圾来源、类别、数量、去向等情况；
（五）不得在运输过程中遗撒滴漏、随意倾倒、丢弃、堆放生活垃圾；
（六）不得将已经分类投放的生活垃圾混合收集、运输，不得将建筑垃圾、工业固体废物、危险废物等混入生活垃圾；
（七）国家和省市的其他规定。
分项义务 · 「生活垃圾收集、运输单位应当遵守下列规定：」
-/
def check_bd90f033091b_29 := review .obligation 7
theorem rule_bd90f033091b_29 (xs : List Item) :
    check_bd90f033091b_29 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_bd90f033091b_29 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_bd90f033091b_29 (List.replicate 7 .yes) = .clear := by decide
example : check_bd90f033091b_29 (List.replicate 7 .unknown) = .pending := by decide
example : check_bd90f033091b_29 (List.replicate 6 .no) = .wrongCount := by decide

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文
第三十七条　生活垃圾处理单位应当遵守下列规定：
（一）按照规定的时间和要求接收生活垃圾；
（二）按照有关规定和技术标准分类处理生活垃圾；
（三）保持生活垃圾处理设施设备正常运行；
（四）达标排放处理过程中产生的污染物；
（五）设置化验室或者委托专业化验机构，对生活垃圾、渗沥液等处理过程中常规参数进行检测，并建立检测档案；
（六）按照有关规定标准安装污染物排放在线监测设备，实时监测污染物排放情况，将污染排放数据实时公开，监测设备应当与所在地生态环境主管部门的监控设备联网；
（七）建立管理台账，记录每日接收、处理生活垃圾的数量、类别及排放的废弃物情况，定期向所在地的城市管理部门报送相关信息；
（八）设立公众开放日，接待社会公众参观，接受社会监督；
（九）国家和省市的其他规定。
分项义务 · 「生活垃圾处理单位应当遵守下列规定：」
-/
def check_bd90f033091b_37 := review .obligation 9
theorem rule_bd90f033091b_37 (xs : List Item) :
    check_bd90f033091b_37 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_bd90f033091b_37 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_bd90f033091b_37 (List.replicate 9 .yes) = .clear := by decide
example : check_bd90f033091b_37 (List.replicate 9 .unknown) = .pending := by decide
example : check_bd90f033091b_37 (List.replicate 8 .no) = .wrongCount := by decide

end LocalLaw.Supplement
