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

/- 《上海市不动产登记若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017887c31fbc3c10
原文
第三十四条　有下列情形之一的，不动产登记机构应当根据已经发生法律效力的文件，将有关事项记载于不动产登记簿：
（一）行政机关作出征收集体所有土地、征收房屋、收回国有建设用地使用权、批准建设用地、商品房预售许可等与不动产权利有关的决定；
（二）行政机关对保障性住房的认定；
（三）行政机关对违法用地、不履行优秀历史建筑修缮义务等的认定；
（四）行政机关对擅自改变承重结构、附有违法建筑的认定。
存在前款第三、四项所列情形已完成整改的，行政机关应当出具证明文件，由不动产登记机构在不动产登记簿中予以记载；存在前款第四项所列情形，当事人申请抵押、转移登记的，应当提供上述证明文件。
房屋租赁合同等与不动产权利事项有关的材料，当事人可以申请在不动产登记簿中予以记载。
当事人依法将土壤污染状况调查报告送交不动产登记机构的，由不动产登记机构在不动产登记簿中予以记载。
列举情形之一 · 「有下列情形之一的，不动产登记机构应当根据已经发生法律效力的文件，将有关事项记载于不动产登记簿：」
-/
def check_bf55877ae53a_34 := review .alternative 4
theorem rule_bf55877ae53a_34 (xs : List Item) :
    check_bf55877ae53a_34 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_bf55877ae53a_34 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_bf55877ae53a_34 (List.replicate 4 .no) = .clear := by decide
example : check_bf55877ae53a_34 (List.replicate 4 .unknown) = .pending := by decide
example : check_bf55877ae53a_34 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《上海市专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec3d072bf2
原文
第二条　本市行政区域内的专利管理、专利纠纷的行政处理和调解以及有关专利违法行为的查处等专利保护活动，适用本条例。
地域和事项 · 「本市行政区域内的专利管理、专利纠纷的行政处理和调解以及有关专利违法行为的查处等专利保护活动，适用本条例。」
-/
def domain_2bfa62861a85_2 : Domain := ⟨"上海市", "", "的专利管理、专利纠纷的行政处理和调解以及有关专利违法行为的查处等专利保护活动", false⟩
def check_2bfa62861a85_2 := route domain_2bfa62861a85_2
theorem rule_2bfa62861a85_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2bfa62861a85_2 p c fact other = .included ↔ territory domain_2bfa62861a85_2 p c ∧
    fact domain_2bfa62861a85_2.subject = .yes ∧ (domain_2bfa62861a85_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2bfa62861a85_2 p c fact other
example : check_2bfa62861a85_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_2bfa62861a85_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2bfa62861a85_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文
第二条　本市行政区域内中医药服务、中药发展与管理以及中医药人才培养、传承与创新、文化传播与开放发展、相关保障与监督等活动，适用本条例。
地域和事项 · 「本市行政区域内中医药服务、中药发展与管理以及中医药人才培养、传承与创新、文化传播与开放发展、相关保障与监督等活动，适用本条例。」
-/
def domain_081afdb5775d_2 : Domain := ⟨"上海市", "", "中医药服务、中药发展与管理以及中医药人才培养、传承与创新、文化传播与开放发展、相关保障与监督等活动", false⟩
def check_081afdb5775d_2 := route domain_081afdb5775d_2
theorem rule_081afdb5775d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_081afdb5775d_2 p c fact other = .included ↔ territory domain_081afdb5775d_2 p c ∧
    fact domain_081afdb5775d_2.subject = .yes ∧ (domain_081afdb5775d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_081afdb5775d_2 p c fact other
example : check_081afdb5775d_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_081afdb5775d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_081afdb5775d_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市中华鲟保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201739dada33e1847
原文
第二条　本市行政区域内中华鲟保护管理以及相关活动，适用本条例。
地域和事项 · 「本市行政区域内中华鲟保护管理以及相关活动，适用本条例。」
-/
def domain_33c7f98e845e_2 : Domain := ⟨"上海市", "", "中华鲟保护管理以及相关活动", false⟩
def check_33c7f98e845e_2 := route domain_33c7f98e845e_2
theorem rule_33c7f98e845e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_33c7f98e845e_2 p c fact other = .included ↔ territory domain_33c7f98e845e_2 p c ∧
    fact domain_33c7f98e845e_2.subject = .yes ∧ (domain_33c7f98e845e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_33c7f98e845e_2 p c fact other
example : check_33c7f98e845e_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_33c7f98e845e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_33c7f98e845e_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市中小学校外实践教育促进规定》
https://flk.npc.gov.cn/detail?id=ff80818192289516019275498c0f6d2a
原文
第二条　本市行政区域内中小学校（含中等职业学校）（以下简称学校）开展校外实践教育活动以及相关的管理和保障等促进工作，适用本规定。
本规定所称的校外实践教育，是指学校根据培养目标，以提升道德素养、学习素养、体育素养、美育素养、劳动素养为主要内容，组织本校学生在校外通过参观体验、实践探究等多种形式开展的实践教育活动。
地域和事项 · 「本市行政区域内中小学校（含中等职业学校）（以下简称学校）开展校外实践教育活动以及相关的管理和保障等促进工作，适用本规定。」
-/
def domain_528fa7c693c3_2 : Domain := ⟨"上海市", "", "中小学校（含中等职业学校）（以下简称学校）开展校外实践教育活动以及相关的管理和保障等促进工作", false⟩
def check_528fa7c693c3_2 := route domain_528fa7c693c3_2
theorem rule_528fa7c693c3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_528fa7c693c3_2 p c fact other = .included ↔ territory domain_528fa7c693c3_2 p c ∧
    fact domain_528fa7c693c3_2.subject = .yes ∧ (domain_528fa7c693c3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_528fa7c693c3_2 p c fact other
example : check_528fa7c693c3_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_528fa7c693c3_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_528fa7c693c3_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市中小学校学生伤害事故处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc30c7d2b24
原文
第二条　在本市行政区域内的中小学校（以下简称学校）教育教学活动期间发生的中小学生人身伤害或者死亡事故（以下简称学生伤害事故）的处理，适用本条例。
地域和事项 · 「在本市行政区域内的中小学校（以下简称学校）教育教学活动期间发生的中小学生人身伤害或者死亡事故（以下简称学生伤害事故）的处理，适用本条例。」
-/
def domain_911c981b2ee7_2 : Domain := ⟨"上海市", "", "的中小学校（以下简称学校）教育教学活动期间发生的中小学生人身伤害或者死亡事故（以下简称学生伤害事故）的处理", false⟩
def check_911c981b2ee7_2 := route domain_911c981b2ee7_2
theorem rule_911c981b2ee7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_911c981b2ee7_2 p c fact other = .included ↔ territory domain_911c981b2ee7_2 p c ∧
    fact domain_911c981b2ee7_2.subject = .yes ∧ (domain_911c981b2ee7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_911c981b2ee7_2 p c fact other
example : check_911c981b2ee7_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_911c981b2ee7_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_911c981b2ee7_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
原文
第七条　生产者应当对其生产的产品质量负责。
产品质量应当符合下列要求： 
（一）不存在危及人身、财产安全的不合理的危险，有保障人体健康和人身、财产安全的国家标准、行业标准或者地方标准的，应当符合该标准；
（二）具备产品应当具备的使用性能，但是，对产品存在使用性能的瑕疵作出说明的除外；
（三）符合在产品或者其包装上注明采用的产品标准，符合以产品说明、实物样品等方式表明的质量状况。
生产者、销售者和服务业经营者提供的赠品、奖品，应当符合本条第二款规定。
分项义务 · 「产品质量应当符合下列要求：」
-/
def check_2515c7d45b79_7 := review .obligation 3
theorem rule_2515c7d45b79_7 (xs : List Item) :
    check_2515c7d45b79_7 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_2515c7d45b79_7 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_2515c7d45b79_7 (List.replicate 3 .yes) = .clear := by decide
example : check_2515c7d45b79_7 (List.replicate 3 .unknown) = .pending := by decide
example : check_2515c7d45b79_7 (List.replicate 2 .no) = .wrongCount := by decide

/- 《上海市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f90542e04f4
原文
第二条　本条例适用于本市行政区域内的人口与计划生育工作。
地域和事项 · 「本条例适用于本市行政区域内的人口与计划生育工作。」
-/
def domain_638d23623fa4_2 : Domain := ⟨"上海市", "", "的人口与计划生育工作", false⟩
def check_638d23623fa4_2 := route domain_638d23623fa4_2
theorem rule_638d23623fa4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_638d23623fa4_2 p c fact other = .included ↔ territory domain_638d23623fa4_2 p c ∧
    fact domain_638d23623fa4_2.subject = .yes ∧ (domain_638d23623fa4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_638d23623fa4_2 p c fact other
example : check_638d23623fa4_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_638d23623fa4_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_638d23623fa4_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市人民代表大会常务委员会关于区和乡镇人民代表大会工作的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d784e528412d5
原文
第十一条　区人民代表大会设立法制委员会、财政经济委员会、监察和司法委员会，也可以根据需要设立其他专门委员会。各专门委员会受本级人民代表大会领导；在大会闭会期间，受本级人民代表大会常务委员会领导。专门委员会设主任委员、副主任委员若干人、委员若干人。专门委员会组成人员的人选，由主席团在代表中提名，大会通过。在大会闭会期间，常务委员会可以任免专门委员会的个别副主任委员和部分委员，由主任会议提名，常务委员会会议通过。
各专门委员会履行下列职责：
（一）根据人民代表大会主席团或者常务委员会主任会议的交付，研究、审议有关议案，提出审议结果报告或者审议意见；
（二）研究、审议和拟订有关议案；
（三）对属于本级人民代表大会及其常务委员会职权范围内同本委员会有关的问题，进行调查研究，提出建议和意见；
（四）协助本级人民代表大会及其常务委员会依法开展监督工作；
（五）加强与本级人民代表大会代表的联系，为代表提出同本委员会工作有关的议案和建议、批评和意见提供服务；认真研究交由本委员会处理的代表建议、批评和意见，并负责答复代表；根据常务委员会的要求，跟踪督办交由本级人民政府和人民法院、人民检察院承办的代表建议、批评和意见。
专门委员会履行职责时，可以邀请本级人民代表大会代表列席专门委员会会议。
分项义务 · 「各专门委员会履行下列职责：」
-/
def check_e21a86e8a194_11 := review .obligation 5
theorem rule_e21a86e8a194_11 (xs : List Item) :
    check_e21a86e8a194_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_e21a86e8a194_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_e21a86e8a194_11 (List.replicate 5 .yes) = .clear := by decide
example : check_e21a86e8a194_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_e21a86e8a194_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《上海市人民代表大会常务委员会关于区和乡镇人民代表大会工作的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d784e528412d5
原文
第十四条　乡镇人民代表大会设专职主席，工作需要的可以设一名专职副主席。副主席受主席委托或者在主席出缺的时候，履行主席的职责。不是区人民代表大会常务委员会组成人员的乡镇人民代表大会主席应当列席区人民代表大会常务委员会会议。如有特殊情况，可以委托副主席列席。
乡镇人民代表大会主席、副主席在本级人民代表大会闭会期间履行下列职责：
（一）联系本级人民代表大会代表，根据主席团的安排组织代表开展活动，处理主席团的日常工作，为代表执行代表职务提供必要的条件和服务；
（二）受上一级人民代表大会及其常务委员会的委托，联系在本行政区域内的上级人民代表大会代表，办理上一级人民代表大会及其常务委员会交办的事项；
（三）组织进行乡镇人民代表大会代表的补选或者罢免；
（四）组织代表参加履职学习；
（五）召集主席团会议，讨论有关事项。
分项义务 · 「乡镇人民代表大会主席、副主席在本级人民代表大会闭会期间履行下列职责：」
-/
def check_e21a86e8a194_14 := review .obligation 5
theorem rule_e21a86e8a194_14 (xs : List Item) :
    check_e21a86e8a194_14 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_e21a86e8a194_14 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_e21a86e8a194_14 (List.replicate 5 .yes) = .clear := by decide
example : check_e21a86e8a194_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_e21a86e8a194_14 (List.replicate 4 .no) = .wrongCount := by decide

/- 《上海市人民代表大会常务委员会关于区和乡镇人民代表大会工作的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d784e528412d5
原文
第十五条　乡镇人民代表大会设立办公室（代表联络室），履行下列职责：
（一）承办乡镇人民代表大会会议和主席团决定事项的组织实施和督促、检查等工作；
（二）负责起草乡镇人民代表大会及其主席团工作要点、总结、报告等材料，承办乡镇人民代表大会及其主席团召开的各种会议，受理代表和人民群众的来信来访；
（三）联系本乡镇行政区域内各级人民代表大会代表，做好代表开展视察、调研、执法检查等活动的服务保障，做好代表履职情况登记工作；
（四）承办乡镇人民代表大会主席、副主席交办的其他工作。
乡镇人民代表大会办公室（代表联络室）主任人选由乡镇人民代表大会主席团提名，乡镇人民代表大会通过。
分项义务 · 「乡镇人民代表大会设立办公室（代表联络室），履行下列职责：」
-/
def check_e21a86e8a194_15 := review .obligation 4
theorem rule_e21a86e8a194_15 (xs : List Item) :
    check_e21a86e8a194_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e21a86e8a194_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e21a86e8a194_15 (List.replicate 4 .yes) = .clear := by decide
example : check_e21a86e8a194_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_e21a86e8a194_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文
第二条　本条例适用于本市行政区域内优化营商环境的相关工作。
本条例所称营商环境，是指企业等经营主体在市场经济活动中所涉及的体制机制性因素和条件。
地域和事项 · 「本条例适用于本市行政区域内优化营商环境的相关工作。」
-/
def domain_9f983cac7d49_2 : Domain := ⟨"上海市", "", "优化营商环境的相关工作", false⟩
def check_9f983cac7d49_2 := route domain_9f983cac7d49_2
theorem rule_9f983cac7d49_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9f983cac7d49_2 p c fact other = .included ↔ territory domain_9f983cac7d49_2 p c ∧
    fact domain_9f983cac7d49_2.subject = .yes ∧ (domain_9f983cac7d49_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9f983cac7d49_2 p c fact other
example : check_9f983cac7d49_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_9f983cac7d49_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9f983cac7d49_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文
第二条　本市行政区域内住宅物业管理、使用及其监督管理，适用本规定。
地域和事项 · 「本市行政区域内住宅物业管理、使用及其监督管理，适用本规定。」
-/
def domain_8951bc663b8b_2 : Domain := ⟨"上海市", "", "住宅物业管理、使用及其监督管理", false⟩
def check_8951bc663b8b_2 := route domain_8951bc663b8b_2
theorem rule_8951bc663b8b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8951bc663b8b_2 p c fact other = .included ↔ territory domain_8951bc663b8b_2 p c ∧
    fact domain_8951bc663b8b_2.subject = .yes ∧ (domain_8951bc663b8b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8951bc663b8b_2 p c fact other
example : check_8951bc663b8b_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_8951bc663b8b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8951bc663b8b_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文
第二十条　业主委员会由业主大会会议选举产生，依法履行职责。业主委员会由五人以上单数组成，但建筑面积在一万平方米以下的住宅小区，业主委员会可以由三人组成。筹备组应当根据物业管理区域规模和建筑物区分所有权的比例，确定业主委员会委员的人数和构成比例。业主委员会的任期为三年到五年。
业主委员会委员应当符合国务院《物业管理条例》规定的条件，且本人、配偶及其直系亲属未在本物业管理区域服务的物业服务企业任职。业主在本物业管理区域内有损坏房屋主体和承重结构、违法搭建、破坏房屋外貌、擅自改变物业使用性质、违法出租房屋以及不执行业主大会、业主委员会决定等情形之一且未改正的，不得担任业主委员会委员。业主大会可以依法决定增加不得担任业主委员会委员的情形。
业主委员会委员候选人应当书面承诺符合前款规定的条件，全面履行工作职责，不以权谋私。
业主委员会履行下列职责：
（一）召集业主大会会议，报告年度物业管理的实施情况、业主委员会履职情况；
（二）执行业主大会决定，处理业主大会的日常管理事务；
（三）代表业主与业主大会选聘的物业服务企业签订物业服务合同；
（四）拟订业主大会年度财务预算方案和决算方案；
（五）拟订物业共用部分经营管理方案以及收益的管理、使用和分配方案；
（六）拟订印章管理、财务管理、档案管理、停车管理、宠物管理、装饰装修管理等规章制度；
（七）监督专项维修资金的使用以及组织专项维修资金的补建、再次筹集；
（八）及时了解业主、物业使用人的意见和建议，督促业主交纳物业服务费，监督和协助物业服务企业履行物业服务合同；
（九）监督管理规约的实施，对业主违反管理规约的行为进行制止；
（十）业主大会赋予的其他职责。
业主委员会应当接受业主大会和业主的监督，接受相关行政管理部门，乡、镇人民政府或者街道办事处，居民委员会或者村民委员会的指导和监督。
分项义务 · 「业主委员会履行下列职责：」
-/
def check_8951bc663b8b_20 := review .obligation 10
theorem rule_8951bc663b8b_20 (xs : List Item) :
    check_8951bc663b8b_20 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_8951bc663b8b_20 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_8951bc663b8b_20 (List.replicate 10 .yes) = .clear := by decide
example : check_8951bc663b8b_20 (List.replicate 10 .unknown) = .pending := by decide
example : check_8951bc663b8b_20 (List.replicate 9 .no) = .wrongCount := by decide

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文
第三十一条　业主委员会委员有下列情形之一的，其业主委员会委员资格按照本条第二款处理：
（一）已不再是本物业管理区域内业主的；
（二）以书面形式向业主委员会提出辞职的；
（三）因健康等原因无法履行职责且未提出辞职的；
（四）拒不召集业主委员会会议的；
（五）一年内累计缺席业主委员会会议总次数一半以上的；
（六）违反书面承诺的。
属于前款第一项、第二项情形的，其委员资格自情形发生之日起自然终止；属于前款第三项情形的，经业主大会会议讨论通过，其委员资格终止；属于前款第四项至第六项情形的，经业主大会会议讨论通过，罢免其委员资格。业主委员会应当将委员资格终止或者罢免的情况在物业管理区域内公告。
列举情形之一 · 「业主委员会委员有下列情形之一的，其业主委员会委员资格按照本条第二款处理：」
-/
def check_8951bc663b8b_31 := review .alternative 6
theorem rule_8951bc663b8b_31 (xs : List Item) :
    check_8951bc663b8b_31 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_8951bc663b8b_31 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_8951bc663b8b_31 (List.replicate 6 .no) = .clear := by decide
example : check_8951bc663b8b_31 (List.replicate 6 .unknown) = .pending := by decide
example : check_8951bc663b8b_31 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文
第三十五条　同一物业管理区域内有两幢以上房屋的，可以以幢、单元为单位成立业主小组。业主小组由该幢、单元的全体业主组成。
业主小组应当履行下列职责：
（一）推选业主代表出席业主大会会议，表达本小组业主的意愿；
（二）决定本小组范围内住宅共用部位、共用设施设备的维修、更新、改造和养护；
（三）决定本小组范围内的其他事项。
业主小组议事由该业主小组产生的业主代表主持。业主小组行使前款规定职责的程序，参照本物业管理区域业主大会议事规则执行。
分项义务 · 「业主小组应当履行下列职责：」
-/
def check_8951bc663b8b_35 := review .obligation 3
theorem rule_8951bc663b8b_35 (xs : List Item) :
    check_8951bc663b8b_35 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_8951bc663b8b_35 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_8951bc663b8b_35 (List.replicate 3 .yes) = .clear := by decide
example : check_8951bc663b8b_35 (List.replicate 3 .unknown) = .pending := by decide
example : check_8951bc663b8b_35 (List.replicate 2 .no) = .wrongCount := by decide

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文
第四十五条　物业服务企业提供物业服务，应当遵守下列规定：
（一）符合国家和本市规定的技术标准、规范；
（二）及时向业主、使用人告知安全合理使用物业的注意事项；
（三）定期听取业主的意见和建议，改进和完善服务；
（四）配合居民委员会、村民委员会做好社区管理相关工作。
物业服务企业应当协助做好物业管理区域内的安全防范工作。
分项义务 · 「物业服务企业提供物业服务，应当遵守下列规定：」
-/
def check_8951bc663b8b_45 := review .obligation 4
theorem rule_8951bc663b8b_45 (xs : List Item) :
    check_8951bc663b8b_45 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_8951bc663b8b_45 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_8951bc663b8b_45 (List.replicate 4 .yes) = .clear := by decide
example : check_8951bc663b8b_45 (List.replicate 4 .unknown) = .pending := by decide
example : check_8951bc663b8b_45 (List.replicate 3 .no) = .wrongCount := by decide

/- 《上海市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efb55a2f83
原文
第七条　职工有下列情形之一的，可以向市公积金管理中心申请提取本人住房公积金账户内的存储余额：
（一）购买、建造、翻建、大修自住住房的；
（二）离休、退休的；
（三）大部分或者完全丧失劳动能力，并与单位终止劳动关系的；
（四）出境定居的；
（五）偿还购房贷款本息的；
（六）房租超出家庭工资收入的规定比例的。
职工享受城市居民最低生活保障，或者连续失业两年以上且家庭生活严重困难，或者因本人、配偶及其直系亲属重病、大病造成家庭生活严重困难的，也可以向市公积金管理中心申请提取本人住房公积金账户内的存储余额，用于支付房租、物业专项维修资金、物业服务费等费用。
职工提取住房公积金账户内存储余额后，其依法享受社会保障的权利不受影响。
列举情形之一 · 「职工有下列情形之一的，可以向市公积金管理中心申请提取本人住房公积金账户内的存储余额：」
-/
def check_0ef1299d72aa_7 := review .alternative 6
theorem rule_0ef1299d72aa_7 (xs : List Item) :
    check_0ef1299d72aa_7 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_0ef1299d72aa_7 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_0ef1299d72aa_7 (List.replicate 6 .no) = .clear := by decide
example : check_0ef1299d72aa_7 (List.replicate 6 .unknown) = .pending := by decide
example : check_0ef1299d72aa_7 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文
第二条　本市行政区域内的住房租赁及其监督管理，适用本条例。
地域和事项 · 「本市行政区域内的住房租赁及其监督管理，适用本条例。」
-/
def domain_c9246deba8e8_2 : Domain := ⟨"上海市", "", "的住房租赁及其监督管理", false⟩
def check_c9246deba8e8_2 := route domain_c9246deba8e8_2
theorem rule_c9246deba8e8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c9246deba8e8_2 p c fact other = .included ↔ territory domain_c9246deba8e8_2 p c ∧
    fact domain_c9246deba8e8_2.subject = .yes ∧ (domain_c9246deba8e8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c9246deba8e8_2 p c fact other
example : check_c9246deba8e8_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_c9246deba8e8_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c9246deba8e8_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文
第十五条　出租住房应当遵守下列规定：
（一）房屋符合国家和本市建筑、消防、治安、防灾、卫生、环保等方面的标准和要求；
（二）具备供水、供电等必要的生活条件；
（三）以原始设计或者经有关部门批准改建的房间为最小出租单位；
（四）厨房、卫生间、阳台、贮藏室以及其他非居住空间不得单独出租用于居住；
（五）每个房间的居住人数和人均居住面积符合本市相关规定；
（六）法律、法规、规章的其他规定。
禁止违反前款第三项至第五项规定，将住房用于群租。
禁止将违法建筑、擅自改变使用性质的房屋以及其他依法不得出租的房屋用于出租。
分项义务 · 「出租住房应当遵守下列规定：」
-/
def check_c9246deba8e8_15 := review .obligation 6
theorem rule_c9246deba8e8_15 (xs : List Item) :
    check_c9246deba8e8_15 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c9246deba8e8_15 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c9246deba8e8_15 (List.replicate 6 .yes) = .clear := by decide
example : check_c9246deba8e8_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_c9246deba8e8_15 (List.replicate 5 .no) = .wrongCount := by decide

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文
第十九条　出租人应当遵守下列规定：
（一）向承租人出示身份证明材料、房屋权属证明材料；
（二）不得向未提供身份证明材料的自然人、法人或者非法人组织出租房屋；
（三）负责出租房屋及提供的设施、设备的安全，告知承租人安全使用事项，与承租人约定进行安全检查；
（四）发现承租人在房屋内有违法违规行为的，及时报告有关部门，并配合有关部门开展调查、制止和处罚等工作；
（五）不得采取停止供水、供电、供热、供燃气以及其他故意降低服务标准等方式，或者采取暴力、威胁等非法方式，强迫承租人变更、解除住房租赁合同，提前收回租赁住房；
（六）法律、法规、规章的其他规定。
分项义务 · 「出租人应当遵守下列规定：」
-/
def check_c9246deba8e8_19 := review .obligation 6
theorem rule_c9246deba8e8_19 (xs : List Item) :
    check_c9246deba8e8_19 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c9246deba8e8_19 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c9246deba8e8_19 (List.replicate 6 .yes) = .clear := by decide
example : check_c9246deba8e8_19 (List.replicate 6 .unknown) = .pending := by decide
example : check_c9246deba8e8_19 (List.replicate 5 .no) = .wrongCount := by decide

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文
第二十条　承租人应当遵守下列规定：
（一）向出租人出示承租人、共同居住人员的身份证明材料；
（二）合理、安全使用房屋及设施、设备，不得擅自改变房屋用途、结构或者实施违法搭建行为；
（三）装修房屋或者增设设施、设备的，征得出租人同意；
（四）遵守管理规约或者村规民约，不得损害相邻权利人的合法权益；
（五）法律、法规、规章的其他规定。
分项义务 · 「承租人应当遵守下列规定：」
-/
def check_c9246deba8e8_20 := review .obligation 5
theorem rule_c9246deba8e8_20 (xs : List Item) :
    check_c9246deba8e8_20 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c9246deba8e8_20 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c9246deba8e8_20 (List.replicate 5 .yes) = .clear := by decide
example : check_c9246deba8e8_20 (List.replicate 5 .unknown) = .pending := by decide
example : check_c9246deba8e8_20 (List.replicate 4 .no) = .wrongCount := by decide

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文
第三十一条　住房租赁企业、房地产经纪机构不得有下列行为：
（一）捏造、散布涨价信息，哄抬价格；
（二）以隐瞒、欺诈、胁迫、贿赂等不正当手段招揽业务，诱骗消费者交易或者强制交易；
（三）泄露或者不当处理租赁当事人的个人信息或者商业秘密；
（四）滥用市场支配地位，在交易时附加不合理的交易条件；
（五）侵占、挪用住房租赁交易资金；
（六）法律、法规、规章禁止的其他行为。
房地产经纪机构不得隐瞒真实的房屋交易信息，赚取租金差价；不得为禁止出租、转租的住房提供经纪服务。
分项禁止 · 「住房租赁企业、房地产经纪机构不得有下列行为：」
-/
def check_c9246deba8e8_31 := review .prohibition 6
theorem rule_c9246deba8e8_31 (xs : List Item) :
    check_c9246deba8e8_31 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_c9246deba8e8_31 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_c9246deba8e8_31 (List.replicate 6 .no) = .clear := by decide
example : check_c9246deba8e8_31 (List.replicate 6 .unknown) = .pending := by decide
example : check_c9246deba8e8_31 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文
第三十六条　租赁保障性租赁住房，应当遵守下列规定：
（一）申请人按照本市有关规定提交申请材料，不得提交虚假材料；
（二）租赁合同终止时，承租人及时将房屋返还出租人；
（三）不得将保障性租赁住房转租、出借。
任何单位和个人不得为保障性租赁住房申请人出具虚假证明材料。
分项义务 · 「租赁保障性租赁住房，应当遵守下列规定：」
-/
def check_c9246deba8e8_36 := review .obligation 3
theorem rule_c9246deba8e8_36 (xs : List Item) :
    check_c9246deba8e8_36 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_c9246deba8e8_36 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_c9246deba8e8_36 (List.replicate 3 .yes) = .clear := by decide
example : check_c9246deba8e8_36 (List.replicate 3 .unknown) = .pending := by decide
example : check_c9246deba8e8_36 (List.replicate 2 .no) = .wrongCount := by decide

/- 《上海市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f61691001f0
原文
第三条　本条例适用于本市行政区域内供水、用水及其相关管理活动。
地域和事项 · 「本条例适用于本市行政区域内供水、用水及其相关管理活动。」
-/
def domain_40a5d7374c2c_3 : Domain := ⟨"上海市", "", "供水、用水及其相关管理活动", false⟩
def check_40a5d7374c2c_3 := route domain_40a5d7374c2c_3
theorem rule_40a5d7374c2c_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_40a5d7374c2c_3 p c fact other = .included ↔ territory domain_40a5d7374c2c_3 p c ∧
    fact domain_40a5d7374c2c_3.subject = .yes ∧ (domain_40a5d7374c2c_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_40a5d7374c2c_3 p c fact other
example : check_40a5d7374c2c_3 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_40a5d7374c2c_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_40a5d7374c2c_3 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc2caa0a3600
原文
第二条　本市行政区域内的电力供应与使用，以及相关的保障、管理活动，适用本条例。
地域和事项 · 「本市行政区域内的电力供应与使用，以及相关的保障、管理活动，适用本条例。」
-/
def domain_bcdf40d25b74_2 : Domain := ⟨"上海市", "", "的电力供应与使用，以及相关的保障、管理活动", false⟩
def check_bcdf40d25b74_2 := route domain_bcdf40d25b74_2
theorem rule_bcdf40d25b74_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bcdf40d25b74_2 p c fact other = .included ↔ territory domain_bcdf40d25b74_2 p c ∧
    fact domain_bcdf40d25b74_2.subject = .yes ∧ (domain_bcdf40d25b74_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bcdf40d25b74_2 p c fact other
example : check_bcdf40d25b74_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_bcdf40d25b74_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bcdf40d25b74_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc2caa0a3600
原文
第十六条　电力用户有下列情形之一的，供电企业可以中止供电：
（一）用电设备对电网供电质量产生干扰与妨碍，导致供电质量不符合相关技术标准或者对供电安全造成危害，在规定期限内未整治合格的；
（二）盗窃电能的；
（三）用电设备存在严重威胁人身安全或者重大财产安全隐患，且不予改正的；
（四）拒不执行有序用电方案，扰乱供用电秩序的；
（五）拒不拆除或者逾期不拆除用于生产经营的违法建筑，拆违实施部门依法作出强制拆除决定，要求停止提供生产经营业务用电的；
（六）因违法排放污染物被市或者区人民政府依法作出责令停业、关闭决定，以及被市或者区环保部门依法作出责令停产整治决定，要求停止提供生产经营业务用电的；
（七）拒不执行房屋土地征收决定，经人民法院准予强制执行，住房城乡建设或者规划国土部门依法要求停止提供生产经营业务用电的；
（八）存在重大火灾隐患，影响公共安全，公安机关消防机构依法作出整改决定，要求停止提供生产经营业务用电的；
（九）法律、法规规定可以中止供电的其他情形。
因本条第一款第一项规定情形中止供电的，供电企业应当至少提前二十四小时告知电力用户；因第二、三、四项规定情形中止供电的，供电企业应当在中止供电的同时将中止供电的原因告知电力用户。因紧急避险或者不可抗力供电企业中止供电的，不受本款限制。
发生本条第一款第五、六、七、八项规定情形的，有关行政机关应当书面通知供电企业，并附行政处罚、执行等生效法律文书。供电企业应当至少提前二十四小时告知电力用户。
供电企业对电力用户中止供电，应当确保操作安全，不得影响其他电力用户正常用电，不得影响社会公共利益或者危害公共安全。中止供电的原因消除后，供电企业应当尽快恢复供电。
列举情形之一 · 「电力用户有下列情形之一的，供电企业可以中止供电：」
-/
def check_bcdf40d25b74_16 := review .alternative 9
theorem rule_bcdf40d25b74_16 (xs : List Item) :
    check_bcdf40d25b74_16 xs = .matched ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 9 xs
example : check_bcdf40d25b74_16 (.yes :: List.replicate 8 .unknown) = .matched := by decide
example : check_bcdf40d25b74_16 (List.replicate 9 .no) = .clear := by decide
example : check_bcdf40d25b74_16 (List.replicate 9 .unknown) = .pending := by decide
example : check_bcdf40d25b74_16 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《上海市供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc2caa0a3600
原文
第三十五条　供电设施是为全社会服务的公共基础设施。任何单位或者个人不得实施下列危害供电设施建设的行为：
（一）非法侵占供电设施建设用地或者规划控制用地；
（二）涂改、移动、拆除、毁损供电设施建设测量标桩或者其他标识；
（三）破坏、封堵施工道路，截断施工水源或者电源；
（四）其他阻挠、破坏供电设施建设的行为。
分项禁止 · 「任何单位或者个人不得实施下列危害供电设施建设的行为：」
-/
def check_bcdf40d25b74_35 := review .prohibition 4
theorem rule_bcdf40d25b74_35 (xs : List Item) :
    check_bcdf40d25b74_35 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_bcdf40d25b74_35 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_bcdf40d25b74_35 (List.replicate 4 .no) = .clear := by decide
example : check_bcdf40d25b74_35 (List.replicate 4 .unknown) = .pending := by decide
example : check_bcdf40d25b74_35 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《上海市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc304a233630
原文
第四条　市人民政府设立的促进中小企业发展议事协调机构，应当加强对中小企业工作的统筹规划和政策协调。
市人民政府负责促进中小企业发展工作的主管部门（以下简称"市中小企业工作主管部门"）应当履行下列职责：
（一）组织拟订本市促进中小企业发展规划和有关政策措施；
（二）综合协调、督促本市有关部门落实国家和本市促进中小企业发展的各项政策措施；
（三）发布相关政策信息，指导、促进中小企业发展，协调处理中小企业发展中遇到的困难和问题；
（四）推动建立和完善中小企业服务体系，扶持中小企业服务机构发展；
（五）会同市有关部门负责市中小企业发展专项资金的使用管理；
（六）市人民政府赋予的其他职责。
区人民政府负责促进中小企业发展工作的部门（以下简称"区中小企业工作部门"）在市中小企业工作主管部门指导下，做好本行政区域内的促进中小企业发展工作。
市和区有关部门应当在各自职责范围内，为中小企业提供指导和服务，落实有关政策措施。
分项义务 · 「市人民政府负责促进中小企业发展工作的主管部门（以下简称"市中小企业工作主管部门"）应当履行下列职责：」
-/
def check_475433db1909_4 := review .obligation 6
theorem rule_475433db1909_4 (xs : List Item) :
    check_475433db1909_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_475433db1909_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_475433db1909_4 (List.replicate 6 .yes) = .clear := by decide
example : check_475433db1909_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_475433db1909_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《上海市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc304a233630
原文
第四十三条　任何单位和个人不得有下列行为：
（一）强制或者变相强制中小企业购买产品或者接受指定服务；
（二）强制或者变相强制中小企业提供赞助；
（三）违反法律、法规规定，要求中小企业出资参加评比或者培训；
（四）违反法律、法规规定，向中小企业收费或者罚款；
（五）其他违反法律、法规规定，增加中小企业负担的行为。
中小企业对违反上述规定的行为，有权拒绝并有权举报、控告。
分项禁止 · 「任何单位和个人不得有下列行为：」
-/
def check_475433db1909_43 := review .prohibition 5
theorem rule_475433db1909_43 (xs : List Item) :
    check_475433db1909_43 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_475433db1909_43 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_475433db1909_43 (List.replicate 5 .no) = .clear := by decide
example : check_475433db1909_43 (List.replicate 5 .unknown) = .pending := by decide
example : check_475433db1909_43 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《上海市促进农业科技进步若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d2f1d14037
原文
第二条　本市行政区域内的农业科学研究和技术开发、农业科技成果转化、农业技术推广和培训及其相关管理活动，适用本规定。
地域和事项 · 「本市行政区域内的农业科学研究和技术开发、农业科技成果转化、农业技术推广和培训及其相关管理活动，适用本规定。」
-/
def domain_1c694a87be53_2 : Domain := ⟨"上海市", "", "的农业科学研究和技术开发、农业科技成果转化、农业技术推广和培训及其相关管理活动", false⟩
def check_1c694a87be53_2 := route domain_1c694a87be53_2
theorem rule_1c694a87be53_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1c694a87be53_2 p c fact other = .included ↔ territory domain_1c694a87be53_2 p c ∧
    fact domain_1c694a87be53_2.subject = .yes ∧ (domain_1c694a87be53_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1c694a87be53_2 p c fact other
example : check_1c694a87be53_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_1c694a87be53_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1c694a87be53_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文
第二条　本市行政区域内促进多元化解矛盾纠纷的相关工作，适用本条例。
地域和事项 · 「本市行政区域内促进多元化解矛盾纠纷的相关工作，适用本条例。」
-/
def domain_6fc2556db1f8_2 : Domain := ⟨"上海市", "", "促进多元化解矛盾纠纷的相关工作", false⟩
def check_6fc2556db1f8_2 := route domain_6fc2556db1f8_2
theorem rule_6fc2556db1f8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6fc2556db1f8_2 p c fact other = .included ↔ territory domain_6fc2556db1f8_2 p c ∧
    fact domain_6fc2556db1f8_2.subject = .yes ∧ (domain_6fc2556db1f8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6fc2556db1f8_2 p c fact other
example : check_6fc2556db1f8_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_6fc2556db1f8_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6fc2556db1f8_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市促进家庭农场发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d78670c271a17
原文
第二条　本条例适用于本市行政区域内家庭农场的生产经营以及相应的扶持、指导、服务与规范等活动。
本条例所称家庭农场是指以家庭成员为主要劳动力，以家庭为基本经营单元，从事农业规模化、标准化、集约化生产经营的主体。
地域和事项 · 「本条例适用于本市行政区域内家庭农场的生产经营以及相应的扶持、指导、服务与规范等活动。」
-/
def domain_b4a32d80851a_2 : Domain := ⟨"上海市", "", "家庭农场的生产经营以及相应的扶持、指导、服务与规范等活动", false⟩
def check_b4a32d80851a_2 := route domain_b4a32d80851a_2
theorem rule_b4a32d80851a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b4a32d80851a_2 p c fact other = .included ↔ territory domain_b4a32d80851a_2 p c ∧
    fact domain_b4a32d80851a_2.subject = .yes ∧ (domain_b4a32d80851a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b4a32d80851a_2 p c fact other
example : check_b4a32d80851a_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_b4a32d80851a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b4a32d80851a_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市促进电子商务发展规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe68a33f8e
原文
第二条　本市行政区域内促进电子商务发展及其相关管理活动，适用本规定。
地域和事项 · 「本市行政区域内促进电子商务发展及其相关管理活动，适用本规定。」
-/
def domain_22cbefb63cac_2 : Domain := ⟨"上海市", "", "促进电子商务发展及其相关管理活动", false⟩
def check_22cbefb63cac_2 := route domain_22cbefb63cac_2
theorem rule_22cbefb63cac_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_22cbefb63cac_2 p c fact other = .included ↔ territory domain_22cbefb63cac_2 p c ∧
    fact domain_22cbefb63cac_2.subject = .yes ∧ (domain_22cbefb63cac_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_22cbefb63cac_2 p c fact other
example : check_22cbefb63cac_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_22cbefb63cac_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_22cbefb63cac_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282857c76b28
原文
第二条　本市行政区域内科技成果转化及相关活动，适用本条例。
本条例所称科技成果，是指通过科学研究与技术开发所产生的具有实用价值的成果。职务科技成果，是指执行研究开发机构、高等院校和企业等单位的工作任务，或者主要是利用上述单位的物质技术条件所完成的科技成果。
本条例所称科技成果转化，是指为提高生产力水平而对科技成果所进行的后续试验、开发、应用、推广直至形成新技术、新工艺、新材料、新产品，发展新产业等活动。
地域和事项 · 「本市行政区域内科技成果转化及相关活动，适用本条例。」
-/
def domain_b064a02fb8d5_2 : Domain := ⟨"上海市", "", "科技成果转化及相关活动", false⟩
def check_b064a02fb8d5_2 := route domain_b064a02fb8d5_2
theorem rule_b064a02fb8d5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b064a02fb8d5_2 p c fact other = .included ↔ territory domain_b064a02fb8d5_2 p c ∧
    fact domain_b064a02fb8d5_2.subject = .yes ∧ (domain_b064a02fb8d5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b064a02fb8d5_2 p c fact other
example : check_b064a02fb8d5_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_b064a02fb8d5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b064a02fb8d5_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文
第五条　上海虹桥国际中央商务区管理委员会（以下简称商务区管委会）作为市人民政府派出机构，统筹协调市人民政府相关部门和管理单位以及四区人民政府，履行下列职责：
（一）编制商务区发展规划，统筹推进商务区开发建设和功能提升；
（二）参与编制商务区内的国土空间规划，统筹国土空间规划的落地实施，组织编制商务区内的专项规划；
（三）编制商务区产业发展规划和产业目录，统筹指导商务区内产业布局和功能培育；
（四）统筹推进投资促进、营商环境优化、公共服务完善、人才高地建设等工作；
（五）统筹商务区开发建设计划，拟定商务区区域内土地年度储备计划，协调推进重大投资项目建设；
（六）建立管理标准和服务规范，推进城市管理精细化；
（七）建立并完善统计工作合作机制；
（八）推进政策制度创新与实施；
（九）服务保障中国国际进口博览会（以下简称进口博览会）；
（十）统筹协调虹桥综合交通枢纽内交通设施管理以及不同交通方式的衔接、集散和转换；
（十一）统筹安排商务区专项发展资金；
（十二）指导协调四区人民政府履行商务区的相关行政管理职责，监督、检查工作落实情况；
（十三）市人民政府确定的其他事项。
分项义务 · 「上海虹桥国际中央商务区管理委员会（以下简称商务区管委会）作为市人民政府派出机构，统筹协调市人民政府相关部门和管理单位以及四区人民政府，履行下列职责：」
-/
def check_303415c401bf_5 := review .obligation 13
theorem rule_303415c401bf_5 (xs : List Item) :
    check_303415c401bf_5 xs = .unmet ↔ xs.length = 13 ∧ Item.no ∈ xs :=
  finding_iff .obligation 13 xs
example : check_303415c401bf_5 (.no :: List.replicate 12 .unknown) = .unmet := by decide
example : check_303415c401bf_5 (List.replicate 13 .yes) = .clear := by decide
example : check_303415c401bf_5 (List.replicate 13 .unknown) = .pending := by decide
example : check_303415c401bf_5 (List.replicate 12 .no) = .wrongCount := by decide

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文
第十条　本市与江苏省、浙江省共同设立示范区执行委员会（以下简称执委会）。执委会是示范区理事会执行机构和示范区开发建设管理机构，履行下列职责：
（一）负责示范区发展规划、制度创新、改革事项、支持政策的研究拟订和推进实施；
（二）负责示范区内除国家另有规定外的跨区域投资项目的审批、核准和备案管理；
（三）联合两区一县人民政府行使示范区先行启动区国土空间详细规划（村庄规划除外）的审批权；
（四）国家和本市确定的其他职责。
执委会可以在职权范围内制定行政规范性文件。
执委会应当加强统筹协调，通过定期会商等机制，会同江苏省、浙江省、本市有关部门和两区一县人民政府推动落实示范区建设相关政策、措施。
分项义务 · 「执委会是示范区理事会执行机构和示范区开发建设管理机构，履行下列职责：」
-/
def check_5179785fa92b_10 := review .obligation 4
theorem rule_5179785fa92b_10 (xs : List Item) :
    check_5179785fa92b_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_5179785fa92b_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_5179785fa92b_10 (List.replicate 4 .yes) = .clear := by decide
example : check_5179785fa92b_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_5179785fa92b_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《上海市保护电力设施和维护用电秩序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe65a83f8a
原文
第二条　本市行政区域内的发电设施、变电设施、电力线路设施及其有关辅助设施的保护和用电秩序的维护，适用本规定。
地域和事项 · 「本市行政区域内的发电设施、变电设施、电力线路设施及其有关辅助设施的保护和用电秩序的维护，适用本规定。」
-/
def domain_6db54d7417f6_2 : Domain := ⟨"上海市", "", "的发电设施、变电设施、电力线路设施及其有关辅助设施的保护和用电秩序的维护", false⟩
def check_6db54d7417f6_2 := route domain_6db54d7417f6_2
theorem rule_6db54d7417f6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6db54d7417f6_2 p c fact other = .included ↔ territory domain_6db54d7417f6_2 p c ∧
    fact domain_6db54d7417f6_2.subject = .yes ∧ (domain_6db54d7417f6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6db54d7417f6_2 p c fact other
example : check_6db54d7417f6_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_6db54d7417f6_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6db54d7417f6_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文
第五条　本市信访工作应当遵循下列原则：
（一）尊重人民群众意见，改进国家机关工作；
（二）属地管理，分级负责，分类处理；
（三）依法、及时、就地解决问题与疏导教育相结合。
分项义务 · 「本市信访工作应当遵循下列原则：」
-/
def check_aed97cad5d74_5 := review .obligation 3
theorem rule_aed97cad5d74_5 (xs : List Item) :
    check_aed97cad5d74_5 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_aed97cad5d74_5 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_aed97cad5d74_5 (List.replicate 3 .yes) = .clear := by decide
example : check_aed97cad5d74_5 (List.replicate 3 .unknown) = .pending := by decide
example : check_aed97cad5d74_5 (List.replicate 2 .no) = .wrongCount := by decide

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文
第十五条　信访人在信访活动中，应当履行下列义务：
（一）不得损害国家利益、社会公共利益和其他公民的合法权益；
（二）如实反映情况，不得捏造、歪曲事实，不得诬告、陷害他人；
（三）遵守信访秩序；
（四）法律、法规规定的其他义务。
分项义务 · 「信访人在信访活动中，应当履行下列义务：」
-/
def check_aed97cad5d74_15 := review .obligation 4
theorem rule_aed97cad5d74_15 (xs : List Item) :
    check_aed97cad5d74_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_aed97cad5d74_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_aed97cad5d74_15 (List.replicate 4 .yes) = .clear := by decide
example : check_aed97cad5d74_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_aed97cad5d74_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文
第二十条　市和区人民政府应当设立信访工作机构和统一的信访接待场所；市和区人民政府工作部门及乡、镇人民政府和街道办事处应当按照有利于工作、方便信访人的原则，设立或者确定负责信访工作的机构，配备信访工作人员，具体负责信访工作。
市和区人民政府信访工作机构是本级人民政府负责信访工作的行政机构，履行下列职责：
（一）受理、转送、交办信访事项；
（二）承办上级和本级人民政府转送、交办的信访事项；
（三）协调处理重要信访事项；
（四）督促检查信访事项的办理；
（五）研究、分析信访情况，开展调查研究，及时向本级人民政府及有关行政机关提出工作建议；
（六）代表本级人民政府指导、考核本级人民政府其他工作部门和下一级人民政府的信访工作；
（七）依法应当由政府信访工作机构履行的其他职责。
分项义务 · 「市和区人民政府信访工作机构是本级人民政府负责信访工作的行政机构，履行下列职责：」
-/
def check_aed97cad5d74_20 := review .obligation 7
theorem rule_aed97cad5d74_20 (xs : List Item) :
    check_aed97cad5d74_20 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_aed97cad5d74_20 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_aed97cad5d74_20 (List.replicate 7 .yes) = .clear := by decide
example : check_aed97cad5d74_20 (List.replicate 7 .unknown) = .pending := by decide
example : check_aed97cad5d74_20 (List.replicate 6 .no) = .wrongCount := by decide

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文
第二十三条　信访工作人员在信访工作中，应当遵守下列规定：
（一）文明接待，尊重信访人，不得刁难和歧视；
（二）按照信访工作程序，依法公正办理信访事项，不得敷衍塞责，推诿拖延；
（三）坚持原则，秉公办事，不得徇私舞弊、接受馈赠或者收受贿赂；
（四）遵守保密制度，不得泄露工作秘密，不得扩散信访人要求保密的内容，不得将检举、控告材料及有关情况透露或者转送给被检举、控告的人员或者单位；
（五）依照规定妥善保管信访材料，不得丢失、隐匿或者擅自销毁；
（六）依法应当遵守的其他规定。
分项义务 · 「信访工作人员在信访工作中，应当遵守下列规定：」
-/
def check_aed97cad5d74_23 := review .obligation 6
theorem rule_aed97cad5d74_23 (xs : List Item) :
    check_aed97cad5d74_23 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_aed97cad5d74_23 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_aed97cad5d74_23 (List.replicate 6 .yes) = .clear := by decide
example : check_aed97cad5d74_23 (List.replicate 6 .unknown) = .pending := by decide
example : check_aed97cad5d74_23 (List.replicate 5 .no) = .wrongCount := by decide

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文
第二条　本市行政区域内公共卫生社会治理，以及公共卫生事件预防与应急准备、监测与预警、应急处置、医疗救治、保障监督等活动，适用本条例。
地域和事项 · 「本市行政区域内公共卫生社会治理，以及公共卫生事件预防与应急准备、监测与预警、应急处置、医疗救治、保障监督等活动，适用本条例。」
-/
def domain_ebc060a6c84f_2 : Domain := ⟨"上海市", "", "公共卫生社会治理，以及公共卫生事件预防与应急准备、监测与预警、应急处置、医疗救治、保障监督等活动", false⟩
def check_ebc060a6c84f_2 := route domain_ebc060a6c84f_2
theorem rule_ebc060a6c84f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ebc060a6c84f_2 p c fact other = .included ↔ territory domain_ebc060a6c84f_2 p c ∧
    fact domain_ebc060a6c84f_2.subject = .yes ∧ (domain_ebc060a6c84f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ebc060a6c84f_2 p c fact other
example : check_ebc060a6c84f_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_ebc060a6c84f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ebc060a6c84f_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d0494b4028
原文
第二条　本市行政区域内公共图书馆的设立、运行、服务等活动，适用本条例。
地域和事项 · 「本市行政区域内公共图书馆的设立、运行、服务等活动，适用本条例。」
-/
def domain_c502f98652d6_2 : Domain := ⟨"上海市", "", "公共图书馆的设立、运行、服务等活动", false⟩
def check_c502f98652d6_2 := route domain_c502f98652d6_2
theorem rule_c502f98652d6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c502f98652d6_2 p c fact other = .included ↔ territory domain_c502f98652d6_2 p c ∧
    fact domain_c502f98652d6_2.subject = .yes ∧ (domain_c502f98652d6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c502f98652d6_2 p c fact other
example : check_c502f98652d6_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_c502f98652d6_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c502f98652d6_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869272ed1b7e85
原文
第八条　除本条例第六条、第七条规定以外的其他公共场所、工作场所的室外区域，有条件的可以设立吸烟点。
吸烟点的设定应当遵守下列规定：
（一）远离人员聚集区域和行人必经的主要通道；
（二）设置吸烟点标识、引导标识，并在吸烟点设置吸烟危害健康的警示标识；
（三）放置收集烟灰、烟蒂等的器具；
（四）符合消防安全要求。
分项义务 · 「吸烟点的设定应当遵守下列规定：」
-/
def check_e3130a318148_8 := review .obligation 4
theorem rule_e3130a318148_8 (xs : List Item) :
    check_e3130a318148_8 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e3130a318148_8 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e3130a318148_8 (List.replicate 4 .yes) = .clear := by decide
example : check_e3130a318148_8 (List.replicate 4 .unknown) = .pending := by decide
example : check_e3130a318148_8 (List.replicate 3 .no) = .wrongCount := by decide

/- 《上海市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869272ed1b7e85
原文
第九条　禁止吸烟场所所在单位应当履行下列义务：
（一）落实劝阻吸烟人员或者组织劝阻吸烟的志愿者；
（二）做好禁烟宣传教育工作；
（三）在醒目位置设置统一的禁止吸烟标识和监管电话；
（四）不设置任何与吸烟有关的器具；
（五）对吸烟者进行劝阻；
（六）对不听劝阻也不愿离开禁止吸烟场所的吸烟者，向监管部门举报。
分项义务 · 「禁止吸烟场所所在单位应当履行下列义务：」
-/
def check_e3130a318148_9 := review .obligation 6
theorem rule_e3130a318148_9 (xs : List Item) :
    check_e3130a318148_9 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_e3130a318148_9 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_e3130a318148_9 (List.replicate 6 .yes) = .clear := by decide
example : check_e3130a318148_9 (List.replicate 6 .unknown) = .pending := by decide
example : check_e3130a318148_9 (List.replicate 5 .no) = .wrongCount := by decide

/- 《上海市公共汽车和电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e6cc44b63647
原文
第三十二条　乘客享有获得安全、便捷客运服务的权利。
有下列情形之一的，乘客可以拒绝支付车费：
（一）营运车辆上未按规定标明营运收费标准的；
（二）驾驶员或者乘务员不出具或者不配备符合规定的车票凭证的；
（三）装有空调设施的车辆上未按规定开启空调或者换气设施的；
（四）装有电子读卡机的车辆上因电子读卡机未开启或者发生故障，无法使用电子乘车卡的。
车辆营运中发生故障不能正常行驶时，乘客有权要求驾驶员、乘务员组织免费乘坐同线路同方向的车辆，同线路同方向车辆的驾驶员、乘务员不得拒绝；驾驶员、乘务员在规定时间内无法安排乘坐同线路同方向车辆的，乘客有权要求按照原价退还车费。
列举情形之一 · 「有下列情形之一的，乘客可以拒绝支付车费：」
-/
def check_af824487afce_32 := review .alternative 4
theorem rule_af824487afce_32 (xs : List Item) :
    check_af824487afce_32 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_af824487afce_32 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_af824487afce_32 (List.replicate 4 .no) = .clear := by decide
example : check_af824487afce_32 (List.replicate 4 .unknown) = .pending := by decide
example : check_af824487afce_32 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《上海市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb47234d0232
原文
第十条　公园建设项目的设计方案应当符合下列条件：
（一）符合批准的公园的总体规划；
（二）符合国家有关规定、技术标准和规范要求；
（三）承担设计的单位必须具有相应的资格。
公园建设单位应当在施工前将建设项目设计方案报绿化行政管理部门备案，建设项目设计方案发生变更的，应当重新向原备案部门备案。
分项义务 · 「公园建设项目的设计方案应当符合下列条件：」
-/
def check_90f9289fdf52_10 := review .obligation 3
theorem rule_90f9289fdf52_10 (xs : List Item) :
    check_90f9289fdf52_10 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_90f9289fdf52_10 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_90f9289fdf52_10 (List.replicate 3 .yes) = .clear := by decide
example : check_90f9289fdf52_10 (List.replicate 3 .unknown) = .pending := by decide
example : check_90f9289fdf52_10 (List.replicate 2 .no) = .wrongCount := by decide

/- 《上海市公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e007d4bc477d
原文
第十二条　应聘辅警应当具备下列条件：
（一）具有中华人民共和国国籍；
（二）拥护中华人民共和国宪法，遵守法律法规；
（三）具有良好的政治素质和道德品行；
（四）符合相应的年龄和学历要求；
（五）具有履行岗位职责所需的工作能力、专业资质或者专门技能；
（六）具有正常履行职责的身体条件和心理素质；
（七）国家和本市规定的其他条件。
在同等条件下，优先招聘公安烈士和因公牺牲公安机关人民警察的配偶及子女、退役士兵、见义勇为先进分子、警察类或者政法类专业毕业生。
分项义务 · 「应聘辅警应当具备下列条件：」
-/
def check_69c4d6e20a33_12 := review .obligation 7
theorem rule_69c4d6e20a33_12 (xs : List Item) :
    check_69c4d6e20a33_12 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_69c4d6e20a33_12 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_69c4d6e20a33_12 (List.replicate 7 .yes) = .clear := by decide
example : check_69c4d6e20a33_12 (List.replicate 7 .unknown) = .pending := by decide
example : check_69c4d6e20a33_12 (List.replicate 6 .no) = .wrongCount := by decide

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文
第三条　本条例适用于本市行政区域内公路的规划、建设、养护、经营和使用以及公路、公路用地、公路附属设施和公路建筑控制区的管理。
地域和事项 · 「本条例适用于本市行政区域内公路的规划、建设、养护、经营和使用以及公路、公路用地、公路附属设施和公路建筑控制区的管理。」
-/
def domain_a738fb39af4d_3 : Domain := ⟨"上海市", "", "公路的规划、建设、养护、经营和使用以及公路、公路用地、公路附属设施和公路建筑控制区的管理", false⟩
def check_a738fb39af4d_3 := route domain_a738fb39af4d_3
theorem rule_a738fb39af4d_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a738fb39af4d_3 p c fact other = .included ↔ territory domain_a738fb39af4d_3 p c ∧
    fact domain_a738fb39af4d_3.subject = .yes ∧ (domain_a738fb39af4d_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_a738fb39af4d_3 p c fact other
example : check_a738fb39af4d_3 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_a738fb39af4d_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a738fb39af4d_3 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文
第二条　本市行政区域内犬只的饲养、经营以及相关管理活动，适用本条例。
地域和事项 · 「本市行政区域内犬只的饲养、经营以及相关管理活动，适用本条例。」
-/
def domain_bd4abe27c286_2 : Domain := ⟨"上海市", "", "犬只的饲养、经营以及相关管理活动", false⟩
def check_bd4abe27c286_2 := route domain_bd4abe27c286_2
theorem rule_bd4abe27c286_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bd4abe27c286_2 p c fact other = .included ↔ territory domain_bd4abe27c286_2 p c ∧
    fact domain_bd4abe27c286_2.subject = .yes ∧ (domain_bd4abe27c286_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bd4abe27c286_2 p c fact other
example : check_bd4abe27c286_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_bd4abe27c286_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bd4abe27c286_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文
第二条　本市行政区域内的养老服务以及相关扶持保障、监督管理等活动，适用本条例。
本条例所称的养老服务，是指在家庭成员承担赡养、扶养义务的基础上，由政府和社会为老年人提供的生活照料、康复护理、健康管理、精神慰藉、紧急救援等服务，主要包括居家养老服务、社区养老服务和机构养老服务。
本条例所称的养老服务机构，包括为老年人提供全日集中住宿和照料护理服务的养老机构，以及为老年人提供居家和社区养老服务的居家社区养老服务机构。
地域和事项 · 「本市行政区域内的养老服务以及相关扶持保障、监督管理等活动，适用本条例。」
-/
def domain_47edc0560861_2 : Domain := ⟨"上海市", "", "的养老服务以及相关扶持保障、监督管理等活动", false⟩
def check_47edc0560861_2 := route domain_47edc0560861_2
theorem rule_47edc0560861_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_47edc0560861_2 p c fact other = .included ↔ territory domain_47edc0560861_2 p c ∧
    fact domain_47edc0560861_2.subject = .yes ∧ (domain_47edc0560861_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_47edc0560861_2 p c fact other
example : check_47edc0560861_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_47edc0560861_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_47edc0560861_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市农村集体资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a388a63a308e1
原文
第二条　本市行政区域内农村集体资产管理及其监督等活动，适用本条例。
本条例所称农村集体资产，是指乡镇、村、组农村集体经济组织全体成员集体所有的资产。
本条例所称农村集体经济组织，是指乡镇、村、组成员以生产资料集体所有制为基础建立的合作经营、民主管理、服务成员的组织。
地域和事项 · 「本市行政区域内农村集体资产管理及其监督等活动，适用本条例。」
-/
def domain_9bb66f7a66d1_2 : Domain := ⟨"上海市", "", "农村集体资产管理及其监督等活动", false⟩
def check_9bb66f7a66d1_2 := route domain_9bb66f7a66d1_2
theorem rule_9bb66f7a66d1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9bb66f7a66d1_2 p c fact other = .included ↔ territory domain_9bb66f7a66d1_2 p c ∧
    fact domain_9bb66f7a66d1_2.subject = .yes ∧ (domain_9bb66f7a66d1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9bb66f7a66d1_2 p c fact other
example : check_9bb66f7a66d1_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_9bb66f7a66d1_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9bb66f7a66d1_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市农村集体资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a388a63a308e1
原文
第二十八条　有下列情形之一的，农村集体经济组织应当委托具备法定资质的资产评估机构对农村集体资产进行评估：
（一）将农村集体资产作价出资的；
（二）转让农村集体资产达到章程规定的限额的；
（三）因村民小组、村、乡镇撤制或者农村集体经济组织解散，需要调整农村集体资产权属或者处置农村集体资产的；
（四）法律、法规规定需要进行评估的其他情形。
农村集体资产评估结果应当向本集体经济组织成员公示。
列举情形之一 · 「有下列情形之一的，农村集体经济组织应当委托具备法定资质的资产评估机构对农村集体资产进行评估：」
-/
def check_9bb66f7a66d1_28 := review .alternative 4
theorem rule_9bb66f7a66d1_28 (xs : List Item) :
    check_9bb66f7a66d1_28 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_9bb66f7a66d1_28 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_9bb66f7a66d1_28 (List.replicate 4 .no) = .clear := by decide
example : check_9bb66f7a66d1_28 (List.replicate 4 .unknown) = .pending := by decide
example : check_9bb66f7a66d1_28 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文
第十一条　出租汽车驾驶员必须具备下列条件：
（一）有初中以上文化程度；
（二）有本市公安部门核发的机动车驾驶证；
（三）经出租汽车职业培训合格；
（四）遵守法律、法规。
被取消客运服务资格的驾驶员，自取消资格之日起五年内不得担任出租汽车驾驶员。
分项义务 · 「出租汽车驾驶员必须具备下列条件：」
-/
def check_b73823c17155_11 := review .obligation 4
theorem rule_b73823c17155_11 (xs : List Item) :
    check_b73823c17155_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b73823c17155_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b73823c17155_11 (List.replicate 4 .yes) = .clear := by decide
example : check_b73823c17155_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_b73823c17155_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文
第二十二条　向全行业开放的出租汽车营业站的调度员应当遵守下列规定：
（一）佩戴服务标志，衣着整洁，文明礼貌；
（二）有车必供，按序调派，并且及时调集车辆疏散乘客；
（三）制止驾驶员拒绝运送乘客和不服从调派的行为。
分项义务 · 「向全行业开放的出租汽车营业站的调度员应当遵守下列规定：」
-/
def check_b73823c17155_22 := review .obligation 3
theorem rule_b73823c17155_22 (xs : List Item) :
    check_b73823c17155_22 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_b73823c17155_22 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_b73823c17155_22 (List.replicate 3 .yes) = .clear := by decide
example : check_b73823c17155_22 (List.replicate 3 .unknown) = .pending := by decide
example : check_b73823c17155_22 (List.replicate 2 .no) = .wrongCount := by decide

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文
第二十三条　客运服务驾驶员应当遵守下列规定：
（一）衣着整洁，文明礼貌，不在车厢内吸烟；
（二）携带符合规定的营运资格证件；
（三）上、下客时按照规定停车；
（四）按照合理路线或者乘客要求的路线行驶；
（五）按照规定操作计价器；
（六）按照标准收费并且出具车费发票；
（七）符合其他有关客运服务规范的要求。
分项义务 · 「客运服务驾驶员应当遵守下列规定：」
-/
def check_b73823c17155_23 := review .obligation 7
theorem rule_b73823c17155_23 (xs : List Item) :
    check_b73823c17155_23 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_b73823c17155_23 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_b73823c17155_23 (List.replicate 7 .yes) = .clear := by decide
example : check_b73823c17155_23 (List.replicate 7 .unknown) = .pending := by decide
example : check_b73823c17155_23 (List.replicate 6 .no) = .wrongCount := by decide

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文
第二条　在本市行政区域内的企业、个体经济组织，以及国家机关、事业单位、社会团体等用人单位（以下统称用人单位）与劳动者建立或者形成劳动合同关系的，适用本条例。
地域和事项 · 「在本市行政区域内的企业、个体经济组织，以及国家机关、事业单位、社会团体等用人单位（以下统称用人单位）与劳动者建立或者形成劳动合同关系的，适用本条例。」
-/
def domain_0c5515efa38c_2 : Domain := ⟨"上海市", "", "的企业、个体经济组织，以及国家机关、事业单位、社会团体等用人单位（以下统称用人单位）与劳动者建立或者形成劳动合同关系的", false⟩
def check_0c5515efa38c_2 := route domain_0c5515efa38c_2
theorem rule_0c5515efa38c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0c5515efa38c_2 p c fact other = .included ↔ territory domain_0c5515efa38c_2 p c ∧
    fact domain_0c5515efa38c_2.subject = .yes ∧ (domain_0c5515efa38c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0c5515efa38c_2 p c fact other
example : check_0c5515efa38c_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_0c5515efa38c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0c5515efa38c_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文
第二十条　有下列情形之一的，劳动合同无效：
（一）违反法律、行政法规的；
（二）采取欺诈、威胁等手段订立的。
无效的劳动合同，自订立的时候起，就没有法律约束力。确认劳动合同部分无效的，如果不影响其余部分的效力，其余部分仍然有效。
劳动合同的无效，由劳动争议仲裁委员会或者人民法院确认。
列举情形之一 · 「有下列情形之一的，劳动合同无效：」
-/
def check_0c5515efa38c_20 := review .alternative 2
theorem rule_0c5515efa38c_20 (xs : List Item) :
    check_0c5515efa38c_20 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_0c5515efa38c_20 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_0c5515efa38c_20 (List.replicate 2 .no) = .clear := by decide
example : check_0c5515efa38c_20 (List.replicate 2 .unknown) = .pending := by decide
example : check_0c5515efa38c_20 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文
第三十七条　有下列情形之一的，劳动合同终止：
（一）劳动合同期满的；
（二）当事人约定的劳动合同终止条件出现的；
（三）用人单位破产、解散或者被撤销的；
（四）劳动者退休、退职、死亡的。
劳动合同当事人实际已不履行劳动合同满三个月的，劳动合同可以终止。
劳动者患职业病、因工负伤，被确认为部分丧失劳动能力，用人单位按照规定支付伤残就业补助金的，劳动合同可以终止。
列举情形之一 · 「有下列情形之一的，劳动合同终止：」
-/
def check_0c5515efa38c_37 := review .alternative 4
theorem rule_0c5515efa38c_37 (xs : List Item) :
    check_0c5515efa38c_37 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_0c5515efa38c_37 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_0c5515efa38c_37 (List.replicate 4 .no) = .clear := by decide
example : check_0c5515efa38c_37 (List.replicate 4 .unknown) = .pending := by decide
example : check_0c5515efa38c_37 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《上海市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4fa5883415dc
原文
第四条　人大街道工委应当在街道辖区内履行下列职责：
（一）宣传贯彻宪法、法律、法规和人民代表大会及其常务委员会的决议、决定；
（二）联系各级人民代表大会代表，听取和反映代表意见和建议，为代表执行代表职务提供服务保障；
（三）加强人大代表之家、代表联络站、代表联系点等代表联系群众平台的建设和管理，组织和服务代表开展联系选民和群众活动，听取和反映选民和群众的意见和要求；
（四）服务保障区人民代表大会代表做好区人民代表大会会议期间的工作、参加闭会期间的活动，协助代表提出议案或建议、批评和意见；
（五）协调和督促街道办事处和区其他国家机关派驻街道工作机构处理区人民代表大会代表提出的议案或建议、批评和意见；
（六）服务保障区人民代表大会代表向原选区选民报告履职情况，向选民公开代表的基本信息、联系方式和履职情况等，按照规定做好代表履职登记工作；
（七）法律、法规规定的其他工作。
分项义务 · 「人大街道工委应当在街道辖区内履行下列职责：」
-/
def check_6922a75821e5_4 := review .obligation 7
theorem rule_6922a75821e5_4 (xs : List Item) :
    check_6922a75821e5_4 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_6922a75821e5_4 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_6922a75821e5_4 (List.replicate 7 .yes) = .clear := by decide
example : check_6922a75821e5_4 (List.replicate 7 .unknown) = .pending := by decide
example : check_6922a75821e5_4 (List.replicate 6 .no) = .wrongCount := by decide

/- 《上海市区和乡镇人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e
原文
第九条　区和乡镇选举委员会履行下列职责：
（一）制定本级人民代表大会代表的选举工作计划；
（二）划分选举本级人民代表大会代表的选区，分配各选区应选代表的名额；
（三）宣传有关法律法规，培训选举工作人员；
（四）进行选民登记，审查选民资格，公布选民名单；受理对于选民名单不同意见的申诉，并作出决定；
（五）确定选举日期；
（六）汇总和公布代表候选人名单，了解核实并组织介绍代表候选人的情况；根据较多数选民的意见，确定并公布正式代表候选人名单；
（七）委派人员主持投票选举；
（八）确定选举结果是否有效，公布当选代表名单；
（九）受理对选举中违法行为的检举和控告；
（十）法律法规规定的其他职责。
选举委员会应当及时公布选举信息。
分项义务 · 「区和乡镇选举委员会履行下列职责：」
-/
def check_c4eb1675a11e_9 := review .obligation 10
theorem rule_c4eb1675a11e_9 (xs : List Item) :
    check_c4eb1675a11e_9 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_c4eb1675a11e_9 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_c4eb1675a11e_9 (List.replicate 10 .yes) = .clear := by decide
example : check_c4eb1675a11e_9 (List.replicate 10 .unknown) = .pending := by decide
example : check_c4eb1675a11e_9 (List.replicate 9 .no) = .wrongCount := by decide

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文
第二条　本市行政区域内医疗保障的体系建设、基金运行、医药管理、经办服务及监督管理，适用本条例。
地域和事项 · 「本市行政区域内医疗保障的体系建设、基金运行、医药管理、经办服务及监督管理，适用本条例。」
-/
def domain_ce5b2d44e722_2 : Domain := ⟨"上海市", "", "医疗保障的体系建设、基金运行、医药管理、经办服务及监督管理", false⟩
def check_ce5b2d44e722_2 := route domain_ce5b2d44e722_2
theorem rule_ce5b2d44e722_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ce5b2d44e722_2 p c fact other = .included ↔ territory domain_ce5b2d44e722_2 p c ∧
    fact domain_ce5b2d44e722_2.subject = .yes ∧ (domain_ce5b2d44e722_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ce5b2d44e722_2 p c fact other
example : check_ce5b2d44e722_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_ce5b2d44e722_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ce5b2d44e722_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5166bf244e67
原文
第十四条　经营者发行单用途卡的金额规模应当与其自身经营能力和财务状况相匹配。
经营者有下列情形之一的，不得发行单用途卡或者为消费者办理续卡：
（一）被人民法院列为失信被执行人，或者其法定代表人、主要负责人、实际控制人因其单位违法行为被人民法院列为失信被执行人的；
（二）出现重大经营风险，有可能影响按照合同约定或者交易习惯正常提供商品或者服务的；
（三）通过登记的住所或者经营场所无法联系，被列入经营异常名录的；
（四）正在办理注销手续的；
（五）有本规定第三十七条第二款规定情形的；
（六）已被责令暂时停止发卡、续卡的；
（七）法律、法规和国家有关规定明确的其他情形。
经营者不得隐瞒计划终止经营或者不能正常经营的事实，诱导消费者购买单用途卡或者办理续卡。
列举情形之一 · 「经营者有下列情形之一的，不得发行单用途卡或者为消费者办理续卡：」
-/
def check_99fe222c87bb_14 := review .alternative 7
theorem rule_99fe222c87bb_14 (xs : List Item) :
    check_99fe222c87bb_14 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_99fe222c87bb_14 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_99fe222c87bb_14 (List.replicate 7 .no) = .clear := by decide
example : check_99fe222c87bb_14 (List.replicate 7 .unknown) = .pending := by decide
example : check_99fe222c87bb_14 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《上海市历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb17302bf5917
原文
第二条　本市行政区域内历史文化名镇保护及相关活动，适用本条例。
地域和事项 · 「本市行政区域内历史文化名镇保护及相关活动，适用本条例。」
-/
def domain_7bb476508a3b_2 : Domain := ⟨"上海市", "", "历史文化名镇保护及相关活动", false⟩
def check_7bb476508a3b_2 := route domain_7bb476508a3b_2
theorem rule_7bb476508a3b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7bb476508a3b_2 p c fact other = .included ↔ territory domain_7bb476508a3b_2 p c ∧
    fact domain_7bb476508a3b_2.subject = .yes ∧ (domain_7bb476508a3b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7bb476508a3b_2 p c fact other
example : check_7bb476508a3b_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_7bb476508a3b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7bb476508a3b_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb17302bf5917
原文
第九条　历史文化名镇应当具备下列条件：
（一）保存文物特别丰富；
（二）历史建筑集中成片；
（三）保留着传统格局和历史风貌；
（四）历史上曾经作为政治、经济、文化、交通中心或者军事要地，或者发生过重要历史事件，或者其传统产业、历史上建设的重大工程对本地区的发展产生过重要影响，或者能够集中反映本地区建筑的文化特色、民族特色。
历史文化名镇的申报、批准、公布，依照《历史文化名城名镇名村保护条例》的规定执行。
分项义务 · 「历史文化名镇应当具备下列条件：」
-/
def check_7bb476508a3b_9 := review .obligation 4
theorem rule_7bb476508a3b_9 (xs : List Item) :
    check_7bb476508a3b_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_7bb476508a3b_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_7bb476508a3b_9 (List.replicate 4 .yes) = .clear := by decide
example : check_7bb476508a3b_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_7bb476508a3b_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文
第十六条　历史文化风貌区保护规划应当包括下列内容：
（一）该地区的历史文化风貌特色及其保护准则；
（二）该地区的核心保护范围和建设控制范围；
（三）该地区土地使用性质的规划控制和调整，以及建筑空间环境和景观的保护要求；
（四）该地区相关历史建筑的保护要求；
（五）该地区与历史文化风貌不协调的建筑的整改要求；
（六）该地区风貌保护道路、风貌保护河道的保护要求；
（七）控制性详细规划编制规范要求的其他内容。
风貌保护街坊的保护规划应当包括前款第一项、第三项、第四项、第五项和第七项内容。
单独编制的风貌保护道路、风貌保护河道保护规划，应当包括线型或者走向、宽度、断面形式、沿线建筑等要素的保护要求和保护措施。
风貌保护道路和风貌保护河道不得擅自改变线型或者走向、宽度、断面形式。确需调整的，应当按照法定程序对相关规划进行调整。
分项义务 · 「历史文化风貌区保护规划应当包括下列内容：」
-/
def check_2fb566997ab1_16 := review .obligation 7
theorem rule_2fb566997ab1_16 (xs : List Item) :
    check_2fb566997ab1_16 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_2fb566997ab1_16 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_2fb566997ab1_16 (List.replicate 7 .yes) = .clear := by decide
example : check_2fb566997ab1_16 (List.replicate 7 .unknown) = .pending := by decide
example : check_2fb566997ab1_16 (List.replicate 6 .no) = .wrongCount := by decide

/- 《上海市反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f99f6d00a19
原文
第二条　本市行政区域内的机关、人民团体、企业事业组织、其他社会组织和公民履行反间谍安全防范义务，以及国家安全机关等部门组织实施反间谍安全防范工作，适用本条例。
地域和事项 · 「本市行政区域内的机关、人民团体、企业事业组织、其他社会组织和公民履行反间谍安全防范义务，以及国家安全机关等部门组织实施反间谍安全防范工作，适用本条例。」
-/
def domain_13ae36e893e8_2 : Domain := ⟨"上海市", "", "的机关、人民团体、企业事业组织、其他社会组织和公民履行反间谍安全防范义务，以及国家安全机关等部门组织实施反间谍安全防范工作", false⟩
def check_13ae36e893e8_2 := route domain_13ae36e893e8_2
theorem rule_13ae36e893e8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_13ae36e893e8_2 p c fact other = .included ↔ territory domain_13ae36e893e8_2 p c ∧
    fact domain_13ae36e893e8_2.subject = .yes ∧ (domain_13ae36e893e8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_13ae36e893e8_2 p c fact other
example : check_13ae36e893e8_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_13ae36e893e8_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_13ae36e893e8_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f99f6d00a19
原文
第十条　国家安全机关负责指导、监督和检查本行政区域内的反间谍安全防范工作，履行下列职责：
（一）组织制定反间谍安全防范工作指导规范，依法对机关、人民团体、企业事业组织和其他社会组织履行反间谍安全防范义务、开展反间谍安全防范工作进行指导、提供帮助；
（二）推动、指导国家安全人民防线组织建设；
（三）会同有关部门，研究确定并动态调整反间谍安全防范重点单位；
（四）分析研判反间谍安全防范工作形势，向有关单位提出加强和改进工作的意见和建议；
（五）依法开展反间谍安全防范检查，督促有关单位落实整改措施、消除安全隐患；
（六）其他依法应当履行的反间谍安全防范职责。
分项义务 · 「国家安全机关负责指导、监督和检查本行政区域内的反间谍安全防范工作，履行下列职责：」
-/
def check_13ae36e893e8_10 := review .obligation 6
theorem rule_13ae36e893e8_10 (xs : List Item) :
    check_13ae36e893e8_10 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_13ae36e893e8_10 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_13ae36e893e8_10 (List.replicate 6 .yes) = .clear := by decide
example : check_13ae36e893e8_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_13ae36e893e8_10 (List.replicate 5 .no) = .wrongCount := by decide

/- 《上海市反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f99f6d00a19
原文
第十一条　行业主管部门应当根据主管行业特点，做好本行业的反间谍安全防范工作，履行下列职责：
（一）根据反间谍安全防范工作指导规范，明确本行业反间谍安全防范工作要求；
（二）指导、督促本行业所属单位履行反间谍安全防范义务；
（三）配合国家安全机关确定本行业反间谍安全防范重点单位；
（四）其他依法应当履行的反间谍安全防范行业管理职责。
分项义务 · 「行业主管部门应当根据主管行业特点，做好本行业的反间谍安全防范工作，履行下列职责：」
-/
def check_13ae36e893e8_11 := review .obligation 4
theorem rule_13ae36e893e8_11 (xs : List Item) :
    check_13ae36e893e8_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_13ae36e893e8_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_13ae36e893e8_11 (List.replicate 4 .yes) = .clear := by decide
example : check_13ae36e893e8_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_13ae36e893e8_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文
第二条　本条例适用于本市行政区域内能源发展、产业结构、生活消费等领域的发展方式绿色转型活动。
地域和事项 · 「本条例适用于本市行政区域内能源发展、产业结构、生活消费等领域的发展方式绿色转型活动。」
-/
def domain_0805a830aefd_2 : Domain := ⟨"上海市", "", "能源发展、产业结构、生活消费等领域的发展方式绿色转型活动", false⟩
def check_0805a830aefd_2 := route domain_0805a830aefd_2
theorem rule_0805a830aefd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0805a830aefd_2 p c fact other = .included ↔ territory domain_0805a830aefd_2 p c ∧
    fact domain_0805a830aefd_2.subject = .yes ∧ (domain_0805a830aefd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0805a830aefd_2 p c fact other
example : check_0805a830aefd_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_0805a830aefd_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0805a830aefd_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb50922f050c
原文
第三条　本市行政区域内古树、名木和古树后续资源的保护，适用本条例。
地域和事项 · 「本市行政区域内古树、名木和古树后续资源的保护，适用本条例。」
-/
def domain_494cf19965a3_3 : Domain := ⟨"上海市", "", "古树、名木和古树后续资源的保护", false⟩
def check_494cf19965a3_3 := route domain_494cf19965a3_3
theorem rule_494cf19965a3_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_494cf19965a3_3 p c fact other = .included ↔ territory domain_494cf19965a3_3 p c ∧
    fact domain_494cf19965a3_3.subject = .yes ∧ (domain_494cf19965a3_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_494cf19965a3_3 p c fact other
example : check_494cf19965a3_3 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_494cf19965a3_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_494cf19965a3_3 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市台湾同胞投资权益保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbefddc73026
原文
第三条　在本市行政区域内台湾同胞的投资权益保护，以及其他相关权益保护，适用本规定。
地域和事项 · 「在本市行政区域内台湾同胞的投资权益保护，以及其他相关权益保护，适用本规定。」
-/
def domain_be7c0a20b66a_3 : Domain := ⟨"上海市", "", "台湾同胞的投资权益保护，以及其他相关权益保护", false⟩
def check_be7c0a20b66a_3 := route domain_be7c0a20b66a_3
theorem rule_be7c0a20b66a_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_be7c0a20b66a_3 p c fact other = .included ↔ territory domain_be7c0a20b66a_3 p c ∧
    fact domain_be7c0a20b66a_3.subject = .yes ∧ (domain_be7c0a20b66a_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_be7c0a20b66a_3 p c fact other
example : check_be7c0a20b66a_3 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_be7c0a20b66a_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_be7c0a20b66a_3 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文
第三条　本市行政区域内鉴定机构、鉴定人从事司法鉴定活动及其监督管理，适用本条例。
地域和事项 · 「本市行政区域内鉴定机构、鉴定人从事司法鉴定活动及其监督管理，适用本条例。」
-/
def domain_48d2c42b3aa9_3 : Domain := ⟨"上海市", "", "鉴定机构、鉴定人从事司法鉴定活动及其监督管理", false⟩
def check_48d2c42b3aa9_3 := route domain_48d2c42b3aa9_3
theorem rule_48d2c42b3aa9_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_48d2c42b3aa9_3 p c fact other = .included ↔ territory domain_48d2c42b3aa9_3 p c ∧
    fact domain_48d2c42b3aa9_3.subject = .yes ∧ (domain_48d2c42b3aa9_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_48d2c42b3aa9_3 p c fact other
example : check_48d2c42b3aa9_3 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_48d2c42b3aa9_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_48d2c42b3aa9_3 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文
第三十二条　有下列情形之一的，司法鉴定机构可以根据办案机关的要求进行补充鉴定：
（一）原委托鉴定事项有遗漏的；
（二）办案机关就原委托鉴定事项提供新的鉴定材料的；
（三）其他需要补充鉴定的情形。
补充鉴定是原委托鉴定的组成部分，应当由原司法鉴定人进行；因原司法鉴定人离职等特殊原因无法由原司法鉴定人进行的，原司法鉴定机构应当指定其他符合条件的司法鉴定人进行。
列举情形之一 · 「有下列情形之一的，司法鉴定机构可以根据办案机关的要求进行补充鉴定：」
-/
def check_48d2c42b3aa9_32 := review .alternative 3
theorem rule_48d2c42b3aa9_32 (xs : List Item) :
    check_48d2c42b3aa9_32 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_48d2c42b3aa9_32 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_48d2c42b3aa9_32 (List.replicate 3 .no) = .clear := by decide
example : check_48d2c42b3aa9_32 (List.replicate 3 .unknown) = .pending := by decide
example : check_48d2c42b3aa9_32 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文
第三十三条　有下列情形之一的，司法鉴定机构可以接受办案机关委托进行重新鉴定：
（一）原司法鉴定人不具有从事委托鉴定事项执业资格的；
（二）原司法鉴定机构超出业务范围组织鉴定的；
（三）原司法鉴定人应当回避没有回避的；
（四）办案机关认为需要重新鉴定的；
（五）法律规定的其他情形。
重新鉴定应当委托原司法鉴定机构以外的司法鉴定机构进行；因特殊原因，重新鉴定也可以委托原司法鉴定机构进行，但原司法鉴定机构应当指定原司法鉴定人以外的其他符合条件的司法鉴定人进行。
列举情形之一 · 「有下列情形之一的，司法鉴定机构可以接受办案机关委托进行重新鉴定：」
-/
def check_48d2c42b3aa9_33 := review .alternative 5
theorem rule_48d2c42b3aa9_33 (xs : List Item) :
    check_48d2c42b3aa9_33 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_48d2c42b3aa9_33 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_48d2c42b3aa9_33 (List.replicate 5 .no) = .clear := by decide
example : check_48d2c42b3aa9_33 (List.replicate 5 .unknown) = .pending := by decide
example : check_48d2c42b3aa9_33 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《上海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e70fc5af36d8
原文
第三条　本市行政区域内商品交易市场的设置、经营管理、场内交易以及相关监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内商品交易市场的设置、经营管理、场内交易以及相关监督管理活动，适用本条例。」
-/
def domain_4f1af66b8aff_3 : Domain := ⟨"上海市", "", "商品交易市场的设置、经营管理、场内交易以及相关监督管理活动", false⟩
def check_4f1af66b8aff_3 := route domain_4f1af66b8aff_3
theorem rule_4f1af66b8aff_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4f1af66b8aff_3 p c fact other = .included ↔ territory domain_4f1af66b8aff_3 p c ∧
    fact domain_4f1af66b8aff_3.subject = .yes ∧ (domain_4f1af66b8aff_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_4f1af66b8aff_3 p c fact other
example : check_4f1af66b8aff_3 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_4f1af66b8aff_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4f1af66b8aff_3 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市商品包装物减量若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d786bd28914b5
原文
第二条　在本市行政区域内生产、销售的商品包装及其监督管理，适用本规定。
地域和事项 · 「在本市行政区域内生产、销售的商品包装及其监督管理，适用本规定。」
-/
def domain_53a8a738416f_2 : Domain := ⟨"上海市", "", "生产、销售的商品包装及其监督管理", false⟩
def check_53a8a738416f_2 := route domain_53a8a738416f_2
theorem rule_53a8a738416f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_53a8a738416f_2 p c fact other = .included ↔ territory domain_53a8a738416f_2 p c ∧
    fact domain_53a8a738416f_2.subject = .yes ∧ (domain_53a8a738416f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_53a8a738416f_2 p c fact other
example : check_53a8a738416f_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_53a8a738416f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_53a8a738416f_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
原文
第二条　本条例适用于本市行政区域内的土壤污染防治及相关活动。
本条例所称土壤污染，是指因人为因素导致某种物质进入陆地表层土壤，引起土壤化学、物理、生物等方面特性的改变，影响土壤功能和有效利用，危害公众健康或者破坏生态环境的现象。
地域和事项 · 「本条例适用于本市行政区域内的土壤污染防治及相关活动。」
-/
def domain_8b94bdea824c_2 : Domain := ⟨"上海市", "", "的土壤污染防治及相关活动", false⟩
def check_8b94bdea824c_2 := route domain_8b94bdea824c_2
theorem rule_8b94bdea824c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8b94bdea824c_2 p c fact other = .included ↔ territory domain_8b94bdea824c_2 p c ∧
    fact domain_8b94bdea824c_2.subject = .yes ∧ (domain_8b94bdea824c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8b94bdea824c_2 p c fact other
example : check_8b94bdea824c_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_8b94bdea824c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8b94bdea824c_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
原文
第三十三条　风险管控、修复活动中需要转运污染土壤的，应当遵守下列规定：
（一）修复施工单位制定转运计划，将运输时间、方式、线路和污染土壤数量、去向、最终处置措施等，提前报所在地和接收地生态环境部门；
（二）修复施工单位、运输单位和接收单位填写、运行污染土壤转运联单；
（三）转运的污染土壤属于危险废物的，修复施工单位依照法律法规和相关标准的要求进行处置。
分项义务 · 「风险管控、修复活动中需要转运污染土壤的，应当遵守下列规定：」
-/
def check_8b94bdea824c_33 := review .obligation 3
theorem rule_8b94bdea824c_33 (xs : List Item) :
    check_8b94bdea824c_33 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_8b94bdea824c_33 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_8b94bdea824c_33 (List.replicate 3 .yes) = .clear := by decide
example : check_8b94bdea824c_33 (List.replicate 3 .unknown) = .pending := by decide
example : check_8b94bdea824c_33 (List.replicate 2 .no) = .wrongCount := by decide

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
原文
第三十五条　有下列情形之一的，土地使用权人应当按照国家和本市有关规定开展建设用地土壤污染状况调查：
（一）土壤污染状况普查、详查和监测、现场检查表明建设用地地块有土壤污染风险的；
（二）用途变更为住宅、公共管理与公共服务用地、商业服务业用地的；
（三）土壤污染重点监管单位和曾经列入土壤污染重点监管单位名录的单位生产经营用地用途变更或者土地使用权收回、转让的。
前款第一项规定的土壤污染状况调查，土地使用权人应当在接到区生态环境部门书面通知后六个月内完成；前款第二项、第三项规定的土壤污染状况调查，土地使用权人应当在土地用途变更或者土地使用权收回、转让前完成。
除本条第一款规定的情形外，其他工业用地用途变更或者土地使用权收回、转让前，鼓励土地使用权人开展土壤污染状况调查。
按照国家规定将厂房、仓储等非居住存量房屋改建为保障性租赁住房的，应当在项目认定阶段开展土壤污染状况调查。
列举情形之一 · 「有下列情形之一的，土地使用权人应当按照国家和本市有关规定开展建设用地土壤污染状况调查：」
-/
def check_8b94bdea824c_35 := review .alternative 3
theorem rule_8b94bdea824c_35 (xs : List Item) :
    check_8b94bdea824c_35 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_8b94bdea824c_35 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_8b94bdea824c_35 (List.replicate 3 .no) = .clear := by decide
example : check_8b94bdea824c_35 (List.replicate 3 .unknown) = .pending := by decide
example : check_8b94bdea824c_35 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《上海市地下空间规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38820c0108ba
原文
第二条　本市行政区域内地下空间开发的规划、建设及相关管理活动，适用本条例。
地域和事项 · 「本市行政区域内地下空间开发的规划、建设及相关管理活动，适用本条例。」
-/
def domain_4e0a855a74b7_2 : Domain := ⟨"上海市", "", "地下空间开发的规划、建设及相关管理活动", false⟩
def check_4e0a855a74b7_2 := route domain_4e0a855a74b7_2
theorem rule_4e0a855a74b7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4e0a855a74b7_2 p c fact other = .included ↔ territory domain_4e0a855a74b7_2 p c ∧
    fact domain_4e0a855a74b7_2.subject = .yes ∧ (domain_4e0a855a74b7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4e0a855a74b7_2 p c fact other
example : check_4e0a855a74b7_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_4e0a855a74b7_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4e0a855a74b7_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128534c6c12ea
原文
第二条　本条例适用于本市行政区域内地名的命名、使用、标志设置及其相关的管理活动。
地域和事项 · 「本条例适用于本市行政区域内地名的命名、使用、标志设置及其相关的管理活动。」
-/
def domain_ca0bdcdcb82c_2 : Domain := ⟨"上海市", "", "地名的命名、使用、标志设置及其相关的管理活动", false⟩
def check_ca0bdcdcb82c_2 := route domain_ca0bdcdcb82c_2
theorem rule_ca0bdcdcb82c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ca0bdcdcb82c_2 p c fact other = .included ↔ territory domain_ca0bdcdcb82c_2 p c ∧
    fact domain_ca0bdcdcb82c_2.subject = .yes ∧ (domain_ca0bdcdcb82c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ca0bdcdcb82c_2 p c fact other
example : check_ca0bdcdcb82c_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_ca0bdcdcb82c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ca0bdcdcb82c_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128534c6c12ea
原文
第七条　地名的命名应当遵循下列规定：
（一）维护国家主权、领土完整和民族尊严，有利于人民团结；
（二）体现当地历史、文化、地理或者经济特征，与城市规划所确定的使用功能相适应；
（三）含义健康，符合社会道德风尚；
（四）禁止使用国家领导人的名字；
（五）用字准确规范，避免使用生僻字；
（六）一地一名，名实相符，使用方便；
（七）派生地名与主地名相协调。
分项义务 · 「地名的命名应当遵循下列规定：」
-/
def check_ca0bdcdcb82c_7 := review .obligation 7
theorem rule_ca0bdcdcb82c_7 (xs : List Item) :
    check_ca0bdcdcb82c_7 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_ca0bdcdcb82c_7 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_ca0bdcdcb82c_7 (List.replicate 7 .yes) = .clear := by decide
example : check_ca0bdcdcb82c_7 (List.replicate 7 .unknown) = .pending := by decide
example : check_ca0bdcdcb82c_7 (List.replicate 6 .no) = .wrongCount := by decide

/- 《上海市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128534c6c12ea
原文
第三十七条　任何单位和个人都有保护地名标志的义务，禁止下列行为：
（一）涂改、玷污地名标志；
（二）遮挡、覆盖地名标志；
（三）擅自移动、拆除地名标志；
（四）损坏地名标志的其他行为。
需要移动或者拆除地名标志的，应当与地名标志的设置人协商一致，经有关主管部门或者区、县地名办同意并承担相应的补偿费用后，方可实施。
分项禁止 · 「任何单位和个人都有保护地名标志的义务，禁止下列行为：」
-/
def check_ca0bdcdcb82c_37 := review .prohibition 4
theorem rule_ca0bdcdcb82c_37 (xs : List Item) :
    check_ca0bdcdcb82c_37 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_ca0bdcdcb82c_37 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_ca0bdcdcb82c_37 (List.replicate 4 .no) = .clear := by decide
example : check_ca0bdcdcb82c_37 (List.replicate 4 .unknown) = .pending := by decide
example : check_ca0bdcdcb82c_37 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《上海市地面沉降防治管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997a7fa29b429f
原文
第二条　本条例适用于本市行政区域内因抽取地下水和工程建设活动等引起的地面沉降的监测、防治及其相关监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内因抽取地下水和工程建设活动等引起的地面沉降的监测、防治及其相关监督管理活动。」
-/
def domain_655bb45f217c_2 : Domain := ⟨"上海市", "", "因抽取地下水和工程建设活动等引起的地面沉降的监测、防治及其相关监督管理活动", false⟩
def check_655bb45f217c_2 := route domain_655bb45f217c_2
theorem rule_655bb45f217c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_655bb45f217c_2 p c fact other = .included ↔ territory domain_655bb45f217c_2 p c ∧
    fact domain_655bb45f217c_2.subject = .yes ∧ (domain_655bb45f217c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_655bb45f217c_2 p c fact other
example : check_655bb45f217c_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_655bb45f217c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_655bb45f217c_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文
第四十八条　有下列情形之一的，组织编制机关方可按照规定的权限和程序修改城市总体规划，中心城分区规划和单元规划，郊区区总体规划，新城、新市镇总体规划，特定区域单元规划：
（一）所依据的城乡规划发生变更，并提出修改规划要求的；
（二）行政区划调整确需修改规划的；
（三）因国务院批准重大建设工程确需修改规划的；
（四）经评估确需修改规划的；
（五）城乡规划的审批机关认为应当修改规划的其他情形。
修改前款规定的城乡规划前，组织编制机关应当对原规划的实施情况进行总结，并向市或者区人民代表大会常务委员会和原审批机关报告。修改涉及城乡规划强制性内容的，应当先向原审批机关提出专题报告，经同意后，方可编制修改方案。
修改控制性详细规划的，组织编制机关应当对修改的必要性进行论证，采取听证会或者其他方式征求规划地段内利害关系人的意见，并向原审批机关提出专题报告，经原审批机关同意后，方可编制修改方案。
列举情形之一 · 「有下列情形之一的，组织编制机关方可按照规定的权限和程序修改城市总体规划，中心城分区规划和单元规划，郊区区总体规划，新城、新市镇总体规划，特定区域单元规划：」
-/
def check_f9563f9fdfd6_48 := review .alternative 5
theorem rule_f9563f9fdfd6_48 (xs : List Item) :
    check_f9563f9fdfd6_48 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_f9563f9fdfd6_48 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_f9563f9fdfd6_48 (List.replicate 5 .no) = .clear := by decide
example : check_f9563f9fdfd6_48 (List.replicate 5 .unknown) = .pending := by decide
example : check_f9563f9fdfd6_48 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文
第二条　本市行政区域内的城市更新活动及其监督管理，适用本条例。
本条例所称城市更新，是指在本市建成区内开展持续改善城市空间形态和功能的活动，具体包括：
（一）加强基础设施和公共设施建设，提高超大城市服务水平；
（二）优化区域功能布局，塑造城市空间新格局；
（三）提升整体居住品质，改善城市人居环境；
（四）加强历史文化保护，塑造城市特色风貌；
（五）市人民政府认定的其他城市更新活动。
地域和事项 · 「本市行政区域内的城市更新活动及其监督管理，适用本条例。」
-/
def domain_6b4826a0ef79_2 : Domain := ⟨"上海市", "", "的城市更新活动及其监督管理", false⟩
def check_6b4826a0ef79_2 := route domain_6b4826a0ef79_2
theorem rule_6b4826a0ef79_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6b4826a0ef79_2 p c fact other = .included ↔ territory domain_6b4826a0ef79_2 p c ∧
    fact domain_6b4826a0ef79_2.subject = .yes ∧ (domain_6b4826a0ef79_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6b4826a0ef79_2 p c fact other
example : check_6b4826a0ef79_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_6b4826a0ef79_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6b4826a0ef79_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c84951a9f
原文
第二条　本条例适用于本市行政区域内的城市管理综合行政执法活动。
前款所称的城市管理综合行政执法是指市和区城市管理行政执法部门（以下简称城管执法部门）以及街道办事处、乡镇人民政府依法相对集中行使有关行政管理部门在城市管理领域的全部或部分行政处罚权及相关的行政检查权和行政强制权的行为。
地域和事项 · 「本条例适用于本市行政区域内的城市管理综合行政执法活动。」
-/
def domain_36f69333fd7f_2 : Domain := ⟨"上海市", "", "的城市管理综合行政执法活动", false⟩
def check_36f69333fd7f_2 := route domain_36f69333fd7f_2
theorem rule_36f69333fd7f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_36f69333fd7f_2 p c fact other = .included ↔ territory domain_36f69333fd7f_2 p c ∧
    fact domain_36f69333fd7f_2.subject = .yes ∧ (domain_36f69333fd7f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_36f69333fd7f_2 p c fact other
example : check_36f69333fd7f_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_36f69333fd7f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_36f69333fd7f_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文
第三条　本条例适用于本市行政区域内城市道路的规划、建设、养护、维修和路政管理。
地域和事项 · 「本条例适用于本市行政区域内城市道路的规划、建设、养护、维修和路政管理。」
-/
def domain_228b198d9dc6_3 : Domain := ⟨"上海市", "", "城市道路的规划、建设、养护、维修和路政管理", false⟩
def check_228b198d9dc6_3 := route domain_228b198d9dc6_3
theorem rule_228b198d9dc6_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_228b198d9dc6_3 p c fact other = .included ↔ territory domain_228b198d9dc6_3 p c ∧
    fact domain_228b198d9dc6_3.subject = .yes ∧ (domain_228b198d9dc6_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_228b198d9dc6_3 p c fact other
example : check_228b198d9dc6_3 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_228b198d9dc6_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_228b198d9dc6_3 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
原文
第二条　本市行政区域内的外商投资及其促进、保护、管理、服务等工作，适用本条例。
地域和事项 · 「本市行政区域内的外商投资及其促进、保护、管理、服务等工作，适用本条例。」
-/
def domain_c9d2e14e3855_2 : Domain := ⟨"上海市", "", "的外商投资及其促进、保护、管理、服务等工作", false⟩
def check_c9d2e14e3855_2 := route domain_c9d2e14e3855_2
theorem rule_c9d2e14e3855_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c9d2e14e3855_2 p c fact other = .included ↔ territory domain_c9d2e14e3855_2 p c ∧
    fact domain_c9d2e14e3855_2.subject = .yes ∧ (domain_c9d2e14e3855_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c9d2e14e3855_2 p c fact other
example : check_c9d2e14e3855_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_c9d2e14e3855_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c9d2e14e3855_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文
第二十二条　乡、镇或者工业园区有下列情形之一的，生态环境部门可以暂停审批该区域内产生大气污染物的建设项目的环境影响评价文件：
（一）大气污染物排放量超过总量控制指标的；
（二）未按时完成淘汰高污染行业、工艺和设备任务的；
（三）未按时完成大气污染治理任务的；
（四）配套的环境基础设施不完备的；
（五）市人民政府规定的其他情形。
企业集团有前款第一项、第二项、第三项情形之一的，生态环境部门可以暂停审批该企业集团产生大气污染物的建设项目的环境影响评价文件。
列举情形之一 · 「乡、镇或者工业园区有下列情形之一的，生态环境部门可以暂停审批该区域内产生大气污染物的建设项目的环境影响评价文件：」
-/
def check_8cf39f0bccc5_22 := review .alternative 5
theorem rule_8cf39f0bccc5_22 (xs : List Item) :
    check_8cf39f0bccc5_22 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_8cf39f0bccc5_22 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_8cf39f0bccc5_22 (List.replicate 5 .no) = .clear := by decide
example : check_8cf39f0bccc5_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_8cf39f0bccc5_22 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文
第三十三条　单位有下列情形之一的，应当按照生态环境部门的要求，通过新闻媒体定期公布排放大气污染物的名称、排放方式、排放总量、排放浓度、超标排放情况，以及防治污染设施的建设和运行情况等单位环境信息：
（一）列入大气污染物排放重点排污单位名录的；
（二）重点大气污染物排放量超过总量控制指标的；
（三）大气污染物超标排放的；
（四）国家和本市规定的其他情形。
生态环境部门应当依法公布重点排污单位名录及相关监督监测信息。
列举情形之一 · 「单位有下列情形之一的，应当按照生态环境部门的要求，通过新闻媒体定期公布排放大气污染物的名称、排放方式、排放总量、排放浓度、超标排放情况，以及防治污染设施的建设和运行情况等单位环境信息：」
-/
def check_8cf39f0bccc5_33 := review .alternative 4
theorem rule_8cf39f0bccc5_33 (xs : List Item) :
    check_8cf39f0bccc5_33 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_8cf39f0bccc5_33 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_8cf39f0bccc5_33 (List.replicate 4 .no) = .clear := by decide
example : check_8cf39f0bccc5_33 (List.replicate 4 .unknown) = .pending := by decide
example : check_8cf39f0bccc5_33 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文
第六条　市、区人民政府成立妇女儿童工作委员会，下设办事机构，配备专职工作人员，保障工作经费。
市、区妇女儿童工作委员会组织本条例的实施，履行下列职责：
（一）组织宣传男女平等基本国策以及保障妇女权益的法律、法规、规章和其他规范性文件，检查、督促有关法律、法规、规章和其他规范性文件的贯彻实施；
（二）协调、推动妇女权益保障工作的重大事项，参与涉及妇女权益重大问题的地方性法规、政府规章和其他规范性文件的制定或者修改；
（三）协调、指导有关部门做好妇女权益保障工作；
（四）督促有关部门依法查处侵害妇女权益的行为；
（五）其他应当由妇女儿童工作委员会履行的职责。
乡镇人民政府、街道办事处按照规定落实本辖区内的妇女权益保障工作。
分项义务 · 「市、区妇女儿童工作委员会组织本条例的实施，履行下列职责：」
-/
def check_60170d42a2fb_6 := review .obligation 5
theorem rule_60170d42a2fb_6 (xs : List Item) :
    check_60170d42a2fb_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_60170d42a2fb_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_60170d42a2fb_6 (List.replicate 5 .yes) = .clear := by decide
example : check_60170d42a2fb_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_60170d42a2fb_6 (List.replicate 4 .no) = .wrongCount := by decide

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文
第二十一条　妇女的生命权、身体权、健康权不受侵犯。禁止下列行为：
（一）进行非医学需要的胎儿性别鉴定和选择性别的人工终止妊娠；
（二）虐待、遗弃、残害、买卖妇女；
（三）其他侵害女性生命健康权益的行为。
分项禁止 · 「禁止下列行为：」
-/
def check_60170d42a2fb_21 := review .prohibition 3
theorem rule_60170d42a2fb_21 (xs : List Item) :
    check_60170d42a2fb_21 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_60170d42a2fb_21 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_60170d42a2fb_21 (List.replicate 3 .no) = .clear := by decide
example : check_60170d42a2fb_21 (List.replicate 3 .unknown) = .pending := by decide
example : check_60170d42a2fb_21 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文
第二十二条　妇女的人身自由不受侵犯。禁止下列行为：
（一）非法拘禁或者以其他非法手段剥夺、限制妇女的人身自由；
（二）非法搜查妇女的身体；
（三）拐卖、绑架妇女，收买被拐卖、绑架的妇女，阻碍解救被拐卖、绑架的妇女；
（四）其他侵犯妇女人身自由的行为。
分项禁止 · 「禁止下列行为：」
-/
def check_60170d42a2fb_22 := review .prohibition 4
theorem rule_60170d42a2fb_22 (xs : List Item) :
    check_60170d42a2fb_22 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_60170d42a2fb_22 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_60170d42a2fb_22 (List.replicate 4 .no) = .clear := by decide
example : check_60170d42a2fb_22 (List.replicate 4 .unknown) = .pending := by decide
example : check_60170d42a2fb_22 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文
第二十四条　妇女的人格尊严不受侵犯。禁止下列行为：
（一）通过广播、电视、报刊、网络等传播贬低损害妇女人格尊严的内容；
（二）在广告、招贴宣传以及商业经营活动中贬低损害妇女人格尊严；
（三）以刺探、侵扰、泄露、公开等方式侵害妇女的隐私权；
（四）侮辱、诽谤、性骚扰妇女；
（五）其他侵犯妇女人格尊严的行为。
妇女的姓名权、肖像权、名誉权、荣誉权、隐私权和个人信息等人格权益受法律保护。媒体报道涉及妇女事件应当客观、适度，不得侵害妇女的人格权益。
分项禁止 · 「禁止下列行为：」
-/
def check_60170d42a2fb_24 := review .prohibition 5
theorem rule_60170d42a2fb_24 (xs : List Item) :
    check_60170d42a2fb_24 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_60170d42a2fb_24 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_60170d42a2fb_24 (List.replicate 5 .no) = .clear := by decide
example : check_60170d42a2fb_24 (List.replicate 5 .unknown) = .pending := by decide
example : check_60170d42a2fb_24 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文
第四十六条　生产经营单位有下列情形之一的，可能对安全生产造成影响的，应当组织专业技术人员或者委托具有相应资质的安全生产中介服务机构进行安全评估，形成评估报告，针对安全风险隐患制定应急预案，采取防范措施，并依法办理许可、备案手续：
（一）使用新工艺、新技术、新材料、新设备的；
（二）改变工艺、配方或者调整生产规划布局的；
（三）开展大型检修、维修作业的；
（四）开展老旧建筑、设施改造的；
（五）开展具有较大风险的危险化学品相关研发试验的。
列举情形之一 · 「生产经营单位有下列情形之一的，可能对安全生产造成影响的，应当组织专业技术人员或者委托具有相应资质的安全生产中介服务机构进行安全评估，形成评估报告，针对安全风险隐患制定应急预案，采取防范措施，并依法办理许可、备案手续：」
-/
def check_52431c4bad2c_46 := review .alternative 5
theorem rule_52431c4bad2c_46 (xs : List Item) :
    check_52431c4bad2c_46 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_52431c4bad2c_46 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_52431c4bad2c_46 (List.replicate 5 .no) = .clear := by decide
example : check_52431c4bad2c_46 (List.replicate 5 .unknown) = .pending := by decide
example : check_52431c4bad2c_46 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文
第五十八条　生产经营活动中，从业人员应当履行下列义务：
（一）严格落实岗位安全责任，遵守本单位的安全生产规章制度和操作规程；
（二）正确使用劳动防护用品；
（三）接受安全生产教育和培训；
（四）及时报告事故隐患和不安全因素；
（五）法律、法规规定的其他义务。
分项义务 · 「生产经营活动中，从业人员应当履行下列义务：」
-/
def check_52431c4bad2c_58 := review .obligation 5
theorem rule_52431c4bad2c_58 (xs : List Item) :
    check_52431c4bad2c_58 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_52431c4bad2c_58 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_52431c4bad2c_58 (List.replicate 5 .yes) = .clear := by decide
example : check_52431c4bad2c_58 (List.replicate 5 .unknown) = .pending := by decide
example : check_52431c4bad2c_58 (List.replicate 4 .no) = .wrongCount := by decide

/- 《上海市安置帮教工作规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7866b5111666
原文
第二条　本市行政区域内，对刑满释放、解除社区矫正人员（以下简称刑释解矫人员）的扶助、教育、服务等安置帮教活动，适用本规定。
地域和事项 · 「本市行政区域内，对刑满释放、解除社区矫正人员（以下简称刑释解矫人员）的扶助、教育、服务等安置帮教活动，适用本规定。」
-/
def domain_892a2dba3afb_2 : Domain := ⟨"上海市", "", "，对刑满释放、解除社区矫正人员（以下简称刑释解矫人员）的扶助、教育、服务等安置帮教活动", false⟩
def check_892a2dba3afb_2 := route domain_892a2dba3afb_2
theorem rule_892a2dba3afb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_892a2dba3afb_2 p c fact other = .included ↔ territory domain_892a2dba3afb_2 p c ∧
    fact domain_892a2dba3afb_2.subject = .yes ∧ (domain_892a2dba3afb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_892a2dba3afb_2 p c fact other
example : check_892a2dba3afb_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_892a2dba3afb_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_892a2dba3afb_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
