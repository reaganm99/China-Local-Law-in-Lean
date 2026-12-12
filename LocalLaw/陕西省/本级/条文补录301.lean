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

/- 《陕西省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283eb8ea7e32
原文
第七条　企业、事业单位实施继续教育应当履行下列职责：
（一）根据上级主管部门、行业组织继续教育计划和本单位实际，制定具体的实施计划和措施，并组织实施；
（二）保证专业技术人员参加继续教育的时间和工资、奖金、福利待遇，按规定提供必要的学习经费和其他条件；
（三）登记、考核专业技术人员接受继续教育的情况，上报有关的统计资料；
（四）接受人力资源和社会保障行政部门和上级主管部门、行业组织的指导和监督。
政府部门、行业组织应将归口管理的企业、事业单位继续教育工作纳入法定代表人的任期目标。
分项义务 · 「企业、事业单位实施继续教育应当履行下列职责：」
-/
def check_83f1a18ed8b6_7 := review .obligation 4
theorem rule_83f1a18ed8b6_7 (xs : List Item) :
    check_83f1a18ed8b6_7 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_83f1a18ed8b6_7 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_83f1a18ed8b6_7 (List.replicate 4 .yes) = .clear := by decide
example : check_83f1a18ed8b6_7 (List.replicate 4 .unknown) = .pending := by decide
example : check_83f1a18ed8b6_7 (List.replicate 3 .no) = .wrongCount := by decide

/- 《陕西省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283eb8ea7e32
原文
第九条　专业技术人员接受继续教育应当履行下列义务：
（一）遵守继续教育的有关法律、法规；
（二）服从所在单位的安排，完成学习任务；
（三）由所在单位提供学习费用，连续脱产学习半年以上、半脱产学习一年以上以及被派往国外进修，应当与所在单位签订书面合同，除经批准的外，接受继续教育后应返回原单位工作。
分项义务 · 「专业技术人员接受继续教育应当履行下列义务：」
-/
def check_83f1a18ed8b6_9 := review .obligation 3
theorem rule_83f1a18ed8b6_9 (xs : List Item) :
    check_83f1a18ed8b6_9 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_83f1a18ed8b6_9 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_83f1a18ed8b6_9 (List.replicate 3 .yes) = .clear := by decide
example : check_83f1a18ed8b6_9 (List.replicate 3 .unknown) = .pending := by decide
example : check_83f1a18ed8b6_9 (List.replicate 2 .no) = .wrongCount := by decide

/- 《陕西省防灾避险人员安全转移规定》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a235c7908f5
原文
第二条　本规定适用于本省行政区域内防灾避险人员安全转移的组织、动员、撤离、安置等活动。
本规定所称防灾避险人员安全转移，是指根据气象、水文、地质等灾害监测预报预警信息，对可能受到灾害严重威胁区域内的人员，由人民政府组织临时性撤离、转移安置的应急处置措施。
地域和事项 · 「本规定适用于本省行政区域内防灾避险人员安全转移的组织、动员、撤离、安置等活动。」
-/
def domain_566e97c064b0_2 : Domain := ⟨"陕西省", "", "防灾避险人员安全转移的组织、动员、撤离、安置等活动", false⟩
def check_566e97c064b0_2 := route domain_566e97c064b0_2
theorem rule_566e97c064b0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_566e97c064b0_2 p c fact other = .included ↔ territory domain_566e97c064b0_2 p c ∧
    fact domain_566e97c064b0_2.subject = .yes ∧ (domain_566e97c064b0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_566e97c064b0_2 p c fact other
example : check_566e97c064b0_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_566e97c064b0_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_566e97c064b0_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文
第九条　中国（陕西）自由贸易试验区工作办公室设在省商务行政主管部门，承担自贸试验区工作领导小组日常工作，履行下列职责：
（一）贯彻执行和指导实施国家有关自贸试验区建设的方针、政策；
（二）会同有关部门研究、起草自贸试验区综合改革、投资、贸易、金融、科技、人才等政策并组织实施；
（三）总结评估自贸试验区形成的改革创新经验，提出可复制可推广创新成果建议；
（四）协调解决自贸试验区改革创新中的难点和问题；
（五）监督、检查、考核自贸试验区片区工作；
（六）履行省人民政府赋予的其他职责。
分项义务 · 「中国（陕西）自由贸易试验区工作办公室设在省商务行政主管部门，承担自贸试验区工作领导小组日常工作，履行下列职责：」
-/
def check_614625c854e5_9 := review .obligation 6
theorem rule_614625c854e5_9 (xs : List Item) :
    check_614625c854e5_9 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_614625c854e5_9 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_614625c854e5_9 (List.replicate 6 .yes) = .clear := by decide
example : check_614625c854e5_9 (List.replicate 6 .unknown) = .pending := by decide
example : check_614625c854e5_9 (List.replicate 5 .no) = .wrongCount := by decide

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文
第十二条　自贸试验区片区管理机构具体负责推进本片区改革试点工作，承担本片区的建设、管理与服务等事务，履行下列职责：
（一）组织实施片区发展规划、产业布局和政策措施；
（二）具体开展片区各项试验试点工作；
（三）探索实践改革创新的制度举措；
（四）发布公共信息，为市场主体提供指导、咨询等服务；
（五）制定与自贸试验区改革相关的重大措施和方案，并报省自贸试验区工作办公室备案；
（六）依法行使的其他职责。
分项义务 · 「自贸试验区片区管理机构具体负责推进本片区改革试点工作，承担本片区的建设、管理与服务等事务，履行下列职责：」
-/
def check_614625c854e5_12 := review .obligation 6
theorem rule_614625c854e5_12 (xs : List Item) :
    check_614625c854e5_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_614625c854e5_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_614625c854e5_12 (List.replicate 6 .yes) = .clear := by decide
example : check_614625c854e5_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_614625c854e5_12 (List.replicate 5 .no) = .wrongCount := by decide

/- 《陕西省专利条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b7ec7b31242
原文
第二条　本省行政区域内的专利促进、保护、管理、服务以及相关活动，适用本条例。
地域和事项 · 「本省行政区域内的专利促进、保护、管理、服务以及相关活动，适用本条例。」
-/
def domain_f7f5119d8a14_2 : Domain := ⟨"陕西省", "", "的专利促进、保护、管理、服务以及相关活动", false⟩
def check_f7f5119d8a14_2 := route domain_f7f5119d8a14_2
theorem rule_f7f5119d8a14_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f7f5119d8a14_2 p c fact other = .included ↔ territory domain_f7f5119d8a14_2 p c ∧
    fact domain_f7f5119d8a14_2.subject = .yes ∧ (domain_f7f5119d8a14_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f7f5119d8a14_2 p c fact other
example : check_f7f5119d8a14_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_f7f5119d8a14_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f7f5119d8a14_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省专利条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b7ec7b31242
原文
第三十五条　省重大科学技术项目和省重点项目产生的专利权有下列情形之一的，项目牵头组织单位可以要求专利权人以合理的条件许可他人实施：
（一）为了本省经济社会发展和重大工程建设需要；
（二）对本省产业发展具有共性、关键作用需要推广应用；
（三）为了维护公共健康需要推广应用；
（四）对重大社会公共利益具有重大影响需要推广应用。
获得专利指定实施的单位不享有独占的实施权。取得有偿实施许可的，应当与专利权人商定合理的使用费。
列举情形之一 · 「省重大科学技术项目和省重点项目产生的专利权有下列情形之一的，项目牵头组织单位可以要求专利权人以合理的条件许可他人实施：」
-/
def check_f7f5119d8a14_35 := review .alternative 4
theorem rule_f7f5119d8a14_35 (xs : List Item) :
    check_f7f5119d8a14_35 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_f7f5119d8a14_35 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_f7f5119d8a14_35 (List.replicate 4 .no) = .clear := by decide
example : check_f7f5119d8a14_35 (List.replicate 4 .unknown) = .pending := by decide
example : check_f7f5119d8a14_35 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《陕西省个体工商户和私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4248a863bc
原文
第二十条　个体工商户和私营企业应当履行下列义务：
（一）遵守国家法律、法规和政策；
（二）依法缴纳税款和符合国家规定的收费；
（三）履行经济、技术合同；
（四）公平交易，自觉维护消费者权益；
（五）明码标价，亮照经营；
（六）履行劳动合同，保护职工合法权益，按照国家规定支付职工工资，改善劳动条件，实现安全生产；
（七）保护环境，合理利用资源；
（八）接受国家行政机关依法进行的监督管理；
（九）法律、法规规定的其他义务。
分项义务 · 「个体工商户和私营企业应当履行下列义务：」
-/
def check_2b3f3302ce0d_20 := review .obligation 9
theorem rule_2b3f3302ce0d_20 (xs : List Item) :
    check_2b3f3302ce0d_20 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_2b3f3302ce0d_20 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_2b3f3302ce0d_20 (List.replicate 9 .yes) = .clear := by decide
example : check_2b3f3302ce0d_20 (List.replicate 9 .unknown) = .pending := by decide
example : check_2b3f3302ce0d_20 (List.replicate 8 .no) = .wrongCount := by decide

/- 《陕西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2d47cb926ff
原文
第二条　本省行政区域内中医药医疗、预防、保健、科研、教育、产业、文化、对外交流以及监督管理等活动，适用本条例。
地域和事项 · 「本省行政区域内中医药医疗、预防、保健、科研、教育、产业、文化、对外交流以及监督管理等活动，适用本条例。」
-/
def domain_c552c996af78_2 : Domain := ⟨"陕西省", "", "中医药医疗、预防、保健、科研、教育、产业、文化、对外交流以及监督管理等活动", false⟩
def check_c552c996af78_2 := route domain_c552c996af78_2
theorem rule_c552c996af78_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c552c996af78_2 p c fact other = .included ↔ territory domain_c552c996af78_2 p c ∧
    fact domain_c552c996af78_2.subject = .yes ∧ (domain_c552c996af78_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c552c996af78_2 p c fact other
example : check_c552c996af78_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_c552c996af78_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c552c996af78_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文
第十条　编制乡村规划应当遵循下列原则：
（一）根据建设社会主义新农村、实现小康社会目标的要求，结合当地自然环境、资源条件和社会经济条件，统筹兼顾，综合部署乡村的各项建设；
（二）正确处理近期建设和长远发展的关系，推进农村现代化建设，使乡村建设的规模、速度同当地经济发展、人口增减相适应；
（三）合理用地，节约和集约使用土地；
（四）合理布局，配套建设，有利生产，方便生活；
（五）保护和改善生态环境，统一规划乡村绿化、乡容村貌和环境卫生设施；
（六）保护文物、历史遗迹和自然景观，突出地域和民俗特色。
分项义务 · 「编制乡村规划应当遵循下列原则：」
-/
def check_8cf4d2f42fa4_10 := review .obligation 6
theorem rule_8cf4d2f42fa4_10 (xs : List Item) :
    check_8cf4d2f42fa4_10 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_8cf4d2f42fa4_10 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_8cf4d2f42fa4_10 (List.replicate 6 .yes) = .clear := by decide
example : check_8cf4d2f42fa4_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_8cf4d2f42fa4_10 (List.replicate 5 .no) = .wrongCount := by decide

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文
第二十六条　在乡、村庄规划区内进行企业、乡村基础设施和公共设施建设的，建设单位或者个人应当向乡（镇）人民政府提出申请，由乡（镇）人民政府报设区的市、县（市）城乡规划主管部门核发乡村建设规划许可证。
申请乡村建设规划许可证应当提交下列材料：
（一）申请书；
（二）有关建设项目批准文件；
（三）农民集体土地建设用地权属证明；
（四）经村民会议或者村民代表会议讨论通过的建设用地使用协议；
（五）建设工程设计方案；
（六）法律、法规和规章规定的其他材料。
城乡规划主管部门经审查对符合乡规划、村庄规划要求的，应当核发乡村建设规划许可证。乡村建设规划许可证有效期为二年。
建设单位或者个人取得乡村建设规划许可证后，方可办理用地审批手续。
分项义务 · 「申请乡村建设规划许可证应当提交下列材料：」
-/
def check_8cf4d2f42fa4_26 := review .obligation 6
theorem rule_8cf4d2f42fa4_26 (xs : List Item) :
    check_8cf4d2f42fa4_26 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_8cf4d2f42fa4_26 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_8cf4d2f42fa4_26 (List.replicate 6 .yes) = .clear := by decide
example : check_8cf4d2f42fa4_26 (List.replicate 6 .unknown) = .pending := by decide
example : check_8cf4d2f42fa4_26 (List.replicate 5 .no) = .wrongCount := by decide

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文
第三条　本条例适用于本省行政区域内的人民调解活动及相关的指导管理工作。
地域和事项 · 「本条例适用于本省行政区域内的人民调解活动及相关的指导管理工作。」
-/
def domain_5f75d21c9deb_3 : Domain := ⟨"陕西省", "", "的人民调解活动及相关的指导管理工作", false⟩
def check_5f75d21c9deb_3 := route domain_5f75d21c9deb_3
theorem rule_5f75d21c9deb_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5f75d21c9deb_3 p c fact other = .included ↔ territory domain_5f75d21c9deb_3 p c ∧
    fact domain_5f75d21c9deb_3.subject = .yes ∧ (domain_5f75d21c9deb_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_5f75d21c9deb_3 p c fact other
example : check_5f75d21c9deb_3 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_5f75d21c9deb_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5f75d21c9deb_3 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文
第十六条　人民调解员调解纠纷，不得有下列行为：
（一）徇私偏袒一方当事人；
（二）推诿、拖延纠纷调解；
（三）压制、侮辱、处罚、打击报复当事人；
（四）泄露当事人隐私或者商业秘密；
（五）向当事人索取财物。
人民调解委员会成员失职造成严重后果或者违法违纪的，由产生单位撤换。
分项禁止 · 「人民调解员调解纠纷，不得有下列行为：」
-/
def check_5f75d21c9deb_16 := review .prohibition 5
theorem rule_5f75d21c9deb_16 (xs : List Item) :
    check_5f75d21c9deb_16 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_5f75d21c9deb_16 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_5f75d21c9deb_16 (List.replicate 5 .no) = .clear := by decide
example : check_5f75d21c9deb_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_5f75d21c9deb_16 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文
第三十四条　调解协议书应当具备下列内容：
（一）当事人的基本情况；
（二）纠纷事实及当事人责任；
（三）当事人解决纠纷的约定；
（四）履约的方式、地点、期限；
（五）当事人签名或者盖章、人民调解员签名、人民调解委员会盖章。
调解协议书由纠纷当事人各执一份，人民调解委员会留存一份。
分项义务 · 「调解协议书应当具备下列内容：」
-/
def check_5f75d21c9deb_34 := review .obligation 5
theorem rule_5f75d21c9deb_34 (xs : List Item) :
    check_5f75d21c9deb_34 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_5f75d21c9deb_34 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_5f75d21c9deb_34 (List.replicate 5 .yes) = .clear := by decide
example : check_5f75d21c9deb_34 (List.replicate 5 .unknown) = .pending := by decide
example : check_5f75d21c9deb_34 (List.replicate 4 .no) = .wrongCount := by decide

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文
第二条　本条例适用于本省行政区域内的价格行为。
地域和事项 · 「本条例适用于本省行政区域内的价格行为。」
-/
def domain_1a4f310e09fc_2 : Domain := ⟨"陕西省", "", "的价格行为", false⟩
def check_1a4f310e09fc_2 := route domain_1a4f310e09fc_2
theorem rule_1a4f310e09fc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1a4f310e09fc_2 p c fact other = .included ↔ territory domain_1a4f310e09fc_2 p c ∧
    fact domain_1a4f310e09fc_2.subject = .yes ∧ (domain_1a4f310e09fc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1a4f310e09fc_2 p c fact other
example : check_1a4f310e09fc_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_1a4f310e09fc_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1a4f310e09fc_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441e040393
原文
第二条　本条例适用于本省行政区域内的企业、个体经济组织(以下统称用人单位)和与之形成劳动关系的劳动者。
地域和事项 · 「本条例适用于本省行政区域内的企业、个体经济组织(以下统称用人单位)和与之形成劳动关系的劳动者。」
-/
def domain_0abbfd823baa_2 : Domain := ⟨"陕西省", "", "的企业、个体经济组织(以下统称用人单位)和与之形成劳动关系的劳动者", false⟩
def check_0abbfd823baa_2 := route domain_0abbfd823baa_2
theorem rule_0abbfd823baa_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0abbfd823baa_2 p c fact other = .included ↔ territory domain_0abbfd823baa_2 p c ∧
    fact domain_0abbfd823baa_2.subject = .yes ∧ (domain_0abbfd823baa_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0abbfd823baa_2 p c fact other
example : check_0abbfd823baa_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_0abbfd823baa_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0abbfd823baa_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文
第十四条　协商代表应当履行下列义务：
（一）收集相关资料并征求意见，真实反映本方的意愿；
（二）接受本方问询，告知协商情况；
（三）经本方首席代表同意，向对方提供本方与协商有关的情况说明和资料；
（四）保守企业商业秘密；
（五）尊重对方协商代表，文明协商。
分项义务 · 「协商代表应当履行下列义务：」
-/
def check_99a20e2e8c05_14 := review .obligation 5
theorem rule_99a20e2e8c05_14 (xs : List Item) :
    check_99a20e2e8c05_14 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_99a20e2e8c05_14 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_99a20e2e8c05_14 (List.replicate 5 .yes) = .clear := by decide
example : check_99a20e2e8c05_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_99a20e2e8c05_14 (List.replicate 4 .no) = .wrongCount := by decide

/- 《陕西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7e1f62716
原文
第二十二条　〔代表义务〕职工代表应当履行下列义务：
（一）遵守法律法规、企业规章制度，关心支持企业发展，做好本职工作；
（二）参加企业各项民主管理活动，履行职工代表职责，向企业反映职工意见和建议；
（三）向职工报告履职情况，接受职工监督。
分项义务 · 「〔代表义务〕职工代表应当履行下列义务：」
-/
def check_e69b71c6de7d_22 := review .obligation 3
theorem rule_e69b71c6de7d_22 (xs : List Item) :
    check_e69b71c6de7d_22 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_e69b71c6de7d_22 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_e69b71c6de7d_22 (List.replicate 3 .yes) = .clear := by decide
example : check_e69b71c6de7d_22 (List.replicate 3 .unknown) = .pending := by decide
example : check_e69b71c6de7d_22 (List.replicate 2 .no) = .wrongCount := by decide

/- 《陕西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434740dc67e91
原文
第二条　本条例适用于本省行政区域内的科技成果转化及相关活动。
地域和事项 · 「本条例适用于本省行政区域内的科技成果转化及相关活动。」
-/
def domain_5ca6a00e416d_2 : Domain := ⟨"陕西省", "", "的科技成果转化及相关活动", false⟩
def check_5ca6a00e416d_2 := route domain_5ca6a00e416d_2
theorem rule_5ca6a00e416d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5ca6a00e416d_2 p c fact other = .included ↔ territory domain_5ca6a00e416d_2 p c ∧
    fact domain_5ca6a00e416d_2.subject = .yes ∧ (domain_5ca6a00e416d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5ca6a00e416d_2 p c fact other
example : check_5ca6a00e416d_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_5ca6a00e416d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5ca6a00e416d_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文
第二条　本条例适用于本省行政区域内保健用品的生产经营及其监督管理活动。
地域和事项 · 「本条例适用于本省行政区域内保健用品的生产经营及其监督管理活动。」
-/
def domain_96f5d98f296a_2 : Domain := ⟨"陕西省", "", "保健用品的生产经营及其监督管理活动", false⟩
def check_96f5d98f296a_2 := route domain_96f5d98f296a_2
theorem rule_96f5d98f296a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_96f5d98f296a_2 p c fact other = .included ↔ territory domain_96f5d98f296a_2 p c ∧
    fact domain_96f5d98f296a_2.subject = .yes ∧ (domain_96f5d98f296a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_96f5d98f296a_2 p c fact other
example : check_96f5d98f296a_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_96f5d98f296a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_96f5d98f296a_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79ef57fb07b7
原文
第二条　本省行政区域内全民健身活动的开展、服务和保障，全民健身设施的规划、建设、使用和管理，适用本条例。
地域和事项 · 「本省行政区域内全民健身活动的开展、服务和保障，全民健身设施的规划、建设、使用和管理，适用本条例。」
-/
def domain_754ec10b081f_2 : Domain := ⟨"陕西省", "", "全民健身活动的开展、服务和保障，全民健身设施的规划、建设、使用和管理", false⟩
def check_754ec10b081f_2 := route domain_754ec10b081f_2
theorem rule_754ec10b081f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_754ec10b081f_2 p c fact other = .included ↔ territory domain_754ec10b081f_2 p c ∧
    fact domain_754ec10b081f_2.subject = .yes ∧ (domain_754ec10b081f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_754ec10b081f_2 p c fact other
example : check_754ec10b081f_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_754ec10b081f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_754ec10b081f_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79ef57fb07b7
原文
第六条　县级以上人民政府体育主管部门负责本行政区域内的全民健身工作，履行下列职责：
（一）会同有关部门实施全民健身计划；
（二）指导、监督公共体育设施的建设、运营和管理；
（三）组织、指导全民健身活动，承办全民健身运动会等赛事活动；
（四）组织实施国家体育锻炼标准，开展科学健身指导和国民体质监测；
（五）引导体育社会组织发展，支持社会力量开展全民健身活动；
（六）管理、培训社会体育指导员，开展全民健身志愿服务活动；
（七）法律、法规规定的其他职责。
县级以上人民政府发展和改革、教育、公安、民政、财政、人力资源和社会保障、自然资源、住房和城乡建设、农业农村、文化和旅游、卫生健康等有关部门按照各自职责，做好全民健身相关工作。
分项义务 · 「县级以上人民政府体育主管部门负责本行政区域内的全民健身工作，履行下列职责：」
-/
def check_754ec10b081f_6 := review .obligation 7
theorem rule_754ec10b081f_6 (xs : List Item) :
    check_754ec10b081f_6 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_754ec10b081f_6 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_754ec10b081f_6 (List.replicate 7 .yes) = .clear := by decide
example : check_754ec10b081f_6 (List.replicate 7 .unknown) = .pending := by decide
example : check_754ec10b081f_6 (List.replicate 6 .no) = .wrongCount := by decide

/- 《陕西省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79ef57fb07b7
原文
第三十二条　全民健身设施的管理单位应当遵守下列规定：
（一）建立健全管理、安全和服务制度；
（二）使用符合国家安全标准的设施、设备；
（三）标明设施、设备的使用方法、注意事项以及安全提示、公共信息图形符号；
（四）定期检查、维护，保证设施、设备完好；
（五）国家和本省的其他相关规定。
分项义务 · 「全民健身设施的管理单位应当遵守下列规定：」
-/
def check_754ec10b081f_32 := review .obligation 5
theorem rule_754ec10b081f_32 (xs : List Item) :
    check_754ec10b081f_32 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_754ec10b081f_32 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_754ec10b081f_32 (List.replicate 5 .yes) = .clear := by decide
example : check_754ec10b081f_32 (List.replicate 5 .unknown) = .pending := by decide
example : check_754ec10b081f_32 (List.replicate 4 .no) = .wrongCount := by decide

/- 《陕西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171292f275c3869
原文
第二条　本条例适用于本省行政区域内公共文化服务的提供、保障以及相应的管理活动等。
地域和事项 · 「本条例适用于本省行政区域内公共文化服务的提供、保障以及相应的管理活动等。」
-/
def domain_4856bd18d1e6_2 : Domain := ⟨"陕西省", "", "公共文化服务的提供、保障以及相应的管理活动等", false⟩
def check_4856bd18d1e6_2 := route domain_4856bd18d1e6_2
theorem rule_4856bd18d1e6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4856bd18d1e6_2 p c fact other = .included ↔ territory domain_4856bd18d1e6_2 p c ∧
    fact domain_4856bd18d1e6_2.subject = .yes ∧ (domain_4856bd18d1e6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4856bd18d1e6_2 p c fact other
example : check_4856bd18d1e6_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_4856bd18d1e6_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4856bd18d1e6_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文
第二条　本条例适用于本省行政区域内公路的规划、建设、养护、经营、使用和管理。
地域和事项 · 「本条例适用于本省行政区域内公路的规划、建设、养护、经营、使用和管理。」
-/
def domain_d932bb9df816_2 : Domain := ⟨"陕西省", "", "公路的规划、建设、养护、经营、使用和管理", false⟩
def check_d932bb9df816_2 := route domain_d932bb9df816_2
theorem rule_d932bb9df816_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d932bb9df816_2 p c fact other = .included ↔ territory domain_d932bb9df816_2 p c ∧
    fact domain_d932bb9df816_2.subject = .yes ∧ (domain_d932bb9df816_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d932bb9df816_2 p c fact other
example : check_d932bb9df816_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_d932bb9df816_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d932bb9df816_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a3427fd1a5115
原文
第二条　本省行政区域内的国道、省道、县道和纳入公路路网的乡道的路政管理，适用本条例。
地域和事项 · 「本省行政区域内的国道、省道、县道和纳入公路路网的乡道的路政管理，适用本条例。」
-/
def domain_ac112346eb59_2 : Domain := ⟨"陕西省", "", "的国道、省道、县道和纳入公路路网的乡道的路政管理", false⟩
def check_ac112346eb59_2 := route domain_ac112346eb59_2
theorem rule_ac112346eb59_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ac112346eb59_2 p c fact other = .included ↔ territory domain_ac112346eb59_2 p c ∧
    fact domain_ac112346eb59_2.subject = .yes ∧ (domain_ac112346eb59_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ac112346eb59_2 p c fact other
example : check_ac112346eb59_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_ac112346eb59_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ac112346eb59_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a3427fd1a5115
原文
第八条　交通运输行政执法人员执行公务时，应当恪尽职守、公正廉洁、文明执法，不得有下列行为：
（一）违反规定收费、罚款；
（二）要求过往车辆带货带人；
（三）刁难或者勒索行政管理相对人；
（四）其他违法行为。
交通运输主管部门及其所属的公路管理机构应当加强对交通运输行政执法人员的管理、培训和监督，提高其业务素质和执法水平。
分项禁止 · 「交通运输行政执法人员执行公务时，应当恪尽职守、公正廉洁、文明执法，不得有下列行为：」
-/
def check_ac112346eb59_8 := review .prohibition 4
theorem rule_ac112346eb59_8 (xs : List Item) :
    check_ac112346eb59_8 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_ac112346eb59_8 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_ac112346eb59_8 (List.replicate 4 .no) = .clear := by decide
example : check_ac112346eb59_8 (List.replicate 4 .unknown) = .pending := by decide
example : check_ac112346eb59_8 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文
第二条　本省行政区域内养老服务及其监督管理等活动，适用本条例。
地域和事项 · 「本省行政区域内养老服务及其监督管理等活动，适用本条例。」
-/
def domain_a2b3d4085241_2 : Domain := ⟨"陕西省", "", "养老服务及其监督管理等活动", false⟩
def check_a2b3d4085241_2 := route domain_a2b3d4085241_2
theorem rule_a2b3d4085241_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a2b3d4085241_2 p c fact other = .included ↔ territory domain_a2b3d4085241_2 p c ∧
    fact domain_a2b3d4085241_2.subject = .yes ∧ (domain_a2b3d4085241_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a2b3d4085241_2 p c fact other
example : check_a2b3d4085241_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_a2b3d4085241_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a2b3d4085241_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fd008a6c790a
原文
第三条　本条例适用于本省行政区域内从事农业机械科研、生产、鉴定、销售、推广、使用、维修和人员培训、监督管理的单位和个人。
地域和事项 · 「本条例适用于本省行政区域内从事农业机械科研、生产、鉴定、销售、推广、使用、维修和人员培训、监督管理的单位和个人。」
-/
def domain_711a5c838513_3 : Domain := ⟨"陕西省", "", "从事农业机械科研、生产、鉴定、销售、推广、使用、维修和人员培训、监督管理的单位和个人", false⟩
def check_711a5c838513_3 := route domain_711a5c838513_3
theorem rule_711a5c838513_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_711a5c838513_3 p c fact other = .included ↔ territory domain_711a5c838513_3 p c ∧
    fact domain_711a5c838513_3.subject = .yes ∧ (domain_711a5c838513_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_711a5c838513_3 p c fact other
example : check_711a5c838513_3 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_711a5c838513_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_711a5c838513_3 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文
第三条　本条例适用于本省行政区域内的出租汽车客运经营和管理活动。
地域和事项 · 「本条例适用于本省行政区域内的出租汽车客运经营和管理活动。」
-/
def domain_10a1aa0ae19d_3 : Domain := ⟨"陕西省", "", "的出租汽车客运经营和管理活动", false⟩
def check_10a1aa0ae19d_3 := route domain_10a1aa0ae19d_3
theorem rule_10a1aa0ae19d_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_10a1aa0ae19d_3 p c fact other = .included ↔ territory domain_10a1aa0ae19d_3 p c ∧
    fact domain_10a1aa0ae19d_3.subject = .yes ∧ (domain_10a1aa0ae19d_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_10a1aa0ae19d_3 p c fact other
example : check_10a1aa0ae19d_3 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_10a1aa0ae19d_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_10a1aa0ae19d_3 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文
第二十七条　出租汽车营运车辆应当符合下列规定：
（一）依法办理车籍登记和旅客意外伤害保险、第三者责任保险和国家规定的其他强制性保险；
（二）按规定设置租价标签、服务监督卡，在车身两侧喷印监督电话号码，有经营单位的喷印单位名称；
（三）按规定安装配备计价器、标志灯、待租显示器、停运标志和必要的安全防护装置、报警装置、消防器材；
（四）法律、法规规定的其他条件。
分项义务 · 「出租汽车营运车辆应当符合下列规定：」
-/
def check_10a1aa0ae19d_27 := review .obligation 4
theorem rule_10a1aa0ae19d_27 (xs : List Item) :
    check_10a1aa0ae19d_27 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_10a1aa0ae19d_27 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_10a1aa0ae19d_27 (List.replicate 4 .yes) = .clear := by decide
example : check_10a1aa0ae19d_27 (List.replicate 4 .unknown) = .pending := by decide
example : check_10a1aa0ae19d_27 (List.replicate 3 .no) = .wrongCount := by decide

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文
第三十二条　出租汽车经营者应当遵守下列规定：
（一）遵守相关的法律、法规和有关规定；
（二）组织出租汽车驾驶员参加业务培训，接受职业道德、交通安全和治安防范知识教育；
（三）使用合法的出租汽车专用发票；
（四）按时缴纳税费；
（五）按时向出租汽车管理机构报送统计报表；
（六）定期对车辆进行检修，保证营运安全；
（七）定期接受有关部门对计价器和其他设施设备的检定、检测。
分项义务 · 「出租汽车经营者应当遵守下列规定：」
-/
def check_10a1aa0ae19d_32 := review .obligation 7
theorem rule_10a1aa0ae19d_32 (xs : List Item) :
    check_10a1aa0ae19d_32 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_10a1aa0ae19d_32 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_10a1aa0ae19d_32 (List.replicate 7 .yes) = .clear := by decide
example : check_10a1aa0ae19d_32 (List.replicate 7 .unknown) = .pending := by decide
example : check_10a1aa0ae19d_32 (List.replicate 6 .no) = .wrongCount := by decide

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文
第三十三条　出租汽车驾驶员营运时，应当遵守下列规定：
（一）随车携带车辆营运证件和驾驶员从业资格证件；
（二）安全行驶、文明待客、守法营运；
（三）保持车辆整洁卫生，设备设施完好；
（四）停运时使用停运标志；
（五）及时归还乘客遗失物品，无法归还时，应当交给出租汽车行业管理机构或者公安机关处理。
分项义务 · 「出租汽车驾驶员营运时，应当遵守下列规定：」
-/
def check_10a1aa0ae19d_33 := review .obligation 5
theorem rule_10a1aa0ae19d_33 (xs : List Item) :
    check_10a1aa0ae19d_33 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_10a1aa0ae19d_33 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_10a1aa0ae19d_33 (List.replicate 5 .yes) = .clear := by decide
example : check_10a1aa0ae19d_33 (List.replicate 5 .unknown) = .pending := by decide
example : check_10a1aa0ae19d_33 (List.replicate 4 .no) = .wrongCount := by decide

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文
第三十六条　出租汽车乘客应当遵守下列规定：
（一）不得携带易燃、易爆、有毒等危害公共安全的物品；
（二）不得携带影响车内卫生的物品、宠物；
（三）不得向驾驶员提出违反道路交通安全管理规定的要求；
（四）文明乘车，不得乱扔废弃物，不得破坏车内设施设备；
（五）按计价器显示金额付款，并支付因运送乘客而产生的过桥、过路、停车等费用。
分项义务 · 「出租汽车乘客应当遵守下列规定：」
-/
def check_10a1aa0ae19d_36 := review .obligation 5
theorem rule_10a1aa0ae19d_36 (xs : List Item) :
    check_10a1aa0ae19d_36 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_10a1aa0ae19d_36 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_10a1aa0ae19d_36 (List.replicate 5 .yes) = .clear := by decide
example : check_10a1aa0ae19d_36 (List.replicate 5 .unknown) = .pending := by decide
example : check_10a1aa0ae19d_36 (List.replicate 4 .no) = .wrongCount := by decide

/- 《陕西省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d0b106e1
原文
第二条　本省行政区域内的劳动监察活动，适用本条例。
地域和事项 · 「本省行政区域内的劳动监察活动，适用本条例。」
-/
def domain_f5b1dab6d0c9_2 : Domain := ⟨"陕西省", "", "的劳动监察活动", false⟩
def check_f5b1dab6d0c9_2 := route domain_f5b1dab6d0c9_2
theorem rule_f5b1dab6d0c9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f5b1dab6d0c9_2 p c fact other = .included ↔ territory domain_f5b1dab6d0c9_2 p c ∧
    fact domain_f5b1dab6d0c9_2.subject = .yes ∧ (domain_f5b1dab6d0c9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f5b1dab6d0c9_2 p c fact other
example : check_f5b1dab6d0c9_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_f5b1dab6d0c9_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f5b1dab6d0c9_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d0b106e1
原文
第三十三条　劳动监察实行回避制度。
承办案件的劳动监察员有下列情形之一的，应当回避，案件当事人有权要求他们回避：
（一）系本案当事人近亲属的；
（二）本人或者其近亲属与本案有利害关系的；
（三）与本案当事人有其他关系可能影响案件公正处理的。
承办案件的劳动监察员的回避由劳动监察负责人决定，劳动监察负责人的回避由劳动保障行政部门负责人决定。
列举情形之一 · 「承办案件的劳动监察员有下列情形之一的，应当回避，案件当事人有权要求他们回避：」
-/
def check_f5b1dab6d0c9_33 := review .alternative 3
theorem rule_f5b1dab6d0c9_33 (xs : List Item) :
    check_f5b1dab6d0c9_33 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_f5b1dab6d0c9_33 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_f5b1dab6d0c9_33 (List.replicate 3 .no) = .clear := by decide
example : check_f5b1dab6d0c9_33 (List.replicate 3 .unknown) = .pending := by decide
example : check_f5b1dab6d0c9_33 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《陕西省医疗纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fd0c4b63b0a
原文
第二条　本省行政区域内医疗纠纷的处理，适用本条例。
本条例所称医疗纠纷，是指医患双方因诊断、治疗、护理等诊疗相关活动引发的争议。
地域和事项 · 「本省行政区域内医疗纠纷的处理，适用本条例。」
-/
def domain_de60116f8dbe_2 : Domain := ⟨"陕西省", "", "医疗纠纷的处理", false⟩
def check_de60116f8dbe_2 := route domain_de60116f8dbe_2
theorem rule_de60116f8dbe_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_de60116f8dbe_2 p c fact other = .included ↔ territory domain_de60116f8dbe_2 p c ∧
    fact domain_de60116f8dbe_2.subject = .yes ∧ (domain_de60116f8dbe_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_de60116f8dbe_2 p c fact other
example : check_de60116f8dbe_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_de60116f8dbe_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_de60116f8dbe_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省医疗纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fd0c4b63b0a
原文
第七条　医疗纠纷发生后，医疗机构应当采取下列措施：
（一）告知患者或者其近亲属有关解决医疗纠纷的合法途径和程序，及时解答有关问题；
（二）告知患者或者其近亲属有关病历资料查阅、复制、封存、启封以及有关现场实物封存和启封的规定；患者死亡的，应当告知其近亲属有关尸检、尸体存放和处理的规定；
（三）必要时组织专家讨论，并将讨论的意见告知患者或者其近亲属；
（四）配合卫生健康主管部门、公安机关以及相关单位做好调查取证和纠纷处理工作。
分项义务 · 「医疗纠纷发生后，医疗机构应当采取下列措施：」
-/
def check_de60116f8dbe_7 := review .obligation 4
theorem rule_de60116f8dbe_7 (xs : List Item) :
    check_de60116f8dbe_7 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_de60116f8dbe_7 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_de60116f8dbe_7 (List.replicate 4 .yes) = .clear := by decide
example : check_de60116f8dbe_7 (List.replicate 4 .unknown) = .pending := by decide
example : check_de60116f8dbe_7 (List.replicate 3 .no) = .wrongCount := by decide

/- 《陕西省华山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd24707778d
原文
第八条　华山风景名胜区总体规划应当包括下列内容：
（一）风景资源评价；
（二）生态资源和文物保护措施、重大建设项目布局、开发利用强度；
（三）风景名胜区的功能结构和空间布局；
（四）禁止开发和限制开发的范围；
（五）风景名胜区的游客容量；
（六）有关专项规划。
华山风景名胜区的详细规划应当根据核心景区和其他景区的不同要求编制，确定基础设施、旅游设施、文化设施等建设项目的选址、布局与规模，并明确建设用地范围和规划设计条件。
华山风景名胜区详细规划，应当符合华山风景名胜区总体规划。
分项义务 · 「华山风景名胜区总体规划应当包括下列内容：」
-/
def check_c4b4f35d218b_8 := review .obligation 6
theorem rule_c4b4f35d218b_8 (xs : List Item) :
    check_c4b4f35d218b_8 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c4b4f35d218b_8 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c4b4f35d218b_8 (List.replicate 6 .yes) = .clear := by decide
example : check_c4b4f35d218b_8 (List.replicate 6 .unknown) = .pending := by decide
example : check_c4b4f35d218b_8 (List.replicate 5 .no) = .wrongCount := by decide

/- 《陕西省华山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd24707778d
原文
第二十条　华山风景名胜区内禁止下列行为：
（一）乱扔废弃物，攀折林木花草，在景物或者设施上刻划、涂污；
（二）在非指定区域吸烟、用火；
（三）占道经营，圈占景点收费；
（四）开山、采石、开矿、挖砂、取土、开荒、填堵自然水系等破坏景观、植被和地形地貌的活动；
（五）修坟立碑，损害古树名木，狩猎或者捕捉野生动物；
（六）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
（七）随意倾倒、堆放、贮存固体废物和其他污染物；
（八）损害风景名胜资源的其他行为。
法律、法规另有规定的，依照其规定。
分项禁止 · 「华山风景名胜区内禁止下列行为：」
-/
def check_c4b4f35d218b_20 := review .prohibition 8
theorem rule_c4b4f35d218b_20 (xs : List Item) :
    check_c4b4f35d218b_20 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_c4b4f35d218b_20 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_c4b4f35d218b_20 (List.replicate 8 .no) = .clear := by decide
example : check_c4b4f35d218b_20 (List.replicate 8 .unknown) = .pending := by decide
example : check_c4b4f35d218b_20 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文
第十五条　申报省级历史文化名城、名镇、名村、传统村落，以及历史文化街区、历史地段，应当提交下列材料：
（一）历史沿革、地方特色和历史文化价值的说明；
（二）传统格局和历史风貌的现状；
（三）保护范围；
（四）历史文化街区、历史地段、不可移动文物、历史建筑等历史文化资源的清单；
（五）保护工作情况、目标、要求以及采取的措施。
分项义务 · 「申报省级历史文化名城、名镇、名村、传统村落，以及历史文化街区、历史地段，应当提交下列材料：」
-/
def check_d3e0ed22b841_15 := review .obligation 5
theorem rule_d3e0ed22b841_15 (xs : List Item) :
    check_d3e0ed22b841_15 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d3e0ed22b841_15 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d3e0ed22b841_15 (List.replicate 5 .yes) = .clear := by decide
example : check_d3e0ed22b841_15 (List.replicate 5 .unknown) = .pending := by decide
example : check_d3e0ed22b841_15 (List.replicate 4 .no) = .wrongCount := by decide

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文
第十九条　历史文化名城、历史文化街区、历史地段批准公布后，所在地的市、县人民政府应当组织编制保护规划；历史文化名镇、名村批准公布后，所在地县（市、区）人民政府应当组织编制保护规划；传统村落批准公布后，所在地县（市、区）人民政府可以结合实际按照国家有关规定编制保护规划。
保护规划应当自历史文化名城、名镇、名村，以及历史文化街区、历史地段批准公布之日起一年内编制完成。保护规划应当包括下列内容：
（一）保护目标、原则、历史文化价值与特色、保护内容和保护范围；
（二）保护措施、开发强度、建设控制要求和保障措施；
（三）传统格局和历史风貌保护要求；
（四）历史城区保护范围，历史文化街区、历史地段、名镇、名村、历史文化街区、历史地段的核心保护范围和建设控制地带；
（五）保护规划分期实施方案。
分项义务 · 「保护规划应当包括下列内容：」
-/
def check_d3e0ed22b841_19 := review .obligation 5
theorem rule_d3e0ed22b841_19 (xs : List Item) :
    check_d3e0ed22b841_19 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d3e0ed22b841_19 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d3e0ed22b841_19 (List.replicate 5 .yes) = .clear := by decide
example : check_d3e0ed22b841_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_d3e0ed22b841_19 (List.replicate 4 .no) = .wrongCount := by decide

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文
第二十四条　保护规划不得擅自修改。有下列情形之一，确需修改保护规划的，组织编制机关应当向原审批机关提出专题报告，经同意后，方可进行修改：
（一）新发现重要历史文化遗存，或者历史文化遗存与环境发生重大变化，经评估确需修改保护规划的；
（二）因行政区划调整确需修改保护规划的；
（三）涉及公共利益的重大工程建设确需修改保护规划的；
（四）因生态环境保护、消防安全管理确需修改保护规划的；
（五）依法应当修改保护规划的其他情形。
修改后的保护规划，应当按照原审批程序报送审批和备案。
列举情形之一 · 「有下列情形之一，确需修改保护规划的，组织编制机关应当向原审批机关提出专题报告，经同意后，方可进行修改：」
-/
def check_d3e0ed22b841_24 := review .alternative 5
theorem rule_d3e0ed22b841_24 (xs : List Item) :
    check_d3e0ed22b841_24 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_d3e0ed22b841_24 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_d3e0ed22b841_24 (List.replicate 5 .no) = .clear := by decide
example : check_d3e0ed22b841_24 (List.replicate 5 .unknown) = .pending := by decide
example : check_d3e0ed22b841_24 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文
第四十条　市、县人民政府应当对历史建筑设置保护标志，开展数字化信息采集和测绘，建立历史建筑档案。
历史建筑档案应当包括下列内容：
（一）建筑艺术特征、历史特征、建设年代及稀有程度；
（二）建筑的有关技术资料；
（三）建筑的使用现状和权属变化情况；
（四）建筑的修缮、装饰装修过程中形成的文字、图纸、图片、影像等资料；
（五）建筑的测绘信息记录和迁移、拆除或者异地重建的相关资料。
历史建筑所有权人和使用人应当配合历史建筑的建档调查、测绘工作。
分项义务 · 「历史建筑档案应当包括下列内容：」
-/
def check_d3e0ed22b841_40 := review .obligation 5
theorem rule_d3e0ed22b841_40 (xs : List Item) :
    check_d3e0ed22b841_40 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d3e0ed22b841_40 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d3e0ed22b841_40 (List.replicate 5 .yes) = .clear := by decide
example : check_d3e0ed22b841_40 (List.replicate 5 .unknown) = .pending := by decide
example : check_d3e0ed22b841_40 (List.replicate 4 .no) = .wrongCount := by decide

/- 《陕西省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f9feecae406b
原文
第四条　人大街道工委依法履行下列职责：
（一）保证宪法、法律、行政法规、地方性法规和县级以上人民代表大会及其常务委员会的决议、决定在本辖区的遵守和执行；
（二）联系辖区内的各级人民代表大会代表（以下简称人大代表），收集、反映人大代表和群众的建议、批评和意见；
（三）组织辖区内的人大代表开展视察和专题调研等活动；
（四）为由本辖区选举产生的县级人大代表出席本级人民代表大会，参加闭会期间活动，提出议案或者建议、批评和意见等提供服务保障；
（五）督促街道办事处和其他县级国家机关派驻街道工作机构，办理县级人大代表提出涉及本街道工作的建议、批评和意见；
（六）为人大代表履职提供服务，组织人大代表通过基层联系点、代表联络站等线上、线下代表履职服务平台，听取对立法、监督等工作的意见和建议；
（七）依法应当履行的其他职责。
分项义务 · 「人大街道工委依法履行下列职责：」
-/
def check_87fbb739f86f_4 := review .obligation 7
theorem rule_87fbb739f86f_4 (xs : List Item) :
    check_87fbb739f86f_4 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_87fbb739f86f_4 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_87fbb739f86f_4 (List.replicate 7 .yes) = .clear := by decide
example : check_87fbb739f86f_4 (List.replicate 7 .unknown) = .pending := by decide
example : check_87fbb739f86f_4 (List.replicate 6 .no) = .wrongCount := by decide

/- 《陕西省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9843d03512d
原文
第二条　本省行政区域内反间谍安全防范工作，适用本条例。
本条例所称反间谍安全防范工作，是指在各级党委、人民政府领导和国家安全机关协调指导下，组织动员机关、人民团体、企业事业单位、其他社会组织和公民开展防范、制止间谍行为以及其他危害国家安全行为的活动。
地域和事项 · 「本省行政区域内反间谍安全防范工作，适用本条例。」
-/
def domain_956a310048d6_2 : Domain := ⟨"陕西省", "", "反间谍安全防范工作", false⟩
def check_956a310048d6_2 := route domain_956a310048d6_2
theorem rule_956a310048d6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_956a310048d6_2 p c fact other = .included ↔ territory domain_956a310048d6_2 p c ∧
    fact domain_956a310048d6_2.subject = .yes ∧ (domain_956a310048d6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_956a310048d6_2 p c fact other
example : check_956a310048d6_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_956a310048d6_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_956a310048d6_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9843d03512d
原文
第五条　本省国家安全机关是反间谍安全防范工作的主管机关，依法履行下列职责：
（一）贯彻实施国家安全法、反间谍法等相关法律法规，组织开展反间谍安全防范法律法规和相关知识宣传教育；
（二）依法制定或者拟定反间谍安全防范工作的规范性文件；
（三）会同相关部门建立健全信息共享、情况会商、案件移送、联合执法的反间谍安全防范工作协作机制；
（四）协调指导、监督检查机关、人民团体、企业事业单位和其他社会组织履行反间谍安全防范义务；
（五）依法开展反间谍安全防范检查和检测；
（六）会同有关部门确定反间谍安全防范重点地区、重点单位，并指导开展相关工作；
（七）为有关单位开展反间谍安全防范工作提供专业支持，提出安全隐患改正建议；
（八）其他依法应当履行的反间谍安全防范职责。
网信、外事、国防科技工业、保密、发展改革、教育、科技、工业信息化、民族宗教、公安、自然资源、住房城乡建设、农业农村、商务、文化旅游、气象、测绘、金融监管等有关部门按照各自职责，依法做好反间谍安全防范相关工作。
分项义务 · 「本省国家安全机关是反间谍安全防范工作的主管机关，依法履行下列职责：」
-/
def check_956a310048d6_5 := review .obligation 8
theorem rule_956a310048d6_5 (xs : List Item) :
    check_956a310048d6_5 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_956a310048d6_5 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_956a310048d6_5 (List.replicate 8 .yes) = .clear := by decide
example : check_956a310048d6_5 (List.replicate 8 .unknown) = .pending := by decide
example : check_956a310048d6_5 (List.replicate 7 .no) = .wrongCount := by decide

/- 《陕西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9f929e0cf9
原文
第二条　本条例适用于本省行政区域内古树名木的保护和管理。
地域和事项 · 「本条例适用于本省行政区域内古树名木的保护和管理。」
-/
def domain_b81869629ec6_2 : Domain := ⟨"陕西省", "", "古树名木的保护和管理", false⟩
def check_b81869629ec6_2 := route domain_b81869629ec6_2
theorem rule_b81869629ec6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b81869629ec6_2 p c fact other = .included ↔ territory domain_b81869629ec6_2 p c ∧
    fact domain_b81869629ec6_2.subject = .yes ∧ (domain_b81869629ec6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b81869629ec6_2 p c fact other
example : check_b81869629ec6_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_b81869629ec6_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b81869629ec6_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文
第二条　本省行政区域内开展司法鉴定活动及其监督管理，适用本条例。
地域和事项 · 「本省行政区域内开展司法鉴定活动及其监督管理，适用本条例。」
-/
def domain_081fce7e2528_2 : Domain := ⟨"陕西省", "", "开展司法鉴定活动及其监督管理", false⟩
def check_081fce7e2528_2 := route domain_081fce7e2528_2
theorem rule_081fce7e2528_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_081fce7e2528_2 p c fact other = .included ↔ territory domain_081fce7e2528_2 p c ∧
    fact domain_081fce7e2528_2.subject = .yes ∧ (domain_081fce7e2528_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_081fce7e2528_2 p c fact other
example : check_081fce7e2528_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_081fce7e2528_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_081fce7e2528_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文
第十七条　司法鉴定机构从事司法鉴定业务，应当遵守下列规定：
（一）建立健全执业、收费、公示、鉴定材料、业务档案、财务、投诉处理等管理制度；
（二）在登记的业务范围内接受司法鉴定委托，指派司法鉴定人并组织实施司法鉴定，按照规定或者约定的时限完成司法鉴定；
（三）拒绝不合法、不具备司法鉴定条件或者超出登记执业范围的司法鉴定委托；
（四）管理本机构人员，监督司法鉴定人执业活动；
（五）为鉴定人执业活动提供必要的条件和物质保障；
（六）依法开展司法鉴定法律援助；
（七）组织本机构人员的业务培训；
（八）接受司法行政部门的监督检查，按要求提供有关材料；
（九）协助、配合司法行政部门和有关部门调查、处理涉及本机构的举报、投诉；
（十）法律、法规规定的其他职责。
分项义务 · 「司法鉴定机构从事司法鉴定业务，应当遵守下列规定：」
-/
def check_081fce7e2528_17 := review .obligation 10
theorem rule_081fce7e2528_17 (xs : List Item) :
    check_081fce7e2528_17 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_081fce7e2528_17 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_081fce7e2528_17 (List.replicate 10 .yes) = .clear := by decide
example : check_081fce7e2528_17 (List.replicate 10 .unknown) = .pending := by decide
example : check_081fce7e2528_17 (List.replicate 9 .no) = .wrongCount := by decide

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文
第二十五条　司法鉴定委托书应当载明下列事项：
（一）委托人和司法鉴定机构基本情况；
（二）委托鉴定的事项、用途、要求和时限；
（三）鉴定事项所涉及案件的情况、是否属于重新鉴定；
（四）委托人提供的鉴定材料目录和数量以及退还、检材损耗的处理以及是否需要到场见证的情形；
（五）鉴定费用及收取方式；
（六）司法鉴定风险提示；
（七）需要载明的其他事项。
司法鉴定过程中需要变更委托内容的，应当由双方书面协商确定。
分项义务 · 「司法鉴定委托书应当载明下列事项：」
-/
def check_081fce7e2528_25 := review .obligation 7
theorem rule_081fce7e2528_25 (xs : List Item) :
    check_081fce7e2528_25 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_081fce7e2528_25 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_081fce7e2528_25 (List.replicate 7 .yes) = .clear := by decide
example : check_081fce7e2528_25 (List.replicate 7 .unknown) = .pending := by decide
example : check_081fce7e2528_25 (List.replicate 6 .no) = .wrongCount := by decide

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文
第二十七条　司法鉴定人有下列情形之一的，应当自行回避，委托人或者利害关系人有权要求其回避：
（一）是案件当事人或者当事人、诉讼代理人的近亲属；
（二）与案件有利害关系；
（三）担任过案件的证人、辩护人或者诉讼代理人的；
（四）与案件当事人有其他关系，可能影响司法鉴定意见公正的；
（五）曾经参加过同一案件鉴定事项鉴定的，或者曾经作为专家提供过咨询意见的，或者曾被聘请为有专门知识的人参与过同一案件鉴定事项法庭质证的。
司法鉴定人自行提出回避的，由其所属的司法鉴定机构决定。委托人或者利害关系人要求司法鉴定人回避的，可以向该司法鉴定人所属的司法鉴定机构提出，由司法鉴定机构决定。
司法鉴定机构负责人有第一款规定情形之一的，委托人应当另行选择司法鉴定机构进行鉴定。
列举情形之一 · 「司法鉴定人有下列情形之一的，应当自行回避，委托人或者利害关系人有权要求其回避：」
-/
def check_081fce7e2528_27 := review .alternative 5
theorem rule_081fce7e2528_27 (xs : List Item) :
    check_081fce7e2528_27 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_081fce7e2528_27 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_081fce7e2528_27 (List.replicate 5 .no) = .clear := by decide
example : check_081fce7e2528_27 (List.replicate 5 .unknown) = .pending := by decide
example : check_081fce7e2528_27 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文
第三十条　有下列情形之一的，司法鉴定机构可以根据委托人的要求补充鉴定：
（一）原鉴定事项有遗漏的；
（二）提供新的鉴定材料的；
（三）其他需要补充鉴定的情形。
补充鉴定是原委托鉴定的组成部分，应当由原司法鉴定人进行。
列举情形之一 · 「有下列情形之一的，司法鉴定机构可以根据委托人的要求补充鉴定：」
-/
def check_081fce7e2528_30 := review .alternative 3
theorem rule_081fce7e2528_30 (xs : List Item) :
    check_081fce7e2528_30 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_081fce7e2528_30 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_081fce7e2528_30 (List.replicate 3 .no) = .clear := by decide
example : check_081fce7e2528_30 (List.replicate 3 .unknown) = .pending := by decide
example : check_081fce7e2528_30 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文
第三十一条　鉴定过程中有下列情形之一的，司法鉴定机构可以终止鉴定：
（一）发现有本条例第二十六条第二项至第七项规定情形的；
（二）鉴定材料发生耗损，委托人不能补充提供的；
（三）委托人拒不履行司法鉴定委托书规定的义务、被鉴定人拒不配合或者鉴定活动受到严重干扰，致使鉴定无法继续进行的；
（四）委托人主动撤销鉴定委托，或者委托人、诉讼当事人拒绝支付鉴定费用的；
（五）因不可抗力致使鉴定无法继续进行的；
（六）其他需要终止鉴定的情形。
终止鉴定的，司法鉴定机构应当书面通知委托人，说明理由并退还鉴定材料。
列举情形之一 · 「鉴定过程中有下列情形之一的，司法鉴定机构可以终止鉴定：」
-/
def check_081fce7e2528_31 := review .alternative 6
theorem rule_081fce7e2528_31 (xs : List Item) :
    check_081fce7e2528_31 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_081fce7e2528_31 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_081fce7e2528_31 (List.replicate 6 .no) = .clear := by decide
example : check_081fce7e2528_31 (List.replicate 6 .unknown) = .pending := by decide
example : check_081fce7e2528_31 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《陕西省哲学社会科学发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a773446fb1f37
原文
第二条　本省行政区域内哲学社会科学发展促进工作及其相关活动，适用本条例。
地域和事项 · 「本省行政区域内哲学社会科学发展促进工作及其相关活动，适用本条例。」
-/
def domain_e73d1826ba70_2 : Domain := ⟨"陕西省", "", "哲学社会科学发展促进工作及其相关活动", false⟩
def check_e73d1826ba70_2 := route domain_e73d1826ba70_2
theorem rule_e73d1826ba70_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e73d1826ba70_2 p c fact other = .included ↔ territory domain_e73d1826ba70_2 p c ∧
    fact domain_e73d1826ba70_2.subject = .yes ∧ (domain_e73d1826ba70_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e73d1826ba70_2 p c fact other
example : check_e73d1826ba70_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_e73d1826ba70_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e73d1826ba70_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文
第二条　本省行政区域内地下水的调查与规划、利用与保护、监测和监督管理活动，适用本条例。
本条例所称地下水，是指赋存于地表以下的水体。
地域和事项 · 「本省行政区域内地下水的调查与规划、利用与保护、监测和监督管理活动，适用本条例。」
-/
def domain_5cbe3c1717c0_2 : Domain := ⟨"陕西省", "", "地下水的调查与规划、利用与保护、监测和监督管理活动", false⟩
def check_5cbe3c1717c0_2 := route domain_5cbe3c1717c0_2
theorem rule_5cbe3c1717c0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5cbe3c1717c0_2 p c fact other = .included ↔ territory domain_5cbe3c1717c0_2 p c ∧
    fact domain_5cbe3c1717c0_2.subject = .yes ∧ (domain_5cbe3c1717c0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5cbe3c1717c0_2 p c fact other
example : check_5cbe3c1717c0_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_5cbe3c1717c0_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5cbe3c1717c0_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文
第十四条　地方金融组织开展营销宣传应当遵守有关法律、法规的规定，对可能存在的风险以及责任应当合理提示或者警示，不得有下列行为：
（一）虚假或者误导性陈述；
（二）对投资收益或者投资效果作出保证性承诺；
（三）明示或者暗示保本、保收益或者无风险；
（四）超越核准的业务范围开展金融营销宣传；
（五）法律、行政法规和国家禁止的其他行为。
地方金融监督管理、市场监督管理、网络信息监督管理等部门按照国家有关规定加强对地方金融组织营销宣传、金融信息发布等事项的监督检查和协作配合。
分项禁止 · 「地方金融组织开展营销宣传应当遵守有关法律、法规的规定，对可能存在的风险以及责任应当合理提示或者警示，不得有下列行为：」
-/
def check_7c3dff007c0a_14 := review .prohibition 5
theorem rule_7c3dff007c0a_14 (xs : List Item) :
    check_7c3dff007c0a_14 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_7c3dff007c0a_14 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_7c3dff007c0a_14 (List.replicate 5 .no) = .clear := by decide
example : check_7c3dff007c0a_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_7c3dff007c0a_14 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《陕西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5084e9f15d5
原文
第二条　本条例适用于本省行政区域内地质灾害的防治规划、预防、应急、治理和避灾搬迁及其相关活动。
本条例所称地质灾害，是指自然因素或者人为活动引发的危害人民生命和财产安全的山体崩塌、滑坡、泥石流、地面塌陷、地裂缝、地面沉降等与地质作用有关的灾害。
地质灾害的险情、灾情等级分为小型、中型、大型、特大型，具体划分标准按照国家有关规定执行。
对煤炭等矿产资源勘查开采等活动造成矿区地质灾害的防治，按照国家和本省有关规定执行。
地域和事项 · 「本条例适用于本省行政区域内地质灾害的防治规划、预防、应急、治理和避灾搬迁及其相关活动。」
-/
def domain_370b732889c7_2 : Domain := ⟨"陕西省", "", "地质灾害的防治规划、预防、应急、治理和避灾搬迁及其相关活动", false⟩
def check_370b732889c7_2 := route domain_370b732889c7_2
theorem rule_370b732889c7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_370b732889c7_2 p c fact other = .included ↔ territory domain_370b732889c7_2 p c ∧
    fact domain_370b732889c7_2.subject = .yes ∧ (domain_370b732889c7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_370b732889c7_2 p c fact other
example : check_370b732889c7_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_370b732889c7_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_370b732889c7_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省城乡供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d216ba118d
原文
第二条　本条例适用于本省行政区域内的城乡供水用水及其管理活动。
地域和事项 · 「本条例适用于本省行政区域内的城乡供水用水及其管理活动。」
-/
def domain_d676c5667999_2 : Domain := ⟨"陕西省", "", "的城乡供水用水及其管理活动", false⟩
def check_d676c5667999_2 := route domain_d676c5667999_2
theorem rule_d676c5667999_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d676c5667999_2 p c fact other = .included ↔ territory domain_d676c5667999_2 p c ∧
    fact domain_d676c5667999_2.subject = .yes ∧ (domain_d676c5667999_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d676c5667999_2 p c fact other
example : check_d676c5667999_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_d676c5667999_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d676c5667999_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省城乡供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d216ba118d
原文
第三十二条　供水单位应当履行下列义务：
（一）供水应当符合国家规定的压力和水质标准，保障安全正常供水；
（二）依照价格行政主管部门批准的水价标准计量收费；
（三）定期检查、维护供水设施；
（四）设立供水事故抢修电话，并向社会公布；
（五）接受供水行政主管部门及卫生、环境保护、价格、质量技术监督等有关部门的监督检查。
乡村集中供水为村民集体兴办自用的，参照前款执行。
分项义务 · 「供水单位应当履行下列义务：」
-/
def check_d676c5667999_32 := review .obligation 5
theorem rule_d676c5667999_32 (xs : List Item) :
    check_d676c5667999_32 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d676c5667999_32 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d676c5667999_32 (List.replicate 5 .yes) = .clear := by decide
example : check_d676c5667999_32 (List.replicate 5 .unknown) = .pending := by decide
example : check_d676c5667999_32 (List.replicate 4 .no) = .wrongCount := by decide

/- 《陕西省城乡供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d216ba118d
原文
第三十三条　用水户应当履行下列义务：
（一）按时交纳水费，不得拖欠或者拒付；
（二）不得擅自改变用水性质；
（三）不得盗用或者擅自向其他单位和个人转供用水；
（四）不得在公共供水管道上直接装泵抽水；
（五）变更或者终止用水，应当到供水单位办理相关手续。
分项义务 · 「用水户应当履行下列义务：」
-/
def check_d676c5667999_33 := review .obligation 5
theorem rule_d676c5667999_33 (xs : List Item) :
    check_d676c5667999_33 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d676c5667999_33 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d676c5667999_33 (List.replicate 5 .yes) = .clear := by decide
example : check_d676c5667999_33 (List.replicate 5 .unknown) = .pending := by decide
example : check_d676c5667999_33 (List.replicate 4 .no) = .wrongCount := by decide

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文
第三十六条　建设用地规划许可证应当包括下列内容：
（一）地块的位置、使用性质、用地范围、退让道路红线；
（二）土地使用强度，主要包括容积率、建筑密度和建筑高度；
（三）核定绿地、市政设施与公共服务设施的配置、交通出入口方位、日照间距、机动车停放车位、车库和物业服务用房等要求；
（四）房地产开发项目中的保障性住房建设要求；
（五）法律、法规、规章规定的其他事项和有关规范、标准的强制性内容。
分项义务 · 「建设用地规划许可证应当包括下列内容：」
-/
def check_ec7ce2025d74_36 := review .obligation 5
theorem rule_ec7ce2025d74_36 (xs : List Item) :
    check_ec7ce2025d74_36 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ec7ce2025d74_36 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ec7ce2025d74_36 (List.replicate 5 .yes) = .clear := by decide
example : check_ec7ce2025d74_36 (List.replicate 5 .unknown) = .pending := by decide
example : check_ec7ce2025d74_36 (List.replicate 4 .no) = .wrongCount := by decide

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文
第三十八条　在城市、镇规划区内建设建筑物、构筑物、道路、管线和其他工程的，建设单位或者个人应当向设区的市、县（市）城乡规划主管部门申请办理建设工程规划许可证。
申请办理建设工程规划许可证应当提交下列材料：
（一）申请书；
（二）建设用地规划许可证及其附属要求的材料；
（三）土地使用权属证明；
（四）建设工程设计方案；
（五）法律、法规和规章规定的其他材料。
建设工程需要编制修建性详细规划的，建设单位或者个人还应当提交修建性详细规划。
建设用地规划许可制度实施前已经取得土地使用权的建设单位或者个人，申请办理建设工程规划许可证时，不须提交建设用地规划许可证及其附属要求的材料。
分项义务 · 「申请办理建设工程规划许可证应当提交下列材料：」
-/
def check_ec7ce2025d74_38 := review .obligation 5
theorem rule_ec7ce2025d74_38 (xs : List Item) :
    check_ec7ce2025d74_38 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ec7ce2025d74_38 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ec7ce2025d74_38 (List.replicate 5 .yes) = .clear := by decide
example : check_ec7ce2025d74_38 (List.replicate 5 .unknown) = .pending := by decide
example : check_ec7ce2025d74_38 (List.replicate 4 .no) = .wrongCount := by decide

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文
第四十条　地下管线产权、管理单位对所属地下管线的安全运行负责，具体履行下列职责：
（一）按照有关规定和标准设置安全技术防范设施，定期进行运行状态评估，严格执行安全技术规程；
（二）建立地下管线巡护制度，开展日常巡护和定期维护，做好巡查和维护记录；
（三）对输送有毒有害、易燃易爆等物质以及可能产生其他危险情形的地下管线所涉及区段和场所，进行重点监测，保证管线及其附属设施安全运行；
（四）定期开展应急演练；
（五）发生地下管线事故后，按照预案组织实施抢修，并向有关行政主管部门和行业管理部门报告；
（六）建立地下管线信息档案制度，配合做好地下管线专项普查工作；
（七）法律、法规规定的其他职责。
分项义务 · 「地下管线产权、管理单位对所属地下管线的安全运行负责，具体履行下列职责：」
-/
def check_9243aba48f93_40 := review .obligation 7
theorem rule_9243aba48f93_40 (xs : List Item) :
    check_9243aba48f93_40 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_9243aba48f93_40 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_9243aba48f93_40 (List.replicate 7 .yes) = .clear := by decide
example : check_9243aba48f93_40 (List.replicate 7 .unknown) = .pending := by decide
example : check_9243aba48f93_40 (List.replicate 6 .no) = .wrongCount := by decide

/- 《陕西省城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500e50dd0c04
原文
第二条　本省行政区域内的城市建成区以及设区的市、县（市、区）人民政府确定实行城镇化管理的其他区域的城市管理综合执法及监督管理活动，适用本条例。
本条例所称城市管理综合执法，是指城市管理综合执法部门依法集中行使相关行政主管部门在城市管理领域的行政处罚权及采取相关的行政强制措施的行为。
地域和事项 · 「本省行政区域内的城市建成区以及设区的市、县（市、区）人民政府确定实行城镇化管理的其他区域的城市管理综合执法及监督管理活动，适用本条例。」
-/
def domain_472d861e4bd9_2 : Domain := ⟨"陕西省", "", "的城市建成区以及设区的市、县（市、区）人民政府确定实行城镇化管理的其他区域的城市管理综合执法及监督管理活动", false⟩
def check_472d861e4bd9_2 := route domain_472d861e4bd9_2
theorem rule_472d861e4bd9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_472d861e4bd9_2 p c fact other = .included ↔ territory domain_472d861e4bd9_2 p c ∧
    fact domain_472d861e4bd9_2.subject = .yes ∧ (domain_472d861e4bd9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_472d861e4bd9_2 p c fact other
example : check_472d861e4bd9_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_472d861e4bd9_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_472d861e4bd9_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文
第十八条　企业和城镇个体劳动者有下列情形之一的，可以向当地劳动行政部门申请缓缴基本养老保险费：
（一）企业经营困难，连续三个月未发给职工工资（含生活费）的；
（二）企业濒临破产，在法定整顿期限内的；
（三）企业因自然灾害造成严重损失，无法正常生产经营，处于停产期间的；
（四）城镇个体劳动者经县级以上人民政府工商行政管理部门核准办理歇业手续的。
经劳动行政部门核准缓缴基本养老保险费的，在缓缴期内免缴滞纳金。缓缴期满后，应当如数补缴缓缴的基本养老保险费及利息。
列举情形之一 · 「企业和城镇个体劳动者有下列情形之一的，可以向当地劳动行政部门申请缓缴基本养老保险费：」
-/
def check_2445d4f8a228_18 := review .alternative 4
theorem rule_2445d4f8a228_18 (xs : List Item) :
    check_2445d4f8a228_18 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_2445d4f8a228_18 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_2445d4f8a228_18 (List.replicate 4 .no) = .clear := by decide
example : check_2445d4f8a228_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_2445d4f8a228_18 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
原文
第二条　本省行政区域内大数据的基础设施建设、资源管理、开发应用、产业发展、安全保障等相关活动，适用本条例。
本条例所称大数据，是指以容量大、类型多、存取速度快、应用价值高为主要特征的数据集合，以及对数据集合开发利用形成的新技术和新业态。
地域和事项 · 「本省行政区域内大数据的基础设施建设、资源管理、开发应用、产业发展、安全保障等相关活动，适用本条例。」
-/
def domain_81c10b79a073_2 : Domain := ⟨"陕西省", "", "大数据的基础设施建设、资源管理、开发应用、产业发展、安全保障等相关活动", false⟩
def check_81c10b79a073_2 := route domain_81c10b79a073_2
theorem rule_81c10b79a073_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_81c10b79a073_2 p c fact other = .included ↔ territory domain_81c10b79a073_2 p c ∧
    fact domain_81c10b79a073_2.subject = .yes ∧ (domain_81c10b79a073_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_81c10b79a073_2 p c fact other
example : check_81c10b79a073_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_81c10b79a073_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_81c10b79a073_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文
第二条　本条例适用于本省行政区域内的大气污染防治活动。
地域和事项 · 「本条例适用于本省行政区域内的大气污染防治活动。」
-/
def domain_580eaeaf8397_2 : Domain := ⟨"陕西省", "", "的大气污染防治活动", false⟩
def check_580eaeaf8397_2 := route domain_580eaeaf8397_2
theorem rule_580eaeaf8397_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_580eaeaf8397_2 p c fact other = .included ↔ territory domain_580eaeaf8397_2 p c ∧
    fact domain_580eaeaf8397_2.subject = .yes ∧ (domain_580eaeaf8397_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_580eaeaf8397_2 p c fact other
example : check_580eaeaf8397_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_580eaeaf8397_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_580eaeaf8397_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省天然林保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e48f017fa6c6848f062c
原文
第二条　本省行政区域内的天然林保护修复及其监督管理，适用本条例。
本条例所称天然林，是指天然起源的森林，包括原始林、次生林及其林地。
人工林中的公益林保护修复适用本条例。
地域和事项 · 「本省行政区域内的天然林保护修复及其监督管理，适用本条例。」
-/
def domain_06f6b2a2872b_2 : Domain := ⟨"陕西省", "", "的天然林保护修复及其监督管理", false⟩
def check_06f6b2a2872b_2 := route domain_06f6b2a2872b_2
theorem rule_06f6b2a2872b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_06f6b2a2872b_2 p c fact other = .included ↔ territory domain_06f6b2a2872b_2 p c ∧
    fact domain_06f6b2a2872b_2.subject = .yes ∧ (domain_06f6b2a2872b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_06f6b2a2872b_2 p c fact other
example : check_06f6b2a2872b_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_06f6b2a2872b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_06f6b2a2872b_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省天然林保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e48f017fa6c6848f062c
原文
第三十一条　天然林管护人员应当履行下列职责：
（一）宣传相关法律、法规和政策；
（二）制止破坏天然林资源的行为并及时向相关部门报告；
（三）负责森林防火巡查，制止天然林保护范围内违法用火，协助做好重点防火对象的登记和监控，发现火情及时采取有效控制措施并报告有关情况；
（四）及时发现和报告林业有害生物发生情况；
（五）协助开展造林、封育、抚育、改造和林业有害生物防治等工作；
（六）阻止牲畜进入管护责任区毁坏林木及幼林；
（七）及时报告山体滑坡、泥石流、冰雪灾害等对天然林资源的危害情况；
（八）做好天然林保护设备设施，界桩、标牌的管护；
（九）天然林保护修复的其他职责。
分项义务 · 「天然林管护人员应当履行下列职责：」
-/
def check_06f6b2a2872b_31 := review .obligation 9
theorem rule_06f6b2a2872b_31 (xs : List Item) :
    check_06f6b2a2872b_31 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_06f6b2a2872b_31 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_06f6b2a2872b_31 (List.replicate 9 .yes) = .clear := by decide
example : check_06f6b2a2872b_31 (List.replicate 9 .unknown) = .pending := by decide
example : check_06f6b2a2872b_31 (List.replicate 8 .no) = .wrongCount := by decide

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文
第三十七条　承担安全评价、认证、检测、检验职责的机构应当具备国家规定的资质条件，建立并实施服务公开和报告公开制度，严格遵守相关标准和规范开展执业活动，出具的安全评价、认证、检测、检验结果应当客观公正，并不得有下列行为：
（一）超出许可业务范围从事安全技术、管理服务；
（二）出具失实或者虚假报告；
（三）出租、出借资质，或者将资质提供给他人挂靠使用；
（四）违法更改或者简化安全评价、认证、检测、检验程序和内容；
（五）法律、法规规定的其他禁止行为。
按照规定需要到现场进行勘验和检测检验的，安全评价、认证、检测、检验机构应当如实记录现场工作情况，并附具相关证明材料。
生产经营单位对安全评价检测检验机构提出的事故预防、隐患整改意见，应当及时落实。
分项禁止 · 「承担安全评价、认证、检测、检验职责的机构应当具备国家规定的资质条件，建立并实施服务公开和报告公开制度，严格遵守相关标准和规范开展执业活动，出具的安全评价、认证、检测、检验结果应当客观公正，并不得有下列行为：」
-/
def check_a97f9804cb12_37 := review .prohibition 5
theorem rule_a97f9804cb12_37 (xs : List Item) :
    check_a97f9804cb12_37 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_a97f9804cb12_37 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_a97f9804cb12_37 (List.replicate 5 .no) = .clear := by decide
example : check_a97f9804cb12_37 (List.replicate 5 .unknown) = .pending := by decide
example : check_a97f9804cb12_37 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文
第四十四条　负有安全生产监督管理职责的部门应当按照分类分级监督管理的要求，制定安全生产年度监督检查计划，依法对生产经营单位进行监督检查，履行下列职责：
（一）进入生产经营单位进行检查，调阅有关资料，向有关单位和人员了解情况；
（二）对检查中发现的安全生产违法行为，当场予以纠正或者要求限期改正；对依法应当给予行政处罚的行为，依照本条例和其他有关法律、法规的规定作出行政处罚决定；
（三）对生产经营单位有关全员安全生产责任制、事故隐患排查治理以及重大危险源辨识、评估、监控等制度的建立落实情况进行指导和监督检查；
（四）根据检查情况分析生产经营单位的安全生产形势，制定并落实有针对性的监督管理措施；
（五）执行重大事故隐患挂牌督办制度，督促生产经营单位及时消除重大事故隐患；
（六）按照规定报告事故情况，依法组织或者参与由本级人民政府负责的事故调查处理，指导、协调有关应急救援工作，协助做好事故善后工作，督促落实事故处理的有关决定；
（七）对矿山、金属冶炼和用于生产、储存危险物品的建设单位组织的安全设施竣工验收活动和验收结果实施监督核查；
（八）法律、法规规定的其他安全生产监督管理职责。
对于涉及多个行业、领域的生产经营单位，负有安全生产监督管理职责的部门应当互相配合，组织开展联合检查，避免重复检查。
负有安全生产监督管理职责的部门可以聘请专业技术检查员或者邀请专业技术人员和专家参与安全生产监督检查、生产安全事故调查等工作。
分项义务 · 「负有安全生产监督管理职责的部门应当按照分类分级监督管理的要求，制定安全生产年度监督检查计划，依法对生产经营单位进行监督检查，履行下列职责：」
-/
def check_a97f9804cb12_44 := review .obligation 8
theorem rule_a97f9804cb12_44 (xs : List Item) :
    check_a97f9804cb12_44 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_a97f9804cb12_44 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_a97f9804cb12_44 (List.replicate 8 .yes) = .clear := by decide
example : check_a97f9804cb12_44 (List.replicate 8 .unknown) = .pending := by decide
example : check_a97f9804cb12_44 (List.replicate 7 .no) = .wrongCount := by decide

/- 《陕西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d12407c89
原文
第二条　本条例适用于本省行政区域内的宗教事务及其管理活动。
本条例所称宗教，是指佛教、道教、伊斯兰教、天主教和基督教。
地域和事项 · 「本条例适用于本省行政区域内的宗教事务及其管理活动。」
-/
def domain_c35710361adb_2 : Domain := ⟨"陕西省", "", "的宗教事务及其管理活动", false⟩
def check_c35710361adb_2 := route domain_c35710361adb_2
theorem rule_c35710361adb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c35710361adb_2 p c fact other = .included ↔ territory domain_c35710361adb_2 p c ∧
    fact domain_c35710361adb_2.subject = .yes ∧ (domain_c35710361adb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c35710361adb_2 p c fact other
example : check_c35710361adb_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_c35710361adb_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c35710361adb_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9cfc8f2e20
原文
第二条　本办法适用于本省行政区域内的义务教育及其相关活动。
地域和事项 · 「本办法适用于本省行政区域内的义务教育及其相关活动。」
-/
def domain_d267e6151080_2 : Domain := ⟨"陕西省", "", "的义务教育及其相关活动", false⟩
def check_d267e6151080_2 := route domain_d267e6151080_2
theorem rule_d267e6151080_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d267e6151080_2 p c fact other = .included ↔ territory domain_d267e6151080_2 p c ∧
    fact domain_d267e6151080_2.subject = .yes ∧ (domain_d267e6151080_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d267e6151080_2 p c fact other
example : check_d267e6151080_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_d267e6151080_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d267e6151080_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54a8366a3c09
原文
第二条　本省行政区域内的农村土地承包经营及承包经营管理，适用本办法。
本办法所称农村土地，是指农民集体所有和国家所有依法由农民集体使用的耕地、林地、草地以及其他依法用于农业的土地。
地域和事项 · 「本省行政区域内的农村土地承包经营及承包经营管理，适用本办法。」
-/
def domain_f9e96bf302b1_2 : Domain := ⟨"陕西省", "", "的农村土地承包经营及承包经营管理", false⟩
def check_f9e96bf302b1_2 := route domain_f9e96bf302b1_2
theorem rule_f9e96bf302b1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f9e96bf302b1_2 p c fact other = .included ↔ territory domain_f9e96bf302b1_2 p c ∧
    fact domain_f9e96bf302b1_2.subject = .yes ∧ (domain_f9e96bf302b1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f9e96bf302b1_2 p c fact other
example : check_f9e96bf302b1_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_f9e96bf302b1_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f9e96bf302b1_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文
第五条　农民专业合作社应当遵循下列原则：
（一）成员以农民为主体；
（二）以服务成员为宗旨，谋求全体成员的共同利益；
（三）入社自愿、退社自由；
（四）成员地位平等，实行民主管理；
（五）盈余主要按照成员与农民专业合作社的交易量（额）比例返还。
分项义务 · 「农民专业合作社应当遵循下列原则：」
-/
def check_b9076149f48b_5 := review .obligation 5
theorem rule_b9076149f48b_5 (xs : List Item) :
    check_b9076149f48b_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b9076149f48b_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b9076149f48b_5 (List.replicate 5 .yes) = .clear := by decide
example : check_b9076149f48b_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_b9076149f48b_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《陕西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd2238d66f74
原文
第五条　县级以上人民政府负责妇女儿童工作的机构，负责组织、协调、指导、督促有关部门做好妇女权益保障工作，并履行下列职责：
（一）组织宣传男女平等基本国策以及保障妇女权益的法律、法规和政策；
（二）参与制定或者制定涉及妇女权益重大问题的地方性法规、政府规章或者其他规范性文件，协调推动保障妇女合法权益的法律、法规、政府规章和其他规范性文件的贯彻实施；
（三）组织制定并实施妇女发展规划；
（四）调查研究本行政区域涉及妇女权益的突出问题，向有关机关提出意见、建议；
（五）督促有关部门依法查处侵害妇女权益的行为；
（六）其他与妇女权益保障相关工作。
县级以上人民政府有关部门在各自职责范围内，做好妇女权益保障工作。
分项义务 · 「县级以上人民政府负责妇女儿童工作的机构，负责组织、协调、指导、督促有关部门做好妇女权益保障工作，并履行下列职责：」
-/
def check_14f4b20b85f3_5 := review .obligation 6
theorem rule_14f4b20b85f3_5 (xs : List Item) :
    check_14f4b20b85f3_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_14f4b20b85f3_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_14f4b20b85f3_5 (List.replicate 6 .yes) = .clear := by decide
example : check_14f4b20b85f3_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_14f4b20b85f3_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《陕西省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49fb0473dbf
原文
第二条　本省行政区域内家庭教育的实施、支持、指导、服务等活动，适用本办法。
本办法所称家庭教育，是指父母或者其他监护人为促进未成年人全面健康成长，对其实施的道德品质、身体素质、心理健康、生活技能、文化修养、行为习惯等方面的培育、引导和影响。
地域和事项 · 「本省行政区域内家庭教育的实施、支持、指导、服务等活动，适用本办法。」
-/
def domain_46d9e6c60d7d_2 : Domain := ⟨"陕西省", "", "家庭教育的实施、支持、指导、服务等活动", false⟩
def check_46d9e6c60d7d_2 := route domain_46d9e6c60d7d_2
theorem rule_46d9e6c60d7d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_46d9e6c60d7d_2 p c fact other = .included ↔ territory domain_46d9e6c60d7d_2 p c ∧
    fact domain_46d9e6c60d7d_2.subject = .yes ∧ (domain_46d9e6c60d7d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_46d9e6c60d7d_2 p c fact other
example : check_46d9e6c60d7d_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_46d9e6c60d7d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_46d9e6c60d7d_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844caa00435
原文
第二条　本办法适用于本省行政区域内归侨、侨眷的权益保护。
地域和事项 · 「本办法适用于本省行政区域内归侨、侨眷的权益保护。」
-/
def domain_00cac4a9806e_2 : Domain := ⟨"陕西省", "", "归侨、侨眷的权益保护", false⟩
def check_00cac4a9806e_2 := route domain_00cac4a9806e_2
theorem rule_00cac4a9806e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_00cac4a9806e_2 p c fact other = .included ↔ territory domain_00cac4a9806e_2 p c ∧
    fact domain_00cac4a9806e_2.subject = .yes ∧ (domain_00cac4a9806e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_00cac4a9806e_2 p c fact other
example : check_00cac4a9806e_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_00cac4a9806e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_00cac4a9806e_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文
第二条　本办法适用于本省行政区域内的招标投标活动。
地域和事项 · 「本办法适用于本省行政区域内的招标投标活动。」
-/
def domain_cea0dbc5abea_2 : Domain := ⟨"陕西省", "", "的招标投标活动", false⟩
def check_cea0dbc5abea_2 := route domain_cea0dbc5abea_2
theorem rule_cea0dbc5abea_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cea0dbc5abea_2 p c fact other = .included ↔ territory domain_cea0dbc5abea_2 p c ∧
    fact domain_cea0dbc5abea_2.subject = .yes ∧ (domain_cea0dbc5abea_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cea0dbc5abea_2 p c fact other
example : check_cea0dbc5abea_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_cea0dbc5abea_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cea0dbc5abea_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283606d275ec
原文
第二条　本办法适用于本省行政区域内在各级各类学校和其他教育机构中专门从事教育教学工作的教师。
地域和事项 · 「本办法适用于本省行政区域内在各级各类学校和其他教育机构中专门从事教育教学工作的教师。」
-/
def domain_e0bc554e1d1d_2 : Domain := ⟨"陕西省", "", "在各级各类学校和其他教育机构中专门从事教育教学工作的教师", false⟩
def check_e0bc554e1d1d_2 := route domain_e0bc554e1d1d_2
theorem rule_e0bc554e1d1d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e0bc554e1d1d_2 p c fact other = .included ↔ territory domain_e0bc554e1d1d_2 p c ∧
    fact domain_e0bc554e1d1d_2.subject = .yes ∧ (domain_e0bc554e1d1d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e0bc554e1d1d_2 p c fact other
example : check_e0bc554e1d1d_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_e0bc554e1d1d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e0bc554e1d1d_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283606d275ec
原文
第十条　有下列情形之一的，由教师资格认定部门或者认定学校撤销其教师资格，注销其教师资格证书：
（一）弄虚作假、骗取教师资格的；
（二）受到劳动教养处罚的；
（三）受到开除教师职务处分的；
（四）有其他应予撤销教师资格行为的。
被撤销教师资格的，自撤销之日起五年内不得申请教师资格。
列举情形之一 · 「有下列情形之一的，由教师资格认定部门或者认定学校撤销其教师资格，注销其教师资格证书：」
-/
def check_e0bc554e1d1d_10 := review .alternative 4
theorem rule_e0bc554e1d1d_10 (xs : List Item) :
    check_e0bc554e1d1d_10 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_e0bc554e1d1d_10 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_e0bc554e1d1d_10 (List.replicate 4 .no) = .clear := by decide
example : check_e0bc554e1d1d_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_e0bc554e1d1d_10 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文
第二十一条　学校、幼儿园和托育机构及其教职员工应当遵守法律、法规和职业道德规范，尊重未成年人的人格尊严，不得实施下列行为：
（一）对未成年人实施恐吓、侮辱、歧视、体罚、变相体罚或者其他侵犯人身权利的行为；
（二）指派未成年人对其他未成年人实施教育惩戒；
（三）违反国家规定向未成年人收取费用；
（四）安排未成年人参加商业性活动或者与其年龄、身心健康不相适应的其他活动；
（五）其他侵害未成年人合法权益的行为。
分项禁止 · 「学校、幼儿园和托育机构及其教职员工应当遵守法律、法规和职业道德规范，尊重未成年人的人格尊严，不得实施下列行为：」
-/
def check_22c5cd8c48b6_21 := review .prohibition 5
theorem rule_22c5cd8c48b6_21 (xs : List Item) :
    check_22c5cd8c48b6_21 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_22c5cd8c48b6_21 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_22c5cd8c48b6_21 (List.replicate 5 .no) = .clear := by decide
example : check_22c5cd8c48b6_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_22c5cd8c48b6_21 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《陕西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a342a2b7d5136
原文
第三十一条　县级以上卫生健康主管部门履行下列监督管理职责：
（一）制定并组织实施本地区母婴保健工作发展规划和计划；
（二）对《母婴保健法》及本办法的执行情况进行监督检查；
（三）制定母婴保健工作规范和技术管理措施；
（四）对母婴保健服务机构进行考核、发证；
（五）对从事母婴保健技术服务的人员进行培训、考核，并按规定颁发母婴保健技术考核合格证书或者在《医师执业证书》上加注母婴保健技术考核合格及技术类别；
（六）组织开展母婴保健的科学研究，推广科技成果，普及母婴保健科学知识。
分项义务 · 「县级以上卫生健康主管部门履行下列监督管理职责：」
-/
def check_9bcc500c60e1_31 := review .obligation 6
theorem rule_9bcc500c60e1_31 (xs : List Item) :
    check_9bcc500c60e1_31 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_9bcc500c60e1_31 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_9bcc500c60e1_31 (List.replicate 6 .yes) = .clear := by decide
example : check_9bcc500c60e1_31 (List.replicate 6 .unknown) = .pending := by decide
example : check_9bcc500c60e1_31 (List.replicate 5 .no) = .wrongCount := by decide

/- 《陕西省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee0a3294716e2
原文
第二条　本省行政区域内从事水资源开发、利用、节约、保护、管理和防治水害的活动，适用本办法。
本办法所称水资源，包括地表水和地下水。
地域和事项 · 「本省行政区域内从事水资源开发、利用、节约、保护、管理和防治水害的活动，适用本办法。」
-/
def domain_c8ac1cd755d4_2 : Domain := ⟨"陕西省", "", "从事水资源开发、利用、节约、保护、管理和防治水害的活动", false⟩
def check_c8ac1cd755d4_2 := route domain_c8ac1cd755d4_2
theorem rule_c8ac1cd755d4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c8ac1cd755d4_2 p c fact other = .included ↔ territory domain_c8ac1cd755d4_2 p c ∧
    fact domain_c8ac1cd755d4_2.subject = .yes ∧ (domain_c8ac1cd755d4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c8ac1cd755d4_2 p c fact other
example : check_c8ac1cd755d4_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_c8ac1cd755d4_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c8ac1cd755d4_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eb676a65a487c
原文
第二条　在本省行政区域内的水域、滩涂从事养殖和捕捞水生动物、水生植物等渔业生产活动，适用本办法。
地域和事项 · 「在本省行政区域内的水域、滩涂从事养殖和捕捞水生动物、水生植物等渔业生产活动，适用本办法。」
-/
def domain_94e5dbdee1f6_2 : Domain := ⟨"陕西省", "", "的水域、滩涂从事养殖和捕捞水生动物、水生植物等渔业生产活动", false⟩
def check_94e5dbdee1f6_2 := route domain_94e5dbdee1f6_2
theorem rule_94e5dbdee1f6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_94e5dbdee1f6_2 p c fact other = .included ↔ territory domain_94e5dbdee1f6_2 p c ∧
    fact domain_94e5dbdee1f6_2.subject = .yes ∧ (domain_94e5dbdee1f6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_94e5dbdee1f6_2 p c fact other
example : check_94e5dbdee1f6_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_94e5dbdee1f6_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_94e5dbdee1f6_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eb676a65a487c
原文
第四条　渔政监督管理机构受渔业行政主管部门委托，具体负责本行政区域内的渔业监督管理工作，履行下列职责：
（一）监督检查本辖区执行渔业法律、法规和规章的情况，查处渔业行政违法案件；
（二）保护渔业生产者的合法权益，维护渔业生产秩序，调解处理渔事纠纷；
（三）保护、增殖渔业资源和救护水生野生动物；
（四）保护渔业水域生态环境，调查处理渔业水域污染事故；
（五）监督管理渔业船舶；
（六）渔业生产安全监督，组织渔业水域救助；
（七）渔业行政主管部门交办的其他管理事项。
分项义务 · 「渔政监督管理机构受渔业行政主管部门委托，具体负责本行政区域内的渔业监督管理工作，履行下列职责：」
-/
def check_94e5dbdee1f6_4 := review .obligation 7
theorem rule_94e5dbdee1f6_4 (xs : List Item) :
    check_94e5dbdee1f6_4 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_94e5dbdee1f6_4 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_94e5dbdee1f6_4 (List.replicate 7 .yes) = .clear := by decide
example : check_94e5dbdee1f6_4 (List.replicate 7 .unknown) = .pending := by decide
example : check_94e5dbdee1f6_4 (List.replicate 6 .no) = .wrongCount := by decide

/- 《陕西省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860af93dc438a0
原文
第二条　本省行政区域内的禁毒宣传教育、毒品和制毒物品管制、戒毒管理、禁毒工作保障等，适用本办法。
地域和事项 · 「本省行政区域内的禁毒宣传教育、毒品和制毒物品管制、戒毒管理、禁毒工作保障等，适用本办法。」
-/
def domain_22c99d627fbe_2 : Domain := ⟨"陕西省", "", "的禁毒宣传教育、毒品和制毒物品管制、戒毒管理、禁毒工作保障等", false⟩
def check_22c99d627fbe_2 := route domain_22c99d627fbe_2
theorem rule_22c99d627fbe_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_22c99d627fbe_2 p c fact other = .included ↔ territory domain_22c99d627fbe_2 p c ∧
    fact domain_22c99d627fbe_2.subject = .yes ∧ (domain_22c99d627fbe_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_22c99d627fbe_2 p c fact other
example : check_22c99d627fbe_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_22c99d627fbe_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_22c99d627fbe_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e8fa1fd0363
原文
第二条　本省行政区域内的种质资源和新品种保护、品种选育、种子生产经营、使用及其监督管理等活动，适用本办法。
本办法所称种子，是指农作物和林木的种植材料或者繁殖材料，包括籽粒、果实、根、茎、苗、芽、叶、花等。
地域和事项 · 「本省行政区域内的种质资源和新品种保护、品种选育、种子生产经营、使用及其监督管理等活动，适用本办法。」
-/
def domain_ca61f025824a_2 : Domain := ⟨"陕西省", "", "的种质资源和新品种保护、品种选育、种子生产经营、使用及其监督管理等活动", false⟩
def check_ca61f025824a_2 := route domain_ca61f025824a_2
theorem rule_ca61f025824a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ca61f025824a_2 p c fact other = .included ↔ territory domain_ca61f025824a_2 p c ∧
    fact domain_ca61f025824a_2.subject = .yes ∧ (domain_ca61f025824a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ca61f025824a_2 p c fact other
example : check_ca61f025824a_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_ca61f025824a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ca61f025824a_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b1090c73ae9
原文
第二条　本省行政区域内开展红十字会工作和相关活动及其监督管理，适用本办法。
地域和事项 · 「本省行政区域内开展红十字会工作和相关活动及其监督管理，适用本办法。」
-/
def domain_16098ed68b90_2 : Domain := ⟨"陕西省", "", "开展红十字会工作和相关活动及其监督管理", false⟩
def check_16098ed68b90_2 := route domain_16098ed68b90_2
theorem rule_16098ed68b90_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_16098ed68b90_2 p c fact other = .included ↔ territory domain_16098ed68b90_2 p c ∧
    fact domain_16098ed68b90_2.subject = .yes ∧ (domain_16098ed68b90_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_16098ed68b90_2 p c fact other
example : check_16098ed68b90_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_16098ed68b90_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_16098ed68b90_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0e26d1
原文
第二条　在本省行政区域内从事草原规划、保护、建设、利用和管理活动，适用本办法。
地域和事项 · 「在本省行政区域内从事草原规划、保护、建设、利用和管理活动，适用本办法。」
-/
def domain_f7d01ea47b07_2 : Domain := ⟨"陕西省", "", "从事草原规划、保护、建设、利用和管理活动", false⟩
def check_f7d01ea47b07_2 := route domain_f7d01ea47b07_2
theorem rule_f7d01ea47b07_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f7d01ea47b07_2 p c fact other = .included ↔ territory domain_f7d01ea47b07_2 p c ∧
    fact domain_f7d01ea47b07_2.subject = .yes ∧ (domain_f7d01ea47b07_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f7d01ea47b07_2 p c fact other
example : check_f7d01ea47b07_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_f7d01ea47b07_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f7d01ea47b07_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文
第八十二条　乘车人违反道路通行规定有下列行为之一的，由县级以上公安机关交通管理部门处以警告或者五十元罚款：
（一）在机动车道上从机动车左侧上下的；
（二）在机动车行驶中向车外抛撒物品的；
（三）在机动车行驶中将身体任何部分伸出车外或者跳车的；
（四）乘坐机动车前排座椅不系安全带的，在高速公路、一级公路、城市快速路上乘坐机动车未系安全带的；
（五）乘坐摩托车时不戴安全头盔的；
（六）背向、侧向乘坐两轮摩托车的。
乘车人携带易燃易爆等危险物品乘车的，依照有关法律规定进行处理。
列举情形之一 · 「乘车人违反道路通行规定有下列行为之一的，由县级以上公安机关交通管理部门处以警告或者五十元罚款：」
-/
def check_d4eb0b0ee6bd_82 := review .alternative 6
theorem rule_d4eb0b0ee6bd_82 (xs : List Item) :
    check_d4eb0b0ee6bd_82 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_d4eb0b0ee6bd_82 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_d4eb0b0ee6bd_82 (List.replicate 6 .no) = .clear := by decide
example : check_d4eb0b0ee6bd_82 (List.replicate 6 .unknown) = .pending := by decide
example : check_d4eb0b0ee6bd_82 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文
第一百零四条　交通警察有下列行为之一的，依法给予行政处分：
（一）为不符合法定条件的机动车发放机动车登记证书、号牌、行驶证、检验合格标志的；
（二）批准不符合法定条件的机动车安装、使用警车、消防车、救护车、工程救险车的警报器、标志灯具，喷涂标志图案的；
（三）为不符合驾驶许可条件、未经考试或者考试不合格人员发放机动车驾驶证的；
（四）不执行罚款决定与罚款收缴分离制度或者不按规定将依法收取的费用、收缴的罚款及没收的违法所得全部上缴国库的；
（五）举办或者参与举办驾驶学校或者驾驶培训班、机动车修理厂或者收费停车场等经营活动的；
（六）利用职务上的便利收受他人财物或者谋取其他利益的；
（七）违法扣留车辆、机动车行驶证、驾驶证、车辆号牌的；
（八）使用依法扣留的车辆的；
（九）当场收取罚款不开具罚款收据或者不如实填写罚款额的；
（十）徇私舞弊，不公正处理交通事故的；
（十一）故意刁难，拖延办理机动车牌证的；
（十二）非执行紧急任务时使用警报器、标志灯具的；
（十三）违反规定拦截、检查正常行驶的车辆的；
（十四）非执行紧急公务时拦截搭乘机动车的；
（十五）不履行法定职责的。
公安机关交通管理部门有前款行为之一的，对直接负责的主管人员和其他直接责任人员给予相应的行政处分。
列举情形之一 · 「交通警察有下列行为之一的，依法给予行政处分：」
-/
def check_d4eb0b0ee6bd_104 := review .alternative 15
theorem rule_d4eb0b0ee6bd_104 (xs : List Item) :
    check_d4eb0b0ee6bd_104 xs = .matched ↔ xs.length = 15 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 15 xs
example : check_d4eb0b0ee6bd_104 (.yes :: List.replicate 14 .unknown) = .matched := by decide
example : check_d4eb0b0ee6bd_104 (List.replicate 15 .no) = .clear := by decide
example : check_d4eb0b0ee6bd_104 (List.replicate 15 .unknown) = .pending := by decide
example : check_d4eb0b0ee6bd_104 (List.replicate 14 .yes) = .wrongCount := by decide

/- 《陕西省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5014bfe1497
原文
第二条　在本省行政区域内从事土地沙化的预防、沙化土地的治理和开发利用活动，适用本办法。
地域和事项 · 「在本省行政区域内从事土地沙化的预防、沙化土地的治理和开发利用活动，适用本办法。」
-/
def domain_b330a62c6896_2 : Domain := ⟨"陕西省", "", "从事土地沙化的预防、沙化土地的治理和开发利用活动", false⟩
def check_b330a62c6896_2 := route domain_b330a62c6896_2
theorem rule_b330a62c6896_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b330a62c6896_2 p c fact other = .included ↔ territory domain_b330a62c6896_2 p c ∧
    fact domain_b330a62c6896_2.subject = .yes ∧ (domain_b330a62c6896_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b330a62c6896_2 p c fact other
example : check_b330a62c6896_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_b330a62c6896_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b330a62c6896_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e3d767dba
原文
第七条　申请集会、游行、示威，必须由其负责人在举行日期的五日前向主管机关递交书面申请。申请书中应当载明下列事项：
（一）目的、方式；
（二）标语、口号及其他宣传品的内容和形式；
（三）参加的人数，负责维持秩序的人数及佩戴的标志；
（四）使用的车辆、音响设备的种类、数量；
（五）起止时间、集合地、解散地及途经路线；
（六）负责人的姓名、性别、民族、职业、住址和居民身份证及其他有效身份证件的名称、号码。
分项义务 · 「申请书中应当载明下列事项：」
-/
def check_a67d45cffd37_7 := review .obligation 6
theorem rule_a67d45cffd37_7 (xs : List Item) :
    check_a67d45cffd37_7 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_a67d45cffd37_7 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_a67d45cffd37_7 (List.replicate 6 .yes) = .clear := by decide
example : check_a67d45cffd37_7 (List.replicate 6 .unknown) = .pending := by decide
example : check_a67d45cffd37_7 (List.replicate 5 .no) = .wrongCount := by decide

/- 《陕西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e3d767dba
原文
第十七条　集会、游行、示威的负责人在集会、游行、示威中必须履行下列义务：
（一）保证集会、游行、示威按主管机关许可的事项进行；
（二）负责维护集会、游行、示威的秩序，严格防止其他人加入；
（三）保持与人民警察现场负责人的联系，必要时指定专人协助人民警察维持秩序。
分项义务 · 「集会、游行、示威的负责人在集会、游行、示威中必须履行下列义务：」
-/
def check_a67d45cffd37_17 := review .obligation 3
theorem rule_a67d45cffd37_17 (xs : List Item) :
    check_a67d45cffd37_17 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_a67d45cffd37_17 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_a67d45cffd37_17 (List.replicate 3 .yes) = .clear := by decide
example : check_a67d45cffd37_17 (List.replicate 3 .unknown) = .pending := by decide
example : check_a67d45cffd37_17 (List.replicate 2 .no) = .wrongCount := by decide

/- 《陕西省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b266ce84b08b1
原文
第五条　县级以上人民政府应当履行下列职责：
（一）制定预防未成年人犯罪工作规划和年度工作计划；
（二）组织有关部门和单位开展预防未成年人犯罪工作；
（三）为预防未成年人犯罪工作提供政策支持；
（四）为预防未成年人犯罪工作提供财政保障，将相关经费纳入本级财政预算；
（五）对预防未成年人犯罪工作进行督促检查；
（六）组织开展预防未成年人犯罪宣传教育；
（七）其他预防未成年人犯罪工作职责。
乡镇人民政府、街道办事处应当依法做好辖区内的预防未成年人犯罪工作。村民委员会、居民委员会在乡镇人民政府、街道办事处指导下，协助做好预防未成年人犯罪有关工作。
分项义务 · 「县级以上人民政府应当履行下列职责：」
-/
def check_77f92a76a749_5 := review .obligation 7
theorem rule_77f92a76a749_5 (xs : List Item) :
    check_77f92a76a749_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_77f92a76a749_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_77f92a76a749_5 (List.replicate 7 .yes) = .clear := by decide
example : check_77f92a76a749_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_77f92a76a749_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《陕西省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019347a4d6c67480
原文
第十三条　工会开展劳动法律监督工作，依法履行下列职责：
（一）开展劳动法律法规宣传；
（二）监督用人单位遵守劳动法律法规的情况；
（三）受理违反劳动法律法规，侵害职工合法权益的投诉举报；
（四）调查侵犯职工合法权益的问题，提出意见要求依法改正；
（五）提请政府或者有关部门依法处理；
（六）法律、法规规定的其他职责。
分项义务 · 「工会开展劳动法律监督工作，依法履行下列职责：」
-/
def check_30978083a6d0_13 := review .obligation 6
theorem rule_30978083a6d0_13 (xs : List Item) :
    check_30978083a6d0_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_30978083a6d0_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_30978083a6d0_13 (List.replicate 6 .yes) = .clear := by decide
example : check_30978083a6d0_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_30978083a6d0_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《陕西省延安革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33012842859
原文
第十八条　延安革命旧址保护管理责任人应当履行下列责任：
（一）做好革命旧址的日常养护；
（二）制定安全应急预案，定期开展日常巡查监测，排查安全隐患；
（三）开展革命旧址修缮、环境整治、陈列展示等工作；
（四）对保护标志和界碑进行维护；
（五）建立并定期更新记录档案。
分项义务 · 「延安革命旧址保护管理责任人应当履行下列责任：」
-/
def check_d3a5f625d69f_18 := review .obligation 5
theorem rule_d3a5f625d69f_18 (xs : List Item) :
    check_d3a5f625d69f_18 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d3a5f625d69f_18 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d3a5f625d69f_18 (List.replicate 5 .yes) = .clear := by decide
example : check_d3a5f625d69f_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_d3a5f625d69f_18 (List.replicate 4 .no) = .wrongCount := by decide

/- 《陕西省延安革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33012842859
原文
第二十九条　在延安革命旧址举办陈列展览，应当遵守下列规定：
（一）主题和内容围绕弘扬延安精神、传播革命文化、培育和践行社会主义核心价值观；
（二）突出陈列展览地革命旧址文物特色；
（三）运用适当的展示方法,形式与内容和谐统一；
（四）法律、法规的其他有关规定。
分项义务 · 「在延安革命旧址举办陈列展览，应当遵守下列规定：」
-/
def check_d3a5f625d69f_29 := review .obligation 4
theorem rule_d3a5f625d69f_29 (xs : List Item) :
    check_d3a5f625d69f_29 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d3a5f625d69f_29 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d3a5f625d69f_29 (List.replicate 4 .yes) = .clear := by decide
example : check_d3a5f625d69f_29 (List.replicate 4 .unknown) = .pending := by decide
example : check_d3a5f625d69f_29 (List.replicate 3 .no) = .wrongCount := by decide

end LocalLaw.Supplement
