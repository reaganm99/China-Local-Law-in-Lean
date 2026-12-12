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

/- 《清远市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab5f60c73570
原文
第二条　本市行政区域内传统村落的保护和利用，适用本条例。
本条例所称传统村落，是指形成较早，拥有较丰富的物质形态和非物质形态文化遗产，具有较高历史、文化、科学、艺术、社会、经济、生态等价值，能较完整体现传统风貌或者地域文化特色，并列入中国传统村落、广东省传统村落或者清远市传统村落名录的行政村或者自然村。
传统村落保护范围内涉及文物、非物质文化遗产、历史文化名城名镇名村、历史建筑、古树名木保护、地名文化遗产的，依照相关法律、法规的规定执行。
地域和事项 · 「本市行政区域内传统村落的保护和利用，适用本条例。」
-/
def domain_67f62a34b363_2 : Domain := ⟨"广东省", "清远市", "传统村落的保护和利用", false⟩
def check_67f62a34b363_2 := route domain_67f62a34b363_2
theorem rule_67f62a34b363_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_67f62a34b363_2 p c fact other = .included ↔ territory domain_67f62a34b363_2 p c ∧
    fact domain_67f62a34b363_2.subject = .yes ∧ (domain_67f62a34b363_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_67f62a34b363_2 p c fact other
example : check_67f62a34b363_2 "广东省" "清远市" (fun _ => .yes) .no = .included := by decide
example : check_67f62a34b363_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_67f62a34b363_2 "广东省" "清远市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文
第二条　本条例适用于本市行政区域内住宅小区物业管理活动。
本条例所称住宅小区，是指按照城镇统一规划，建设达到一定规模，基础设施配套比较齐全，已建成或者部分建成并投入使用的相对封闭、独立的住宅群体或者住宅区域。
实施物业管理的其他住宅和非住宅区域可以参照本条例执行。
地域和事项 · 「本条例适用于本市行政区域内住宅小区物业管理活动。」
-/
def domain_5f4a28452e50_2 : Domain := ⟨"广东省", "清远市", "住宅小区物业管理活动", false⟩
def check_5f4a28452e50_2 := route domain_5f4a28452e50_2
theorem rule_5f4a28452e50_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5f4a28452e50_2 p c fact other = .included ↔ territory domain_5f4a28452e50_2 p c ∧
    fact domain_5f4a28452e50_2.subject = .yes ∧ (domain_5f4a28452e50_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5f4a28452e50_2 p c fact other
example : check_5f4a28452e50_2 "广东省" "清远市" (fun _ => .yes) .no = .included := by decide
example : check_5f4a28452e50_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5f4a28452e50_2 "广东省" "清远市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文
第五条　市人民政府房地产行政主管部门负责本行政区域内住宅小区物业管理活动的指导、监督和管理，履行下列职责：
（一）监督和指导县级人民政府房地产行政主管部门贯彻执行相关法律法规和政府相关规定；
（二）拟定或者制定本市物业管理相关配套政策并组织实施；
（三）建立和维护本市物业管理信息平台，制定物业服务人管理信用制度，建立物业服务人信用等级评定体系；
（四）提供管理规约、临时管理规约、业主大会议事规则、物业服务合同、前期物业服务合同等示范文本；
（五）指导和协调物业使用和维护的监督管理、物业专项维修资金管理等工作；
（六）法律法规规定的其他职责。
分项义务 · 「市人民政府房地产行政主管部门负责本行政区域内住宅小区物业管理活动的指导、监督和管理，履行下列职责：」
-/
def check_5f4a28452e50_5 := review .obligation 6
theorem rule_5f4a28452e50_5 (xs : List Item) :
    check_5f4a28452e50_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5f4a28452e50_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5f4a28452e50_5 (List.replicate 6 .yes) = .clear := by decide
example : check_5f4a28452e50_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_5f4a28452e50_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文
第六条　县级人民政府房地产行政主管部门负责本行政区域内住宅小区物业管理活动的指导、监督和管理，履行下列职责：
（一）负责物业服务人和从业人员的监督管理；
（二）负责共有物业使用和维护的监督管理；
（三）指导街道办事处或者乡镇人民政府开展住宅小区物业管理活动监督管理工作；
（四）监督和指导前期物业服务招标投标、物业承接查验、物业专项维修资金使用等物业管理活动；
（五）办理业主委员会、物业管理区域、前期物业服务申请招标、前期物业服务中标、前期物业服务合同、物业服务合同、物业承接查验等备案；
（六）按照工作职责处理在物业管理活动中的投诉；
（七）协助市、县级人民政府相关行政管理部门做好物业管理区域的有关工作；
（八）法律法规规定的其他职责。
分项义务 · 「县级人民政府房地产行政主管部门负责本行政区域内住宅小区物业管理活动的指导、监督和管理，履行下列职责：」
-/
def check_5f4a28452e50_6 := review .obligation 8
theorem rule_5f4a28452e50_6 (xs : List Item) :
    check_5f4a28452e50_6 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_5f4a28452e50_6 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_5f4a28452e50_6 (List.replicate 8 .yes) = .clear := by decide
example : check_5f4a28452e50_6 (List.replicate 8 .unknown) = .pending := by decide
example : check_5f4a28452e50_6 (List.replicate 7 .no) = .wrongCount := by decide

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文
第八条　街道办事处或者乡镇人民政府应当加强对本行政区域内住宅小区物业管理活动的指导、协助和监督，履行下列职责：
（一）将住宅小区物业管理纳入本市"网格化+信息化""网格员+信息员"基层社会治理体系；
（二）为业主大会、业主委员会、物业管理委员会提供业务指导和协助，依法依规监督业主委员会、物业管理委员会和物业服务人履行职责；
（三）指导和监督业主委员会成立换届选举小组；
（四）组织未能选举产生业主委员会或者业主委员会未能按时完成换届的住宅小区设立物业管理委员会；
（五）办理业主委员会备案；
（六）监督公共收益收支公开情况；
（七）指导和监督物业服务招标投标活动；
（八）协助市、县级人民政府相关行政管理部门做好物业管理区域的有关工作；
（九）根据需要设立物业纠纷人民调解委员会，调解物业管理活动纠纷；
（十）协调处理住宅物业消防安全管理问题；
（十一）法律法规规定的其他职责。
分项义务 · 「街道办事处或者乡镇人民政府应当加强对本行政区域内住宅小区物业管理活动的指导、协助和监督，履行下列职责：」
-/
def check_5f4a28452e50_8 := review .obligation 11
theorem rule_5f4a28452e50_8 (xs : List Item) :
    check_5f4a28452e50_8 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_5f4a28452e50_8 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_5f4a28452e50_8 (List.replicate 11 .yes) = .clear := by decide
example : check_5f4a28452e50_8 (List.replicate 11 .unknown) = .pending := by decide
example : check_5f4a28452e50_8 (List.replicate 10 .no) = .wrongCount := by decide

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文
第九条　居民委员会或者村民委员会应当加强本社区或者行政村内住宅小区物业管理活动的指导、协助和监督，履行下列职责：
（一）指导业主大会和业主委员会依法开展活动；
（二）协助业主召开业主大会、选举业主委员会；
（三）指导业主委员会换届选举和届中补选工作；
（四）调解物业管理纠纷；
（五）协助、配合街道办事处或者乡镇人民政府以及市、县级人民政府有关行政管理部门做好物业管理区域的有关工作；
（六）法律法规规定的其他职责。
分项义务 · 「居民委员会或者村民委员会应当加强本社区或者行政村内住宅小区物业管理活动的指导、协助和监督，履行下列职责：」
-/
def check_5f4a28452e50_9 := review .obligation 6
theorem rule_5f4a28452e50_9 (xs : List Item) :
    check_5f4a28452e50_9 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5f4a28452e50_9 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5f4a28452e50_9 (List.replicate 6 .yes) = .clear := by decide
example : check_5f4a28452e50_9 (List.replicate 6 .unknown) = .pending := by decide
example : check_5f4a28452e50_9 (List.replicate 5 .no) = .wrongCount := by decide

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文
第十条　物业管理行业协会履行下列职责：
（一）加强行业自律管理，保障物业服务人依法执业，维护行业合法权益；
（二）编制物业服务标准，总结、交流物业服务工作经验，推广先进物业服务技术；
（三）建立行业规范，规范从业人员行为，维护市场秩序和公平竞争；
（四）监测并定期公布物业服务成本信息和计价规则；
（五）组织行业业务培训和职业道德、从业纪律教育；
（六）组织物业服务项目评优工作；
（七）接受政府有关行政管理部门、街道办事处、乡镇人民政府、居民委员会或者村民委员会的委托，提供物业相关专业服务工作；
（八）对物业服务人违反法律法规和行业规范的行为给予行业处分；
（九）法律法规规定的其他职责。
分项义务 · 「物业管理行业协会履行下列职责：」
-/
def check_5f4a28452e50_10 := review .obligation 9
theorem rule_5f4a28452e50_10 (xs : List Item) :
    check_5f4a28452e50_10 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_5f4a28452e50_10 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_5f4a28452e50_10 (List.replicate 9 .yes) = .clear := by decide
example : check_5f4a28452e50_10 (List.replicate 9 .unknown) = .pending := by decide
example : check_5f4a28452e50_10 (List.replicate 8 .no) = .wrongCount := by decide

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文
第十八条　业主委员会是业主大会的执行机构，履行下列 职责：
（一）依照管理规约或者业主大会决定对公共收益的收支情况进行管理，可以依照有关规定以业主委员会名义开立银行账户；
（二）制定重大维修工程方案和紧急维修方案，并监督方案的实施；
（三）监督物业管理区域物业共用部位、共用设施设备的使用；
（四）督促物业服务人制定并实施突发事件应急预案；
（五）组织和监督物业专项维修资金的筹集和使用；
（六）制定档案和印章管理制度，制作和保管会议记录、共有物业档案、会计凭证、会计账簿、财务报表等有关文件及印鉴，并建立相关档案；
（七）协助调解物业管理纠纷；
（八）法律法规规定或者业主大会授予的其他职责。
业主委员会不依法履行职责，严重损害业主权益，经百分之二十以上的业主提议召开业主大会临时会议重新选举业主委员会或者更换业主委员会成员的，街道办事处或者乡镇人民政府应当协调组织召开。
分项义务 · 「业主委员会是业主大会的执行机构，履行下列职责：」
-/
def check_5f4a28452e50_18 := review .obligation 8
theorem rule_5f4a28452e50_18 (xs : List Item) :
    check_5f4a28452e50_18 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_5f4a28452e50_18 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_5f4a28452e50_18 (List.replicate 8 .yes) = .clear := by decide
example : check_5f4a28452e50_18 (List.replicate 8 .unknown) = .pending := by decide
example : check_5f4a28452e50_18 (List.replicate 7 .no) = .wrongCount := by decide

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文
第二十二条　业主委员会委员、候补委员应当遵守法律法规和管理规约，签订履职承诺书，不得有下列行为：
（一）阻挠、妨碍业主大会行使职权或者拒不执行业主大会决定；
（二）弄虚作假，隐瞒事实真相，伪造或者指使他人伪造选票、表决票、业主签名或者书面委托书；
（三）转移、隐匿、篡改、毁弃或者拒绝、拖延提供物业管理有关文件、资料；
（四）违规使用业主委员会印章；
（五）违反业主大会议事规则或者未经业主大会授权与物业服务人签订、修改物业服务合同；
（六）拒不执行行政机关关于业主委员会的整改要求或者人民法院有关裁判；
（七）本人及其近亲属在为本物业管理区域提供物业服务的企业及其下属单位任职；
（八）违反法律法规、损害业主共同利益或者可能影响其公正履行职责的其他行为。
业主委员会委员违反前款规定的，经业主委员会会议决定中止其委员职务，并提请业主大会会议决定终止其委员职务。
分项禁止 · 「业主委员会委员、候补委员应当遵守法律法规和管理规约，签订履职承诺书，不得有下列行为：」
-/
def check_5f4a28452e50_22 := review .prohibition 8
theorem rule_5f4a28452e50_22 (xs : List Item) :
    check_5f4a28452e50_22 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_5f4a28452e50_22 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_5f4a28452e50_22 (List.replicate 8 .no) = .clear := by decide
example : check_5f4a28452e50_22 (List.replicate 8 .unknown) = .pending := by decide
example : check_5f4a28452e50_22 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文
第二十六条　有下列情形之一的，经业主总人数百分之十以上的业主申请，街道办事处或者乡镇人民政府应当自收到业主申请之日起六个月内组织成立物业管理委员会：
（一）没有成立业主大会的；
（二）业主大会成立后，未能选举产生业主委员会，经物业所在地街道办事处或者乡镇人民政府组织、指导后仍不能选举产生业主委员会，或者业主委员会任期届满未能选举产生新一届业主委员会的。
街道办事处或者乡镇人民政府应当将物业管理委员会成员的基本情况向全体业主公示十五日。业主在公示期间对物业管理委员会成员名单有异议的，应当以书面形式实名向街道办事处或者乡镇人民政府提出。公示期满无异议或者异议不成立的，物业管理委员会成立。
列举情形之一 · 「有下列情形之一的，经业主总人数百分之十以上的业主申请，街道办事处或者乡镇人民政府应当自收到业主申请之日起六个月内组织成立物业管理委员会：」
-/
def check_5f4a28452e50_26 := review .alternative 2
theorem rule_5f4a28452e50_26 (xs : List Item) :
    check_5f4a28452e50_26 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_5f4a28452e50_26 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_5f4a28452e50_26 (List.replicate 2 .no) = .clear := by decide
example : check_5f4a28452e50_26 (List.replicate 2 .unknown) = .pending := by decide
example : check_5f4a28452e50_26 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文
第四十七条　在住宅小区物业管理区域饲养动物应当遵守下列规定：
（一）即时清除动物在公共场所排泄的粪便；
（二）携带犬只外出时用长度两米以下的犬绳牵领并佩戴口嚼或者嘴套等防护器具，或者装入笼内；
（三）在人多拥挤场合和电梯内怀抱犬只或者收紧犬绳，贴身携带犬只；
（四）不得干扰他人正常生活，或者放任动物恐吓攻击他人；
（五）法律法规或者管理规约规定的其他行为。
分项义务 · 「在住宅小区物业管理区域饲养动物应当遵守下列规定：」
-/
def check_5f4a28452e50_47 := review .obligation 5
theorem rule_5f4a28452e50_47 (xs : List Item) :
    check_5f4a28452e50_47 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_5f4a28452e50_47 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_5f4a28452e50_47 (List.replicate 5 .yes) = .clear := by decide
example : check_5f4a28452e50_47 (List.replicate 5 .unknown) = .pending := by decide
example : check_5f4a28452e50_47 (List.replicate 4 .no) = .wrongCount := by decide

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文
第四十九条　物业服务人及其工作人员在住宅小区物业管理区域开展装饰装修活动中不得有下列行为：
（一）指派装饰装修企业；
（二）强行推销装饰装修材料；
（三）索取不正当利益；
（四）无正当理由以断水、断电等方式阻止装饰装修施工；
（五）无正当理由阻止装饰装修企业人员和材料进出物业管理区域；
（六）强行提供搬运或者清运服务；
（七）法律法规规定的其他禁止行为。
禁止业主或者物业使用人在住宅小区室内装饰装修活动中增设封闭式或者妨碍消防逃生的防盗网或者玻璃窗。
分项禁止 · 「物业服务人及其工作人员在住宅小区物业管理区域开展装饰装修活动中不得有下列行为：」
-/
def check_5f4a28452e50_49 := review .prohibition 7
theorem rule_5f4a28452e50_49 (xs : List Item) :
    check_5f4a28452e50_49 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_5f4a28452e50_49 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_5f4a28452e50_49 (List.replicate 7 .no) = .clear := by decide
example : check_5f4a28452e50_49 (List.replicate 7 .unknown) = .pending := by decide
example : check_5f4a28452e50_49 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文
第五十一条　电动自行车、电动摩托车、电动三轮车的所有人、使用人在物业管理区域不得有下列行为：
（一）违规私拉电线、电缆为上述车辆及其电池充电；
（二）携带上述车辆及其电池进入电梯轿厢；
（三）在住宅小区建筑物的公共门厅、疏散通道、安全出口、楼梯间以及不符合消防安全条件的室内场所停放上述车辆或者为上述车辆及其电池充电；
（四）法律法规规定的其他禁止行为。
物业服务人、业主委员会或者物业管理委员会发现上述违法行为时，应当及时劝阻和制止；对不听劝阻、制止的，应当及时报告公安机关或者街道办事处、乡镇人民政府，接到报告的机关应当及时依法处理。
分项禁止 · 「电动自行车、电动摩托车、电动三轮车的所有人、使用人在物业管理区域不得有下列行为：」
-/
def check_5f4a28452e50_51 := review .prohibition 4
theorem rule_5f4a28452e50_51 (xs : List Item) :
    check_5f4a28452e50_51 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_5f4a28452e50_51 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_5f4a28452e50_51 (List.replicate 4 .no) = .clear := by decide
example : check_5f4a28452e50_51 (List.replicate 4 .unknown) = .pending := by decide
example : check_5f4a28452e50_51 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《清远市促进英德红茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda680f6945ce
原文
第二条　在本市行政区域内从事茶树种植与茶叶加工、品牌建设、产业扶持、文化传承、科技创新等英德红茶产业发展的相关活动，适用本条例。
地域和事项 · 「在本市行政区域内从事茶树种植与茶叶加工、品牌建设、产业扶持、文化传承、科技创新等英德红茶产业发展的相关活动，适用本条例。」
-/
def domain_91177504fb57_2 : Domain := ⟨"广东省", "清远市", "从事茶树种植与茶叶加工、品牌建设、产业扶持、文化传承、科技创新等英德红茶产业发展的相关活动", false⟩
def check_91177504fb57_2 := route domain_91177504fb57_2
theorem rule_91177504fb57_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_91177504fb57_2 p c fact other = .included ↔ territory domain_91177504fb57_2 p c ∧
    fact domain_91177504fb57_2.subject = .yes ∧ (domain_91177504fb57_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_91177504fb57_2 p c fact other
example : check_91177504fb57_2 "广东省" "清远市" (fun _ => .yes) .no = .included := by decide
example : check_91177504fb57_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_91177504fb57_2 "广东省" "清远市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《清远市城乡基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f93c0c63050d
原文
第二条　本条例适用于本市行政区域内的城乡基层网格化服务管理及其相关活动。
本条例所称网格，是指在城乡社区、行政村及其他特定空间区划之内划分的基层综合服务管理单元。
本条例所称城乡基层网格化服务管理，是指以实现基层社会治理的精细化和精准化为目标，在网格内整合各方面力量，配备服务管理人员，综合运用数字化、信息化等手段，提供服务和进行管理的活动。
地域和事项 · 「本条例适用于本市行政区域内的城乡基层网格化服务管理及其相关活动。」
-/
def domain_8b3dcc4daedd_2 : Domain := ⟨"广东省", "清远市", "的城乡基层网格化服务管理及其相关活动", false⟩
def check_8b3dcc4daedd_2 := route domain_8b3dcc4daedd_2
theorem rule_8b3dcc4daedd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8b3dcc4daedd_2 p c fact other = .included ↔ territory domain_8b3dcc4daedd_2 p c ∧
    fact domain_8b3dcc4daedd_2.subject = .yes ∧ (domain_8b3dcc4daedd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8b3dcc4daedd_2 p c fact other
example : check_8b3dcc4daedd_2 "广东省" "清远市" (fun _ => .yes) .no = .included := by decide
example : check_8b3dcc4daedd_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8b3dcc4daedd_2 "广东省" "清远市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《清远市城乡建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444e259f87668
原文
第二条　本条例适用于本市行政区域内城乡建筑垃圾的产生、收集、贮存、运输、利用、处置及相关监督管理等活动。
本条例所称建筑垃圾，是指建设单位、施工单位新建、改建、扩建和拆除各类建筑物、构筑物、管网等，以及单位和个人装饰装修房屋过程中产生的弃土、弃料和其他固体废物。
建筑垃圾中属于危险废物的，依照相关法律、法规的规定处理。
地域和事项 · 「本条例适用于本市行政区域内城乡建筑垃圾的产生、收集、贮存、运输、利用、处置及相关监督管理等活动。」
-/
def domain_2fe13f818a82_2 : Domain := ⟨"广东省", "清远市", "城乡建筑垃圾的产生、收集、贮存、运输、利用、处置及相关监督管理等活动", false⟩
def check_2fe13f818a82_2 := route domain_2fe13f818a82_2
theorem rule_2fe13f818a82_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2fe13f818a82_2 p c fact other = .included ↔ territory domain_2fe13f818a82_2 p c ∧
    fact domain_2fe13f818a82_2.subject = .yes ∧ (domain_2fe13f818a82_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2fe13f818a82_2 p c fact other
example : check_2fe13f818a82_2 "广东省" "清远市" (fun _ => .yes) .no = .included := by decide
example : check_2fe13f818a82_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2fe13f818a82_2 "广东省" "清远市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《清远市城乡建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444e259f87668
原文
第十二条　产生装修垃圾的单位和个人应当履行下列义务：
（一）装饰装修前将装修时间、地点、规模等信息告知物业服务人或者村（居）民委员会；
（二）将装修垃圾中的有害垃圾投放至指定地点，不得将装修垃圾混入生活垃圾暂存、收运；
（三）自行处理装修垃圾的，委托经依法核准的运输单位及时清运；
（四）法律、法规规定的其他义务。
分项义务 · 「产生装修垃圾的单位和个人应当履行下列义务：」
-/
def check_2fe13f818a82_12 := review .obligation 4
theorem rule_2fe13f818a82_12 (xs : List Item) :
    check_2fe13f818a82_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_2fe13f818a82_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_2fe13f818a82_12 (List.replicate 4 .yes) = .clear := by decide
example : check_2fe13f818a82_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_2fe13f818a82_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《清远市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be020481b3222
原文
第四十三条　城市公共水域的容貌应当符合下列要求：
（一）水面应当保持清洁，无垃圾、粪便、动物尸体、塑料以及水生植物等漂浮废物；
（二）水体无发绿、发黑、发臭等现象；
（三）水面漂浮物拦截装置、护坡、护栏、涵闸、泵站等设施外观应当美观，亲水平台等休闲设施应当整洁完好，与周围环境相协调；
（四）重点地区临河驳岸的排水口应当设置在隐蔽处或者采取措施遮挡，保持驳岸立面美观整洁；
（五）船只应当在划定的水域有序停泊，保持外观容貌整洁。
分项义务 · 「城市公共水域的容貌应当符合下列要求：」
-/
def check_e48ce5b602c7_43 := review .obligation 5
theorem rule_e48ce5b602c7_43 (xs : List Item) :
    check_e48ce5b602c7_43 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_e48ce5b602c7_43 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_e48ce5b602c7_43 (List.replicate 5 .yes) = .clear := by decide
example : check_e48ce5b602c7_43 (List.replicate 5 .unknown) = .pending := by decide
example : check_e48ce5b602c7_43 (List.replicate 4 .no) = .wrongCount := by decide

/- 《清远市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a36c64b6703de
原文
第十七条　分类收集的生活垃圾应当按照有关规定和技术标准分类处理。
生活垃圾处理单位除遵守《广东省城乡生活垃圾管理条例》的规定外，还应当遵守下列规定：
（一）编制运行维护与安全的操作规程；
（二）实行信息化管理，建立生活垃圾处理台账，实时记录接收、处理生活垃圾的来源、种类、数量、运输单位等相关信息，报送至所在地县（市、区）人民政府城市生活垃圾管理主管部门；
（三）建立环境信息公开制度，向社会公开生活垃圾处理设施运行情况和污染物排放数据，接受社会监督；
（四）设置安全警示标志，对作业人员进行技术培训和安全教育；
（五）国家和省的有关规定。
分项义务 · 「生活垃圾处理单位除遵守《广东省城乡生活垃圾管理条例》的规定外，还应当遵守下列规定：」
-/
def check_6192db53dcf2_17 := review .obligation 5
theorem rule_6192db53dcf2_17 (xs : List Item) :
    check_6192db53dcf2_17 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_6192db53dcf2_17 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_6192db53dcf2_17 (List.replicate 5 .yes) = .clear := by decide
example : check_6192db53dcf2_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_6192db53dcf2_17 (List.replicate 4 .no) = .wrongCount := by decide

/- 《清远市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a36c64b6703de
原文
第二十条　生活垃圾中转站等垃圾转运设施管理单位应当遵守下列规定：
（一）保持通风、除尘、除臭设施设备完好；
（二）及时清理作业场地，保持生活垃圾转运设施和周边环境干净整洁；
（三）设置消毒、杀虫、杀鼠等装置，并定期消杀；
（四）设置交通指示、烟火管制指示等安全标志；
（五）法律、法规以及行业技术规范规定的其他事项。
分项义务 · 「生活垃圾中转站等垃圾转运设施管理单位应当遵守下列规定：」
-/
def check_6192db53dcf2_20 := review .obligation 5
theorem rule_6192db53dcf2_20 (xs : List Item) :
    check_6192db53dcf2_20 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_6192db53dcf2_20 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_6192db53dcf2_20 (List.replicate 5 .yes) = .clear := by decide
example : check_6192db53dcf2_20 (List.replicate 5 .unknown) = .pending := by decide
example : check_6192db53dcf2_20 (List.replicate 4 .no) = .wrongCount := by decide

/- 《清远市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f4153a451afa
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_d5f9d5512713_2 : Domain := ⟨"广东省", "清远市", "的文明行为促进工作", false⟩
def check_d5f9d5512713_2 := route domain_d5f9d5512713_2
theorem rule_d5f9d5512713_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d5f9d5512713_2 p c fact other = .included ↔ territory domain_d5f9d5512713_2 p c ∧
    fact domain_d5f9d5512713_2.subject = .yes ∧ (domain_d5f9d5512713_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d5f9d5512713_2 p c fact other
example : check_d5f9d5512713_2 "广东省" "清远市" (fun _ => .yes) .no = .included := by decide
example : check_d5f9d5512713_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d5f9d5512713_2 "广东省" "清远市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《清远市耕地利用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6e2c98f386c
原文
第二条　本条例适用于本市行政区域内耕地利用促进相关活动。
地域和事项 · 「本条例适用于本市行政区域内耕地利用促进相关活动。」
-/
def domain_c8a1bde6f8be_2 : Domain := ⟨"广东省", "清远市", "耕地利用促进相关活动", false⟩
def check_c8a1bde6f8be_2 := route domain_c8a1bde6f8be_2
theorem rule_c8a1bde6f8be_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c8a1bde6f8be_2 p c fact other = .included ↔ territory domain_c8a1bde6f8be_2 p c ∧
    fact domain_c8a1bde6f8be_2.subject = .yes ∧ (domain_c8a1bde6f8be_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c8a1bde6f8be_2 p c fact other
example : check_c8a1bde6f8be_2 "广东省" "清远市" (fun _ => .yes) .no = .included := by decide
example : check_c8a1bde6f8be_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c8a1bde6f8be_2 "广东省" "清远市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《清远市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa5ce823a3a
原文
第二条　本条例适用于本市行政区域内非物质文化遗产的调查、认定、保存、传承、传播、利用等保护活动以及相关管理工作。
地域和事项 · 「本条例适用于本市行政区域内非物质文化遗产的调查、认定、保存、传承、传播、利用等保护活动以及相关管理工作。」
-/
def domain_c8746c05a9b6_2 : Domain := ⟨"广东省", "清远市", "非物质文化遗产的调查、认定、保存、传承、传播、利用等保护活动以及相关管理工作", false⟩
def check_c8746c05a9b6_2 := route domain_c8746c05a9b6_2
theorem rule_c8746c05a9b6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c8746c05a9b6_2 p c fact other = .included ↔ territory domain_c8746c05a9b6_2 p c ∧
    fact domain_c8746c05a9b6_2.subject = .yes ∧ (domain_c8746c05a9b6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c8746c05a9b6_2 p c fact other
example : check_c8746c05a9b6_2 "广东省" "清远市" (fun _ => .yes) .no = .included := by decide
example : check_c8746c05a9b6_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c8746c05a9b6_2 "广东省" "清远市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《清远市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa5ce823a3a
原文
第十一条　非物质文化遗产代表性项目的保护单位应当履行下列职责：
（一）制定并实施代表性项目的保护措施、年度保护计划；
（二）开展项目调查、记录和建档工作，收集、整理、保存代表性项目的相关实物、资料；
（三）定期评估，及时向当地文化主管部门报告项目保护情况，积极配合相关部门对传承困难、存续状态受到威胁的代表性项目采取抢救性保护措施；
（四）开展代表性项目的社会传播、宣传、推广交流等工作；
（五）支持配合代表性项目的代表性传承人开展传承工作，并提供必要条件；
（六）支持配合存续状态较好、具有生产性质、有一定消费群体和社会需求的代表性项目进行生产性保护；
（七）向当地文化主管部门报告年度工作情况和经费使用情况；
（八）法律、法规规定应当履行的其他职责。
分项义务 · 「非物质文化遗产代表性项目的保护单位应当履行下列职责：」
-/
def check_c8746c05a9b6_11 := review .obligation 8
theorem rule_c8746c05a9b6_11 (xs : List Item) :
    check_c8746c05a9b6_11 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_c8746c05a9b6_11 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_c8746c05a9b6_11 (List.replicate 8 .yes) = .clear := by decide
example : check_c8746c05a9b6_11 (List.replicate 8 .unknown) = .pending := by decide
example : check_c8746c05a9b6_11 (List.replicate 7 .no) = .wrongCount := by decide

/- 《清远市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa5ce823a3a
原文
第十五条　市级、县级非物质文化遗产代表性项目的代表性传承人具有下列情形之一的，分别由市、县（市、区）人民政府文化主管部门核实后取消其代表性传承人的资格：
（一）丧失中华人民共和国国籍的；
（二）本人申请不再担任代表性传承人的；
（三）采取弄虚作假等不正当手段取得相应资格的；
（四）无正当理由拒不履行义务，累计两次评估不合格的；
（五）违反法律、法规或者违背社会公德，造成重大不良社会影响的；
（六）有其他不适宜继续担任代表性传承人情形的。
市级、县级非物质文化遗产代表性项目的代表性传承人因年老、疾病而丧失传承能力，难以履行传承义务的，其代表性传承人资格、待遇保留至身故，市、县（市、区）人民政府文化主管部门可以新增认定该项目的代表性传承人。
列举情形之一 · 「市级、县级非物质文化遗产代表性项目的代表性传承人具有下列情形之一的，分别由市、县（市、区）人民政府文化主管部门核实后取消其代表性传承人的资格：」
-/
def check_c8746c05a9b6_15 := review .alternative 6
theorem rule_c8746c05a9b6_15 (xs : List Item) :
    check_c8746c05a9b6_15 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_c8746c05a9b6_15 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_c8746c05a9b6_15 (List.replicate 6 .no) = .clear := by decide
example : check_c8746c05a9b6_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_c8746c05a9b6_15 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《清远市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be01b560d3210
原文
第二十一条　在分散式饮用水源地保护范围内，禁止下列行为：
（一）新建、扩建对水源有污染危害的建设项目，改建和技术改造项目扩大污染物排放量；
（二）设置饲料场、肥料堆积场、屠宰场、有毒有害化学物品仓库、公共厕所；
（三）建设畜禽养殖场、养殖小区或者放养畜禽；
（四）设置排污口或者向水域直接排放污水；
（五）非法采矿、非法采砂；
（六）堆积垃圾、工业废渣和其他废弃物；
（七）使用含磷洗涤剂、化肥、剧毒或者高残留农药；
（八）滥用抗生素、激素类化学药品或者使用冰鲜杂鱼虾饲料进行水产养殖；
（九）建立墓地或者掩埋动物尸体；
（十）清洗装贮过有毒有害物品的容器；
（十一）采用炼山、全垦等方式更新造林；
（十二）破坏生态公益林或者与水源保护相关的植被；
（十三）其他可能污染饮用水源水质的行为。
违反前款规定的，当地村（居）民委员会有权要求其立即停止违法行为，消除危害，并可以向当地人民政府生态环境主管部门报告。生态环境主管部门接到报告或者发现违反前款规定的行为，应当及时采取措施予以制止。
分项禁止 · 「在分散式饮用水源地保护范围内，禁止下列行为：」
-/
def check_7cddae4f5473_21 := review .prohibition 13
theorem rule_7cddae4f5473_21 (xs : List Item) :
    check_7cddae4f5473_21 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_7cddae4f5473_21 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_7cddae4f5473_21 (List.replicate 13 .no) = .clear := by decide
example : check_7cddae4f5473_21 (List.replicate 13 .unknown) = .pending := by decide
example : check_7cddae4f5473_21 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《清远市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be01b560d3210
原文
第二十二条　饮用水地下水源各级保护区及准保护区内应当遵守下列规定：
（一）禁止利用渗坑、渗井、裂隙、溶洞以及其他不正当的方式排放污水和其它有害废弃物；
（二）禁止利用透水层孔隙、裂隙、溶洞以及废弃矿坑储存放射性物品、有毒化学品、农药等；
（三）任何单位和个人进行开发建设、生产经营和其他活动，应当采取有效措施，防止污染地下水源。
分项义务 · 「饮用水地下水源各级保护区及准保护区内应当遵守下列规定：」
-/
def check_7cddae4f5473_22 := review .obligation 3
theorem rule_7cddae4f5473_22 (xs : List Item) :
    check_7cddae4f5473_22 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_7cddae4f5473_22 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_7cddae4f5473_22 (List.replicate 3 .yes) = .clear := by decide
example : check_7cddae4f5473_22 (List.replicate 3 .unknown) = .pending := by decide
example : check_7cddae4f5473_22 (List.replicate 2 .no) = .wrongCount := by decide

end LocalLaw.Supplement
