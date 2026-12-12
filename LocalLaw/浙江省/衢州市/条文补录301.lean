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

/- 《衢州市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533c107717cb9
原文
第二条　本条例适用于本市行政区域内人大代表联络站的建设、活动、保障及相关管理工作。
本条例所称人大代表联络站，是指市、县（市、区）人大常委会为人大代表联系人民群众和国家机关联系人大代表、人民群众建立的工作平台，是支持和保障人大代表在闭会期间依法履职的重要载体，是民情民意民智的汇集渠道。
人大代表联络站包括市人大代表联络总站、县（市、区）人大代表联络中心站和乡（镇）、街道、开发区（园区）人大代表联络站等。
地域和事项 · 「本条例适用于本市行政区域内人大代表联络站的建设、活动、保障及相关管理工作。」
-/
def domain_599152f2ac93_2 : Domain := ⟨"浙江省", "衢州市", "人大代表联络站的建设、活动、保障及相关管理工作", false⟩
def check_599152f2ac93_2 := route domain_599152f2ac93_2
theorem rule_599152f2ac93_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_599152f2ac93_2 p c fact other = .included ↔ territory domain_599152f2ac93_2 p c ∧
    fact domain_599152f2ac93_2.subject = .yes ∧ (domain_599152f2ac93_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_599152f2ac93_2 p c fact other
example : check_599152f2ac93_2 "浙江省" "衢州市" (fun _ => .yes) .no = .included := by decide
example : check_599152f2ac93_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_599152f2ac93_2 "浙江省" "衢州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《衢州市信安湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b09eca55da
原文
第五条　市人民政府有关部门在信安湖保护工作中依法履行下列职责：
（一）自然资源和规划主管部门负责信安湖保护规划的编制，建设项目规划审批工作；
（二）生态环境主管部门负责该水域的水生态环境保护统一监督管理、水质监测；
（三）水行政主管部门负责该水域的水资源、河道及其岸线的保护和监督管理工作；
（四）交通运输主管部门负责该水域的船舶（水上浮动设施）、码头、航道和水上交通安全等管理工作；
（五）住房和城乡建设主管部门负责组织建设管辖范围内的城镇污水集中处理设施及配套管网、污泥无害化处理处置设施，并加强监督管理工作；
（六）文化旅游主管部门负责旅游资源规划开发的协调指导、旅游宣传和旅游行业的监督管理工作；
（七）综合行政执法部门负责市容环境卫生违法行为的查处工作。
发展改革、农业农村、林业、体育、应急管理、卫生健康等有关部门和公安机关应当依照各自职责，做好信安湖保护的相关工作。
分项义务 · 「市人民政府有关部门在信安湖保护工作中依法履行下列职责：」
-/
def check_13b9d075f0b8_5 := review .obligation 7
theorem rule_13b9d075f0b8_5 (xs : List Item) :
    check_13b9d075f0b8_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_13b9d075f0b8_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_13b9d075f0b8_5 (List.replicate 7 .yes) = .clear := by decide
example : check_13b9d075f0b8_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_13b9d075f0b8_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《衢州市信安湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b09eca55da
原文
第十条　信安湖保护规划应当包括下列内容：
（一）规划目的、范围及期限；
（二）现状水域、陆域资源评价；
（三）水域生态与环境建设、生物多样性等保护方案；
（四）游赏和设施；
（五）相关规划协调；
（六）相关建设控制管理规定；
（七）近期规划实施及近期建设重点。
分项义务 · 「信安湖保护规划应当包括下列内容：」
-/
def check_13b9d075f0b8_10 := review .obligation 7
theorem rule_13b9d075f0b8_10 (xs : List Item) :
    check_13b9d075f0b8_10 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_13b9d075f0b8_10 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_13b9d075f0b8_10 (List.replicate 7 .yes) = .clear := by decide
example : check_13b9d075f0b8_10 (List.replicate 7 .unknown) = .pending := by decide
example : check_13b9d075f0b8_10 (List.replicate 6 .no) = .wrongCount := by decide

/- 《衢州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c9ea081c3b
原文
第十三条　重点管理区内，个人饲养犬只的，每一户籍且每一固定住所限养一只。
个人申请养犬登记应当符合下列条件：
（一）具有完全民事行为能力；
（二）具有本市户籍或者居住证；
（三）三年内无犬只被没收；
（四）所养犬只已接种狂犬病疫苗。
饲养的母犬繁殖幼犬的，养犬人应当在幼犬出生后三个月内，将超过限养数量的犬只自行处置或者送交犬只收容（留验）场所。
分项义务 · 「个人申请养犬登记应当符合下列条件：」
-/
def check_19c6fb9332c4_13 := review .obligation 4
theorem rule_19c6fb9332c4_13 (xs : List Item) :
    check_19c6fb9332c4_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_19c6fb9332c4_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_19c6fb9332c4_13 (List.replicate 4 .yes) = .clear := by decide
example : check_19c6fb9332c4_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_19c6fb9332c4_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《衢州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c9ea081c3b
原文
第十四条　重点管理区内，禁止单位饲养犬只，确因必要护卫的可以饲养一只。
单位申请养犬登记的，应当符合下列条件：
（一）能够独立承担民事责任；
（二）建有围墙（栏），配备犬笼、犬舍；
（三）所养犬只已接种狂犬病疫苗；
（四）设置明显的养犬标识；
（五）有专门人员管养犬只。
单位所在地在住宅小区内的，不得养犬。
分项义务 · 「单位申请养犬登记的，应当符合下列条件：」
-/
def check_19c6fb9332c4_14 := review .obligation 5
theorem rule_19c6fb9332c4_14 (xs : List Item) :
    check_19c6fb9332c4_14 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_19c6fb9332c4_14 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_19c6fb9332c4_14 (List.replicate 5 .yes) = .clear := by decide
example : check_19c6fb9332c4_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_19c6fb9332c4_14 (List.replicate 4 .no) = .wrongCount := by decide

/- 《衢州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c9ea081c3b
原文
第十九条　养犬人应当遵守下列规范：
（一）不得放任、驱使犬只恐吓、伤害他人；
（二）防止犬只吠叫干扰他人正常生活；
（三）不得放任犬只影响环境卫生、破坏公共设施、妨碍公共秩序；
（四）不得在公共绿地、楼道、房顶、地下空间等公共区域拴养、圈养犬只；
（五）对死亡犬只进行无害化处理，不得随意丢弃；
（六）不得遗弃、虐待或者虐杀犬只。
鼓励养犬人对饲养的犬只实施绝育。
分项义务 · 「养犬人应当遵守下列规范：」
-/
def check_19c6fb9332c4_19 := review .obligation 6
theorem rule_19c6fb9332c4_19 (xs : List Item) :
    check_19c6fb9332c4_19 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_19c6fb9332c4_19 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_19c6fb9332c4_19 (List.replicate 6 .yes) = .clear := by decide
example : check_19c6fb9332c4_19 (List.replicate 6 .unknown) = .pending := by decide
example : check_19c6fb9332c4_19 (List.replicate 5 .no) = .wrongCount := by decide

/- 《衢州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c9ea081c3b
原文
第二十一条　重点管理区内，携犬出户应当遵守下列规定：
（一）为犬只佩戴犬牌或者智能犬牌；
（二）为犬只束一点五米以内的犬链（绳），并由完全民事行为能力人牵领；
（三）主动避让他人；
（四）即时清除犬只粪便等排泄物；
（五）进入公共楼道、电梯等狭小公共空间，采取为犬只戴嘴套、怀抱或者装入犬笼、犬袋等安全措施。
允许携犬出户的时间由市综合行政执法部门会同相关部门制定并向社会公布。
分项义务 · 「重点管理区内，携犬出户应当遵守下列规定：」
-/
def check_19c6fb9332c4_21 := review .obligation 5
theorem rule_19c6fb9332c4_21 (xs : List Item) :
    check_19c6fb9332c4_21 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_19c6fb9332c4_21 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_19c6fb9332c4_21 (List.replicate 5 .yes) = .clear := by decide
example : check_19c6fb9332c4_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_19c6fb9332c4_21 (List.replicate 4 .no) = .wrongCount := by decide

/- 《衢州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c9ea081c3b
原文
第二十三条　一般管理区内，饲养大型犬、烈性犬应当遵守下列规定：
（一）向所在地村（居）民委员会报告，配合做好犬只防疫工作；
（二）携带大型犬、烈性犬出户，应当束犬链（绳）、戴嘴套并由完全民事行为能力人牵领；
（三）不得携带大型犬、烈性犬进入重点管理区内，因免疫、诊疗需要除外。
分项义务 · 「一般管理区内，饲养大型犬、烈性犬应当遵守下列规定：」
-/
def check_19c6fb9332c4_23 := review .obligation 3
theorem rule_19c6fb9332c4_23 (xs : List Item) :
    check_19c6fb9332c4_23 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_19c6fb9332c4_23 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_19c6fb9332c4_23 (List.replicate 3 .yes) = .clear := by decide
example : check_19c6fb9332c4_23 (List.replicate 3 .unknown) = .pending := by decide
example : check_19c6fb9332c4_23 (List.replicate 2 .no) = .wrongCount := by decide

/- 《衢州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600d6f342722
原文
第二条　本市行政区域内历史文化街区的保护、利用和管理，适用本条例。
本条例所称的历史文化街区，是指经省、市人民政府核定公布的保存文物特别丰富、历史建筑集中成片、能够较完整和真实地体现传统格局和历史风貌，并具有一定规模的区域。
本条例所称的历史建筑，是指经市、县（市）人民政府确定公布的具有一定保护价值，能够反映历史风貌和地方特色，未公布为文物保护单位或者文物保护点的建筑物、构筑物。
地域和事项 · 「本市行政区域内历史文化街区的保护、利用和管理，适用本条例。」
-/
def domain_4b0f51f78fb4_2 : Domain := ⟨"浙江省", "衢州市", "历史文化街区的保护、利用和管理", false⟩
def check_4b0f51f78fb4_2 := route domain_4b0f51f78fb4_2
theorem rule_4b0f51f78fb4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4b0f51f78fb4_2 p c fact other = .included ↔ territory domain_4b0f51f78fb4_2 p c ∧
    fact domain_4b0f51f78fb4_2.subject = .yes ∧ (domain_4b0f51f78fb4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4b0f51f78fb4_2 p c fact other
example : check_4b0f51f78fb4_2 "浙江省" "衢州市" (fun _ => .yes) .no = .included := by decide
example : check_4b0f51f78fb4_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4b0f51f78fb4_2 "浙江省" "衢州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《衢州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600d6f342722
原文
第十二条　历史文化街区保护规划应当包括下列内容：
（一）评估历史文化价值、特点和存在问题；
（二）确定保护原则和保护内容；
（三）确定保护范围，包括核心保护范围和建设控制地带界线，制定相应的保护控制措施；
（四）提出保护范围内建筑物、构筑物和环境要素的分类保护要求，对历史建筑进行编号**，**分别提出保护利用的内容和要求；
（五）提出延续继承和弘扬传统文化、保护非物质文化遗产的内容和规划措施；
（六）提出改善交通等基础设施、公共服务设施、居住环境的规划方案；
（七）提出规划实施保障措施；
（八）法律、行政法规、省的地方性法规和规章规定的其他内容。
分项义务 · 「历史文化街区保护规划应当包括下列内容：」
-/
def check_4b0f51f78fb4_12 := review .obligation 8
theorem rule_4b0f51f78fb4_12 (xs : List Item) :
    check_4b0f51f78fb4_12 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_4b0f51f78fb4_12 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_4b0f51f78fb4_12 (List.replicate 8 .yes) = .clear := by decide
example : check_4b0f51f78fb4_12 (List.replicate 8 .unknown) = .pending := by decide
example : check_4b0f51f78fb4_12 (List.replicate 7 .no) = .wrongCount := by decide

/- 《衢州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600d6f342722
原文
第十八条　经依法批准的市历史文化街区保护规划，不得擅自修改。
有下列情形之一，确需修改市历史文化街区保护规划的，县（市、区）人民政府应当专题报经市人民政府同意后，方可编制修改方案：
（一）保护规划所依据的法律、行政法规、省的地方性法规发生调整，影响原保护规划实施的；
（二）新发现地下遗址等重要历史文化遗存，确需修改的；
（三）因自然灾害或者重大事故等原因，致使历史文化街区内的历史文化遗存与环境发生重大变化的；
（四）因国家、省重大工程建设，确需修改的。
修改后的保护规划，应当按照本条例规定的程序重新报送审批和公布。
列举情形之一 · 「有下列情形之一，确需修改市历史文化街区保护规划的，县（市、区）人民政府应当专题报经市人民政府同意后，方可编制修改方案：」
-/
def check_4b0f51f78fb4_18 := review .alternative 4
theorem rule_4b0f51f78fb4_18 (xs : List Item) :
    check_4b0f51f78fb4_18 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_4b0f51f78fb4_18 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_4b0f51f78fb4_18 (List.replicate 4 .no) = .clear := by decide
example : check_4b0f51f78fb4_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_4b0f51f78fb4_18 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《衢州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600d6f342722
原文
第二十五条　在历史文化街区核心保护范围内进行建设活动，除遵守法律、行政法规、省的地方性法规规定外，还应当符合下列规定：
（一）修缮现有建筑，应当保持或者恢复其历史文化风貌；
（二）改建现有道路**，**应当保持或者恢复其传统格局和空间环境；
（三）不得擅自改变历史文化街区的传统格局、自然景观、空间环境、建筑的历史风貌和使用性质。
分项义务 · 「在历史文化街区核心保护范围内进行建设活动，除遵守法律、行政法规、省的地方性法规规定外，还应当符合下列规定：」
-/
def check_4b0f51f78fb4_25 := review .obligation 3
theorem rule_4b0f51f78fb4_25 (xs : List Item) :
    check_4b0f51f78fb4_25 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_4b0f51f78fb4_25 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_4b0f51f78fb4_25 (List.replicate 3 .yes) = .clear := by decide
example : check_4b0f51f78fb4_25 (List.replicate 3 .unknown) = .pending := by decide
example : check_4b0f51f78fb4_25 (List.replicate 2 .no) = .wrongCount := by decide

/- 《衢州市围棋发展振兴条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439
原文
第二条　本市行政区域内围棋发展振兴以及相关活动的监督管理，适用本条例。
地域和事项 · 「本市行政区域内围棋发展振兴以及相关活动的监督管理，适用本条例。」
-/
def domain_1c458dddcc82_2 : Domain := ⟨"浙江省", "衢州市", "围棋发展振兴以及相关活动的监督管理", false⟩
def check_1c458dddcc82_2 := route domain_1c458dddcc82_2
theorem rule_1c458dddcc82_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1c458dddcc82_2 p c fact other = .included ↔ territory domain_1c458dddcc82_2 p c ∧
    fact domain_1c458dddcc82_2.subject = .yes ∧ (domain_1c458dddcc82_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1c458dddcc82_2 p c fact other
example : check_1c458dddcc82_2 "浙江省" "衢州市" (fun _ => .yes) .no = .included := by decide
example : check_1c458dddcc82_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1c458dddcc82_2 "浙江省" "衢州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《衢州市围棋发展振兴条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439
原文
第四条　市、县（市、区）人民政府应当加强对围棋发展振兴工作的领导，履行下列职责：
（一）将围棋发展振兴纳入国民经济和社会发展规划；
（二）建立围棋发展振兴管理协调机制；
（三）组织、督促有关部门依法履行职责；
（四）建立围棋发展振兴财政保障机制。
乡（镇）人民政府、街道办事处应当做好辖区内烂柯围棋文化保护、围棋运动普及等相关工作。
分项义务 · 「市、县（市、区）人民政府应当加强对围棋发展振兴工作的领导，履行下列职责：」
-/
def check_1c458dddcc82_4 := review .obligation 4
theorem rule_1c458dddcc82_4 (xs : List Item) :
    check_1c458dddcc82_4 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_1c458dddcc82_4 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_1c458dddcc82_4 (List.replicate 4 .yes) = .clear := by decide
example : check_1c458dddcc82_4 (List.replicate 4 .unknown) = .pending := by decide
example : check_1c458dddcc82_4 (List.replicate 3 .no) = .wrongCount := by decide

/- 《衢州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a828a5b2a9b
原文
第二条　本条例适用于本市行政区域内的城乡网格化服务管理及其相关活动。
本条例所称城乡网格化服务管理，是指在基层设置综合网格，配备服务管理人员，运用信息化技术等手段,做好网格内党的建设、综合治理、政策法规宣传、社会保障、应急管理、便民服务、合法权益维护等工作的服务管理体系。
本条例所称网格，是指根据相应标准，在本市所辖村、社区及其他特定空间区域内划分的基本服务管理单元。
地域和事项 · 「本条例适用于本市行政区域内的城乡网格化服务管理及其相关活动。」
-/
def domain_5846782de0c8_2 : Domain := ⟨"浙江省", "衢州市", "的城乡网格化服务管理及其相关活动", false⟩
def check_5846782de0c8_2 := route domain_5846782de0c8_2
theorem rule_5846782de0c8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5846782de0c8_2 p c fact other = .included ↔ territory domain_5846782de0c8_2 p c ∧
    fact domain_5846782de0c8_2.subject = .yes ∧ (domain_5846782de0c8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5846782de0c8_2 p c fact other
example : check_5846782de0c8_2 "浙江省" "衢州市" (fun _ => .yes) .no = .included := by decide
example : check_5846782de0c8_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5846782de0c8_2 "浙江省" "衢州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《衢州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a828a5b2a9b
原文
第五条　乡（镇）党委、街道党工委领导本辖区内的城乡网格化服务管理工作。
乡（镇）人民政府、街道办事处负责本辖区内的城乡网格化服务管理具体工作，履行下列职责：
（一）负责网格长、专职网格员、兼职网格员、网格指导员的选任、管理、培训、考核；
（二）执行网格事务准入标准和政策；
（三）健全社会治理综合指挥机构；
（四）办理城乡网格化服务管理信息平台或者上级交办的工作；
（五）组建联村（社区）服务团队；
（六）其他应当履行的职责。
分项义务 · 「乡（镇）人民政府、街道办事处负责本辖区内的城乡网格化服务管理具体工作，履行下列职责：」
-/
def check_5846782de0c8_5 := review .obligation 6
theorem rule_5846782de0c8_5 (xs : List Item) :
    check_5846782de0c8_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5846782de0c8_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5846782de0c8_5 (List.replicate 6 .yes) = .clear := by decide
example : check_5846782de0c8_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_5846782de0c8_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《衢州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b03f291fbe
原文
第二条　本条例适用于本市行政区域内城市建成区以及县级以上人民政府划定并公布的实行城市化管理区域的市容和环境卫生管理。
地域和事项 · 「本条例适用于本市行政区域内城市建成区以及县级以上人民政府划定并公布的实行城市化管理区域的市容和环境卫生管理。」
-/
def domain_982e4f2c8726_2 : Domain := ⟨"浙江省", "衢州市", "城市建成区以及县级以上人民政府划定并公布的实行城市化管理区域的市容和环境卫生管理", false⟩
def check_982e4f2c8726_2 := route domain_982e4f2c8726_2
theorem rule_982e4f2c8726_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_982e4f2c8726_2 p c fact other = .included ↔ territory domain_982e4f2c8726_2 p c ∧
    fact domain_982e4f2c8726_2.subject = .yes ∧ (domain_982e4f2c8726_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_982e4f2c8726_2 p c fact other
example : check_982e4f2c8726_2 "浙江省" "衢州市" (fun _ => .yes) .no = .included := by decide
example : check_982e4f2c8726_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_982e4f2c8726_2 "浙江省" "衢州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《衢州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6165a6ae016168bb8283008b
原文
第十六条　禁止任何单位和个人擅自迁移、砍伐城市树木。
确需迁移、砍伐城市树木的单位或者个人，征得相关管理单位同意后，应当向城市绿化行政主管部门提出申请，由城市绿化行政主管部门作出决定。城市树木有下列情形之一的，应当优先迁移，无法迁移或者无迁移价值的可以砍伐：
（一）因城市建设需要；
（二）严重影响居民采光、通风或者居住安全；
（三）对人身安全或者电力、通讯等设施构成威胁；
（四）其他需要迁移、砍伐的情形。
禁止随意频繁迁移、砍伐行道树和更换树种。道路改造时，建设单位应当制定妥善保留原有行道树的实施方案，其中涉及城市主、次干道砍伐大树（胸径二十厘米以上落叶乔木和胸径十五厘米以上常绿乔木）超过二株，或者迁移大树超过十株的，除前款规定的审批程序外，应当在项目规划阶段进行专项论证或者采取听证会、公示等形式征求公众意见。
树木迁移、砍伐应当按照相关技术规范进行。
因不可抗力原因造成树木危及城市交通、管线安全，确需扶正或者砍伐树木的，交通、管线等管理单位可以先行合理处置，但是应当在四十八小时内报告县级以上城市绿化行政主管部门和绿地管理单位。
违反本条第一款规定的，由综合行政执法部门责令限期改正，可以处树木价值一至五倍罚款；造成损失的，依法承担民事责任。
违反本条第三款规定，随意频繁迁移、砍伐行道树和更换树种的，由综合行政执法部门责令限期改正，可以处树木价值三至五倍罚款；造成损失的，依法承担民事责任。
列举情形之一 · 「城市树木有下列情形之一的，应当优先迁移，无法迁移或者无迁移价值的可以砍伐：」
-/
def check_18d95c5a4659_16 := review .alternative 4
theorem rule_18d95c5a4659_16 (xs : List Item) :
    check_18d95c5a4659_16 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_18d95c5a4659_16 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_18d95c5a4659_16 (List.replicate 4 .no) = .clear := by decide
example : check_18d95c5a4659_16 (List.replicate 4 .unknown) = .pending := by decide
example : check_18d95c5a4659_16 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《衢州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4
原文
第二条　本市行政区域内的居家养老服务及其监督管理工作，适用本条例。
本条例所称居家养老服务，是指以家庭为基础，以村（社区）为依托，以社会保障制度为支撑，由政府基本公共服务、企业事业单位和社会组织社会化服务、基层群众自治性组织和志愿者公益服务共同组成，满足居家老年人在生活照料、应急救援、医疗护理、精神慰藉等方面需求的服务。
地域和事项 · 「本市行政区域内的居家养老服务及其监督管理工作，适用本条例。」
-/
def domain_e7d352b9b692_2 : Domain := ⟨"浙江省", "衢州市", "的居家养老服务及其监督管理工作", false⟩
def check_e7d352b9b692_2 := route domain_e7d352b9b692_2
theorem rule_e7d352b9b692_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e7d352b9b692_2 p c fact other = .included ↔ territory domain_e7d352b9b692_2 p c ∧
    fact domain_e7d352b9b692_2.subject = .yes ∧ (domain_e7d352b9b692_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e7d352b9b692_2 p c fact other
example : check_e7d352b9b692_2 "浙江省" "衢州市" (fun _ => .yes) .no = .included := by decide
example : check_e7d352b9b692_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e7d352b9b692_2 "浙江省" "衢州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《衢州市市区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab9897557e
原文
第五条　市、区人民政府应当加强对电动自行车管理工作的领导，建立健全协调管理的工作机制。
市、区人民政府有关部门依法履行下列职责：
（一）公安机关交通管理部门负责电动自行车的登记和道路交通安全管理工作；
（二）市场监督管理部门负责电动自行车及其蓄电池、充电器等产品生产、销售的监督管理和电动自行车的强制性产品认证的监督管理工作；
（三）综合行政执法部门负责电动自行车在人行道停放等管理工作；
（四）消防救援机构负责电动自行车违反消防安全规定停放、充电等行为的监督检查工作；
（五）经济和信息化、商务、自然资源和规划、住房和城乡建设、交通运输、生态环境、应急管理、财政、教育等部门，在各自职责范围内做好电动自行车的相关监督管理工作。
乡（镇）人民政府、街道办事处根据区人民政府确定的职责，负责本辖区内电动自行车文明、有礼通行的宣传教育，共同做好电动自行车规范停放、安全充电等工作。
分项义务 · 「市、区人民政府有关部门依法履行下列职责：」
-/
def check_1fa2ea23285b_5 := review .obligation 5
theorem rule_1fa2ea23285b_5 (xs : List Item) :
    check_1fa2ea23285b_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_1fa2ea23285b_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_1fa2ea23285b_5 (List.replicate 5 .yes) = .clear := by decide
example : check_1fa2ea23285b_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_1fa2ea23285b_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《衢州市市区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab9897557e
原文
第二十一条　在道路上驾驶电动自行车，应当遵守下列规定：
（一）主动避让行人；
（二）在非机动车道内最高时速不得超过十五公里，在未设置非机动车道的混合道路上最高时速不得超过二十五公里；
（三）夜间驾驶时开启电动自行车灯光；
（四）转弯、变更车道、靠边停车时减速慢行，并提前开启转向灯或者鸣喇叭；
（五）超车时提前开启左转向灯或者鸣喇叭，在确认有充足的安全距离后，从前车的左侧超越；
（六）在制动器失效时下车推行；
（七）非机动车道被占用无法正常通行时，可以在受阻路段借用相邻的机动车道靠右侧行驶，并在通过被占用路段后迅速驶回非机动车道；
（八）限载一名十二周岁以下未成年人；
（九）载物高度从地面起不得超过一百五十厘米，宽度左右各不得超出车把十五厘米，长度前端不得超出车轮，后端不得超出车身三十厘米；
（十）法律、法规的其他规定。
分项义务 · 「在道路上驾驶电动自行车，应当遵守下列规定：」
-/
def check_1fa2ea23285b_21 := review .obligation 10
theorem rule_1fa2ea23285b_21 (xs : List Item) :
    check_1fa2ea23285b_21 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_1fa2ea23285b_21 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_1fa2ea23285b_21 (List.replicate 10 .yes) = .clear := by decide
example : check_1fa2ea23285b_21 (List.replicate 10 .unknown) = .pending := by decide
example : check_1fa2ea23285b_21 (List.replicate 9 .no) = .wrongCount := by decide

/- 《衢州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_96feec3a0e45_2 : Domain := ⟨"浙江省", "衢州市", "的文明行为促进工作", false⟩
def check_96feec3a0e45_2 := route domain_96feec3a0e45_2
theorem rule_96feec3a0e45_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_96feec3a0e45_2 p c fact other = .included ↔ territory domain_96feec3a0e45_2 p c ∧
    fact domain_96feec3a0e45_2.subject = .yes ∧ (domain_96feec3a0e45_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_96feec3a0e45_2 p c fact other
example : check_96feec3a0e45_2 "浙江省" "衢州市" (fun _ => .yes) .no = .included := by decide
example : check_96feec3a0e45_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_96feec3a0e45_2 "浙江省" "衢州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《衢州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0
原文
第九条　在公共场所应当遵守下列文明行为规范：
（一）衣着得体、用语礼貌，不赤膊、不大声喧哗、不争吵谩骂；
（二）维护公共秩序，购买商品、等候服务等自觉依次排队，不插队；
（三）室外开展广场舞、文艺表演、体育锻炼等活动时，合理选择时间、场地，控制音量，不干扰他人正常生活、工作和学习；
（四）咳嗽、打喷嚏时用纸巾、手帕或者袖肘等遮住口鼻，呼吸道传染病疫情期间按规定佩戴口罩；
（五）保持环境整洁卫生，不随地吐痰、便溺，不乱扔果皮、纸屑、烟蒂等废弃物，不乱倒垃圾、污水；
（六）不在室内公共场所、公共交通工具和其他禁止吸烟的公共场所吸烟；
（七）不在树木、地面、电杆、公共卫生间、建筑物、构筑物或者其他设施上随意刻画、涂写、张贴；
（八）爱护绿化，不破坏草坪、树木、绿篱等绿化和绿化设施；
（九）不违反规定燃放烟花爆竹；
（十）文明如厕、保持清洁，爱护公共厕所设施。
前款第四项规定的佩戴口罩具体规定，由市卫生健康主管部门制定并公布。
分项义务 · 「在公共场所应当遵守下列文明行为规范：」
-/
def check_96feec3a0e45_9 := review .obligation 10
theorem rule_96feec3a0e45_9 (xs : List Item) :
    check_96feec3a0e45_9 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_96feec3a0e45_9 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_96feec3a0e45_9 (List.replicate 10 .yes) = .clear := by decide
example : check_96feec3a0e45_9 (List.replicate 10 .unknown) = .pending := by decide
example : check_96feec3a0e45_9 (List.replicate 9 .no) = .wrongCount := by decide

/- 《衢州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0
原文
第十条　在道路交通活动中应当遵守下列文明行为规范：
（一）驾驶机动车、非机动车按照交通信号指示行驶，服从交通警察指挥，听从志愿者引导，主动让行执行紧急任务的警车、消防车、救护车、工程救险车，在规定的地点停放车辆，不占用消防通道、应急车道，不以手持方式使用手机；
（二）驾驶机动车不随意变道、穿插、加塞和超车，规范使用灯光和喇叭，行经人行横道或者积水路段减速缓行，遇行人正在通过人行横道时停车让行；
（三）公交车辆和出租车上下客规范有序停靠，不妨碍其他车辆通行；
（四）乘坐公共交通工具时，有序上下车，主动为老、弱、病、残、孕和怀抱婴幼儿的乘客让座，不影响驾驶员安全驾驶；
（五）驾驶或者乘坐机动车、非机动车时，不抛撒物品；
（六）行人按照交通信号指示通行，不随意横过道路，不跨越、倚坐道路隔离设施；
（七）行人通过路口、横过道路或者遇机动车让行时在确保安全的情况下快速通过，不得有看手机、嬉戏等影响车辆、行人通行的行为。
分项义务 · 「在道路交通活动中应当遵守下列文明行为规范：」
-/
def check_96feec3a0e45_10 := review .obligation 7
theorem rule_96feec3a0e45_10 (xs : List Item) :
    check_96feec3a0e45_10 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_96feec3a0e45_10 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_96feec3a0e45_10 (List.replicate 7 .yes) = .clear := by decide
example : check_96feec3a0e45_10 (List.replicate 7 .unknown) = .pending := by decide
example : check_96feec3a0e45_10 (List.replicate 6 .no) = .wrongCount := by decide

/- 《衢州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0
原文
第十一条　在社区生活中应当遵守下列文明行为规范：
（一）邻里之间团结友爱，和睦共处，互相理解，不干扰他人正常生活，依法、有序、文明处理矛盾纠纷；
（二）爱护公共设施设备，不向建筑物外抛撒物品，不私接管线，不乱放杂物，不乱停车辆，不乱搭乱建，不占用消防通道，不占用消防登高场地，不侵占公用空间，不在公共绿地种植瓜果、蔬菜；
（三）不违反用电安全私拉电线和插座给电动车充电；
（四）控制房屋装修噪声、粉尘，每日十八时至次日八时，不在已竣工交付使用的居民住宅楼、商住综合楼内，进行产生环境噪声污染的装修活动；
（五）在阳台、窗台、屋顶、平台、走廊等空间进行浇灌、清理活动，不妨碍他人正常生活；
（六）按规定分类投放生活垃圾；
（七）不违反规定饲养家禽家畜。
分项义务 · 「在社区生活中应当遵守下列文明行为规范：」
-/
def check_96feec3a0e45_11 := review .obligation 7
theorem rule_96feec3a0e45_11 (xs : List Item) :
    check_96feec3a0e45_11 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_96feec3a0e45_11 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_96feec3a0e45_11 (List.replicate 7 .yes) = .clear := by decide
example : check_96feec3a0e45_11 (List.replicate 7 .unknown) = .pending := by decide
example : check_96feec3a0e45_11 (List.replicate 6 .no) = .wrongCount := by decide

/- 《衢州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0
原文
第十二条　在乡村生活中应当遵守下列文明行为规范：
（一）移风易俗，树立文明乡风，文明节庆、婚嫁、殡葬、祭扫，不铺张浪费、不赌博、不搞封建迷信活动；
（二）爱护公共设施、风貌景观；
（三）保持村容村貌整洁，不乱搭乱建；
（四）保护生态环境，保持河道、池塘、水库等水体干净整洁，不违反规定洗涤、游泳、垂钓、养殖和捕捞。
分项义务 · 「在乡村生活中应当遵守下列文明行为规范：」
-/
def check_96feec3a0e45_12 := review .obligation 4
theorem rule_96feec3a0e45_12 (xs : List Item) :
    check_96feec3a0e45_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_96feec3a0e45_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_96feec3a0e45_12 (List.replicate 4 .yes) = .clear := by decide
example : check_96feec3a0e45_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_96feec3a0e45_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《衢州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0
原文
第十三条　在家庭生活中应当遵守下列文明行为规范：
（一）弘扬孝德文化，尊敬长辈，关心照料和看望问候老年人；
（二）夫妻和睦，互敬互爱，勤俭持家，培育和传承良好家风；
（三）兄弟姐妹友善关爱，平等相待，相互扶助；
（四）关心爱护未成年人健康成长，培养文明行为习惯。
分项义务 · 「在家庭生活中应当遵守下列文明行为规范：」
-/
def check_96feec3a0e45_13 := review .obligation 4
theorem rule_96feec3a0e45_13 (xs : List Item) :
    check_96feec3a0e45_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_96feec3a0e45_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_96feec3a0e45_13 (List.replicate 4 .yes) = .clear := by decide
example : check_96feec3a0e45_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_96feec3a0e45_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《衢州市残疾人社会服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01949253f434286e
原文
第二条　本市行政区域内的残疾人社会服务及其监督管理，适用本条例。
本条例所称残疾人社会服务，是指以残疾人家庭成员依法履行照护职责为基础，国家机关、企事业单位、社会组织和个人为残疾人及其家庭在康复、教育、文体、就业、托养、照护等方面提供的关爱和帮扶。
地域和事项 · 「本市行政区域内的残疾人社会服务及其监督管理，适用本条例。」
-/
def domain_fd92070b0ad0_2 : Domain := ⟨"浙江省", "衢州市", "的残疾人社会服务及其监督管理", false⟩
def check_fd92070b0ad0_2 := route domain_fd92070b0ad0_2
theorem rule_fd92070b0ad0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fd92070b0ad0_2 p c fact other = .included ↔ territory domain_fd92070b0ad0_2 p c ∧
    fact domain_fd92070b0ad0_2.subject = .yes ∧ (domain_fd92070b0ad0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fd92070b0ad0_2 p c fact other
example : check_fd92070b0ad0_2 "浙江省" "衢州市" (fun _ => .yes) .no = .included := by decide
example : check_fd92070b0ad0_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fd92070b0ad0_2 "浙江省" "衢州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《衢州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a9397073958
原文
第二条　本市行政区域内海绵城市规划建设、运行维护、保障监督等活动，适用本条例。
本条例所称海绵城市，是指通过加强国土空间规划和管理，充分发挥建筑、道路、绿地、水系等对雨水的吸纳和缓释作用，提升城市蓄水、渗水和涵养水的能力，实现水的自然积存、自然渗透、自然净化，建设生态、安全、可持续水循环系统的城市。
本条例所称海绵城市设施，是指具有“渗、滞、蓄、净、用、排”功能的绿色雨水设施、市政排水设施、河湖水体设施等的统称，包括绿化屋顶、透水铺装、植草沟、生物滞留设施、滞留塘、雨水湿地、雨水管渠、行泄通道和生态护岸等。
地域和事项 · 「本市行政区域内海绵城市规划建设、运行维护、保障监督等活动，适用本条例。」
-/
def domain_bf81089d071e_2 : Domain := ⟨"浙江省", "衢州市", "海绵城市规划建设、运行维护、保障监督等活动", false⟩
def check_bf81089d071e_2 := route domain_bf81089d071e_2
theorem rule_bf81089d071e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bf81089d071e_2 p c fact other = .included ↔ territory domain_bf81089d071e_2 p c ∧
    fact domain_bf81089d071e_2.subject = .yes ∧ (domain_bf81089d071e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bf81089d071e_2 p c fact other
example : check_bf81089d071e_2 "浙江省" "衢州市" (fun _ => .yes) .no = .included := by decide
example : check_bf81089d071e_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bf81089d071e_2 "浙江省" "衢州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《衢州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a9397073958
原文
第十一条　海绵城市建设应当符合下列要求：
（一）年径流总量控制率符合规划要求，雨水积存蓄滞和收集利用能力提高；
（二）实施雨污分流，有效控制径流污染、合流制污水溢流污染，消除城区黑臭水体；
（三）城市防洪排涝设施逐步完善，能力提升；
（四）河流、湖泊、湿地等水生态系统得到保护，受破坏的水生态系统修复，热岛效应缓解；
（五）海绵城市建设的其他要求。
分项义务 · 「海绵城市建设应当符合下列要求：」
-/
def check_bf81089d071e_11 := review .obligation 5
theorem rule_bf81089d071e_11 (xs : List Item) :
    check_bf81089d071e_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_bf81089d071e_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_bf81089d071e_11 (List.replicate 5 .yes) = .clear := by decide
example : check_bf81089d071e_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_bf81089d071e_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文
第十八条　业主委员会履行下列职责：
（一）执行业主大会的决定，处理业主大会的日常管理事务；
（二）召集业主大会会议，向业主大会报告履职和财务收支情况，并在物业管理区域内显著位置公示，相关内容可以通过电子信息技术的方式告知全体业主，接受业主询问或者质询；
（三）拟订物业服务人选聘方案，物业服务内容、标准以及收费方案或者其他公摊费用的收取标准方案；
（四）组织筹集和监督使用物业专项维修资金，以及管理共用设施设备；
（五）根据业主大会授权，决定物业服务用房等共用部位、共用设施设备的经营和使用方式，每年定期公布使用、收益及支出情况；
（六）代表业主与业主大会选聘或者续聘的物业服务人签订物业服务合同，监督和协助物业服务人履行物业服务合同；
（七）及时劝阻、制止物业服务人损害业主公共利益的行为；
（八）及时了解业主、非业主使用人的意见和建议，督促业主、非业主使用人遵守管理规约、交纳物业服务费，调解业主、非业主使用人、物业服务人之间因物业使用、维护和管理产生的纠纷；
（九）制作和保管会议记录、业主名册、业主委员会选举以及备案材料、共有物业档案、财务相关资料和工作档案，业主委员会换届时应当及时移交相关资料；
（十）配合街道办事处、乡（镇）人民政府、居（村）民委员会做好物业管理区域的社区建设工作；
（十一）法律、法规规定或者业主大会赋予的其他职责。
分项义务 · 「业主委员会履行下列职责：」
-/
def check_40bd46e35bce_18 := review .obligation 11
theorem rule_40bd46e35bce_18 (xs : List Item) :
    check_40bd46e35bce_18 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_40bd46e35bce_18 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_40bd46e35bce_18 (List.replicate 11 .yes) = .clear := by decide
example : check_40bd46e35bce_18 (List.replicate 11 .unknown) = .pending := by decide
example : check_40bd46e35bce_18 (List.replicate 10 .no) = .wrongCount := by decide

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文
第四十八条　物业管理区域内禁止下列行为：
（一）违法搭建、改建建筑物、构筑物；
（二）擅自占用绿地，损毁绿化植物和设施；
（三）损坏消防设施，占用、堵塞、封闭公共通道、疏散通道、安全出口、消防车通道和消防登高场地；
（四）损坏或者擅自占用、改建共有物业；
（五）违法拆除、变动房屋主体或者承重结构，违法挖掘房屋地下空间，或者超过原设计标准增加房屋使用荷载；
（六）将阳台或者无防水要求的房间改为卫生间、厨房，或者将卫生间改在下层住户的卧室、客厅、餐厅、书房和厨房的上方；
（七）擅自改变房屋用途或者将配套设施挪作他用；
（八）破坏或者擅自改变房屋外立面；
（九）擅自将雨污水混接或者在供水、排水管上接管；损害管道燃气设施，占用、堵塞、封闭管道设施影响公共安全；
（十）违法饲养动物；
（十一）违法燃放烟花爆竹；
（十二）违法排放污水油烟；
（十三）乱倒乱堆建筑垃圾；
（十四）高空抛物；
（十五）违法产生环境噪音；
（十六）法律、法规禁止的其他行为。
有前款行为之一的，物业服务人应当及时进行劝阻、制止，并及时向有关部门和业主委员会报告。
物业服务人、业主委员会有权依照法律、法规的规定，以及管理规约和物业服务合同的约定，要求行为人停止侵害、消除危险、排除妨害、恢复原状、赔偿损失；业主有权向有关部门投诉和举报，对侵害自己合法权益的行为，可以依法向人民法院提起诉讼。
分项禁止 · 「物业管理区域内禁止下列行为：」
-/
def check_40bd46e35bce_48 := review .prohibition 16
theorem rule_40bd46e35bce_48 (xs : List Item) :
    check_40bd46e35bce_48 xs = .prohibited ↔ xs.length = 16 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 16 xs
example : check_40bd46e35bce_48 (.yes :: List.replicate 15 .unknown) = .prohibited := by decide
example : check_40bd46e35bce_48 (List.replicate 16 .no) = .clear := by decide
example : check_40bd46e35bce_48 (List.replicate 16 .unknown) = .pending := by decide
example : check_40bd46e35bce_48 (List.replicate 15 .yes) = .wrongCount := by decide

/- 《衢州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683bef7f0809a5
原文
第十四条　有下列情形之一的，电梯所有权人或者电梯管理责任人可以选择依法取得相应许可的单位进行电梯安装、改造、修理：
（一）原电梯制造单位已经注销或者已被吊销营业执照的；
（二）原电梯制造单位不再具备相应许可资格的；
（三）原电梯制造单位无法提供安装、改造、修理的其他情形。
依照前款规定承担电梯安装、改造、修理的单位，对电梯质量安全负责，承担电梯制造单位的义务。改造单位应当更换有其标识的电梯产品铭牌。
列举情形之一 · 「有下列情形之一的，电梯所有权人或者电梯管理责任人可以选择依法取得相应许可的单位进行电梯安装、改造、修理：」
-/
def check_3bfcc3faa787_14 := review .alternative 3
theorem rule_3bfcc3faa787_14 (xs : List Item) :
    check_3bfcc3faa787_14 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_3bfcc3faa787_14 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_3bfcc3faa787_14 (List.replicate 3 .no) = .clear := by decide
example : check_3bfcc3faa787_14 (List.replicate 3 .unknown) = .pending := by decide
example : check_3bfcc3faa787_14 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《衢州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683bef7f0809a5
原文
第十八条　乘客应当按照电梯安全注意事项和警示标志正确使用电梯，不得有下列行为：
（一）使用明示处于禁止使用状态下的电梯；
（二）采用非安全手段开启电梯层门、轿厢门；
（三）在电梯内蹦跳、打闹或者在运行的自动扶梯、自动人行道上攀爬、逆行；
（四）在轿厢内吸烟、使用明火；
（五）超过额定载重量使用电梯；
（六）运载装修材料、装修垃圾以及容易造成电梯损坏的家具、家用电器等物品时，未采取有效安全防护措施；
（七）非紧急状态下使用紧急停止装置；
（八）损坏电梯零部件和其他附属设施；
（九）其他影响电梯安全运行的行为。
监护人应当依法履行对被监护人安全、文明使用电梯的监护义务。
乘客违规使用电梯的，同乘人有权进行劝阻，电梯管理责任人有权进行阻止或者批评教育；构成违反治安管理行为的，由公安部门依法给予处罚；造成损失的，依法承担民事责任。
分项禁止 · 「乘客应当按照电梯安全注意事项和警示标志正确使用电梯，不得有下列行为：」
-/
def check_3bfcc3faa787_18 := review .prohibition 9
theorem rule_3bfcc3faa787_18 (xs : List Item) :
    check_3bfcc3faa787_18 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_3bfcc3faa787_18 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_3bfcc3faa787_18 (List.replicate 9 .no) = .clear := by decide
example : check_3bfcc3faa787_18 (List.replicate 9 .unknown) = .pending := by decide
example : check_3bfcc3faa787_18 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《衢州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683bef7f0809a5
原文
第二十一条　电梯有下列情形之一的，电梯管理责任人或者业主委员会可以委托特种设备检验、检测机构进行安全评估，并根据评估结论确定电梯使用、修理、改造和更新：
（一）使用期限超过十五年的；
（二）因电梯故障导致人员伤亡或者电梯主要部件严重损坏的；
（三）受水灾、火灾等灾害影响的；
（四）一年内多次发生故障，并影响正常使用的；
（五）其他需要进行安全评估的。
特种设备检验、检测机构应当客观、公正、及时出具评估结论，并对评估结论负责。
电梯经安全评估后，电梯管理责任人应当将评估结论张贴在电梯轿厢内或者出入口处的显著位置。
列举情形之一 · 「电梯有下列情形之一的，电梯管理责任人或者业主委员会可以委托特种设备检验、检测机构进行安全评估，并根据评估结论确定电梯使用、修理、改造和更新：」
-/
def check_3bfcc3faa787_21 := review .alternative 5
theorem rule_3bfcc3faa787_21 (xs : List Item) :
    check_3bfcc3faa787_21 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_3bfcc3faa787_21 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_3bfcc3faa787_21 (List.replicate 5 .no) = .clear := by decide
example : check_3bfcc3faa787_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_3bfcc3faa787_21 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《衢州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b92032ded4b5e
原文
第二条　本市行政区域内矛盾纠纷预防和多元化解及相关工作，适用本条例。
本条例所称矛盾纠纷预防和多元化解，是指开展源头预防、减少矛盾纠纷，并通过建立健全和解、调解、行政裁决、行政复议、仲裁、诉讼等化解方式有机衔接、协调联动的工作机制，及时有效化解矛盾纠纷。
地域和事项 · 「本市行政区域内矛盾纠纷预防和多元化解及相关工作，适用本条例。」
-/
def domain_f84fb5fab109_2 : Domain := ⟨"浙江省", "衢州市", "矛盾纠纷预防和多元化解及相关工作", false⟩
def check_f84fb5fab109_2 := route domain_f84fb5fab109_2
theorem rule_f84fb5fab109_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f84fb5fab109_2 p c fact other = .included ↔ territory domain_f84fb5fab109_2 p c ∧
    fact domain_f84fb5fab109_2.subject = .yes ∧ (domain_f84fb5fab109_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f84fb5fab109_2 p c fact other
example : check_f84fb5fab109_2 "浙江省" "衢州市" (fun _ => .yes) .no = .included := by decide
example : check_f84fb5fab109_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f84fb5fab109_2 "浙江省" "衢州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《衢州市碳账户建设和应用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdab5f004762f
原文
第二条　本市行政区域内碳账户的建设、应用等相关工作，适用本条例。
本条例所称碳账户是指依法归集能源消费、生产过程碳排放、绿色低碳行为等数据，并依据相关标准动态核算碳排放总量、碳排放强度、碳减排量的数据空间。
地域和事项 · 「本市行政区域内碳账户的建设、应用等相关工作，适用本条例。」
-/
def domain_4d16a80d1738_2 : Domain := ⟨"浙江省", "衢州市", "碳账户的建设、应用等相关工作", false⟩
def check_4d16a80d1738_2 := route domain_4d16a80d1738_2
theorem rule_4d16a80d1738_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4d16a80d1738_2 p c fact other = .included ↔ territory domain_4d16a80d1738_2 p c ∧
    fact domain_4d16a80d1738_2.subject = .yes ∧ (domain_4d16a80d1738_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4d16a80d1738_2 p c fact other
example : check_4d16a80d1738_2 "浙江省" "衢州市" (fun _ => .yes) .no = .included := by decide
example : check_4d16a80d1738_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4d16a80d1738_2 "浙江省" "衢州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《衢州市科创平台高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01948c183f1a6e7e
原文
第二条　本市行政区域内科创平台的布局建设、技术创新、成果转化、服务保障等相关活动，适用本条例。
本条例所称科创平台是指，利用财政性资金设立和社会力量设立并经县级以上人民政府及其有关部门认定，开展基础研究、应用研究、技术研发、成果转化等科技创新活动的科研机构。
地域和事项 · 「本市行政区域内科创平台的布局建设、技术创新、成果转化、服务保障等相关活动，适用本条例。」
-/
def domain_0cd8da420cc0_2 : Domain := ⟨"浙江省", "衢州市", "科创平台的布局建设、技术创新、成果转化、服务保障等相关活动", false⟩
def check_0cd8da420cc0_2 := route domain_0cd8da420cc0_2
theorem rule_0cd8da420cc0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0cd8da420cc0_2 p c fact other = .included ↔ territory domain_0cd8da420cc0_2 p c ∧
    fact domain_0cd8da420cc0_2.subject = .yes ∧ (domain_0cd8da420cc0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0cd8da420cc0_2 p c fact other
example : check_0cd8da420cc0_2 "浙江省" "衢州市" (fun _ => .yes) .no = .included := by decide
example : check_0cd8da420cc0_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0cd8da420cc0_2 "浙江省" "衢州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《衢州市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d1f16c2049
原文
第二条　本市行政区域内职业教育校企合作及其保障促进等工作，适用本条例。
本条例所称职业教育校企合作（以下简称校企合作），是指职业学校和企业通过共同育人、共享资源、共建平台、合作研究、成果转化等方式实施的合作活动。
地域和事项 · 「本市行政区域内职业教育校企合作及其保障促进等工作，适用本条例。」
-/
def domain_0bf9c85e0836_2 : Domain := ⟨"浙江省", "衢州市", "职业教育校企合作及其保障促进等工作", false⟩
def check_0bf9c85e0836_2 := route domain_0bf9c85e0836_2
theorem rule_0bf9c85e0836_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0bf9c85e0836_2 p c fact other = .included ↔ territory domain_0bf9c85e0836_2 p c ∧
    fact domain_0bf9c85e0836_2.subject = .yes ∧ (domain_0bf9c85e0836_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0bf9c85e0836_2 p c fact other
example : check_0bf9c85e0836_2 "浙江省" "衢州市" (fun _ => .yes) .no = .included := by decide
example : check_0bf9c85e0836_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0bf9c85e0836_2 "浙江省" "衢州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《衢州市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d1f16c2049
原文
第四条　市、县（市、区）人民政府应当统筹推进职业教育专业、师资、招生、实训和就业等领域改革。
市、县（市、区）人民政府加强对校企合作工作的指导、综合协调和督导评估，应当履行下列职责：
（一）将校企合作纳入国民经济和社会发展规划纲要；
（二）根据国土空间总体规划、产业发展总体规划以及有关规定，优化职业教育资源的结构和布局；
（三）建立校企合作联席协调机制，研究解决有关重大问题；
（四）建立与经济社会发展、职业学校办学规模和校企合作目标相适应的财政投入机制；
（五）建立校企合作督导评估制度，开展督导评估工作。
市、县（市、区）人民政府应当推动校企合作模式创新，推进四省边际周边市、县（市、区）校企合作协同发展，建立、完善校企协同育人的职业教育相关机制，增强高素质技术技能人才供给，促进人才流动，满足产业需求。
分项义务 · 「市、县（市、区）人民政府加强对校企合作工作的指导、综合协调和督导评估，应当履行下列职责：」
-/
def check_0bf9c85e0836_4 := review .obligation 5
theorem rule_0bf9c85e0836_4 (xs : List Item) :
    check_0bf9c85e0836_4 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_0bf9c85e0836_4 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_0bf9c85e0836_4 (List.replicate 5 .yes) = .clear := by decide
example : check_0bf9c85e0836_4 (List.replicate 5 .unknown) = .pending := by decide
example : check_0bf9c85e0836_4 (List.replicate 4 .no) = .wrongCount := by decide

end LocalLaw.Supplement
