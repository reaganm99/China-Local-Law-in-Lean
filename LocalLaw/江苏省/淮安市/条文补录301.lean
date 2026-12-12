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

/- 《淮安国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b736b4f6d0c55
原文
第六条　淮安区人民政府具体组织开展淮安国家历史文化名城的保护工作，牵头建立淮安国家历史文化名城保护工作推进机制，并履行下列职责：
（一）落实淮安国家历史文化名城的保护规划，编制历史文化街区、历史地段保护规划；
（二）组织开展保护对象普查，编制、公布保护名录并进行动态管理；
（三）编制并实施年度保护传承利用相关项目、计划；
（四）宣传、贯彻落实保护有关法律、法规；
（五）开展保护传承利用调查研究、信息收集整理、教育培训和对外交流；
（六）办理上级政府以及相关部门交办的保护事项。
淮安区人民政府应当将保护经费列入财政预算，明确所属部门、镇人民政府、街道办事处的保护职责，依法做好综合执法工作。
分项义务 · 「淮安区人民政府具体组织开展淮安国家历史文化名城的保护工作，牵头建立淮安国家历史文化名城保护工作推进机制，并履行下列职责：」
-/
def check_97295f9ae7d5_6 := review .obligation 6
theorem rule_97295f9ae7d5_6 (xs : List Item) :
    check_97295f9ae7d5_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_97295f9ae7d5_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_97295f9ae7d5_6 (List.replicate 6 .yes) = .clear := by decide
example : check_97295f9ae7d5_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_97295f9ae7d5_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《淮安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be213501d49
原文
第二条　本市行政区域内优化营商环境工作，适用本条例。
地域和事项 · 「本市行政区域内优化营商环境工作，适用本条例。」
-/
def domain_86e46b5115c1_2 : Domain := ⟨"江苏省", "淮安市", "优化营商环境工作", false⟩
def check_86e46b5115c1_2 := route domain_86e46b5115c1_2
theorem rule_86e46b5115c1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_86e46b5115c1_2 p c fact other = .included ↔ territory domain_86e46b5115c1_2 p c ∧
    fact domain_86e46b5115c1_2.subject = .yes ∧ (domain_86e46b5115c1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_86e46b5115c1_2 p c fact other
example : check_86e46b5115c1_2 "江苏省" "淮安市" (fun _ => .yes) .no = .included := by decide
example : check_86e46b5115c1_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_86e46b5115c1_2 "江苏省" "淮安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淮安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be213501d49
原文
第十条　鼓励金融机构开发创新金融产品和业务模式，为民营企业、中小微企业提供信用贷款。
鼓励金融机构创新融资担保方式，为民营企业、中小微企业提供融资增信支持。
鼓励征信机构和信用评级机构发展，依法归集共享各类涉企信用信息，提升金融征信服务水平。
金融机构在服务中不得实施下列行为：
（一）违规收费；
（二）在授信中对民营企业、中小微企业设置歧视性规定、限制性门槛；
（三）在授信中强制搭售产品；
（四）以存款作为审批和发放贷款的前提条件；
（五）强制约定将企业部分贷款转为存款；
（六）设置其他不合理的限制条件。
分项禁止 · 「金融机构在服务中不得实施下列行为：」
-/
def check_86e46b5115c1_10 := review .prohibition 6
theorem rule_86e46b5115c1_10 (xs : List Item) :
    check_86e46b5115c1_10 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_86e46b5115c1_10 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_86e46b5115c1_10 (List.replicate 6 .no) = .clear := by decide
example : check_86e46b5115c1_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_86e46b5115c1_10 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《淮安市住宅小区电动自行车充电安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b328f11319e4
原文
第一条　本市行政区域内住宅小区电动自行车充电安全管理，适用本条例。
地域和事项 · 「本市行政区域内住宅小区电动自行车充电安全管理，适用本条例。」
-/
def domain_2ab5bfabcb36_1 : Domain := ⟨"江苏省", "淮安市", "住宅小区电动自行车充电安全管理", false⟩
def check_2ab5bfabcb36_1 := route domain_2ab5bfabcb36_1
theorem rule_2ab5bfabcb36_1 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2ab5bfabcb36_1 p c fact other = .included ↔ territory domain_2ab5bfabcb36_1 p c ∧
    fact domain_2ab5bfabcb36_1.subject = .yes ∧ (domain_2ab5bfabcb36_1.hasReferral = false ∨ other = .no) :=
  included_iff domain_2ab5bfabcb36_1 p c fact other
example : check_2ab5bfabcb36_1 "江苏省" "淮安市" (fun _ => .yes) .no = .included := by decide
example : check_2ab5bfabcb36_1 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2ab5bfabcb36_1 "江苏省" "淮安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文
第二条　本市行政区域内的住宅物业管理及其监督管理活动，适用本条例。
本条例所称住宅物业管理，是指住宅物业管理区域内的住宅物业、非住宅物业的业主，通过选聘物业服务企业或者自行对住宅物业管理区域内的建（构）筑物及配套的设施设备和场地进行维修、养护、管理以及维护环境卫生和相关秩序的活动。
地域和事项 · 「本市行政区域内的住宅物业管理及其监督管理活动，适用本条例。」
-/
def domain_103ab5ba880e_2 : Domain := ⟨"江苏省", "淮安市", "的住宅物业管理及其监督管理活动", false⟩
def check_103ab5ba880e_2 := route domain_103ab5ba880e_2
theorem rule_103ab5ba880e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_103ab5ba880e_2 p c fact other = .included ↔ territory domain_103ab5ba880e_2 p c ∧
    fact domain_103ab5ba880e_2.subject = .yes ∧ (domain_103ab5ba880e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_103ab5ba880e_2 p c fact other
example : check_103ab5ba880e_2 "江苏省" "淮安市" (fun _ => .yes) .no = .included := by decide
example : check_103ab5ba880e_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_103ab5ba880e_2 "江苏省" "淮安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文
第二十七条　业主大会会议分为定期会议和临时会议。
定期会议由业主委员会按照业主大会议事规则的规定组织召开。
有下列情形之一，业主委员会应当及时组织召开业主大会临时会议：
（一）业主委员会认为需要召开业主大会会议就特定事项作出决定的；
（二）发生重大事故或者紧急事件，需要业主大会作出决定的；
（三）法律、法规、业主大会议事规则和管理规约规定的其他情形。
业主委员会不按照前款规定组织召开业主大会会议的，由街道办事处（镇人民政府）责令限期组织召开；逾期不组织召开的，街道办事处（镇人民政府）可以组织业主召开。
除本条第三款第二项情形外，召开业主大会会议，应当于会议召开十五日前通知全体业主，同时报告街道办事处（镇人民政府）、社区居（村）民委员会。业主委员会应当做好业主大会会议记录，并妥善保存。
列举情形之一 · 「有下列情形之一，业主委员会应当及时组织召开业主大会临时会议：」
-/
def check_103ab5ba880e_27 := review .alternative 3
theorem rule_103ab5ba880e_27 (xs : List Item) :
    check_103ab5ba880e_27 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_103ab5ba880e_27 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_103ab5ba880e_27 (List.replicate 3 .no) = .clear := by decide
example : check_103ab5ba880e_27 (List.replicate 3 .unknown) = .pending := by decide
example : check_103ab5ba880e_27 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文
第三十一条　业主委员会是业主大会的常设执行机构，履行下列职责：
（一）召集业主大会会议，报告物业管理的实施情况；
（二）执行业主大会决定；
（三）与业主大会选聘的物业服务企业签订物业服务合同；
（四）及时了解业主、物业使用人的意见和建议，监督和协助物业服务企业履行物业服务合同；
（五）组织编制物业共用部分、共用设施设备维修、改造、更新的年度计划和方案，提请业主大会审议；
（六）组织和监督住宅专项维修资金的筹集和使用；
（七）监督管理利用业主的共有部分产生的收入及其使用；
（八）督促业主按照规定或者约定支付物业费等相关费用；
（九）监督管理规约的实施；
（十）协调处理物业管理活动中的矛盾纠纷；
（十一）及时公开业主大会议事规则、管理规约等规定应该公开的事项；
（十二）法律、法规规定和业主大会赋予的其他职责。
分项义务 · 「业主委员会是业主大会的常设执行机构，履行下列职责：」
-/
def check_103ab5ba880e_31 := review .obligation 12
theorem rule_103ab5ba880e_31 (xs : List Item) :
    check_103ab5ba880e_31 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_103ab5ba880e_31 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_103ab5ba880e_31 (List.replicate 12 .yes) = .clear := by decide
example : check_103ab5ba880e_31 (List.replicate 12 .unknown) = .pending := by decide
example : check_103ab5ba880e_31 (List.replicate 11 .no) = .wrongCount := by decide

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文
第三十三条　业主委员会成员不得有下列行为：
（一）擅自使用业主大会或者业主委员会印章，严重损害业主利益；
（二）未妥善保管业主大会或者业主委员会经费收支相关财务账簿凭证，严重损害业主利益；
（三）转移、隐匿、篡改、毁弃有关文件资料，或者拒绝提供业主有权查询的文件、资料；
（四）以虚列支出、虚报账目等方式挪用或者侵占业主的住宅专项维修资金等共有财产；
（五）索取或者非法收受建设单位、物业服务企业或者有利害关系业主提供的利益或者报酬；
（六）利用职务之便少交或者不交物业费、停车费等相关费用，或者向物业服务企业销售商品、承揽业务，获取不正当利益；
（七）泄露业主信息或者将业主信息用于与物业服务无关的活动，严重损害业主利益；
（八）损坏房屋承重结构、违法搭建、破坏房屋外貌、违法出租房屋；
（九）打击、报复、诽谤、陷害有关投诉人或者举报人；
（十）其他严重损害业主共同利益或者可能影响其公正履行职责的行为。
业主委员会成员有前款情形之一的，业主大会可以按照议事规则罢免其成员职务，街道办事处（镇人民政府）应当予以指导、协助。罢免业主委员会成员时，应当允许其提出申辩并记录归档。
分项禁止 · 「业主委员会成员不得有下列行为：」
-/
def check_103ab5ba880e_33 := review .prohibition 10
theorem rule_103ab5ba880e_33 (xs : List Item) :
    check_103ab5ba880e_33 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_103ab5ba880e_33 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_103ab5ba880e_33 (List.replicate 10 .no) = .clear := by decide
example : check_103ab5ba880e_33 (List.replicate 10 .unknown) = .pending := by decide
example : check_103ab5ba880e_33 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文
第三十七条　住宅物业管理区域内具有下列情形之一，物业所在地街道办事处（镇人民政府）可以组织成立物业管理委员会代行业主大会、业主委员会职责：
（一）不具备成立业主大会条件的；
（二）具备成立业主大会条件但因多种原因未成立，经物业所在地街道办事处（镇人民政府）指导后仍不能成立的；
（三）业主委员会长期不能正常开展工作，需要重新选举业主委员会，经物业所在地街道办事处（镇人民政府）多次指导后仍不能选举产生新一届业主委员会的。
物业管理委员会代行业主大会、业主委员会职责期间，物业所在地街道办事处（镇人民政府）对能够成立业主大会的，应当及时指导筹备成立；能够选举业主委员会的，应当及时指导选举产生。
物业管理委员会在业主委员会选举产生后，应当公告解散，并向物业所在地街道办事处（镇人民政府）移交资料、印章、财物等。
列举情形之一 · 「住宅物业管理区域内具有下列情形之一，物业所在地街道办事处（镇人民政府）可以组织成立物业管理委员会代行业主大会、业主委员会职责：」
-/
def check_103ab5ba880e_37 := review .alternative 3
theorem rule_103ab5ba880e_37 (xs : List Item) :
    check_103ab5ba880e_37 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_103ab5ba880e_37 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_103ab5ba880e_37 (List.replicate 3 .no) = .clear := by decide
example : check_103ab5ba880e_37 (List.replicate 3 .unknown) = .pending := by decide
example : check_103ab5ba880e_37 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文
第七十八条　街道办事处（镇人民政府）应当履行下列职责：
（一）指导、协助和监督辖区内业主大会筹备、业主委员会选举、物业服务企业选聘等自治活动，组织成立物业管理委员会；
（二）指导、协助和监督辖区内物业管理项目的移交和接管工作；
（三）责令限期改正或者撤销业主大会、业主委员会的违法决定；
（四）负责业主大会、业主委员会备案；
（五）建立住宅物业管理举报投诉机制，调解矛盾纠纷；
（六）落实物业应急管理机制，制定辖区内物业管理应急预案；
（七）法律、法规规定的其他职责。
县（区）人民政府应当在街道办事处（镇人民政府）明确物业管理工作机构，配备专门管理人员，落实工作经费。
分项义务 · 「街道办事处（镇人民政府）应当履行下列职责：」
-/
def check_103ab5ba880e_78 := review .obligation 7
theorem rule_103ab5ba880e_78 (xs : List Item) :
    check_103ab5ba880e_78 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_103ab5ba880e_78 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_103ab5ba880e_78 (List.replicate 7 .yes) = .clear := by decide
example : check_103ab5ba880e_78 (List.replicate 7 .unknown) = .pending := by decide
example : check_103ab5ba880e_78 (List.replicate 6 .no) = .wrongCount := by decide

/- 《淮安市住宅电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d69b7f8302de
原文
第八条　住宅项目安装电梯的，建设单位应当履行下列义务：
（一）保证电梯井道、底坑、机房、导轨安装基础等工程专项设计符合电梯安装、使用、底坑防漏防潮、机房温度湿度调节的要求；
（二）监督电梯土建工程施工单位按照工程设计图纸和施工技术标准施工；
（三）电梯安装前，组织电梯土建工程设计、施工、监理、电梯安装等单位对电梯井道、底坑、机房、导轨安装基础等土建工程进行现场查验，查验合格后方可安装电梯；
（四）在建设工程竣工验收时，实现电梯井道、轿厢内移动通信信号全覆盖。
分项义务 · 「住宅项目安装电梯的，建设单位应当履行下列义务：」
-/
def check_ff2e9311b668_8 := review .obligation 4
theorem rule_ff2e9311b668_8 (xs : List Item) :
    check_ff2e9311b668_8 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_ff2e9311b668_8 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_ff2e9311b668_8 (List.replicate 4 .yes) = .clear := by decide
example : check_ff2e9311b668_8 (List.replicate 4 .unknown) = .pending := by decide
example : check_ff2e9311b668_8 (List.replicate 3 .no) = .wrongCount := by decide

/- 《淮安市住宅电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d69b7f8302de
原文
第十条　住宅电梯安装、改造、修理的施工单位应当履行下列义务：
（一）在施工前将拟进行的电梯安装、改造、修理情况书面告知特种设备安全监督管理部门；
（二）编制施工方案，落实施工现场安全防护措施；
（三）在电梯移交使用前，采取有效措施，防止电梯被他人使用；
（四）接受委托实施改造的，改造单位应当加贴电梯改造铭牌，注明改造后电梯型号参数、设备编号以及改造单位名称，并且按照要求出具相关技术文件。
分项义务 · 「住宅电梯安装、改造、修理的施工单位应当履行下列义务：」
-/
def check_ff2e9311b668_10 := review .obligation 4
theorem rule_ff2e9311b668_10 (xs : List Item) :
    check_ff2e9311b668_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_ff2e9311b668_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_ff2e9311b668_10 (List.replicate 4 .yes) = .clear := by decide
example : check_ff2e9311b668_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_ff2e9311b668_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《淮安市住宅电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d69b7f8302de
原文
第十八条　住宅电梯出现影响正常使用的故障或者异常情况时，住宅电梯使用单位应当采取下列措施：
（一）立即停止电梯使用，设置停用标志，组织全面检查，消除隐患；
（二）在电梯显著位置公示故障、异常情况以及处理计划，直至电梯恢复正常使用；
（三）按照有关规定及时报告特种设备安全监督管理部门。
分项义务 · 「住宅电梯出现影响正常使用的故障或者异常情况时，住宅电梯使用单位应当采取下列措施：」
-/
def check_ff2e9311b668_18 := review .obligation 3
theorem rule_ff2e9311b668_18 (xs : List Item) :
    check_ff2e9311b668_18 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_ff2e9311b668_18 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_ff2e9311b668_18 (List.replicate 3 .yes) = .clear := by decide
example : check_ff2e9311b668_18 (List.replicate 3 .unknown) = .pending := by decide
example : check_ff2e9311b668_18 (List.replicate 2 .no) = .wrongCount := by decide

/- 《淮安市住宅电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d69b7f8302de
原文
第二十七条　电梯检验机构应当履行下列职责：
（一）按照规定期限和安全技术规范进行检验，并出具检验报告，不得出具虚假或者失实的检验结果、鉴定结论；
（二）发现使用单位逾期未申请检验的，应当及时报告特种设备安全监督管理部门；
（三）建立符合电梯动态监督管理要求的检验数据信息交换系统，并在出具检验报告当日，按照特种设备安全监督管理部门要求传输更新检验数据；
（四）配合、协助特种设备安全监督管理部门的监督检查和事故调查工作；
（五）法律、法规规定的其他职责。
分项义务 · 「电梯检验机构应当履行下列职责：」
-/
def check_ff2e9311b668_27 := review .obligation 5
theorem rule_ff2e9311b668_27 (xs : List Item) :
    check_ff2e9311b668_27 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ff2e9311b668_27 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ff2e9311b668_27 (List.replicate 5 .yes) = .clear := by decide
example : check_ff2e9311b668_27 (List.replicate 5 .unknown) = .pending := by decide
example : check_ff2e9311b668_27 (List.replicate 4 .no) = .wrongCount := by decide

/- 《淮安市住宅电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d69b7f8302de
原文
第三十二条　特种设备安全监督管理部门应当履行下列职责：
（一）制定安全监督检查年度计划，按照有关规定对住宅电梯安装、改造、修理、使用、维护保养单位和检验检测机构实施监督检查，组织第三方评价，发布住宅电梯安全情况年度报告；
（二）发现住宅电梯存在事故隐患时，责令有关单位及时采取措施予以消除；
（三）组织制定住宅电梯事故应急预案，指导住宅电梯使用、维护保养等单位开展住宅电梯应急救援演练，负责住宅电梯应急处置平台的日常运行管理，组织协调电梯事故应急处置工作；
（四）建立住宅电梯安全信息化系统，采集、统计、分析电梯故障等有关数据，开展电梯大数据风险监测，及时发布预警信息；
（五）会同有关部门建立对住宅电梯安装、改造、修理、使用、维护保养单位和检验检测机构的信用监督管理制度，制定信用奖惩措施，开展守信激励和失信惩戒，及时公布信用信息和失信惩戒记录；
（六）建立住宅电梯安全投诉举报制度，公布统一的投诉举报电话，及时处理投诉举报；
（七）法律、法规规定的其他职责。
分项义务 · 「特种设备安全监督管理部门应当履行下列职责：」
-/
def check_ff2e9311b668_32 := review .obligation 7
theorem rule_ff2e9311b668_32 (xs : List Item) :
    check_ff2e9311b668_32 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_ff2e9311b668_32 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_ff2e9311b668_32 (List.replicate 7 .yes) = .clear := by decide
example : check_ff2e9311b668_32 (List.replicate 7 .unknown) = .pending := by decide
example : check_ff2e9311b668_32 (List.replicate 6 .no) = .wrongCount := by decide

/- 《淮安市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc62322173fa4
原文
第十四条　施划道路停车泊位应当遵守下列规定：
（一）保障道路交通有序畅通；
（二）保障车辆和行人通行安全；
（三）合理确定停车泊位数量，集约利用道路资源；
（四）按照国家标准划设道路停车泊位标志和标线，对停车泊位进行编号；
（五）符合国家道路停车泊位施划规范的其他要求。
利用桥下空间设置道路停车泊位的，应当符合交通安全、消防安全和城市桥梁养护相关技术规范要求，不得影响桥梁的管理维护、使用功能和结构安全。
分项义务 · 「施划道路停车泊位应当遵守下列规定：」
-/
def check_abb0fd635a27_14 := review .obligation 5
theorem rule_abb0fd635a27_14 (xs : List Item) :
    check_abb0fd635a27_14 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_abb0fd635a27_14 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_abb0fd635a27_14 (List.replicate 5 .yes) = .clear := by decide
example : check_abb0fd635a27_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_abb0fd635a27_14 (List.replicate 4 .no) = .wrongCount := by decide

/- 《淮安市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc62322173fa4
原文
第二十一条　政府确定的免费公共停车场应当在停车场出入口显著位置设置机动车免费停放公示牌。
经营性公共停车场应当遵守下列规定：
（一）制定完善的经营管理、车辆停放、设施维护保养、消防和安全等管理制度；
（二）对停放时间三十分钟以内的车辆免收停车服务费；
（三）按照公示的收费标准收取费用；
（四）提供合法票据；
（五）在停车场出入口显著位置设置机动车停放服务公示牌，公示停车场名称、营业执照、收费依据、收费标准、车位数量、管理责任人和监督电话等事项；
（六）将停车泊位使用信息实时上传至全市智慧停车信息系统；
（七）视频监控设备采集的现场影像数据应当保存三十日以上；
（八）保持停车场环境卫生、车辆停放整齐有序；
（九）法律、法规以及国家和省、市有关停车管理服务的其他规定。
分项义务 · 「经营性公共停车场应当遵守下列规定：」
-/
def check_abb0fd635a27_21 := review .obligation 9
theorem rule_abb0fd635a27_21 (xs : List Item) :
    check_abb0fd635a27_21 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_abb0fd635a27_21 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_abb0fd635a27_21 (List.replicate 9 .yes) = .clear := by decide
example : check_abb0fd635a27_21 (List.replicate 9 .unknown) = .pending := by decide
example : check_abb0fd635a27_21 (List.replicate 8 .no) = .wrongCount := by decide

/- 《淮安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19a3fd5d03ef6
原文
第十六条　个人申请养犬登记的，应当具有完全民事行为能力、有固定住所并独户居住、有本市户籍或者在本市长期居住。
个人申请养犬登记应当提供下列材料：
（一）居民身份证、户口簿或者居住证等合法身份证明；
（二）不动产权属证明或者房屋租赁合同等固定住所合法证明；
（三）犬只狂犬病免疫证明；
（四）犬只近期正面、侧面照片；
（五）法律、法规规定的其他材料。
分项义务 · 「个人申请养犬登记应当提供下列材料：」
-/
def check_325438a1a8eb_16 := review .obligation 5
theorem rule_325438a1a8eb_16 (xs : List Item) :
    check_325438a1a8eb_16 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_325438a1a8eb_16 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_325438a1a8eb_16 (List.replicate 5 .yes) = .clear := by decide
example : check_325438a1a8eb_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_325438a1a8eb_16 (List.replicate 4 .no) = .wrongCount := by decide

/- 《淮安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19a3fd5d03ef6
原文
第十七条　单位因警卫、科研需要申请养犬登记的，应当配备犬笼、犬舍或者围墙等封闭安全防护设施，设置明显的养犬标志，安排专人饲养和管理犬只，且在三年内无犬只被没收或者被吊销养犬登记证的行政处罚记录。
单位申请养犬登记应当提供下列材料：
（一）统一社会信用代码；
（二）单位法定代表人或者主要负责人、犬只专门管理人的身份证明；
（三）犬只的品种、数量以及养犬必要性的说明；
（四）犬只狂犬病免疫证明；
（五）单位饲养场所、安全防护设施的证明；
（六）单位养犬安全管理制度；
（七）犬只近期正面、侧面照片；
（八）法律、法规规定的其他材料。
分项义务 · 「单位申请养犬登记应当提供下列材料：」
-/
def check_325438a1a8eb_17 := review .obligation 8
theorem rule_325438a1a8eb_17 (xs : List Item) :
    check_325438a1a8eb_17 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_325438a1a8eb_17 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_325438a1a8eb_17 (List.replicate 8 .yes) = .clear := by decide
example : check_325438a1a8eb_17 (List.replicate 8 .unknown) = .pending := by decide
example : check_325438a1a8eb_17 (List.replicate 7 .no) = .wrongCount := by decide

/- 《淮安市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d0181939ecc0e1fe2
原文
第二条　本市行政区域内农贸市场规划、建设、管理、监督等活动，适用本条例。
地域和事项 · 「本市行政区域内农贸市场规划、建设、管理、监督等活动，适用本条例。」
-/
def domain_be9b66173cfc_2 : Domain := ⟨"江苏省", "淮安市", "农贸市场规划、建设、管理、监督等活动", false⟩
def check_be9b66173cfc_2 := route domain_be9b66173cfc_2
theorem rule_be9b66173cfc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_be9b66173cfc_2 p c fact other = .included ↔ territory domain_be9b66173cfc_2 p c ∧
    fact domain_be9b66173cfc_2.subject = .yes ∧ (domain_be9b66173cfc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_be9b66173cfc_2 p c fact other
example : check_be9b66173cfc_2 "江苏省" "淮安市" (fun _ => .yes) .no = .included := by decide
example : check_be9b66173cfc_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_be9b66173cfc_2 "江苏省" "淮安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文
第三条　立法活动应当遵循下列原则：
（一）坚持中国共产党的领导，维护社会主义法制的统一、尊严、权威，不得与宪法、法律、行政法规和江苏省地方性法规相抵触；
（二）坚持和发展全过程人民民主，体现人民意志，尊重和保障人权，保障和促进社会公平正义；
（三）在法定权限内科学合理地规定自然人、法人、非法人组织的权利与义务和国家机关的权力与责任；
（四）倡导和弘扬社会主义核心价值观，贯彻新发展理念，适应改革需要，从本市实际出发，体现地方特色。
分项义务 · 「立法活动应当遵循下列原则：」
-/
def check_979ba8366144_3 := review .obligation 4
theorem rule_979ba8366144_3 (xs : List Item) :
    check_979ba8366144_3 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_979ba8366144_3 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_979ba8366144_3 (List.replicate 4 .yes) = .clear := by decide
example : check_979ba8366144_3 (List.replicate 4 .unknown) = .pending := by decide
example : check_979ba8366144_3 (List.replicate 3 .no) = .wrongCount := by decide

/- 《淮安市周恩来纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56ec663320ca
原文
第十一条　在纪念地保护范围内进行保护性维修、恢复原有纪念性建筑以及新建其他确需的项目，应当遵守下列规定：
（一）属于文物保护单位的，按照有关文物保护的法律、法规执行；
（二）不属于文物保护单位的，建设工程设计方案由市自然资源和规划部门会同纪念地管理局、文物行政等相关部门审核，经市人民政府同意后，由市自然资源和规划部门依法审定。
建设单位应当按照许可的内容进行建设。
分项义务 · 「在纪念地保护范围内进行保护性维修、恢复原有纪念性建筑以及新建其他确需的项目，应当遵守下列规定：」
-/
def check_82a6b1e7246f_11 := review .obligation 2
theorem rule_82a6b1e7246f_11 (xs : List Item) :
    check_82a6b1e7246f_11 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_82a6b1e7246f_11 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_82a6b1e7246f_11 (List.replicate 2 .yes) = .clear := by decide
example : check_82a6b1e7246f_11 (List.replicate 2 .unknown) = .pending := by decide
example : check_82a6b1e7246f_11 (List.replicate 1 .no) = .wrongCount := by decide

/- 《淮安市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f19960470687
原文
第二十六条　地下管线建设单位、地下管线使用单位应当建立地下管线巡查、维护和更新等管理制度，加强地下管线维护管理，并履行下列职责：
（一）按照有关规定和标准设置安全技术防范设施，定期进行运行状态评估，严格执行安全技术规程；
（二）开展日常巡查和定期维护，发现地下管线老化、破损、缺失的，应当及时维护、更新，消除安全隐患；
（三）对生产和输送危险化学品的地下管道所涉及区段和场所进行重点监测监控；
（四）宣传地下管线安全与保护知识；
（五）法律、法规规定的其他职责。
分项义务 · 「地下管线建设单位、地下管线使用单位应当建立地下管线巡查、维护和更新等管理制度，加强地下管线维护管理，并履行下列职责：」
-/
def check_519bd1f33e7f_26 := review .obligation 5
theorem rule_519bd1f33e7f_26 (xs : List Item) :
    check_519bd1f33e7f_26 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_519bd1f33e7f_26 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_519bd1f33e7f_26 (List.replicate 5 .yes) = .clear := by decide
example : check_519bd1f33e7f_26 (List.replicate 5 .unknown) = .pending := by decide
example : check_519bd1f33e7f_26 (List.replicate 4 .no) = .wrongCount := by decide

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文
第九条　新建建设工程以及对建（构）筑物外立面实施改造应当符合国土空间规划和城市容貌标准。
有下列情形之一的，建设单位应当向自然资源和规划部门提供外立面设计方案：
（一）对建（构）筑物外立面实施成片区统一改造的；
（二）对主要街道两侧和重点地区临街建（构）筑物外立面改造时，需要改变外立面原有的主体色调、造型和设计风格的；
（三）对大中型或者受保护建（构）筑物的外立面实施改造的。
建设工程外立面设计方案应当经自然资源和规划部门审定。经审定的设计方案不得擅自改变。
违反第三款规定，建设工程外立面设计方案未经自然资源和规划部门审定或者未按照审定的方案进行建设的，由自然资源和规划部门或者城市管理行政执法部门按照职责责令停止建设。尚可采取改正措施消除对规划实施的影响的，限期改正，处外立面建设工程造价百分之五以上百分之十以下罚款；无法采取改正措施消除影响的，限期拆除，可以处外立面建设工程造价百分之十以下罚款。
列举情形之一 · 「有下列情形之一的，建设单位应当向自然资源和规划部门提供外立面设计方案：」
-/
def check_3abed9de5f4e_9 := review .alternative 3
theorem rule_3abed9de5f4e_9 (xs : List Item) :
    check_3abed9de5f4e_9 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_3abed9de5f4e_9 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_3abed9de5f4e_9 (List.replicate 3 .no) = .clear := by decide
example : check_3abed9de5f4e_9 (List.replicate 3 .unknown) = .pending := by decide
example : check_3abed9de5f4e_9 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文
第四十四条　生产经营中易产生扬尘的企业应当遵守下列规定：
（一）物料采取全封闭库房存储，配备相应的收尘除尘设施，在厂区内采取密闭输送设备传输物料；所有易产生扬尘的加工环节应当在密闭室内操作，并配置收尘除尘设施；
（二）对物料堆场地面进行硬化处理，划分料区和道路界限，及时清除散落的物料，保持道路整洁；
（三）采用密闭输送设备作业的，应当在落料、卸料处配备吸尘、喷淋等防尘设施，并保证防尘设施的正常使用；
（四）码头、港口、货运车站应当采用密闭传输系统装运货物，设置除尘装置，对未包装、易扬尘的干散货物进行湿式作业。
主要街道和重点地区不得设置散货堆场。
分项义务 · 「生产经营中易产生扬尘的企业应当遵守下列规定：」
-/
def check_3abed9de5f4e_44 := review .obligation 4
theorem rule_3abed9de5f4e_44 (xs : List Item) :
    check_3abed9de5f4e_44 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_3abed9de5f4e_44 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_3abed9de5f4e_44 (List.replicate 4 .yes) = .clear := by decide
example : check_3abed9de5f4e_44 (List.replicate 4 .unknown) = .pending := by decide
example : check_3abed9de5f4e_44 (List.replicate 3 .no) = .wrongCount := by decide

/- 《淮安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843a8dd60803
原文
第二条　本市行政区域内建筑垃圾的产生、收集、分类、贮存，运输、调配、固定填埋、利用等处置活动及其监督管理，适用本条例。
本条例所称建筑垃圾，是指建设单位、施工单位新建、改建、扩建和拆除各类建筑物、构筑物、管网等，以及居民装饰装修房屋过程中产生的弃土、弃料和其他固体废物。
地域和事项 · 「本市行政区域内建筑垃圾的产生、收集、分类、贮存，运输、调配、固定填埋、利用等处置活动及其监督管理，适用本条例。」
-/
def domain_34dc7f8cd778_2 : Domain := ⟨"江苏省", "淮安市", "建筑垃圾的产生、收集、分类、贮存，运输、调配、固定填埋、利用等处置活动及其监督管理", false⟩
def check_34dc7f8cd778_2 := route domain_34dc7f8cd778_2
theorem rule_34dc7f8cd778_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_34dc7f8cd778_2 p c fact other = .included ↔ territory domain_34dc7f8cd778_2 p c ∧
    fact domain_34dc7f8cd778_2.subject = .yes ∧ (domain_34dc7f8cd778_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_34dc7f8cd778_2 p c fact other
example : check_34dc7f8cd778_2 "江苏省" "淮安市" (fun _ => .yes) .no = .included := by decide
example : check_34dc7f8cd778_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_34dc7f8cd778_2 "江苏省" "淮安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淮安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843a8dd60803
原文
第十三条　施工现场建筑垃圾管理应当遵守下列规定：
（一）按照建筑垃圾处理方案分类收集、堆放、及时清运，不能及时清运的，落实防尘降尘、防渗、防滑坡等措施；
（二）硬化施工工地出入口道路，配备车辆冲洗设备，运输车辆冲洗干净后方可驶出作业场所；
（三）施工工地出入口安装使用视频监控；
（四）明确施工现场管理责任人员；
（五）法律、法规规定的其他要求。
分项义务 · 「施工现场建筑垃圾管理应当遵守下列规定：」
-/
def check_34dc7f8cd778_13 := review .obligation 5
theorem rule_34dc7f8cd778_13 (xs : List Item) :
    check_34dc7f8cd778_13 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_34dc7f8cd778_13 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_34dc7f8cd778_13 (List.replicate 5 .yes) = .clear := by decide
example : check_34dc7f8cd778_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_34dc7f8cd778_13 (List.replicate 4 .no) = .wrongCount := by decide

/- 《淮安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843a8dd60803
原文
第十四条　运输建筑垃圾应当遵守下列规定：
（一）安装并开启卫星定位、安全管理监控等装置设备，保持正常运行；
（二）按照核定的时间、路线、目的地清运；
（三）保持密闭运输，不得沿途遗撒；
（四）法律、法规规定的其他要求。
分项义务 · 「运输建筑垃圾应当遵守下列规定：」
-/
def check_34dc7f8cd778_14 := review .obligation 4
theorem rule_34dc7f8cd778_14 (xs : List Item) :
    check_34dc7f8cd778_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_34dc7f8cd778_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_34dc7f8cd778_14 (List.replicate 4 .yes) = .clear := by decide
example : check_34dc7f8cd778_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_34dc7f8cd778_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《淮安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843a8dd60803
原文
第十五条　转运调配建筑垃圾应当遵守下列规定：
（一）分类堆放建筑垃圾，并设置明显的分类堆放标志；
（二）采取有效的防尘降尘、降噪、防渗、防滑坡等措施；
（三）法律、法规和国家技术标准规定的其他要求。
分项义务 · 「转运调配建筑垃圾应当遵守下列规定：」
-/
def check_34dc7f8cd778_15 := review .obligation 3
theorem rule_34dc7f8cd778_15 (xs : List Item) :
    check_34dc7f8cd778_15 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_34dc7f8cd778_15 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_34dc7f8cd778_15 (List.replicate 3 .yes) = .clear := by decide
example : check_34dc7f8cd778_15 (List.replicate 3 .unknown) = .pending := by decide
example : check_34dc7f8cd778_15 (List.replicate 2 .no) = .wrongCount := by decide

/- 《淮安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843a8dd60803
原文
第十六条　固定填埋建筑垃圾应当遵守下列规定：
（一）填埋作业规程完备，采取防尘降尘、降噪、防渗等措施；
（二）制定分区分单元填埋作业计划，作业分区应当采取有利于雨污分流的措施；
（三）制定并落实环境卫生管理、安全生产制度，保证环境卫生、安全生产相关设备设施完好并正常使用；
（四）固定填埋场所不得填埋建筑垃圾以外的其他固体废物；
（五）法律、法规和国家技术标准规定的其他要求。
分项义务 · 「固定填埋建筑垃圾应当遵守下列规定：」
-/
def check_34dc7f8cd778_16 := review .obligation 5
theorem rule_34dc7f8cd778_16 (xs : List Item) :
    check_34dc7f8cd778_16 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_34dc7f8cd778_16 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_34dc7f8cd778_16 (List.replicate 5 .yes) = .clear := by decide
example : check_34dc7f8cd778_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_34dc7f8cd778_16 (List.replicate 4 .no) = .wrongCount := by decide

/- 《淮安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a
原文
第二条　本市行政区域内的文明行为促进活动，适用本条例。
本条例所称文明行为，是指遵守宪法和法律、法规规定，符合社会道德要求，体现社会主义核心价值观，维护公序良俗、引领社会风尚、推动社会文明进步的行为。
地域和事项 · 「本市行政区域内的文明行为促进活动，适用本条例。」
-/
def domain_da58e444018b_2 : Domain := ⟨"江苏省", "淮安市", "的文明行为促进活动", false⟩
def check_da58e444018b_2 := route domain_da58e444018b_2
theorem rule_da58e444018b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_da58e444018b_2 p c fact other = .included ↔ territory domain_da58e444018b_2 p c ∧
    fact domain_da58e444018b_2.subject = .yes ∧ (domain_da58e444018b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_da58e444018b_2 p c fact other
example : check_da58e444018b_2 "江苏省" "淮安市" (fun _ => .yes) .no = .included := by decide
example : check_da58e444018b_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_da58e444018b_2 "江苏省" "淮安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淮安市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc
原文
第二条　本市行政区域内文物的保护、利用和管理，适用本条例。
地域和事项 · 「本市行政区域内文物的保护、利用和管理，适用本条例。」
-/
def domain_0cf3cf18efbb_2 : Domain := ⟨"江苏省", "淮安市", "文物的保护、利用和管理", false⟩
def check_0cf3cf18efbb_2 := route domain_0cf3cf18efbb_2
theorem rule_0cf3cf18efbb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0cf3cf18efbb_2 p c fact other = .included ↔ territory domain_0cf3cf18efbb_2 p c ∧
    fact domain_0cf3cf18efbb_2.subject = .yes ∧ (domain_0cf3cf18efbb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0cf3cf18efbb_2 p c fact other
example : check_0cf3cf18efbb_2 "江苏省" "淮安市" (fun _ => .yes) .no = .included := by decide
example : check_0cf3cf18efbb_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0cf3cf18efbb_2 "江苏省" "淮安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淮安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3a898e86a3b
原文
第二十九条　名录确定的湿地管护责任单位对其管护的湿地履行下列职责：
（一）负责湿地日常管护工作；
（二）实施湿地资源调查和动态监测；
（三）开展湿地资源保护科普教育；
（四）配合有关部门进行湿地科学研究；
（五）防治湿地有害生物；
（六）制定湿地保护应急预案，设置安全设施，发生事故时及时采取救援措施；
（七）劝阻、报告并配合有关部门查处破坏湿地的违法行为；
（八）开展其他湿地管护活动。
分项义务 · 「名录确定的湿地管护责任单位对其管护的湿地履行下列职责：」
-/
def check_bfc91567ae57_29 := review .obligation 8
theorem rule_bfc91567ae57_29 (xs : List Item) :
    check_bfc91567ae57_29 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_bfc91567ae57_29 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_bfc91567ae57_29 (List.replicate 8 .yes) = .clear := by decide
example : check_bfc91567ae57_29 (List.replicate 8 .unknown) = .pending := by decide
example : check_bfc91567ae57_29 (List.replicate 7 .no) = .wrongCount := by decide

/- 《淮安市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb35fd7e431b
原文
第二条　本市行政区域内餐厨垃圾的产生、存放、收集、运输、处置及其监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内餐厨垃圾的产生、存放、收集、运输、处置及其监督管理活动，适用本条例。」
-/
def domain_98ee892d7c26_2 : Domain := ⟨"江苏省", "淮安市", "餐厨垃圾的产生、存放、收集、运输、处置及其监督管理活动", false⟩
def check_98ee892d7c26_2 := route domain_98ee892d7c26_2
theorem rule_98ee892d7c26_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_98ee892d7c26_2 p c fact other = .included ↔ territory domain_98ee892d7c26_2 p c ∧
    fact domain_98ee892d7c26_2.subject = .yes ∧ (domain_98ee892d7c26_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_98ee892d7c26_2 p c fact other
example : check_98ee892d7c26_2 "江苏省" "淮安市" (fun _ => .yes) .no = .included := by decide
example : check_98ee892d7c26_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_98ee892d7c26_2 "江苏省" "淮安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淮安市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb35fd7e431b
原文
第十一条　产生餐厨垃圾的单位和个人应当遵守下列规定：
（一）按照规定设置和使用油水分离器、隔油池等设施；
（二）使用专用收集容器单独、密闭存放餐厨垃圾；
（三）将餐厨垃圾专用收集容器摆放在经营场所或者紧邻经营场所的适当位置，不得影响食品卫生安全和公共环境卫生；
（四）将餐厨垃圾交由取得服务许可证的企业收集、运输；
（五）法律、法规的其他规定。
分项义务 · 「产生餐厨垃圾的单位和个人应当遵守下列规定：」
-/
def check_98ee892d7c26_11 := review .obligation 5
theorem rule_98ee892d7c26_11 (xs : List Item) :
    check_98ee892d7c26_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_98ee892d7c26_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_98ee892d7c26_11 (List.replicate 5 .yes) = .clear := by decide
example : check_98ee892d7c26_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_98ee892d7c26_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《淮安市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb35fd7e431b
原文
第十三条　餐厨垃圾实行集中处置，任何单位和个人不得随意处置餐厨垃圾。
餐厨垃圾处置服务企业应当遵守下列规定：
（一）按照要求配备餐厨垃圾处置、贮存设施设备，并保证其运行良好，符合环境标准；
（二）严格按照国家和省有关标准，采取相应的安全控制措施处置餐厨垃圾；
（三）处置过程中产生的污水、废气、废渣等污染物应当符合环保标准，防止二次污染；
（四）按照生态环境保护要求进行环境影响监测，对餐厨垃圾处置设施的性能和环保指标进行检测评价，并向城市管理部门和生态环境部门报告检测评价结果；
（五）餐厨垃圾处置后形成的产品应当符合相关质量标准；
（六）向城市管理部门报送处置所形成产品的种类、数量、去向等信息；
（七）安装、使用监控设备；
（八）法律、法规的其他规定。
分项义务 · 「餐厨垃圾处置服务企业应当遵守下列规定：」
-/
def check_98ee892d7c26_13 := review .obligation 8
theorem rule_98ee892d7c26_13 (xs : List Item) :
    check_98ee892d7c26_13 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_98ee892d7c26_13 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_98ee892d7c26_13 (List.replicate 8 .yes) = .clear := by decide
example : check_98ee892d7c26_13 (List.replicate 8 .unknown) = .pending := by decide
example : check_98ee892d7c26_13 (List.replicate 7 .no) = .wrongCount := by decide

end LocalLaw.Supplement
