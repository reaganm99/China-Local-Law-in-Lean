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

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文
第九条　片区管理机构负责推进片区改革试点工作和承担片区的建设、管理与服务等具体事务，履行下列职责：
（一）组织实施片区发展规划和政策措施；
（二）具体开展片区各项试验试点工作；
（三）探索实践改革创新的制度举措；
（四）发布公共信息，为市场主体提供指导、咨询等服务；
（五）省、片区所在地设区的市人民政府赋予的其他职责。
片区的社会管理、公共服务等事务实行属地管理。
分项义务 · 「片区管理机构负责推进片区改革试点工作和承担片区的建设、管理与服务等具体事务，履行下列职责：」
-/
def check_3add263d9e0c_9 := review .obligation 5
theorem rule_3add263d9e0c_9 (xs : List Item) :
    check_3add263d9e0c_9 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_3add263d9e0c_9 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_3add263d9e0c_9 (List.replicate 5 .yes) = .clear := by decide
example : check_3add263d9e0c_9 (List.replicate 5 .unknown) = .pending := by decide
example : check_3add263d9e0c_9 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江苏省12345热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db47a527155ef
原文
第十五条　承办单位有下列情形之一的，由热线工作机构督促承办单位及时按照规定办理：
（一）无正当理由拒不办理或者逾期办理；
（二）答复内容敷衍塞责；
（三）多个诉求人集中反映同一类诉求事项；
（四）其他需要督促的情形。
经督促，承办单位未按照规定办理的，由热线主管部门督办。经督办，承办单位仍未按照规定办理的，由热线主管部门提请本级人民政府视情通报或者约谈。
热线主管部门可以建立诉求事项会办机制，推动涉及多个承办单位的高频、疑难诉求事项快速办理。
列举情形之一 · 「承办单位有下列情形之一的，由热线工作机构督促承办单位及时按照规定办理：」
-/
def check_aa13687ab1fb_15 := review .alternative 4
theorem rule_aa13687ab1fb_15 (xs : List Item) :
    check_aa13687ab1fb_15 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_aa13687ab1fb_15 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_aa13687ab1fb_15 (List.replicate 4 .no) = .clear := by decide
example : check_aa13687ab1fb_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_aa13687ab1fb_15 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《江苏省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb241c28512c
原文
第二条　本省行政区域内的专业技术人员继续教育，适用本条例。
本条例所称专业技术人员继续教育（以下简称继续教育），是指对在企业事业单位和其他社会组织专业技术岗位上工作的人员进行的以补充、更新、拓展知识，增强创新能力，提高其业务素质和专业技术水平，促进企业事业单位和其他社会组织发展为目的的教育和培训。
地域和事项 · 「本省行政区域内的专业技术人员继续教育，适用本条例。」
-/
def domain_f57fb986f099_2 : Domain := ⟨"江苏省", "", "的专业技术人员继续教育", false⟩
def check_f57fb986f099_2 := route domain_f57fb986f099_2
theorem rule_f57fb986f099_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f57fb986f099_2 p c fact other = .included ↔ territory domain_f57fb986f099_2 p c ∧
    fact domain_f57fb986f099_2.subject = .yes ∧ (domain_f57fb986f099_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f57fb986f099_2 p c fact other
example : check_f57fb986f099_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_f57fb986f099_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f57fb986f099_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb241c28512c
原文
第十一条　企业事业单位和其他社会组织在继续教育活动中应当履行下列职责：
（一）执行继续教育的有关法律、法规；
（二）制定本单位继续教育计划并组织实施；
（三）保障专业技术人员参加继续教育的时间和依法享有的其他权益，提供必要的经费和其他条件；
（四）登记、考核专业技术人员接受继续教育的情况，上报有关的统计资料；
（五）接受人力资源社会保障部门和有关业务主管部门、行业组织的指导和监督。
企业事业单位和其他社会组织有权自主选择专业技术人员接受继续教育的培训机构，有权决定适合本单位需要的培训内容。
分项义务 · 「企业事业单位和其他社会组织在继续教育活动中应当履行下列职责：」
-/
def check_f57fb986f099_11 := review .obligation 5
theorem rule_f57fb986f099_11 (xs : List Item) :
    check_f57fb986f099_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_f57fb986f099_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_f57fb986f099_11 (List.replicate 5 .yes) = .clear := by decide
example : check_f57fb986f099_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_f57fb986f099_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江苏省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c25f04220cd
原文
第二条　本省行政区域内的专利促进工作及相关活动，适用本条例。
地域和事项 · 「本省行政区域内的专利促进工作及相关活动，适用本条例。」
-/
def domain_7a93a91a588b_2 : Domain := ⟨"江苏省", "", "的专利促进工作及相关活动", false⟩
def check_7a93a91a588b_2 := route domain_7a93a91a588b_2
theorem rule_7a93a91a588b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7a93a91a588b_2 p c fact other = .included ↔ territory domain_7a93a91a588b_2 p c ∧
    fact domain_7a93a91a588b_2.subject = .yes ∧ (domain_7a93a91a588b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7a93a91a588b_2 p c fact other
example : check_7a93a91a588b_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_7a93a91a588b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7a93a91a588b_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c25f04220cd
原文
第二十四条　有下列情形之一的，有关单位或者个人应当提供专利登记簿副本，被许可实施人还应当提供专利实施许可合同：
（一）在展览会、推广会、交易会等展会活动中，参展方在产品、展板或者宣传资料上标注专利标记的；
（二）组织标注专利标记的商品进入商场、超市等市场流通领域销售的；
（三）委托有关单位和个人设计、制作、发布广告，内容涉及专利权的；
（四）其他需要确认专利权权属和专利权法律状态的。
未提供专利登记簿副本，无法确认专利权权属和专利权法律状态的，相关服务提供者不得为其提供相关服务。
列举情形之一 · 「有下列情形之一的，有关单位或者个人应当提供专利登记簿副本，被许可实施人还应当提供专利实施许可合同：」
-/
def check_7a93a91a588b_24 := review .alternative 4
theorem rule_7a93a91a588b_24 (xs : List Item) :
    check_7a93a91a588b_24 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_7a93a91a588b_24 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_7a93a91a588b_24 (List.replicate 4 .no) = .clear := by decide
example : check_7a93a91a588b_24 (List.replicate 4 .unknown) = .pending := by decide
example : check_7a93a91a588b_24 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文
第二条　本条例适用于本省行政区域内中医药医疗、预防、保健、康复、教育、科研、产业、文化、对外合作与交流以及监督管理等活动。
地域和事项 · 「本条例适用于本省行政区域内中医药医疗、预防、保健、康复、教育、科研、产业、文化、对外合作与交流以及监督管理等活动。」
-/
def domain_ce5961234a58_2 : Domain := ⟨"江苏省", "", "中医药医疗、预防、保健、康复、教育、科研、产业、文化、对外合作与交流以及监督管理等活动", false⟩
def check_ce5961234a58_2 := route domain_ce5961234a58_2
theorem rule_ce5961234a58_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ce5961234a58_2 p c fact other = .included ↔ territory domain_ce5961234a58_2 p c ∧
    fact domain_ce5961234a58_2.subject = .yes ∧ (domain_ce5961234a58_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ce5961234a58_2 p c fact other
example : check_ce5961234a58_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_ce5961234a58_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ce5961234a58_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7c829d4888
原文
第二条　本省行政区域内中小学生（以下简称学生）在学校教育教学活动期间，以及学校负有管理责任的校舍、场地、其他教育教学设施、生活设施内发生的人身伤害事故（以下简称伤害事故）的预防与处理，适用本条例。
地域和事项 · 「本省行政区域内中小学生（以下简称学生）在学校教育教学活动期间，以及学校负有管理责任的校舍、场地、其他教育教学设施、生活设施内发生的人身伤害事故（以下简称伤害事故）的预防与处理，适用本条例。」
-/
def domain_14effadbe613_2 : Domain := ⟨"江苏省", "", "中小学生（以下简称学生）在学校教育教学活动期间，以及学校负有管理责任的校舍、场地、其他教育教学设施、生活设施内发生的人身伤害事故（以下简称伤害事故）的预防与处理", false⟩
def check_14effadbe613_2 := route domain_14effadbe613_2
theorem rule_14effadbe613_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_14effadbe613_2 p c fact other = .included ↔ territory domain_14effadbe613_2 p c ∧
    fact domain_14effadbe613_2.subject = .yes ∧ (domain_14effadbe613_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_14effadbe613_2 p c fact other
example : check_14effadbe613_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_14effadbe613_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_14effadbe613_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7c829d4888
原文
第八条　公安机关、消防救援机构应当协助学校开展治安、消防、交通安全知识教育，指导和监督学校做好校内防火和安全保卫工作，加强对学校及其周边区域的治安、消防、交通管理，履行下列职责：
（一）在学生上学和放学时段，加强对学校周边区域的巡逻，及时制止和查处危害学生安全的违法犯罪活动；
（二）定期对学校进行消防安全监督检查，督促学校消除消防安全隐患；
（三）在学校附近设立学校标志，并在学校门前路段设置车辆禁停、警示、限速等标志标线，没有行人过街设施的，应当施划人行横道线，设置提示标志，维护交通繁忙路段学校出入口道路的交通秩序。
公安机关、交通运输部门应当加强对载运学生的车辆、船舶的安全管理，取缔无牌无证、不符合安全标准的车辆、船舶，及时制止和查处超载等违法行为。
分项义务 · 「公安机关、消防救援机构应当协助学校开展治安、消防、交通安全知识教育，指导和监督学校做好校内防火和安全保卫工作，加强对学校及其周边区域的治安、消防、交通管理，履行下列职责：」
-/
def check_14effadbe613_8 := review .obligation 3
theorem rule_14effadbe613_8 (xs : List Item) :
    check_14effadbe613_8 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_14effadbe613_8 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_14effadbe613_8 (List.replicate 3 .yes) = .clear := by decide
example : check_14effadbe613_8 (List.replicate 3 .unknown) = .pending := by decide
example : check_14effadbe613_8 (List.replicate 2 .no) = .wrongCount := by decide

/- 《江苏省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584c27e641213
原文
第二条　本省行政区域内全面实施乡村振兴战略的相关活动，适用本条例。
地域和事项 · 「本省行政区域内全面实施乡村振兴战略的相关活动，适用本条例。」
-/
def domain_5137605e8517_2 : Domain := ⟨"江苏省", "", "全面实施乡村振兴战略的相关活动", false⟩
def check_5137605e8517_2 := route domain_5137605e8517_2
theorem rule_5137605e8517_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5137605e8517_2 p c fact other = .included ↔ territory domain_5137605e8517_2 p c ∧
    fact domain_5137605e8517_2.subject = .yes ∧ (domain_5137605e8517_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5137605e8517_2 p c fact other
example : check_5137605e8517_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_5137605e8517_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5137605e8517_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd7e7163ab9
原文
第二十七条　在乡镇人民代表大会闭会期间，主席团履行下列职责：
（一）组织代表听取和讨论本级人民政府的专项工作报告，必要时可以开展专题询问；
（二）组织代表检查法律、法规以及上级人民代表大会及其常务委员会和本级人民代表大会的决议、决定的实施情况；
（三）组织代表对本级人民政府和有关单位的工作开展视察，视察时可以根据代表要求，安排约见有关国家机关负责人；
（四）根据代表要求，联系安排本级或者上级人民代表大会代表持代表证就地进行视察；
（五）组织代表围绕经济社会发展和关系人民群众切身利益、社会普遍关注的问题，开展专题调研；
（六）向有关机关、组织转交执法检查报告、视察报告和专题调研报告，并督促反馈报告中所提意见建议的研究处理情况；
（七）向有关机关、组织交办代表在本级人民代表大会闭会期间提出的建议、批评和意见，听取有关机关、组织办理代表建议、批评和意见情况的汇报；
（八）组织代表定期接待选民和人民群众；
（九）组织代表以多种方式向原选区选民报告履职情况；
（十）指导选区依法补选或者罢免本级人民代表大会代表；
（十一）办理上级人民代表大会常务委员会委托办理的事项；
（十二）办理大会闭会期间的其他事项。
分项义务 · 「在乡镇人民代表大会闭会期间，主席团履行下列职责：」
-/
def check_b2708d2804de_27 := review .obligation 12
theorem rule_b2708d2804de_27 (xs : List Item) :
    check_b2708d2804de_27 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_b2708d2804de_27 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_b2708d2804de_27 (List.replicate 12 .yes) = .clear := by decide
example : check_b2708d2804de_27 (List.replicate 12 .unknown) = .pending := by decide
example : check_b2708d2804de_27 (List.replicate 11 .no) = .wrongCount := by decide

/- 《江苏省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd7e7163ab9
原文
第三十一条　乡镇人民代表大会主席、副主席在本级人民代表大会闭会期间负责处理主席团的日常工作，履行下列职责：
（一）联系本级人民代表大会代表，为代表执行代表职务提供必要条件和服务；
（二）听取和反映代表和人民群众的意见、建议，受理来信来访；
（三）督促有关机关、组织办理代表建议、批评和意见，对主席团确定的部分代表建议、批评和意见进行重点督办；
（四）组织代表参加初任学习、专题学习等履职学习活动；
（五）建立代表履职档案，记录代表履职情况；
（六）受上级人民代表大会常务委员会的委托，联系本行政区域内的上级人民代表大会代表；
（七）建设和管理代表之家、代表联络站、代表联系点等代表履职工作平台，管理服务代表履职的网络平台；
（八）负责处理主席团的其他日常工作。
分项义务 · 「乡镇人民代表大会主席、副主席在本级人民代表大会闭会期间负责处理主席团的日常工作，履行下列职责：」
-/
def check_b2708d2804de_31 := review .obligation 8
theorem rule_b2708d2804de_31 (xs : List Item) :
    check_b2708d2804de_31 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_b2708d2804de_31 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_b2708d2804de_31 (List.replicate 8 .yes) = .clear := by decide
example : check_b2708d2804de_31 (List.replicate 8 .unknown) = .pending := by decide
example : check_b2708d2804de_31 (List.replicate 7 .no) = .wrongCount := by decide

/- 《江苏省交通建设工程质量和安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018431e3551f0fda
原文
第二条　本省行政区域内交通建设工程质量、安全生产以及对其实施监督管理，适用本条例。
本条例所称交通建设工程，是指经依法审批、核准或者备案的公路、水运基础设施的新建、改建、扩建等建设项目，以及按照国家规定由本省负责工程质量和安全生产监督管理的地方铁路建设项目。
地方铁路建设项目的安全生产监督管理，按照安全生产、铁路安全管理等有关法律、法规执行。
地域和事项 · 「本省行政区域内交通建设工程质量、安全生产以及对其实施监督管理，适用本条例。」
-/
def domain_9b3bd28c1598_2 : Domain := ⟨"江苏省", "", "交通建设工程质量、安全生产以及对其实施监督管理", false⟩
def check_9b3bd28c1598_2 := route domain_9b3bd28c1598_2
theorem rule_9b3bd28c1598_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9b3bd28c1598_2 p c fact other = .included ↔ territory domain_9b3bd28c1598_2 p c ∧
    fact domain_9b3bd28c1598_2.subject = .yes ∧ (domain_9b3bd28c1598_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9b3bd28c1598_2 p c fact other
example : check_9b3bd28c1598_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_9b3bd28c1598_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9b3bd28c1598_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省产业技术研究院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194165b28ac5714
原文
第七条　理事会履行下列职责：
（一）审议通过省产研院章程；
（二）审议批准省产研院发展规划、年度工作计划，听取年度工作报告；
（三）审议批准省产研院财务预算方案、决算报告；
（四）聘任或者解聘省产研院院长，批准聘任或者解聘副院长；
（五）审议批准省产研院薪酬、绩效考核等重要管理制度；
（六）监督省产研院重要事项实施；
（七）考核评价省产研院工作成效；
（八）省人民政府赋予的其他职责。
分项义务 · 「理事会履行下列职责：」
-/
def check_ac22b8742974_7 := review .obligation 8
theorem rule_ac22b8742974_7 (xs : List Item) :
    check_ac22b8742974_7 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_ac22b8742974_7 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_ac22b8742974_7 (List.replicate 8 .yes) = .clear := by decide
example : check_ac22b8742974_7 (List.replicate 8 .unknown) = .pending := by decide
example : check_ac22b8742974_7 (List.replicate 7 .no) = .wrongCount := by decide

/- 《江苏省产业技术研究院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194165b28ac5714
原文
第八条　省产研院履行下列职责：
（一）开展产业技术分析预测以及产业技术发展战略、发展规划研究，参与全省重大科技政策制定与制度创新；
（二）组织开展产业关键共性技术、前沿引领技术、现代工程技术、颠覆性技术创新；
（三）组织开展前沿科技成果产业化，培育孵化科技型企业；
（四）引进、培养产业技术研发人才和管理人才；
（五）提供科研设施服务、专业技术服务、科技信息咨询服务；
（六）探索应对科技革命和产业变革的新业务、新机制；
（七）省人民政府赋予的其他职责。
省产研院依法设立的国有独资公司（以下简称省产研院公司），按照授权承担专业研究机构、产业技术创新项目公司等的投资管理，可以参与相关投资基金的设立和管理。省产研院投资省产研院公司的收益，用于省产研院的改革发展。
分项义务 · 「省产研院履行下列职责：」
-/
def check_ac22b8742974_8 := review .obligation 7
theorem rule_ac22b8742974_8 (xs : List Item) :
    check_ac22b8742974_8 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_ac22b8742974_8 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_ac22b8742974_8 (List.replicate 7 .yes) = .clear := by decide
example : check_ac22b8742974_8 (List.replicate 7 .unknown) = .pending := by decide
example : check_ac22b8742974_8 (List.replicate 6 .no) = .wrongCount := by decide

/- 《江苏省产业技术研究院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194165b28ac5714
原文
第十条　省产研院实行理事会领导下的院长负责制。院长对理事会负责，向理事会报告工作，接受理事会监督，按照章程履行下列职责：
（一）执行理事会的决议；
（二）组织编制、实施省产研院发展规划和年度工作计划；
（三）组织编制省产研院财务预算方案、决算报告；
（四）负责省产研院的行政事务、人事管理和业务发展；
（五）章程规定、理事会赋予的其他职责。
副院长由院长提请理事会批准后按照程序聘任或者解聘。副院长协助院长工作。
分项义务 · 「院长对理事会负责，向理事会报告工作，接受理事会监督，按照章程履行下列职责：」
-/
def check_ac22b8742974_10 := review .obligation 5
theorem rule_ac22b8742974_10 (xs : List Item) :
    check_ac22b8742974_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ac22b8742974_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ac22b8742974_10 (List.replicate 5 .yes) = .clear := by decide
example : check_ac22b8742974_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_ac22b8742974_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江苏省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b6ec6a447d5
原文
第二条　本省行政区域内人力资源市场的培育、服务、规范和监督管理等活动，适用本条例。
地域和事项 · 「本省行政区域内人力资源市场的培育、服务、规范和监督管理等活动，适用本条例。」
-/
def domain_4ca68e2d3199_2 : Domain := ⟨"江苏省", "", "人力资源市场的培育、服务、规范和监督管理等活动", false⟩
def check_4ca68e2d3199_2 := route domain_4ca68e2d3199_2
theorem rule_4ca68e2d3199_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4ca68e2d3199_2 p c fact other = .included ↔ territory domain_4ca68e2d3199_2 p c ∧
    fact domain_4ca68e2d3199_2.subject = .yes ∧ (domain_4ca68e2d3199_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4ca68e2d3199_2 p c fact other
example : check_4ca68e2d3199_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_4ca68e2d3199_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4ca68e2d3199_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ed8004d6
原文
第四条　人民调解活动应当遵循下列原则：
（一）在当事人自愿、平等的基础上进行调解；
（二）不违背法律、法规、政策和公序良俗；
（三）尊重当事人的权利，不得因调解而阻止当事人依法通过仲裁、行政、司法等途径维护自己的权利。
分项义务 · 「人民调解活动应当遵循下列原则：」
-/
def check_1ea037ef26d3_4 := review .obligation 3
theorem rule_1ea037ef26d3_4 (xs : List Item) :
    check_1ea037ef26d3_4 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_1ea037ef26d3_4 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_1ea037ef26d3_4 (List.replicate 3 .yes) = .clear := by decide
example : check_1ea037ef26d3_4 (List.replicate 3 .unknown) = .pending := by decide
example : check_1ea037ef26d3_4 (List.replicate 2 .no) = .wrongCount := by decide

/- 《江苏省企业事业单位内部治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb329e8d52e1
原文
第二条　本省行政区域内单位的内部治安保卫工作，适用本条例。
地域和事项 · 「本省行政区域内单位的内部治安保卫工作，适用本条例。」
-/
def domain_dfb792b14ae0_2 : Domain := ⟨"江苏省", "", "单位的内部治安保卫工作", false⟩
def check_dfb792b14ae0_2 := route domain_dfb792b14ae0_2
theorem rule_dfb792b14ae0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dfb792b14ae0_2 p c fact other = .included ↔ territory domain_dfb792b14ae0_2 p c ∧
    fact domain_dfb792b14ae0_2.subject = .yes ∧ (domain_dfb792b14ae0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dfb792b14ae0_2 p c fact other
example : check_dfb792b14ae0_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_dfb792b14ae0_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dfb792b14ae0_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省企业事业单位内部治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb329e8d52e1
原文
第二十条　单位治安保卫机构和治安保卫人员应当履行下列职责：
（一）开展治安防范宣传、教育培训，落实内部治安保卫制度和治安防范措施，督促整改治安隐患；
（二）根据需要，查验出入本单位人员的证件，登记出入的物品和车辆；
（三）负责本单位治安巡逻、守护、检查、报警监控，记录相关情况；
（四）维护单位内部的治安秩序，制止发生在本单位的违法行为，对难以制止的违法行为以及发生的治安案件、涉嫌刑事犯罪案件、治安突发事件立即报警，并采取相应的救援、控制等措施，保护现场，配合公安机关的侦查、处置工作；
（五）督促落实单位内部治安防范设施的建设和维护，确保设施正常运行；
（六）执行其他内部治安保卫任务。
单位应当根据内部治安保卫工作需要，为治安保卫人员履行职责配备必要的防护、救生、通讯等器材、装备。
分项义务 · 「单位治安保卫机构和治安保卫人员应当履行下列职责：」
-/
def check_dfb792b14ae0_20 := review .obligation 6
theorem rule_dfb792b14ae0_20 (xs : List Item) :
    check_dfb792b14ae0_20 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_dfb792b14ae0_20 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_dfb792b14ae0_20 (List.replicate 6 .yes) = .clear := by decide
example : check_dfb792b14ae0_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_dfb792b14ae0_20 (List.replicate 5 .no) = .wrongCount := by decide

/- 《江苏省企业事业单位内部治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb329e8d52e1
原文
第二十四条　公安机关对本行政区域内单位的内部治安保卫工作履行下列职责：
（一）指导单位建设治安保卫队伍，制定、完善内部治安保卫制度，落实治安防范措施；
（二）监督、检查单位的内部治安保卫工作，发现单位有违反内部治安保卫法规行为的，及时下达整改通知书，责令限期整改；
（三）接到单位内部发生治安案件、涉嫌刑事犯罪案件、治安突发事件的报警，及时出警，依法处置。
分项义务 · 「公安机关对本行政区域内单位的内部治安保卫工作履行下列职责：」
-/
def check_dfb792b14ae0_24 := review .obligation 3
theorem rule_dfb792b14ae0_24 (xs : List Item) :
    check_dfb792b14ae0_24 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_dfb792b14ae0_24 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_dfb792b14ae0_24 (List.replicate 3 .yes) = .clear := by decide
example : check_dfb792b14ae0_24 (List.replicate 3 .unknown) = .pending := by decide
example : check_dfb792b14ae0_24 (List.replicate 2 .no) = .wrongCount := by decide

/- 《江苏省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf44d58f1141
原文
第二十四条　企业工会在企业民主管理中履行下列职责：
（一）承担职工代表大会工作机构的任务，组织选举职工代表大会代表，筹备召集职工代表大会，征集提案，督促企业执行职工代表大会决议；
（二）负责处理职工代表大会闭会期间的企业民主管理日常工作，组织职工代表大会代表开展巡视活动；
（三）代表职工与企业进行平等协商，签订集体合同，帮助和指导职工签订劳动合同，并督促履行；
（四）配合做好企业事务公开工作，组织职工民主评议企业事务公开情况，收集、反馈职工意见和建议，并督促企业予以改进；
（五）为职工董事、职工监事履行职责提供服务；
（六）接受、办理职工的申诉和建议；
（七）建立企业民主管理工作档案，定期向上一级工会报告民主管理工作情况。
区域、行业工会组织本区域、行业内企业职工开展民主管理活动，其职责参照前款规定。
分项义务 · 「企业工会在企业民主管理中履行下列职责：」
-/
def check_ae37a3ab3520_24 := review .obligation 7
theorem rule_ae37a3ab3520_24 (xs : List Item) :
    check_ae37a3ab3520_24 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_ae37a3ab3520_24 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_ae37a3ab3520_24 (List.replicate 7 .yes) = .clear := by decide
example : check_ae37a3ab3520_24 (List.replicate 7 .unknown) = .pending := by decide
example : check_ae37a3ab3520_24 (List.replicate 6 .no) = .wrongCount := by decide

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文
第二条　本省行政区域内的优化营商环境工作，适用本条例。
地域和事项 · 「本省行政区域内的优化营商环境工作，适用本条例。」
-/
def domain_db1269d466ad_2 : Domain := ⟨"江苏省", "", "的优化营商环境工作", false⟩
def check_db1269d466ad_2 := route domain_db1269d466ad_2
theorem rule_db1269d466ad_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_db1269d466ad_2 p c fact other = .included ↔ territory domain_db1269d466ad_2 p c ∧
    fact domain_db1269d466ad_2.subject = .yes ∧ (domain_db1269d466ad_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_db1269d466ad_2 p c fact other
example : check_db1269d466ad_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_db1269d466ad_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_db1269d466ad_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省促进和保护外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea8ac090715
原文
第二条　本省行政区域内的外商投资促进、保护和服务等工作，适用本条例。
地域和事项 · 「本省行政区域内的外商投资促进、保护和服务等工作，适用本条例。」
-/
def domain_1c670f310d5c_2 : Domain := ⟨"江苏省", "", "的外商投资促进、保护和服务等工作", false⟩
def check_1c670f310d5c_2 := route domain_1c670f310d5c_2
theorem rule_1c670f310d5c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1c670f310d5c_2 p c fact other = .included ↔ territory domain_1c670f310d5c_2 p c ∧
    fact domain_1c670f310d5c_2.subject = .yes ∧ (domain_1c670f310d5c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1c670f310d5c_2 p c fact other
example : check_1c670f310d5c_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_1c670f310d5c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1c670f310d5c_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文
第二条　本省行政区域内科技成果转化及相关活动，适用本条例。
本条例所称科技成果，是指通过科学研究与技术开发所产生的具有实用价值的成果。职务科技成果，是指执行研究开发机构、高等学校和企业等单位的工作任务，或者主要是利用上述单位的物质技术条件所完成的科技成果。
本条例所称科技成果转化，是指为提高生产力水平而对科技成果所进行的后续试验、开发、应用、推广直至形成新技术、新工艺、新材料、新产品，发展新产业、新业态、新模式等活动。
地域和事项 · 「本省行政区域内科技成果转化及相关活动，适用本条例。」
-/
def domain_dffa907e08c8_2 : Domain := ⟨"江苏省", "", "科技成果转化及相关活动", false⟩
def check_dffa907e08c8_2 := route domain_dffa907e08c8_2
theorem rule_dffa907e08c8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dffa907e08c8_2 p c fact other = .included ↔ territory domain_dffa907e08c8_2 p c ∧
    fact domain_dffa907e08c8_2.subject = .yes ∧ (domain_dffa907e08c8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dffa907e08c8_2 p c fact other
example : check_dffa907e08c8_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_dffa907e08c8_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dffa907e08c8_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文
第十条　本省与上海市、浙江省共同设立示范区执行委员会（以下简称执委会）。执委会是示范区理事会执行机构和示范区开发建设管理机构，履行下列职责：
（一）负责示范区发展规划、制度创新、改革事项、支持政策的研究拟订和推进实施；
（二）负责示范区内除国家另有规定外的跨区域投资项目的审批、核准和备案管理；
（三）联合两区一县人民政府行使示范区先行启动区国土空间详细规划（村庄规划除外）的审批权；
（四）国家和本省确定的其他职责。
执委会可以在职权范围内制定行政规范性文件。
执委会应当加强统筹协调，通过定期会商等机制，会同上海市、浙江省、江苏省有关部门和两区一县人民政府推动落实示范区建设相关政策、措施。
分项义务 · 「执委会是示范区理事会执行机构和示范区开发建设管理机构，履行下列职责：」
-/
def check_49cd1e9671ef_10 := review .obligation 4
theorem rule_49cd1e9671ef_10 (xs : List Item) :
    check_49cd1e9671ef_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_49cd1e9671ef_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_49cd1e9671ef_10 (List.replicate 4 .yes) = .clear := by decide
example : check_49cd1e9671ef_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_49cd1e9671ef_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《江苏省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b799f2e4856
原文
第三十一条　国家机关及其工作人员有下列情形之一的，由上级行政机关或者有关部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）违反法定权限和程序，征收台湾同胞投资者的投资，或者不依照协议及时足额进行征收补偿的；
（二）向台湾同胞投资企业或者个体工商户摊派、劝捐或者非法收费的；
（三）非法干涉台湾同胞投资企业或者个体工商户自主生产经营的；
（四）其他侵害台湾同胞投资企业或者个体工商户合法权益的情形。
国家机关工作人员玩忽职守、徇私舞弊、滥用职权，侵害台湾同胞投资企业或者个体工商户合法权益，构成犯罪的，应当依法追究刑事责任。对台湾同胞投资企业或者个体工商户遭受的损失，应当依法予以赔偿。
列举情形之一 · 「国家机关及其工作人员有下列情形之一的，由上级行政机关或者有关部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_0ceedc21338d_31 := review .alternative 4
theorem rule_0ceedc21338d_31 (xs : List Item) :
    check_0ceedc21338d_31 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_0ceedc21338d_31 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_0ceedc21338d_31 (List.replicate 4 .no) = .clear := by decide
example : check_0ceedc21338d_31 (List.replicate 4 .unknown) = .pending := by decide
example : check_0ceedc21338d_31 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文
第六十条　信访人及其代理人应当遵守法律、法规，维护信访秩序，不得实施下列行为：
（一）在国家机关办公场所周围、公共场所非法聚集、滞留，围堵、冲击国家机关或者重要活动场所，强行冲闯公安机关设置的警戒带、警戒区，阻碍国家机关工作人员依法执行公务，妨碍国家机关正常活动；
（二）纠缠、骚扰、侮辱、谩骂、威胁、殴打国家机关工作人员及其他有关人员，擅自发布传播其个人或者亲属信息，妨碍人身自由，干扰正常生活；
（三）聚众闹事，策划、组织或者参加非法集会、游行、示威；
（四）拦截车辆或者静坐妨碍交通和社会秩序；
（五）伪造文件，造谣惑众或者诬告陷害他人；
（六）通过互联网或者其他媒体制作、复制、传播有关信访事项的虚假信息；
（七）携带危险物品、管制器具以及其他可能危害他人生命、财产安全的物品，投寄、投放不明物质，制造恐怖气氛或者以自杀、自残、传染疾病等相要挟；
（八）在信访接待场所滞留、寻衅滋事，或者将生活不能自理的人弃留在信访接待场所及其周围；
（九）煽动、串联、胁迫、利诱、幕后操纵他人信访或者以信访为名借机敛财；
（十）就不再受理的信访事项反复信访并缠闹不休；
（十一）其他违反法律、法规及公序良俗的行为。
分项禁止 · 「信访人及其代理人应当遵守法律、法规，维护信访秩序，不得实施下列行为：」
-/
def check_b6b5b679d27a_60 := review .prohibition 11
theorem rule_b6b5b679d27a_60 (xs : List Item) :
    check_b6b5b679d27a_60 xs = .prohibited ↔ xs.length = 11 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 11 xs
example : check_b6b5b679d27a_60 (.yes :: List.replicate 10 .unknown) = .prohibited := by decide
example : check_b6b5b679d27a_60 (List.replicate 11 .no) = .clear := by decide
example : check_b6b5b679d27a_60 (List.replicate 11 .unknown) = .pending := by decide
example : check_b6b5b679d27a_60 (List.replicate 10 .yes) = .wrongCount := by decide

/- 《江苏省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b124b7a81
原文
第二条　在本省行政区域内开展和参加全民健身活动，实施对全民健身活动的管理，适用本条例。
本条例所称的全民健身活动，是指政府倡导全体公民参加的，以增进身心健康为目的的群众性体育健身活动。
地域和事项 · 「在本省行政区域内开展和参加全民健身活动，实施对全民健身活动的管理，适用本条例。」
-/
def domain_1e18a7c7c51a_2 : Domain := ⟨"江苏省", "", "开展和参加全民健身活动，实施对全民健身活动的管理", false⟩
def check_1e18a7c7c51a_2 := route domain_1e18a7c7c51a_2
theorem rule_1e18a7c7c51a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1e18a7c7c51a_2 p c fact other = .included ↔ territory domain_1e18a7c7c51a_2 p c ∧
    fact domain_1e18a7c7c51a_2.subject = .yes ∧ (domain_1e18a7c7c51a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1e18a7c7c51a_2 p c fact other
example : check_1e18a7c7c51a_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_1e18a7c7c51a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1e18a7c7c51a_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb597245684e
原文
第二条　本省行政区域内城市轨道交通线路和站点、公共汽电车场站、二级以上汽车客运站管理范围内（以下统称场站），以及公共交通工具内的治安管理，适用本条例。
本条例所称公共交通，是指利用公共汽电车、城市轨道交通、出租汽车（包括巡游出租汽车、网络预约出租汽车）等公共交通工具为公众提供出行服务的交通运输方式。
地域和事项 · 「本省行政区域内城市轨道交通线路和站点、公共汽电车场站、二级以上汽车客运站管理范围内（以下统称场站），以及公共交通工具内的治安管理，适用本条例。」
-/
def domain_fc8eb89f6135_2 : Domain := ⟨"江苏省", "", "城市轨道交通线路和站点、公共汽电车场站、二级以上汽车客运站管理范围内（以下统称场站），以及公共交通工具内的治安管理", false⟩
def check_fc8eb89f6135_2 := route domain_fc8eb89f6135_2
theorem rule_fc8eb89f6135_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fc8eb89f6135_2 p c fact other = .included ↔ territory domain_fc8eb89f6135_2 p c ∧
    fact domain_fc8eb89f6135_2.subject = .yes ∧ (domain_fc8eb89f6135_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fc8eb89f6135_2 p c fact other
example : check_fc8eb89f6135_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_fc8eb89f6135_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fc8eb89f6135_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb597245684e
原文
第二十八条　任何单位和个人不得实施下列行为：
（一）擅自进入控制中心、车辆基地（车辆段、停车场）、城市轨道交通线路或者其他明示禁入的区域；
（二）擅自操作带有警示标识的按钮、开关装置，非紧急情况下动用应急或者安全装置；
（三）非法占用、堵塞、封闭场站、出入口或者安全疏散通道、消防车通道等应急通道；
（四）在城市轨道交通线路上放置、遗弃障碍物或者擅自飞行无人驾驶航空器；
（五）非法拦截或者强登、扒乘公共交通工具，影响公共交通工具正常行驶；
（六）拒不执行人民政府在突发事件等紧急情况下依法发布的决定、命令；
（七）遮挡、擅自移动、破坏、盗窃视频监控、应急报警等治安防范设施设备；
（八）篡改、隐匿、毁损公共交通运营数据；
（九）其他危害公共交通治安管理的行为。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_fc8eb89f6135_28 := review .prohibition 9
theorem rule_fc8eb89f6135_28 (xs : List Item) :
    check_fc8eb89f6135_28 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_fc8eb89f6135_28 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_fc8eb89f6135_28 (List.replicate 9 .no) = .clear := by decide
example : check_fc8eb89f6135_28 (List.replicate 9 .unknown) = .pending := by decide
example : check_fc8eb89f6135_28 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《江苏省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5203554d1bb5
原文
第二条　本省行政区域内公共图书馆的设立、运行、服务、保障监督等活动，适用本条例。
本条例所称公共图书馆，是指向社会公众免费开放，收集、整理、保存文献信息并提供查询、借阅及相关服务，开展社会教育的公共文化设施。
前款规定的文献信息包括图书报刊、音像制品、缩微制品、数字资源等。
地域和事项 · 「本省行政区域内公共图书馆的设立、运行、服务、保障监督等活动，适用本条例。」
-/
def domain_4e288de2f90d_2 : Domain := ⟨"江苏省", "", "公共图书馆的设立、运行、服务、保障监督等活动", false⟩
def check_4e288de2f90d_2 := route domain_4e288de2f90d_2
theorem rule_4e288de2f90d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4e288de2f90d_2 p c fact other = .included ↔ territory domain_4e288de2f90d_2 p c ∧
    fact domain_4e288de2f90d_2.subject = .yes ∧ (domain_4e288de2f90d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4e288de2f90d_2 p c fact other
example : check_4e288de2f90d_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_4e288de2f90d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4e288de2f90d_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a520ccf131ff8
原文
第十一条　娱乐、服务场所除符合本条例第十条规定外，还应当具备下列条件：
（一）设置的包厢、包间，应当在便于观察的位置安装展现室内整体环境的透明门窗，不得设置内锁装置；
（二）营业场所核定人数的人均面积不得低于二平方米；
（三）营业场所灯光设置符合国家规定；
（四）娱乐场所按照国家规定配备保安人员；
（五）在营业场所的大厅、包厢、包间内的显著位置悬挂含有禁毒、禁赌、禁止卖淫嫖娼等内容的警示标志，娱乐场所还应当悬挂未成年人禁入或者限入标志。
法律、行政法规对娱乐、服务场所的法定代表人、主要负责人及其他从业人员有从业限制的，从其规定。
分项义务 · 「娱乐、服务场所除符合本条例第十条规定外，还应当具备下列条件：」
-/
def check_7932f6c1a851_11 := review .obligation 5
theorem rule_7932f6c1a851_11 (xs : List Item) :
    check_7932f6c1a851_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_7932f6c1a851_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_7932f6c1a851_11 (List.replicate 5 .yes) = .clear := by decide
example : check_7932f6c1a851_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_7932f6c1a851_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江苏省公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a520ccf131ff8
原文
第十三条　游览、游乐场所除符合本条例第十条规定外，还应当具备下列条件：
（一）有分开设置的出入口通道；
（二）危险地段、水域设有安全标志和防护设施；
（三）设有广播设施，配有必要的救生人员和设备。
没有安全保障的区域，不得开展游览活动。
分项义务 · 「游览、游乐场所除符合本条例第十条规定外，还应当具备下列条件：」
-/
def check_7932f6c1a851_13 := review .obligation 3
theorem rule_7932f6c1a851_13 (xs : List Item) :
    check_7932f6c1a851_13 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_7932f6c1a851_13 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_7932f6c1a851_13 (List.replicate 3 .yes) = .clear := by decide
example : check_7932f6c1a851_13 (List.replicate 3 .unknown) = .pending := by decide
example : check_7932f6c1a851_13 (List.replicate 2 .no) = .wrongCount := by decide

/- 《江苏省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c99cb30a7a
原文
第二条　本省行政区域内公共文化服务的提供、保障以及相应的管理活动等，适用本条例。
地域和事项 · 「本省行政区域内公共文化服务的提供、保障以及相应的管理活动等，适用本条例。」
-/
def domain_17f09cc88a5e_2 : Domain := ⟨"江苏省", "", "公共文化服务的提供、保障以及相应的管理活动等", false⟩
def check_17f09cc88a5e_2 := route domain_17f09cc88a5e_2
theorem rule_17f09cc88a5e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_17f09cc88a5e_2 p c fact other = .included ↔ territory domain_17f09cc88a5e_2 p c ∧
    fact domain_17f09cc88a5e_2.subject = .yes ∧ (domain_17f09cc88a5e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_17f09cc88a5e_2 p c fact other
example : check_17f09cc88a5e_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_17f09cc88a5e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_17f09cc88a5e_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018431e85f821539
原文
第二条　本省行政区域内公共法律服务提供、保障及其监督管理，适用本条例。
本条例所称公共法律服务，是指为了保障公民、法人和其他组织在社会公共生活中的法律服务需求而提供的公共法律服务设施、服务产品、服务活动以及其他相关法律服务，包括政府提供、社会参与的基本公共法律服务，以及律师、公证、司法鉴定、仲裁等多元化专业化公共法律服务。
地域和事项 · 「本省行政区域内公共法律服务提供、保障及其监督管理，适用本条例。」
-/
def domain_0c30386814eb_2 : Domain := ⟨"江苏省", "", "公共法律服务提供、保障及其监督管理", false⟩
def check_0c30386814eb_2 := route domain_0c30386814eb_2
theorem rule_0c30386814eb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0c30386814eb_2 p c fact other = .included ↔ territory domain_0c30386814eb_2 p c ∧
    fact domain_0c30386814eb_2.subject = .yes ∧ (domain_0c30386814eb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0c30386814eb_2 p c fact other
example : check_0c30386814eb_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_0c30386814eb_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0c30386814eb_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省公证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c887f60967
原文
第二十一条　有下列情形之一的，公证员应当回避：
（一）公证员或者其近亲属是公证事项的当事人；
（二）公证员或者其近亲属与公证事项有利害关系。
当事人认为公证员有前款规定的情形，或者公证员与当事人有其他关系可能影响公正办证的，可以要求公证员回避。
公证员的回避，由公证机构负责人决定；公证机构负责人担任公证员的回避，由同级人民政府司法行政部门决定。
列举情形之一 · 「有下列情形之一的，公证员应当回避：」
-/
def check_0b7b3c3720a4_21 := review .alternative 2
theorem rule_0b7b3c3720a4_21 (xs : List Item) :
    check_0b7b3c3720a4_21 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_0b7b3c3720a4_21 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_0b7b3c3720a4_21 (List.replicate 2 .no) = .clear := by decide
example : check_0b7b3c3720a4_21 (List.replicate 2 .unknown) = .pending := by decide
example : check_0b7b3c3720a4_21 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文
第三十七条　公路及公路用地范围内禁止下列行为：
（一）利用公路桥梁进行带缆、牵拉、吊装等危及公路桥梁安全的施工作业，铺设高压电线和输送易燃、易爆或者其他有毒有害气体、液体的管道；
（二）在公路桥梁桥孔内堆放物品、明火作业、搭建各类设施；
（三）倾倒渣土、垃圾，焚烧物品；
（四）摆摊设点、堆放物品、打场晒粮、设置障碍、种植作物、放养牲畜、采石、取土、采空作业；
（五）挖沟引水、利用公路边沟排放污物，堵塞公路排水沟渠、填埋公路边沟；
（六）损坏、污染公路或者影响公路畅通的其他行为。
任何单位和个人未经交通运输主管部门批准，不得在公路用地范围内设置公路标志以外的其他标志。
分项禁止 · 「公路及公路用地范围内禁止下列行为：」
-/
def check_e1ae4f51926f_37 := review .prohibition 6
theorem rule_e1ae4f51926f_37 (xs : List Item) :
    check_e1ae4f51926f_37 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_e1ae4f51926f_37 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_e1ae4f51926f_37 (List.replicate 6 .no) = .clear := by decide
example : check_e1ae4f51926f_37 (List.replicate 6 .unknown) = .pending := by decide
example : check_e1ae4f51926f_37 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文
第二条　本省行政区域内养老服务以及相关监督管理活动，适用本条例。
本条例所称养老服务，是指在家庭成员以及其他赡养人、扶养人承担赡养、扶养义务的基础上，由政府和社会为老年人提供的生活照料、康复护理、健康管理、精神慰藉、紧急救援、安宁疗护等服务。
地域和事项 · 「本省行政区域内养老服务以及相关监督管理活动，适用本条例。」
-/
def domain_56e31841522b_2 : Domain := ⟨"江苏省", "", "养老服务以及相关监督管理活动", false⟩
def check_56e31841522b_2 := route domain_56e31841522b_2
theorem rule_56e31841522b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_56e31841522b_2 p c fact other = .included ↔ territory domain_56e31841522b_2 p c ∧
    fact domain_56e31841522b_2.subject = .yes ∧ (domain_56e31841522b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_56e31841522b_2 p c fact other
example : check_56e31841522b_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_56e31841522b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_56e31841522b_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c41eb50eab
原文
第三条　在本省行政区域内从事农业机械生产、推广、销售、使用、维修等活动，适用本条例。
地域和事项 · 「在本省行政区域内从事农业机械生产、推广、销售、使用、维修等活动，适用本条例。」
-/
def domain_6b293e4f4efd_3 : Domain := ⟨"江苏省", "", "从事农业机械生产、推广、销售、使用、维修等活动", false⟩
def check_6b293e4f4efd_3 := route domain_6b293e4f4efd_3
theorem rule_6b293e4f4efd_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6b293e4f4efd_3 p c fact other = .included ↔ territory domain_6b293e4f4efd_3 p c ∧
    fact domain_6b293e4f4efd_3.subject = .yes ∧ (domain_6b293e4f4efd_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_6b293e4f4efd_3 p c fact other
example : check_6b293e4f4efd_3 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_6b293e4f4efd_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6b293e4f4efd_3 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省农业综合开发管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bb53ae0cc5
原文
第二条　在本省行政区域内从事农业综合开发及其监督管理，适用本条例。
本条例所称农业综合开发，是指经国家或者省农业综合开发主管部门批准立项，并利用农业综合开发财政资金和其他资金，对农业资源进行综合开发利用的活动。
地域和事项 · 「在本省行政区域内从事农业综合开发及其监督管理，适用本条例。」
-/
def domain_10687ce7411d_2 : Domain := ⟨"江苏省", "", "从事农业综合开发及其监督管理", false⟩
def check_10687ce7411d_2 := route domain_10687ce7411d_2
theorem rule_10687ce7411d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_10687ce7411d_2 p c fact other = .included ↔ territory domain_10687ce7411d_2 p c ∧
    fact domain_10687ce7411d_2.subject = .yes ∧ (domain_10687ce7411d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_10687ce7411d_2 p c fact other
example : check_10687ce7411d_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_10687ce7411d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_10687ce7411d_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文
第二条　本条例适用于本省行政区域内农村公路的规划、建设、管理、养护和运营及其相关活动。
本条例所称农村公路，是指纳入农村公路规划，按照国家和省有关公路工程技术标准修建的县道、乡道、村道及其附属设施。
地域和事项 · 「本条例适用于本省行政区域内农村公路的规划、建设、管理、养护和运营及其相关活动。」
-/
def domain_d1053381eeca_2 : Domain := ⟨"江苏省", "", "农村公路的规划、建设、管理、养护和运营及其相关活动", false⟩
def check_d1053381eeca_2 := route domain_d1053381eeca_2
theorem rule_d1053381eeca_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d1053381eeca_2 p c fact other = .included ↔ territory domain_d1053381eeca_2 p c ∧
    fact domain_d1053381eeca_2.subject = .yes ∧ (domain_d1053381eeca_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d1053381eeca_2 p c fact other
example : check_d1053381eeca_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_d1053381eeca_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d1053381eeca_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文
第二十七条　在村道及其用地范围内禁止下列行为：
（一）收费、非法设卡；
（二）摆摊设点、堆放物品、设置障碍、挖沟引水、放养牲畜、采石、取土、采空作业、焚烧物品；
（三）打谷晒场、漫路灌溉、作业种植、焚烧秸秆等废弃物、堆粪沤肥、撒漏污物；
（四）利用公路桥梁进行带缆、牵拉、吊装等施工作业或者设置高压电力线和易燃易爆的管线；
（五）在公路桥梁桥孔、通道内堆放易燃易爆物品、明火作业、搭建各类设施；
（六）铁轮车、履带车和其他可能损害公路路面的机具在村道上行驶；
（七）车辆在运输货物着地的情况下行驶；
（八）损坏或者擅自移动、涂改附属设施；
（九）倾倒垃圾、利用公路边沟排放污物；
（十）其他损坏、污染村道和严重影响村道畅通、危及村道安全的行为。
农业机械因作业需要在村道上短距离行驶或者军用车辆执行任务需要在村道上行驶的，可以不受前款第六项限制，但应当采取安全保护措施；对村道造成损坏的，应当按照损坏程度给予相应的经济补偿，用于村道的修复。
分项禁止 · 「在村道及其用地范围内禁止下列行为：」
-/
def check_d1053381eeca_27 := review .prohibition 10
theorem rule_d1053381eeca_27 (xs : List Item) :
    check_d1053381eeca_27 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_d1053381eeca_27 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_d1053381eeca_27 (List.replicate 10 .no) = .clear := by decide
example : check_d1053381eeca_27 (List.replicate 10 .unknown) = .pending := by decide
example : check_d1053381eeca_27 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《江苏省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c644350714
原文
第二条　本条例适用于本省行政区域内的农村扶贫开发。
本条例所称农村扶贫开发，是指国家机关、社会各界通过财政支持、产业扶持、挂钩帮扶，完善基础设施，改善生产、生活条件和教育、医疗卫生条件，开展技能培训，促进转移就业等措施，帮助扶贫开发对象提高自我发展能力，实现脱贫致富的活动。
地域和事项 · 「本条例适用于本省行政区域内的农村扶贫开发。」
-/
def domain_bd0e0ea9d2b9_2 : Domain := ⟨"江苏省", "", "的农村扶贫开发", false⟩
def check_bd0e0ea9d2b9_2 := route domain_bd0e0ea9d2b9_2
theorem rule_bd0e0ea9d2b9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bd0e0ea9d2b9_2 p c fact other = .included ↔ territory domain_bd0e0ea9d2b9_2 p c ∧
    fact domain_bd0e0ea9d2b9_2.subject = .yes ∧ (domain_bd0e0ea9d2b9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bd0e0ea9d2b9_2 p c fact other
example : check_bd0e0ea9d2b9_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_bd0e0ea9d2b9_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bd0e0ea9d2b9_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文
第二条　本省行政区域内农村水利的规划和建设、工程设施管理和运行维护等活动，适用本条例。
本条例所称农村水利，是指为了加强农村河道管理和保护，防治农村旱涝灾害，提高农田灌溉排涝能力，保障农村居民饮用水安全，改善农村水生态环境等采取的工程措施和其他相关措施。
地域和事项 · 「本省行政区域内农村水利的规划和建设、工程设施管理和运行维护等活动，适用本条例。」
-/
def domain_f9e081984c0b_2 : Domain := ⟨"江苏省", "", "农村水利的规划和建设、工程设施管理和运行维护等活动", false⟩
def check_f9e081984c0b_2 := route domain_f9e081984c0b_2
theorem rule_f9e081984c0b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f9e081984c0b_2 p c fact other = .included ↔ territory domain_f9e081984c0b_2 p c ∧
    fact domain_f9e081984c0b_2.subject = .yes ∧ (domain_f9e081984c0b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f9e081984c0b_2 p c fact other
example : check_f9e081984c0b_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_f9e081984c0b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f9e081984c0b_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文
第二条　本省行政区域内村集体资产的管理，适用本条例。
本条例所称农村集体资产，是指村农民集体所有的资产，包括资源性资产、经营性资产和非经营性资产。
本条例所称农村集体经济组织，是指村集体成员以生产资料集体所有制为基础建立的社区性合作经济组织。
地域和事项 · 「本省行政区域内村集体资产的管理，适用本条例。」
-/
def domain_59d375b99fa9_2 : Domain := ⟨"江苏省", "", "村集体资产的管理", false⟩
def check_59d375b99fa9_2 := route domain_59d375b99fa9_2
theorem rule_59d375b99fa9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_59d375b99fa9_2 p c fact other = .included ↔ territory domain_59d375b99fa9_2 p c ∧
    fact domain_59d375b99fa9_2.subject = .yes ∧ (domain_59d375b99fa9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_59d375b99fa9_2 p c fact other
example : check_59d375b99fa9_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_59d375b99fa9_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_59d375b99fa9_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文
第八条　农村集体经济组织章程应当符合宪法、法律、法规和国家政策，不得有侵犯农村集体经济组织成员的人身权利、民主权利和合法财产权利的内容。制定以及修改通过的章程应当报乡镇人民政府备案。
章程应当载明下列事项：
（一）名称和住所；
（二）职责范围；
（三）资产情况；
（四）成员身份取得、保留、丧失的条件和程序；
（五）成员权利与义务；
（六）组织机构及其议事规则；
（七）成员大会的组成以及成员代表大会代表的产生、更换的方式；
（八）财务管理制度；
（九）收益分配制度；
（十）合并、分立、解散事宜；
（十一）章程修改程序；
（十二）公开制度；
（十三）其他有关事项。
分项义务 · 「章程应当载明下列事项：」
-/
def check_59d375b99fa9_8 := review .obligation 13
theorem rule_59d375b99fa9_8 (xs : List Item) :
    check_59d375b99fa9_8 xs = .unmet ↔ xs.length = 13 ∧ Item.no ∈ xs :=
  finding_iff .obligation 13 xs
example : check_59d375b99fa9_8 (.no :: List.replicate 12 .unknown) = .unmet := by decide
example : check_59d375b99fa9_8 (List.replicate 13 .yes) = .clear := by decide
example : check_59d375b99fa9_8 (List.replicate 13 .unknown) = .pending := by decide
example : check_59d375b99fa9_8 (List.replicate 12 .no) = .wrongCount := by decide

/- 《江苏省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca2554e017ca609f54408e0
原文
第二条　本省行政区域内农民专业合作社的组织运行、促进发展、监督管理等活动，适用本条例。
本条例所称农民专业合作社，是指在农村家庭承包经营基础上，农产品的生产经营者或者农业生产经营服务的提供者、利用者，自愿联合、民主管理的互助性经济组织。
地域和事项 · 「本省行政区域内农民专业合作社的组织运行、促进发展、监督管理等活动，适用本条例。」
-/
def domain_fdf7ffda665f_2 : Domain := ⟨"江苏省", "", "农民专业合作社的组织运行、促进发展、监督管理等活动", false⟩
def check_fdf7ffda665f_2 := route domain_fdf7ffda665f_2
theorem rule_fdf7ffda665f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fdf7ffda665f_2 p c fact other = .included ↔ territory domain_fdf7ffda665f_2 p c ∧
    fact domain_fdf7ffda665f_2.subject = .yes ∧ (domain_fdf7ffda665f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fdf7ffda665f_2 p c fact other
example : check_fdf7ffda665f_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_fdf7ffda665f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fdf7ffda665f_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca2554e017ca609f54408e0
原文
第四十二条　农民专业合作社有下列情形之一的，由登记机关列入经营异常名录：
（一）未按照规定的期限报送年度报告并公示；
（二）年度报告公示信息隐瞒真实情况、弄虚作假；
（三）通过其登记的住所无法取得联系。
登记机关应当在规定的时间内作出将其列入经营异常名录的决定，并通过国家企业信用信息公示系统向社会公示。
列举情形之一 · 「农民专业合作社有下列情形之一的，由登记机关列入经营异常名录：」
-/
def check_fdf7ffda665f_42 := review .alternative 3
theorem rule_fdf7ffda665f_42 (xs : List Item) :
    check_fdf7ffda665f_42 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_fdf7ffda665f_42 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_fdf7ffda665f_42 (List.replicate 3 .no) = .clear := by decide
example : check_fdf7ffda665f_42 (List.replicate 3 .unknown) = .pending := by decide
example : check_fdf7ffda665f_42 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《江苏省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b78215b182c
原文
第二十条　对封锁的疫点、疫区，应当采取下列措施：
（一）对染疫、病死动物以及易感染的同群动物，进行扑杀、销毁或者作无害化处理；
（二）禁止易感染的动物、动物产品运出疫区以及易感染的动物进入疫区；
（三）对易感染的动物进行疫病普查、监测，并按照规定实施紧急免疫注射；
（四）疫点出入口和出入疫区的交通要道应当设置明显标志、配备消毒设施，对出入疫点、疫区的人员、运载工具和有关物品进行消毒；
（五）疫点、疫区内的动物运载工具、用具、圈舍、场地以及动物粪便、垫料、受污染的物品，应当作消毒等无害化处理；
（六）停止与疫情有关的动物屠宰和动物、动物产品的交易。
封锁疫点、疫区所采取的措施应当符合环境保护的要求。
分项义务 · 「对封锁的疫点、疫区，应当采取下列措施：」
-/
def check_1328765c49c7_20 := review .obligation 6
theorem rule_1328765c49c7_20 (xs : List Item) :
    check_1328765c49c7_20 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_1328765c49c7_20 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_1328765c49c7_20 (List.replicate 6 .yes) = .clear := by decide
example : check_1328765c49c7_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_1328765c49c7_20 (List.replicate 5 .no) = .wrongCount := by decide

/- 《江苏省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
原文
第三十条　有下列情形之一的，劳动合同可以中止：
（一）经双方当事人协商一致的；
（二）劳动者因涉嫌违法犯罪被限制人身自由的；
（三）劳动合同因不可抗力暂时不能履行的；
（四）法律、法规规定的其他情形。
劳动合同中止期间，劳动关系保留，劳动合同暂停履行，用人单位可以不支付劳动报酬并停止缴纳社会保险费。劳动合同中止期间不计算为劳动者在用人单位的工作年限。
劳动合同中止情形消失，除已经无法履行的外，应当恢复履行。
列举情形之一 · 「有下列情形之一的，劳动合同可以中止：」
-/
def check_8878110c6bcf_30 := review .alternative 4
theorem rule_8878110c6bcf_30 (xs : List Item) :
    check_8878110c6bcf_30 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_8878110c6bcf_30 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_8878110c6bcf_30 (List.replicate 4 .no) = .clear := by decide
example : check_8878110c6bcf_30 (List.replicate 4 .unknown) = .pending := by decide
example : check_8878110c6bcf_30 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文
第二条　本省行政区域内医疗保障的参保筹资、待遇支付、基金运行、医药管理、公共服务以及相关监督管理活动，适用本条例。
地域和事项 · 「本省行政区域内医疗保障的参保筹资、待遇支付、基金运行、医药管理、公共服务以及相关监督管理活动，适用本条例。」
-/
def domain_270edf5e71bd_2 : Domain := ⟨"江苏省", "", "医疗保障的参保筹资、待遇支付、基金运行、医药管理、公共服务以及相关监督管理活动", false⟩
def check_270edf5e71bd_2 := route domain_270edf5e71bd_2
theorem rule_270edf5e71bd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_270edf5e71bd_2 p c fact other = .included ↔ territory domain_270edf5e71bd_2 p c ∧
    fact domain_270edf5e71bd_2.subject = .yes ∧ (domain_270edf5e71bd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_270edf5e71bd_2 p c fact other
example : check_270edf5e71bd_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_270edf5e71bd_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_270edf5e71bd_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文
第四十五条　定点医疗机构不得实施下列行为：
（一）分解住院、挂床住院；
（二）违反诊疗规范过度诊疗、过度检查、分解处方、超量开药、重复开药或者提供其他不必要的医药服务；
（三）重复收费、超标准收费、分解项目收费；
（四）串换药品、医用耗材、诊疗项目和服务设施；
（五）诱导、协助他人冒名或者虚假就医、购药；
（六）高套病种编码，转嫁住院费用；
（七）造成医疗保障基金损失的其他违法行为。
分项禁止 · 「定点医疗机构不得实施下列行为：」
-/
def check_270edf5e71bd_45 := review .prohibition 7
theorem rule_270edf5e71bd_45 (xs : List Item) :
    check_270edf5e71bd_45 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_270edf5e71bd_45 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_270edf5e71bd_45 (List.replicate 7 .no) = .clear := by decide
example : check_270edf5e71bd_45 (List.replicate 7 .unknown) = .pending := by decide
example : check_270edf5e71bd_45 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文
第二条　本省行政区域内医疗纠纷的预防与处理，适用本条例。
本条例所称医疗纠纷，是指医患双方因诊断、治疗、护理等诊疗活动引发的争议。
地域和事项 · 「本省行政区域内医疗纠纷的预防与处理，适用本条例。」
-/
def domain_140d761491b5_2 : Domain := ⟨"江苏省", "", "医疗纠纷的预防与处理", false⟩
def check_140d761491b5_2 := route domain_140d761491b5_2
theorem rule_140d761491b5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_140d761491b5_2 p c fact other = .included ↔ territory domain_140d761491b5_2 p c ∧
    fact domain_140d761491b5_2.subject = .yes ∧ (domain_140d761491b5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_140d761491b5_2 p c fact other
example : check_140d761491b5_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_140d761491b5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_140d761491b5_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文
第十六条　患者及其近亲属应当遵守下列规定：
（一）遵守医疗机构相关管理制度，尊重医务人员；
（二）如实向医务人员陈述病情病史；
（三）配合医务人员进行诊断、治疗和护理；
（四）按照规定签署相关知情同意书；
（五）遵从医疗机构按照有关规定作出的要求患者转诊或者出院的安排；
（六）按照规定支付医疗费用；
（七）对医疗行为有异议的，通过合法途径表达意见和诉求。
患者及其近亲属不得强行要求医疗机构实施超出其执业范围或者救治能力的医疗行为。
分项义务 · 「患者及其近亲属应当遵守下列规定：」
-/
def check_140d761491b5_16 := review .obligation 7
theorem rule_140d761491b5_16 (xs : List Item) :
    check_140d761491b5_16 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_140d761491b5_16 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_140d761491b5_16 (List.replicate 7 .yes) = .clear := by decide
example : check_140d761491b5_16 (List.replicate 7 .unknown) = .pending := by decide
example : check_140d761491b5_16 (List.replicate 6 .no) = .wrongCount := by decide

/- 《江苏省历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808
原文
第二条　本省行政区域内历史文化名城、名镇和历史文化保护区的保护，适用本条例。
本条例所称历史文化名城，是指经国务院或者省人民政府批准并公布的保存文物古迹特别丰富、具有重要历史文化价值或者革命纪念意义的城市。
本条例所称历史文化名镇，是指经省人民政府批准并公布的保存文物古迹较为丰富、具有重要历史文化价值的建制镇和集镇。
本条例所称历史文化保护区，是指经省人民政府批准并公布的文物古迹比较集中，能够比较完整地反映一定历史时期的传统风貌和地方、民族特色的街区、建筑群、村落、水系等。
地域和事项 · 「本省行政区域内历史文化名城、名镇和历史文化保护区的保护，适用本条例。」
-/
def domain_2890a8c09f0c_2 : Domain := ⟨"江苏省", "", "历史文化名城、名镇和历史文化保护区的保护", false⟩
def check_2890a8c09f0c_2 := route domain_2890a8c09f0c_2
theorem rule_2890a8c09f0c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2890a8c09f0c_2 p c fact other = .included ↔ territory domain_2890a8c09f0c_2 p c ∧
    fact domain_2890a8c09f0c_2.subject = .yes ∧ (domain_2890a8c09f0c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2890a8c09f0c_2 p c fact other
example : check_2890a8c09f0c_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_2890a8c09f0c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2890a8c09f0c_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
原文
第二条　本条例适用于本省行政区域内家庭暴力预防、处置、受害人救助等相关工作。
地域和事项 · 「本条例适用于本省行政区域内家庭暴力预防、处置、受害人救助等相关工作。」
-/
def domain_dd8c7fba045f_2 : Domain := ⟨"江苏省", "", "家庭暴力预防、处置、受害人救助等相关工作", false⟩
def check_dd8c7fba045f_2 := route domain_dd8c7fba045f_2
theorem rule_dd8c7fba045f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dd8c7fba045f_2 p c fact other = .included ↔ territory domain_dd8c7fba045f_2 p c ∧
    fact domain_dd8c7fba045f_2.subject = .yes ∧ (domain_dd8c7fba045f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dd8c7fba045f_2 p c fact other
example : check_dd8c7fba045f_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_dd8c7fba045f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dd8c7fba045f_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
原文
第七条　县级以上地方人民政府负责妇女儿童工作的机构，负责组织、协调、指导、督促有关部门做好反家庭暴力工作，具体履行下列职责：
（一）组织建立发现报告、联防联动、关爱服务、舆情应对、督查推进等反家庭暴力工作机制；
（二）组织召开反家庭暴力专题会议，研究反家庭暴力工作中的重大问题；
（三）组织开展反家庭暴力法律法规宣传、信息统计和培训工作；
（四）建立健全家庭暴力受害人心理辅导、法律服务、临时庇护、就学帮助、就业指导等综合救助服务机制；
（五）开展对反家庭暴力工作的监督检查，按照有关规定表彰在反家庭暴力工作中成绩显著的单位和个人；
（六）开展反家庭暴力的其他相关工作。
分项义务 · 「县级以上地方人民政府负责妇女儿童工作的机构，负责组织、协调、指导、督促有关部门做好反家庭暴力工作，具体履行下列职责：」
-/
def check_dd8c7fba045f_7 := review .obligation 6
theorem rule_dd8c7fba045f_7 (xs : List Item) :
    check_dd8c7fba045f_7 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_dd8c7fba045f_7 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_dd8c7fba045f_7 (List.replicate 6 .yes) = .clear := by decide
example : check_dd8c7fba045f_7 (List.replicate 6 .unknown) = .pending := by decide
example : check_dd8c7fba045f_7 (List.replicate 5 .no) = .wrongCount := by decide

/- 《江苏省反间谍安全防范工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a40ca2e3ee6
原文
第二条　本省行政区域内反间谍安全防范工作，适用本条例。
本条例所称反间谍安全防范工作，是指在各级党委、人民政府领导和国家安全机关的协调指导下，加强国家安全人民防线建设，组织动员机关、团体、企业事业单位和其他组织以及公民防范、制止间谍行为，维护国家安全的活动。
地域和事项 · 「本省行政区域内反间谍安全防范工作，适用本条例。」
-/
def domain_563c5e062326_2 : Domain := ⟨"江苏省", "", "反间谍安全防范工作", false⟩
def check_563c5e062326_2 := route domain_563c5e062326_2
theorem rule_563c5e062326_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_563c5e062326_2 p c fact other = .included ↔ territory domain_563c5e062326_2 p c ∧
    fact domain_563c5e062326_2.subject = .yes ∧ (domain_563c5e062326_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_563c5e062326_2 p c fact other
example : check_563c5e062326_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_563c5e062326_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_563c5e062326_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d50d12e3bfd
原文
第二条　本省行政区域内发展规划以及细化落实发展规划的专项规划、区域规划的编制、实施和监督管理活动，适用本条例。
本条例所称发展规划，是指国民经济和社会发展规划纲要。
地域和事项 · 「本省行政区域内发展规划以及细化落实发展规划的专项规划、区域规划的编制、实施和监督管理活动，适用本条例。」
-/
def domain_e55bd150b552_2 : Domain := ⟨"江苏省", "", "发展规划以及细化落实发展规划的专项规划、区域规划的编制、实施和监督管理活动", false⟩
def check_e55bd150b552_2 := route domain_e55bd150b552_2
theorem rule_e55bd150b552_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e55bd150b552_2 p c fact other = .included ↔ territory domain_e55bd150b552_2 p c ∧
    fact domain_e55bd150b552_2.subject = .yes ∧ (domain_e55bd150b552_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e55bd150b552_2 p c fact other
example : check_e55bd150b552_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_e55bd150b552_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e55bd150b552_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d50d12e3bfd
原文
第七条　发展规划是以本行政区域国民经济和社会发展为对象编制的规划，是地方各级人民政府履行经济调节、市场监管、社会管理、公共服务、生态环境保护职能的依据；规划期为五年，可以展望到十年以上。
发展规划应当包括下列内容：
（一）上一规划期的发展情况，下一规划期的发展环境和条件；
（二）指导思想、发展方针、发展目标和指标体系；
（三）重大战略和重大举措时空安排，空间战略格局、空间结构优化方向以及重大生产力布局；
（四）主要任务、发展重点和相关政策；
（五）规划实施的保障措施。
指标体系应当包括预期性指标和约束性指标。各级发展规划的约束性指标和主要预期性指标名称应当一致，指标值应当衔接。
分项义务 · 「发展规划应当包括下列内容：」
-/
def check_e55bd150b552_7 := review .obligation 5
theorem rule_e55bd150b552_7 (xs : List Item) :
    check_e55bd150b552_7 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_e55bd150b552_7 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_e55bd150b552_7 (List.replicate 5 .yes) = .clear := by decide
example : check_e55bd150b552_7 (List.replicate 5 .unknown) = .pending := by decide
example : check_e55bd150b552_7 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江苏省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d50d12e3bfd
原文
第九条　区域规划是发展规划在特定区域的细化落实，是以跨行政区域的特定区域国民经济和社会发展为对象编制的规划，是指导特定区域发展、制定相关政策、编制特定区域内各级各类规划的依据；规划期一般为五年到十年。
区域规划应当包括下列内容：
（一）人口、经济增长、资源环境承载能力分析和预测；
（二）区域发展战略定位、总体部署和生产力布局；
（三）各类经济社会发展功能区划定；
（四）基础设施、公共服务、资源利用、生态环境保护和安全保障；
（五）区域协同发展和跨区域合作；
（六）规划实施的保障措施。
分项义务 · 「区域规划应当包括下列内容：」
-/
def check_e55bd150b552_9 := review .obligation 6
theorem rule_e55bd150b552_9 (xs : List Item) :
    check_e55bd150b552_9 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_e55bd150b552_9 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_e55bd150b552_9 (List.replicate 6 .yes) = .clear := by decide
example : check_e55bd150b552_9 (List.replicate 6 .unknown) = .pending := by decide
example : check_e55bd150b552_9 (List.replicate 5 .no) = .wrongCount := by decide

/- 《江苏省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d50d12e3bfd
原文
第十七条　发展规划以及专项规划、区域规划草案的衔接协调应当遵守下列规定：
（一）发展规划草案与上一级发展规划、上一级人民政府批准的相关规划衔接协调；
（二）专项规划草案与同级发展规划、上一级相关专项规划衔接协调；
（三）区域规划草案与同级发展规划衔接协调。
下级发展规划草案与上级发展规划、相关上位规划相抵触的，专项规划、区域规划草案与同级发展规划、相关上位规划相抵触的，应当修改。
分项义务 · 「发展规划以及专项规划、区域规划草案的衔接协调应当遵守下列规定：」
-/
def check_e55bd150b552_17 := review .obligation 3
theorem rule_e55bd150b552_17 (xs : List Item) :
    check_e55bd150b552_17 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_e55bd150b552_17 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_e55bd150b552_17 (List.replicate 3 .yes) = .clear := by decide
example : check_e55bd150b552_17 (List.replicate 3 .unknown) = .pending := by decide
example : check_e55bd150b552_17 (List.replicate 2 .no) = .wrongCount := by decide

/- 《江苏省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d50d12e3bfd
原文
第二十九条　经依法批准或者决定的发展规划以及专项规划、区域规划，未经法定程序不得调整修订。有下列情形之一的，可以进行调整修订：
（一）上一级规划调整修订；
（二）经过中期评估需要调整修订；
（三）国家和省发展战略、发展布局进行重大调整；
（四）因经济形势发生重大变化导致宏观调控政策取向和主要目标、重点任务等必须作出重大调整；
（五）发生特别重大自然灾害、全局性重大公共安全事件或者进入紧急状态等特殊情况导致规划无法正常执行或者完成；
（六）规划之间相互矛盾导致规划相关目标或者任务无法实施；
（七）法律、法规规定的其他情形。
调整修订规划，由规划编制或者拟订部门提出调整修订方案，并经过衔接协调、专家论证以及征求意见后，按照本条例第十九条规定提请批准或者决定。
发展规划调整修订后，相关的专项规划、区域规划应当同步进行调整修订。
列举情形之一 · 「有下列情形之一的，可以进行调整修订：」
-/
def check_e55bd150b552_29 := review .alternative 7
theorem rule_e55bd150b552_29 (xs : List Item) :
    check_e55bd150b552_29 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_e55bd150b552_29 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_e55bd150b552_29 (List.replicate 7 .no) = .clear := by decide
example : check_e55bd150b552_29 (List.replicate 7 .unknown) = .pending := by decide
example : check_e55bd150b552_29 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《江苏省发展高新技术条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc99cefc148c3
原文
第五条　本条例适用于本省行政区域内的国家机关、企业事业单位、社会团体、其他组织和公民。
地域和事项 · 「本条例适用于本省行政区域内的国家机关、企业事业单位、社会团体、其他组织和公民。」
-/
def domain_84326c0042c0_5 : Domain := ⟨"江苏省", "", "的国家机关、企业事业单位、社会团体、其他组织和公民", false⟩
def check_84326c0042c0_5 := route domain_84326c0042c0_5
theorem rule_84326c0042c0_5 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_84326c0042c0_5 p c fact other = .included ↔ territory domain_84326c0042c0_5 p c ∧
    fact domain_84326c0042c0_5.subject = .yes ∧ (domain_84326c0042c0_5.hasReferral = false ∨ other = .no) :=
  included_iff domain_84326c0042c0_5 p c fact other
example : check_84326c0042c0_5 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_84326c0042c0_5 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_84326c0042c0_5 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文
第三十条　有下列情形之一的，鉴定机构可以根据委托人的要求进行补充鉴定：
（一）原委托鉴定事项有遗漏；
（二）委托人就原委托鉴定事项提供新的鉴定材料；
（三）需要补充鉴定的其他情形。
补充鉴定是原委托鉴定的组成部分，一般应当由原鉴定人进行。
列举情形之一 · 「有下列情形之一的，鉴定机构可以根据委托人的要求进行补充鉴定：」
-/
def check_8fa0cd95c18d_30 := review .alternative 3
theorem rule_8fa0cd95c18d_30 (xs : List Item) :
    check_8fa0cd95c18d_30 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_8fa0cd95c18d_30 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_8fa0cd95c18d_30 (List.replicate 3 .no) = .clear := by decide
example : check_8fa0cd95c18d_30 (List.replicate 3 .unknown) = .pending := by decide
example : check_8fa0cd95c18d_30 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文
第三十一条　有下列情形之一的，鉴定机构可以终止鉴定：
（一）发现鉴定事项存在本条例第二十二条规定的不得接受委托的情形；
（二）被鉴定人不予配合，致使鉴定无法继续进行；
（三）拒绝缴纳鉴定费用；
（四）因不可抗力致使鉴定无法继续进行；
（五）司法鉴定协议书约定终止鉴定的其他情形。
终止鉴定的，鉴定机构应当书面告知委托人，说明理由，退还鉴定材料并按照约定退还鉴定费用。
列举情形之一 · 「有下列情形之一的，鉴定机构可以终止鉴定：」
-/
def check_8fa0cd95c18d_31 := review .alternative 5
theorem rule_8fa0cd95c18d_31 (xs : List Item) :
    check_8fa0cd95c18d_31 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_8fa0cd95c18d_31 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_8fa0cd95c18d_31 (List.replicate 5 .no) = .clear := by decide
example : check_8fa0cd95c18d_31 (List.replicate 5 .unknown) = .pending := by decide
example : check_8fa0cd95c18d_31 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《江苏省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2bb9e721bf
原文
第二条　本省行政区域内开展哲学社会科学学术研究与学科建设、应用研究与成果转化、传播与普及，以及保障与激励、监督与管理等活动，适用本条例。
地域和事项 · 「本省行政区域内开展哲学社会科学学术研究与学科建设、应用研究与成果转化、传播与普及，以及保障与激励、监督与管理等活动，适用本条例。」
-/
def domain_2d0a2d9c3018_2 : Domain := ⟨"江苏省", "", "开展哲学社会科学学术研究与学科建设、应用研究与成果转化、传播与普及，以及保障与激励、监督与管理等活动", false⟩
def check_2d0a2d9c3018_2 := route domain_2d0a2d9c3018_2
theorem rule_2d0a2d9c3018_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2d0a2d9c3018_2 p c fact other = .included ↔ territory domain_2d0a2d9c3018_2 p c ∧
    fact domain_2d0a2d9c3018_2.subject = .yes ∧ (domain_2d0a2d9c3018_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2d0a2d9c3018_2 p c fact other
example : check_2d0a2d9c3018_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_2d0a2d9c3018_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2d0a2d9c3018_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee4c8e9202ce
原文
第六条　县级以上地方全民国防教育主管部门履行下列职责：
（一）组织宣传和贯彻落实有关国防教育的法律、法规和政策；
（二）制定和组织实施国防教育规划和计划；
（三）协调和研究解决国防教育方面的重大问题；
（四）组织开展国防教育重大活动，对有关部门和单位的国防教育工作进行指导和监督检查；
（五）总结推广国防教育工作经验，表彰国防教育先进典型；
（六）组织开展国防教育理论研究。
分项义务 · 「县级以上地方全民国防教育主管部门履行下列职责：」
-/
def check_3954124550da_6 := review .obligation 6
theorem rule_3954124550da_6 (xs : List Item) :
    check_3954124550da_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_3954124550da_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_3954124550da_6 (List.replicate 6 .yes) = .clear := by decide
example : check_3954124550da_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_3954124550da_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文
第二条　本省行政区域内从事土壤污染防治及相关活动，适用本条例。
地域和事项 · 「本省行政区域内从事土壤污染防治及相关活动，适用本条例。」
-/
def domain_0a2b1f5bf235_2 : Domain := ⟨"江苏省", "", "从事土壤污染防治及相关活动", false⟩
def check_0a2b1f5bf235_2 := route domain_0a2b1f5bf235_2
theorem rule_0a2b1f5bf235_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0a2b1f5bf235_2 p c fact other = .included ↔ territory domain_0a2b1f5bf235_2 p c ∧
    fact domain_0a2b1f5bf235_2.subject = .yes ∧ (domain_0a2b1f5bf235_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0a2b1f5bf235_2 p c fact other
example : check_0a2b1f5bf235_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_0a2b1f5bf235_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0a2b1f5bf235_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文
第六十二条　有下列情形之一，省生态环境主管部门会同有关部门应当按照规定约谈设区的市、县（市、区）人民政府及其有关部门主要负责人，要求其采取措施限期整改：
（一）土壤及地下水环境质量恶化的；
（二）未完成受污染耕地或者建设用地安全利用率目标的；
（三）存在违法开发建设，造成严重社会影响和经济损失的；
（四）未按照法定程序开展土壤污染状况调查、风险评估、风险管控、修复、效果评估、后期管理等活动，造成不良影响的；
（五）其他土壤污染问题突出、防治工作不力、公众反映强烈，依法应当约谈的情形。
约谈整改情况应当向社会公开。
列举情形之一 · 「有下列情形之一，省生态环境主管部门会同有关部门应当按照规定约谈设区的市、县（市、区）人民政府及其有关部门主要负责人，要求其采取措施限期整改：」
-/
def check_0a2b1f5bf235_62 := review .alternative 5
theorem rule_0a2b1f5bf235_62 (xs : List Item) :
    check_0a2b1f5bf235_62 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_0a2b1f5bf235_62 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_0a2b1f5bf235_62 (List.replicate 5 .no) = .clear := by decide
example : check_0a2b1f5bf235_62 (List.replicate 5 .unknown) = .pending := by decide
example : check_0a2b1f5bf235_62 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《江苏省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194168303c658e2
原文
第二条　本省行政区域内地下水调查与规划、节约与保护、超采治理、污染防治、监督管理等活动，适用本条例。
地域和事项 · 「本省行政区域内地下水调查与规划、节约与保护、超采治理、污染防治、监督管理等活动，适用本条例。」
-/
def domain_3aa230e66e8c_2 : Domain := ⟨"江苏省", "", "地下水调查与规划、节约与保护、超采治理、污染防治、监督管理等活动", false⟩
def check_3aa230e66e8c_2 := route domain_3aa230e66e8c_2
theorem rule_3aa230e66e8c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3aa230e66e8c_2 p c fact other = .included ↔ territory domain_3aa230e66e8c_2 p c ∧
    fact domain_3aa230e66e8c_2.subject = .yes ∧ (domain_3aa230e66e8c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3aa230e66e8c_2 p c fact other
example : check_3aa230e66e8c_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_3aa230e66e8c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3aa230e66e8c_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a51fb7de21b58
原文
第二条　本省行政区域内地名的命名、更名、使用、标志设置、文化保护及其相关管理活动，适用本条例。
地域和事项 · 「本省行政区域内地名的命名、更名、使用、标志设置、文化保护及其相关管理活动，适用本条例。」
-/
def domain_fb58d434371f_2 : Domain := ⟨"江苏省", "", "地名的命名、更名、使用、标志设置、文化保护及其相关管理活动", false⟩
def check_fb58d434371f_2 := route domain_fb58d434371f_2
theorem rule_fb58d434371f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fb58d434371f_2 p c fact other = .included ↔ territory domain_fb58d434371f_2 p c ∧
    fact domain_fb58d434371f_2.subject = .yes ∧ (domain_fb58d434371f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fb58d434371f_2 p c fact other
example : check_fb58d434371f_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_fb58d434371f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fb58d434371f_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a51fb7de21b58
原文
第十一条　申请、批准自然地理实体的命名、更名应当遵循下列规定：
（一）具有重要历史文化价值、体现中华历史文脉以及有重大社会影响的国内著名自然地理实体或者涉及其他省、直辖市的自然地理实体的命名、更名，无居民海岛、海域、海底地理实体的命名、更名，按照国家有关规定办理；
（二）本省行政区域内涉及两个以上设区的市的自然地理实体命名、更名，由相关设区的市人民政府联合提出申请，报省人民政府批准；
（三）设区的市内涉及两个以上县（市、区）的自然地理实体命名、更名，由相关县（市、区）人民政府联合提出申请，报设区的市人民政府批准；
（四）市辖区内的自然地理实体命名、更名，由市辖区人民政府提出申请，报设区的市人民政府批准；
（五）县（市）内的自然地理实体命名、更名，由乡镇人民政府、街道办事处提出申请，报县（市）人民政府批准。
分项义务 · 「申请、批准自然地理实体的命名、更名应当遵循下列规定：」
-/
def check_fb58d434371f_11 := review .obligation 5
theorem rule_fb58d434371f_11 (xs : List Item) :
    check_fb58d434371f_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_fb58d434371f_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_fb58d434371f_11 (List.replicate 5 .yes) = .clear := by decide
example : check_fb58d434371f_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_fb58d434371f_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江苏省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a39a0ea6067e
原文
第二条　本省行政区域内地方志的编纂、开发利用和管理工作，适用本条例。
地域和事项 · 「本省行政区域内地方志的编纂、开发利用和管理工作，适用本条例。」
-/
def domain_d1b8ff1eb0d5_2 : Domain := ⟨"江苏省", "", "地方志的编纂、开发利用和管理工作", false⟩
def check_d1b8ff1eb0d5_2 := route domain_d1b8ff1eb0d5_2
theorem rule_d1b8ff1eb0d5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d1b8ff1eb0d5_2 p c fact other = .included ↔ territory domain_d1b8ff1eb0d5_2 p c ∧
    fact domain_d1b8ff1eb0d5_2.subject = .yes ∧ (domain_d1b8ff1eb0d5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d1b8ff1eb0d5_2 p c fact other
example : check_d1b8ff1eb0d5_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_d1b8ff1eb0d5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d1b8ff1eb0d5_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf2d022f105e
原文
第二条　本省行政区域内的矿山地质环境保护、山体资源保护、地质遗迹保护、地质灾害防治以及其他与地质环境保护有关的活动，适用本条例。
地域和事项 · 「本省行政区域内的矿山地质环境保护、山体资源保护、地质遗迹保护、地质灾害防治以及其他与地质环境保护有关的活动，适用本条例。」
-/
def domain_e47db444bd04_2 : Domain := ⟨"江苏省", "", "的矿山地质环境保护、山体资源保护、地质遗迹保护、地质灾害防治以及其他与地质环境保护有关的活动", false⟩
def check_e47db444bd04_2 := route domain_e47db444bd04_2
theorem rule_e47db444bd04_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e47db444bd04_2 p c fact other = .included ↔ territory domain_e47db444bd04_2 p c ∧
    fact domain_e47db444bd04_2.subject = .yes ∧ (domain_e47db444bd04_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e47db444bd04_2 p c fact other
example : check_e47db444bd04_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_e47db444bd04_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e47db444bd04_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb8c5393907
原文
第二条　在本省行政区域内从事城乡供水活动和使用城乡供水及相关监督管理，适用本条例。
地域和事项 · 「在本省行政区域内从事城乡供水活动和使用城乡供水及相关监督管理，适用本条例。」
-/
def domain_447d787a3cf1_2 : Domain := ⟨"江苏省", "", "从事城乡供水活动和使用城乡供水及相关监督管理", false⟩
def check_447d787a3cf1_2 := route domain_447d787a3cf1_2
theorem rule_447d787a3cf1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_447d787a3cf1_2 p c fact other = .included ↔ territory domain_447d787a3cf1_2 p c ∧
    fact domain_447d787a3cf1_2.subject = .yes ∧ (domain_447d787a3cf1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_447d787a3cf1_2 p c fact other
example : check_447d787a3cf1_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_447d787a3cf1_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_447d787a3cf1_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文
第二条　 在本省行政区域内制定、修改和实施城乡规划，在规划区内进行建设活动，适用本条例。
本条例所称城乡规划，包括省域城镇体系规划、区域性城镇体系规划、城市总体规划和详细规划、镇总体规划和详细规划、乡规划、村庄规划。详细规划分为控制性详细规划和修建性详细规划。
本条例所称规划区，是指城市、镇和村庄的建成区以及因城乡建设和发展需要，必须实行规划控制的区域。
地域和事项 · 「在本省行政区域内制定、修改和实施城乡规划，在规划区内进行建设活动，适用本条例。」
-/
def domain_29cc7912d1b1_2 : Domain := ⟨"江苏省", "", "制定、修改和实施城乡规划，在规划区内进行建设活动", false⟩
def check_29cc7912d1b1_2 := route domain_29cc7912d1b1_2
theorem rule_29cc7912d1b1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_29cc7912d1b1_2 p c fact other = .included ↔ territory domain_29cc7912d1b1_2 p c ∧
    fact domain_29cc7912d1b1_2.subject = .yes ∧ (domain_29cc7912d1b1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_29cc7912d1b1_2 p c fact other
example : check_29cc7912d1b1_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_29cc7912d1b1_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_29cc7912d1b1_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文
第九条　  省域城镇体系规划，由省人民政府根据全国城镇体系规划组织编制，报国务院审批。省域城镇体系规划应当包括下列内容：
（一）城镇发展战略；
（二）城镇空间布局和规模控制；
（三）区域空间的城镇功能结构和规划要求；
（四）为保护自然和历史文化资源、生态环境等需要严格控制的区域；
（五）重大基础设施和公共服务设施的布局；
（六）保障规划实施的政策和措施。
省城乡规划主管部门可以根据全国城镇体系规划、省域城镇体系规划，对省内重点地区组织编制区域性城镇体系规划，报省人民政府审批。
区域性城镇体系规划，应当对省内重点地区的城镇空间布局、功能分工以及重大基础设施、公共服务设施布局等作出具体安排，明确禁止、限制和适宜建设的范围。
分项义务 · 「省域城镇体系规划应当包括下列内容：」
-/
def check_29cc7912d1b1_9 := review .obligation 6
theorem rule_29cc7912d1b1_9 (xs : List Item) :
    check_29cc7912d1b1_9 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_29cc7912d1b1_9 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_29cc7912d1b1_9 (List.replicate 6 .yes) = .clear := by decide
example : check_29cc7912d1b1_9 (List.replicate 6 .unknown) = .pending := by decide
example : check_29cc7912d1b1_9 (List.replicate 5 .no) = .wrongCount := by decide

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文
第二十二条　  经依法批准的城乡规划应当严格执行，任何单位和个人不得擅自修改。
省域城镇体系规划、城市总体规划、镇总体规划的修改，应当符合《中华人民共和国城乡规划法》的规定，并按照本条例第九条、第十一条、第十二条规定的审批程序报批。
有下列情形之一的，组织编制机关方可对控制性详细规划进行修改：
（一）因总体规划修改需要对控制性详细规划进行修改的；
（二）因实施国家、省和城市重点基础设施和公共服务设施、防灾减灾等重点工程项目需要修改的；
（三）规划实施过程中经编制机关组织论证认为确需修改的；
（四）法律、法规规定的其他情形。
控制性详细规划的修改，组织编制机关应当对拟修改的必要性进行论证，听取规划区域范围内利害关系人的意见，并向审批机关提出专题报告，经审批机关同意后，方可编制修改方案。修改后的控制性详细规划应当按照本条例第十三条规定的审批程序报批，并应当重新向社会公布。
列举情形之一 · 「有下列情形之一的，组织编制机关方可对控制性详细规划进行修改：」
-/
def check_29cc7912d1b1_22 := review .alternative 4
theorem rule_29cc7912d1b1_22 (xs : List Item) :
    check_29cc7912d1b1_22 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_29cc7912d1b1_22 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_29cc7912d1b1_22 (List.replicate 4 .no) = .clear := by decide
example : check_29cc7912d1b1_22 (List.replicate 4 .unknown) = .pending := by decide
example : check_29cc7912d1b1_22 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文
第三十一条　  根据国家规定需要申请选址意见书的建设项目，城乡规划主管部门可以参与建设项目前期选址工作，提出选址建议；建设单位应当在报送有关部门批准或者核准建设项目前，向有关城乡规划主管部门申请核发选址意见书。
申请核发选址意见书，应当提交下列材料：
（一）包含建设单位、项目性质、建设规模、选址意向等情况说明的选址申请书；
（二）批准类建设项目的项目建议书批复文件，核准类建设项目的项目申请报告或者可行性研究报告；
（三）标明拟选址位置的地形图；
（四）法律、法规规定的其他材料。
在成片规划建设用地范围外独立选址的建设项目以及可能对城乡规划产生重大影响的区域性基础设施项目，还应当提供建设项目选址论证材料。
分项义务 · 「申请核发选址意见书，应当提交下列材料：」
-/
def check_29cc7912d1b1_31 := review .obligation 4
theorem rule_29cc7912d1b1_31 (xs : List Item) :
    check_29cc7912d1b1_31 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_29cc7912d1b1_31 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_29cc7912d1b1_31 (List.replicate 4 .yes) = .clear := by decide
example : check_29cc7912d1b1_31 (List.replicate 4 .unknown) = .pending := by decide
example : check_29cc7912d1b1_31 (List.replicate 3 .no) = .wrongCount := by decide

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文
第三十九条　 申请办理建设工程规划许可证应当提交下列材料：
（一）使用土地的有关证明文件；
（二）建设工程设计方案；
（三）建设工程施工图设计文件；
（四）法律、法规规定的其他材料。
按照规定需要建设单位编制修建性详细规划的建设项目，还应当提交修建性详细规划。属于原有建筑物改建、扩建的，还应当提供房屋产权证明。
城乡规划主管部门应当对建设单位或者个人所提供的材料进行审查，符合控制性详细规划和规划条件的，核发建设工程规划许可证，并公布经审定的修建性详细规划、建设工程设计方案的总平面图。城乡规划主管部门在审查过程中，应当根据需要组织专家评审。
建设工程规划许可证应当载明建设项目位置、建设规模和使用功能等内容，附经审定的建设工程施工图设计文件；建筑物、构筑物等建设工程的规划许可证，还应当附经审定的建设工程设计方案。
分项义务 · 「申请办理建设工程规划许可证应当提交下列材料：」
-/
def check_29cc7912d1b1_39 := review .obligation 4
theorem rule_29cc7912d1b1_39 (xs : List Item) :
    check_29cc7912d1b1_39 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_29cc7912d1b1_39 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_29cc7912d1b1_39 (List.replicate 4 .yes) = .clear := by decide
example : check_29cc7912d1b1_39 (List.replicate 4 .unknown) = .pending := by decide
example : check_29cc7912d1b1_39 (List.replicate 3 .no) = .wrongCount := by decide

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文
第十二条　建（构）筑物的容貌应当符合下列规定：
（一）建（构）筑物外立面应当保持整洁，按照规定定期清洗、粉刷；
（二）建（构）筑物外立面应当与周围景观相协调，不得擅自以开门、开窗等方式改变建（构）筑物原设计风貌、色调；
（三）主要街道两侧和重点地区的临街建筑物的屋顶、阳台和窗外不得堆放、吊挂、晾晒有碍市容的物品，平台、阳台内堆放的物品不得超出护栏的高度；
（四）主要街道两侧和重点地区的临街建筑物外立面上安装窗栏、空调外机、遮阳棚等应当规范设置并保持安全、整洁。
前款规定的主要街道和重点地区的范围，由设区的市、县（市、区）人民政府征求公众意见后确定，并向社会公布。
分项义务 · 「建（构）筑物的容貌应当符合下列规定：」
-/
def check_1761c1f1f33c_12 := review .obligation 4
theorem rule_1761c1f1f33c_12 (xs : List Item) :
    check_1761c1f1f33c_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_1761c1f1f33c_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_1761c1f1f33c_12 (List.replicate 4 .yes) = .clear := by decide
example : check_1761c1f1f33c_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_1761c1f1f33c_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文
第十四条　道路、桥梁及其附属设施的容貌应当符合下列规定：
（一）路面平整，路牙和无障碍设施整洁、完好；
（二）立交桥、人行过街桥、人行地下通道整洁、完好；
（三）道路和桥梁上设置的隔离墩、防护栏、防护墙、隔音板以及照明、排水等设施整洁、完好；
（四）在道路、公共广场和其他公共场地设置的交通、电信、邮政、电力、环境卫生、消防、供水、供热、燃气等各类设施符合有关规定，并保持整洁。
道路、桥梁以及无障碍设施等附属设施出现损毁、污染的，所有人或者管理人应当及时修复、更换、清洗。
分项义务 · 「道路、桥梁及其附属设施的容貌应当符合下列规定：」
-/
def check_1761c1f1f33c_14 := review .obligation 4
theorem rule_1761c1f1f33c_14 (xs : List Item) :
    check_1761c1f1f33c_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_1761c1f1f33c_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_1761c1f1f33c_14 (List.replicate 4 .yes) = .clear := by decide
example : check_1761c1f1f33c_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_1761c1f1f33c_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文
第四十五条　生活垃圾处置单位应当遵守下列规定：
（一）按照规定接收垃圾；
（二）按照规定和技术标准分类处置垃圾；
（三）保持垃圾处置等设施设备正常运行；
（四）按照国家和省有关标准处理垃圾处置过程中产生的污水、废气、废渣、粉尘等污染物；
（五）按照国家规定安装使用监测设备，实时监测污染物排放情况，实时向社会公开污染物排放数据，将监测设备与所在地生态环境主管部门的监控设备联网，并按照要求提交监测报告；
（六）定期向社会公开年度环境报告书、生态环境监测信息等；
（七）制定应急预案，应对事故、设施故障等突发情况；
（八）按照规定的服务区域处理垃圾。
建筑垃圾处置单位应当采取措施，严格控制噪声、粉尘和固体废物污染。
园林绿化垃圾处置单位应当严格控制处置过程中产生的污水、尘屑、废气等污染物。
分项义务 · 「生活垃圾处置单位应当遵守下列规定：」
-/
def check_1761c1f1f33c_45 := review .obligation 8
theorem rule_1761c1f1f33c_45 (xs : List Item) :
    check_1761c1f1f33c_45 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_1761c1f1f33c_45 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_1761c1f1f33c_45 (List.replicate 8 .yes) = .clear := by decide
example : check_1761c1f1f33c_45 (List.replicate 8 .unknown) = .pending := by decide
example : check_1761c1f1f33c_45 (List.replicate 7 .no) = .wrongCount := by decide

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文
第五十八条　设区的市、县（市、区）城市管理主管部门可以根据国家有关规定，结合市容环卫管理工作需要，按照严格管理和总量控制、逐步减少的原则，会同其他有关部门明确城市管理协管人员配置标准，采用公开招录的方式配备城市管理协管人员，配合执法人员从事宣传教育、巡查、信息收集、违法行为劝阻等辅助性事务。协管人员从事辅助性事务产生的相应法律后果由城市管理主管部门承担。
城市管理协管人员在从事辅助性事务时应当穿着统一的服装，佩戴统一的标志标识，不得有下列行为：
（一）从事执法事务；
（二）恐吓、辱骂、殴打、滋扰行政相对人，采取违法或者其他不正当手段从事辅助性事务；
（三）参与与所从事辅助性事务有关的经营活动或者受雇于其他单位和个人；
（四）其他违法违纪行为。
设区的市、县（市、区）城市管理主管部门应当加强对城市管理协管人员着装的管理，非城市管理协管人员不得穿着城市管理协管人员服装、佩戴城市管理协管人员标志标识。
设区的市、县（市、区）城市管理主管部门应当加强对街道办事处、乡镇人民政府综合执法聘用的协管人员从事市容环卫管理辅助性事务的指导、教育培训。
分项禁止 · 「城市管理协管人员在从事辅助性事务时应当穿着统一的服装，佩戴统一的标志标识，不得有下列行为：」
-/
def check_1761c1f1f33c_58 := review .prohibition 4
theorem rule_1761c1f1f33c_58 (xs : List Item) :
    check_1761c1f1f33c_58 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_1761c1f1f33c_58 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_1761c1f1f33c_58 (List.replicate 4 .no) = .clear := by decide
example : check_1761c1f1f33c_58 (List.replicate 4 .unknown) = .pending := by decide
example : check_1761c1f1f33c_58 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《江苏省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0
原文
第十二条　现售商品房的，应当符合下列条件：
（一）房地产开发企业具有法人营业执照和房地产开发企业资质证书；
（二）已交付全部土地使用权出让金，取得国有土地使用权证书；
（三）持有建设工程规划许可证和施工许可证；
（四）已通过竣工验收；
（五）具有有资质的房产测绘机构出具的房屋建筑面积测绘成果报告；
（六）拆迁安置方案已经落实；
（七）供水、供电、燃气、通讯等配套基础设施和公共设施具备交付使用条件；
（八）物业管理方案已经落实。
房地产开发企业应当在商品房现售前将房地产开发项目手册及符合商品房现售条件的有关证明文件报送房产管理部门备案。
分项义务 · 「现售商品房的，应当符合下列条件：」
-/
def check_6f9de4c4238f_12 := review .obligation 8
theorem rule_6f9de4c4238f_12 (xs : List Item) :
    check_6f9de4c4238f_12 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_6f9de4c4238f_12 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_6f9de4c4238f_12 (List.replicate 8 .yes) = .clear := by decide
example : check_6f9de4c4238f_12 (List.replicate 8 .unknown) = .pending := by decide
example : check_6f9de4c4238f_12 (List.replicate 7 .no) = .wrongCount := by decide

/- 《江苏省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0
原文
第二十四条　以预购的商品房设定抵押的，应当符合下列规定：
（一）抵押人持有的商品房预售合同由抵押权人收存；
（二）商品房预售合同双方不得擅自转让、变更、解除、终止合同；
（三）房屋在抵押期间竣工交付的，预购人在办理权属登记时，登记机关应当同时办理抵押物登记手续。
分项义务 · 「以预购的商品房设定抵押的，应当符合下列规定：」
-/
def check_6f9de4c4238f_24 := review .obligation 3
theorem rule_6f9de4c4238f_24 (xs : List Item) :
    check_6f9de4c4238f_24 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_6f9de4c4238f_24 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_6f9de4c4238f_24 (List.replicate 3 .yes) = .clear := by decide
example : check_6f9de4c4238f_24 (List.replicate 3 .unknown) = .pending := by decide
example : check_6f9de4c4238f_24 (List.replicate 2 .no) = .wrongCount := by decide

/- 《江苏省城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3cd42890ace
原文
第七条　城市绿地系统规划应当包括下列内容：
（一）规划依据、指导思想和原则；
（二）规划年限和范围；
（三）绿地系统布局；
（四）绿地指标和定额；
（五）各类绿地规划；
（六）树种规划；
（七）绿地近期建设规划；
（八）绿地系统规划的实施措施。
分项义务 · 「城市绿地系统规划应当包括下列内容：」
-/
def check_bb839f39828d_7 := review .obligation 8
theorem rule_bb839f39828d_7 (xs : List Item) :
    check_bb839f39828d_7 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_bb839f39828d_7 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_bb839f39828d_7 (List.replicate 8 .yes) = .clear := by decide
example : check_bb839f39828d_7 (List.replicate 8 .unknown) = .pending := by decide
example : check_bb839f39828d_7 (List.replicate 7 .no) = .wrongCount := by decide

/- 《江苏省基层卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018928ed0c49496a
原文
第二条　本省行政区域内基层医疗卫生机构提供公共卫生、基本医疗等基层卫生服务及其保障和监督管理活动，适用本条例。
本条例所称基层医疗卫生机构，是指社区卫生服务中心、社区卫生服务站、乡镇卫生院、村卫生室。
地域和事项 · 「本省行政区域内基层医疗卫生机构提供公共卫生、基本医疗等基层卫生服务及其保障和监督管理活动，适用本条例。」
-/
def domain_cbe0ac9e59a3_2 : Domain := ⟨"江苏省", "", "基层医疗卫生机构提供公共卫生、基本医疗等基层卫生服务及其保障和监督管理活动", false⟩
def check_cbe0ac9e59a3_2 := route domain_cbe0ac9e59a3_2
theorem rule_cbe0ac9e59a3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cbe0ac9e59a3_2 p c fact other = .included ↔ territory domain_cbe0ac9e59a3_2 p c ∧
    fact domain_cbe0ac9e59a3_2.subject = .yes ∧ (domain_cbe0ac9e59a3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cbe0ac9e59a3_2 p c fact other
example : check_cbe0ac9e59a3_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_cbe0ac9e59a3_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cbe0ac9e59a3_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839ffa37969
原文
第二条　本条例适用于本省行政区域内基本农田的保护、建设和管理。
地域和事项 · 「本条例适用于本省行政区域内基本农田的保护、建设和管理。」
-/
def domain_34af40edb745_2 : Domain := ⟨"江苏省", "", "基本农田的保护、建设和管理", false⟩
def check_34af40edb745_2 := route domain_34af40edb745_2
theorem rule_34af40edb745_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_34af40edb745_2 p c fact other = .included ↔ territory domain_34af40edb745_2 p c ∧
    fact domain_34af40edb745_2.subject = .yes ∧ (domain_34af40edb745_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_34af40edb745_2 p c fact other
example : check_34af40edb745_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_34af40edb745_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_34af40edb745_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文
第二条　本条例适用于本省行政区域内大气污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本省行政区域内大气污染防治及其监督管理活动。」
-/
def domain_30fd59594ff7_2 : Domain := ⟨"江苏省", "", "大气污染防治及其监督管理活动", false⟩
def check_30fd59594ff7_2 := route domain_30fd59594ff7_2
theorem rule_30fd59594ff7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_30fd59594ff7_2 p c fact other = .included ↔ territory domain_30fd59594ff7_2 p c ∧
    fact domain_30fd59594ff7_2.subject = .yes ∧ (domain_30fd59594ff7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_30fd59594ff7_2 p c fact other
example : check_30fd59594ff7_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_30fd59594ff7_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_30fd59594ff7_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文
第四十四条　除二级保护区规定的禁止行为以外，太湖流域一级保护区还禁止下列行为：
（一）新建、扩建向水体排放污染物的建设项目；
（二）在国家和省规定的养殖范围外从事网围、网箱养殖，利用虾窝、地笼网、机械吸螺、底拖网进行捕捞作业；
（三）新建、扩建畜禽养殖场；
（四）新建、扩建高尔夫球场、水上游乐等开发项目；
（五）设置水上餐饮经营设施；
（六）法律、法规禁止的其他可能污染水质的活动。
除城镇污水集中处理设施依法设置的排污口外，一级保护区内已经设置的排污口应当限期关闭。
分项禁止 · 「除二级保护区规定的禁止行为以外，太湖流域一级保护区还禁止下列行为：」
-/
def check_f5c26ac4078e_44 := review .prohibition 6
theorem rule_f5c26ac4078e_44 (xs : List Item) :
    check_f5c26ac4078e_44 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_f5c26ac4078e_44 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_f5c26ac4078e_44 (List.replicate 6 .no) = .clear := by decide
example : check_f5c26ac4078e_44 (List.replicate 6 .unknown) = .pending := by decide
example : check_f5c26ac4078e_44 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文
第十七条　妇女的人身自由不受侵犯。禁止下列行为：
（一）非法拘禁和以精神控制等非法手段剥夺、限制妇女的人身自由；
（二）非法搜查、检查妇女的身体；
（三）拐卖、绑架妇女，收买被拐卖、绑架的妇女，阻碍解救被拐卖、绑架的妇女；
（四）其他侵犯妇女人身自由的行为。
村（居）民委员会在矛盾纠纷排查等工作中发现侵犯妇女人身自由的违法犯罪行为的，应当立即予以制止，向公安机关和乡镇人民政府、街道办事处报告，并协助做好受侵害妇女的解救、救助等工作。
分项禁止 · 「禁止下列行为：」
-/
def check_d09616cdb5f5_17 := review .prohibition 4
theorem rule_d09616cdb5f5_17 (xs : List Item) :
    check_d09616cdb5f5_17 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_d09616cdb5f5_17 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_d09616cdb5f5_17 (List.replicate 4 .no) = .clear := by decide
example : check_d09616cdb5f5_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_d09616cdb5f5_17 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文
第十八条　妇女的人格尊严不受侵犯。禁止下列行为：
（一）通过大众传播媒介或者以广告、招贴宣传等其他方式传播贬低损害妇女人格尊严的内容；
（二）利用网络、人工智能等现代信息技术或者以其他方式对妇女实施猥亵、侮辱、诽谤；
（三）以刺探、侵扰、泄露、公开等方式侵害妇女的隐私；
（四）其他侵犯妇女人格尊严的行为。
医疗机构进行诊疗时，应当采取措施保护妇女隐私。
分项禁止 · 「禁止下列行为：」
-/
def check_d09616cdb5f5_18 := review .prohibition 4
theorem rule_d09616cdb5f5_18 (xs : List Item) :
    check_d09616cdb5f5_18 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_d09616cdb5f5_18 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_d09616cdb5f5_18 (List.replicate 4 .no) = .clear := by decide
example : check_d09616cdb5f5_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_d09616cdb5f5_18 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文
第十五条　生产经营单位的主要负责人除履行《中华人民共和国安全生产法》规定的安全生产职责外，还应当履行下列职责：
（一）每季度至少组织并参与一次安全生产全面检查，研究分析和解决安全生产存在问题；
（二）每年至少组织并参与一次生产安全事故应急救援演练；
（三）每年至少组织一次全面的安全风险辨识，制定完善管控措施；
（四）发生生产安全事故时迅速组织抢救，并按照规定及时、如实向负有安全生产监督管理职责的部门报告事故情况，做好善后处理工作，配合调查处理；
（五）每年通过职工大会或者职工代表大会、信息公示栏等，向从业人员报告或者通报安全生产工作以及个人履行安全生产职责的情况，接受从业人员监督。
分项义务 · 「生产经营单位的主要负责人除履行《中华人民共和国安全生产法》规定的安全生产职责外，还应当履行下列职责：」
-/
def check_003a0d56f5bc_15 := review .obligation 5
theorem rule_003a0d56f5bc_15 (xs : List Item) :
    check_003a0d56f5bc_15 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_003a0d56f5bc_15 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_003a0d56f5bc_15 (List.replicate 5 .yes) = .clear := by decide
example : check_003a0d56f5bc_15 (List.replicate 5 .unknown) = .pending := by decide
example : check_003a0d56f5bc_15 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文
第十七条　生产经营单位的安全生产管理机构以及安全生产管理人员除履行《中华人民共和国安全生产法》规定的安全生产职责外，还应当履行下列职责：
（一）每月至少组织并参与一次安全生产全面检查；组织或者参与安全风险辨识评估，并督促各部门、各岗位落实分级管控措施；
（二）督促各部门、各岗位履行安全生产职责，组织或者参与全员安全生产责任制考核，并提出奖惩意见；
（三）对在本单位区域内作业的承包、承租单位的安全生产资质、条件进行监督检查；
（四）监督劳动防护用品的采购、发放、使用和管理。
分项义务 · 「生产经营单位的安全生产管理机构以及安全生产管理人员除履行《中华人民共和国安全生产法》规定的安全生产职责外，还应当履行下列职责：」
-/
def check_003a0d56f5bc_17 := review .obligation 4
theorem rule_003a0d56f5bc_17 (xs : List Item) :
    check_003a0d56f5bc_17 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_003a0d56f5bc_17 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_003a0d56f5bc_17 (List.replicate 4 .yes) = .clear := by decide
example : check_003a0d56f5bc_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_003a0d56f5bc_17 (List.replicate 3 .no) = .wrongCount := by decide

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文
第五十九条　乡镇人民政府、街道办事处应当明确宗教工作分工，配备宗教工作人员，在县（市、区）宗教事务部门指导下履行下列职责：
（一）宣传贯彻宪法、法律、法规、规章和国家宗教工作政策；
（二）了解并报告本地宗教活动场所、宗教教职人员的基本信息；
（三）指导宗教活动场所规范管理，督促其依法办理规划、用地、建设、消防等手续，消除安全隐患；
（四）监管依法指定的临时活动地点；
（五）协调化解涉及宗教的矛盾纠纷，及时报告并协助有关部门查处违法宗教活动；
（六）法律、法规规定的其他宗教事务管理职责。
村民委员会、居民委员会应当协助人民政府依法管理宗教事务，发现利用宗教从事违法活动的，应当及时向当地人民政府、宗教事务部门或者其他有关部门报告。
分项义务 · 「乡镇人民政府、街道办事处应当明确宗教工作分工，配备宗教工作人员，在县（市、区）宗教事务部门指导下履行下列职责：」
-/
def check_35d9f85b351c_59 := review .obligation 6
theorem rule_35d9f85b351c_59 (xs : List Item) :
    check_35d9f85b351c_59 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_35d9f85b351c_59 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_35d9f85b351c_59 (List.replicate 6 .yes) = .clear := by decide
example : check_35d9f85b351c_59 (List.replicate 6 .unknown) = .pending := by decide
example : check_35d9f85b351c_59 (List.replicate 5 .no) = .wrongCount := by decide

/- 《江苏省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeb73d570bc
原文
第二条　本省行政区域内义务教育的实施与管理，适用本办法。
地域和事项 · 「本省行政区域内义务教育的实施与管理，适用本办法。」
-/
def domain_d8eb20f487d2_2 : Domain := ⟨"江苏省", "", "义务教育的实施与管理", false⟩
def check_d8eb20f487d2_2 := route domain_d8eb20f487d2_2
theorem rule_d8eb20f487d2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d8eb20f487d2_2 p c fact other = .included ↔ territory domain_d8eb20f487d2_2 p c ∧
    fact domain_d8eb20f487d2_2.subject = .yes ∧ (domain_d8eb20f487d2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d8eb20f487d2_2 p c fact other
example : check_d8eb20f487d2_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_d8eb20f487d2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d8eb20f487d2_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818233258ca
原文
第十五条　地方各级国家农业技术推广机构的专业技术人员应当履行下列职责：
（一）宣传贯彻农业技术推广的法律、法规、政策；
（二）承担和完成农业技术推广项目；
（三）开展试验示范，组织技术培训，普及科技知识；
（四）提供技术咨询和信息服务；
（五）了解农业技术推广成效和生产经营情况，反映存在问题，提出建议；
（六）法律、法规规定的其他职责。
分项义务 · 「地方各级国家农业技术推广机构的专业技术人员应当履行下列职责：」
-/
def check_ca67efd60384_15 := review .obligation 6
theorem rule_ca67efd60384_15 (xs : List Item) :
    check_ca67efd60384_15 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_ca67efd60384_15 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_ca67efd60384_15 (List.replicate 6 .yes) = .clear := by decide
example : check_ca67efd60384_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_ca67efd60384_15 (List.replicate 5 .no) = .wrongCount := by decide

end LocalLaw.Supplement
