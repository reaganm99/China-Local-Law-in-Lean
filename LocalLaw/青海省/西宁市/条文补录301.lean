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

/- 《西宁市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe940a3fbf
原文
第二条　本条例适用于本市行政区域内城建档案的管理。
地域和事项 · 「本条例适用于本市行政区域内城建档案的管理。」
-/
def domain_a064dd8dea17_2 : Domain := ⟨"青海省", "西宁市", "城建档案的管理", false⟩
def check_a064dd8dea17_2 := route domain_a064dd8dea17_2
theorem rule_a064dd8dea17_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a064dd8dea17_2 p c fact other = .included ↔ territory domain_a064dd8dea17_2 p c ∧
    fact domain_a064dd8dea17_2.subject = .yes ∧ (domain_a064dd8dea17_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a064dd8dea17_2 p c fact other
example : check_a064dd8dea17_2 "青海省" "西宁市" (fun _ => .yes) .no = .included := by decide
example : check_a064dd8dea17_2 "青海省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a064dd8dea17_2 "青海省" "西宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西宁市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe940a3fbf
原文
第十一条　移交城建档案，应当符合下列规定：
（一）档案材料要完整、准确、系统、符合接收标准；
（二）档案材料应当是原件，仅有一份的前期管理性文件，如建设工程规划许可证、建设用地规划许可证、建设工程施工许可证、选址意见书和国有土地使用证等，可以是副本或者复制件，但须注明原件的存放地点，并加盖公章；
（三）建设工程竣工图应当与工程实体相符，并加盖竣工图章，签字手续完备；
（四）档案材料的整理按照建设程序分别组卷，按照不同专业及工序排列，使用规格统一的档案装具；
（五）其他规定。
分项义务 · 「移交城建档案，应当符合下列规定：」
-/
def check_a064dd8dea17_11 := review .obligation 5
theorem rule_a064dd8dea17_11 (xs : List Item) :
    check_a064dd8dea17_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_a064dd8dea17_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_a064dd8dea17_11 (List.replicate 5 .yes) = .clear := by decide
example : check_a064dd8dea17_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_a064dd8dea17_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《西宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3197ec77157f
原文
第十条　公安机关应当履行下列职责：
（一）办理养犬登记；
（二）捕杀狂犬；
（三）查处犬只扰民、犬只恐吓他人、犬只伤害他人等违反治安管理和犯罪的行为；
（四）查处未经登记养犬、违法携带犬只出户等行为；
（五）法律、法规规定的其他职责。
分项义务 · 「公安机关应当履行下列职责：」
-/
def check_b4919a16664c_10 := review .obligation 5
theorem rule_b4919a16664c_10 (xs : List Item) :
    check_b4919a16664c_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b4919a16664c_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b4919a16664c_10 (List.replicate 5 .yes) = .clear := by decide
example : check_b4919a16664c_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_b4919a16664c_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《西宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3197ec77157f
原文
第十一条　农业农村主管部门应当履行下列职责：
（一）负责犬类狂犬疫苗的免疫登记、备案和效果评估，发放犬类免疫证；
（二）负责犬只检疫，根据检疫申报和检疫结果依法对犬只出具检疫合格证明；
（三）建立犬只疫情监测网络，对犬只进行疫病监测；
（四）依法监督管理犬只诊疗、规模养殖和无害化处理等活动，负责无害化处理场所建设；
（五）依法审查和监督管理犬只规模养殖、收容及无害化处理场所的动物防疫条件执行情况；
（六）法律、法规规定的其他职责。
分项义务 · 「农业农村主管部门应当履行下列职责：」
-/
def check_b4919a16664c_11 := review .obligation 6
theorem rule_b4919a16664c_11 (xs : List Item) :
    check_b4919a16664c_11 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b4919a16664c_11 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b4919a16664c_11 (List.replicate 6 .yes) = .clear := by decide
example : check_b4919a16664c_11 (List.replicate 6 .unknown) = .pending := by decide
example : check_b4919a16664c_11 (List.replicate 5 .no) = .wrongCount := by decide

/- 《西宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3197ec77157f
原文
第十三条　城市管理主管部门应当履行下列职责：
（一）查处影响城市市容和环境卫生的养犬行为；
（二）查处违法占道进行犬只经营活动的行为；
（三）配合公安机关查处违法携带犬只出户的行为；
（四）指导和监督公共场所设置犬只禁入标识；
（五）法律、法规规定的其他职责。
分项义务 · 「城市管理主管部门应当履行下列职责：」
-/
def check_b4919a16664c_13 := review .obligation 5
theorem rule_b4919a16664c_13 (xs : List Item) :
    check_b4919a16664c_13 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b4919a16664c_13 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b4919a16664c_13 (List.replicate 5 .yes) = .clear := by decide
example : check_b4919a16664c_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_b4919a16664c_13 (List.replicate 4 .no) = .wrongCount := by decide

/- 《西宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3197ec77157f
原文
第二十二条　养犬人应当遵守下列规定：
（一）不得放任犬吠影响他人正常生活；
（二）不得放任、驱使犬只恐吓、伤害他人；
（三）不得放任犬只在城市道路上影响交通秩序和安全；
（四）不得携带烈性犬只、大型犬只进入城市市区和县人民政府所在城镇内；
（五）不得放任犬只影响环境卫生、破坏公共设施；
（六）不得虐待、遗弃饲养的犬只；
（七）法律、法规的其他规定。
分项义务 · 「养犬人应当遵守下列规定：」
-/
def check_b4919a16664c_22 := review .obligation 7
theorem rule_b4919a16664c_22 (xs : List Item) :
    check_b4919a16664c_22 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_b4919a16664c_22 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_b4919a16664c_22 (List.replicate 7 .yes) = .clear := by decide
example : check_b4919a16664c_22 (List.replicate 7 .unknown) = .pending := by decide
example : check_b4919a16664c_22 (List.replicate 6 .no) = .wrongCount := by decide

/- 《西宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efc43a625b2c
原文
第九条　客运出租汽车应当符合下列规定：
（一）喷涂车身颜色和标识；
（二）安装具有有效合格证明的计程计价设备，设置客运出租汽车运营状态的标志；
（三）安装具有行驶记录功能的车辆卫星定位装置、应急报警装置；
（四）配备消防器材；
（五）在车辆醒目位置标明运价标准、乘客须知、经营者名称和服务监督电话；
（六）保持车辆整洁卫生；
（七）法律、法规规定的其他要求。
分项义务 · 「客运出租汽车应当符合下列规定：」
-/
def check_8dfa612722eb_9 := review .obligation 7
theorem rule_8dfa612722eb_9 (xs : List Item) :
    check_8dfa612722eb_9 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_8dfa612722eb_9 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_8dfa612722eb_9 (List.replicate 7 .yes) = .clear := by decide
example : check_8dfa612722eb_9 (List.replicate 7 .unknown) = .pending := by decide
example : check_8dfa612722eb_9 (List.replicate 6 .no) = .wrongCount := by decide

/- 《西宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efc43a625b2c
原文
第十六条　出租汽车经营者应当遵守下列规定：
（一）保证运营车辆性能良好；
（二）按照国家相关标准运营服务；
（三）保障聘用人员合法权益，依法与其签订劳动合同或者经营合同；
（四）对驾驶员等从业人员进行培训教育和监督管理，纠正驾驶员私自转包经营等违法行为；
（五）不得将出租汽车交给未经从业资格注册的人员运营；
（六）建立健全运营管理、安全生产管理、车辆技术管理、服务质量管理、教育培训等制度；
（七）运营车辆投保机动车第三者责任强制险、承运人责任险、商业第三者责任险等必要保险；
（八）遵守道路运输安全事故报告制度，发生道路运输安全事故的，应当及时上报事故发生地公安机关交通管理部门和交通运输主管部门，不得瞒报或者迟报；
（九）法律、法规规定的其他要求。
分项义务 · 「出租汽车经营者应当遵守下列规定：」
-/
def check_8dfa612722eb_16 := review .obligation 9
theorem rule_8dfa612722eb_16 (xs : List Item) :
    check_8dfa612722eb_16 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_8dfa612722eb_16 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_8dfa612722eb_16 (List.replicate 9 .yes) = .clear := by decide
example : check_8dfa612722eb_16 (List.replicate 9 .unknown) = .pending := by decide
example : check_8dfa612722eb_16 (List.replicate 8 .no) = .wrongCount := by decide

/- 《西宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efc43a625b2c
原文
第十七条　出租汽车驾驶员应当遵守下列规定：
（一）做好运营前例行检查，保持车辆设施、设备完好，车容整洁，备齐发票、备足零钱；
（二）衣着整洁，语言文明，主动问候，提醒乘客系好安全带；
（三）根据乘客意愿升降车窗玻璃及使用空调、音响、视频等服务设备；
（四）乘客携带行李时，主动帮助乘客取放行李；
（五）主动协助老、幼、病、残、孕等乘客上下车；
（六）不得在车内吸烟，忌食有异味的食物；
（七）随车携带道路运输证、从业资格证；
（八）按照乘客指定的目的地选择合理路线行驶，不得拒载、议价、途中甩客、故意绕道行驶；
（九）在机场、火车站、汽车客运站、公共交通枢纽等客流集散地载客时应当文明排队，服从调度，不得违反规定在非指定区域揽客；
（十）未经乘客同意不得搭载其他乘客；
（十一）按规定使用计程计价设备，执行收费标准并主动出具有效车费票据；
（十二）发现乘客遗失财物，设法及时归还失主，无法找到失主的，及时上交交通运输主管部门或者公安部门处理，不得私自留存；
（十三）遵守道路交通安全法规，文明驾驶、礼让行车；
（十四）法律、法规规定的其他要求。
分项义务 · 「出租汽车驾驶员应当遵守下列规定：」
-/
def check_8dfa612722eb_17 := review .obligation 14
theorem rule_8dfa612722eb_17 (xs : List Item) :
    check_8dfa612722eb_17 xs = .unmet ↔ xs.length = 14 ∧ Item.no ∈ xs :=
  finding_iff .obligation 14 xs
example : check_8dfa612722eb_17 (.no :: List.replicate 13 .unknown) = .unmet := by decide
example : check_8dfa612722eb_17 (List.replicate 14 .yes) = .clear := by decide
example : check_8dfa612722eb_17 (List.replicate 14 .unknown) = .pending := by decide
example : check_8dfa612722eb_17 (List.replicate 13 .no) = .wrongCount := by decide

/- 《西宁市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f401537f76e2
原文
第五条　南北山绿化主管部门主管全市南北山绿化和综合开发工作，研究决定南北山绿化工作的重大事项，履行下列职责：
（一）组织、指导、协调和考核南北山绿化管理工作，督导南北山绿化规划的实施；
（二）划定绿化承包责任区，确定承包方，签订目标责任书，分解下达绿化任务；
（三）对承包方提供技术指导、培训和咨询等服务，对承包方的绿化工作进行检查和考核，审核承包方的基本建设、景区景点建设、生态旅游开发和多种经营项目，协调督促有关部门办理林权和土地确权的颁证工作；
（四）筹措造林工程及管护资金，协调实施供水、供电、灌溉、道路、通讯等绿化基础设施建设项目。
区（县）人民政府应当按照职责分工负责本行政区域内南北山绿化建设及其管理工作。
林草、发展改革、城乡建设、自然资源规划、生态环境、水务、民政、公安、应急等主管部门和相关公共服务企业应当依照有关法律、法规的规定，在各自的职责范围内做好南北山绿化工作。
分项义务 · 「南北山绿化主管部门主管全市南北山绿化和综合开发工作，研究决定南北山绿化工作的重大事项，履行下列职责：」
-/
def check_313ea1f1c963_5 := review .obligation 4
theorem rule_313ea1f1c963_5 (xs : List Item) :
    check_313ea1f1c963_5 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_313ea1f1c963_5 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_313ea1f1c963_5 (List.replicate 4 .yes) = .clear := by decide
example : check_313ea1f1c963_5 (List.replicate 4 .unknown) = .pending := by decide
example : check_313ea1f1c963_5 (List.replicate 3 .no) = .wrongCount := by decide

/- 《西宁市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f401537f76e2
原文
第九条　南北山绿化规划区域内的土地可以依法承包给承包方进行绿化，承包方应当履行下列义务：
（一）建立健全绿化组织机构，落实领导责任，确定专职现场负责人；
（二）根据南北山绿化主管部门下达的绿化任务，制定具体实施方案，落实管护措施并组织实施，保质保量完成绿化任务；
（三）做好林地灌溉和林木抚育管护工作，及时防治林业有害生物，保证林木成活率达到85%以上；
（四）维修养护好水利、道路等基础设施，修建管护房、微小型配套灌溉设施和便道；
（五）做好防火、防汛、抗旱及防盗工作，加强安全生产工作；
（六）承包合同中约定的其他义务。
分项义务 · 「南北山绿化规划区域内的土地可以依法承包给承包方进行绿化，承包方应当履行下列义务：」
-/
def check_313ea1f1c963_9 := review .obligation 6
theorem rule_313ea1f1c963_9 (xs : List Item) :
    check_313ea1f1c963_9 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_313ea1f1c963_9 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_313ea1f1c963_9 (List.replicate 6 .yes) = .clear := by decide
example : check_313ea1f1c963_9 (List.replicate 6 .unknown) = .pending := by decide
example : check_313ea1f1c963_9 (List.replicate 5 .no) = .wrongCount := by decide

/- 《西宁市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd9a6181729
原文
第二条　本条例适用于本市行政区域内噪声污染的防治。
地域和事项 · 「本条例适用于本市行政区域内噪声污染的防治。」
-/
def domain_c2cb99ba4d3c_2 : Domain := ⟨"青海省", "西宁市", "噪声污染的防治", false⟩
def check_c2cb99ba4d3c_2 := route domain_c2cb99ba4d3c_2
theorem rule_c2cb99ba4d3c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c2cb99ba4d3c_2 p c fact other = .included ↔ territory domain_c2cb99ba4d3c_2 p c ∧
    fact domain_c2cb99ba4d3c_2.subject = .yes ∧ (domain_c2cb99ba4d3c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c2cb99ba4d3c_2 p c fact other
example : check_c2cb99ba4d3c_2 "青海省" "西宁市" (fun _ => .yes) .no = .included := by decide
example : check_c2cb99ba4d3c_2 "青海省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c2cb99ba4d3c_2 "青海省" "西宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西宁市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8ba71e970330
原文
第二条　本条例适用于本市行政区域内城市供水用水及其相关管理活动。
本条例所称的城市供水是指城市公共供水、自建设施供水和生活饮用水二次供水。
地域和事项 · 「本条例适用于本市行政区域内城市供水用水及其相关管理活动。」
-/
def domain_a9b90ffd6e59_2 : Domain := ⟨"青海省", "西宁市", "城市供水用水及其相关管理活动", false⟩
def check_a9b90ffd6e59_2 := route domain_a9b90ffd6e59_2
theorem rule_a9b90ffd6e59_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a9b90ffd6e59_2 p c fact other = .included ↔ territory domain_a9b90ffd6e59_2 p c ∧
    fact domain_a9b90ffd6e59_2.subject = .yes ∧ (domain_a9b90ffd6e59_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a9b90ffd6e59_2 p c fact other
example : check_a9b90ffd6e59_2 "青海省" "西宁市" (fun _ => .yes) .no = .included := by decide
example : check_a9b90ffd6e59_2 "青海省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a9b90ffd6e59_2 "青海省" "西宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西宁市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8ba71e970330
原文
第二十一条　供水企业应当遵守下列规定：
（一）依法取得卫生许可证等；
（二）有符合国家标准的取水、制水、输配水设施；
（三）具备国家规定的水质检测能力，能够开展与供水规模相适应的原水和供水水质检测；
（四）供水水质、水压符合国家规定的标准，保障安全正常供水；
（五）从事制水、水泵运行、水质检验等岗位的人员应当经健康体检和专业培训合格，持证上岗；
（六）有健全的安全生产责任制度，配备专职安全生产管理人员；
（七）定期检查、维护公共供水设施，推动城市供水管网的升级改造；
（八）建立经营服务信息公开制度，定期公开水质、水压、流量、水价、供水成本等相关信息；
（九）按照国家规定和相关技术规范购置、安装和更换公共供水设施；
（十）建立投诉、查询专线和投诉处理机制，及时答复、处理用户反映的供水问题；
（十一）接受供水、卫生健康、生态环境、市场监督等有关行政管理部门的监督检查；
（十二）法律、法规规定的其他义务。
分项义务 · 「供水企业应当遵守下列规定：」
-/
def check_a9b90ffd6e59_21 := review .obligation 12
theorem rule_a9b90ffd6e59_21 (xs : List Item) :
    check_a9b90ffd6e59_21 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_a9b90ffd6e59_21 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_a9b90ffd6e59_21 (List.replicate 12 .yes) = .clear := by decide
example : check_a9b90ffd6e59_21 (List.replicate 12 .unknown) = .pending := by decide
example : check_a9b90ffd6e59_21 (List.replicate 11 .no) = .wrongCount := by decide

/- 《西宁市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8ba71e970330
原文
第三十四条　任何单位和个人不得从事下列行为：
（一）在城市公共供水管网上私自取水；
（二）改装、损坏、干扰、私装注册水表；
（三）擅自改变用水性质和用水范围；
（四）转供城市供水；
（五）设置障碍物或者占压物，影响水表抄读；
（六）对智能用水计量器具屏蔽信号、损坏传输线路或者非法充值后取水；
（七）阻拦、妨碍供水抢修工作。
分项禁止 · 「任何单位和个人不得从事下列行为：」
-/
def check_a9b90ffd6e59_34 := review .prohibition 7
theorem rule_a9b90ffd6e59_34 (xs : List Item) :
    check_a9b90ffd6e59_34 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_a9b90ffd6e59_34 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_a9b90ffd6e59_34 (List.replicate 7 .no) = .clear := by decide
example : check_a9b90ffd6e59_34 (List.replicate 7 .unknown) = .pending := by decide
example : check_a9b90ffd6e59_34 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《西宁市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443a064176cde
原文
第二条　本条例适用于本市行政区域内城市地下综合管廊的规划、建设、运营、维护和监督管理活动。
本条例所称城市地下综合管廊（以下简称管廊），是指建于城市地下用于容纳两类及以上城市工程管线并满足人员运行管理和维护需求，由构筑物及附属设施组成的地下空间体，包括干线综合管廊、支线综合管廊。
本条例所称附属设施，是指为保障管廊本体、内部环境、管线运行和人员安全，配套建设的消防、通风、供电、照明、监控与报警、给排水和标识等设施。
地域和事项 · 「本条例适用于本市行政区域内城市地下综合管廊的规划、建设、运营、维护和监督管理活动。」
-/
def domain_fc1a75d9e9cf_2 : Domain := ⟨"青海省", "西宁市", "城市地下综合管廊的规划、建设、运营、维护和监督管理活动", false⟩
def check_fc1a75d9e9cf_2 := route domain_fc1a75d9e9cf_2
theorem rule_fc1a75d9e9cf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fc1a75d9e9cf_2 p c fact other = .included ↔ territory domain_fc1a75d9e9cf_2 p c ∧
    fact domain_fc1a75d9e9cf_2.subject = .yes ∧ (domain_fc1a75d9e9cf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fc1a75d9e9cf_2 p c fact other
example : check_fc1a75d9e9cf_2 "青海省" "西宁市" (fun _ => .yes) .no = .included := by decide
example : check_fc1a75d9e9cf_2 "青海省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fc1a75d9e9cf_2 "青海省" "西宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西宁市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443a064176cde
原文
第二十一条　管廊运营管理单位负责管廊的维护管理，应当履行下列职责：
（一）建立管廊安全管理制度，养护和维修管廊，定期检测、评估，及时妥善处置管廊危险情形；
（二）制定应急预案并定期组织演练；
（三）统筹安排入廊管线的日常维护管理，配合和协助入廊管线单位进行巡查、养护和维修；
（四）对管廊及其安全保护范围和安全控制区内的施工作业进行安全监控，督促建设单位履行相关安全措施，对影响管廊安全的施工行为予以制止，并及时向市城乡建设部门等有关管理部门报告；
（五）法律、法规规定的其他工作职责。
分项义务 · 「管廊运营管理单位负责管廊的维护管理，应当履行下列职责：」
-/
def check_fc1a75d9e9cf_21 := review .obligation 5
theorem rule_fc1a75d9e9cf_21 (xs : List Item) :
    check_fc1a75d9e9cf_21 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_fc1a75d9e9cf_21 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_fc1a75d9e9cf_21 (List.replicate 5 .yes) = .clear := by decide
example : check_fc1a75d9e9cf_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_fc1a75d9e9cf_21 (List.replicate 4 .no) = .wrongCount := by decide

/- 《西宁市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443a064176cde
原文
第二十二条　入廊管线单位负责所属管线的维护管理，应当履行下列职责：
（一）建立管线安全管理制度；
（二）对管线进行巡查维护，确保管线正常运行；
（三）需在管廊内施工作业的，应当制定符合相关要求的施工方案，征得管廊运营管理单位的同意；
（四）制定管线应急预案并报管廊运营管理单位，定期开展应急演练；
（五）及时清理废弃管线；
（六）法律、法规规定的其他工作职责。
分项义务 · 「入廊管线单位负责所属管线的维护管理，应当履行下列职责：」
-/
def check_fc1a75d9e9cf_22 := review .obligation 6
theorem rule_fc1a75d9e9cf_22 (xs : List Item) :
    check_fc1a75d9e9cf_22 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_fc1a75d9e9cf_22 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_fc1a75d9e9cf_22 (List.replicate 6 .yes) = .clear := by decide
example : check_fc1a75d9e9cf_22 (List.replicate 6 .unknown) = .pending := by decide
example : check_fc1a75d9e9cf_22 (List.replicate 5 .no) = .wrongCount := by decide

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文
第二条　本条例适用于本市行政区域内大气污染防治及其监督管理。
地域和事项 · 「本条例适用于本市行政区域内大气污染防治及其监督管理。」
-/
def domain_28e72d5853b2_2 : Domain := ⟨"青海省", "西宁市", "大气污染防治及其监督管理", false⟩
def check_28e72d5853b2_2 := route domain_28e72d5853b2_2
theorem rule_28e72d5853b2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_28e72d5853b2_2 p c fact other = .included ↔ territory domain_28e72d5853b2_2 p c ∧
    fact domain_28e72d5853b2_2.subject = .yes ∧ (domain_28e72d5853b2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_28e72d5853b2_2 p c fact other
example : check_28e72d5853b2_2 "青海省" "西宁市" (fun _ => .yes) .no = .included := by decide
example : check_28e72d5853b2_2 "青海省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_28e72d5853b2_2 "青海省" "西宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西宁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f07250cce707c
原文
第二条　在本市行政区域内从事生产经营活动的单位（以下统称生产经营单位）的安全生产及其监督管理，适用本条例。
地域和事项 · 「在本市行政区域内从事生产经营活动的单位（以下统称生产经营单位）的安全生产及其监督管理，适用本条例。」
-/
def domain_19e1887cc19d_2 : Domain := ⟨"青海省", "西宁市", "从事生产经营活动的单位（以下统称生产经营单位）的安全生产及其监督管理", false⟩
def check_19e1887cc19d_2 := route domain_19e1887cc19d_2
theorem rule_19e1887cc19d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_19e1887cc19d_2 p c fact other = .included ↔ territory domain_19e1887cc19d_2 p c ∧
    fact domain_19e1887cc19d_2.subject = .yes ∧ (domain_19e1887cc19d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_19e1887cc19d_2 p c fact other
example : check_19e1887cc19d_2 "青海省" "西宁市" (fun _ => .yes) .no = .included := by decide
example : check_19e1887cc19d_2 "青海省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_19e1887cc19d_2 "青海省" "西宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西宁市建设工程抗震设防要求和地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d0c13ec81e49
原文
第二条　本条例适用于本市行政区域内建设工程抗震设防要求和地震安全性评价的监督管理。
地域和事项 · 「本条例适用于本市行政区域内建设工程抗震设防要求和地震安全性评价的监督管理。」
-/
def domain_1d9a8cfb5862_2 : Domain := ⟨"青海省", "西宁市", "建设工程抗震设防要求和地震安全性评价的监督管理", false⟩
def check_1d9a8cfb5862_2 := route domain_1d9a8cfb5862_2
theorem rule_1d9a8cfb5862_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1d9a8cfb5862_2 p c fact other = .included ↔ territory domain_1d9a8cfb5862_2 p c ∧
    fact domain_1d9a8cfb5862_2.subject = .yes ∧ (domain_1d9a8cfb5862_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1d9a8cfb5862_2 p c fact other
example : check_1d9a8cfb5862_2 "青海省" "西宁市" (fun _ => .yes) .no = .included := by decide
example : check_1d9a8cfb5862_2 "青海省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1d9a8cfb5862_2 "青海省" "西宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西宁市建设源网荷储一体化新型电力系统示范中心城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b267963a108e2
原文
第二条　本市行政区域内建设源网荷储一体化新型电力系统示范中心城市相关活动，适用本条例。
本条例所称源网荷储一体化新型电力系统示范中心城市（以下简称示范中心城市），是指通过优化整合电源、电网、负荷资源要素，构建以储能为重点，以先进技术突破和体制机制创新为支撑，以高比例新能源供给消纳体系建设为主线，以清洁低碳、安全充裕、经济高效、供需协同、灵活智能为目标的新型电力系统示范中心城市。
地域和事项 · 「本市行政区域内建设源网荷储一体化新型电力系统示范中心城市相关活动，适用本条例。」
-/
def domain_97d706d20909_2 : Domain := ⟨"青海省", "西宁市", "建设源网荷储一体化新型电力系统示范中心城市相关活动", false⟩
def check_97d706d20909_2 := route domain_97d706d20909_2
theorem rule_97d706d20909_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_97d706d20909_2 p c fact other = .included ↔ territory domain_97d706d20909_2 p c ∧
    fact domain_97d706d20909_2.subject = .yes ∧ (domain_97d706d20909_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_97d706d20909_2 p c fact other
example : check_97d706d20909_2 "青海省" "西宁市" (fun _ => .yes) .no = .included := by decide
example : check_97d706d20909_2 "青海省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_97d706d20909_2 "青海省" "西宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西宁市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0b48ae41c71
原文
第九条　禁止吸烟场所的经营者或者管理者应当将禁止吸烟工作纳入本单位的日常管理，具体履行下列职责：
（一）建立禁止吸烟管理制度；
（二）在禁止吸烟场所或者区域内设置明显的禁止吸烟标识和有关主管部门举报、投诉电话标牌；
（三）配备专兼职人员负责禁止吸烟工作，开展经常性检查；
（四）劝阻吸烟者停止吸烟;不听劝阻的，要求其离开该场所；对不听劝阻且不离开的，向有关主管部门举报。
鼓励场所经营者、管理者采用烟雾报警、浓度监测等技术手段，加强对本场所禁烟的管理。
分项义务 · 「禁止吸烟场所的经营者或者管理者应当将禁止吸烟工作纳入本单位的日常管理，具体履行下列职责：」
-/
def check_6468c4915423_9 := review .obligation 4
theorem rule_6468c4915423_9 (xs : List Item) :
    check_6468c4915423_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_6468c4915423_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_6468c4915423_9 (List.replicate 4 .yes) = .clear := by decide
example : check_6468c4915423_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_6468c4915423_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文
第二条　本市行政区域内的文明行为促进活动，适用本条例。
地域和事项 · 「本市行政区域内的文明行为促进活动，适用本条例。」
-/
def domain_c36ce0762149_2 : Domain := ⟨"青海省", "西宁市", "的文明行为促进活动", false⟩
def check_c36ce0762149_2 := route domain_c36ce0762149_2
theorem rule_c36ce0762149_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c36ce0762149_2 p c fact other = .included ↔ territory domain_c36ce0762149_2 p c ∧
    fact domain_c36ce0762149_2.subject = .yes ∧ (domain_c36ce0762149_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c36ce0762149_2 p c fact other
example : check_c36ce0762149_2 "青海省" "西宁市" (fun _ => .yes) .no = .included := by decide
example : check_c36ce0762149_2 "青海省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c36ce0762149_2 "青海省" "西宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西宁市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192700a348173d0
原文
第二条　本市行政区域内的旅游活动以及旅游经营服务、旅游市场监督管理，适用本条例。
地域和事项 · 「本市行政区域内的旅游活动以及旅游经营服务、旅游市场监督管理，适用本条例。」
-/
def domain_282bce5024c0_2 : Domain := ⟨"青海省", "西宁市", "的旅游活动以及旅游经营服务、旅游市场监督管理", false⟩
def check_282bce5024c0_2 := route domain_282bce5024c0_2
theorem rule_282bce5024c0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_282bce5024c0_2 p c fact other = .included ↔ territory domain_282bce5024c0_2 p c ∧
    fact domain_282bce5024c0_2.subject = .yes ∧ (domain_282bce5024c0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_282bce5024c0_2 p c fact other
example : check_282bce5024c0_2 "青海省" "西宁市" (fun _ => .yes) .no = .included := by decide
example : check_282bce5024c0_2 "青海省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_282bce5024c0_2 "青海省" "西宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西宁市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192700a348173d0
原文
第八条　文化旅游主管部门应当依法履行下列职责：
（一）统筹协调旅游市场秩序监管工作，牵头拟订旅游发展规划；
（二）根据职责权限对旅行社的经营行为和导游、领队的服务行为实施管理和监督；
（三）负责旅游行业信用体系建设；
（四）指导旅游市场经营主体服务质量评估；
（五）负责旅游经济运行数据监测；
（六）参加旅游市场安全事故的调查；
（七）法律、法规规定的其他职责。
分项义务 · 「文化旅游主管部门应当依法履行下列职责：」
-/
def check_282bce5024c0_8 := review .obligation 7
theorem rule_282bce5024c0_8 (xs : List Item) :
    check_282bce5024c0_8 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_282bce5024c0_8 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_282bce5024c0_8 (List.replicate 7 .yes) = .clear := by decide
example : check_282bce5024c0_8 (List.replicate 7 .unknown) = .pending := by decide
example : check_282bce5024c0_8 (List.replicate 6 .no) = .wrongCount := by decide

/- 《西宁市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192700a348173d0
原文
第九条　市场监督管理部门应当依法履行下列职责：
（一）对纳入《特种设备目录》的大型游乐设施等特种设备进行监督检查；
（二）查处旅游市场价格违法行为、旅游市场网络交易违法行为、旅游经营者侵害消费者合法权益的行为；
（三）查处制售假冒伪劣旅游商品、发布虚假旅游广告、商业贿赂等不正当竞争行为；
（四）法律、法规规定的其他职责。
分项义务 · 「市场监督管理部门应当依法履行下列职责：」
-/
def check_282bce5024c0_9 := review .obligation 4
theorem rule_282bce5024c0_9 (xs : List Item) :
    check_282bce5024c0_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_282bce5024c0_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_282bce5024c0_9 (List.replicate 4 .yes) = .clear := by decide
example : check_282bce5024c0_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_282bce5024c0_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《西宁市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192700a348173d0
原文
第十条　林业和草原主管部门应当依法履行下列职责：
（一）对森林公园、湿地公园、自然保护区、风景名胜区、自然遗产地等自然保护地的安全及森林草原防火进行监督管理；
（二）对各类自然保护地的旅游线路划定、游客容量、设施建设等进行监督管理；
（三）根据职责权限对城市公园的安全、接待游客最大承载量等进行监督管理；
（四）法律、法规规定的其他职责。
分项义务 · 「林业和草原主管部门应当依法履行下列职责：」
-/
def check_282bce5024c0_10 := review .obligation 4
theorem rule_282bce5024c0_10 (xs : List Item) :
    check_282bce5024c0_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_282bce5024c0_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_282bce5024c0_10 (List.replicate 4 .yes) = .clear := by decide
example : check_282bce5024c0_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_282bce5024c0_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《西宁市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192700a348173d0
原文
第十一条　应急主管部门应当依法履行下列职责：
（一）对旅游市场安全工作履行综合监督管理；
（二）组织指导旅游生产安全事故的调查处理，开展自然灾害类突发事件的调查评估；
（三）法律、法规规定的其他职责。
分项义务 · 「应急主管部门应当依法履行下列职责：」
-/
def check_282bce5024c0_11 := review .obligation 3
theorem rule_282bce5024c0_11 (xs : List Item) :
    check_282bce5024c0_11 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_282bce5024c0_11 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_282bce5024c0_11 (List.replicate 3 .yes) = .clear := by decide
example : check_282bce5024c0_11 (List.replicate 3 .unknown) = .pending := by decide
example : check_282bce5024c0_11 (List.replicate 2 .no) = .wrongCount := by decide

/- 《西宁市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192700a348173d0
原文
第十二条　气象主管机构应当依法履行下列职责：
（一）负责气象预报预警，提供旅游气象服务；
（二）会同有关部门指导无人驾驶自由气球和系留气球活动安全生产监督管理工作，负责无人驾驶自由气球和系留气球活动审批监督管理；
（三）指导景区雷电灾害防范工作；
（四）法律、法规规定的其他职责。
分项义务 · 「气象主管机构应当依法履行下列职责：」
-/
def check_282bce5024c0_12 := review .obligation 4
theorem rule_282bce5024c0_12 (xs : List Item) :
    check_282bce5024c0_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_282bce5024c0_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_282bce5024c0_12 (List.replicate 4 .yes) = .clear := by decide
example : check_282bce5024c0_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_282bce5024c0_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《西宁市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192700a348173d0
原文
第十三条　城乡建设主管部门应当依法履行下列职责：
（一）对旅游建设工程的建筑安全及消防设计审查、消防验收、备案和抽查进行监督管理；
（二）督促城镇燃气经营企业对使用燃气的旅游场所定期开展燃气设施安全检查；
（三）牵头负责对历史文化名城、名镇、名村的保护和监督管理；
（四）法律、法规规定的其他职责。
分项义务 · 「城乡建设主管部门应当依法履行下列职责：」
-/
def check_282bce5024c0_13 := review .obligation 4
theorem rule_282bce5024c0_13 (xs : List Item) :
    check_282bce5024c0_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_282bce5024c0_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_282bce5024c0_13 (List.replicate 4 .yes) = .clear := by decide
example : check_282bce5024c0_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_282bce5024c0_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《西宁市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192700a348173d0
原文
第十四条　公安机关应当依法履行下列职责：
（一）查处侵害旅游者权益，强迫消费、敲诈勒索等违法行为；
（二）维护旅游市场治安秩序，查处侵犯旅游者人身权利、财产权利的行为；
（三）负责住宿业（旅馆业）的治安监督管理；
（四）负责道路交通安全管理；
（五）对相关大型群众性活动实施安全管理；
（六）法律、法规规定的其他职责。
分项义务 · 「公安机关应当依法履行下列职责：」
-/
def check_282bce5024c0_14 := review .obligation 6
theorem rule_282bce5024c0_14 (xs : List Item) :
    check_282bce5024c0_14 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_282bce5024c0_14 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_282bce5024c0_14 (List.replicate 6 .yes) = .clear := by decide
example : check_282bce5024c0_14 (List.replicate 6 .unknown) = .pending := by decide
example : check_282bce5024c0_14 (List.replicate 5 .no) = .wrongCount := by decide

/- 《西宁市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192700a348173d0
原文
第十五条　商务主管部门应当依法履行下列职责：
（一）指导、督促大型商业综合体履行安全生产主体责任；
（二）负责对各类餐饮、住宿业的行业指导，配合有关部门做好安全生产管理工作；
（三）法律、法规规定的其他职责。
分项义务 · 「商务主管部门应当依法履行下列职责：」
-/
def check_282bce5024c0_15 := review .obligation 3
theorem rule_282bce5024c0_15 (xs : List Item) :
    check_282bce5024c0_15 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_282bce5024c0_15 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_282bce5024c0_15 (List.replicate 3 .yes) = .clear := by decide
example : check_282bce5024c0_15 (List.replicate 3 .unknown) = .pending := by decide
example : check_282bce5024c0_15 (List.replicate 2 .no) = .wrongCount := by decide

/- 《西宁市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192700a348173d0
原文
第十六条　交通运输主管部门应当依法履行下列职责：
（一）负责道路旅客运输交通安全监督管理；
（二）查处道路旅客运输中的违法行为；
（三）法律、法规规定的其他职责。
分项义务 · 「交通运输主管部门应当依法履行下列职责：」
-/
def check_282bce5024c0_16 := review .obligation 3
theorem rule_282bce5024c0_16 (xs : List Item) :
    check_282bce5024c0_16 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_282bce5024c0_16 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_282bce5024c0_16 (List.replicate 3 .yes) = .clear := by decide
example : check_282bce5024c0_16 (List.replicate 3 .unknown) = .pending := by decide
example : check_282bce5024c0_16 (List.replicate 2 .no) = .wrongCount := by decide

/- 《西宁市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192700a348173d0
原文
第十七条　自然资源和规划主管部门应当依法履行下列职责：
（一）督促属地和景区责任单位编制地质灾害防治预案并开展景区地质灾害安全隐患排查；
（二）负责旅游发展新增建设用地审核报批，开展自然资源和规划领域的执法和监督管理；
（三）法律、法规规定的其他职责。
分项义务 · 「自然资源和规划主管部门应当依法履行下列职责：」
-/
def check_282bce5024c0_17 := review .obligation 3
theorem rule_282bce5024c0_17 (xs : List Item) :
    check_282bce5024c0_17 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_282bce5024c0_17 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_282bce5024c0_17 (List.replicate 3 .yes) = .clear := by decide
example : check_282bce5024c0_17 (List.replicate 3 .unknown) = .pending := by decide
example : check_282bce5024c0_17 (List.replicate 2 .no) = .wrongCount := by decide

/- 《西宁市服务行业环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d0a92aa720c4
原文
第八条　服务项目场所的选址应当遵守下列规定：
（一）产生油烟、异味的餐饮项目不得设立在没有设置专门烟道的具有住宅使用功能的楼宇内；
（二）产生噪声、振动污染的娱乐场点、机动车维修厂以及其他超标准排放噪声的加工厂不得设置在具有住宅使用功能的楼宇内；
（三）产生恶臭、异味的服务项目不得设置在住宅小区内。
分项义务 · 「服务项目场所的选址应当遵守下列规定：」
-/
def check_61f8618d7f65_8 := review .obligation 3
theorem rule_61f8618d7f65_8 (xs : List Item) :
    check_61f8618d7f65_8 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_61f8618d7f65_8 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_61f8618d7f65_8 (List.replicate 3 .yes) = .clear := by decide
example : check_61f8618d7f65_8 (List.replicate 3 .unknown) = .pending := by decide
example : check_61f8618d7f65_8 (List.replicate 2 .no) = .wrongCount := by decide

/- 《西宁市服务行业环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d0a92aa720c4
原文
第十七条　服务项目经营者在生产经营活动中，应当遵守下列规定：
（一）产生的油烟，要通过安装净化设施的专门烟道排放；
（二）产生污水的餐饮场所必须设置隔油池或者其他污水处理设施，不得直接排入城市地下排水管网、周围水体或者随意倾倒；
（三）修配加工厂所产生的废油或者其他固体含油废物，不得直接排入城市地下排水管网或者随意倾倒，应当按有关标准集中收集，有效处理；
（四）摄影扩印所产生的废液、废水必须进行无害化处理，不得直接排入城市地下排水管网或者周围水体；
（五）经营活动中不得使用高音广播喇叭或者采用其他发出高噪声的方法招揽顾客；
（六）服务项目的环境保护设施必须保持正常运转，未经生态环境主管部门批准，不得擅自拆除或者闲置。
分项义务 · 「服务项目经营者在生产经营活动中，应当遵守下列规定：」
-/
def check_61f8618d7f65_17 := review .obligation 6
theorem rule_61f8618d7f65_17 (xs : List Item) :
    check_61f8618d7f65_17 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_61f8618d7f65_17 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_61f8618d7f65_17 (List.replicate 6 .yes) = .clear := by decide
example : check_61f8618d7f65_17 (List.replicate 6 .unknown) = .pending := by decide
example : check_61f8618d7f65_17 (List.replicate 5 .no) = .wrongCount := by decide

/- 《西宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f404ed9176fe
原文
第二条　本条例适用于本市行政区域内的殡葬活动及其管理。
地域和事项 · 「本条例适用于本市行政区域内的殡葬活动及其管理。」
-/
def domain_907ec1880fad_2 : Domain := ⟨"青海省", "西宁市", "的殡葬活动及其管理", false⟩
def check_907ec1880fad_2 := route domain_907ec1880fad_2
theorem rule_907ec1880fad_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_907ec1880fad_2 p c fact other = .included ↔ territory domain_907ec1880fad_2 p c ∧
    fact domain_907ec1880fad_2.subject = .yes ∧ (domain_907ec1880fad_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_907ec1880fad_2 p c fact other
example : check_907ec1880fad_2 "青海省" "西宁市" (fun _ => .yes) .no = .included := by decide
example : check_907ec1880fad_2 "青海省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_907ec1880fad_2 "青海省" "西宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f404ed9176fe
原文
第二十七条　土葬区内禁止有下列行为：
（一）占用耕地、林地作墓地；
（二）炒卖、出租、转让墓地或者墓穴使用权；
（三）恢复或者建立宗族墓地；
（四）对国家建设或者农田基本建设中已迁移、平毁的坟墓进行返迁或者重建；
（五）法律、法规禁止的其他行为。
提倡和鼓励将遗体和骨灰深埋，不留坟头。
分项禁止 · 「土葬区内禁止有下列行为：」
-/
def check_907ec1880fad_27 := review .prohibition 5
theorem rule_907ec1880fad_27 (xs : List Item) :
    check_907ec1880fad_27 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_907ec1880fad_27 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_907ec1880fad_27 (List.replicate 5 .no) = .clear := by decide
example : check_907ec1880fad_27 (List.replicate 5 .unknown) = .pending := by decide
example : check_907ec1880fad_27 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《西宁市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e99f2e861f60
原文
第二条　在本市行政区域内从事开发、利用、节约、保护、管理水资源，防治水害，适用本条例。
本条例所称水资源，包括地表水和地下水。
地域和事项 · 「在本市行政区域内从事开发、利用、节约、保护、管理水资源，防治水害，适用本条例。」
-/
def domain_87d5b40165a1_2 : Domain := ⟨"青海省", "西宁市", "从事开发、利用、节约、保护、管理水资源，防治水害", false⟩
def check_87d5b40165a1_2 := route domain_87d5b40165a1_2
theorem rule_87d5b40165a1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_87d5b40165a1_2 p c fact other = .included ↔ territory domain_87d5b40165a1_2 p c ∧
    fact domain_87d5b40165a1_2.subject = .yes ∧ (domain_87d5b40165a1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_87d5b40165a1_2 p c fact other
example : check_87d5b40165a1_2 "青海省" "西宁市" (fun _ => .yes) .no = .included := by decide
example : check_87d5b40165a1_2 "青海省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_87d5b40165a1_2 "青海省" "西宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c6266e2ec70d4
原文
第二条　本市行政区域内消防工作以及相关应急救援工作，适用本条例。
地域和事项 · 「本市行政区域内消防工作以及相关应急救援工作，适用本条例。」
-/
def domain_628a85878e3b_2 : Domain := ⟨"青海省", "西宁市", "消防工作以及相关应急救援工作", false⟩
def check_628a85878e3b_2 := route domain_628a85878e3b_2
theorem rule_628a85878e3b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_628a85878e3b_2 p c fact other = .included ↔ territory domain_628a85878e3b_2 p c ∧
    fact domain_628a85878e3b_2.subject = .yes ∧ (domain_628a85878e3b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_628a85878e3b_2 p c fact other
example : check_628a85878e3b_2 "青海省" "西宁市" (fun _ => .yes) .no = .included := by decide
example : check_628a85878e3b_2 "青海省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_628a85878e3b_2 "青海省" "西宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c6266e2ec70d4
原文
第十四条　使用电动车的单位和个人不得有下列行为：
（一）在人员密集场所内为电动车充电；
（二）携带电动车及其电池进入电梯轿厢，办公楼、住宅楼的内部场所；
（三）在楼梯间、楼道等充电；
（四）法律法规规定的其他违反消防安全的行为。
前款所称电动车，包括电动自行车、电动摩托车、电动三轮车等。
分项禁止 · 「使用电动车的单位和个人不得有下列行为：」
-/
def check_628a85878e3b_14 := review .prohibition 4
theorem rule_628a85878e3b_14 (xs : List Item) :
    check_628a85878e3b_14 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_628a85878e3b_14 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_628a85878e3b_14 (List.replicate 4 .no) = .clear := by decide
example : check_628a85878e3b_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_628a85878e3b_14 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《西宁市湟水流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194438ef0106e6d
原文
第二条　本条例适用于本市行政区域内湟水流域水生态环境保护活动。
本条例所称水生态环境包括水资源、水环境、水生态等。
地域和事项 · 「本条例适用于本市行政区域内湟水流域水生态环境保护活动。」
-/
def domain_6ace1ba4279a_2 : Domain := ⟨"青海省", "西宁市", "湟水流域水生态环境保护活动", false⟩
def check_6ace1ba4279a_2 := route domain_6ace1ba4279a_2
theorem rule_6ace1ba4279a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6ace1ba4279a_2 p c fact other = .included ↔ territory domain_6ace1ba4279a_2 p c ∧
    fact domain_6ace1ba4279a_2.subject = .yes ∧ (domain_6ace1ba4279a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6ace1ba4279a_2 p c fact other
example : check_6ace1ba4279a_2 "青海省" "西宁市" (fun _ => .yes) .no = .included := by decide
example : check_6ace1ba4279a_2 "青海省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6ace1ba4279a_2 "青海省" "西宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文
第二条　本市行政区域内的物业管理及其监督活动，适用本条例。
本条例所称物业管理，是指业主通过选聘物业服务人或者自行管理等形式，对物业服务区域内的建筑物、构筑物及其配套设施设备和相关场地进行维修、养护和管理，维护环境卫生和相关秩序的活动。
地域和事项 · 「本市行政区域内的物业管理及其监督活动，适用本条例。」
-/
def domain_0e50ab69a8e7_2 : Domain := ⟨"青海省", "西宁市", "的物业管理及其监督活动", false⟩
def check_0e50ab69a8e7_2 := route domain_0e50ab69a8e7_2
theorem rule_0e50ab69a8e7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0e50ab69a8e7_2 p c fact other = .included ↔ territory domain_0e50ab69a8e7_2 p c ∧
    fact domain_0e50ab69a8e7_2.subject = .yes ∧ (domain_0e50ab69a8e7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0e50ab69a8e7_2 p c fact other
example : check_0e50ab69a8e7_2 "青海省" "西宁市" (fun _ => .yes) .no = .included := by decide
example : check_0e50ab69a8e7_2 "青海省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0e50ab69a8e7_2 "青海省" "西宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文
第十六条　业主应当履行下列义务：
（一）遵守临时管理规约、管理规约、业主大会议事规则；
（二）遵守物业管理区域内物业共有共用区域、部位或者设施设备的使用、公共秩序和环境卫生的维护以及应对突发事件等方面的规章制度；
（三）执行业主大会的决定和业主大会授权业主委员会或者物业管理委员会作出的决定；
（四）按照有关规定交纳专项维修资金；
（五）按照约定向物业服务人支付物业费；
（六）遵守房屋装饰装修的规定；
（七）支持和配合物业服务人的合法经营和管理活动；
（八）履行房屋安全使用责任；
（九）履行生活垃圾分类投放主体责任，按照规定分类投放生活垃圾；
（十）法律、法规规定的其他义务。
业主对建筑物专有部分以外的共有部分，享有权利，承担义务；不得以放弃权利为由不履行义务。
分项义务 · 「业主应当履行下列义务：」
-/
def check_0e50ab69a8e7_16 := review .obligation 10
theorem rule_0e50ab69a8e7_16 (xs : List Item) :
    check_0e50ab69a8e7_16 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_0e50ab69a8e7_16 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_0e50ab69a8e7_16 (List.replicate 10 .yes) = .clear := by decide
example : check_0e50ab69a8e7_16 (List.replicate 10 .unknown) = .pending := by decide
example : check_0e50ab69a8e7_16 (List.replicate 9 .no) = .wrongCount := by decide

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文
第二十七条　业主委员会是业主大会的执行机构，接受业主大会和业主的监督，并履行下列职责：
（一）执行业主大会决定和决议，维护业主共同利益；
（二）代表业主与业主大会选聘的物业服务人签订物业服务合同，与解聘的物业服务人进行交接；
（三）监督物业服务人履行物业服务合同，使其按照服务内容和服务标准提供服务；
（四）召集业主大会会议，报告年度物业管理实施情况、业主委员会履职情况；
（五）监督管理规约的实施，对业主、物业使用人违反管理规约的行为进行制止；
（六）拟定共有部分、共有资金使用与管理办法；
（七）监督专项维修资金的使用以及组织专项维修资金的续筹；
（八）在物业管理区域内配合行政执法机关开展执法工作；
（九）配合、支持社区居（村）民委员会依法履行职责，并接受其指导和监督；
（十）及时了解业主、物业使用人的意见和建议，督促业主交纳物业服务费用；
（十一）制作和保管会议记录、共有物业部分的档案、会计凭证和账簿、财务报表等有关文件；
（十二）定期向业主通报工作情况，每半年公示共有资金的使用情况和业主委员会委员、候补委员交纳物业服务费、停车费情况；
（十三）协调解决因物业使用、维护和管理产生的纠纷；
（十四）法律、法规以及业主大会赋予的其他职责。
业主委员会不得擅自决定本条例第二十二条第一项规定事项；业主大会不得授权业主委员会决定本条例第二十二条第一项规定事项。
分项义务 · 「业主委员会是业主大会的执行机构，接受业主大会和业主的监督，并履行下列职责：」
-/
def check_0e50ab69a8e7_27 := review .obligation 14
theorem rule_0e50ab69a8e7_27 (xs : List Item) :
    check_0e50ab69a8e7_27 xs = .unmet ↔ xs.length = 14 ∧ Item.no ∈ xs :=
  finding_iff .obligation 14 xs
example : check_0e50ab69a8e7_27 (.no :: List.replicate 13 .unknown) = .unmet := by decide
example : check_0e50ab69a8e7_27 (List.replicate 14 .yes) = .clear := by decide
example : check_0e50ab69a8e7_27 (List.replicate 14 .unknown) = .pending := by decide
example : check_0e50ab69a8e7_27 (List.replicate 13 .no) = .wrongCount := by decide

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文
第二十九条　业主委员会委员不得有下列行为：
（一）阻挠、妨碍业主大会行使职权或者拒不执行业主大会决定；
（二）虚构、转移、隐匿、篡改、毁弃或者拒绝、拖延提供物业管理有关文件、资料；
（三）擅自使用业主大会、业主委员会印章；
（四）违反业主大会议事规则或者未经业主大会授权与物业服务人签订、修改物业服务合同；
（五）侵占、挪用业主共有财产，将业主共有财产借贷给他人或者以业主共有财产为他人提供担保；
（六）收受物业服务人或者与其履行职务有利害关系的单位或者个人提供的红包礼金、减免收费、停车便利等利益；
（七）为在本物业管理区域提供服务的物业服务人承揽、介绍相关业务或者推荐他人就业；
（八）泄露业主信息，发布违反法律法规、社会公共秩序的不实言论、信息；
（九）拒不执行街道办事处、乡（镇）人民政府、相关主管部门关于本物业管理区域的整改要求或者人民法院有关裁判；
（十）侵害业主合法权益的其他行为。
业主委员会委员有前款情形之一的，由街道办事处、乡（镇）人民政府责令业主委员会提请业主大会罢免有关委员资格。在委员资格被罢免前，业主委员会应当停止该委员履行职责，并向业主公示。罢免业主委员会委员时，应当允许其提出申辩并记录归档。
分项禁止 · 「业主委员会委员不得有下列行为：」
-/
def check_0e50ab69a8e7_29 := review .prohibition 10
theorem rule_0e50ab69a8e7_29 (xs : List Item) :
    check_0e50ab69a8e7_29 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_0e50ab69a8e7_29 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_0e50ab69a8e7_29 (List.replicate 10 .no) = .clear := by decide
example : check_0e50ab69a8e7_29 (List.replicate 10 .unknown) = .pending := by decide
example : check_0e50ab69a8e7_29 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文
第三十条　业主委员会委员有下列情形之一的，由业主委员会决定暂停其履行职责并予以公示，提请业主大会会议，由业主大会决定是否终止其委员资格：
（一）不履行业主义务、不遵守管理规约，经劝阻后拒不改正的；
（二）一年内无故缺席业主委员会会议总次数半数以上的；
（三）本人、配偶及其近亲属在为本物业管理区域提供服务的物业服务人内任职的；
（四）因违法违纪接受调查且被采取相应强制措施的；
（五）在任职期间被列为失信被执行人的；
（六）其他不适宜担任业主委员会委员的情形。
业主委员会未依照前款规定作出暂停其履行职责的，由街道办事处、乡（镇）人民政府责令限期作出；逾期未作出的，由街道办事处、乡（镇）人民政府指导和监督物业所在地社区居（村）民委员会组织召开业主大会会议，由业主大会决定是否终止其委员资格。
暂停业主委员会委员履行职责时，应当允许该委员提出申辩并记录归档。
列举情形之一 · 「业主委员会委员有下列情形之一的，由业主委员会决定暂停其履行职责并予以公示，提请业主大会会议，由业主大会决定是否终止其委员资格：」
-/
def check_0e50ab69a8e7_30 := review .alternative 6
theorem rule_0e50ab69a8e7_30 (xs : List Item) :
    check_0e50ab69a8e7_30 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_0e50ab69a8e7_30 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_0e50ab69a8e7_30 (List.replicate 6 .no) = .clear := by decide
example : check_0e50ab69a8e7_30 (List.replicate 6 .unknown) = .pending := by decide
example : check_0e50ab69a8e7_30 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文
第六十二条　市、县（区）有关行政主管部门应当依法履行下列职责：
（一）自然资源和规划部门负责建设项目的规划审批，以及未经规划许可进行建设的监督管理；
（二）城乡建设部门负责房屋建筑工程在建设过程中或保修期内的工程质量，以及供水、排水、供热、供气等的监督管理；
（三）市场监督管理部门负责物业服务违规收费、无照经营行为和电梯等特种设备的监督管理，计量器具使用纠纷的投诉处理；
（四）公安机关负责人口、治安、技防、养犬、燃放烟花爆竹等活动的监督管理，指导、督促物业服务人落实监控、安防、保安、秩序维护等安全防范措施；
（五）城市管理部门负责乱搭乱建、占道经营、乱设摊点、乱贴广告、任意弃置垃圾、污水等破坏环境卫生以及生活垃圾分类、养犬的监督管理；
（六）消防救援机构负责影响消防设施、消防车通道安全行为以及物业服务人履行消防安全职责的监督管理；
（七）生态环境部门负责物业管理区域及其周边污染源环境保护的监督管理；
（八）卫生健康主管部门负责物业管理区域内传染病防治的指导和生活饮用水的监督管理；
（九）民政部门负责物业管理区域内社区居家养老服务设施和社区管理服务设施维护管理的监督检查，以及丧事活动的监督管理；
（十）人民防空主管部门负责物业管理区域内人防工程建设和维护管理的监督检查，查处侵占、破坏、变相买卖人民防空工程等违法行为；
（十一）园林绿化部门负责物业管理区域的园林绿化验收、林木绿地日常管理维护、绿地占用、树木砍伐移植等的监督管理。
分项义务 · 「市、县（区）有关行政主管部门应当依法履行下列职责：」
-/
def check_0e50ab69a8e7_62 := review .obligation 11
theorem rule_0e50ab69a8e7_62 (xs : List Item) :
    check_0e50ab69a8e7_62 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_0e50ab69a8e7_62 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_0e50ab69a8e7_62 (List.replicate 11 .yes) = .clear := by decide
example : check_0e50ab69a8e7_62 (List.replicate 11 .unknown) = .pending := by decide
example : check_0e50ab69a8e7_62 (List.replicate 10 .no) = .wrongCount := by decide

/- 《西宁市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b59eb9a10e3
原文
第二条　本条例适用于本市行政区域内保护和改善生态环境、防治污染和其他公害以及监督管理等活动。
地域和事项 · 「本条例适用于本市行政区域内保护和改善生态环境、防治污染和其他公害以及监督管理等活动。」
-/
def domain_666ea80f18bf_2 : Domain := ⟨"青海省", "西宁市", "保护和改善生态环境、防治污染和其他公害以及监督管理等活动", false⟩
def check_666ea80f18bf_2 := route domain_666ea80f18bf_2
theorem rule_666ea80f18bf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_666ea80f18bf_2 p c fact other = .included ↔ territory domain_666ea80f18bf_2 p c ∧
    fact domain_666ea80f18bf_2.subject = .yes ∧ (domain_666ea80f18bf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_666ea80f18bf_2 p c fact other
example : check_666ea80f18bf_2 "青海省" "西宁市" (fun _ => .yes) .no = .included := by decide
example : check_666ea80f18bf_2 "青海省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_666ea80f18bf_2 "青海省" "西宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文
第二条　本市行政区域内生活垃圾分类投放、分类收集、分类运输、分类处理、源头减量和资源化利用等相关管理活动，适用本条例。
地域和事项 · 「本市行政区域内生活垃圾分类投放、分类收集、分类运输、分类处理、源头减量和资源化利用等相关管理活动，适用本条例。」
-/
def domain_31c67b253720_2 : Domain := ⟨"青海省", "西宁市", "生活垃圾分类投放、分类收集、分类运输、分类处理、源头减量和资源化利用等相关管理活动", false⟩
def check_31c67b253720_2 := route domain_31c67b253720_2
theorem rule_31c67b253720_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_31c67b253720_2 p c fact other = .included ↔ territory domain_31c67b253720_2 p c ∧
    fact domain_31c67b253720_2.subject = .yes ∧ (domain_31c67b253720_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_31c67b253720_2 p c fact other
example : check_31c67b253720_2 "青海省" "西宁市" (fun _ => .yes) .no = .included := by decide
example : check_31c67b253720_2 "青海省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_31c67b253720_2 "青海省" "西宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3135f2c44fb
原文
第二条　本市行政区域内电梯的生产（包括制造、安装、改造、修理）、经营、使用、维护保养、检验检测、应急处置及其监督管理活动，适用本条例。
本条例所称的电梯，包括乘客电梯、载货电梯、自动扶梯和自动人行道等，具体范围按照国家特种设备目录确定。
地域和事项 · 「本市行政区域内电梯的生产（包括制造、安装、改造、修理）、经营、使用、维护保养、检验检测、应急处置及其监督管理活动，适用本条例。」
-/
def domain_fa6a11f072a8_2 : Domain := ⟨"青海省", "西宁市", "电梯的生产（包括制造、安装、改造、修理）、经营、使用、维护保养、检验检测、应急处置及其监督管理活动", false⟩
def check_fa6a11f072a8_2 := route domain_fa6a11f072a8_2
theorem rule_fa6a11f072a8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fa6a11f072a8_2 p c fact other = .included ↔ territory domain_fa6a11f072a8_2 p c ∧
    fact domain_fa6a11f072a8_2.subject = .yes ∧ (domain_fa6a11f072a8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fa6a11f072a8_2 p c fact other
example : check_fa6a11f072a8_2 "青海省" "西宁市" (fun _ => .yes) .no = .included := by decide
example : check_fa6a11f072a8_2 "青海省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fa6a11f072a8_2 "青海省" "西宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《西宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3135f2c44fb
原文
第二十六条　乘客在乘用电梯时应当遵守下列规定：
（一）不得使用明示处于非正常状态下的电梯；
（二）不得超过额定载荷使用电梯；
（三）不得采用非安全手段开启、阻挡电梯层门、轿门；
（四）不得拆除、毁坏电梯警示标志、报警装置或者电梯零部件；
（五）不得在电梯轿厢内吸烟；
（六）电梯发生故障时，应当及时与电梯安全管理人员取得联系并服从电梯安全管理人员指挥；
（七）需要陪护的人员乘用电梯时，应当由陪护人员陪护并负责其安全；
（八）不得有影响电梯安全运行或者其他危及人身安全的行为。
分项义务 · 「乘客在乘用电梯时应当遵守下列规定：」
-/
def check_fa6a11f072a8_26 := review .obligation 8
theorem rule_fa6a11f072a8_26 (xs : List Item) :
    check_fa6a11f072a8_26 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_fa6a11f072a8_26 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_fa6a11f072a8_26 (List.replicate 8 .yes) = .clear := by decide
example : check_fa6a11f072a8_26 (List.replicate 8 .unknown) = .pending := by decide
example : check_fa6a11f072a8_26 (List.replicate 7 .no) = .wrongCount := by decide

/- 《西宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3135f2c44fb
原文
第三十三条　检验检测机构从事电梯检验检测活动，履行下列职责：
（一）在检验检测中发现电梯存在安全隐患的，立即通知电梯使用单位暂停使用电梯，同时向电梯所在地负责特种设备安全监督管理的部门报告；
（二）在检验检测中发现井道、底坑、机房、导轨支架预埋等土建结构发生改变，或者出现渗水、墙体剥落、坍塌等情况，影响电梯安全运行的，立即书面告知电梯使用单位；
（三）配合、协助负责特种设备安全监督管理的部门开展监督检查和事故调查工作。
分项义务 · 「检验检测机构从事电梯检验检测活动，履行下列职责：」
-/
def check_fa6a11f072a8_33 := review .obligation 3
theorem rule_fa6a11f072a8_33 (xs : List Item) :
    check_fa6a11f072a8_33 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_fa6a11f072a8_33 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_fa6a11f072a8_33 (List.replicate 3 .yes) = .clear := by decide
example : check_fa6a11f072a8_33 (List.replicate 3 .unknown) = .pending := by decide
example : check_fa6a11f072a8_33 (List.replicate 2 .no) = .wrongCount := by decide

/- 《西宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501895334a8ee126c
原文
第二条　本市行政区域内取水、供水、用水、排水及非常规水源利用全过程节水及其监督管理活动，适用本条例。
本条例所称节水，是指统筹生产、生活、生态用水，采取工程、管理、技术、经济等措施，控制用水总量，提高用水效率，扩大非常规水源利用，降低水资源消耗和损失，节约集约利用水资源的活动。
地域和事项 · 「本市行政区域内取水、供水、用水、排水及非常规水源利用全过程节水及其监督管理活动，适用本条例。」
-/
def domain_10aa276102e6_2 : Domain := ⟨"青海省", "西宁市", "取水、供水、用水、排水及非常规水源利用全过程节水及其监督管理活动", false⟩
def check_10aa276102e6_2 := route domain_10aa276102e6_2
theorem rule_10aa276102e6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_10aa276102e6_2 p c fact other = .included ↔ territory domain_10aa276102e6_2 p c ∧
    fact domain_10aa276102e6_2.subject = .yes ∧ (domain_10aa276102e6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_10aa276102e6_2 p c fact other
example : check_10aa276102e6_2 "青海省" "西宁市" (fun _ => .yes) .no = .included := by decide
example : check_10aa276102e6_2 "青海省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_10aa276102e6_2 "青海省" "西宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
