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

/- 《普洱市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011
原文
第二条　本市行政区域内养老服务及其扶持保障、监督管理等活动，适用本条例。
本条例所称养老服务，是指在家庭成员承担赡养、扶养义务的基础上，由政府和社会为老年人提供的生活照料、家政服务、健康管理、康复护理、安宁疗护、精神慰藉、文体休闲、金融与教育以及紧急救援等服务。
地域和事项 · 「本市行政区域内养老服务及其扶持保障、监督管理等活动，适用本条例。」
-/
def domain_0e62bd00764a_2 : Domain := ⟨"云南省", "普洱市", "养老服务及其扶持保障、监督管理等活动", false⟩
def check_0e62bd00764a_2 := route domain_0e62bd00764a_2
theorem rule_0e62bd00764a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0e62bd00764a_2 p c fact other = .included ↔ territory domain_0e62bd00764a_2 p c ∧
    fact domain_0e62bd00764a_2.subject = .yes ∧ (domain_0e62bd00764a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0e62bd00764a_2 p c fact other
example : check_0e62bd00764a_2 "云南省" "普洱市" (fun _ => .yes) .no = .included := by decide
example : check_0e62bd00764a_2 "云南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0e62bd00764a_2 "云南省" "普洱市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《普洱市景迈山古茶林文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185767926541cd4
原文
第七条　保护管理机构履行下列职责：
（一）负责国家有关法律、法规和本条例的贯彻实施；
（二）组织制定文化景观保护、利用规划和综合整治方案，并负责组织和监督实施；
（三）组织拟定相应的保护管理配套办法，并督促贯彻执行；
（四）负责文化景观保护区内建设项目的审查工作，提出审查意见；
（五）对文化景观保护区内的经营活动进行指导和监督；
（六）行使市人民政府赋予的其他职权。
分项义务 · 「保护管理机构履行下列职责：」
-/
def check_a29d372d04ca_7 := review .obligation 6
theorem rule_a29d372d04ca_7 (xs : List Item) :
    check_a29d372d04ca_7 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_a29d372d04ca_7 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_a29d372d04ca_7 (List.replicate 6 .yes) = .clear := by decide
example : check_a29d372d04ca_7 (List.replicate 6 .unknown) = .pending := by decide
example : check_a29d372d04ca_7 (List.replicate 5 .no) = .wrongCount := by decide

/- 《普洱市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5acadb963637
原文
第九条　河道采砂规划应当包括下列内容：
（一）开采河流、河段现状及保护范围；
（二）砂石储量、分布、补给分析；
（三）禁采区、可采区和保留区；
（四）禁采期和可采期；
（五）年度采砂控制总量；
（六）采砂作业方式；
（七）砂场布局；
（八）弃料堆放地点、处理方式和现场清理要求；
（九）采砂影响分析；
（十）采砂机具控制数量和功率要求；
（十一）法律、法规规定的其他内容。
分项义务 · 「河道采砂规划应当包括下列内容：」
-/
def check_4f12ed2a15e7_9 := review .obligation 11
theorem rule_4f12ed2a15e7_9 (xs : List Item) :
    check_4f12ed2a15e7_9 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_4f12ed2a15e7_9 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_4f12ed2a15e7_9 (List.replicate 11 .yes) = .clear := by decide
example : check_4f12ed2a15e7_9 (List.replicate 11 .unknown) = .pending := by decide
example : check_4f12ed2a15e7_9 (List.replicate 10 .no) = .wrongCount := by decide

/- 《普洱市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5acadb963637
原文
第十六条　申领河道采砂许可证应当提交下列材料：
（一）河道采砂许可申请；
（二）营业执照；
（三）符合要求的采砂设备和采砂技术人员的证明材料；
（四）采砂总量、地点、控制高程和范围（附范围图和控制点坐标）；
（五）利用船舶采砂的，船舶、船员的有效证书和证件；
（六）采砂污水处理、堆砂场设置、河道修复方案；
（七）法律、法规规定的其他材料。
分项义务 · 「申领河道采砂许可证应当提交下列材料：」
-/
def check_4f12ed2a15e7_16 := review .obligation 7
theorem rule_4f12ed2a15e7_16 (xs : List Item) :
    check_4f12ed2a15e7_16 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_4f12ed2a15e7_16 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_4f12ed2a15e7_16 (List.replicate 7 .yes) = .clear := by decide
example : check_4f12ed2a15e7_16 (List.replicate 7 .unknown) = .pending := by decide
example : check_4f12ed2a15e7_16 (List.replicate 6 .no) = .wrongCount := by decide

/- 《普洱市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5acadb963637
原文
第二十条　有下列情形之一的，作出行政许可决定的县（区）人民政府水行政主管部门或者市人民政府水行政主管部门，根据利害关系人的请求或者依据职权，可以撤销行政许可：
（一）以非法方式取得行政许可决定的；
（二）超越法定职权作出准予行政许可决定的；
（三）违反法定程序作出准予行政许可决定的；
（四）依法可以撤销行政许可的其他情形。
依照前款第二项、第三项的规定撤销行政许可，被许可人的合法权益受到损害的，行政机关应当依法给予赔偿。
列举情形之一 · 「有下列情形之一的，作出行政许可决定的县（区）人民政府水行政主管部门或者市人民政府水行政主管部门，根据利害关系人的请求或者依据职权，可以撤销行政许可：」
-/
def check_4f12ed2a15e7_20 := review .alternative 4
theorem rule_4f12ed2a15e7_20 (xs : List Item) :
    check_4f12ed2a15e7_20 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_4f12ed2a15e7_20 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_4f12ed2a15e7_20 (List.replicate 4 .no) = .clear := by decide
example : check_4f12ed2a15e7_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_4f12ed2a15e7_20 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《普洱市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b1189e52be7
原文
第二条　本条例适用于本市行政区域内的物业管理活动及其监督管理。
本条例所称物业管理，是指业主通过选聘物业服务人或者自行管理的形式，对物业管理区域内的建筑物及其配套、附属设施设备和有关场地进行维修、养护、管理，维护环境卫生和相关秩序的活动。
物业服务人包括物业服务企业和其他管理人。
地域和事项 · 「本条例适用于本市行政区域内的物业管理活动及其监督管理。」
-/
def domain_445492ab2ce7_2 : Domain := ⟨"云南省", "普洱市", "的物业管理活动及其监督管理", false⟩
def check_445492ab2ce7_2 := route domain_445492ab2ce7_2
theorem rule_445492ab2ce7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_445492ab2ce7_2 p c fact other = .included ↔ territory domain_445492ab2ce7_2 p c ∧
    fact domain_445492ab2ce7_2.subject = .yes ∧ (domain_445492ab2ce7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_445492ab2ce7_2 p c fact other
example : check_445492ab2ce7_2 "云南省" "普洱市" (fun _ => .yes) .no = .included := by decide
example : check_445492ab2ce7_2 "云南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_445492ab2ce7_2 "云南省" "普洱市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《普洱市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b1189e52be7
原文
第七条　乡（镇）人民政府、街道办事处履行下列职责：
（一）指导、协调、监督本辖区内业主大会的设立和业主委员会的选举、换届；
（二）指导、监督业主大会和业主委员会的日常工作；
（三）指导物业管理委员会有关工作；
（四）参加物业承接查验，指导行政区域内物业管理项目的移交和接管工作；
（五）协助开展行政区域内物业服务人信用信息的采集和核查工作；
（六）协调物业管理与社区管理、社区服务的关系；
（七）法律、法规规定的其他职责。
村（居）民委员会协助乡（镇）人民政府、街道办事处开展物业管理具体工作。
分项义务 · 「乡（镇）人民政府、街道办事处履行下列职责：」
-/
def check_445492ab2ce7_7 := review .obligation 7
theorem rule_445492ab2ce7_7 (xs : List Item) :
    check_445492ab2ce7_7 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_445492ab2ce7_7 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_445492ab2ce7_7 (List.replicate 7 .yes) = .clear := by decide
example : check_445492ab2ce7_7 (List.replicate 7 .unknown) = .pending := by decide
example : check_445492ab2ce7_7 (List.replicate 6 .no) = .wrongCount := by decide

/- 《普洱市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b1189e52be7
原文
第十五条　业主委员会委员、候补委员应当是物业管理区域内的业主，并具有完全民事行为能力，遵纪守法，热心公益，责任心强，有一定的组织协调能力。
有下列情形之一的，不得担任业主委员会委员、候补委员：
（一）因故意犯罪被判处刑罚；
（二）具有严重的个人不良信用记录或者严重违反社会公德造成恶劣影响；
（三）本人及其近亲属与为本物业管理区域提供物业服务的物业服务人有利害关系；
（四）其他不宜担任的情形。
鼓励和支持物业管理区域内符合本条规定条件的，具有中国共产党党员身份的业主，参选业主委员会委员或者候补委员。
列举情形之一 · 「有下列情形之一的，不得担任业主委员会委员、候补委员：」
-/
def check_445492ab2ce7_15 := review .alternative 4
theorem rule_445492ab2ce7_15 (xs : List Item) :
    check_445492ab2ce7_15 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_445492ab2ce7_15 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_445492ab2ce7_15 (List.replicate 4 .no) = .clear := by decide
example : check_445492ab2ce7_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_445492ab2ce7_15 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《普洱市茶马古道文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b07090ef031ee
原文
第二条　本市行政区域内茶马古道文化遗产的保护和利用，适用本条例。
本条例所称茶马古道文化遗产，是指普洱市境内，在历史发展过程中形成的，具有历史、文学、艺术、科学等价值的茶马古道遗址遗迹，以及其他与茶马古道相关的物质文化和非物质文化遗产。
法律、法规对属于茶马古道文化遗产的文物、非物质文化遗产、历史文化名城名镇名村、历史文化街区和历史建筑、传统村落、风景名胜区等已有规定的，从其规定。
地域和事项 · 「本市行政区域内茶马古道文化遗产的保护和利用，适用本条例。」
-/
def domain_a6f9c0e63912_2 : Domain := ⟨"云南省", "普洱市", "茶马古道文化遗产的保护和利用", false⟩
def check_a6f9c0e63912_2 := route domain_a6f9c0e63912_2
theorem rule_a6f9c0e63912_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a6f9c0e63912_2 p c fact other = .included ↔ territory domain_a6f9c0e63912_2 p c ∧
    fact domain_a6f9c0e63912_2.subject = .yes ∧ (domain_a6f9c0e63912_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a6f9c0e63912_2 p c fact other
example : check_a6f9c0e63912_2 "云南省" "普洱市" (fun _ => .yes) .no = .included := by decide
example : check_a6f9c0e63912_2 "云南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a6f9c0e63912_2 "云南省" "普洱市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《普洱市茶马古道文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b07090ef031ee
原文
第十条　茶马古道物质文化遗产由所有人、使用人或者专门管理机构负责日常管护。日常管护责任主体不明确或者有争议的，由县（区）人民政府确定。
日常管护责任主体应当依法履行下列职责：
（一）开展日常巡查、保养、维护；
（二）根据实际需要，开展动态监测，编制并组织实施应急预案；
（三）发现安全隐患，及时采取控制措施，并报告县（区）文化和旅游行政部门；
（四）落实消防安全责任制，整改消防隐患、维护消防设施、预防火灾、报告火警；
（五）配合有关部门制定保护措施、开展监督检查、修缮保养和宣传展示等；
（六）法律、法规规定的其他职责。
市、县（区）文化和旅游行政部门以及其他有关部门应当指导、督促日常管护责任主体履行职责。
分项义务 · 「日常管护责任主体应当依法履行下列职责：」
-/
def check_a6f9c0e63912_10 := review .obligation 6
theorem rule_a6f9c0e63912_10 (xs : List Item) :
    check_a6f9c0e63912_10 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_a6f9c0e63912_10 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_a6f9c0e63912_10 (List.replicate 6 .yes) = .clear := by decide
example : check_a6f9c0e63912_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_a6f9c0e63912_10 (List.replicate 5 .no) = .wrongCount := by decide

end LocalLaw.Supplement
