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

/- 《甘肃省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a289579a0951
原文
第二条　本省行政区域内的中医药医疗、预防、保健、产业、教育、科研、文化传播、对外交流与合作以及相关监督管理活动，适用本条例。
本条例所称中医药，是包括汉族和少数民族医药在内的各民族医药的统称，是反映中华民族对生命、健康和疾病的认识，具有悠久历史传统和独特理论及技术方法的医药学体系。
地域和事项 · 「本省行政区域内的中医药医疗、预防、保健、产业、教育、科研、文化传播、对外交流与合作以及相关监督管理活动，适用本条例。」
-/
def domain_67c369af68a3_2 : Domain := ⟨"甘肃省", "", "的中医药医疗、预防、保健、产业、教育、科研、文化传播、对外交流与合作以及相关监督管理活动", false⟩
def check_67c369af68a3_2 := route domain_67c369af68a3_2
theorem rule_67c369af68a3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_67c369af68a3_2 p c fact other = .included ↔ territory domain_67c369af68a3_2 p c ∧
    fact domain_67c369af68a3_2.subject = .yes ∧ (domain_67c369af68a3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_67c369af68a3_2 p c fact other
example : check_67c369af68a3_2 "甘肃省" "" (fun _ => .yes) .no = .included := by decide
example : check_67c369af68a3_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_67c369af68a3_2 "甘肃省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《甘肃省中小学校安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177051466330610
原文
第十二条　县级以上人民政府学校主管部门在校园安全管理工作中，应当履行下列职责：
（一）建立健全学校安全管理、安全教育和安全事故预防处理机制；
（二）对学校安全工作进行检查，督促学校消除安全隐患；
（三）指导学校建立健全安全管理制度，制定安全应急预案，开展安全教育和应急演练；
（四）组织学校负责人以及安全保卫等相关人员开展安全培训；
（五）加强对学校教职工法治教育、师德师风教育和工作纪律教育的督促检查；
（六）指导学校定期开展房屋、设施设备安全检查鉴定，及时督促整改安全隐患；
（七）履行校车安全管理的相关职责；
（八）协调其他相关部门共同做好学校安全管理工作，协助当地人民政府和有关部门对学校安全事故进行救援和调查处理；
（九）法律、行政法规规定的其他学校安全工作。
分项义务 · 「县级以上人民政府学校主管部门在校园安全管理工作中，应当履行下列职责：」
-/
def check_a5c6ea98f137_12 := review .obligation 9
theorem rule_a5c6ea98f137_12 (xs : List Item) :
    check_a5c6ea98f137_12 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_a5c6ea98f137_12 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_a5c6ea98f137_12 (List.replicate 9 .yes) = .clear := by decide
example : check_a5c6ea98f137_12 (List.replicate 9 .unknown) = .pending := by decide
example : check_a5c6ea98f137_12 (List.replicate 8 .no) = .wrongCount := by decide

/- 《甘肃省中小学校安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177051466330610
原文
第四十七条　在学校安全事故调查处理过程中，学生、学生监护人以及其他有关人员不得有下列行为：
（一）殴打他人、故意伤害他人或者故意损毁公私财物；
（二）侵占、毁损学校房屋、设施设备；
（三）在校园内或者学校周边安全区域内设置障碍、贴报喷字、拉挂横幅、燃放鞭炮、播放哀乐、摆放花圈、泼洒污物、断水断电、堵塞大门、围堵办公场所和道路；
（四）在学校等公共场所停放尸体；
（五）以不准离开工作场所等方式非法限制学校教职工、学生人身自由；
（六）跟踪、纠缠学校相关负责人，侮辱、恐吓教职工、学生；
（七）携带易燃易爆危险物品和管制器具进入学校；
（八）在互联网上编造、故意传播虚假信息；
（九）其他扰乱学校安全事故调查处理的行为。
有前款行为或者有其他侵犯师生合法权益的，学校应当立即向所在地公安机关报案，公安机关依法进行处置。
分项禁止 · 「在学校安全事故调查处理过程中，学生、学生监护人以及其他有关人员不得有下列行为：」
-/
def check_a5c6ea98f137_47 := review .prohibition 9
theorem rule_a5c6ea98f137_47 (xs : List Item) :
    check_a5c6ea98f137_47 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_a5c6ea98f137_47 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_a5c6ea98f137_47 (List.replicate 9 .no) = .clear := by decide
example : check_a5c6ea98f137_47 (List.replicate 9 .unknown) = .pending := by decide
example : check_a5c6ea98f137_47 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文
第四十条　在乡镇人民代表大会闭会期间，主席团履行下列职责：
（一）宣传贯彻宪法、法律、法规，上级人民代表大会及其常务委员会和本级人民代表大会的决议、决定；
（二）每年选择若干关系本乡镇群众切身利益和社会普遍关注的问题，有计划地安排代表听取和讨论乡镇人民政府的专项工作报告，对法律、法规实施情况进行检查，开展视察、调研等活动，听取和反映代表、群众对本级人民政府工作的建议、批评和意见；
（三）听取乡镇人民政府关于本行政区域内预算执行过程中需作部分调整的情况报告，讨论决定是否提请乡镇人民代表大会审查和批准；
（四）按照就地就近原则，定期组织和协助本行政区域内的代表，依托代表之家、代表联络站、基层立法联系点等平台开展联系人民群众的活动，听取和反映人民群众的意见和要求；
（五）加强对乡镇人民代表大会代表的培训；
（六）向有关机关、组织交办代表提出的建议、批评和意见，加强对代表建议、批评和意见的督促办理；
（七）通过多种方式宣传代表依法履职、发挥作用的典型事迹；
（八）记录代表履职情况，定期组织乡镇人民代表大会代表以多种方式向原选区选民报告履职情况，并公示代表基本信息和履职信息；
（九）根据县级人民代表大会常务委员会的安排或者本级人民代表大会需要，组织原选区依法补选、罢免县级或者本级人民代表大会代表；
（十）对乡镇人民政府报送的规范性文件进行备案审查，并定期向本级人民代表大会报告备案审查工作情况；
（十一）将本级人民代表大会制定的具有规范性文件性质的决议、决定，报所在行政区域的县级人民代表大会常务委员会备案审查；
（十二）其他事项。
分项义务 · 「在乡镇人民代表大会闭会期间，主席团履行下列职责：」
-/
def check_1c91a4cc3275_40 := review .obligation 12
theorem rule_1c91a4cc3275_40 (xs : List Item) :
    check_1c91a4cc3275_40 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_1c91a4cc3275_40 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_1c91a4cc3275_40 (List.replicate 12 .yes) = .clear := by decide
example : check_1c91a4cc3275_40 (List.replicate 12 .unknown) = .pending := by decide
example : check_1c91a4cc3275_40 (List.replicate 11 .no) = .wrongCount := by decide

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文
第四十三条　乡镇人民代表大会主席在本级人民代表大会闭会期间负责处理主席团的日常工作，履行下列职责：
（一）根据主席团的安排，制定并组织实施乡镇人民代表大会主席团年度工作计划；
（二）召集并主持主席团会议，组织实施本级人民代表大会和主席团决定的事项；
（三）联系本级人民代表大会代表和在本行政区域内的上级人大代表，为代表依法履职提供必要条件和服务；
（四）根据主席团的安排，做好本级人民代表大会代表参加视察、调研、执法检查、工作评议、代表小组、代表之家、代表联络站、向选民述职等闭会期间代表履职活动的具体组织服务工作；
（五）听取和反映代表和人民群众的意见、建议，受理来信来访；
（六）组织代表学习培训，组织、指导、协助代表小组开展活动；
（七）负责代表之家、代表联络站的建设、管理和运行；
（八）协助县级人民代表大会常务委员会做好该级人民代表大会代表向原选区选民报告履职情况的具体工作；
（九）办理上级人民代表大会常务委员会和本级人民代表大会及其主席团交办的其他事项。
分项义务 · 「乡镇人民代表大会主席在本级人民代表大会闭会期间负责处理主席团的日常工作，履行下列职责：」
-/
def check_1c91a4cc3275_43 := review .obligation 9
theorem rule_1c91a4cc3275_43 (xs : List Item) :
    check_1c91a4cc3275_43 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_1c91a4cc3275_43 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_1c91a4cc3275_43 (List.replicate 9 .yes) = .clear := by decide
example : check_1c91a4cc3275_43 (List.replicate 9 .unknown) = .pending := by decide
example : check_1c91a4cc3275_43 (List.replicate 8 .no) = .wrongCount := by decide

/- 《甘肃省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917cd28519739a
原文
第五条　省人民政府交通运输主管部门负责全省交通运输综合行政执法工作的统筹协调和监督指导，其所属的综合行政执法机构依法履行下列职责：
（一）指导、协调和监督全省交通运输综合行政执法具体工作；
（二）负责交通运输领域重大案件查处；
（三）负责跨区域执法的组织协调；
（四）负责全省高速公路交通运输综合行政执法工作；
（五）法律法规规定的其他执法职责。
分项义务 · 「省人民政府交通运输主管部门负责全省交通运输综合行政执法工作的统筹协调和监督指导，其所属的综合行政执法机构依法履行下列职责：」
-/
def check_62c94517d1d2_5 := review .obligation 5
theorem rule_62c94517d1d2_5 (xs : List Item) :
    check_62c94517d1d2_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_62c94517d1d2_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_62c94517d1d2_5 (List.replicate 5 .yes) = .clear := by decide
example : check_62c94517d1d2_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_62c94517d1d2_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《甘肃省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917cd28519739a
原文
第六条　市（州）人民政府交通运输主管部门负责本行政区域内交通运输综合行政执法工作的监督指导和组织协调，其所属的综合行政执法机构依法履行下列职责：
（一）指导、协调和监督县（市、区）交通运输综合行政执法具体工作；
（二）负责未设置交通运输综合行政执法机构的市辖区、州辖市交通运输综合行政执法工作；
（三）负责查处本行政区域内重大交通运输违法案件；
（四）法律法规规定的其他执法职责。
实行交通运输主管部门和交通运输综合行政执法机构合一的县（市、区），其交通运输综合行政执法机构承担县级交通运输综合行政执法职责。
分项义务 · 「市（州）人民政府交通运输主管部门负责本行政区域内交通运输综合行政执法工作的监督指导和组织协调，其所属的综合行政执法机构依法履行下列职责：」
-/
def check_62c94517d1d2_6 := review .obligation 4
theorem rule_62c94517d1d2_6 (xs : List Item) :
    check_62c94517d1d2_6 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_62c94517d1d2_6 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_62c94517d1d2_6 (List.replicate 4 .yes) = .clear := by decide
example : check_62c94517d1d2_6 (List.replicate 4 .unknown) = .pending := by decide
example : check_62c94517d1d2_6 (List.replicate 3 .no) = .wrongCount := by decide

/- 《甘肃省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bed0d363e6c
原文
第十一条　生产者应当遵守下列规定：
（一）不得生产国家明令淘汰的产品；
（二）不得伪造产地，不得伪造或者冒用他人的厂名、厂址；
（三）不得伪造或者冒用认证标志等质量标志；
（四）生产产品，不得掺杂、掺假，不得以假充真、以次充好，不得以不合格产品冒充合格产品。
分项义务 · 「生产者应当遵守下列规定：」
-/
def check_23e5babcda3f_11 := review .obligation 4
theorem rule_23e5babcda3f_11 (xs : List Item) :
    check_23e5babcda3f_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_23e5babcda3f_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_23e5babcda3f_11 (List.replicate 4 .yes) = .clear := by decide
example : check_23e5babcda3f_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_23e5babcda3f_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《甘肃省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bed0d363e6c
原文
第十二条　销售者应当遵守下列规定：
（一）不得销售国家明令淘汰并停止销售的产品和失效、变质的产品；
（二）不得伪造产地，不得伪造或者冒用他人的厂名、厂址；
（三）不得伪造或者冒用认证标志等质量标志；
（四）销售产品，不得掺杂、掺假，不得以假充真、以次充好，不得以不合格产品冒充合格产品。
分项义务 · 「销售者应当遵守下列规定：」
-/
def check_23e5babcda3f_12 := review .obligation 4
theorem rule_23e5babcda3f_12 (xs : List Item) :
    check_23e5babcda3f_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_23e5babcda3f_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_23e5babcda3f_12 (List.replicate 4 .yes) = .clear := by decide
example : check_23e5babcda3f_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_23e5babcda3f_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《甘肃省会计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184645f83cd5b14
原文
第七条　县级以上人民政府财政部门在会计管理工作中依法履行下列职责：
（一）组织实施法律、行政法规和国家统一的会计制度；
（二）组织会计专业技术资格考试及评审工作；
（三）指导和监督注册会计师和会计师事务所业务；
（四）组织会计人员的继续教育和培训工作；
（五）审查批准除会计师事务所以外从事会计代理记账业务的中介机构，对其实行监督管理；
（六）对单位会计工作进行业务指导和监督；
（七）组织实施会计信息化工作，指导推进单位内部控制和管理会计工作；
（八）依法查处违反会计法律法规的行为；
（九）法律法规规定的其他职责。
分项义务 · 「县级以上人民政府财政部门在会计管理工作中依法履行下列职责：」
-/
def check_e3ba323f7c05_7 := review .obligation 9
theorem rule_e3ba323f7c05_7 (xs : List Item) :
    check_e3ba323f7c05_7 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_e3ba323f7c05_7 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_e3ba323f7c05_7 (List.replicate 9 .yes) = .clear := by decide
example : check_e3ba323f7c05_7 (List.replicate 9 .unknown) = .pending := by decide
example : check_e3ba323f7c05_7 (List.replicate 8 .no) = .wrongCount := by decide

/- 《甘肃省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca0117af65f0e
原文
第六条　县级以上人民政府体育行政部门主管本行政区域内的全民健身工作，履行下列职责：
（一）宣传、贯彻与全民健身工作有关的法律、法规；
（二）组织实施全民健身计划，推行国家体育锻炼标准；
（三）组织、指导全民健身活动的开展，普及推广科学的全民健身方法；
（四）指导、监督全民健身场地设施的建设和管理；
（五）管理、培训、考核、评定社会体育指导员；
（六）做好公民体质监测，定期公布公民体质状况；
（七）法律、法规规定的其他职责。
县级以上人民政府其他有关部门按照各自职责，做好相关的全民健身工作。
分项义务 · 「县级以上人民政府体育行政部门主管本行政区域内的全民健身工作，履行下列职责：」
-/
def check_646e60b1800d_6 := review .obligation 7
theorem rule_646e60b1800d_6 (xs : List Item) :
    check_646e60b1800d_6 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_646e60b1800d_6 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_646e60b1800d_6 (List.replicate 7 .yes) = .clear := by decide
example : check_646e60b1800d_6 (List.replicate 7 .unknown) = .pending := by decide
example : check_646e60b1800d_6 (List.replicate 6 .no) = .wrongCount := by decide

/- 《甘肃省公众参与制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184646c52455b71
原文
第三条　本省行政区域内地方性法规制定机关、起草单位开展立法活动，以及公众参与地方性法规制定活动，适用本办法。
地域和事项 · 「本省行政区域内地方性法规制定机关、起草单位开展立法活动，以及公众参与地方性法规制定活动，适用本办法。」
-/
def domain_cd1a8c50214a_3 : Domain := ⟨"甘肃省", "", "地方性法规制定机关、起草单位开展立法活动，以及公众参与地方性法规制定活动", false⟩
def check_cd1a8c50214a_3 := route domain_cd1a8c50214a_3
theorem rule_cd1a8c50214a_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cd1a8c50214a_3 p c fact other = .included ↔ territory domain_cd1a8c50214a_3 p c ∧
    fact domain_cd1a8c50214a_3.subject = .yes ∧ (domain_cd1a8c50214a_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_cd1a8c50214a_3 p c fact other
example : check_cd1a8c50214a_3 "甘肃省" "" (fun _ => .yes) .no = .included := by decide
example : check_cd1a8c50214a_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cd1a8c50214a_3 "甘肃省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《甘肃省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd976d83c2c
原文
第三十九条　读者在公共图书馆内应当履行下列义务：
（一）遵守公共图书馆的规章制度，自觉维护公共秩序；
（二）爱护公共图书馆的文献信息、设施设备，合法利用文献信息；
（三）妥善保管并按时归还所借阅文献信息。
分项义务 · 「读者在公共图书馆内应当履行下列义务：」
-/
def check_096982c4a34c_39 := review .obligation 3
theorem rule_096982c4a34c_39 (xs : List Item) :
    check_096982c4a34c_39 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_096982c4a34c_39 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_096982c4a34c_39 (List.replicate 3 .yes) = .clear := by decide
example : check_096982c4a34c_39 (List.replicate 3 .unknown) = .pending := by decide
example : check_096982c4a34c_39 (List.replicate 2 .no) = .wrongCount := by decide

/- 《甘肃省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017acbda65042070
原文
第二条　本省行政区域内公安机关警务辅助人员的招聘、使用、保障和监督管理，适用本条例。
本条例所称公安机关警务辅助人员，是指根据社会治安形势发展和公安工作实际需要，为公安机关日常运转和警务活动提供辅助支持的非人民警察身份人员。
警务辅助人员根据岗位职责分为文职警务辅助人员和勤务警务辅助人员。
地域和事项 · 「本省行政区域内公安机关警务辅助人员的招聘、使用、保障和监督管理，适用本条例。」
-/
def domain_0038ef84349d_2 : Domain := ⟨"甘肃省", "", "公安机关警务辅助人员的招聘、使用、保障和监督管理", false⟩
def check_0038ef84349d_2 := route domain_0038ef84349d_2
theorem rule_0038ef84349d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0038ef84349d_2 p c fact other = .included ↔ territory domain_0038ef84349d_2 p c ∧
    fact domain_0038ef84349d_2.subject = .yes ∧ (domain_0038ef84349d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0038ef84349d_2 p c fact other
example : check_0038ef84349d_2 "甘肃省" "" (fun _ => .yes) .no = .included := by decide
example : check_0038ef84349d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0038ef84349d_2 "甘肃省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《甘肃省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017acbda65042070
原文
第二十条　警务辅助人员应当履行下列义务：
（一）忠于宪法，遵守法律、法规；
（二）服从公安机关管理，遵守纪律规定；
（三）忠于职守，勤勉尽责，文明履职；
（四）保守国家秘密和工作秘密；
（五）法律法规和国家有关规定所规定的其他义务。
分项义务 · 「警务辅助人员应当履行下列义务：」
-/
def check_0038ef84349d_20 := review .obligation 5
theorem rule_0038ef84349d_20 (xs : List Item) :
    check_0038ef84349d_20 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_0038ef84349d_20 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_0038ef84349d_20 (List.replicate 5 .yes) = .clear := by decide
example : check_0038ef84349d_20 (List.replicate 5 .unknown) = .pending := by decide
example : check_0038ef84349d_20 (List.replicate 4 .no) = .wrongCount := by decide

/- 《甘肃省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f205e06a0e2e
原文
第二条　本条例适用于本省行政区域内的养老服务及其监督管理工作。
本条例所称养老服务，是指在家庭成员承担赡养、扶养义务的基础上，由政府和社会为老年人提供的生活照料、家政服务、医疗保健、康复护理、精神慰藉、文体娱乐、紧急救援、临终关怀等服务。
地域和事项 · 「本条例适用于本省行政区域内的养老服务及其监督管理工作。」
-/
def domain_cc23b9ca1c1b_2 : Domain := ⟨"甘肃省", "", "的养老服务及其监督管理工作", false⟩
def check_cc23b9ca1c1b_2 := route domain_cc23b9ca1c1b_2
theorem rule_cc23b9ca1c1b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cc23b9ca1c1b_2 p c fact other = .included ↔ territory domain_cc23b9ca1c1b_2 p c ∧
    fact domain_cc23b9ca1c1b_2.subject = .yes ∧ (domain_cc23b9ca1c1b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cc23b9ca1c1b_2 p c fact other
example : check_cc23b9ca1c1b_2 "甘肃省" "" (fun _ => .yes) .no = .included := by decide
example : check_cc23b9ca1c1b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cc23b9ca1c1b_2 "甘肃省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《甘肃省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184643b963c13dc
原文
第二条　本省行政区域内从事农业机械生产、销售、维修、使用及其监督管理等活动，适用本条例。
本条例所称农业机械，是指用于农业生产及其产品初加工等相关农事活动的机械、设备。
法律、行政法规对农业机械管理已有规定的，依照其规定执行。
地域和事项 · 「本省行政区域内从事农业机械生产、销售、维修、使用及其监督管理等活动，适用本条例。」
-/
def domain_34baffc9cf3a_2 : Domain := ⟨"甘肃省", "", "从事农业机械生产、销售、维修、使用及其监督管理等活动", false⟩
def check_34baffc9cf3a_2 := route domain_34baffc9cf3a_2
theorem rule_34baffc9cf3a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_34baffc9cf3a_2 p c fact other = .included ↔ territory domain_34baffc9cf3a_2 p c ∧
    fact domain_34baffc9cf3a_2.subject = .yes ∧ (domain_34baffc9cf3a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_34baffc9cf3a_2 p c fact other
example : check_34baffc9cf3a_2 "甘肃省" "" (fun _ => .yes) .no = .included := by decide
example : check_34baffc9cf3a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_34baffc9cf3a_2 "甘肃省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《甘肃省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a520257d103d7
原文
第二十九条　包装农产品应当符合下列规定：
（一）使用的包装材料和保鲜剂、防腐剂、添加剂等符合国家强制性技术规范；
（二）包装场所卫生条件、用具、用水等符合要求，有必要的冷藏设施、消毒设备；
（三）包装人员身体状况应当符合相关卫生健康要求。
分项义务 · 「包装农产品应当符合下列规定：」
-/
def check_f553e5b81196_29 := review .obligation 3
theorem rule_f553e5b81196_29 (xs : List Item) :
    check_f553e5b81196_29 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_f553e5b81196_29 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_f553e5b81196_29 (List.replicate 3 .yes) = .clear := by decide
example : check_f553e5b81196_29 (List.replicate 3 .unknown) = .pending := by decide
example : check_f553e5b81196_29 (List.replicate 2 .no) = .wrongCount := by decide

/- 《甘肃省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a520257d103d7
原文
第三十四条　农产品批发市场、农贸市场、定点屠宰场、商场(超市)、专卖店、配送中心、仓储企业等单位在农产品经营活动中应当履行下列责任：
(一)建立农产品质量安全责任制度和经营档案，配备专兼职质量安全管理人员；
(二)对运输和储存需冷藏保鲜的农产品配有相应的冷藏设施；
(三)对场地及使用器械定期消毒，保证经营场所清洁卫生；
(四)查验农产品检验、检疫合格证明及其他合格证明；
(五)与经营者签订农产品质量安全协议，明确质量安全责任；
(六)发现经营质量不安全的农产品，应当停止销售，并向当地农业农村、市场监督管理部门报告。
分项义务 · 「农产品批发市场、农贸市场、定点屠宰场、商场(超市)、专卖店、配送中心、仓储企业等单位在农产品经营活动中应当履行下列责任：」
-/
def check_f553e5b81196_34 := review .obligation 6
theorem rule_f553e5b81196_34 (xs : List Item) :
    check_f553e5b81196_34 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f553e5b81196_34 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f553e5b81196_34 (List.replicate 6 .yes) = .clear := by decide
example : check_f553e5b81196_34 (List.replicate 6 .unknown) = .pending := by decide
example : check_f553e5b81196_34 (List.replicate 5 .no) = .wrongCount := by decide

/- 《甘肃省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca0155bf32ed9
原文
第二条　本省行政区域内从事农作物品种选育、种子生产经营和管理等活动，适用本条例。
本条例所称农作物种子，是指农作物的种植材料或者繁殖材料，包括籽粒、果实、根、茎、苗、芽、叶、花等。
法律、行政法规对从事农作物品种选育、种子生产经营和管理等活动已有规定的，依照其规定执行。
地域和事项 · 「本省行政区域内从事农作物品种选育、种子生产经营和管理等活动，适用本条例。」
-/
def domain_3f8c023d0159_2 : Domain := ⟨"甘肃省", "", "从事农作物品种选育、种子生产经营和管理等活动", false⟩
def check_3f8c023d0159_2 := route domain_3f8c023d0159_2
theorem rule_3f8c023d0159_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3f8c023d0159_2 p c fact other = .included ↔ territory domain_3f8c023d0159_2 p c ∧
    fact domain_3f8c023d0159_2.subject = .yes ∧ (domain_3f8c023d0159_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3f8c023d0159_2 p c fact other
example : check_3f8c023d0159_2 "甘肃省" "" (fun _ => .yes) .no = .included := by decide
example : check_3f8c023d0159_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3f8c023d0159_2 "甘肃省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《甘肃省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fd75a4675
原文
第二条　本省行政区域内开展农村扶贫开发活动，适用本条例。
本条例所称农村扶贫开发，是指国家机关、企业事业单位、社会团体以及其他组织和个人通过政策、资金、项目、技术、信息、人才等支持，增强贫困地区自我发展能力，帮助扶贫对象改善生产生活条件的活动。
地域和事项 · 「本省行政区域内开展农村扶贫开发活动，适用本条例。」
-/
def domain_d2f1038df957_2 : Domain := ⟨"甘肃省", "", "开展农村扶贫开发活动", false⟩
def check_d2f1038df957_2 := route domain_d2f1038df957_2
theorem rule_d2f1038df957_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d2f1038df957_2 p c fact other = .included ↔ territory domain_d2f1038df957_2 p c ∧
    fact domain_d2f1038df957_2.subject = .yes ∧ (domain_d2f1038df957_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d2f1038df957_2 p c fact other
example : check_d2f1038df957_2 "甘肃省" "" (fun _ => .yes) .no = .included := by decide
example : check_d2f1038df957_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d2f1038df957_2 "甘肃省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《甘肃省农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0650014690ad1
原文
第十八条　保洁员负责村庄内收集点的生活垃圾的收集和运输。单位负责其责任区域内的生活垃圾的收集和运输。
收集、运输垃圾应当遵守下列规定：
（一）按时收集，并将其运输到指定的垃圾处理场所或者转运站；
（二）在运输过程中采取必要的防护措施，不得丢弃、遗撒垃圾；
（三）不得混合收运已分类的垃圾。
分项义务 · 「收集、运输垃圾应当遵守下列规定：」
-/
def check_fb350007d8fa_18 := review .obligation 3
theorem rule_fb350007d8fa_18 (xs : List Item) :
    check_fb350007d8fa_18 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_fb350007d8fa_18 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_fb350007d8fa_18 (List.replicate 3 .yes) = .clear := by decide
example : check_fb350007d8fa_18 (List.replicate 3 .unknown) = .pending := by decide
example : check_fb350007d8fa_18 (List.replicate 2 .no) = .wrongCount := by decide

/- 《甘肃省农村能源条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b23d69742b9f
原文
第六条　县级以上人民政府农业农村主管部门负责农村能源开发、利用、节约的监督管理工作。
县级以上人民政府农村能源管理机构在农业农村主管部门指导下开展农村能源开发、利用、节约等具体工作，应当履行下列职责：
（一）宣传和贯彻实施与农村能源有关的法律、法规和政策；
（二）编制农村能源发展规划，报同级人民政府批准后，组织实施；
（三）组织实施农村能源试验、示范和技术改造项目，会同有关部门组织农村能源新技术、新产品的检测及成果鉴定；
（四）负责农村能源资源调查与评价；
（五）负责农村能源技术推广、教育培训、咨询服务、职业技能鉴定以及国内外技术合作与交流；
（六）负责监督农村能源建设项目的实施，指导农村能源社会化服务体系建设；
（七）法律、法规规定的其他职责。
分项义务 · 「县级以上人民政府农村能源管理机构在农业农村主管部门指导下开展农村能源开发、利用、节约等具体工作，应当履行下列职责：」
-/
def check_81a17cc5c82d_6 := review .obligation 7
theorem rule_81a17cc5c82d_6 (xs : List Item) :
    check_81a17cc5c82d_6 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_81a17cc5c82d_6 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_81a17cc5c82d_6 (List.replicate 7 .yes) = .clear := by decide
example : check_81a17cc5c82d_6 (List.replicate 7 .unknown) = .pending := by decide
example : check_81a17cc5c82d_6 (List.replicate 6 .no) = .wrongCount := by decide

/- 《甘肃省农民教育培训条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d408b63c0114
原文
第二十二条　农民教育培训机构应当遵守有关安全生产的法律法规，履行下列职责：
（一）建立健全安全管理责任制度，加强农民受训期间的安全管理；
（二）提供符合安全标准的教育培训场地和生活设施；
（三）制定有关安全管理的规章制度和操作规程，对工作人员进行安全教育；
（四）加强对涉及农药、兽药、农业机械、农机具、设施设备和实验实习仪器等使用操作的监管；
（五）接受有关部门对培训场地、培训设施、实验实习仪器、操作流程等安全性的检查监督。
分项义务 · 「农民教育培训机构应当遵守有关安全生产的法律法规，履行下列职责：」
-/
def check_5eb2087f7e16_22 := review .obligation 5
theorem rule_5eb2087f7e16_22 (xs : List Item) :
    check_5eb2087f7e16_22 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_5eb2087f7e16_22 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_5eb2087f7e16_22 (List.replicate 5 .yes) = .clear := by decide
example : check_5eb2087f7e16_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_5eb2087f7e16_22 (List.replicate 4 .no) = .wrongCount := by decide

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文
第四十一条　动物诊疗机构应当具备下列条件：
（一）有与动物诊疗活动相适应并符合动物防疫条件的场所；
（二）有与动物诊疗活动相适应的执业兽医；
（三）有与动物诊疗活动相适应的兽医器械和设备；
（四）有完善的管理制度。
动物诊疗机构包括动物医院、动物诊所以及其他提供动物诊疗服务的机构。
分项义务 · 「动物诊疗机构应当具备下列条件：」
-/
def check_d2738782f38e_41 := review .obligation 4
theorem rule_d2738782f38e_41 (xs : List Item) :
    check_d2738782f38e_41 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d2738782f38e_41 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d2738782f38e_41 (List.replicate 4 .yes) = .clear := by decide
example : check_d2738782f38e_41 (List.replicate 4 .unknown) = .pending := by decide
example : check_d2738782f38e_41 (List.replicate 3 .no) = .wrongCount := by decide

/- 《甘肃省单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b250c5ee56b2
原文
第二条　本省行政区域内单用途预付消费卡的经营活动及其监督管理，适用本条例。
本条例所称单用途预付消费卡，是指经营者以预收资金方式面向消费者发行的，供消费者按照约定仅在经营者及其合作范围内，兑付商品或者服务的预付凭证，包括以磁条卡、芯片卡、纸券等为载体的实体凭证和以密码、串码、图形、生物特征信息及其他约定信息等为载体的虚拟凭证。
法律、行政法规对单用途预付消费卡经营活动及其监督管理已有规定的，依照其规定执行。
地域和事项 · 「本省行政区域内单用途预付消费卡的经营活动及其监督管理，适用本条例。」
-/
def domain_15dd48d27e6a_2 : Domain := ⟨"甘肃省", "", "单用途预付消费卡的经营活动及其监督管理", false⟩
def check_15dd48d27e6a_2 := route domain_15dd48d27e6a_2
theorem rule_15dd48d27e6a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_15dd48d27e6a_2 p c fact other = .included ↔ territory domain_15dd48d27e6a_2 p c ∧
    fact domain_15dd48d27e6a_2.subject = .yes ∧ (domain_15dd48d27e6a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_15dd48d27e6a_2 p c fact other
example : check_15dd48d27e6a_2 "甘肃省" "" (fun _ => .yes) .no = .included := by decide
example : check_15dd48d27e6a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_15dd48d27e6a_2 "甘肃省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《甘肃省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019058bb63c6406c
原文
第八条　县级以上人民政府负责妇女儿童工作的机构具体承担反家庭暴力的组织、协调、指导、监督工作，履行下列职责：
（一）组织开展反家庭暴力法律法规宣传和实施工作；
（二）推动反家庭暴力多部门合作联动，研究解决反家庭暴力工作中的重大问题；
（三）指导和督促有关部门依法履职，落实反家庭暴力责任；
（四）开展反家庭暴力的其他相关工作。
分项义务 · 「县级以上人民政府负责妇女儿童工作的机构具体承担反家庭暴力的组织、协调、指导、监督工作，履行下列职责：」
-/
def check_861fa29a8974_8 := review .obligation 4
theorem rule_861fa29a8974_8 (xs : List Item) :
    check_861fa29a8974_8 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_861fa29a8974_8 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_861fa29a8974_8 (List.replicate 4 .yes) = .clear := by decide
example : check_861fa29a8974_8 (List.replicate 4 .unknown) = .pending := by decide
example : check_861fa29a8974_8 (List.replicate 3 .no) = .wrongCount := by decide

/- 《甘肃省合同监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ca8b82b0e
原文
第二十九条　工商行政管理部门和其他有关行政主管部门的工作人员在合同监督管理工作中有下列行为之一的，依法给予行政处分：
（一）因工作失误，导致对不符合法律、法规规定的合同或者含有格式条款的合同文本予以备案的；
（二）泄露当事人的商业秘密、技术秘密的；
（三）违法实施行政强制措施、行政处罚的；
（四）未按规定及时将涉嫌刑事犯罪的合同违法案件移送司法机关的；
（五）索取、收受贿赂的；
（六）其他滥用职权、玩忽职守、徇私舞弊的行为。
有上述行为，情节严重，构成犯罪的，依法追究刑事责任。
列举情形之一 · 「工商行政管理部门和其他有关行政主管部门的工作人员在合同监督管理工作中有下列行为之一的，依法给予行政处分：」
-/
def check_997b5354c23e_29 := review .alternative 6
theorem rule_997b5354c23e_29 (xs : List Item) :
    check_997b5354c23e_29 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_997b5354c23e_29 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_997b5354c23e_29 (List.replicate 6 .no) = .clear := by decide
example : check_997b5354c23e_29 (List.replicate 6 .unknown) = .pending := by decide
example : check_997b5354c23e_29 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《甘肃省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9151539c1
原文
第二条　本省行政区域内国家通用语言文字的使用、管理和监督，适用本条例。
地域和事项 · 「本省行政区域内国家通用语言文字的使用、管理和监督，适用本条例。」
-/
def domain_539e7d7ce588_2 : Domain := ⟨"甘肃省", "", "国家通用语言文字的使用、管理和监督", false⟩
def check_539e7d7ce588_2 := route domain_539e7d7ce588_2
theorem rule_539e7d7ce588_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_539e7d7ce588_2 p c fact other = .included ↔ territory domain_539e7d7ce588_2 p c ∧
    fact domain_539e7d7ce588_2.subject = .yes ∧ (domain_539e7d7ce588_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_539e7d7ce588_2 p c fact other
example : check_539e7d7ce588_2 "甘肃省" "" (fun _ => .yes) .no = .included := by decide
example : check_539e7d7ce588_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_539e7d7ce588_2 "甘肃省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文
第三条　省人民代表大会及其常务委员会的立法应当遵循下列原则：
（一）坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，贯彻党的路线方针政策；
（二）坚持以经济建设为中心，坚持改革开放，贯彻新发展理念；
（三）坚持符合宪法的规定、原则和精神，依照法定的权限和程序，从国家整体利益出发，维护社会主义法制的统一、尊严、权威；
（四）坚持以人民为中心的发展思想，坚持和发展全过程人民民主，尊重和保障人权，保障和促进社会公平正义；坚持体现人民意志，发扬社会主义民主，坚持立法公开，保障人民通过多种途径参与立法活动；
（五）坚持倡导和弘扬社会主义核心价值观，铸牢中华民族共同体意识，推动社会主义精神文明建设；
（六）坚持有特色、可操作，适应经济社会发展和全面深化改革的要求，结合本省实际，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任；
（七）坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在本行政区域治理体系和治理能力现代化中的重要作用。
分项义务 · 「省人民代表大会及其常务委员会的立法应当遵循下列原则：」
-/
def check_32091514bb1a_3 := review .obligation 7
theorem rule_32091514bb1a_3 (xs : List Item) :
    check_32091514bb1a_3 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_32091514bb1a_3 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_32091514bb1a_3 (List.replicate 7 .yes) = .clear := by decide
example : check_32091514bb1a_3 (List.replicate 7 .unknown) = .pending := by decide
example : check_32091514bb1a_3 (List.replicate 6 .no) = .wrongCount := by decide

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文
第十八条　地方性法规的立项，应当符合下列要求：
（一）属于地方立法权限范围，拟规定的内容与上位法不抵触；
（二）立法目的明确，拟解决的问题具体，解决对策具有针对性；
（三）具有立法的必要性、紧迫性和可行性；
（四）拟设定的主要制度、措施无法通过其他制度、措施替代，或者以其他制度、措施替代达不到应有效果；
（五）拟设定的主要制度能够有效施行，法规的实施成本能够被社会所承受；
（六）法规案草稿基本成型。
分项义务 · 「地方性法规的立项，应当符合下列要求：」
-/
def check_32091514bb1a_18 := review .obligation 6
theorem rule_32091514bb1a_18 (xs : List Item) :
    check_32091514bb1a_18 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_32091514bb1a_18 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_32091514bb1a_18 (List.replicate 6 .yes) = .clear := by decide
example : check_32091514bb1a_18 (List.replicate 6 .unknown) = .pending := by decide
example : check_32091514bb1a_18 (List.replicate 5 .no) = .wrongCount := by decide

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文
第三十五条　起草的法规草案说明应当包括下列事项：
（一）立法的必要性和可行性；
（二）法规案的起草、论证和征求意见情况；
（三）解决的具体问题和补充细化上位法的内容；
（四）涉及合法性问题的相关意见；
（五）对涉及两个以上部门行政管理权限或者有分歧意见的其他重大问题的协调处理情况；
（六）法规案设定行政许可、行政收费、行政处罚、行政强制以及涉及社会公众切身利益等内容的，应当具体说明依法举行听证会、论证会或者其他公开方式征求意见和意见采纳情况；
（七）应当向省人民代表大会或者常务委员会说明的其他重要问题。
分项义务 · 「起草的法规草案说明应当包括下列事项：」
-/
def check_32091514bb1a_35 := review .obligation 7
theorem rule_32091514bb1a_35 (xs : List Item) :
    check_32091514bb1a_35 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_32091514bb1a_35 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_32091514bb1a_35 (List.replicate 7 .yes) = .clear := by decide
example : check_32091514bb1a_35 (List.replicate 7 .unknown) = .pending := by decide
example : check_32091514bb1a_35 (List.replicate 6 .no) = .wrongCount := by decide

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文
第六十七条　地方性法规有下列情形之一的，应当进行修订：
（一）法规与国家已经颁布的相关法律、行政法规内容不相一致的；
（二）实施性法规所依据的上位法有重要修改或者废止的；
（三）法规所依据的国家政策发生重大调整的；
（四）法规名称需要变更的；
（五）法规重要规范内容发生变化的；
（六）法规的法律责任调整幅度较大的；
（七）需要修改的法规条款数量较多的。
采用修订形式对法规进行修改的，重新规定修订后的施行日期，并将修订后的法规文本重新公布。
列举情形之一 · 「地方性法规有下列情形之一的，应当进行修订：」
-/
def check_32091514bb1a_67 := review .alternative 7
theorem rule_32091514bb1a_67 (xs : List Item) :
    check_32091514bb1a_67 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_32091514bb1a_67 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_32091514bb1a_67 (List.replicate 7 .no) = .clear := by decide
example : check_32091514bb1a_67 (List.replicate 7 .unknown) = .pending := by decide
example : check_32091514bb1a_67 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文
第六十九条　地方性法规有下列情形之一的，由省人民代表大会常务委员会解释：
（一）法规的规定需要进一步明确具体含义的；
（二）法规制定后出现新的情况，需要明确适用依据的。
常务委员会法制工作机构负责拟订法规解释草案，由常务委员会主任会议决定提请常务委员会会议审议。
法规解释草案经常务委员会会议审议，由省人民代表大会法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出法规解释草案表决稿。表决稿通过后，由常务委员会发布公告予以公布。
列举情形之一 · 「地方性法规有下列情形之一的，由省人民代表大会常务委员会解释：」
-/
def check_32091514bb1a_69 := review .alternative 2
theorem rule_32091514bb1a_69 (xs : List Item) :
    check_32091514bb1a_69 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_32091514bb1a_69 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_32091514bb1a_69 (List.replicate 2 .no) = .clear := by decide
example : check_32091514bb1a_69 (List.replicate 2 .unknown) = .pending := by decide
example : check_32091514bb1a_69 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《甘肃省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d5848a0bdd
原文
第十五条　地震安全性评价单位应当遵守下列规定：
（一）按照国家有关技术规范，组织实施地震安全性评价工作，保证工作质量；
（二）地震安全性评价报告采用的资料和有关数据应当真实、准确、全面；
（三）不得擅自公开或者泄露地震安全性评价报告的内容。
分项义务 · 「地震安全性评价单位应当遵守下列规定：」
-/
def check_d934c067feff_15 := review .obligation 3
theorem rule_d934c067feff_15 (xs : List Item) :
    check_d934c067feff_15 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_d934c067feff_15 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_d934c067feff_15 (List.replicate 3 .yes) = .clear := by decide
example : check_d934c067feff_15 (List.replicate 3 .unknown) = .pending := by decide
example : check_d934c067feff_15 (List.replicate 2 .no) = .wrongCount := by decide

/- 《甘肃省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a0e571457f2f
原文
第五条　县级以上人民政府负责妇女儿童工作的机构，负责组织、协调、指导、督促有关部门做好妇女权益的保障工作，并履行下列职责：
（一）组织宣传男女平等基本国策以及保障妇女权益的法律、法规、规章和其他规范性文件，协调推动其贯彻实施；
（二）研究妇女权益保障工作的重大事项，参与涉及妇女权益保障的地方性法规、规章和其他规范性文件的制定或者修改；
（三）督促有关部门依法查处侵害妇女权益的行为；
（四）法律、法规规定的其他职责。
分项义务 · 「县级以上人民政府负责妇女儿童工作的机构，负责组织、协调、指导、督促有关部门做好妇女权益的保障工作，并履行下列职责：」
-/
def check_572ccde5d809_5 := review .obligation 4
theorem rule_572ccde5d809_5 (xs : List Item) :
    check_572ccde5d809_5 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_572ccde5d809_5 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_572ccde5d809_5 (List.replicate 4 .yes) = .clear := by decide
example : check_572ccde5d809_5 (List.replicate 4 .unknown) = .pending := by decide
example : check_572ccde5d809_5 (List.replicate 3 .no) = .wrongCount := by decide

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文
第二十三条　人员密集场所的生产经营单位应当遵守下列规定：
（一）不得改变场所建筑的主体和承重结构，或者擅自拆除、停用安全设施、设备；
（二）在经营场所的安全出口和疏散通道设置明显标志，确保畅通；
（三）按照有关规定在经营场所配备应急广播和指挥系统、应急照明设施、消防器材、备用电源，安装安全监控系统，并确保完好、有效；
（四）制定可靠的安全措施和生产安全事故应急救援预案，配备应急救援人员；
（五）有关负责人能够熟练使用应急广播和指挥系统，掌握应急救援预案的全部内容；
（六）从业人员能够熟练使用消防器材，了解安全出口和疏散通道的位置及本岗位的应急救援职责；
（七）经营场所实际容纳的人员不超过规定的容纳人数；
（八）法律法规规定应当遵守的其他规定。
前款规定的场所设在同一建筑物内的，生产经营单位应当按照国家标准和有关技术标准规范设置安全出口和疏散通道并保持畅通。
分项义务 · 「人员密集场所的生产经营单位应当遵守下列规定：」
-/
def check_2c9bd9d35166_23 := review .obligation 8
theorem rule_2c9bd9d35166_23 (xs : List Item) :
    check_2c9bd9d35166_23 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_2c9bd9d35166_23 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_2c9bd9d35166_23 (List.replicate 8 .yes) = .clear := by decide
example : check_2c9bd9d35166_23 (List.replicate 8 .unknown) = .pending := by decide
example : check_2c9bd9d35166_23 (List.replicate 7 .no) = .wrongCount := by decide

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文
第四十四条　生产经营单位的从业人员，应当履行下列义务：
（一）严格落实岗位安全责任，遵守本单位的安全生产规章制度和操作规程，服从管理；
（二）正确佩戴、使用劳动防护用品；
（三）接受安全生产教育和培训，参加应急演练；
（四）报告事故隐患或者不安全因素；
（五）配合事故调查，如实提供有关情况；
（六）法律法规规定的其他安全生产义务。
分项义务 · 「生产经营单位的从业人员，应当履行下列义务：」
-/
def check_2c9bd9d35166_44 := review .obligation 6
theorem rule_2c9bd9d35166_44 (xs : List Item) :
    check_2c9bd9d35166_44 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_2c9bd9d35166_44 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_2c9bd9d35166_44 (List.replicate 6 .yes) = .clear := by decide
example : check_2c9bd9d35166_44 (List.replicate 6 .unknown) = .pending := by decide
example : check_2c9bd9d35166_44 (List.replicate 5 .no) = .wrongCount := by decide

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文
第六十一条　生产经营单位应当依法建立并完善应急救援制度，履行下列职责：
（一）建立应急救援组织；
（二）配备必要的应急救援设备和器材；
（三）对生产经营活动中容易发生生产安全事故的领域和环节进行监控；
（四）在作业区域设置紧急避险救生设施；
（五）组织开展应急预案培训，使有关人员掌握应急预案内容、熟悉应急职责、应急程序和岗位应急处置方案；
（六）制定本单位的应急预案演练计划，并按照国家规定组织应急预案演练。
分项义务 · 「生产经营单位应当依法建立并完善应急救援制度，履行下列职责：」
-/
def check_2c9bd9d35166_61 := review .obligation 6
theorem rule_2c9bd9d35166_61 (xs : List Item) :
    check_2c9bd9d35166_61 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_2c9bd9d35166_61 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_2c9bd9d35166_61 (List.replicate 6 .yes) = .clear := by decide
example : check_2c9bd9d35166_61 (List.replicate 6 .unknown) = .pending := by decide
example : check_2c9bd9d35166_61 (List.replicate 5 .no) = .wrongCount := by decide

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文
第二十四条　宗教团体、寺观教堂申请开展宗教教育培训，应当提交下列材料：
（一）申请书，内容包括提出申请的宗教团体或者寺观教堂的情况介绍，开展宗教教育培训的传承、历史和宗旨，拟举办宗教教育培训的地点、教育培训计划；
（二）授课人员的简历、学历证书；
（三）教育培训大纲、课程设置情况和所用教材、讲义等；
（四）经费主要来源说明及有关材料；
（五）教育培训场地等基础设施和设备情况说明；
（六）管理组织成员和主要负责人情况，有关规章制度。
分项义务 · 「宗教团体、寺观教堂申请开展宗教教育培训，应当提交下列材料：」
-/
def check_4bc68c1b298e_24 := review .obligation 6
theorem rule_4bc68c1b298e_24 (xs : List Item) :
    check_4bc68c1b298e_24 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_4bc68c1b298e_24 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_4bc68c1b298e_24 (List.replicate 6 .yes) = .clear := by decide
example : check_4bc68c1b298e_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_4bc68c1b298e_24 (List.replicate 5 .no) = .wrongCount := by decide

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文
第四十六条　未取得或者已丧失宗教教职人员资格的人员，不得以宗教教职人员身份从事活动。
有下列情形之一的，应当认定丧失宗教教职人员资格：
（一）违反法律、法规、规章或者国家有关规定，被宗教团体取消宗教教职人员身份的；
（二）违反本宗教的有关规定，被宗教团体解除宗教教职人员身份的；
（三）自动放弃宗教教职人员身份的；
（四）宗教教职人员证书超过有效期的；
（五）其他原因丧失宗教教职人员身份的。
被认定丧失宗教教职人员身份的，原认定的宗教团体应当到备案部门办理注销备案手续，收回宗教教职人员证书，并以适当方式公告。
列举情形之一 · 「有下列情形之一的，应当认定丧失宗教教职人员资格：」
-/
def check_4bc68c1b298e_46 := review .alternative 5
theorem rule_4bc68c1b298e_46 (xs : List Item) :
    check_4bc68c1b298e_46 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_4bc68c1b298e_46 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_4bc68c1b298e_46 (List.replicate 5 .no) = .clear := by decide
example : check_4bc68c1b298e_46 (List.replicate 5 .unknown) = .pending := by decide
example : check_4bc68c1b298e_46 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文
第七十二条　宗教团体、宗教院校、宗教活动场所申请接受境外组织和个人捐赠，应当提交下列材料：
（一）申请书，内容包括捐赠金额、捐赠目的；
（二）捐赠组织或者个人的相关信息材料；
（三）捐赠使用计划。
分项义务 · 「宗教团体、宗教院校、宗教活动场所申请接受境外组织和个人捐赠，应当提交下列材料：」
-/
def check_4bc68c1b298e_72 := review .obligation 3
theorem rule_4bc68c1b298e_72 (xs : List Item) :
    check_4bc68c1b298e_72 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_4bc68c1b298e_72 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_4bc68c1b298e_72 (List.replicate 3 .yes) = .clear := by decide
example : check_4bc68c1b298e_72 (List.replicate 3 .unknown) = .pending := by decide
example : check_4bc68c1b298e_72 (List.replicate 2 .no) = .wrongCount := by decide

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d6b009d72fe
原文
第五条　代表应当履行下列义务：
（一）模范地遵守宪法和法律，保守国家秘密，在自己参加的生产、工作和社会活动中，协助宪法和法律的实施；
（二）按时出席本级人民代表大会会议，认真审议各项议案、报告和其他议题，发表意见，参加选举和表决，遵守会议纪律，做好会议期间的各项工作；
（三）带头宣传贯彻本级人民代表大会会议精神；
（四）积极参加统一组织的视察、专题调研、执法检查等履职活动；
（五）加强履职学习和调查研究，不断提高履职能力；
（六）与原选区选民或者原选举单位和人民群众保持密切联系，听取和反映他们的意见和要求，努力为人民服务；
（七）带头践行社会主义核心价值观，铸牢中华民族共同体意识，自觉遵守社会公德，廉洁自律，公道正派，勤勉尽责；
（八）法律规定的其他义务。
分项义务 · 「代表应当履行下列义务：」
-/
def check_261e897a005c_5 := review .obligation 8
theorem rule_261e897a005c_5 (xs : List Item) :
    check_261e897a005c_5 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_261e897a005c_5 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_261e897a005c_5 (List.replicate 8 .yes) = .clear := by decide
example : check_261e897a005c_5 (List.replicate 8 .unknown) = .pending := by decide
example : check_261e897a005c_5 (List.replicate 7 .no) = .wrongCount := by decide

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文
第九条　选举委员会履行下列职责：
（一）划分选举本级人民代表大会代表的选区，分配各选区应选代表的名额；
（二）进行选民登记，审查选民资格，公布选民名单；受理对于选民名单不同意见的申诉，并作出决定；
（三）确定选举日期；
（四）了解核实并组织介绍代表候选人的情况；根据较多数选民的意见，确定和公布正式代表候选人名单；
（五）主持投票选举；
（六）确定选举结果是否有效，公布当选代表名单；
（七）法律规定的其他职责。
选举委员会应当及时公布选举信息。
分项义务 · 「选举委员会履行下列职责：」
-/
def check_c41837ddbaee_9 := review .obligation 7
theorem rule_c41837ddbaee_9 (xs : List Item) :
    check_c41837ddbaee_9 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_c41837ddbaee_9 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_c41837ddbaee_9 (List.replicate 7 .yes) = .clear := by decide
example : check_c41837ddbaee_9 (List.replicate 7 .unknown) = .pending := by decide
example : check_c41837ddbaee_9 (List.replicate 6 .no) = .wrongCount := by decide

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文
第十三条　选区选举领导小组履行下列职责：
（一）组织本选区选民小组学习、贯彻选举法和其他有关法律、法规；
（二）承办本选区选民登记、选民资格审查、选民名单公布和对于选民名单不同意见的申诉受理等具体工作；
（三）组织本选区选民小组提名推荐和酝酿、讨论、协商代表候选人；
（四）协助选举委员会了解核实并组织介绍本选区代表候选人的情况；根据较多数选民的意见和选举委员会审查确定的意见，公布初步代表候选人名单；
（五）组织投票选举；
（六）根据选举委员会的审查意见，公布选举结果；
（七）办理上级选举机构交办的其他事项。
分项义务 · 「选区选举领导小组履行下列职责：」
-/
def check_c41837ddbaee_13 := review .obligation 7
theorem rule_c41837ddbaee_13 (xs : List Item) :
    check_c41837ddbaee_13 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_c41837ddbaee_13 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_c41837ddbaee_13 (List.replicate 7 .yes) = .clear := by decide
example : check_c41837ddbaee_13 (List.replicate 7 .unknown) = .pending := by decide
example : check_c41837ddbaee_13 (List.replicate 6 .no) = .wrongCount := by decide

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文
第三十三条　常务委员会每年审查和批准决算草案的同时，听取和审议本级人民政府提出的审计机关关于上一年度预算执行和其他财政收支的审计工作报告。审计工作报告应当包括下列内容：
（一）预算执行和其他财政收支的审计情况和审计评价；
（二）预算执行和其他财政收支中存在的问题以及审计机关的处理措施；
（三）上一年度审计工作报告中指出问题的整改情况和处理结果。
常务委员会可以要求人民政府责成审计机关就预算执行中的重大问题或者关系改革发展稳定大局和群众切身利益、社会普遍关注的重大资金使用问题进行专项审计，并听取和审议关于专项审计的工作报告。
分项义务 · 「审计工作报告应当包括下列内容：」
-/
def check_e774851a4655_33 := review .obligation 3
theorem rule_e774851a4655_33 (xs : List Item) :
    check_e774851a4655_33 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_e774851a4655_33 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_e774851a4655_33 (List.replicate 3 .yes) = .clear := by decide
example : check_e774851a4655_33 (List.replicate 3 .unknown) = .pending := by decide
example : check_e774851a4655_33 (List.replicate 2 .no) = .wrongCount := by decide

/- 《甘肃省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcca64a153a10
原文
第四条　居民委员会履行下列职责：
（一）宣传宪法、法律、法规，宣传党和国家的政策，支持和推动居民履行法律规定的义务，维护居民的合法权益；
（二）支持和引导居民践行社会主义核心价值观，铸牢中华民族共同体意识，倡导良好社会风俗和文明健康、绿色环保的生活方式；
（三）执行居民会议和居民代表会议的决定、决议；
（四）组织实施居民自治章程、居民公约；
（五）办理本社区居民的公共事务和公益事业，开展便民利民的社区服务活动，关心关爱老年人、儿童、残疾人和困难居民；
（六）调解民间纠纷，促进家庭和睦、邻里和谐、社区安宁；
（七）协助维护社会治安，组织居民参与群防群治，协助处理信访事项和协调化解矛盾纠纷，协助做好社区矫正工作和刑满释放人员帮教工作，协助做好突发事件应对工作；
（八）支持和引导社会组织、社会工作者、志愿者等社会力量参与社区治理，提供社区服务；
（九）指导和协助设立业主大会和选举业主委员会，协助指导和监督业主大会和业主委员会依法履行职责，协助调解物业纠纷；
（十）协助人民政府或者街道办事处做好与居民利益有关的其他工作；
（十一）向人民政府或者街道办事处反映居民的意见、要求和提出建议。
多民族居住地区的居民委员会，应当支持和引导居民增进团结、互相尊重、互相帮助。
分项义务 · 「居民委员会履行下列职责：」
-/
def check_2a0cb65e55dd_4 := review .obligation 11
theorem rule_2a0cb65e55dd_4 (xs : List Item) :
    check_2a0cb65e55dd_4 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_2a0cb65e55dd_4 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_2a0cb65e55dd_4 (List.replicate 11 .yes) = .clear := by decide
example : check_2a0cb65e55dd_4 (List.replicate 11 .unknown) = .pending := by decide
example : check_2a0cb65e55dd_4 (List.replicate 10 .no) = .wrongCount := by decide

/- 《甘肃省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcca64a153a10
原文
第七条　居民委员会按照居民居住状况，设立若干居民小组。居民小组组长由居民小组从居民代表中推选。
居民小组组长在居民委员会的指导下，履行下列职责：
（一）负责召集居民小组会议；
（二）组织本居民小组居民执行居民会议、居民代表会议和居民小组会议的决定、决议；
（三）协助居民委员会办理公共事务和兴办公益事业；
（四）收集并向居民委员会反映本居民小组居民的意见、建议。
分项义务 · 「居民小组组长在居民委员会的指导下，履行下列职责：」
-/
def check_2a0cb65e55dd_7 := review .obligation 4
theorem rule_2a0cb65e55dd_7 (xs : List Item) :
    check_2a0cb65e55dd_7 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_2a0cb65e55dd_7 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_2a0cb65e55dd_7 (List.replicate 4 .yes) = .clear := by decide
example : check_2a0cb65e55dd_7 (List.replicate 4 .unknown) = .pending := by decide
example : check_2a0cb65e55dd_7 (List.replicate 3 .no) = .wrongCount := by decide

/- 《甘肃省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcca64a153a10
原文
第十二条　社区应当建立由三至五人组成的居务监督委员会。居务监督委员会履行下列职责：
（一）监督居民委员会工作；
（二）监督居务公开等制度的落实情况；
（三）监督居民委员会成员依法履行职责的情况；
（四）收集、受理和反映居民对居务管理的意见、建议。
居务监督委员会成员列席居民委员会会议、居民代表会议等有关会议，参与各项协商活动，有权查阅与监督事项有关的资料，有权对居务事项和居民委员会成员履行职责情况进行询问。
分项义务 · 「居务监督委员会履行下列职责：」
-/
def check_2a0cb65e55dd_12 := review .obligation 4
theorem rule_2a0cb65e55dd_12 (xs : List Item) :
    check_2a0cb65e55dd_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_2a0cb65e55dd_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_2a0cb65e55dd_12 (List.replicate 4 .yes) = .clear := by decide
example : check_2a0cb65e55dd_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_2a0cb65e55dd_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文
第三条　保护未成年人，应当坚持最有利于未成年人的原则。处理涉及未成年人事项，应当符合下列要求：
（一）给予未成年人特殊、优先保护；
（二）尊重未成年人人格尊严；
（三）保护未成年人隐私权和个人信息；
（四）适应未成年人身心健康发展的规律和特点；
（五）听取未成年人的意见；
（六）保护与教育相结合。
分项义务 · 「处理涉及未成年人事项，应当符合下列要求：」
-/
def check_48f5db816f89_3 := review .obligation 6
theorem rule_48f5db816f89_3 (xs : List Item) :
    check_48f5db816f89_3 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_48f5db816f89_3 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_48f5db816f89_3 (List.replicate 6 .yes) = .clear := by decide
example : check_48f5db816f89_3 (List.replicate 6 .unknown) = .pending := by decide
example : check_48f5db816f89_3 (List.replicate 5 .no) = .wrongCount := by decide

/- 《甘肃省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dccb8f6b0396c
原文
第四条　村民委员会履行下列职责：
（一）宣传宪法、法律、法规，宣传党和国家政策，支持和推动村民履行法律规定的义务，维护村民合法权益；
（二）支持和引导村民践行社会主义核心价值观，铸牢中华民族共同体意识，发展文化教育，普及科技知识，促进男女平等、家庭和睦，关心关爱老年人、留守儿童、残疾人和困难村民，增强团结互助，推进移风易俗，培育文明乡风；
（三）执行村民会议和村民代表会议作出的决定、决议；
（四）实施本村发展规划和年度计划；
（五）组织实施村民自治章程、村规民约；
（六）办理本村公共事务和公益事业，维护和管理本村公共设施；
（七）支持和组织村民依法发展各种形式的合作经济和其他经济，承担本村生产的服务和协调工作，促进农村生产建设和经济发展；
（八）依法引导村民合理利用自然资源，保护和改善生态环境，推进美丽乡村建设；
（九）尊重并支持农村集体经济组织依法独立进行经济活动的自主权，维护以家庭承包经营为基础、统分结合的双层经营体制，保障农村集体经济组织和村民、承包经营户、联户或者合伙的财产权和其他合法权益；
（十）协助组织村民参与群防群治，协助处理信访事项和协调化解矛盾纠纷，协助做好社区矫正工作和刑满释放人员帮教工作，协助做好突发事件应对工作；
（十一）支持和引导社会组织、社会工作者、志愿者等社会力量参与乡村治理和服务；
（十二）协助乡镇人民政府开展工作，向人民政府反映村民的意见、要求和提出建议。
多民族村民居住的村，村民委员会应当支持和引导各民族村民增进团结、互相尊重、互相帮助。
未设立农村集体经济组织的，村民委员会可以依法代行农村集体经济组织的职能。
分项义务 · 「村民委员会履行下列职责：」
-/
def check_1363eea8ec3d_4 := review .obligation 12
theorem rule_1363eea8ec3d_4 (xs : List Item) :
    check_1363eea8ec3d_4 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_1363eea8ec3d_4 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_1363eea8ec3d_4 (List.replicate 12 .yes) = .clear := by decide
example : check_1363eea8ec3d_4 (List.replicate 12 .unknown) = .pending := by decide
example : check_1363eea8ec3d_4 (List.replicate 11 .no) = .wrongCount := by decide

/- 《甘肃省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dccb8f6b0396c
原文
第十三条　村民小组组长在村民委员会指导下开展工作，履行下列职责：
（一）负责召集村民小组会议；
（二）组织本村民小组村民执行村民会议、村民代表会议和村民小组会议的决定、决议；
（三）协助村民委员会办理公共事务和兴办公益事业；
（四）收集并向村民委员会反映本村民小组村民的意见、建议；
（五）办理本村民小组生产生活服务等相关事项。
分项义务 · 「村民小组组长在村民委员会指导下开展工作，履行下列职责：」
-/
def check_1363eea8ec3d_13 := review .obligation 5
theorem rule_1363eea8ec3d_13 (xs : List Item) :
    check_1363eea8ec3d_13 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_1363eea8ec3d_13 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_1363eea8ec3d_13 (List.replicate 5 .yes) = .clear := by decide
example : check_1363eea8ec3d_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_1363eea8ec3d_13 (List.replicate 4 .no) = .wrongCount := by decide

/- 《甘肃省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dccb8f6b0396c
原文
第十五条　村应当建立由三至五人组成的村务监督委员会。村务监督委员会履行下列职责：
（一）监督村民会议和村民代表会议的决定、决议执行情况；
（二）监督村民委员会及其成员依法履行职责的情况；
（三）负责村民民主理财；
（四）监督村务公开等制度的落实情况；
（五）收集、受理和反映村民对村务管理的意见、建议。
村务监督委员会成员列席村民委员会会议、村民代表会议等有关会议，参与各项协商活动，有权查阅与监督事项有关的资料，有权对村务事项和村民委员会成员履行职责情况进行询问。
分项义务 · 「村务监督委员会履行下列职责：」
-/
def check_1363eea8ec3d_15 := review .obligation 5
theorem rule_1363eea8ec3d_15 (xs : List Item) :
    check_1363eea8ec3d_15 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_1363eea8ec3d_15 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_1363eea8ec3d_15 (List.replicate 5 .yes) = .clear := by decide
example : check_1363eea8ec3d_15 (List.replicate 5 .unknown) = .pending := by decide
example : check_1363eea8ec3d_15 (List.replicate 4 .no) = .wrongCount := by decide

/- 《甘肃省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b50472c5e4fbd
原文
第十五条　各级人民政府及其有关部门制定与民营经济组织生产经营活动密切相关的政策措施，应当符合下列要求：
（一）评估政策的科学性、合理性，确保普惠性和行业性政策相互协调，并合理把握出台节奏；
（二）开展公平竞争审查、合法性审查、宏观政策取向一致性评估；
（三）听取不同类型、不同行业、不同规模、不同区域民营经济组织以及行业协会、商会的意见和建议；
（四）设置必要的适应调整期，出台后确需立即执行的除外；
（五）要求制定配套规定的，明确制定时限；
（六）国家和本省规定的其他要求。
各级人民政府及其有关部门应当通过官方网站、新闻媒体等渠道及时公布涉及民营经济的政策及其解读信息。对含有妨碍全国统一市场和公平竞争内容的政策措施，应当及时清理和废除。
分项义务 · 「各级人民政府及其有关部门制定与民营经济组织生产经营活动密切相关的政策措施，应当符合下列要求：」
-/
def check_81029a0064d7_15 := review .obligation 6
theorem rule_81029a0064d7_15 (xs : List Item) :
    check_81029a0064d7_15 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_81029a0064d7_15 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_81029a0064d7_15 (List.replicate 6 .yes) = .clear := by decide
example : check_81029a0064d7_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_81029a0064d7_15 (List.replicate 5 .no) = .wrongCount := by decide

/- 《甘肃省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905283a59b50a5
原文
第九条　本省行政区域内从事养殖生产应当遵守下列规定：
（一）区域、规模符合水域滩涂养殖证核准范围；
（二）生产管理符合国家有关养殖技术规范操作要求；
（三）养殖使用的水产苗种应当符合国家或者地方质量标准；
（四）养殖投入品、养殖用水、尾水排放、质量安全等符合法定要求。
分项义务 · 「本省行政区域内从事养殖生产应当遵守下列规定：」
-/
def check_390c586843c6_9 := review .obligation 4
theorem rule_390c586843c6_9 (xs : List Item) :
    check_390c586843c6_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_390c586843c6_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_390c586843c6_9 (List.replicate 4 .yes) = .clear := by decide
example : check_390c586843c6_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_390c586843c6_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《甘肃省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d6d73865
原文
第二条　本省行政区域内突发事件的预防与应急准备、监测与预警、应急处置与救援、事后恢复与重建等应对活动，适用本办法。
地域和事项 · 「本省行政区域内突发事件的预防与应急准备、监测与预警、应急处置与救援、事后恢复与重建等应对活动，适用本办法。」
-/
def domain_3d2631f4608e_2 : Domain := ⟨"甘肃省", "", "突发事件的预防与应急准备、监测与预警、应急处置与救援、事后恢复与重建等应对活动", false⟩
def check_3d2631f4608e_2 := route domain_3d2631f4608e_2
theorem rule_3d2631f4608e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3d2631f4608e_2 p c fact other = .included ↔ territory domain_3d2631f4608e_2 p c ∧
    fact domain_3d2631f4608e_2.subject = .yes ∧ (domain_3d2631f4608e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3d2631f4608e_2 p c fact other
example : check_3d2631f4608e_2 "甘肃省" "" (fun _ => .yes) .no = .included := by decide
example : check_3d2631f4608e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3d2631f4608e_2 "甘肃省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《甘肃省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d6d73865
原文
第二十九条　获悉发生或者可能发生突发事件信息的行政机关报送信息时，应当遵守下列规定：
（一）突发事件信息的报送，应当做到及时、客观、真实和准确，不得迟报、谎报、瞒报、漏报，涉及国家秘密的，应当遵守国家有关保密规定；
（二）对敏感事件或者发生在重点地区、特殊时间的突发事件信息，应当按应急预案的规定及时报告；
（三）法定节假日及重要会议和重大活动等特殊时期，实行每日报告制度；
（四）及时续报事件处置的进展情况，直至应急处置工作结束。
分项义务 · 「获悉发生或者可能发生突发事件信息的行政机关报送信息时，应当遵守下列规定：」
-/
def check_3d2631f4608e_29 := review .obligation 4
theorem rule_3d2631f4608e_29 (xs : List Item) :
    check_3d2631f4608e_29 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_3d2631f4608e_29 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_3d2631f4608e_29 (List.replicate 4 .yes) = .clear := by decide
example : check_3d2631f4608e_29 (List.replicate 4 .unknown) = .pending := by decide
example : check_3d2631f4608e_29 (List.replicate 3 .no) = .wrongCount := by decide

/- 《甘肃省实施《集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f99c143a58
原文
第十九条　集会、游行、示威的负责人，在举行集会、游行、示威中，必须履行下列义务：
（一）保证集会、游行、示威按照主管机关许可的事项和平地进行；
（二）佩戴明显标志，组织好集会、游行、示威，防止其他人进入队伍；
（三）负责维持集会、游行、示威的秩序，并随时与人民警察现场负责人保持联系，如实反映需要人民警察处置的情况；
（四）指定参加集会、游行、示威人数十分之一以上的人员，佩戴统一标志，协助人民警察维持秩序。
负责人和维持秩序人员佩戴的标志样品，应在举行日期的前一日送主管机关备案。
分项义务 · 「集会、游行、示威的负责人，在举行集会、游行、示威中，必须履行下列义务：」
-/
def check_2076942d25df_19 := review .obligation 4
theorem rule_2076942d25df_19 (xs : List Item) :
    check_2076942d25df_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_2076942d25df_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_2076942d25df_19 (List.replicate 4 .yes) = .clear := by decide
example : check_2076942d25df_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_2076942d25df_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文
第十条　居民委员会换届选举期间，省、市（州）、县（市、区）、街道应当分别成立换届选举指导机构，履行下列职责：
（一）宣传和贯彻居民委员会选举的法律、法规和政策；
（二）部署、指导和监督居民委员会换届选举工作；
（三）制定换届选举工作指导方案和突发事件应急预案，并报上一级换届选举指导机构备案；
（四）组织培训换届选举工作人员；
（五）受理有关换届选举的申诉、举报和信访工作；
（六）承办换届选举工作的其他事项。
分项义务 · 「居民委员会换届选举期间，省、市（州）、县（市、区）、街道应当分别成立换届选举指导机构，履行下列职责：」
-/
def check_844369fb9bf6_10 := review .obligation 6
theorem rule_844369fb9bf6_10 (xs : List Item) :
    check_844369fb9bf6_10 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_844369fb9bf6_10 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_844369fb9bf6_10 (List.replicate 6 .yes) = .clear := by decide
example : check_844369fb9bf6_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_844369fb9bf6_10 (List.replicate 5 .no) = .wrongCount := by decide

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文
第十三条　居民选举委员会履行下列职责：
（一）制定选举工作方案，经居民会议或者居民代表会议讨论通过，报街道换届选举指导机构备案并公告；
（二）开展选举的宣传和动员工作；
（三）推荐并培训选举工作人员；
（四）召集和主持与选举有关的会议，公布选举时间、地点及选举方式等有关事项和内容；
（五）组织推选新一届居民代表；
（六）确定选民登记期限，组织选民登记并造册，审查选民资格，公布选民名单；
（七）组织提名候选人，审查候选人资格，公布候选人名单，并组织候选人与选民见面；
（八）组织投票选举，公布选举结果，并报街道换届选举指导机构备案；
（九）组织推选居务监督委员会成员；
（十）主持居民委员会、居务监督委员会的工作移交；
（十一）受理居民有关居民委员会选举的意见和投诉；
（十二）总结选举工作，建立并移交选举档案；
（十三）负责其他有关选举的工作。
居民选举委员会履行职责从组成之日起，至新一届居民委员会、居务监督委员会产生并与上一届居民委员会、居务监督委员会完成工作移交时终止。
分项义务 · 「居民选举委员会履行下列职责：」
-/
def check_844369fb9bf6_13 := review .obligation 13
theorem rule_844369fb9bf6_13 (xs : List Item) :
    check_844369fb9bf6_13 xs = .unmet ↔ xs.length = 13 ∧ Item.no ∈ xs :=
  finding_iff .obligation 13 xs
example : check_844369fb9bf6_13 (.no :: List.replicate 12 .unknown) = .unmet := by decide
example : check_844369fb9bf6_13 (List.replicate 13 .yes) = .clear := by decide
example : check_844369fb9bf6_13 (List.replicate 13 .unknown) = .pending := by decide
example : check_844369fb9bf6_13 (List.replicate 12 .no) = .wrongCount := by decide

/- 《甘肃省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b69d08e285d0e
原文
第二条　本省行政区域内平安建设及其监督管理活动，适用本条例。
本条例所称平安建设，是指组织和动员全社会力量，加强和创新社会治理，提高社会治理水平，依法防范社会风险，化解矛盾纠纷，预防和减少违法犯罪，防止和减少各类安全事故，构建共建共治共享格局，保障国家安全、社会安定、人民安宁。
法律、行政法规对平安建设及其监督管理活动已有规定的，依照其规定执行。
地域和事项 · 「本省行政区域内平安建设及其监督管理活动，适用本条例。」
-/
def domain_977271dc10d2_2 : Domain := ⟨"甘肃省", "", "平安建设及其监督管理活动", false⟩
def check_977271dc10d2_2 := route domain_977271dc10d2_2
theorem rule_977271dc10d2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_977271dc10d2_2 p c fact other = .included ↔ territory domain_977271dc10d2_2 p c ∧
    fact domain_977271dc10d2_2.subject = .yes ∧ (domain_977271dc10d2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_977271dc10d2_2 p c fact other
example : check_977271dc10d2_2 "甘肃省" "" (fun _ => .yes) .no = .included := by decide
example : check_977271dc10d2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_977271dc10d2_2 "甘肃省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《甘肃省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b69d08e285d0e
原文
第六条　省、市（州）、县（市、区）承担平安建设协调职责的机构履行下列职责：
（一）贯彻落实党中央、国务院关于平安建设的决策部署，推动落实上级和同级党委、政府工作安排和工作要求；
（二）指导本辖区内平安建设工作；
（三）组织、指导实施平安建设相关法律法规；
（四）掌握平安建设动态，定期分析平安建设形势，提出深化平安建设的政策建议；
（五）组织开展平安建设工作落实情况的督导检查、考核奖惩等工作；
（六）总结和推广平安建设经验，推进平安建设理论研究和实践创新；
（七）协调处理平安建设其他工作。
分项义务 · 「省、市（州）、县（市、区）承担平安建设协调职责的机构履行下列职责：」
-/
def check_977271dc10d2_6 := review .obligation 7
theorem rule_977271dc10d2_6 (xs : List Item) :
    check_977271dc10d2_6 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_977271dc10d2_6 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_977271dc10d2_6 (List.replicate 7 .yes) = .clear := by decide
example : check_977271dc10d2_6 (List.replicate 7 .unknown) = .pending := by decide
example : check_977271dc10d2_6 (List.replicate 6 .no) = .wrongCount := by decide

/- 《甘肃省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb983b3c86
原文
第二条　本省行政区域内设立广播电视台（站）和从事广播电视节目的采编、制作、播放、接收、传输等活动，适用本条例。
地域和事项 · 「本省行政区域内设立广播电视台（站）和从事广播电视节目的采编、制作、播放、接收、传输等活动，适用本条例。」
-/
def domain_f2d1f22e0c42_2 : Domain := ⟨"甘肃省", "", "设立广播电视台（站）和从事广播电视节目的采编、制作、播放、接收、传输等活动", false⟩
def check_f2d1f22e0c42_2 := route domain_f2d1f22e0c42_2
theorem rule_f2d1f22e0c42_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f2d1f22e0c42_2 p c fact other = .included ↔ territory domain_f2d1f22e0c42_2 p c ∧
    fact domain_f2d1f22e0c42_2.subject = .yes ∧ (domain_f2d1f22e0c42_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f2d1f22e0c42_2 p c fact other
example : check_f2d1f22e0c42_2 "甘肃省" "" (fun _ => .yes) .no = .included := by decide
example : check_f2d1f22e0c42_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f2d1f22e0c42_2 "甘肃省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《甘肃省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737fa3e84f0eeb
原文
第二十一条　承包单位不得违法分包所承包的建筑工程。
有下列情形之一的，属于违法分包：
（一）承包单位将其承包的工程分包给个人的；
（二）施工总承包单位或者专业承包单位将工程分包给不具备相应资质单位的；
（三）施工总承包单位将施工总承包合同范围内工程主体结构的施工分包给其他单位的，钢结构工程除外；
（四）专业分包单位将其承包的专业工程中非劳务作业部分再分包的；
（五）专业作业承包人将其承包的劳务再分包的；
（六）专业作业承包人除计取劳务作业费用外，还计取主要建筑材料款和大中型施工机械设备、主要周转材料费用的；
（七）法律、法规规定的其他情形。
列举情形之一 · 「有下列情形之一的，属于违法分包：」
-/
def check_29f5b95a65f5_21 := review .alternative 7
theorem rule_29f5b95a65f5_21 (xs : List Item) :
    check_29f5b95a65f5_21 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_29f5b95a65f5_21 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_29f5b95a65f5_21 (List.replicate 7 .no) = .clear := by decide
example : check_29f5b95a65f5_21 (List.replicate 7 .unknown) = .pending := by decide
example : check_29f5b95a65f5_21 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《甘肃省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8f1149ba0cd4
原文
第十七条　建设工程勘察、设计单位出具的勘察、设计文件应当符合下列要求：
（一）有勘察、设计注册执业人员的签字；
（二）有勘察、设计单位法定代表人或者其委托代理人和技术负责人的签字；
（三）加盖勘察、设计单位的勘察、设计文件专用章及注册执业人员的注册执业专用章。
分项义务 · 「建设工程勘察、设计单位出具的勘察、设计文件应当符合下列要求：」
-/
def check_87475d177329_17 := review .obligation 3
theorem rule_87475d177329_17 (xs : List Item) :
    check_87475d177329_17 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_87475d177329_17 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_87475d177329_17 (List.replicate 3 .yes) = .clear := by decide
example : check_87475d177329_17 (List.replicate 3 .unknown) = .pending := by decide
example : check_87475d177329_17 (List.replicate 2 .no) = .wrongCount := by decide

/- 《甘肃省建设工程质量和建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150
原文
第二条　本省行政区域内从事建设工程的新建、改建、扩建和拆除，以及与建设工程质量和建设工程安全生产相关的监督管理活动，适用本条例。
本条例所称建设工程，是指土木工程、建筑工程、线路管道和设备安装及装修工程。
军事建设工程、抢险救灾、农民自建低层住宅及其他临时性房屋建筑的质量和安全生产管理按照相关规定执行。
法律、行政法规对建设工程质量和建设工程安全生产管理已有规定的，依照其规定执行。
地域和事项 · 「本省行政区域内从事建设工程的新建、改建、扩建和拆除，以及与建设工程质量和建设工程安全生产相关的监督管理活动，适用本条例。」
-/
def domain_40eb5e28222a_2 : Domain := ⟨"甘肃省", "", "从事建设工程的新建、改建、扩建和拆除，以及与建设工程质量和建设工程安全生产相关的监督管理活动", false⟩
def check_40eb5e28222a_2 := route domain_40eb5e28222a_2
theorem rule_40eb5e28222a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_40eb5e28222a_2 p c fact other = .included ↔ territory domain_40eb5e28222a_2 p c ∧
    fact domain_40eb5e28222a_2.subject = .yes ∧ (domain_40eb5e28222a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_40eb5e28222a_2 p c fact other
example : check_40eb5e28222a_2 "甘肃省" "" (fun _ => .yes) .no = .included := by decide
example : check_40eb5e28222a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_40eb5e28222a_2 "甘肃省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《甘肃省建设行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345b5109046a3
原文
第二条　本省行政区域内的城乡建设、勘察设计、工程建设和安全质量、建筑市场、住房建设、标准定额和建筑节能等建设行政执法活动，适用本条例。
地域和事项 · 「本省行政区域内的城乡建设、勘察设计、工程建设和安全质量、建筑市场、住房建设、标准定额和建筑节能等建设行政执法活动，适用本条例。」
-/
def domain_92de523f6f46_2 : Domain := ⟨"甘肃省", "", "的城乡建设、勘察设计、工程建设和安全质量、建筑市场、住房建设、标准定额和建筑节能等建设行政执法活动", false⟩
def check_92de523f6f46_2 := route domain_92de523f6f46_2
theorem rule_92de523f6f46_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_92de523f6f46_2 p c fact other = .included ↔ territory domain_92de523f6f46_2 p c ∧
    fact domain_92de523f6f46_2.subject = .yes ∧ (domain_92de523f6f46_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_92de523f6f46_2 p c fact other
example : check_92de523f6f46_2 "甘肃省" "" (fun _ => .yes) .no = .included := by decide
example : check_92de523f6f46_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_92de523f6f46_2 "甘肃省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《甘肃省建设行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345b5109046a3
原文
第二十四条　执法机构履行职责时，当事人不得有下列行为：
(一)阻挠执法人员进入现场调查取证、登记保存有关证据；
(二)拒绝或者拖延向执法人员提供有关情况和资料；
(三)销毁、隐匿有关文件、资料或者提供虚假资料；
(四)接到停工通知后拒不停止施工；
(五)阻挠查封违法建设施工现场；
(六)其他妨碍执法人员依法履行职责的行为。
对以暴力、威胁手段阻碍执法人员执行公务的，公安机关应当依法及时作出处理。
分项禁止 · 「执法机构履行职责时，当事人不得有下列行为：」
-/
def check_92de523f6f46_24 := review .prohibition 6
theorem rule_92de523f6f46_24 (xs : List Item) :
    check_92de523f6f46_24 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_92de523f6f46_24 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_92de523f6f46_24 (List.replicate 6 .no) = .clear := by decide
example : check_92de523f6f46_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_92de523f6f46_24 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《甘肃省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161f20cda0e3e
原文
第四条　县级以上人民政府征兵工作领导小组统筹协调本行政区域的征兵工作，研究解决征兵工作重大问题。征兵工作领导小组组长由本级人民政府的主要负责人担任。
县级以上人民政府组织兵役机关和宣传、教育、公安、财政、人社、交通运输、卫生健康、退役军人事务等有关部门组成征兵办公室，承担征兵工作领导小组日常工作，负责组织实施本行政区域内的征兵工作，履行下列职责：
（一）宣传贯彻征兵工作法律法规和政策；
（二）制定、实施征兵工作方案、计划；
（三）协调督促兵役机关和有关部门落实征兵工作领导小组决定，定期组织征兵业务培训，履行相关工作职责；
（四）组织实施征兵宣传、初检初考、体格检查、政治考核、役前教育、审定新兵、办理入伍手续、交接运输和接收退兵；
（五）组织征兵工作考评，总结推广经验，提出加强和改进征兵工作意见建议；
（六）严格执行廉洁征兵制度，统一受理征兵工作中的咨询、投诉、举报；
（七）指导普通高等学校、技师学院、高级技工学校做好兵员预征预储工作；
（八）完成与征兵有关的其他工作。
分项义务 · 「县级以上人民政府组织兵役机关和宣传、教育、公安、财政、人社、交通运输、卫生健康、退役军人事务等有关部门组成征兵办公室，承担征兵工作领导小组日常工作，负责组织实施本行政区域内的征兵工作，履行下列职责：」
-/
def check_f9888a05829f_4 := review .obligation 8
theorem rule_f9888a05829f_4 (xs : List Item) :
    check_f9888a05829f_4 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_f9888a05829f_4 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_f9888a05829f_4 (List.replicate 8 .yes) = .clear := by decide
example : check_f9888a05829f_4 (List.replicate 8 .unknown) = .pending := by decide
example : check_f9888a05829f_4 (List.replicate 7 .no) = .wrongCount := by decide

/- 《甘肃省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679b0e7b401e54
原文
第二十六条　有下列情形之一的，不得担任相关项目的评标委员会成员：
（一）投标人或者投标人主要负责人的近亲属；
（二）项目主管部门或者行政监督部门的工作人员；
（三）编制投标文件的人员；
（四）与投标人有其他关系，可能影响公正评审的。
评标委员会成员有前款规定情形之一的，应当主动提出回避；招标人发现评标委员会成员有前款规定情形之一的，应当要求其回避，并补充抽取评标专家。
列举情形之一 · 「有下列情形之一的，不得担任相关项目的评标委员会成员：」
-/
def check_bbe0c75b8c95_26 := review .alternative 4
theorem rule_bbe0c75b8c95_26 (xs : List Item) :
    check_bbe0c75b8c95_26 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_bbe0c75b8c95_26 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_bbe0c75b8c95_26 (List.replicate 4 .no) = .clear := by decide
example : check_bbe0c75b8c95_26 (List.replicate 4 .unknown) = .pending := by decide
example : check_bbe0c75b8c95_26 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《甘肃省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03c1dbfc333c9
原文
第二条　本条例适用于本省行政区域内文明行为的促进及相关工作。
地域和事项 · 「本条例适用于本省行政区域内文明行为的促进及相关工作。」
-/
def domain_7b990d1ddba2_2 : Domain := ⟨"甘肃省", "", "文明行为的促进及相关工作", false⟩
def check_7b990d1ddba2_2 := route domain_7b990d1ddba2_2
theorem rule_7b990d1ddba2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7b990d1ddba2_2 p c fact other = .included ↔ territory domain_7b990d1ddba2_2 p c ∧
    fact domain_7b990d1ddba2_2.subject = .yes ∧ (domain_7b990d1ddba2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7b990d1ddba2_2 p c fact other
example : check_7b990d1ddba2_2 "甘肃省" "" (fun _ => .yes) .no = .included := by decide
example : check_7b990d1ddba2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7b990d1ddba2_2 "甘肃省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《甘肃省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03c1dbfc333c9
原文
第九条　公民应当遵守下列规定：
（一）热爱祖国，热爱人民，拥护中国共产党，维护国家和社会利益；
（二）尊崇宪法、学习宪法、遵守宪法、维护宪法、运用宪法；
（三）自觉践行社会主义核心价值观，大力弘扬时代精神、民族精神和甘肃精神；
（四）自觉遵守法律、法规、公民道德准则、行业规范、行为公约和其他文明行为准则。
分项义务 · 「公民应当遵守下列规定：」
-/
def check_7b990d1ddba2_9 := review .obligation 4
theorem rule_7b990d1ddba2_9 (xs : List Item) :
    check_7b990d1ddba2_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_7b990d1ddba2_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_7b990d1ddba2_9 (List.replicate 4 .yes) = .clear := by decide
example : check_7b990d1ddba2_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_7b990d1ddba2_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《甘肃省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03c1dbfc333c9
原文
第二十一条　国家工作人员应当履职尽责、勤政务实、廉洁奉公，行政执法人员应当严格规范公正文明执法。
从事社会服务的人员应当遵守下列规定：
（一）教育、医疗工作者应当遵守职业道德规范，文明执业；
（二）供水、供电、供热、供气、金融、通信、物业、物流等行业从业者应当遵守行业规范、诚信经营、文明服务；
（三）公共交通工具驾驶人员应当遵守职业规范，按照规定班次、线路行驶，不得追逐竞驶、串线运营、甩客宰客，不得损害乘客合法权益、危害乘车安全；
（四）旅游从业人员不得强迫游客购物并私自安排旅游项目；不得对游客有侮辱、谩骂、威胁、殴打等损害其合法权益的行为。
分项义务 · 「从事社会服务的人员应当遵守下列规定：」
-/
def check_7b990d1ddba2_21 := review .obligation 4
theorem rule_7b990d1ddba2_21 (xs : List Item) :
    check_7b990d1ddba2_21 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_7b990d1ddba2_21 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_7b990d1ddba2_21 (List.replicate 4 .yes) = .clear := by decide
example : check_7b990d1ddba2_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_7b990d1ddba2_21 (List.replicate 3 .no) = .wrongCount := by decide

/- 《甘肃省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a161d8fc012d94
原文
第二十条　国有文物收藏单位收藏、保护、展览展示文物，应当具备下列条件：
（一）有符合国家规定的场所、库房；
（二）有必要的经费保障；
（三）有达到国家或者行业标准要求的保存装备，一级文物、史料价值重要和经济价值贵重的藏品应当配有专用保存设备；
（四）有与文物收藏、保护、展览展示等活动相适应的管理人员、专业技术人员和安全保卫人员；
（五）有符合规定的安全防范、消防等设施；
（六）法律法规规定的其他条件。
非国有文物收藏单位应当采取必要措施，保证馆藏文物安全。
分项义务 · 「国有文物收藏单位收藏、保护、展览展示文物，应当具备下列条件：」
-/
def check_a7cee6142817_20 := review .obligation 6
theorem rule_a7cee6142817_20 (xs : List Item) :
    check_a7cee6142817_20 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_a7cee6142817_20 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_a7cee6142817_20 (List.replicate 6 .yes) = .clear := by decide
example : check_a7cee6142817_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_a7cee6142817_20 (List.replicate 5 .no) = .wrongCount := by decide

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文
第三十九条　旅游经营者及旅游从业人员不得有下列行为：
（一）出租、出借旅行社业务经营许可证，或者以其他形式非法转让旅行社业务经营许可；
（二）安排参观或者参与违反我国法律、法规和社会公德的项目或者活动；
（三）进行虚假宣传，误导旅游者；
（四）以不合理的低价组织旅游活动，诱骗旅游者，并通过安排购物或者另行付费旅游项目获取回扣等不当利益；
（五）向不合格的供应商订购产品和服务或者提供不符合保障人身、财产安全要求的商品和服务；
（六）指定具体购物场所或者安排另行付费旅游项目，但是经双方协商一致或者旅游者要求，且不影响其他旅游者行程安排的除外；
（七）销售、购买商品或者服务时，给予或者收受贿赂；
（八）擅自向他人提供或者泄露、公开旅游者个人信息；
（九）擅自变更旅游行程或者中止服务活动；
（十）诱导、欺骗、强迫或者变相强迫旅游者购物或者参加另行付费旅游项目；
（十一）以明示或者暗示的方式向旅游者索取小费；
（十二）法律、法规规定的其他损害旅游者合法权益的行为。
分项禁止 · 「旅游经营者及旅游从业人员不得有下列行为：」
-/
def check_00a1e21648f1_39 := review .prohibition 12
theorem rule_00a1e21648f1_39 (xs : List Item) :
    check_00a1e21648f1_39 xs = .prohibited ↔ xs.length = 12 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 12 xs
example : check_00a1e21648f1_39 (.yes :: List.replicate 11 .unknown) = .prohibited := by decide
example : check_00a1e21648f1_39 (List.replicate 12 .no) = .clear := by decide
example : check_00a1e21648f1_39 (List.replicate 12 .unknown) = .pending := by decide
example : check_00a1e21648f1_39 (List.replicate 11 .yes) = .wrongCount := by decide

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文
第四十三条　旅游者在旅游活动中应当履行下列义务：
（一）遵守社会公共秩序和社会公德；
（二）尊重当地的风俗习惯、文化传统和宗教信仰；
（三）爱护旅游资源，保护生态环境，遵守旅游文明行为规范；
（四）不得损害当地居民的合法权益，不得干扰他人的旅游活动，不得损害旅游经营者和旅游从业人员的合法权益；
（五）购买、接受旅游服务时，向旅游经营者如实告知与旅游活动相关的个人健康信息；
（六）遵守安全警示规定；
（七）对国家应对重大突发事件暂时限制旅游活动的措施以及有关部门、机构或者旅游经营者采取的安全防范和应急处置措施，予以配合；
（八）法律、行政法规规定或者旅游合同约定的其他义务。
分项义务 · 「旅游者在旅游活动中应当履行下列义务：」
-/
def check_00a1e21648f1_43 := review .obligation 8
theorem rule_00a1e21648f1_43 (xs : List Item) :
    check_00a1e21648f1_43 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_00a1e21648f1_43 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_00a1e21648f1_43 (List.replicate 8 .yes) = .clear := by decide
example : check_00a1e21648f1_43 (List.replicate 8 .unknown) = .pending := by decide
example : check_00a1e21648f1_43 (List.replicate 7 .no) = .wrongCount := by decide

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文
第十条　村民委员会换届选举期间，省、市（州）、县（市、区）、乡镇应当分别成立换届选举指导机构，履行下列职责：
（一）宣传和贯彻村民委员会选举的法律、法规和政策；
（二）部署、指导和监督村民委员会换届选举工作；
（三）制定换届选举工作指导方案和突发事件应急预案，并报上一级换届选举指导机构备案；
（四）组织培训换届选举工作人员；
（五）受理有关换届选举的申诉、举报和信访工作；
（六）承办换届选举工作的其他事项。
分项义务 · 「村民委员会换届选举期间，省、市（州）、县（市、区）、乡镇应当分别成立换届选举指导机构，履行下列职责：」
-/
def check_6171613955d9_10 := review .obligation 6
theorem rule_6171613955d9_10 (xs : List Item) :
    check_6171613955d9_10 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_6171613955d9_10 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_6171613955d9_10 (List.replicate 6 .yes) = .clear := by decide
example : check_6171613955d9_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_6171613955d9_10 (List.replicate 5 .no) = .wrongCount := by decide

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文
第十三条　村民选举委员会履行下列职责：
（一）制定选举工作方案，经村民会议或者村民代表会议讨论通过，报乡镇换届选举指导机构备案并公告；
（二）开展选举的宣传和动员工作；
（三）推荐并培训选举工作人员；
（四）召集和主持与选举有关的会议，公布选举时间、地点及选举方式等有关事项和内容；
（五）确定选民登记期限，组织选民登记并造册，审查选民资格，公布选民名单；
（六）组织提名候选人，审查候选人资格，公布候选人名单，并组织候选人与选民见面；
（七）组织投票选举，公布选举结果，并报乡镇换届选举指导机构备案；
（八）组织推选村务监督委员会成员；
（九）主持村民委员会、村务监督委员会的工作移交；
（十）受理村民有关村民委员会选举的意见和投诉；
（十一）总结选举工作，建立并移交选举档案；
（十二）负责其他有关选举的工作。
村民选举委员会履行职责从组成之日起，至新一届村民委员会、村务监督委员会产生并与上一届村民委员会、村务监督委员会完成工作移交时终止。
分项义务 · 「村民选举委员会履行下列职责：」
-/
def check_6171613955d9_13 := review .obligation 12
theorem rule_6171613955d9_13 (xs : List Item) :
    check_6171613955d9_13 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_6171613955d9_13 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_6171613955d9_13 (List.replicate 12 .yes) = .clear := by decide
example : check_6171613955d9_13 (List.replicate 12 .unknown) = .pending := by decide
example : check_6171613955d9_13 (List.replicate 11 .no) = .wrongCount := by decide

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文
第十七条　有下列情形之一的，经村民选举委员会确认，不列入参加选举的村民名单：
（一）因精神障碍、智力残疾等无法行使选举权和被选举权的；
（二）本人书面表示不参加选举的；
（三）登记期间不在本村居住，村民选举委员会无法与本人取得联系的。
有前款第三项规定情形的村民，在投票前表示参加选举的，经村民选举委员会确认，列入参加选举的村民名单。
列举情形之一 · 「有下列情形之一的，经村民选举委员会确认，不列入参加选举的村民名单：」
-/
def check_6171613955d9_17 := review .alternative 3
theorem rule_6171613955d9_17 (xs : List Item) :
    check_6171613955d9_17 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_6171613955d9_17 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_6171613955d9_17 (List.replicate 3 .no) = .clear := by decide
example : check_6171613955d9_17 (List.replicate 3 .unknown) = .pending := by decide
example : check_6171613955d9_17 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《甘肃省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657e100c860ccc
原文
第七条　森林经营单位和个人在森林经营活动中应当遵守下列规定：
（一）植树造林应当适地适树，合理搭配树种、营造混交林，依照国家规定选用林木良种；造林设计方案必须有林业有害生物防治措施；
（二）禁止使用带有危险性林业有害生物的林木种苗进行育苗或者造林；
（三）对幼龄林和中龄林应当及时进行抚育管理，清除已经感染林业有害生物的林木；
（四）有计划地实行封山育林，改变纯林生态环境；
（五）及时清理火烧迹地，伐除受害严重的过火林木；
（六）采伐后的林木应当及时运出伐区并清理现场。
分项义务 · 「森林经营单位和个人在森林经营活动中应当遵守下列规定：」
-/
def check_633c78c6f876_7 := review .obligation 6
theorem rule_633c78c6f876_7 (xs : List Item) :
    check_633c78c6f876_7 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_633c78c6f876_7 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_633c78c6f876_7 (List.replicate 6 .yes) = .clear := by decide
example : check_633c78c6f876_7 (List.replicate 6 .unknown) = .pending := by decide
example : check_633c78c6f876_7 (List.replicate 5 .no) = .wrongCount := by decide

/- 《甘肃省林木种苗管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657e01d9510cc3
原文
第二条　本省行政区域内从事林木种苗选育、生产、经营、使用以及管理活动，适用本条例。
地域和事项 · 「本省行政区域内从事林木种苗选育、生产、经营、使用以及管理活动，适用本条例。」
-/
def domain_72699bfb0296_2 : Domain := ⟨"甘肃省", "", "从事林木种苗选育、生产、经营、使用以及管理活动", false⟩
def check_72699bfb0296_2 := route domain_72699bfb0296_2
theorem rule_72699bfb0296_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_72699bfb0296_2 p c fact other = .included ↔ territory domain_72699bfb0296_2 p c ∧
    fact domain_72699bfb0296_2.subject = .yes ∧ (domain_72699bfb0296_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_72699bfb0296_2 p c fact other
example : check_72699bfb0296_2 "甘肃省" "" (fun _ => .yes) .no = .included := by decide
example : check_72699bfb0296_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_72699bfb0296_2 "甘肃省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《甘肃省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0fec2fb09bc
原文
第七条　省人民政府有关行政主管部门分工管理本部门、本行业标准化工作，依法履行下列职责：
（一）宣传贯彻相关标准化工作的法律、法规、规章和方针政策；
（二）制定本部门、本行业标准化工作规划、计划；
（三）建立健全本部门、本行业标准体系；
（四）提出本部门、本行业地方标准的立项申请，组织相关地方标准的起草、意见征求等工作；
（五）在本行政区域内组织本部门、本行业实施标准，对标准实施情况进行监督检查；
（六）协助标准化行政主管部门管理相关标准化技术组织；
（七）法律、行政法规规定的其他职责。
市（州）、县（市、区）人民政府有关行政主管部门依法分工管理本行政区域内本部门、本行业标准化工作。
分项义务 · 「省人民政府有关行政主管部门分工管理本部门、本行业标准化工作，依法履行下列职责：」
-/
def check_b3cc62ac21d0_7 := review .obligation 7
theorem rule_b3cc62ac21d0_7 (xs : List Item) :
    check_b3cc62ac21d0_7 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_b3cc62ac21d0_7 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_b3cc62ac21d0_7 (List.replicate 7 .yes) = .clear := by decide
example : check_b3cc62ac21d0_7 (List.replicate 7 .unknown) = .pending := by decide
example : check_b3cc62ac21d0_7 (List.replicate 6 .no) = .wrongCount := by decide

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文
第十一条　县级以上档案主管部门负责本行政区域内的档案工作，依法履行下列职责：
（一）制定本行政区域内的档案事业发展规划和档案工作制度规范，并组织实施；
（二）组织、指导本行政区域内档案理论与科学技术研究、档案宣传教育、档案工作人员培训；
（三）组织、推动本行政区域内的档案信息化建设；
（四）开展监督检查活动，查处档案违法行为；
（五）法律法规规定的其他职责。
分项义务 · 「县级以上档案主管部门负责本行政区域内的档案工作，依法履行下列职责：」
-/
def check_bc9a48e43f00_11 := review .obligation 5
theorem rule_bc9a48e43f00_11 (xs : List Item) :
    check_bc9a48e43f00_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_bc9a48e43f00_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_bc9a48e43f00_11 (List.replicate 5 .yes) = .clear := by decide
example : check_bc9a48e43f00_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_bc9a48e43f00_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《甘肃省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf939b7a62abb
原文
第二条　本条例适用于本省行政区域内水路交通及其管理活动。
本条例所称水路交通及其管理，包括港口、航道的规划与建设、养护与保护，港口、水路运输经营，内河通航水域交通安全管理，船舶检验，船员管理，水上搜救等。
法律、行政法规对水路交通及其管理活动已有规定的，依照其规定执行。
地域和事项 · 「本条例适用于本省行政区域内水路交通及其管理活动。」
-/
def domain_644bd831af48_2 : Domain := ⟨"甘肃省", "", "水路交通及其管理活动", false⟩
def check_644bd831af48_2 := route domain_644bd831af48_2
theorem rule_644bd831af48_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_644bd831af48_2 p c fact other = .included ↔ territory domain_644bd831af48_2 p c ∧
    fact domain_644bd831af48_2.subject = .yes ∧ (domain_644bd831af48_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_644bd831af48_2 p c fact other
example : check_644bd831af48_2 "甘肃省" "" (fun _ => .yes) .no = .included := by decide
example : check_644bd831af48_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_644bd831af48_2 "甘肃省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《甘肃省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a190a2c6140b
原文
第二十一条　受援人在法律援助过程中应当履行下列义务：
（一）如实陈述与法律援助事项有关的情况；
（二）及时提供真实的证据材料；
（三）协助、配合办理法律援助事项。
分项义务 · 「受援人在法律援助过程中应当履行下列义务：」
-/
def check_a6b504e9dcdb_21 := review .obligation 3
theorem rule_a6b504e9dcdb_21 (xs : List Item) :
    check_a6b504e9dcdb_21 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_a6b504e9dcdb_21 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_a6b504e9dcdb_21 (List.replicate 3 .yes) = .clear := by decide
example : check_a6b504e9dcdb_21 (List.replicate 3 .unknown) = .pending := by decide
example : check_a6b504e9dcdb_21 (List.replicate 2 .no) = .wrongCount := by decide

/- 《甘肃省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf94661462b19
原文
第九条　建设卫星导航定位基准站的，建设单位应当按照国家规定报国务院自然资源主管部门或者省人民政府自然资源主管部门备案，并纳入卫星导航定位基准服务系统。
向省人民政府自然资源主管部门备案的，应当提交下列材料：
（一）备案表；
（二）建设、运行维护和服务方案；
（三）数据安全保障措施。
卫星导航定位基准站的建设、运行维护和服务，应当符合国家标准和保密规定，不得危害国家安全。
分项义务 · 「向省人民政府自然资源主管部门备案的，应当提交下列材料：」
-/
def check_7426b1d4b6c0_9 := review .obligation 3
theorem rule_7426b1d4b6c0_9 (xs : List Item) :
    check_7426b1d4b6c0_9 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_7426b1d4b6c0_9 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_7426b1d4b6c0_9 (List.replicate 3 .yes) = .clear := by decide
example : check_7426b1d4b6c0_9 (List.replicate 3 .unknown) = .pending := by decide
example : check_7426b1d4b6c0_9 (List.replicate 2 .no) = .wrongCount := by decide

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文
第十三条　消防救援机构应当履行下列职责：
(一)贯彻执行消防法律、法规、规章和消防技术标准；
(二)组织、指导消防安全培训；
(三)参与编制消防规划，督促有关部门落实；
(四)对机关、团体、企业、事业等单位遵守消防法律、法规的情况依法进行监督检查；
(五)对公众聚集场所在投入使用、营业前进行消防安全检查；
(六)确定消防安全重点单位并实施监督抽查；
(七)对消防产品、消防设施的使用和消防技术服务机构的从业活动实施监督管理；
(八)指导专职、志愿等多种形式消防队的组织建设和业务训练；
(九)承担火灾扑救、重大灾害事故和其他以抢救人员生命为主的应急救援工作；
(十)负责调查火灾原因，统计火灾损失，依法对火灾事故作出处理；
(十一)法律、法规规定的其他职责。
分项义务 · 「消防救援机构应当履行下列职责：」
-/
def check_94c68ecf1065_13 := review .obligation 11
theorem rule_94c68ecf1065_13 (xs : List Item) :
    check_94c68ecf1065_13 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_94c68ecf1065_13 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_94c68ecf1065_13 (List.replicate 11 .yes) = .clear := by decide
example : check_94c68ecf1065_13 (List.replicate 11 .unknown) = .pending := by decide
example : check_94c68ecf1065_13 (List.replicate 10 .no) = .wrongCount := by decide

/- 《甘肃省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddfd4730b062d
原文
第十九条　价格认定结论书应当载明下列内容：
（一）提出机关名称；
（二）价格认定的目的、内容、范围和基准日；
（三）价格认定的依据、方法和过程；
（四）价格认定结论；
（五）价格认定限定条件；
（六）其他需要说明的情况。
价格认定机构出具的价格认定结论书，应当加盖公章。
分项义务 · 「价格认定结论书应当载明下列内容：」
-/
def check_1aced5cf45ae_19 := review .obligation 6
theorem rule_1aced5cf45ae_19 (xs : List Item) :
    check_1aced5cf45ae_19 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_1aced5cf45ae_19 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_1aced5cf45ae_19 (List.replicate 6 .yes) = .clear := by decide
example : check_1aced5cf45ae_19 (List.replicate 6 .unknown) = .pending := by decide
example : check_1aced5cf45ae_19 (List.replicate 5 .no) = .wrongCount := by decide

/- 《甘肃省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e6a084ece
原文
第二条　本条例适用于本省行政区域内清真食品的生产、加工、经营及其监督管理活动。
地域和事项 · 「本条例适用于本省行政区域内清真食品的生产、加工、经营及其监督管理活动。」
-/
def domain_feaacc421ac2_2 : Domain := ⟨"甘肃省", "", "清真食品的生产、加工、经营及其监督管理活动", false⟩
def check_feaacc421ac2_2 := route domain_feaacc421ac2_2
theorem rule_feaacc421ac2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_feaacc421ac2_2 p c fact other = .included ↔ territory domain_feaacc421ac2_2 p c ∧
    fact domain_feaacc421ac2_2.subject = .yes ∧ (domain_feaacc421ac2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_feaacc421ac2_2 p c fact other
example : check_feaacc421ac2_2 "甘肃省" "" (fun _ => .yes) .no = .included := by decide
example : check_feaacc421ac2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_feaacc421ac2_2 "甘肃省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《甘肃省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0dcaa6876203
原文
第二十六条　管道燃气经营者应当遵守下列规定：
（一）按照燃气专项规划投资、建设、运营燃气设施；
（二）依照安全生产法律法规和国家安全生产标准、规范，开展经营服务活动；
（三）履行管道燃气特许经营协议和普遍服务义务；
（四）承担公共燃气设施、设备的运行维护和更新改造责任，保障燃气设施、设备完好，保障用于计量收费的仪器仪表经法定检定合格并处于有效期内；
（五）法律、行政法规的其他规定。
分项义务 · 「管道燃气经营者应当遵守下列规定：」
-/
def check_35cd305b4b5f_26 := review .obligation 5
theorem rule_35cd305b4b5f_26 (xs : List Item) :
    check_35cd305b4b5f_26 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_35cd305b4b5f_26 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_35cd305b4b5f_26 (List.replicate 5 .yes) = .clear := by decide
example : check_35cd305b4b5f_26 (List.replicate 5 .unknown) = .pending := by decide
example : check_35cd305b4b5f_26 (List.replicate 4 .no) = .wrongCount := by decide

/- 《甘肃省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0dcaa6876203
原文
第三十条　瓶装燃气经营者应当遵守下列规定：
（一）依法取得气瓶充装许可；
（二）存放气瓶的场所应当符合安全规定；
（三）向燃气用户提供符合安全技术规范的气瓶；
（四）按照安全标准充装瓶装燃气；
（五）法律法规的其他规定。
分项义务 · 「瓶装燃气经营者应当遵守下列规定：」
-/
def check_35cd305b4b5f_30 := review .obligation 5
theorem rule_35cd305b4b5f_30 (xs : List Item) :
    check_35cd305b4b5f_30 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_35cd305b4b5f_30 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_35cd305b4b5f_30 (List.replicate 5 .yes) = .clear := by decide
example : check_35cd305b4b5f_30 (List.replicate 5 .unknown) = .pending := by decide
example : check_35cd305b4b5f_30 (List.replicate 4 .no) = .wrongCount := by decide

/- 《甘肃省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0dcaa6876203
原文
第三十三条　燃气汽车加气站经营者应当遵守下列规定：
（一）依法取得气瓶充装许可；
（二）经营场所应当符合安全规定，在明显位置张贴安全须知、标识车用天然气零售价格；
（三）在经营许可范围内进行充装作业，未经许可不得充装车用气瓶以外的其他装置；
（四）不得充装无使用登记证、与使用登记信息不一致、超出检验期限的车用气瓶；
（五）不得在有燃气泄漏、燃气压力异常、附近发生火灾、雷击天气等危险情况下加气或者卸气；
（六）法律、行政法规的其他规定。
分项义务 · 「燃气汽车加气站经营者应当遵守下列规定：」
-/
def check_35cd305b4b5f_33 := review .obligation 6
theorem rule_35cd305b4b5f_33 (xs : List Item) :
    check_35cd305b4b5f_33 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_35cd305b4b5f_33 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_35cd305b4b5f_33 (List.replicate 6 .yes) = .clear := by decide
example : check_35cd305b4b5f_33 (List.replicate 6 .unknown) = .pending := by decide
example : check_35cd305b4b5f_33 (List.replicate 5 .no) = .wrongCount := by decide

/- 《甘肃省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0dcaa6876203
原文
第四十条　燃气用户及相关单位和个人不得实施下列行为：
（一）擅自操作公用燃气阀门；
（二）将燃气管道作为负重支架或者接地引线；
（三）安装、使用不符合气源要求的燃气燃烧器具；
（四）擅自安装、改装、拆除户内燃气设施和燃气计量装置；
（五）加热、摔砸、倒置、曝晒气瓶，改换气瓶检验标志、倾倒燃气残液，使用超期未检验、检验不合格或者报废气瓶；
（六）使用贮罐、槽车等方式直接向气瓶充装或者倒灌燃气；
（七）在地下或者半地下建筑物内、高层建筑内，公共用餐区域和大中型商店建筑内的厨房等其他不具备安全条件的场所放置气瓶，使用瓶装燃气；
（八）餐饮企业在地下或者半地下空间使用瓶装燃气、存放气瓶总重量超过一百千克但未设置专用气瓶间、在用气瓶和备用气瓶未分开放置；
（九）使用国家明令淘汰的燃气器具，燃气热水器未安装烟道或者烟道未出户；
（十）改变燃气用途或者转供燃气；
（十一）盗用燃气；
（十二）法律、行政法规禁止的和不符合国家技术标准的其他行为。
分项禁止 · 「燃气用户及相关单位和个人不得实施下列行为：」
-/
def check_35cd305b4b5f_40 := review .prohibition 12
theorem rule_35cd305b4b5f_40 (xs : List Item) :
    check_35cd305b4b5f_40 xs = .prohibited ↔ xs.length = 12 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 12 xs
example : check_35cd305b4b5f_40 (.yes :: List.replicate 11 .unknown) = .prohibited := by decide
example : check_35cd305b4b5f_40 (List.replicate 12 .no) = .clear := by decide
example : check_35cd305b4b5f_40 (List.replicate 12 .unknown) = .pending := by decide
example : check_35cd305b4b5f_40 (List.replicate 11 .yes) = .wrongCount := by decide

/- 《甘肃省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7e384119b7
原文
第十四条　集中式供水单位应当遵守下列规定：
（一）生产环境、工艺流程、设施设备等符合国家卫生标准和卫生规范；
（二）配备符合净水工艺的水净化处理设施和消毒设施设备，并保证正常运转；
（三）按照规定设立水质检验室，配备与供水规模和水质检验要求相适应的检验人员和仪器设备，进行水质检验；
（四）法律、法规和国家卫生标准、卫生规范的其他规定。
农村小型集中式供水单位达不到前款第三项要求的，应当委托具有资质的水质检验机构进行水质检验。
分项义务 · 「集中式供水单位应当遵守下列规定：」
-/
def check_793aa82f8cb6_14 := review .obligation 4
theorem rule_793aa82f8cb6_14 (xs : List Item) :
    check_793aa82f8cb6_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_793aa82f8cb6_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_793aa82f8cb6_14 (List.replicate 4 .yes) = .clear := by decide
example : check_793aa82f8cb6_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_793aa82f8cb6_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《甘肃省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7e384119b7
原文
第十九条　现制现售饮用水生产经营者应当遵守下列规定：
（一）建立健全现制现售饮用水卫生管理制度，配备专（兼）职人员负责日常卫生管理工作；
（二）现制现售饮用水自动售水机（以下简称自动售水机）取得涉水产品卫生许可批准文件；
（三）自动售水机周边环境干净整洁、卫生良好，并远离污染源，所在区域安装视频监控设备；
（四）自动售水机与生活饮用水管道连接处安装止回装置，定期对自动售水机的运行工况进行自查，每半年至少对出水水质检验一次；
（五）根据原水水质和额定总净水量及时更换滤芯，出水水质经检验合格后方可供水。
分项义务 · 「现制现售饮用水生产经营者应当遵守下列规定：」
-/
def check_793aa82f8cb6_19 := review .obligation 5
theorem rule_793aa82f8cb6_19 (xs : List Item) :
    check_793aa82f8cb6_19 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_793aa82f8cb6_19 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_793aa82f8cb6_19 (List.replicate 5 .yes) = .clear := by decide
example : check_793aa82f8cb6_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_793aa82f8cb6_19 (List.replicate 4 .no) = .wrongCount := by decide

/- 《甘肃省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7e384119b7
原文
第二十六条　供水单位、现制现售饮用水生产经营者应当建立卫生管理档案，并根据实际情况实行动态管理。卫生管理档案应当包括下列内容：
（一）卫生许可证、卫生管理制度、生活饮用水突发安全事件应急方案或者措施；
（二）卫生管理机构、人员情况；
（三）供水设施、设备示意图，供水设施、设备的清洗消毒情况；
（四）水质检验、公示情况；
（五）涉水产品卫生许可批准文件索取、查验情况；
（六）从业人员健康体检和卫生知识培训情况；
（七）其他需要存档的资料。
分项义务 · 「卫生管理档案应当包括下列内容：」
-/
def check_793aa82f8cb6_26 := review .obligation 7
theorem rule_793aa82f8cb6_26 (xs : List Item) :
    check_793aa82f8cb6_26 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_793aa82f8cb6_26 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_793aa82f8cb6_26 (List.replicate 7 .yes) = .clear := by decide
example : check_793aa82f8cb6_26 (List.replicate 7 .unknown) = .pending := by decide
example : check_793aa82f8cb6_26 (List.replicate 6 .no) = .wrongCount := by decide

/- 《甘肃省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3cdad100b86
原文
第二条　本省行政区域内电信设施的规划、建设、保护及其监督管理等活动，适用本条例。
本条例所称电信设施，是指为社会公众提供电信服务并实现电信功能的电信设备、电信线路、电信配套设施，以及国家电信管理部门认定的其他电信设施设备。
法律、行政法规对电信设施建设和保护已有规定的，依照其规定执行。
地域和事项 · 「本省行政区域内电信设施的规划、建设、保护及其监督管理等活动，适用本条例。」
-/
def domain_2b94c47f8c63_2 : Domain := ⟨"甘肃省", "", "电信设施的规划、建设、保护及其监督管理等活动", false⟩
def check_2b94c47f8c63_2 := route domain_2b94c47f8c63_2
theorem rule_2b94c47f8c63_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2b94c47f8c63_2 p c fact other = .included ↔ territory domain_2b94c47f8c63_2 p c ∧
    fact domain_2b94c47f8c63_2.subject = .yes ∧ (domain_2b94c47f8c63_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2b94c47f8c63_2 p c fact other
example : check_2b94c47f8c63_2 "甘肃省" "" (fun _ => .yes) .no = .included := by decide
example : check_2b94c47f8c63_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2b94c47f8c63_2 "甘肃省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《甘肃省电网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a19cb7dd1465
原文
第二十八条　任何单位或者个人不得从事下列危害电网设施建设的行为：
（一）非法侵占电网设施建设项目依法征收的土地；
（二）涂改、移动、损害、拔除电网设施建设的测量标桩和标记；
（三）破坏、封堵施工道路，截断施工水源、电源或者通讯网络等；
（四）破坏在建电网设施；
（五）法律、法规规定的其他危害电网设施建设的行为。
分项禁止 · 「任何单位或者个人不得从事下列危害电网设施建设的行为：」
-/
def check_24a561237054_28 := review .prohibition 5
theorem rule_24a561237054_28 (xs : List Item) :
    check_24a561237054_28 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_24a561237054_28 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_24a561237054_28 (List.replicate 5 .no) = .clear := by decide
example : check_24a561237054_28 (List.replicate 5 .unknown) = .pending := by decide
example : check_24a561237054_28 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《甘肃省电网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a19cb7dd1465
原文
第三十四条　任何单位或者个人不得从事下列危害变电设施的行为：
（一）闯入变电站内扰乱生产和工作秩序，移动、损害标志物；
（二）危及输水、输油、供热、排灰等管道（沟）的安全运行；
（三）影响专用铁路、公路、桥梁、码头的使用；
（四）在用于水力发电的水库内，进入距水工建筑物三百米区域内炸鱼、捕鱼、游泳、划船及其他可能危及水工建筑物安全的行为；
（五）法律、行政法规规定的其他危害变电设施的行为。
分项禁止 · 「任何单位或者个人不得从事下列危害变电设施的行为：」
-/
def check_24a561237054_34 := review .prohibition 5
theorem rule_24a561237054_34 (xs : List Item) :
    check_24a561237054_34 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_24a561237054_34 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_24a561237054_34 (List.replicate 5 .no) = .clear := by decide
example : check_24a561237054_34 (List.replicate 5 .unknown) = .pending := by decide
example : check_24a561237054_34 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《甘肃省电网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a19cb7dd1465
原文
第三十六条　任何单位或者个人在架空电力线路保护区内，应当遵守下列规定：
（一）不得堆放谷物、草料、垃圾、矿渣、易燃物、易爆物及其他影响安全供电的物品；
（二）不得烧窑、烧荒或者焚烧垃圾等；
（三）不得新建、改建、扩建危及电力设施安全的建筑物、构筑物；
（四）不得种植可能危及电力设施安全的高杆植物；
（五）不得垂钓、燃放烟花爆竹或者制作、存放、悬挂气球等易漂浮的物体；
（六）不得实施其他可能危害架空电力线路设施的行为。
分项义务 · 「任何单位或者个人在架空电力线路保护区内，应当遵守下列规定：」
-/
def check_24a561237054_36 := review .obligation 6
theorem rule_24a561237054_36 (xs : List Item) :
    check_24a561237054_36 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_24a561237054_36 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_24a561237054_36 (List.replicate 6 .yes) = .clear := by decide
example : check_24a561237054_36 (List.replicate 6 .unknown) = .pending := by decide
example : check_24a561237054_36 (List.replicate 5 .no) = .wrongCount := by decide

end LocalLaw.Supplement
