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

/- 《贵州省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300efff5468db
原文
第二条　本省行政区域内从事专利创造、运用、保护、管理、服务及其相关活动，适用本条例。
地域和事项 · 「本省行政区域内从事专利创造、运用、保护、管理、服务及其相关活动，适用本条例。」
-/
def domain_51601a62dbff_2 : Domain := ⟨"贵州省", "", "从事专利创造、运用、保护、管理、服务及其相关活动", false⟩
def check_51601a62dbff_2 := route domain_51601a62dbff_2
theorem rule_51601a62dbff_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_51601a62dbff_2 p c fact other = .included ↔ territory domain_51601a62dbff_2 p c ∧
    fact domain_51601a62dbff_2.subject = .yes ∧ (domain_51601a62dbff_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_51601a62dbff_2 p c fact other
example : check_51601a62dbff_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_51601a62dbff_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_51601a62dbff_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300efff5468db
原文
第三十五条　专利服务机构及其执业人员不得实施下列行为：
（一）泄露委托人的技术或者商业秘密；
（二）出具虚假专利分析、评议、评估等报告；
（三）与当事人串通牟取不正当利益；
（四）以诋毁竞争对手商誉、虚假广告宣传等不正当手段招揽业务；
（五）损害专利申请人、专利权人、其他当事人的合法权益和社会公共利益；
（六）法律、法规禁止的其他行为。
分项禁止 · 「专利服务机构及其执业人员不得实施下列行为：」
-/
def check_51601a62dbff_35 := review .prohibition 6
theorem rule_51601a62dbff_35 (xs : List Item) :
    check_51601a62dbff_35 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_51601a62dbff_35 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_51601a62dbff_35 (List.replicate 6 .no) = .clear := by decide
example : check_51601a62dbff_35 (List.replicate 6 .unknown) = .pending := by decide
example : check_51601a62dbff_35 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《贵州省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017ce90eaf523627
原文
第二条　本省行政区域内中医药服务、中药保护与发展、中医药人才培养与科学研究、中医药传承与文化传播、中医药产业促进及其监督管理等活动，适用本条例。
地域和事项 · 「本省行政区域内中医药服务、中药保护与发展、中医药人才培养与科学研究、中医药传承与文化传播、中医药产业促进及其监督管理等活动，适用本条例。」
-/
def domain_4702428dd60a_2 : Domain := ⟨"贵州省", "", "中医药服务、中药保护与发展、中医药人才培养与科学研究、中医药传承与文化传播、中医药产业促进及其监督管理等活动", false⟩
def check_4702428dd60a_2 := route domain_4702428dd60a_2
theorem rule_4702428dd60a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4702428dd60a_2 p c fact other = .included ↔ territory domain_4702428dd60a_2 p c ∧
    fact domain_4702428dd60a_2.subject = .yes ∧ (domain_4702428dd60a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4702428dd60a_2 p c fact other
example : check_4702428dd60a_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_4702428dd60a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4702428dd60a_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300ca198d4700
原文
第二条　本省行政区域内实施义务教育及从事相关活动，适用本条例。
地域和事项 · 「本省行政区域内实施义务教育及从事相关活动，适用本条例。」
-/
def domain_a3325c4dc336_2 : Domain := ⟨"贵州省", "", "实施义务教育及从事相关活动", false⟩
def check_a3325c4dc336_2 := route domain_a3325c4dc336_2
theorem rule_a3325c4dc336_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a3325c4dc336_2 p c fact other = .included ↔ territory domain_a3325c4dc336_2 p c ∧
    fact domain_a3325c4dc336_2.subject = .yes ∧ (domain_a3325c4dc336_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a3325c4dc336_2 p c fact other
example : check_a3325c4dc336_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_a3325c4dc336_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a3325c4dc336_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文
第二十三条　禁止在乌江流域实施下列行为：
（一）向水体排放、倾倒油类、酸液、碱液或者有毒废液；
（二）在水体清洗装贮过油类或者有毒污染物的车辆、容器、包装物；
（三）向水体直接或者利用渗井、渗坑、溶洞、裂隙等间接排放、倾倒磷、锰、锑、汞等工业废渣或者其他废弃物；
（四）在流域河道管理范围内堆放、倾倒、存贮、掩埋固体废物或者其他污染物；
（五）使用国家明令禁止的农药，丢弃农药包装物、废物；
（六）生产、销售、使用含磷洗涤剂；
（七）在河湖管理范围内建设妨碍行洪的建筑物、构筑物；
（八）擅自在河道中筑坝、擅自改变河道走向；
（九）向水体排放、倾倒船舶垃圾、残油、废油；
（十）法律、法规禁止的其他行为。
单位和个人设置的废物储存、处理设施或者场所，应当采取必要的措施，防止堆放的废物产生的污水渗漏、溢流和废物散落等对水环境造成污染。
分项禁止 · 「禁止在乌江流域实施下列行为：」
-/
def check_560d0390d2af_23 := review .prohibition 10
theorem rule_560d0390d2af_23 (xs : List Item) :
    check_560d0390d2af_23 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_560d0390d2af_23 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_560d0390d2af_23 (List.replicate 10 .no) = .clear := by decide
example : check_560d0390d2af_23 (List.replicate 10 .unknown) = .pending := by decide
example : check_560d0390d2af_23 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文
第二条　在本省行政区域内从事交通建设工程，以及对交通建设工程质量和安全进行监督，适用本条例。
本条例所称的交通建设工程，是指新建、改建、扩建、拆除、养护大修的公路、水运工程及其附属工程和配套服务设施。
本条例所称的交通建设工程质量安全监督，是指依据有关法律、法规、规章和工程建设强制性标准，对交通建设工程质量安全进行监督的行政行为。
地域和事项 · 「在本省行政区域内从事交通建设工程，以及对交通建设工程质量和安全进行监督，适用本条例。」
-/
def domain_847767d81c15_2 : Domain := ⟨"贵州省", "", "从事交通建设工程，以及对交通建设工程质量和安全进行监督", false⟩
def check_847767d81c15_2 := route domain_847767d81c15_2
theorem rule_847767d81c15_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_847767d81c15_2 p c fact other = .included ↔ territory domain_847767d81c15_2 p c ∧
    fact domain_847767d81c15_2.subject = .yes ∧ (domain_847767d81c15_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_847767d81c15_2 p c fact other
example : check_847767d81c15_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_847767d81c15_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_847767d81c15_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文
第五十四条　交通建设工程质量监督机构履行下列职责：
（一）宣传有关质量安全的法律、法规；
（二）监督检查交通建设工程质量安全监督方面的制度和规范的实施；
（三）监督检查从业单位是否具有依法取得的相应等级资质证书，从业人员是否按照国家规定经考试合格取得执业资格；
（四）对接受监督的工程项目进行质量检测和质量鉴定；
（五）监督检查交通建设工程的质量和安全生产情况，评估工程质量和安全生产状况及存在的主要问题，提出加强管理的政策措施和指导性意见，定期发布质量和安全生产动态信息；
（六）建立从业单位信用评价体系，对从业单位进行信用评价，并在有关媒体上公布违反本条例规定受到处罚的从业单位或者个人；
（七）依法查处违反交通建设工程质量安全监督法律、法规的行为；
（八）参与对工程质量安全事故的调查处理；
（九）法律、法规规定的其他职责。
分项义务 · 「交通建设工程质量监督机构履行下列职责：」
-/
def check_847767d81c15_54 := review .obligation 9
theorem rule_847767d81c15_54 (xs : List Item) :
    check_847767d81c15_54 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_847767d81c15_54 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_847767d81c15_54 (List.replicate 9 .yes) = .clear := by decide
example : check_847767d81c15_54 (List.replicate 9 .unknown) = .pending := by decide
example : check_847767d81c15_54 (List.replicate 8 .no) = .wrongCount := by decide

/- 《贵州省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf036a27144c
原文
第十九条　有下列情形之一的，交通运输主管部门及其综合行政执法机构可以向有关部门或者单位提出执法协助请求：
（一）单独行使行政执法权不能实现行政管理目的；
（二）不能通过自行调查取得行政执法所需资料；
（三）所需要的文书、资料、信息为其他行政执法机关所掌握，难以自行收集；
（四）需要执法协助的其他情形。
前款规定的请求事项，属于被请求部门或者单位职责范围内的，被请求部门或者单位应当依法予以协助、配合。
列举情形之一 · 「有下列情形之一的，交通运输主管部门及其综合行政执法机构可以向有关部门或者单位提出执法协助请求：」
-/
def check_b9bc408a4d77_19 := review .alternative 4
theorem rule_b9bc408a4d77_19 (xs : List Item) :
    check_b9bc408a4d77_19 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_b9bc408a4d77_19 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_b9bc408a4d77_19 (List.replicate 4 .no) = .clear := by decide
example : check_b9bc408a4d77_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_b9bc408a4d77_19 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《贵州省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d018134719
原文
第三条　本省行政区域内通过人力资源市场进行的求职招聘、人力资源服务机构提供的相关服务以及人力资源市场监督管理等活动，适用本条例。
地域和事项 · 「本省行政区域内通过人力资源市场进行的求职招聘、人力资源服务机构提供的相关服务以及人力资源市场监督管理等活动，适用本条例。」
-/
def domain_2b19ec6605ac_3 : Domain := ⟨"贵州省", "", "通过人力资源市场进行的求职招聘、人力资源服务机构提供的相关服务以及人力资源市场监督管理等活动", false⟩
def check_2b19ec6605ac_3 := route domain_2b19ec6605ac_3
theorem rule_2b19ec6605ac_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2b19ec6605ac_3 p c fact other = .included ↔ territory domain_2b19ec6605ac_3 p c ∧
    fact domain_2b19ec6605ac_3.subject = .yes ∧ (domain_2b19ec6605ac_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_2b19ec6605ac_3 p c fact other
example : check_2b19ec6605ac_3 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_2b19ec6605ac_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2b19ec6605ac_3 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文
第十二条　代表团团长履行下列职责：
（一）召集并主持本代表团全体会议；
（二）组织本代表团审议议案和有关报告；
（三）反映本代表团对议案和有关报告的审议意见；
（四）主持在本代表团会议上的质询、询问；
（五）传达、贯彻主席团会议的决定和有关事项；
（六）处理本代表团的其他工作事项。
代表团副团长协助团长工作。
分项义务 · 「代表团团长履行下列职责：」
-/
def check_98c09cfc92aa_12 := review .obligation 6
theorem rule_98c09cfc92aa_12 (xs : List Item) :
    check_98c09cfc92aa_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_98c09cfc92aa_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_98c09cfc92aa_12 (List.replicate 6 .yes) = .clear := by decide
example : check_98c09cfc92aa_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_98c09cfc92aa_12 (List.replicate 5 .no) = .wrongCount := by decide

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文
第十五条　主席团履行下列职责：
（一）主持省人民代表大会会议；
（二）领导代表大会各代表团、各专门委员会及大会秘书处的工作；
（三）决定省人民代表大会会议日程；
（四）组织审议列入会议议程的议案和报告；
（五）提出应当由省人民代表大会会议依法选举和通过的候选人名单；
（六）主持省人民代表大会会议选举，提出选举办法草案；
（七）决定议案、罢免案、质询案的审议程序和处理意见；
（八）向代表大会会议提出议案和各项决议草案；
（九）发布公告；
（十）其他需要由主席团决定的事项。
分项义务 · 「主席团履行下列职责：」
-/
def check_98c09cfc92aa_15 := review .obligation 10
theorem rule_98c09cfc92aa_15 (xs : List Item) :
    check_98c09cfc92aa_15 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_98c09cfc92aa_15 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_98c09cfc92aa_15 (List.replicate 10 .yes) = .clear := by decide
example : check_98c09cfc92aa_15 (List.replicate 10 .unknown) = .pending := by decide
example : check_98c09cfc92aa_15 (List.replicate 9 .no) = .wrongCount := by decide

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文
第五条　人民调解活动应当遵循下列原则：
（一）在当事人自愿、平等的基础上进行调解；
（二）不违背法律、法规、国家政策和公序良俗；
（三）尊重当事人的权利，不得因调解而阻止当事人依法通过仲裁、行政、司法等途径维护自己的权利。
分项义务 · 「人民调解活动应当遵循下列原则：」
-/
def check_b073536c1d8f_5 := review .obligation 3
theorem rule_b073536c1d8f_5 (xs : List Item) :
    check_b073536c1d8f_5 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_b073536c1d8f_5 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_b073536c1d8f_5 (List.replicate 3 .yes) = .clear := by decide
example : check_b073536c1d8f_5 (List.replicate 3 .unknown) = .pending := by decide
example : check_b073536c1d8f_5 (List.replicate 2 .no) = .wrongCount := by decide

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文
第五十一条　县级以上人民政府司法行政部门是本行政区域内人民调解工作的指导部门，履行下列职责：
（一）贯彻执行人民调解工作的法律、法规和政策；
（二）制定并指导实施人民调解工作的规划、规范和标准等；
（三）指导人民调解委员会设立、重组、换届及开展工作；
（四）组织人民调解员的任职培训和业务培训；
（五）研究处理对人民调解工作的意见、建议、咨询和投诉；
（六）其他人民调解工作指导职责。
分项义务 · 「县级以上人民政府司法行政部门是本行政区域内人民调解工作的指导部门，履行下列职责：」
-/
def check_b073536c1d8f_51 := review .obligation 6
theorem rule_b073536c1d8f_51 (xs : List Item) :
    check_b073536c1d8f_51 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b073536c1d8f_51 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b073536c1d8f_51 (List.replicate 6 .yes) = .clear := by decide
example : check_b073536c1d8f_51 (List.replicate 6 .unknown) = .pending := by decide
example : check_b073536c1d8f_51 (List.replicate 5 .no) = .wrongCount := by decide

/- 《贵州省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288eac2c44fd
原文
第二条　在本省行政区域内发生的商品价格和服务收费行为，适用本条例。
地域和事项 · 「在本省行政区域内发生的商品价格和服务收费行为，适用本条例。」
-/
def domain_8eee5ecba6a4_2 : Domain := ⟨"贵州省", "", "发生的商品价格和服务收费行为", false⟩
def check_8eee5ecba6a4_2 := route domain_8eee5ecba6a4_2
theorem rule_8eee5ecba6a4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8eee5ecba6a4_2 p c fact other = .included ↔ territory domain_8eee5ecba6a4_2 p c ∧
    fact domain_8eee5ecba6a4_2.subject = .yes ∧ (domain_8eee5ecba6a4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8eee5ecba6a4_2 p c fact other
example : check_8eee5ecba6a4_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_8eee5ecba6a4_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8eee5ecba6a4_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288eac2c44fd
原文
第十八条　经营者进行价格活动，应当履行下列义务：
（一）销售、收购商品或者提供服务，应当明码标价或者示证收费；
（二）为价格监督检查、监测、成本调查审核等政府价格活动提供必需的生产经营成本、利润等有关账簿、单据、凭证、文件以及其他资料，并保证资料的真实、准确、完整；
（三）建立与其经营条件相适应的内部价格管理制度；
（四）执行政府指导价、政府定价；
（五）执行法定的价格干预措施、紧急措施；
（六）接受政府价格主管部门依法实施的监督和检查；
（七）遵守法律、法规规定的其他义务。
分项义务 · 「经营者进行价格活动，应当履行下列义务：」
-/
def check_8eee5ecba6a4_18 := review .obligation 7
theorem rule_8eee5ecba6a4_18 (xs : List Item) :
    check_8eee5ecba6a4_18 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_8eee5ecba6a4_18 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_8eee5ecba6a4_18 (List.replicate 7 .yes) = .clear := by decide
example : check_8eee5ecba6a4_18 (List.replicate 7 .unknown) = .pending := by decide
example : check_8eee5ecba6a4_18 (List.replicate 6 .no) = .wrongCount := by decide

/- 《贵州省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa1814be0
原文
第二条　在本省行政区域内开展企业工资集体协商，适用本条例。
地域和事项 · 「在本省行政区域内开展企业工资集体协商，适用本条例。」
-/
def domain_4b1ba96c0783_2 : Domain := ⟨"贵州省", "", "开展企业工资集体协商", false⟩
def check_4b1ba96c0783_2 := route domain_4b1ba96c0783_2
theorem rule_4b1ba96c0783_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4b1ba96c0783_2 p c fact other = .included ↔ territory domain_4b1ba96c0783_2 p c ∧
    fact domain_4b1ba96c0783_2.subject = .yes ∧ (domain_4b1ba96c0783_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4b1ba96c0783_2 p c fact other
example : check_4b1ba96c0783_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_4b1ba96c0783_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4b1ba96c0783_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa1814be0
原文
第十二条　协商代表应当真实反映和代表本方的意愿，履行下列职责：
（一）参加工资集体协商，提出协商意见；
（二）及时向本方通报工资集体协商情况并接受询问；
（三）收集、提供工资集体协商有关的信息资料；
（四）参加工资集体协商争议的处理；
（五）监督工资集体合同的履行；
（六）法律、法规规定的其他职责。
分项义务 · 「协商代表应当真实反映和代表本方的意愿，履行下列职责：」
-/
def check_4b1ba96c0783_12 := review .obligation 6
theorem rule_4b1ba96c0783_12 (xs : List Item) :
    check_4b1ba96c0783_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_4b1ba96c0783_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_4b1ba96c0783_12 (List.replicate 6 .yes) = .clear := by decide
example : check_4b1ba96c0783_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_4b1ba96c0783_12 (List.replicate 5 .no) = .wrongCount := by decide

/- 《贵州省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa1814be0
原文
第十七条　工资集体协商应当包括下列内容：
（一）工资分配制度；
（二）职工年度平均工资水平及其增减幅度的调整；
（三）工资支付办法；
（四）津贴、补贴标准,奖金、绩效工资等分配办法；
（五）计时工资、计件单价等劳动定额标准；
（六）加班工资、医疗期待遇，病假、事假以及带薪休假期间的工资待遇；
（七）女职工在孕期、产期、哺乳期的工资、福利待遇；
（八）工资集体合同期限、变更和解除程序、终止条件、违约责任等；
（九）双方认为应当协商约定的其他事项。
分项义务 · 「工资集体协商应当包括下列内容：」
-/
def check_4b1ba96c0783_17 := review .obligation 9
theorem rule_4b1ba96c0783_17 (xs : List Item) :
    check_4b1ba96c0783_17 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_4b1ba96c0783_17 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_4b1ba96c0783_17 (List.replicate 9 .yes) = .clear := by decide
example : check_4b1ba96c0783_17 (List.replicate 9 .unknown) = .pending := by decide
example : check_4b1ba96c0783_17 (List.replicate 8 .no) = .wrongCount := by decide

/- 《贵州省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce9c300e8a
原文
第二条　本条例适用于本省行政区域内的企业。
地域和事项 · 「本条例适用于本省行政区域内的企业。」
-/
def domain_4217b32fbe9f_2 : Domain := ⟨"贵州省", "", "的企业", false⟩
def check_4217b32fbe9f_2 := route domain_4217b32fbe9f_2
theorem rule_4217b32fbe9f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4217b32fbe9f_2 p c fact other = .included ↔ territory domain_4217b32fbe9f_2 p c ∧
    fact domain_4217b32fbe9f_2.subject = .yes ∧ (domain_4217b32fbe9f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4217b32fbe9f_2 p c fact other
example : check_4217b32fbe9f_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_4217b32fbe9f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4217b32fbe9f_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c708ff07df
原文
第二条　本条例适用于本省行政区域内的各类企业。
地域和事项 · 「本条例适用于本省行政区域内的各类企业。」
-/
def domain_6b718a41a3f5_2 : Domain := ⟨"贵州省", "", "的各类企业", false⟩
def check_6b718a41a3f5_2 := route domain_6b718a41a3f5_2
theorem rule_6b718a41a3f5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6b718a41a3f5_2 p c fact other = .included ↔ territory domain_6b718a41a3f5_2 p c ∧
    fact domain_6b718a41a3f5_2.subject = .yes ∧ (domain_6b718a41a3f5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6b718a41a3f5_2 p c fact other
example : check_6b718a41a3f5_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_6b718a41a3f5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6b718a41a3f5_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文
第二条　本省行政区域内的优化营商环境工作，适用本条例。
本条例所称营商环境，是指企业等市场主体在市场经济活动中所涉及的体制机制性因素和条件。
地域和事项 · 「本省行政区域内的优化营商环境工作，适用本条例。」
-/
def domain_dfdc5c01499e_2 : Domain := ⟨"贵州省", "", "的优化营商环境工作", false⟩
def check_dfdc5c01499e_2 := route domain_dfdc5c01499e_2
theorem rule_dfdc5c01499e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dfdc5c01499e_2 p c fact other = .included ↔ territory domain_dfdc5c01499e_2 p c ∧
    fact domain_dfdc5c01499e_2.subject = .yes ∧ (domain_dfdc5c01499e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dfdc5c01499e_2 p c fact other
example : check_dfdc5c01499e_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_dfdc5c01499e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dfdc5c01499e_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省传统村落保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aef128c5fb6
原文
第二条　本省行政区域内传统村落的保护和发展，适用本条例。
本条例所称传统村落，是指列入国家名录的中国传统村落和省名录的贵州传统村落。
地域和事项 · 「本省行政区域内传统村落的保护和发展，适用本条例。」
-/
def domain_bc7c48a1e45f_2 : Domain := ⟨"贵州省", "", "传统村落的保护和发展", false⟩
def check_bc7c48a1e45f_2 := route domain_bc7c48a1e45f_2
theorem rule_bc7c48a1e45f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bc7c48a1e45f_2 p c fact other = .included ↔ territory domain_bc7c48a1e45f_2 p c ∧
    fact domain_bc7c48a1e45f_2.subject = .yes ∧ (domain_bc7c48a1e45f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bc7c48a1e45f_2 p c fact other
example : check_bc7c48a1e45f_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_bc7c48a1e45f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bc7c48a1e45f_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b325c25675a6
原文
第二条　本省行政区域内的科技成果转化及相关活动，适用本条例。
本条例所称科技成果转化，是指为提高生产力水平而对科技成果所进行的后续试验、开发、应用、推广直至形成新技术、新工艺、新材料、新产品和新服务，发展新产业等活动。
地域和事项 · 「本省行政区域内的科技成果转化及相关活动，适用本条例。」
-/
def domain_cbe903034ad2_2 : Domain := ⟨"贵州省", "", "的科技成果转化及相关活动", false⟩
def check_cbe903034ad2_2 := route domain_cbe903034ad2_2
theorem rule_cbe903034ad2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cbe903034ad2_2 p c fact other = .included ↔ territory domain_cbe903034ad2_2 p c ∧
    fact domain_cbe903034ad2_2.subject = .yes ∧ (domain_cbe903034ad2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cbe903034ad2_2 p c fact other
example : check_cbe903034ad2_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_cbe903034ad2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cbe903034ad2_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32183a81977
原文
第二条　本条例适用于本省行政区域内保健用品生产和销售的管理。
地域和事项 · 「本条例适用于本省行政区域内保健用品生产和销售的管理。」
-/
def domain_a61d605622df_2 : Domain := ⟨"贵州省", "", "保健用品生产和销售的管理", false⟩
def check_a61d605622df_2 := route domain_a61d605622df_2
theorem rule_a61d605622df_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a61d605622df_2 p c fact other = .included ↔ territory domain_a61d605622df_2 p c ∧
    fact domain_a61d605622df_2.subject = .yes ∧ (domain_a61d605622df_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a61d605622df_2 p c fact other
example : check_a61d605622df_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_a61d605622df_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a61d605622df_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf23b98e3f2a
原文
第二条　本省行政区域内的信息化规划、信息资源开发利用、信息化工程建设、信息技术开发和推广应用、信息安全保障以及相关管理活动，适用本条例。
地域和事项 · 「本省行政区域内的信息化规划、信息资源开发利用、信息化工程建设、信息技术开发和推广应用、信息安全保障以及相关管理活动，适用本条例。」
-/
def domain_ad01ba2e01b0_2 : Domain := ⟨"贵州省", "", "的信息化规划、信息资源开发利用、信息化工程建设、信息技术开发和推广应用、信息安全保障以及相关管理活动", false⟩
def check_ad01ba2e01b0_2 := route domain_ad01ba2e01b0_2
theorem rule_ad01ba2e01b0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ad01ba2e01b0_2 p c fact other = .included ↔ territory domain_ad01ba2e01b0_2 p c ∧
    fact domain_ad01ba2e01b0_2.subject = .yes ∧ (domain_ad01ba2e01b0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ad01ba2e01b0_2 p c fact other
example : check_ad01ba2e01b0_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_ad01ba2e01b0_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ad01ba2e01b0_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省信息基础设施条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862ef624fb2471
原文
第二条　本省行政区域内信息基础设施的规划与建设、促进与发展、保护与监管以及相关活动，适用本条例。
地域和事项 · 「本省行政区域内信息基础设施的规划与建设、促进与发展、保护与监管以及相关活动，适用本条例。」
-/
def domain_ab2b47c563df_2 : Domain := ⟨"贵州省", "", "信息基础设施的规划与建设、促进与发展、保护与监管以及相关活动", false⟩
def check_ab2b47c563df_2 := route domain_ab2b47c563df_2
theorem rule_ab2b47c563df_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ab2b47c563df_2 p c fact other = .included ↔ territory domain_ab2b47c563df_2 p c ∧
    fact domain_ab2b47c563df_2.subject = .yes ∧ (domain_ab2b47c563df_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ab2b47c563df_2 p c fact other
example : check_ab2b47c563df_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_ab2b47c563df_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ab2b47c563df_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d057edd5c56c0
原文
第二条　本条例适用于本省行政区域内的全民阅读服务、促进和保障等活动。
地域和事项 · 「本条例适用于本省行政区域内的全民阅读服务、促进和保障等活动。」
-/
def domain_7fc973665ef2_2 : Domain := ⟨"贵州省", "", "的全民阅读服务、促进和保障等活动", false⟩
def check_7fc973665ef2_2 := route domain_7fc973665ef2_2
theorem rule_7fc973665ef2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7fc973665ef2_2 p c fact other = .included ↔ territory domain_7fc973665ef2_2 p c ∧
    fact domain_7fc973665ef2_2.subject = .yes ∧ (domain_7fc973665ef2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7fc973665ef2_2 p c fact other
example : check_7fc973665ef2_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_7fc973665ef2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7fc973665ef2_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d084025a94
原文
第二条　本条例适用于本省行政区域内公共图书馆的设立、运行与服务等活动。
本条例所称公共图书馆，是指向社会公众免费开放，收集、整理、保存文献信息（图书报刊、音像制品、缩微制品、数字资源等）并提供查询、借阅及相关服务，开展社会教育的公共文化设施。
地域和事项 · 「本条例适用于本省行政区域内公共图书馆的设立、运行与服务等活动。」
-/
def domain_3b1abaed1961_2 : Domain := ⟨"贵州省", "", "公共图书馆的设立、运行与服务等活动", false⟩
def check_3b1abaed1961_2 := route domain_3b1abaed1961_2
theorem rule_3b1abaed1961_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3b1abaed1961_2 p c fact other = .included ↔ territory domain_3b1abaed1961_2 p c ∧
    fact domain_3b1abaed1961_2.subject = .yes ∧ (domain_3b1abaed1961_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3b1abaed1961_2 p c fact other
example : check_3b1abaed1961_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_3b1abaed1961_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3b1abaed1961_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d084025a94
原文
第四十条　读者在公共图书馆内应当遵守下列规定：
（一）尊重知识产权，依法合理利用资源；
（二）爱护文献信息和设施设备，不得损毁、丢失；
（三）妥善保管并按照规定期限归还所借馆藏文献信息；
（四）服从管理，遵守公共秩序，不得追逐打闹、高声喧哗等干扰、影响其他读者；
（五）遵守公共图书馆的其他规章制度。
分项义务 · 「读者在公共图书馆内应当遵守下列规定：」
-/
def check_3b1abaed1961_40 := review .obligation 5
theorem rule_3b1abaed1961_40 (xs : List Item) :
    check_3b1abaed1961_40 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_3b1abaed1961_40 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_3b1abaed1961_40 (List.replicate 5 .yes) = .clear := by decide
example : check_3b1abaed1961_40 (List.replicate 5 .unknown) = .pending := by decide
example : check_3b1abaed1961_40 (List.replicate 4 .no) = .wrongCount := by decide

/- 《贵州省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0fc856e58f4
原文
第二条　本条例适用于本省行政区域内公共文化服务的提供、保障以及相应的管理活动等。
地域和事项 · 「本条例适用于本省行政区域内公共文化服务的提供、保障以及相应的管理活动等。」
-/
def domain_9e8339ab0789_2 : Domain := ⟨"贵州省", "", "公共文化服务的提供、保障以及相应的管理活动等", false⟩
def check_9e8339ab0789_2 := route domain_9e8339ab0789_2
theorem rule_9e8339ab0789_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9e8339ab0789_2 p c fact other = .included ↔ territory domain_9e8339ab0789_2 p c ∧
    fact domain_9e8339ab0789_2.subject = .yes ∧ (domain_9e8339ab0789_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9e8339ab0789_2 p c fact other
example : check_9e8339ab0789_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_9e8339ab0789_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9e8339ab0789_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文
第二条　本省行政区域内公路的规划、建设、养护、经营、使用和管理，适用本条例。
本条例所称公路（含公路桥梁、公路隧道和公路渡口），包括国道、省道、县道、乡道和村道。县道、乡道和村道，统称农村公路。
地域和事项 · 「本省行政区域内公路的规划、建设、养护、经营、使用和管理，适用本条例。」
-/
def domain_fe13ece2359a_2 : Domain := ⟨"贵州省", "", "公路的规划、建设、养护、经营、使用和管理", false⟩
def check_fe13ece2359a_2 := route domain_fe13ece2359a_2
theorem rule_fe13ece2359a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fe13ece2359a_2 p c fact other = .included ↔ territory domain_fe13ece2359a_2 p c ∧
    fact domain_fe13ece2359a_2.subject = .yes ∧ (domain_fe13ece2359a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fe13ece2359a_2 p c fact other
example : check_fe13ece2359a_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_fe13ece2359a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fe13ece2359a_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300de530206f6
原文
第三条　推广农业技术应当遵循下列原则：
（一）有利于农业的发展；
（二）尊重农业劳动者的意愿；
（三）因地制宜，坚持先试验、示范，然后推广；
（四）国家、农村集体经济组织扶持；
（五）实行科研单位、有关学校、推广机构与群众性科技组织、科技人员、农业劳动者相结合；
（六）讲求农业生产的经济效益、社会效益和生态效益。
分项义务 · 「推广农业技术应当遵循下列原则：」
-/
def check_84fb2e1917f4_3 := review .obligation 6
theorem rule_84fb2e1917f4_3 (xs : List Item) :
    check_84fb2e1917f4_3 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_84fb2e1917f4_3 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_84fb2e1917f4_3 (List.replicate 6 .yes) = .clear := by decide
example : check_84fb2e1917f4_3 (List.replicate 6 .unknown) = .pending := by decide
example : check_84fb2e1917f4_3 (List.replicate 5 .no) = .wrongCount := by decide

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文
第二条　在本省行政区域内从事农作物种质资源保护与利用、品种选育、种子生产经营和监督管理等活动，适用本条例。
本条例所称种子，是指农作物的种植材料或者繁殖材料，包括籽粒、果实、苗和根、茎、芽、叶、花等。
地域和事项 · 「在本省行政区域内从事农作物种质资源保护与利用、品种选育、种子生产经营和监督管理等活动，适用本条例。」
-/
def domain_b2202d0dd9e2_2 : Domain := ⟨"贵州省", "", "从事农作物种质资源保护与利用、品种选育、种子生产经营和监督管理等活动", false⟩
def check_b2202d0dd9e2_2 := route domain_b2202d0dd9e2_2
theorem rule_b2202d0dd9e2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b2202d0dd9e2_2 p c fact other = .included ↔ territory domain_b2202d0dd9e2_2 p c ∧
    fact domain_b2202d0dd9e2_2.subject = .yes ∧ (domain_b2202d0dd9e2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b2202d0dd9e2_2 p c fact other
example : check_b2202d0dd9e2_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_b2202d0dd9e2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b2202d0dd9e2_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文
第二十三条　有下列情形之一的，种子生产经营者不需要办理生产经营许可证，但应当接受当地农业农村主管部门的监督管理：
（一）只从事非主要农作物种子生产的；
（二）农民个人自繁自用的常规种子有剩余，在当地集贸市场上出售、串换的；
（三）种子生产经营者在种子生产经营许可证载明的有效区域设立分支机构的；
（四）专门经营不再分装的包装种子的；
（五）受具有种子生产经营许可证的种子生产经营者以书面委托生产、代销其种子的。
前款第三项、第四项、第五项规定的情形，农作物种子生产经营者应当向当地县级人民政府农业农村主管部门备案。
列举情形之一 · 「有下列情形之一的，种子生产经营者不需要办理生产经营许可证，但应当接受当地农业农村主管部门的监督管理：」
-/
def check_b2202d0dd9e2_23 := review .alternative 5
theorem rule_b2202d0dd9e2_23 (xs : List Item) :
    check_b2202d0dd9e2_23 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_b2202d0dd9e2_23 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_b2202d0dd9e2_23 (List.replicate 5 .no) = .clear := by decide
example : check_b2202d0dd9e2_23 (List.replicate 5 .unknown) = .pending := by decide
example : check_b2202d0dd9e2_23 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《贵州省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecabc3a2d3867
原文
第二条　在本省行政区域内从事农村供水及其相关监督管理活动，适用本条例。
本条例所称农村供水，是指除农业灌溉供水外，通过农村供水工程向农村居民、单位提供生活和生产用水的活动。
本条例所称农村供水工程包括集中式供水工程、分散式供水工程。集中式供水工程包括规模化供水工程、小型集中供水工程。
城市供水工程管网覆盖农村范围内的供水及其监督管理活动，适用城市供水管理相关法律、法规的规定。
地域和事项 · 「在本省行政区域内从事农村供水及其相关监督管理活动，适用本条例。」
-/
def domain_3d1bfafba0a0_2 : Domain := ⟨"贵州省", "", "从事农村供水及其相关监督管理活动", false⟩
def check_3d1bfafba0a0_2 := route domain_3d1bfafba0a0_2
theorem rule_3d1bfafba0a0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3d1bfafba0a0_2 p c fact other = .included ↔ territory domain_3d1bfafba0a0_2 p c ∧
    fact domain_3d1bfafba0a0_2.subject = .yes ∧ (domain_3d1bfafba0a0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3d1bfafba0a0_2 p c fact other
example : check_3d1bfafba0a0_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_3d1bfafba0a0_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3d1bfafba0a0_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecabc3a2d3867
原文
第三十一条　供水单位是农村供水保障的运行管理责任主体，应当遵守下列规定：
（一）建立健全生产运行、水质检测、维修养护等管理制度；
（二）及时检修、抢修供水设施；
（三）按时抄表，提供便捷、高效、准确的水费查询和结算服务；
（四）设立供水服务监督电话，并向社会公布，接受用水户的监督；
（五）加强供水从业人员的岗位培训和管理；
（六）建立健全供水应急方案；
（七）供水水质、水量符合国家规定标准；
（八）法律、法规规定的其他事项。
分项义务 · 「供水单位是农村供水保障的运行管理责任主体，应当遵守下列规定：」
-/
def check_3d1bfafba0a0_31 := review .obligation 8
theorem rule_3d1bfafba0a0_31 (xs : List Item) :
    check_3d1bfafba0a0_31 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_3d1bfafba0a0_31 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_3d1bfafba0a0_31 (List.replicate 8 .yes) = .clear := by decide
example : check_3d1bfafba0a0_31 (List.replicate 8 .unknown) = .pending := by decide
example : check_3d1bfafba0a0_31 (List.replicate 7 .no) = .wrongCount := by decide

/- 《贵州省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8
原文
第二条　本条例适用于本省行政区域内的动物防疫及其监督管理活动。
地域和事项 · 「本条例适用于本省行政区域内的动物防疫及其监督管理活动。」
-/
def domain_77cfc6987009_2 : Domain := ⟨"贵州省", "", "的动物防疫及其监督管理活动", false⟩
def check_77cfc6987009_2 := route domain_77cfc6987009_2
theorem rule_77cfc6987009_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_77cfc6987009_2 p c fact other = .included ↔ territory domain_77cfc6987009_2 p c ∧
    fact domain_77cfc6987009_2.subject = .yes ∧ (domain_77cfc6987009_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_77cfc6987009_2 p c fact other
example : check_77cfc6987009_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_77cfc6987009_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_77cfc6987009_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ac334135c1b
原文
第二条　本省行政区域内生产经营活动中的不正当竞争行为及其监督管理，适用本条例。
地域和事项 · 「本省行政区域内生产经营活动中的不正当竞争行为及其监督管理，适用本条例。」
-/
def domain_023d3308a771_2 : Domain := ⟨"贵州省", "", "生产经营活动中的不正当竞争行为及其监督管理", false⟩
def check_023d3308a771_2 := route domain_023d3308a771_2
theorem rule_023d3308a771_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_023d3308a771_2 p c fact other = .included ↔ territory domain_023d3308a771_2 p c ∧
    fact domain_023d3308a771_2.subject = .yes ∧ (domain_023d3308a771_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_023d3308a771_2 p c fact other
example : check_023d3308a771_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_023d3308a771_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_023d3308a771_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
原文
第二条　本省行政区域内古树名木大树的保护管理等活动，适用本条例。
地域和事项 · 「本省行政区域内古树名木大树的保护管理等活动，适用本条例。」
-/
def domain_e79eae5b1b8a_2 : Domain := ⟨"贵州省", "", "古树名木大树的保护管理等活动", false⟩
def check_e79eae5b1b8a_2 := route domain_e79eae5b1b8a_2
theorem rule_e79eae5b1b8a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e79eae5b1b8a_2 p c fact other = .included ↔ territory domain_e79eae5b1b8a_2 p c ∧
    fact domain_e79eae5b1b8a_2.subject = .yes ∧ (domain_e79eae5b1b8a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e79eae5b1b8a_2 p c fact other
example : check_e79eae5b1b8a_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_e79eae5b1b8a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e79eae5b1b8a_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
原文
第三十二条　因建设工程申请移植古树名木大树应当提交下列材料：
（一）移植申请书；
（二）移植方案；
（三）建设项目审批手续；
（四）其他相关资料。
在审批过程中，古树名木大树主管部门应当组织专家对移植方案进行论证。
分项义务 · 「因建设工程申请移植古树名木大树应当提交下列材料：」
-/
def check_e79eae5b1b8a_32 := review .obligation 4
theorem rule_e79eae5b1b8a_32 (xs : List Item) :
    check_e79eae5b1b8a_32 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e79eae5b1b8a_32 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e79eae5b1b8a_32 (List.replicate 4 .yes) = .clear := by decide
example : check_e79eae5b1b8a_32 (List.replicate 4 .unknown) = .pending := by decide
example : check_e79eae5b1b8a_32 (List.replicate 3 .no) = .wrongCount := by decide

/- 《贵州省古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d019a7055b
原文
第二条　在本省行政区域内从事古茶树保护、管理、研究、利用等活动，适用本条例。
地域和事项 · 「在本省行政区域内从事古茶树保护、管理、研究、利用等活动，适用本条例。」
-/
def domain_6ef9cc845d8f_2 : Domain := ⟨"贵州省", "", "从事古茶树保护、管理、研究、利用等活动", false⟩
def check_6ef9cc845d8f_2 := route domain_6ef9cc845d8f_2
theorem rule_6ef9cc845d8f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6ef9cc845d8f_2 p c fact other = .included ↔ territory domain_6ef9cc845d8f_2 p c ∧
    fact domain_6ef9cc845d8f_2.subject = .yes ∧ (domain_6ef9cc845d8f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6ef9cc845d8f_2 p c fact other
example : check_6ef9cc845d8f_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_6ef9cc845d8f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6ef9cc845d8f_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文
第二条　本省行政区域内司法鉴定人、司法鉴定机构、司法鉴定活动及其监督管理，适用本条例。
地域和事项 · 「本省行政区域内司法鉴定人、司法鉴定机构、司法鉴定活动及其监督管理，适用本条例。」
-/
def domain_7c4598d5db53_2 : Domain := ⟨"贵州省", "", "司法鉴定人、司法鉴定机构、司法鉴定活动及其监督管理", false⟩
def check_7c4598d5db53_2 := route domain_7c4598d5db53_2
theorem rule_7c4598d5db53_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7c4598d5db53_2 p c fact other = .included ↔ territory domain_7c4598d5db53_2 p c ∧
    fact domain_7c4598d5db53_2.subject = .yes ∧ (domain_7c4598d5db53_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7c4598d5db53_2 p c fact other
example : check_7c4598d5db53_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_7c4598d5db53_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7c4598d5db53_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文
第二十八条　司法鉴定人有下列情形之一的，应当回避：
（一）本人系案件当事人或者当事人近亲属的；
（二）本人或者其近亲属与案件有利害关系的；
（三）曾参加过同一鉴定事项鉴定的，或者曾作为专家提供过咨询意见的；
（四）曾被聘为有专门知识的人参与过同一鉴定事项法庭质证的；
（五）法律、法规规定应当回避的其他情形。
司法鉴定机构法定代表人或者负责人有前款规定情形之一的，应当书面告知委托人另行选择司法鉴定机构。
司法鉴定人自行提出回避的，由其所属的司法鉴定机构决定；委托人要求司法鉴定人回避的，应当向其所属的司法鉴定机构提出，由司法鉴定机构决定。委托人对司法鉴定机构作出的回避决定有异议的，可以撤销委托。
列举情形之一 · 「司法鉴定人有下列情形之一的，应当回避：」
-/
def check_7c4598d5db53_28 := review .alternative 5
theorem rule_7c4598d5db53_28 (xs : List Item) :
    check_7c4598d5db53_28 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_7c4598d5db53_28 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_7c4598d5db53_28 (List.replicate 5 .no) = .clear := by decide
example : check_7c4598d5db53_28 (List.replicate 5 .unknown) = .pending := by decide
example : check_7c4598d5db53_28 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文
第三十条　有下列情形之一的，司法鉴定机构可以中止鉴定，并书面告知委托人：
（一）被鉴定人或者鉴定材料处于不稳定状态，可能影响鉴定意见的；
（二）被鉴定人不能在规定时间、地点接受检验的；
（三）因特殊检验需预约时间或者等待检验结果的；
（四）须补充鉴定材料的；
（五）无故逾期不支付鉴定费用的；
（六）司法鉴定机构与办案机关书面约定的其他中止鉴定的情形；
（七）法律、法规规定的其他中止鉴定的情形。
司法鉴定机构中止鉴定的，在前款规定情形消失后，应当及时恢复鉴定，并书面告知委托人。
中止鉴定的时间不计算在鉴定时限内。
列举情形之一 · 「有下列情形之一的，司法鉴定机构可以中止鉴定，并书面告知委托人：」
-/
def check_7c4598d5db53_30 := review .alternative 7
theorem rule_7c4598d5db53_30 (xs : List Item) :
    check_7c4598d5db53_30 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_7c4598d5db53_30 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_7c4598d5db53_30 (List.replicate 7 .no) = .clear := by decide
example : check_7c4598d5db53_30 (List.replicate 7 .unknown) = .pending := by decide
example : check_7c4598d5db53_30 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文
第三十一条　有下列情形之一的，司法鉴定机构可以终止鉴定：
（一）发现有本条例第二十七条第二项至第七项规定情形的；
（二）鉴定材料发生耗损，委托人不能补充提供的；
（三）委托人拒不履行司法鉴定委托书规定的义务、被鉴定人拒不配合或者鉴定活动受到严重干扰，致使鉴定无法继续进行的；
（四）委托人主动撤销鉴定委托，或者委托人、诉讼当事人拒绝支付鉴定费用的；
（五）因不可抗力致使鉴定无法继续进行的；
（六）司法鉴定委托书约定的其他终止鉴定的情形；
（七）法律、法规规定的其他需要终止鉴定的情形。
终止鉴定的，司法鉴定机构应当书面告知委托人，说明理由并按照委托约定退还鉴定材料及鉴定费用。
列举情形之一 · 「有下列情形之一的，司法鉴定机构可以终止鉴定：」
-/
def check_7c4598d5db53_31 := review .alternative 7
theorem rule_7c4598d5db53_31 (xs : List Item) :
    check_7c4598d5db53_31 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_7c4598d5db53_31 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_7c4598d5db53_31 (List.replicate 7 .no) = .clear := by decide
example : check_7c4598d5db53_31 (List.replicate 7 .unknown) = .pending := by decide
example : check_7c4598d5db53_31 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文
第三十二条　有下列情形之一的，司法鉴定机构可以根据委托人的要求进行补充鉴定：
（一）原委托鉴定事项有遗漏的；
（二）委托人就原委托鉴定事项提供新的鉴定材料的；
（三）其他需要补充鉴定的情形。
补充鉴定是原委托鉴定的组成部分，应当由原司法鉴定人进行。原司法鉴定人被注销登记或者变更执业机构、无法取得联系的，由司法鉴定机构书面说明情况，并另行指定符合条件的其他司法鉴定人进行。
列举情形之一 · 「有下列情形之一的，司法鉴定机构可以根据委托人的要求进行补充鉴定：」
-/
def check_7c4598d5db53_32 := review .alternative 3
theorem rule_7c4598d5db53_32 (xs : List Item) :
    check_7c4598d5db53_32 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_7c4598d5db53_32 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_7c4598d5db53_32 (List.replicate 3 .no) = .clear := by decide
example : check_7c4598d5db53_32 (List.replicate 3 .unknown) = .pending := by decide
example : check_7c4598d5db53_32 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文
第三十三条　有下列情形之一的，司法鉴定机构可以接受办案机关委托进行重新鉴定：
（一）原司法鉴定人不具有从事委托鉴定事项执业资格的；
（二）原司法鉴定机构超出登记的业务范围组织鉴定的；
（三）原司法鉴定人应当回避没有回避的；
（四）办案机关认为需要重新鉴定的；
（五）法律规定的其他情形。
重新鉴定应当委托原司法鉴定机构以外的其他司法鉴定机构进行；因特殊原因，委托人也可以委托原司法鉴定机构进行，但是原司法鉴定机构应当指定原司法鉴定人以外的其他符合条件的司法鉴定人进行。
接受重新鉴定委托的司法鉴定机构的资质条件应当不低于原司法鉴定机构，进行重新鉴定的司法鉴定人中应当至少有一名具有相关专业高级专业技术职称。
列举情形之一 · 「有下列情形之一的，司法鉴定机构可以接受办案机关委托进行重新鉴定：」
-/
def check_7c4598d5db53_33 := review .alternative 5
theorem rule_7c4598d5db53_33 (xs : List Item) :
    check_7c4598d5db53_33 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_7c4598d5db53_33 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_7c4598d5db53_33 (List.replicate 5 .no) = .clear := by decide
example : check_7c4598d5db53_33 (List.replicate 5 .unknown) = .pending := by decide
example : check_7c4598d5db53_33 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文
第二条　本省行政区域内的噪声污染防治和监督管理，适用本条例。
地域和事项 · 「本省行政区域内的噪声污染防治和监督管理，适用本条例。」
-/
def domain_b581e6e7ef0b_2 : Domain := ⟨"贵州省", "", "的噪声污染防治和监督管理", false⟩
def check_b581e6e7ef0b_2 := route domain_b581e6e7ef0b_2
theorem rule_b581e6e7ef0b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b581e6e7ef0b_2 p c fact other = .included ↔ territory domain_b581e6e7ef0b_2 p c ∧
    fact domain_b581e6e7ef0b_2.subject = .yes ∧ (domain_b581e6e7ef0b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b581e6e7ef0b_2 p c fact other
example : check_b581e6e7ef0b_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_b581e6e7ef0b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b581e6e7ef0b_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301699e463e6e6964
原文
第二条　本省行政区域内从事国有林场规划、建设、保护、利用和管理等活动，适用本条例。
地域和事项 · 「本省行政区域内从事国有林场规划、建设、保护、利用和管理等活动，适用本条例。」
-/
def domain_d2f6205bd09d_2 : Domain := ⟨"贵州省", "", "从事国有林场规划、建设、保护、利用和管理等活动", false⟩
def check_d2f6205bd09d_2 := route domain_d2f6205bd09d_2
theorem rule_d2f6205bd09d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d2f6205bd09d_2 p c fact other = .included ↔ territory domain_d2f6205bd09d_2 p c ∧
    fact domain_d2f6205bd09d_2.subject = .yes ∧ (domain_d2f6205bd09d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d2f6205bd09d_2 p c fact other
example : check_d2f6205bd09d_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_d2f6205bd09d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d2f6205bd09d_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文
第二条　本省行政区域内土地的保护、开发、利用以及相关管理活动，适用本条例。
地域和事项 · 「本省行政区域内土地的保护、开发、利用以及相关管理活动，适用本条例。」
-/
def domain_8fb18be3bb51_2 : Domain := ⟨"贵州省", "", "土地的保护、开发、利用以及相关管理活动", false⟩
def check_8fb18be3bb51_2 := route domain_8fb18be3bb51_2
theorem rule_8fb18be3bb51_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8fb18be3bb51_2 p c fact other = .included ↔ territory domain_8fb18be3bb51_2 p c ∧
    fact domain_8fb18be3bb51_2.subject = .yes ∧ (domain_8fb18be3bb51_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8fb18be3bb51_2 p c fact other
example : check_8fb18be3bb51_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_8fb18be3bb51_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8fb18be3bb51_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eff7b7191d47
原文
第二条　本省行政区域内开展地方志工作，适用本条例。
本条例所称的地方志工作，包括志书、年鉴的编纂、管理、开发利用等工作。
志书包括以县级以上行政区域名称冠名的地方志书，以及部门志、行业志、专题志等。
年鉴包括以县级以上行政区域名称冠名的地方综合年鉴，以及部门年鉴、行业年鉴、专题年鉴等。
地域和事项 · 「本省行政区域内开展地方志工作，适用本条例。」
-/
def domain_351b49f9a7e9_2 : Domain := ⟨"贵州省", "", "开展地方志工作", false⟩
def check_351b49f9a7e9_2 := route domain_351b49f9a7e9_2
theorem rule_351b49f9a7e9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_351b49f9a7e9_2 p c fact other = .included ↔ territory domain_351b49f9a7e9_2 p c ∧
    fact domain_351b49f9a7e9_2.subject = .yes ∧ (domain_351b49f9a7e9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_351b49f9a7e9_2 p c fact other
example : check_351b49f9a7e9_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_351b49f9a7e9_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_351b49f9a7e9_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eff7b7191d47
原文
第五条　县级以上负责地方志工作的机构主管本行政区域的地方志工作，履行下列职责：
（一）组织、指导、督促和检查地方志工作；
（二）拟定地方志工作规划和编纂方案；
（三）组织编纂志书、年鉴；
（四）组织或者指导审查验收下级负责地方志工作的机构编纂的志书、年鉴以及本级其他部门编纂的志书、年鉴；
（五）搜集、整理、保存地方志文献和资料，组织开展旧志的整理、点校和出版，推动方志理论研究；
（六）组织开展地情调查研究；
（七）组织开发利用地方志资源；
（八）组织开展地方志信息化建设和方志馆建设；
（九）组织开展地方志培训、宣传教育和对外交流；
（十）法律、法规规定的其他职责。
发展改革、财政、民族宗教、文化和旅游、人力资源社会保障、新闻出版、广播电视、大数据等有关部门应当在各自职责范围内配合做好地方志相关工作。
分项义务 · 「县级以上负责地方志工作的机构主管本行政区域的地方志工作，履行下列职责：」
-/
def check_351b49f9a7e9_5 := review .obligation 10
theorem rule_351b49f9a7e9_5 (xs : List Item) :
    check_351b49f9a7e9_5 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_351b49f9a7e9_5 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_351b49f9a7e9_5 (List.replicate 10 .yes) = .clear := by decide
example : check_351b49f9a7e9_5 (List.replicate 10 .unknown) = .pending := by decide
example : check_351b49f9a7e9_5 (List.replicate 9 .no) = .wrongCount := by decide

/- 《贵州省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8c05af184f
原文
第三条　在本省行政区域内从事地质环境影响评价和监测、地质灾害防治、矿山地质环境保护以及地质遗迹保护等活动，适用本条例。
地域和事项 · 「在本省行政区域内从事地质环境影响评价和监测、地质灾害防治、矿山地质环境保护以及地质遗迹保护等活动，适用本条例。」
-/
def domain_fcf593e694bf_3 : Domain := ⟨"贵州省", "", "从事地质环境影响评价和监测、地质灾害防治、矿山地质环境保护以及地质遗迹保护等活动", false⟩
def check_fcf593e694bf_3 := route domain_fcf593e694bf_3
theorem rule_fcf593e694bf_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fcf593e694bf_3 p c fact other = .included ↔ territory domain_fcf593e694bf_3 p c ∧
    fact domain_fcf593e694bf_3.subject = .yes ∧ (domain_fcf593e694bf_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_fcf593e694bf_3 p c fact other
example : check_fcf593e694bf_3 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_fcf593e694bf_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fcf593e694bf_3 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8c05af184f
原文
第十八条　依法进行矿产资源开采时，采矿权人应当委托具有相应资质的单位制定矿山地质环境保护与治理方案，并报县级以上人民政府国土资源行政主管部门备案。
矿山地质环境保护与治理方案应当包括下列内容：
（一）矿山基本情况、地质环境现状；
（二）矿山地质环境问题分析、影响程度评估；
（三）矿山地质环境保护与治理措施。
分项义务 · 「矿山地质环境保护与治理方案应当包括下列内容：」
-/
def check_fcf593e694bf_18 := review .obligation 3
theorem rule_fcf593e694bf_18 (xs : List Item) :
    check_fcf593e694bf_18 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_fcf593e694bf_18 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_fcf593e694bf_18 (List.replicate 3 .yes) = .clear := by decide
example : check_fcf593e694bf_18 (List.replicate 3 .unknown) = .pending := by decide
example : check_fcf593e694bf_18 (List.replicate 2 .no) = .wrongCount := by decide

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文
第三十二条　申请办理建设工程规划许可证，应当提交下列材料：
（一）建设项目用地批准文件；
（二）建设项目批准、核准、备案文件；
（三）建设工程设计方案，重大城乡基础设施项目应当提交建设工程初步设计方案；
（四）法律、法规规定的其他材料。
需要建设单位编制修建性详细规划的建设项目，还应当提交修建性详细规划。
分项义务 · 「申请办理建设工程规划许可证，应当提交下列材料：」
-/
def check_92bb440979f4_32 := review .obligation 4
theorem rule_92bb440979f4_32 (xs : List Item) :
    check_92bb440979f4_32 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_92bb440979f4_32 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_92bb440979f4_32 (List.replicate 4 .yes) = .clear := by decide
example : check_92bb440979f4_32 (List.replicate 4 .unknown) = .pending := by decide
example : check_92bb440979f4_32 (List.replicate 3 .no) = .wrongCount := by decide

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文
第三十九条　建设工程竣工规划核实应当包括下列内容：
（一）规划许可文件；
（二）建设用地的性质、位置、界线、面积；
（三）建筑物、构筑物的使用性质、建设规模、平面位置、层数、高度、立面造型、外装材料、外装色彩；
（四）基础设施和公共设施建设，建筑密度、容积率、绿地率、公共绿地面积、停车泊位、后退红线及交通出入口等；
（五）建设用地和代征用地范围内应当拆除、清理的建筑物、构筑物和设施；
（六）法律、法规和规划许可规定的其他内容。
分项义务 · 「建设工程竣工规划核实应当包括下列内容：」
-/
def check_92bb440979f4_39 := review .obligation 6
theorem rule_92bb440979f4_39 (xs : List Item) :
    check_92bb440979f4_39 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_92bb440979f4_39 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_92bb440979f4_39 (List.replicate 6 .yes) = .clear := by decide
example : check_92bb440979f4_39 (List.replicate 6 .unknown) = .pending := by decide
example : check_92bb440979f4_39 (List.replicate 5 .no) = .wrongCount := by decide

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文
第三十二条　申请城市公共交通车辆驾驶人从业资格考试的，应当符合下列条件：
（一）有本地常住户口或者居住证；
（二）取得相应的机动车驾驶证；
（三）近3年内无较大以上且负同等以上责任的交通事故。
从业资格证被吊销的，自吊销之日起3年内不得申请参加从业资格考试。
分项义务 · 「申请城市公共交通车辆驾驶人从业资格考试的，应当符合下列条件：」
-/
def check_92abd2f60118_32 := review .obligation 3
theorem rule_92abd2f60118_32 (xs : List Item) :
    check_92abd2f60118_32 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_92abd2f60118_32 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_92abd2f60118_32 (List.replicate 3 .yes) = .clear := by decide
example : check_92abd2f60118_32 (List.replicate 3 .unknown) = .pending := by decide
example : check_92abd2f60118_32 (List.replicate 2 .no) = .wrongCount := by decide

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文
第三十八条　城市公共交通经营者应当遵守下列规定：
（一）保持车辆整洁，服务和安全设施、应急装置齐全完好；
（二）在公共汽车车厢内显著位置张贴线路站点示意图、投诉举报电话、运营价格标准，设置儿童免费乘车标尺、禁烟标志和老、幼、病、残、孕专用座位，车身前、后设置线路牌，车身右侧设置站点示意图；
（三）出租汽车使用规定的车身识别色、安装“出租”和“TAXI”字样的顶灯，并在显著位置标明经营单位名称、运营价格标准、投诉举报电话、禁烟标志；
（四）出租汽车装置检定合格的计价器；
（五）按照国家或者省的规定安装卫星定位监控系统或者视频监控系统；
（六）遇有抢险救灾、突发公共事件等特殊情况，服从当地人民政府的应急指挥调度；
（七）城市公共交通的其他有关标准和服务规范。
分项义务 · 「城市公共交通经营者应当遵守下列规定：」
-/
def check_92abd2f60118_38 := review .obligation 7
theorem rule_92abd2f60118_38 (xs : List Item) :
    check_92abd2f60118_38 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_92abd2f60118_38 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_92abd2f60118_38 (List.replicate 7 .yes) = .clear := by decide
example : check_92abd2f60118_38 (List.replicate 7 .unknown) = .pending := by decide
example : check_92abd2f60118_38 (List.replicate 6 .no) = .wrongCount := by decide

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文
第四十条　公共汽车驾驶人在运营服务中应当遵守下列规定：
（一）不得在车内吸烟、吃食物；
（二）不得在驾驶车辆时拨打接听手持电话；
（三）进出站点时及时报清线路站名、编号和走向，提示安全注意事项；
（四）按照规定线路运营，不得追抢、中途调头、到站不停、滞站揽客、站外上下乘客、中途甩客；
（五）因故中断运营的，及时向乘客说明原因，并安排乘客免费换乘同线路车辆；
（六）依次进站、规范停靠；
（七）随车携带道路运输证和从业资格证；
（八）城市公共交通的其他有关标准和服务规范。
分项义务 · 「公共汽车驾驶人在运营服务中应当遵守下列规定：」
-/
def check_92abd2f60118_40 := review .obligation 8
theorem rule_92abd2f60118_40 (xs : List Item) :
    check_92abd2f60118_40 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_92abd2f60118_40 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_92abd2f60118_40 (List.replicate 8 .yes) = .clear := by decide
example : check_92abd2f60118_40 (List.replicate 8 .unknown) = .pending := by decide
example : check_92abd2f60118_40 (List.replicate 7 .no) = .wrongCount := by decide

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文
第四十一条　出租汽车驾驶人在运营服务中应当遵守下列规定：
（一）不得在车内吸烟、吃食物；
（二）不得在驾驶车辆时拨打接听手持电话；
（三）载客后关闭空车标志，不得甩客；
（四）待租时启用空车标志，不得拒载；
（五）确需暂停运营服务时启用暂停服务标志；
（六）选择合理的线路或者按照乘客要求的线路行驶，不得故意绕行；
（七）未经乘客同意，不得招揽他人合乘；
（八）按照规定使用计价器；
（九）在专用点候客的，规范停靠、按序载客，在临时停靠站点不得滞站揽客；
（十）随车携带道路运输证和从业资格证；
（十一）城市公共交通的其他有关标准和服务规范。
分项义务 · 「出租汽车驾驶人在运营服务中应当遵守下列规定：」
-/
def check_92abd2f60118_41 := review .obligation 11
theorem rule_92abd2f60118_41 (xs : List Item) :
    check_92abd2f60118_41 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_92abd2f60118_41 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_92abd2f60118_41 (List.replicate 11 .yes) = .clear := by decide
example : check_92abd2f60118_41 (List.replicate 11 .unknown) = .pending := by decide
example : check_92abd2f60118_41 (List.replicate 10 .no) = .wrongCount := by decide

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文
第四十二条　乘客有下列情形之一，城市公共交通车辆驾驶人、乘务员有权拒绝提供城市公共交通服务：
（一）携带影响公共乘车环境物品乘车的；
（二）精神病患者无人监护、酗酒者丧失自控能力无人陪同、行为不能自理者无人看护的；
（三）携带猫、犬等动物乘坐出租汽车的；
（四）乘坐出租汽车出县（市、区）境或者夜间去偏僻地区时，驾驶人需要到就近公安部门办理验证登记手续，乘客拒绝的；
（五）妨碍安全驾驶的其他行为。
禁止携带易燃、易爆、剧毒等危险品乘坐公共交通车辆，禁止携带猫、犬等动物乘坐公共汽车。
列举情形之一 · 「乘客有下列情形之一，城市公共交通车辆驾驶人、乘务员有权拒绝提供城市公共交通服务：」
-/
def check_92abd2f60118_42 := review .alternative 5
theorem rule_92abd2f60118_42 (xs : List Item) :
    check_92abd2f60118_42 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_92abd2f60118_42 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_92abd2f60118_42 (List.replicate 5 .no) = .clear := by decide
example : check_92abd2f60118_42 (List.replicate 5 .unknown) = .pending := by decide
example : check_92abd2f60118_42 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《贵州省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef231704b7134
原文
第十一条　居民选举委员会履行下列职责：
（一）宣传有关法律、法规和政策，解答有关选举咨询；
（二）制定选举工作方案，确定选举方式；
（三）研究确定和培训工作人员；
（四）公布选举方式、投票方式和日程安排；
（五）组织选民登记，审查居民选举资格，公布选民名单，发放参选证；
（六）主持候选人提名工作，明确候选人提名方式，审查候选人资格，公布候选人名单，组织候选人与居民见面；
（七）采取全体有选举权的居民或者每户派代表选举方式的，办理委托投票手续，公布委托人和受托人名单，发放委托投票证；
（八）制作或者领取选票，制作票箱，布置选举会场；
（九）主持选举大会，组织投票，确认选举是否有效，宣布并上报投票结果，公布当选名单；
（十）建立选举工作档案；
（十一）受理申诉，处理选举纠纷；
（十二）主持新老居民委员会的工作移交；
（十三）办理选举工作中的其他事项。
选举工作方案内容主要包括时间安排、工作程序、人选资格条件、选举办法、纪律要求等。选举工作方案在街道换届领导和工作机制指导下，经居民会议或者居民代表会议通过后，由居民选举委员会公布。
居民选举委员会行使职权从组成之日起，至新一届居民委员会产生并完成工作移交时终止。
分项义务 · 「居民选举委员会履行下列职责：」
-/
def check_4b702b7d787b_11 := review .obligation 13
theorem rule_4b702b7d787b_11 (xs : List Item) :
    check_4b702b7d787b_11 xs = .unmet ↔ xs.length = 13 ∧ Item.no ∈ xs :=
  finding_iff .obligation 13 xs
example : check_4b702b7d787b_11 (.no :: List.replicate 12 .unknown) = .unmet := by decide
example : check_4b702b7d787b_11 (List.replicate 13 .yes) = .clear := by decide
example : check_4b702b7d787b_11 (List.replicate 13 .unknown) = .pending := by decide
example : check_4b702b7d787b_11 (List.replicate 12 .no) = .wrongCount := by decide

/- 《贵州省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ade24615ebd
原文
第二条　本条例适用于本省行政区域内县级以上人民政府所在地城区的市容和环境卫生管理。
地域和事项 · 「本条例适用于本省行政区域内县级以上人民政府所在地城区的市容和环境卫生管理。」
-/
def domain_6e072db017af_2 : Domain := ⟨"贵州省", "", "县级以上人民政府所在地城区的市容和环境卫生管理", false⟩
def check_6e072db017af_2 := route domain_6e072db017af_2
theorem rule_6e072db017af_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6e072db017af_2 p c fact other = .included ↔ territory domain_6e072db017af_2 p c ∧
    fact domain_6e072db017af_2.subject = .yes ∧ (domain_6e072db017af_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6e072db017af_2 p c fact other
example : check_6e072db017af_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_6e072db017af_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6e072db017af_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文
第三十条　商品房买卖合同应当包括下列内容：
（一）当事人名称或者姓名和住所；
（二）商品房基本状况；
（三）商品房的销售方式；
（四）商品房价款的确定方式及总价款、付款方式、付款时间；
（五）交付使用条件及日期；
（六）装饰、设备标准承诺；
（七）供水、供电、供热、燃气、通讯、道路、绿化等配套基础设施和公共设施的交付承诺及相关权益、责任；
（八）商品房的能源消耗指标、节能措施和保护要求；
（九）非共有的车位、车库等公共配套建筑的产权归属；
（十）面积差异的处理方式；
（十一）办理产权登记有关事宜；
（十二）解决争议的方法；
（十三）违约责任；
（十四）双方约定的其他事项。
前款约定的商品房价格应当包括水、电等配套设施的建设安装费用。
商品房买卖合同应当附报送备案登记的楼盘表和商品房分户平面图。
推行商品房买卖合同示范文本。
分项义务 · 「商品房买卖合同应当包括下列内容：」
-/
def check_ccc6e08697fc_30 := review .obligation 14
theorem rule_ccc6e08697fc_30 (xs : List Item) :
    check_ccc6e08697fc_30 xs = .unmet ↔ xs.length = 14 ∧ Item.no ∈ xs :=
  finding_iff .obligation 14 xs
example : check_ccc6e08697fc_30 (.no :: List.replicate 13 .unknown) = .unmet := by decide
example : check_ccc6e08697fc_30 (List.replicate 14 .yes) = .clear := by decide
example : check_ccc6e08697fc_30 (List.replicate 14 .unknown) = .pending := by decide
example : check_ccc6e08697fc_30 (List.replicate 13 .no) = .wrongCount := by decide

/- 《贵州省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d3ae8905cf
原文
第十九条　瓶装燃气经营者不得有下列行为：
（一）使用不合格的气瓶或者将不合格的气瓶提供给用户；
（二）未取得移动式压力容器和气瓶充装许可，向罐车和气瓶充装燃气；
（三）向未设置信息化标签、不具有质量安全追溯性的气瓶充装燃气；
（四）向不符合国家规定或者超过检验期限的气瓶充装燃气；
（五）向无危险化学品运输资质的罐车充装燃气；
（六）向罐车和气瓶充装不符合充装介质要求的燃气；
（七）用罐车直接向气瓶充装燃气；
（八）用气瓶相互转充燃气；
（九）向残液量超出国家规定的气瓶充装燃气；
（十）充装误差超出国家规定；
（十一）购销不合格的燃气；
（十二）将充装后的气瓶交无危险化学品运输资质的单位和个人运输；
（十三）违反法律、法规和国家标准的其他行为。
分项禁止 · 「瓶装燃气经营者不得有下列行为：」
-/
def check_fd9490a6d090_19 := review .prohibition 13
theorem rule_fd9490a6d090_19 (xs : List Item) :
    check_fd9490a6d090_19 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_fd9490a6d090_19 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_fd9490a6d090_19 (List.replicate 13 .no) = .clear := by decide
example : check_fd9490a6d090_19 (List.replicate 13 .unknown) = .pending := by decide
example : check_fd9490a6d090_19 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《贵州省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d3ae8905cf
原文
第三十条　燃气用户应当自觉遵守安全用气规则，并不得实施下列行为：
（一）横放、倒置、加热气瓶，倾倒残液，用气瓶相互转充或者将气瓶改充其他介质燃气；
（二）故意损坏气瓶信息化标签、阀门或者改变气瓶漆色；
（三）对室内燃气设施进行包封和暗埋；
（四）将装有燃气设施的厨房改装为卧室、浴室和卫生间；
（五）在装有燃气设施的厨房、锅炉房内住人或者堆放易燃、易爆化学品；
（六）盗用燃气；
（七）其他危及燃气设施安全的行为。
分项禁止 · 「燃气用户应当自觉遵守安全用气规则，并不得实施下列行为：」
-/
def check_fd9490a6d090_30 := review .prohibition 7
theorem rule_fd9490a6d090_30 (xs : List Item) :
    check_fd9490a6d090_30 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_fd9490a6d090_30 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_fd9490a6d090_30 (List.replicate 7 .no) = .clear := by decide
example : check_fd9490a6d090_30 (List.replicate 7 .unknown) = .pending := by decide
example : check_fd9490a6d090_30 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《贵州省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868427b26f3
原文
第二十六条　有下列行为之一的，责令退还或者纠正，限期拆除在非法占用的基本农田上新建的建筑物及其他设施，恢复耕种条件，并按照有关法律、法规的规定分别给予罚款，对单位主管人员由其所在单位或者上级机关给予行政处分：
（一）非法占用基本农田或者未经批准改变基本农田用途的；
（二）无权批准或者越权批准占用基本农田的；
（三）非法转让或者擅自将基本农田保护区内土地用于非农建设经营的；
（四）非法在基本农田保护区内建房、建厂、建窑、建坟、采矿、采石、挖砂、取土、开挖鱼塘和堆放废弃材料等严重毁坏耕种条件的；
（五）人为造成水土流失、土壤沙化或者石化，地力严重退化的。
列举情形之一 · 「有下列行为之一的，责令退还或者纠正，限期拆除在非法占用的基本农田上新建的建筑物及其他设施，恢复耕种条件，并按照有关法律、法规的规定分别给予罚款，对单位主管人员由其所在单位或者上级机关给予行政处分：」
-/
def check_a5f4787c5811_26 := review .alternative 5
theorem rule_a5f4787c5811_26 (xs : List Item) :
    check_a5f4787c5811_26 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_a5f4787c5811_26 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_a5f4787c5811_26 (List.replicate 5 .no) = .clear := by decide
example : check_a5f4787c5811_26 (List.replicate 5 .unknown) = .pending := by decide
example : check_a5f4787c5811_26 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《贵州省夜郎湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aeda6ff15b5
原文
第九条　在准保护区内必须遵守下列规定：
（一）禁止新建、扩建对水体污染严重的建设项目；改建建设项目，不得增加排污量；
（二）禁止向水体排放工业废渣、工业废液、生活垃圾、粪便及其他废物；
（三）禁止在水体中清洗装贮过油类或者有毒有害污染物的船舶、车辆和容器；
（四）禁止使用农药和丢弃农药、农药包装物或者清洗施药器械；
（五）禁止使用炸鱼、毒鱼、电鱼等破坏渔业资源和渔业水域生态环境的方法进行捕捞。
分项义务 · 「在准保护区内必须遵守下列规定：」
-/
def check_af61c35e1ea6_9 := review .obligation 5
theorem rule_af61c35e1ea6_9 (xs : List Item) :
    check_af61c35e1ea6_9 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_af61c35e1ea6_9 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_af61c35e1ea6_9 (List.replicate 5 .yes) = .clear := by decide
example : check_af61c35e1ea6_9 (List.replicate 5 .unknown) = .pending := by decide
example : check_af61c35e1ea6_9 (List.replicate 4 .no) = .wrongCount := by decide

/- 《贵州省夜郎湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aeda6ff15b5
原文
第十条　在饮用水源二级保护区内除遵守本条例第九条规定外，还必须遵守下列规定：
（一）禁止新建、改建、扩建排放污染物的建设项目；已建成的排放污染物的建设项目，由县级以上人民政府责令拆除或者关闭；
（二）禁止设置排污口；
（三）禁止在码头上装卸垃圾、粪便、油类及其他有毒有害物品；
（四）禁止设置水上经营性餐饮、娱乐设施；
（五）禁止从事投饵养殖。
分项义务 · 「在饮用水源二级保护区内除遵守本条例第九条规定外，还必须遵守下列规定：」
-/
def check_af61c35e1ea6_10 := review .obligation 5
theorem rule_af61c35e1ea6_10 (xs : List Item) :
    check_af61c35e1ea6_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_af61c35e1ea6_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_af61c35e1ea6_10 (List.replicate 5 .yes) = .clear := by decide
example : check_af61c35e1ea6_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_af61c35e1ea6_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《贵州省夜郎湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aeda6ff15b5
原文
第十一条　在饮用水源一级保护区内除遵守本条例第十条规定外，还必须遵守下列规定：
（一）禁止设置油库及与供水无关的码头；
（二）禁止向水域排放污水；
（三）禁止堆存废渣、垃圾及其他有毒有害和可能污染水域的物品；
（四）禁止停靠与水源保护无关的船舶；
（五）禁止旅游和游泳；
（六）禁止从事其他可能污染饮用水源的活动。
分项义务 · 「在饮用水源一级保护区内除遵守本条例第十条规定外，还必须遵守下列规定：」
-/
def check_af61c35e1ea6_11 := review .obligation 6
theorem rule_af61c35e1ea6_11 (xs : List Item) :
    check_af61c35e1ea6_11 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_af61c35e1ea6_11 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_af61c35e1ea6_11 (List.replicate 6 .yes) = .clear := by decide
example : check_af61c35e1ea6_11 (List.replicate 6 .unknown) = .pending := by decide
example : check_af61c35e1ea6_11 (List.replicate 5 .no) = .wrongCount := by decide

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文
第四十五条　机动车、非道路移动机械排放检验机构应当遵守下列规定：
（一）依法通过计量认证，使用经依法检定合格的机动车、非道路移动机械排放检验设备；
（二）按照规定的检测方法、技术规范和排放标准进行检验；
（三）不得伪造排放检验结果或者通过安装作弊软件、更换车辆上线检测等弄虚作假的方式出具虚假排放检验报告；
（四）不得以任何形式经营或者参与经营机动车、非道路移动机械排放维修业务；
（五）法律、法规规定应当遵守的其他规定。
生态环境主管部门和认证认可监督管理部门应当对机动车、非道路移动机械排放检验机构的排放检验情况进行监督检查。
分项义务 · 「机动车、非道路移动机械排放检验机构应当遵守下列规定：」
-/
def check_af8aece8f9ad_45 := review .obligation 5
theorem rule_af8aece8f9ad_45 (xs : List Item) :
    check_af8aece8f9ad_45 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_af8aece8f9ad_45 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_af8aece8f9ad_45 (List.replicate 5 .yes) = .clear := by decide
example : check_af8aece8f9ad_45 (List.replicate 5 .unknown) = .pending := by decide
example : check_af8aece8f9ad_45 (List.replicate 4 .no) = .wrongCount := by decide

/- 《贵州省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977797ffb435ab
原文
第二条　在本省行政区域内实施学前教育，适用本条例。
本条例所称学前教育，是指由幼儿园等学前教育机构对三周岁到入小学前的儿童（以下称学前儿童）实施的保育和教育。
地域和事项 · 「在本省行政区域内实施学前教育，适用本条例。」
-/
def domain_6a8eee119388_2 : Domain := ⟨"贵州省", "", "实施学前教育", false⟩
def check_6a8eee119388_2 := route domain_6a8eee119388_2
theorem rule_6a8eee119388_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6a8eee119388_2 p c fact other = .included ↔ territory domain_6a8eee119388_2 p c ∧
    fact domain_6a8eee119388_2.subject = .yes ∧ (domain_6a8eee119388_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6a8eee119388_2 p c fact other
example : check_6a8eee119388_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_6a8eee119388_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6a8eee119388_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977797ffb435ab
原文
第十七条　幼儿园园长、教师、保育员、卫生保健人员、安全保卫人员和其他工作人员不得实施下列行为：
（一）体罚、变相体罚、歧视、侮辱、恐吓、虐待、性骚扰、性侵害学前儿童，或者指使他人实施相关行为；
（二）向学前儿童宣传恐怖、暴力、迷信、色情等内容；
（三）播放不适宜学前儿童观看的影像；
（四）向学前儿童及其家长组织征订教学材料，推销或者变相推销商品、服务以及利用教职工身份进行牟利等；
（五）向家长索取或者变相索取财物，要求提供与保育教育工作无关的便利，扣留、没收学前儿童物品；
（六）泄露其在保育教育工作中获取的学前儿童及其家庭成员个人信息；
（七）其他违反职业道德规范或者危害儿童身心安全的行为。
分项禁止 · 「幼儿园园长、教师、保育员、卫生保健人员、安全保卫人员和其他工作人员不得实施下列行为：」
-/
def check_6a8eee119388_17 := review .prohibition 7
theorem rule_6a8eee119388_17 (xs : List Item) :
    check_6a8eee119388_17 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_6a8eee119388_17 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_6a8eee119388_17 (List.replicate 7 .no) = .clear := by decide
example : check_6a8eee119388_17 (List.replicate 7 .unknown) = .pending := by decide
example : check_6a8eee119388_17 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《贵州省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c8a36846f8
原文
第二条　本省行政区域内学生在学校教育教学活动期间或者学校组织的校外活动中，以及在学校负有管理责任的校舍、场地和其他教育教学设施、生活设施内人身伤害事故的预防与处理，适用本条例。
地域和事项 · 「本省行政区域内学生在学校教育教学活动期间或者学校组织的校外活动中，以及在学校负有管理责任的校舍、场地和其他教育教学设施、生活设施内人身伤害事故的预防与处理，适用本条例。」
-/
def domain_df810be7c986_2 : Domain := ⟨"贵州省", "", "学生在学校教育教学活动期间或者学校组织的校外活动中，以及在学校负有管理责任的校舍、场地和其他教育教学设施、生活设施内人身伤害事故的预防与处理", false⟩
def check_df810be7c986_2 := route domain_df810be7c986_2
theorem rule_df810be7c986_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_df810be7c986_2 p c fact other = .included ↔ territory domain_df810be7c986_2 p c ∧
    fact domain_df810be7c986_2.subject = .yes ∧ (domain_df810be7c986_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_df810be7c986_2 p c fact other
example : check_df810be7c986_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_df810be7c986_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_df810be7c986_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c8a36846f8
原文
第八条　教育行政部门应当加强学校安全工作，履行下列职责：
（一）建立和完善学生人身伤害事故预防机制；
（二）制定学生人身伤害事故处理应急预案，将学校安全工作纳入学校目标管理，完善学校安全工作考核机制；
（三）组织开展安全知识培训；
（四）定期组织对校舍和其他教育教学设施设备进行安全检查；
（五）督促学校建立健全并落实预防学生人身伤害事故的制度和措施；
（六）指导、监督学校建立健全校车安全管理制度，落实校车安全管理责任，组织学校开展交通安全教育；
（七）协调其他相关部门共同做好学校安全管理工作；
（八）法律、法规规定的其他职责。
分项义务 · 「教育行政部门应当加强学校安全工作，履行下列职责：」
-/
def check_df810be7c986_8 := review .obligation 8
theorem rule_df810be7c986_8 (xs : List Item) :
    check_df810be7c986_8 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_df810be7c986_8 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_df810be7c986_8 (List.replicate 8 .yes) = .clear := by decide
example : check_df810be7c986_8 (List.replicate 8 .unknown) = .pending := by decide
example : check_df810be7c986_8 (List.replicate 7 .no) = .wrongCount := by decide

/- 《贵州省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c8a36846f8
原文
第九条　公安机关应当履行下列职责：
（一）指导和监督学校做好安全保卫工作，加强学校及其周边治安管理，及时制止和查处危害学生人身安全的违法犯罪行为；
（二）加强学校周边道路交通安全管理，依法在学校门前道路设置交通警示和限速标识、施划人行横线，在交通复杂路段学校的上学、放学时段维护道路交通秩序；
（三）加强对校车及驾驶人员的安全管理和监督检查；
（四）协助学校开展治安防范、消防和交通安全知识教育。
消防救援机构应当对学校履行消防工作职责情况进行监督抽查，督促指导学校规范消防安全管理，协助指导学校开展消防安全宣传培训教育工作。
分项义务 · 「公安机关应当履行下列职责：」
-/
def check_df810be7c986_9 := review .obligation 4
theorem rule_df810be7c986_9 (xs : List Item) :
    check_df810be7c986_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_df810be7c986_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_df810be7c986_9 (List.replicate 4 .yes) = .clear := by decide
example : check_df810be7c986_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_df810be7c986_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《贵州省安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c784a246f5
原文
第二条　在本省行政区域内从事安全技术防范产品生产、销售和安全技术防范系统设计、施工、维修、使用等活动，适用本条例。
地域和事项 · 「在本省行政区域内从事安全技术防范产品生产、销售和安全技术防范系统设计、施工、维修、使用等活动，适用本条例。」
-/
def domain_5f40d56fd4fe_2 : Domain := ⟨"贵州省", "", "从事安全技术防范产品生产、销售和安全技术防范系统设计、施工、维修、使用等活动", false⟩
def check_5f40d56fd4fe_2 := route domain_5f40d56fd4fe_2
theorem rule_5f40d56fd4fe_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5f40d56fd4fe_2 p c fact other = .included ↔ territory domain_5f40d56fd4fe_2 p c ∧
    fact domain_5f40d56fd4fe_2.subject = .yes ∧ (domain_5f40d56fd4fe_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5f40d56fd4fe_2 p c fact other
example : check_5f40d56fd4fe_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_5f40d56fd4fe_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5f40d56fd4fe_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文
第二十五条　承担安全评价、认证、检测、检验职责的机构应当具备国家规定的资质条件，建立并实施服务公开和报告公开制度，严格遵守相关标准和规范开展执业活动，出具安全评价、认证、检测、检验结论应当客观公正，并不得有下列行为：
（一）违法更改或者简化安全评价、认证、检测、检验程序和内容；
（二）转让、转包承接的服务项目；
（三）出具失实报告；
（四）租借资质、挂靠、出具虚假报告。
按照规定需要到现场进行勘验和检测检验的，应当如实记录现场工作情况，并在安全评价、认证、检测、检验结论中附具相关证明材料。
分项禁止 · 「承担安全评价、认证、检测、检验职责的机构应当具备国家规定的资质条件，建立并实施服务公开和报告公开制度，严格遵守相关标准和规范开展执业活动，出具安全评价、认证、检测、检验结论应当客观公正，并不得有下列行为：」
-/
def check_440172a91365_25 := review .prohibition 4
theorem rule_440172a91365_25 (xs : List Item) :
    check_440172a91365_25 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_440172a91365_25 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_440172a91365_25 (List.replicate 4 .no) = .clear := by decide
example : check_440172a91365_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_440172a91365_25 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文
第二十七条　车站、码头、机场、歌舞厅、影剧院、体育场馆、医院、学校、养老院、福利院、托儿所、幼儿园、宾馆、饭店、商场、集贸市场、旅游景区、娱乐场所等人员密集场所，应当符合下列要求：
（一）不得违法改变场所建筑的主体和承重结构；
（二）设置标志明显的安全出口和符合疏散要求的疏散通道，并确保畅通；
（三）制定火灾、踩踏事故专项应急预案，配备应急广播和指挥系统、应急照明设施、消防器材，安装必要的安全监控系统，并确保完好、有效；
（四）不得超过规定的容纳人数；
（五）配备应急救援人员，组织生产安全事故应急救援演练；
（六）有关责任人能够熟练使用应急广播和指挥系统，掌握应急救援预案的全部内容；
（七）从业人员能够熟练使用消防器材、安全设施，知晓安全出口和疏散通道的位置及本岗位的应急救援职责；
（八）法律、法规、国家标准、行业标准或者地方标准规定的其他安全生产要求。
分项义务 · 「车站、码头、机场、歌舞厅、影剧院、体育场馆、医院、学校、养老院、福利院、托儿所、幼儿园、宾馆、饭店、商场、集贸市场、旅游景区、娱乐场所等人员密集场所，应当符合下列要求：」
-/
def check_440172a91365_27 := review .obligation 8
theorem rule_440172a91365_27 (xs : List Item) :
    check_440172a91365_27 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_440172a91365_27 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_440172a91365_27 (List.replicate 8 .yes) = .clear := by decide
example : check_440172a91365_27 (List.replicate 8 .unknown) = .pending := by decide
example : check_440172a91365_27 (List.replicate 7 .no) = .wrongCount := by decide

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文
第四十二条　县级以上人民政府应急管理部门和其他负有安全生产监督管理职责的部门，应当依法对生产经营单位的安全生产实施监督管理，并履行下列职责：
（一）建立并落实安全生产监督管理和行政执法责任制，指导、监督、检查生产经营单位建立、健全和落实全员安全生产责任制，安全生产规章制度，安全风险管控和隐患排查治理，重大危险源辨识、评估、监控、安全生产教育培训等制度；
（二）依法对涉及安全生产的事项实施审查批准，依法查处本行业、本领域的安全生产违法行为；
（三）对生产经营单位执行有关安全生产法律、法规和国家标准、行业标准、地方标准的情况，落实安全生产管理机构及人员和相关安全生产设施、按规定提取使用安全生产费用的情况进行检查；
（四）按照职责分工对管辖范围内的安全生产培训工作进行监督管理；
（五）定期召开安全生产工作会议，分析安全生产形势，研究、制定预防事故的措施和方案，协调、解决安全生产和监督管理工作中的问题；
（六）依法制定并组织实施安全生产年度监督检查计划，安全生产年度监督检查计划应当相互协调；
（七）法律、法规规定的其他职责。
分项义务 · 「县级以上人民政府应急管理部门和其他负有安全生产监督管理职责的部门，应当依法对生产经营单位的安全生产实施监督管理，并履行下列职责：」
-/
def check_440172a91365_42 := review .obligation 7
theorem rule_440172a91365_42 (xs : List Item) :
    check_440172a91365_42 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_440172a91365_42 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_440172a91365_42 (List.replicate 7 .yes) = .clear := by decide
example : check_440172a91365_42 (List.replicate 7 .unknown) = .pending := by decide
example : check_440172a91365_42 (List.replicate 6 .no) = .wrongCount := by decide

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文
第九条　代表应当履行下列义务：
（一）模范地遵守宪法和法律、法规，保守国家秘密，在自己参加的生产、工作和社会活动中，协助宪法和法律、法规的实施；
（二）按时出席本级人民代表大会会议，认真审议各项议案、报告和其他议题，发表意见，参加选举和表决，遵守会议纪律，做好会议期间的各项工作；
（三）带头宣传贯彻本级人民代表大会会议精神；
（四）积极参加统一组织的视察、专题调研、执法检查等履职活动；
（五）加强履职学习和调查研究，不断提高履职能力；
（六）与原选区选民或者原选举单位和人民群众保持密切联系，听取和反映他们的意见和要求，努力为人民服务；
（七）带头践行社会主义核心价值观，铸牢中华民族共同体意识，自觉遵守社会公德，廉洁自律，公道正派，勤勉尽责；
（八）法律、法规规定的其他义务。
分项义务 · 「代表应当履行下列义务：」
-/
def check_e614d2d8eabb_9 := review .obligation 8
theorem rule_e614d2d8eabb_9 (xs : List Item) :
    check_e614d2d8eabb_9 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_e614d2d8eabb_9 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_e614d2d8eabb_9 (List.replicate 8 .yes) = .clear := by decide
example : check_e614d2d8eabb_9 (List.replicate 8 .unknown) = .pending := by decide
example : check_e614d2d8eabb_9 (List.replicate 7 .no) = .wrongCount := by decide

/- 《贵州省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11bc98210177
原文
第二条　本省行政区域内开展反恐怖主义工作，适用本办法。
地域和事项 · 「本省行政区域内开展反恐怖主义工作，适用本办法。」
-/
def domain_c6be35123998_2 : Domain := ⟨"贵州省", "", "开展反恐怖主义工作", false⟩
def check_c6be35123998_2 := route domain_c6be35123998_2
theorem rule_c6be35123998_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c6be35123998_2 p c fact other = .included ↔ territory domain_c6be35123998_2 p c ∧
    fact domain_c6be35123998_2.subject = .yes ∧ (domain_c6be35123998_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c6be35123998_2 p c fact other
example : check_c6be35123998_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_c6be35123998_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c6be35123998_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef23b5ca914b6
原文
第十条　居民委员会履行下列职责：
（一）宣传宪法、法律、法规，宣传党和国家的政策，支持和推动居民履行法律规定的义务，维护居民的合法权益；
（二）支持和引导居民践行社会主义核心价值观，铸牢中华民族共同体意识，倡导良好社会风俗和文明健康、绿色环保的生活方式，开展文体活动和社区环境治理；
（三）办理本社区居民的公共事务和公益事业，开展便民利民的社区服务活动，关心关爱老年人、儿童、残疾人和困难居民，指导、帮助和监督未成年人的监护人履行监护职责；
（四）调解民间纠纷，促进家庭和睦、邻里和谐、社区安宁；
（五）协助维护社会治安，组织居民参与群防群治，协助处理信访事项和协调化解矛盾纠纷，协助做好社区矫正工作和刑满释放人员帮教工作，协助做好突发事件应对工作；
（六）支持和引导社会组织、社会工作者、志愿者等社会力量参与社区治理，提供社区服务；
（七）指导和协助设立业主大会、选举业主委员会、组建物业管理委员会，协助指导和监督业主大会、业主委员会、物业管理委员会依法履行职责，协助调解物业纠纷；
（八）协助人民政府或者街道办事处做好与居民利益有关的其他工作；
（九）向人民政府或者街道办事处反映居民的意见、要求和提出建议。
多民族居住地区的居民委员会，应当支持和引导居民增进团结、互相尊重、互相帮助。
分项义务 · 「居民委员会履行下列职责：」
-/
def check_39e9a4982da2_10 := review .obligation 9
theorem rule_39e9a4982da2_10 (xs : List Item) :
    check_39e9a4982da2_10 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_39e9a4982da2_10 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_39e9a4982da2_10 (List.replicate 9 .yes) = .clear := by decide
example : check_39e9a4982da2_10 (List.replicate 9 .unknown) = .pending := by decide
example : check_39e9a4982da2_10 (List.replicate 8 .no) = .wrongCount := by decide

/- 《贵州省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae0dd2614d6
原文
第二条　在本省行政区域内开发、利用、节约、保护和管理水资源，适用本办法。
地域和事项 · 「在本省行政区域内开发、利用、节约、保护和管理水资源，适用本办法。」
-/
def domain_76fa98a93921_2 : Domain := ⟨"贵州省", "", "开发、利用、节约、保护和管理水资源", false⟩
def check_76fa98a93921_2 := route domain_76fa98a93921_2
theorem rule_76fa98a93921_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_76fa98a93921_2 p c fact other = .included ↔ territory domain_76fa98a93921_2 p c ∧
    fact domain_76fa98a93921_2.subject = .yes ∧ (domain_76fa98a93921_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_76fa98a93921_2 p c fact other
example : check_76fa98a93921_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_76fa98a93921_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_76fa98a93921_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d65a7b48c6e72
原文
第七条　烟草公司在烟叶的种植、收购中，应当遵守下列规定：
（一）向烟叶种植者宣传烟叶种植计划、价格、补贴、收购等政策；
（二）与烟叶种植者签订烟叶收购合同，约定种植面积、收购价格以及双方的权利和义务，并严格按照合同约定收购烟叶；
（三）组织推广优良品种，供应优良种苗，提供种植、烘烤、分级等技术服务；
（四）在烟叶收购站（点）公示烟叶种植计划分配、合同签订、收购价格、收购标准、实物标样、补贴兑现等情况，并通过公开投诉举报电话等方式，接受社会监督；
（五）法律、法规和国家有关规定。
分项义务 · 「烟草公司在烟叶的种植、收购中，应当遵守下列规定：」
-/
def check_ed63417f03ac_7 := review .obligation 5
theorem rule_ed63417f03ac_7 (xs : List Item) :
    check_ed63417f03ac_7 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ed63417f03ac_7 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ed63417f03ac_7 (List.replicate 5 .yes) = .clear := by decide
example : check_ed63417f03ac_7 (List.replicate 5 .unknown) = .pending := by decide
example : check_ed63417f03ac_7 (List.replicate 4 .no) = .wrongCount := by decide

/- 《贵州省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d65a7b48c6e72
原文
第十三条　取得烟草专卖零售许可证的企业或者个人，应当遵守下列规定：
（一）在经营烟草制品零售业务中明码标价，诚信经营；
（二）在烟草专卖零售许可证标明的当地烟草专卖批发企业进货；
（三）在烟草专卖零售许可证核定的许可范围内经营；
（四）在烟草专卖零售许可证核定的经营地址经营；
（五）在经营场所显著位置摆放烟草专卖零售许可证正本；
（六）不得买卖、出租、出借或者以其他形式非法转让烟草专卖零售许可证；
（七）法律、法规和国家有关规定。
分项义务 · 「取得烟草专卖零售许可证的企业或者个人，应当遵守下列规定：」
-/
def check_ed63417f03ac_13 := review .obligation 7
theorem rule_ed63417f03ac_13 (xs : List Item) :
    check_ed63417f03ac_13 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_ed63417f03ac_13 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_ed63417f03ac_13 (List.replicate 7 .yes) = .clear := by decide
example : check_ed63417f03ac_13 (List.replicate 7 .unknown) = .pending := by decide
example : check_ed63417f03ac_13 (List.replicate 6 .no) = .wrongCount := by decide

/- 《贵州省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128888c933fb3
原文
第十八条　集会、游行、示威的负责人在集会、游行、示威中，应当履行下列义务：
（一）随时保持与人民警察现场负责人的联系，组织好集会、游行、示威；
（二）负责维持集会、游行、示威的秩序，严格防止其他人进入队伍；
（三）指定专人佩戴统一标志，协助人民警察维持秩序；
（四）应当按照许可的目的、方式、标语、口号、起止时间、地点、路线进行。
分项义务 · 「集会、游行、示威的负责人在集会、游行、示威中，应当履行下列义务：」
-/
def check_e270f298d61e_18 := review .obligation 4
theorem rule_e270f298d61e_18 (xs : List Item) :
    check_e270f298d61e_18 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e270f298d61e_18 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e270f298d61e_18 (List.replicate 4 .yes) = .clear := by decide
example : check_e270f298d61e_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_e270f298d61e_18 (List.replicate 3 .no) = .wrongCount := by decide

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文
第二条　本条例适用于本省行政区域内的工会组织及其相关活动。
地域和事项 · 「本条例适用于本省行政区域内的工会组织及其相关活动。」
-/
def domain_43176c0f8570_2 : Domain := ⟨"贵州省", "", "的工会组织及其相关活动", false⟩
def check_43176c0f8570_2 := route domain_43176c0f8570_2
theorem rule_43176c0f8570_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_43176c0f8570_2 p c fact other = .included ↔ territory domain_43176c0f8570_2 p c ∧
    fact domain_43176c0f8570_2.subject = .yes ∧ (domain_43176c0f8570_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_43176c0f8570_2 p c fact other
example : check_43176c0f8570_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_43176c0f8570_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_43176c0f8570_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省市政公用事业特许经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7da1208b5
原文
第二十八条　市政公用事业主管部门应当履行下列职责：
（一）组织编制特许经营项目的实施方案；
（二）公布特许经营者基本情况，特许经营的内容及期限，收费标准及支付方式，质量标准及保证措施，对消费者的保护和赔偿责任等；
（三）监督特许经营者履行法定义务和特许经营协议；
（四）受理、处理和公布对特许经营者的投诉；
（五）组织专家对特许经营者的经营情况进行中期评估或者年度评估，对评估中存在的问题督促其限期整改；
（六）制定市政公用事业特许经营应急预案，在出现危及或者可能危及公共利益、公共安全的紧急情况时，采取有效措施或者临时接管特许经营项目；
（七）制定安全标准和保障制度，对有关设备、设施、作业场所、操作规程等进行监督检查；
（八）向本级人民政府和上一级市政公用事业主管部门提交年度特许经营实施情况报告；
（九）协助价格主管部门核算和监控企业成本，必要时提出价格调整建议；
（十）特许经营期满或者提前终止特许经营权后，依照法律、法规、规章的规定和特许经营协议的约定接收或者监督原特许经营者向新特许经营者移交特许经营项目和有关资料；
（十一）依法应当履行的其他职责。
分项义务 · 「市政公用事业主管部门应当履行下列职责：」
-/
def check_68dfe638cb55_28 := review .obligation 11
theorem rule_68dfe638cb55_28 (xs : List Item) :
    check_68dfe638cb55_28 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_68dfe638cb55_28 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_68dfe638cb55_28 (List.replicate 11 .yes) = .clear := by decide
example : check_68dfe638cb55_28 (List.replicate 11 .unknown) = .pending := by decide
example : check_68dfe638cb55_28 (List.replicate 10 .no) = .wrongCount := by decide

/- 《贵州省开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c2b774cc1
原文
第八条　设立省级开发区应当提交下列材料：
（一）设立省级开发区的申请；
（二）可行性报告；
（三）土地利用方案；
（四）选址意见书；
（五）规划环境影响评价审查意见；
（六）国家和省规定的其他材料。
分项义务 · 「设立省级开发区应当提交下列材料：」
-/
def check_0a3fa4418af9_8 := review .obligation 6
theorem rule_0a3fa4418af9_8 (xs : List Item) :
    check_0a3fa4418af9_8 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_0a3fa4418af9_8 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_0a3fa4418af9_8 (List.replicate 6 .yes) = .clear := by decide
example : check_0a3fa4418af9_8 (List.replicate 6 .unknown) = .pending := by decide
example : check_0a3fa4418af9_8 (List.replicate 5 .no) = .wrongCount := by decide

/- 《贵州省开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c2b774cc1
原文
第十二条　开发区管理委员会履行下列职责：
（一）贯彻执行国家法律、法规和各项方针政策，制定和实施开发区各项管理制度和规定；
（二）编制开发区经济和社会发展中长期规划和有关专项规划，经批准后组织实施；
（三）按照规定权限审批开发区的投资项目；
（四）开发区基础设施和公共设施的建设管理；
（五）对开发区的企业、事业单位进行协调和服务；
（六）按照规定权限管理统计、生态环境保护、安全生产等工作；
（七）设立投融资机构，拓展融资渠道；
（八）县级以上人民政府依法授予的其他职责。
分项义务 · 「开发区管理委员会履行下列职责：」
-/
def check_0a3fa4418af9_12 := review .obligation 8
theorem rule_0a3fa4418af9_12 (xs : List Item) :
    check_0a3fa4418af9_12 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_0a3fa4418af9_12 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_0a3fa4418af9_12 (List.replicate 8 .yes) = .clear := by decide
example : check_0a3fa4418af9_12 (List.replicate 8 .unknown) = .pending := by decide
example : check_0a3fa4418af9_12 (List.replicate 7 .no) = .wrongCount := by decide

/- 《贵州省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae47ff497884
原文
第三条　本省行政区域内根据国防需要征集公民服现役的工作，适用本条例。
地域和事项 · 「本省行政区域内根据国防需要征集公民服现役的工作，适用本条例。」
-/
def domain_26decd41d314_3 : Domain := ⟨"贵州省", "", "根据国防需要征集公民服现役的工作", false⟩
def check_26decd41d314_3 := route domain_26decd41d314_3
theorem rule_26decd41d314_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_26decd41d314_3 p c fact other = .included ↔ territory domain_26decd41d314_3 p c ∧
    fact domain_26decd41d314_3.subject = .yes ∧ (domain_26decd41d314_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_26decd41d314_3 p c fact other
example : check_26decd41d314_3 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_26decd41d314_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_26decd41d314_3 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915a05b6a917b9
原文
第十六条　自然人、法人和非法人组织开展演出、比赛、销售、拍卖等经营性活动，承诺将全部或者部分所得用于慈善目的的，应当遵守下列规定：
（一）在举办活动前与慈善组织或者其他接受捐赠的人签订捐赠协议；
（二）在捐赠协议中明确约定经营性活动所得用于捐赠的具体比例或者金额、用途以及履行时限等；
（三）对外宣传应当符合捐赠协议的约定，不得有虚假或者引人误解的内容；
（四）按照捐赠协议履行捐赠义务，并将捐赠情况向社会公开；
（五）法律、法规规定的其他要求。
分项义务 · 「自然人、法人和非法人组织开展演出、比赛、销售、拍卖等经营性活动，承诺将全部或者部分所得用于慈善目的的，应当遵守下列规定：」
-/
def check_d6c709412b76_16 := review .obligation 5
theorem rule_d6c709412b76_16 (xs : List Item) :
    check_d6c709412b76_16 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d6c709412b76_16 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d6c709412b76_16 (List.replicate 5 .yes) = .clear := by decide
example : check_d6c709412b76_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_d6c709412b76_16 (List.replicate 4 .no) = .wrongCount := by decide

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文
第二条　本省行政区域内招标投标活动及其监督管理，适用本条例。
地域和事项 · 「本省行政区域内招标投标活动及其监督管理，适用本条例。」
-/
def domain_f3c80488bb5b_2 : Domain := ⟨"贵州省", "", "招标投标活动及其监督管理", false⟩
def check_f3c80488bb5b_2 := route domain_f3c80488bb5b_2
theorem rule_f3c80488bb5b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f3c80488bb5b_2 p c fact other = .included ↔ territory domain_f3c80488bb5b_2 p c ∧
    fact domain_f3c80488bb5b_2.subject = .yes ∧ (domain_f3c80488bb5b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f3c80488bb5b_2 p c fact other
example : check_f3c80488bb5b_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_f3c80488bb5b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f3c80488bb5b_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文
第三十五条　有下列情形之一的，评标委员会应当否决其投标：
（一）投标文件未经投标单位盖章和单位负责人签字；
（二）联合体投标没有提交共同投标协议；
（三）投标人不符合国家或者招标文件规定的资格条件；
（四）同一投标人提交两个以上不同的投标文件或者投标报价，但招标文件要求提交备选投标的除外；
（五）投标人的投标报价低于成本或者高于招标文件设定的最高投标限价；
（六）投标文件没有对招标文件的实质性要求和条件作出响应；
（七）投标人有串通投标、弄虚作假、行贿等违法行为；
（八）法律、法规规定的其他情形。
列举情形之一 · 「有下列情形之一的，评标委员会应当否决其投标：」
-/
def check_f3c80488bb5b_35 := review .alternative 8
theorem rule_f3c80488bb5b_35 (xs : List Item) :
    check_f3c80488bb5b_35 xs = .matched ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 8 xs
example : check_f3c80488bb5b_35 (.yes :: List.replicate 7 .unknown) = .matched := by decide
example : check_f3c80488bb5b_35 (List.replicate 8 .no) = .clear := by decide
example : check_f3c80488bb5b_35 (List.replicate 8 .unknown) = .pending := by decide
example : check_f3c80488bb5b_35 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《贵州省数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019159fd59ef1762
原文
第二条　在本省行政区域内的数据流通交易及其相关促进、保障、监管等活动，适用本条例。
本条例所称数据流通交易范围包括数据资源及其与算力资源、算法模型等综合形成的数据产品和服务。
地域和事项 · 「在本省行政区域内的数据流通交易及其相关促进、保障、监管等活动，适用本条例。」
-/
def domain_10153274ecca_2 : Domain := ⟨"贵州省", "", "的数据流通交易及其相关促进、保障、监管等活动", false⟩
def check_10153274ecca_2 := route domain_10153274ecca_2
theorem rule_10153274ecca_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_10153274ecca_2 p c fact other = .included ↔ territory domain_10153274ecca_2 p c ∧
    fact domain_10153274ecca_2.subject = .yes ∧ (domain_10153274ecca_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_10153274ecca_2 p c fact other
example : check_10153274ecca_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_10153274ecca_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_10153274ecca_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1
原文
第二条　本省行政区域内文明行为促进及其相关工作，适用本条例。
地域和事项 · 「本省行政区域内文明行为促进及其相关工作，适用本条例。」
-/
def domain_0b7bbd2bd614_2 : Domain := ⟨"贵州省", "", "文明行为促进及其相关工作", false⟩
def check_0b7bbd2bd614_2 := route domain_0b7bbd2bd614_2
theorem rule_0b7bbd2bd614_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0b7bbd2bd614_2 p c fact other = .included ↔ territory domain_0b7bbd2bd614_2 p c ∧
    fact domain_0b7bbd2bd614_2.subject = .yes ∧ (domain_0b7bbd2bd614_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0b7bbd2bd614_2 p c fact other
example : check_0b7bbd2bd614_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_0b7bbd2bd614_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0b7bbd2bd614_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1
原文
第五条　县级以上精神文明建设工作指导机构负责本行政区域内文明行为促进工作，履行下列职责：
（一）制定文明行为促进工作规划、计划；
（二）指导、协调、监督、检查文明行为促进工作；
（三）组织开展文明行为先进典型宣传、表彰等活动；
（四）督促有关单位查处不文明行为；
（五）法律、法规和上级有关部门规定的其他职责。
县级以上人民政府有关部门应当按照各自职责做好文明行为促进工作。
企业事业单位和工会、共青团、妇联等团体，应当按照各自职责做好文明行为促进工作。
分项义务 · 「县级以上精神文明建设工作指导机构负责本行政区域内文明行为促进工作，履行下列职责：」
-/
def check_0b7bbd2bd614_5 := review .obligation 5
theorem rule_0b7bbd2bd614_5 (xs : List Item) :
    check_0b7bbd2bd614_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_0b7bbd2bd614_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_0b7bbd2bd614_5 (List.replicate 5 .yes) = .clear := by decide
example : check_0b7bbd2bd614_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_0b7bbd2bd614_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《贵州省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300d0d8f56851
原文
第二条　本条例适用于本省行政区域内的文物和具有科学价值的古脊椎动物化石、古人类化石的保护、利用和管理。
地域和事项 · 「本条例适用于本省行政区域内的文物和具有科学价值的古脊椎动物化石、古人类化石的保护、利用和管理。」
-/
def domain_75e862d2e613_2 : Domain := ⟨"贵州省", "", "的文物和具有科学价值的古脊椎动物化石、古人类化石的保护、利用和管理", false⟩
def check_75e862d2e613_2 := route domain_75e862d2e613_2
theorem rule_75e862d2e613_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_75e862d2e613_2 p c fact other = .included ↔ territory domain_75e862d2e613_2 p c ∧
    fact domain_75e862d2e613_2.subject = .yes ∧ (domain_75e862d2e613_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_75e862d2e613_2 p c fact other
example : check_75e862d2e613_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_75e862d2e613_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_75e862d2e613_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文
第二条　本省行政区域内旅游促进与发展、旅游规划与资源保护开发、旅游经营与权益保护、旅游安全与监督管理，适用本条例。
地域和事项 · 「本省行政区域内旅游促进与发展、旅游规划与资源保护开发、旅游经营与权益保护、旅游安全与监督管理，适用本条例。」
-/
def domain_c368abf7ef45_2 : Domain := ⟨"贵州省", "", "旅游促进与发展、旅游规划与资源保护开发、旅游经营与权益保护、旅游安全与监督管理", false⟩
def check_c368abf7ef45_2 := route domain_c368abf7ef45_2
theorem rule_c368abf7ef45_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c368abf7ef45_2 p c fact other = .included ↔ territory domain_c368abf7ef45_2 p c ∧
    fact domain_c368abf7ef45_2.subject = .yes ∧ (domain_c368abf7ef45_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c368abf7ef45_2 p c fact other
example : check_c368abf7ef45_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_c368abf7ef45_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c368abf7ef45_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
