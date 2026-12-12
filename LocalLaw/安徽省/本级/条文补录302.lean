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

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文
第四十六条　有下列情形之一的，供电企业可以依法中断供电并按规定向有关部门报告：
（一）用户拒不执行有序用电方案的；
（二）用户在电力设施保护区内违法作业危及电力设施安全且拒不改正的；
（三）行政机关为实施行政强制、行政处罚、应急处置，或者司法机关执行案件，依据有关法律、行政法规作出停电指令的；
（四）法律、行政法规规定可以中断供电的其他情形。
供电企业中断供电前，应当区别不同情形，按照国家规定的程序事先告知用户。引起中断供电的原因消除后，供电企业应当及时恢复供电。用户对中断供电有异议的，可以向供电企业提出或者直接向电力管理等部门投诉，供电企业和电力管理等部门应当依法处理。
列举情形之一 · 「有下列情形之一的，供电企业可以依法中断供电并按规定向有关部门报告：」
-/
def check_b06286f3bb1d_46 := review .alternative 4
theorem rule_b06286f3bb1d_46 (xs : List Item) :
    check_b06286f3bb1d_46 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_b06286f3bb1d_46 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_b06286f3bb1d_46 (List.replicate 4 .no) = .clear := by decide
example : check_b06286f3bb1d_46 (List.replicate 4 .unknown) = .pending := by decide
example : check_b06286f3bb1d_46 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《安徽省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01862427b96e1107
原文
第二条　本办法适用于本省行政区域内职业教育及其相关管理活动。
地域和事项 · 「本办法适用于本省行政区域内职业教育及其相关管理活动。」
-/
def domain_43547675e9f6_2 : Domain := ⟨"安徽省", "", "职业教育及其相关管理活动", false⟩
def check_43547675e9f6_2 := route domain_43547675e9f6_2
theorem rule_43547675e9f6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_43547675e9f6_2 p c fact other = .included ↔ territory domain_43547675e9f6_2 p c ∧
    fact domain_43547675e9f6_2.subject = .yes ∧ (domain_43547675e9f6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_43547675e9f6_2 p c fact other
example : check_43547675e9f6_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_43547675e9f6_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_43547675e9f6_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文
第二条　本办法适用于本省行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人。
地域和事项 · 「本办法适用于本省行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人。」
-/
def domain_aef7a980b8d3_2 : Domain := ⟨"安徽省", "", "的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人", false⟩
def check_aef7a980b8d3_2 := route domain_aef7a980b8d3_2
theorem rule_aef7a980b8d3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_aef7a980b8d3_2 p c fact other = .included ↔ territory domain_aef7a980b8d3_2 p c ∧
    fact domain_aef7a980b8d3_2.subject = .yes ∧ (domain_aef7a980b8d3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_aef7a980b8d3_2 p c fact other
example : check_aef7a980b8d3_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_aef7a980b8d3_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_aef7a980b8d3_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a21f1e11a3a
原文
第三十一条　经营、利用野生动物及其制品的，不得从事下列行为：
（一）生产、经营使用本办法规定禁止食用的野生动物及其制品制作的食品；
（二）为出售、购买、利用野生动物或者禁止使用的猎捕工具发布广告；
（三）为违法出售、购买、利用野生动物制品发布广告；
（四）网络交易平台、商品交易市场等交易场所为违法出售、购买、利用野生动物及其制品或者禁止使用的猎捕工具提供交易服务。
分项禁止 · 「经营、利用野生动物及其制品的，不得从事下列行为：」
-/
def check_ef072dd92fd9_31 := review .prohibition 4
theorem rule_ef072dd92fd9_31 (xs : List Item) :
    check_ef072dd92fd9_31 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_ef072dd92fd9_31 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_ef072dd92fd9_31 (List.replicate 4 .no) = .clear := by decide
example : check_ef072dd92fd9_31 (List.replicate 4 .unknown) = .pending := by decide
example : check_ef072dd92fd9_31 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《安徽省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84705291520d
原文
第二条　本办法适用于本省行政区域内的预防未成年人犯罪及其相关活动。
地域和事项 · 「本办法适用于本省行政区域内的预防未成年人犯罪及其相关活动。」
-/
def domain_fc1e13203ac4_2 : Domain := ⟨"安徽省", "", "的预防未成年人犯罪及其相关活动", false⟩
def check_fc1e13203ac4_2 := route domain_fc1e13203ac4_2
theorem rule_fc1e13203ac4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fc1e13203ac4_2 p c fact other = .included ↔ territory domain_fc1e13203ac4_2 p c ∧
    fact domain_fc1e13203ac4_2.subject = .yes ∧ (domain_fc1e13203ac4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fc1e13203ac4_2 p c fact other
example : check_fc1e13203ac4_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_fc1e13203ac4_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fc1e13203ac4_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a1790501a06
原文
第二条　本条例适用于本省行政区域内家庭教育的组织实施、指导服务等活动。
本条例所称家庭教育，是指父母或者其他监护人以及其他有监护能力的家庭成员通过言传身教和生活实践，对未成年人进行的正面教育、引导和积极影响。
地域和事项 · 「本条例适用于本省行政区域内家庭教育的组织实施、指导服务等活动。」
-/
def domain_129b2d25c469_2 : Domain := ⟨"安徽省", "", "家庭教育的组织实施、指导服务等活动", false⟩
def check_129b2d25c469_2 := route domain_129b2d25c469_2
theorem rule_129b2d25c469_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_129b2d25c469_2 p c fact other = .included ↔ territory domain_129b2d25c469_2 p c ∧
    fact domain_129b2d25c469_2.subject = .yes ∧ (domain_129b2d25c469_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_129b2d25c469_2 p c fact other
example : check_129b2d25c469_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_129b2d25c469_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_129b2d25c469_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a1790501a06
原文
第三十条　父母或者其他监护人外出务工或者因其他特殊原因无法与被监护的未成年人共同生活的，应当履行下列义务：
（一）委托有监护能力的亲属照护未成年人；
（二）及时将外出地点和联系方式等信息告知未成年人住所地的居民委员会或者村民委员会、幼儿园和学校；
（三）经常与照护未成年人的亲属、未成年人生活地的居民委员会或者村民委员会、幼儿园和学校沟通联系，了解未成年人的生理、心理状况与生活、学习情况；
（四）通过电话、视频等方式与未成年人保持经常性联系，每年至少与未成年人团聚一次。
分项义务 · 「父母或者其他监护人外出务工或者因其他特殊原因无法与被监护的未成年人共同生活的，应当履行下列义务：」
-/
def check_129b2d25c469_30 := review .obligation 4
theorem rule_129b2d25c469_30 (xs : List Item) :
    check_129b2d25c469_30 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_129b2d25c469_30 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_129b2d25c469_30 (List.replicate 4 .yes) = .clear := by decide
example : check_129b2d25c469_30 (List.replicate 4 .unknown) = .pending := by decide
example : check_129b2d25c469_30 (List.replicate 3 .no) = .wrongCount := by decide

/- 《安徽省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadeb6a31728
原文
第二条　本条例适用于本省行政区域内的工会劳动法律监督工作。
本条例所称工会劳动法律监督，是指工会依法对用人单位遵守劳动法律、法规、规章，保障职工合法权益情况进行的有组织的群众监督。
地域和事项 · 「本条例适用于本省行政区域内的工会劳动法律监督工作。」
-/
def domain_eb2a0b9854ef_2 : Domain := ⟨"安徽省", "", "的工会劳动法律监督工作", false⟩
def check_eb2a0b9854ef_2 := route domain_eb2a0b9854ef_2
theorem rule_eb2a0b9854ef_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_eb2a0b9854ef_2 p c fact other = .included ↔ territory domain_eb2a0b9854ef_2 p c ∧
    fact domain_eb2a0b9854ef_2.subject = .yes ∧ (domain_eb2a0b9854ef_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_eb2a0b9854ef_2 p c fact other
example : check_eb2a0b9854ef_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_eb2a0b9854ef_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_eb2a0b9854ef_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadeb6a31728
原文
第十二条　县级以上地方总工会、产业工会、开发区（工业园区）工会组织、乡镇（街道）工会组织劳动法律监督委员会履行下列职责：
（一）组织开展劳动法律法规宣传，指导和支持下级工会劳动法律监督工作；
（二）受理、交办对用人单位违反劳动法律法规、侵害职工合法权益行为的投诉和举报，根据情况及时组织调查、协商和处理；
（三）提请地方总工会向同级人民政府人力资源社会保障等有关部门发出《工会劳动法律监督建议书》；
（四）对职工依法申请劳动争议调解、仲裁和提起诉讼提供帮助；
（五）向同级工会和上一级工会劳动法律监督委员会报告监督工作情况，办理上级工会劳动法律监督委员会交办的事项。
分项义务 · 「县级以上地方总工会、产业工会、开发区（工业园区）工会组织、乡镇（街道）工会组织劳动法律监督委员会履行下列职责：」
-/
def check_eb2a0b9854ef_12 := review .obligation 5
theorem rule_eb2a0b9854ef_12 (xs : List Item) :
    check_eb2a0b9854ef_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_eb2a0b9854ef_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_eb2a0b9854ef_12 (List.replicate 5 .yes) = .clear := by decide
example : check_eb2a0b9854ef_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_eb2a0b9854ef_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《安徽省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadeb6a31728
原文
第十三条　基层工会劳动法律监督委员会履行下列职责：
（一）组织开展劳动法律法规宣传，对所在单位遵守劳动法律法规情况进行监督；
（二）受理对所在单位违反劳动法律法规、侵害职工合法权益行为的投诉和举报，接受工会劳动法律监督员的报告，组织调查、协商和处理，必要时向同级工会提出处理建议；
（三）提请同级工会向用人单位发出《工会劳动法律监督意见书》；
（四）向同级工会和上一级工会劳动法律监督委员会报告监督工作情况，办理上级工会劳动法律监督委员会交办的事项。
未设立工会劳动法律监督委员会的基层工会，由工会劳动法律监督小组参照前款规定履行职责。
分项义务 · 「基层工会劳动法律监督委员会履行下列职责：」
-/
def check_eb2a0b9854ef_13 := review .obligation 4
theorem rule_eb2a0b9854ef_13 (xs : List Item) :
    check_eb2a0b9854ef_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_eb2a0b9854ef_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_eb2a0b9854ef_13 (List.replicate 4 .yes) = .clear := by decide
example : check_eb2a0b9854ef_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_eb2a0b9854ef_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《安徽省市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b846aca9451ce
原文
第四十二条　经批准进行市政设施施工的，应当遵守下列规定：
（一）临时封闭交通的，批准后应当及时向社会公布；
（二）按照批准的位置、面积、期限占用或者挖掘；
（三）施工现场设置明显的安全标志和防护设施；
（四）挖掘、修复施工由市政设施专业养护、维修单位实施，并及时清理现场，经市政设施主管部门验收。
从事管网维护、应急排水、井下及有限空间作业的，设施维护运营单位应当安排专门人员进行现场安全管理，确保操作规程的遵守和安全措施的落实，设置醒目警示标志，及时复原窨井盖，保障施工和其他人员安全。
分项义务 · 「经批准进行市政设施施工的，应当遵守下列规定：」
-/
def check_e721475e534e_42 := review .obligation 4
theorem rule_e721475e534e_42 (xs : List Item) :
    check_e721475e534e_42 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e721475e534e_42 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e721475e534e_42 (List.replicate 4 .yes) = .clear := by decide
example : check_e721475e534e_42 (List.replicate 4 .unknown) = .pending := by decide
example : check_e721475e534e_42 (List.replicate 3 .no) = .wrongCount := by decide

/- 《安徽省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6d67a1345
原文
第二条　本条例适用于本省行政区域内广播电台、电视台、广播电视站的设立，广播电视节目的采编、制作、播放、传输以及信息网络传播视听节目服务等活动。
地域和事项 · 「本条例适用于本省行政区域内广播电台、电视台、广播电视站的设立，广播电视节目的采编、制作、播放、传输以及信息网络传播视听节目服务等活动。」
-/
def domain_a6fb4b4326b4_2 : Domain := ⟨"安徽省", "", "广播电台、电视台、广播电视站的设立，广播电视节目的采编、制作、播放、传输以及信息网络传播视听节目服务等活动", false⟩
def check_a6fb4b4326b4_2 := route domain_a6fb4b4326b4_2
theorem rule_a6fb4b4326b4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a6fb4b4326b4_2 p c fact other = .included ↔ territory domain_a6fb4b4326b4_2 p c ∧
    fact domain_a6fb4b4326b4_2.subject = .yes ∧ (domain_a6fb4b4326b4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a6fb4b4326b4_2 p c fact other
example : check_a6fb4b4326b4_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_a6fb4b4326b4_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a6fb4b4326b4_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807463fc7b10bf
原文
第二条　本条例适用于本省行政区域内建设工程造价管理与监督活动。
本条例所称建设工程造价，是指建设工程从筹建到交付使用期间，因工程建设活动所需发生的费用，包括项目前期费、建筑安装工程费、设备购置费及其他相关费用。
地域和事项 · 「本条例适用于本省行政区域内建设工程造价管理与监督活动。」
-/
def domain_49976b2cb930_2 : Domain := ⟨"安徽省", "", "建设工程造价管理与监督活动", false⟩
def check_49976b2cb930_2 := route domain_49976b2cb930_2
theorem rule_49976b2cb930_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_49976b2cb930_2 p c fact other = .included ↔ territory domain_49976b2cb930_2 p c ∧
    fact domain_49976b2cb930_2.subject = .yes ∧ (domain_49976b2cb930_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_49976b2cb930_2 p c fact other
example : check_49976b2cb930_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_49976b2cb930_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_49976b2cb930_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0d0d0a71e03
原文
第八条　开发区管理机构依法履行下列职责：
（一）制定、实施开发区的管理制度和政策措施；
（二）实施全省开发区总体发展规划和设区的市开发区发展规划，编制并实施本开发区发展规划；
（三）根据国家和省有关产业政策，统筹产业布局；
（四）开展招商引资、招才引智工作；
（五）为开发区内的企业和相关机构等提供指导、咨询和服务，创优营商环境；
（六）组织实施开发区内基础设施和公共服务设施的建设和管理；
（七）依法履行行政事业性国有资产监管职能；
（八）法律、法规规定和县级以上人民政府赋予的其他职责。
分项义务 · 「开发区管理机构依法履行下列职责：」
-/
def check_f9a55d8ca21e_8 := review .obligation 8
theorem rule_f9a55d8ca21e_8 (xs : List Item) :
    check_f9a55d8ca21e_8 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_f9a55d8ca21e_8 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_f9a55d8ca21e_8 (List.replicate 8 .yes) = .clear := by decide
example : check_f9a55d8ca21e_8 (List.replicate 8 .unknown) = .pending := by decide
example : check_f9a55d8ca21e_8 (List.replicate 7 .no) = .wrongCount := by decide

/- 《安徽省引江济淮工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff274dc7be6
原文
第二条　本条例适用于本省行政区域内引江济淮工程的管理和保护。
本条例所称引江济淮工程，是指沟通长江淮河流域，涉及安徽、河南两省，以城乡供水和发展江淮航运为主，结合农业灌溉用水和改善巢湖及淮河水生态环境等综合利用的工程。
地域和事项 · 「本条例适用于本省行政区域内引江济淮工程的管理和保护。」
-/
def domain_69948308459d_2 : Domain := ⟨"安徽省", "", "引江济淮工程的管理和保护", false⟩
def check_69948308459d_2 := route domain_69948308459d_2
theorem rule_69948308459d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_69948308459d_2 p c fact other = .included ↔ territory domain_69948308459d_2 p c ∧
    fact domain_69948308459d_2.subject = .yes ∧ (domain_69948308459d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_69948308459d_2 p c fact other
example : check_69948308459d_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_69948308459d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_69948308459d_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f4b75861ca0
原文
第七条　实行征兵工作责任制。有关部门在本级人民政府征兵办公室的统一组织下，履行下列职责：
（一）兵役机关会同宣传部门制定征兵宣传计划，组织开展征兵宣传工作；
（二）教育部门负责指导其主管的各级各类学校开展征兵宣传和普通高等学校兵员预征预储，组织应征公民学历学业审查工作；
（三）公安机关负责应征公民政治考核和政治原因退兵的核查工作；
（四）卫生健康部门负责应征公民体格检查、抽查复查，配合兵役机关做好身体原因退兵协调处置工作；
（五）财政部门负责保障征兵工作所需经费；
（六）人力资源社会保障部门负责指导技师学院、高级技工学校开展征兵宣传和兵员预征预储等有关工作；
（七）交通运输、铁路、民航等部门负责新兵运输，并协助做好新兵运输途中的安全工作；
（八）退役军人事务部门负责优抚安置和义务兵家庭优待工作，协助做好入伍新兵的中转保障，以及退役士兵就业创业扶持工作；
（九）国有资产监督管理机构负责监督国有企业做好招录、接收退役士兵有关工作；
（十）其他有关部门在职责范围内配合做好征兵工作。
分项义务 · 「有关部门在本级人民政府征兵办公室的统一组织下，履行下列职责：」
-/
def check_57076d6f3e8a_7 := review .obligation 10
theorem rule_57076d6f3e8a_7 (xs : List Item) :
    check_57076d6f3e8a_7 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_57076d6f3e8a_7 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_57076d6f3e8a_7 (List.replicate 10 .yes) = .clear := by decide
example : check_57076d6f3e8a_7 (List.replicate 10 .unknown) = .pending := by decide
example : check_57076d6f3e8a_7 (List.replicate 9 .no) = .wrongCount := by decide

/- 《安徽省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f40e9c4640acc
原文
第十条　志愿者应当履行下列义务：
（一）遵守法律、法规和志愿服务组织章程；
（二）维护志愿服务形象和声誉；
（三）提供本人真实、准确、完整的基本信息；
（四）履行志愿服务承诺或者协议约定；
（五）在接受安排参与志愿服务活动时，服从志愿服务组织的管理；
（六）尊重志愿服务对象的人格、隐私等权利；
（七）保守在参与志愿服务活动过程中获悉的国家秘密、商业秘密和个人隐私；
（八）法律、法规规定的其他义务。
分项义务 · 「志愿者应当履行下列义务：」
-/
def check_66b8747fe55b_10 := review .obligation 8
theorem rule_66b8747fe55b_10 (xs : List Item) :
    check_66b8747fe55b_10 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_66b8747fe55b_10 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_66b8747fe55b_10 (List.replicate 8 .yes) = .clear := by decide
example : check_66b8747fe55b_10 (List.replicate 8 .unknown) = .pending := by decide
example : check_66b8747fe55b_10 (List.replicate 7 .no) = .wrongCount := by decide

/- 《安徽省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f40e9c4640acc
原文
第十四条　志愿服务组织应当履行下列职责：
（一）依照章程和宗旨开展志愿服务活动；
（二）建立健全志愿服务活动制度；
（三）负责志愿者招募、注册、考核评价等工作；
（四）如实记录志愿服务信息，无偿出具志愿服务记录证明；
（五）为志愿者提供志愿服务所需知识、技能培训和安全教育；
（六）维护志愿者合法权益，为志愿者提供必要的工作条件和安全、卫生等保障措施；
（七）开展志愿服务宣传与交流活动；
（八）法律、法规规定的其他职责。
志愿服务组织应当尊重志愿者、志愿服务对象的人格尊严，未经本人同意，不得公开或者泄露其有关信息。
分项义务 · 「志愿服务组织应当履行下列职责：」
-/
def check_66b8747fe55b_14 := review .obligation 8
theorem rule_66b8747fe55b_14 (xs : List Item) :
    check_66b8747fe55b_14 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_66b8747fe55b_14 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_66b8747fe55b_14 (List.replicate 8 .yes) = .clear := by decide
example : check_66b8747fe55b_14 (List.replicate 8 .unknown) = .pending := by decide
example : check_66b8747fe55b_14 (List.replicate 7 .no) = .wrongCount := by decide

/- 《安徽省新能源汽车产业集群发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f4682982112
原文
第二条　本条例适用于本省行政区域内新能源汽车产业集群发展及其相关活动。
地域和事项 · 「本条例适用于本省行政区域内新能源汽车产业集群发展及其相关活动。」
-/
def domain_935fed87757d_2 : Domain := ⟨"安徽省", "", "新能源汽车产业集群发展及其相关活动", false⟩
def check_935fed87757d_2 := route domain_935fed87757d_2
theorem rule_935fed87757d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_935fed87757d_2 p c fact other = .included ↔ territory domain_935fed87757d_2 p c ∧
    fact domain_935fed87757d_2.subject = .yes ∧ (domain_935fed87757d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_935fed87757d_2 p c fact other
example : check_935fed87757d_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_935fed87757d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_935fed87757d_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文
第二条　本条例适用于本省行政区域内的旅游资源保护和利用、旅游活动、旅游服务经营，以及相关的监督管理。
地域和事项 · 「本条例适用于本省行政区域内的旅游资源保护和利用、旅游活动、旅游服务经营，以及相关的监督管理。」
-/
def domain_950f5ebbbdd9_2 : Domain := ⟨"安徽省", "", "的旅游资源保护和利用、旅游活动、旅游服务经营，以及相关的监督管理", false⟩
def check_950f5ebbbdd9_2 := route domain_950f5ebbbdd9_2
theorem rule_950f5ebbbdd9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_950f5ebbbdd9_2 p c fact other = .included ↔ territory domain_950f5ebbbdd9_2 p c ∧
    fact domain_950f5ebbbdd9_2.subject = .yes ∧ (domain_950f5ebbbdd9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_950f5ebbbdd9_2 p c fact other
example : check_950f5ebbbdd9_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_950f5ebbbdd9_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_950f5ebbbdd9_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文
第三十四条　旅游者应当履行下列义务：
（一）遵守社会公共秩序和社会公德，尊重旅游地风俗习惯、文化传统和宗教信仰；
（二）爱护旅游资源，保护生态环境，遵守旅游文明行为规范；
（三）向旅游经营者如实告知与旅游活动相关的个人健康信息；
（四）遵守旅游安全警示规定，配合政府及其有关部门、旅游经营者采取的安全防范和应急处置措施；
（五）法律、法规规定或者旅游合同约定的其他义务。
旅游者在旅游活动中或者在解决纠纷时，不得损害当地居民的合法权益，不得干扰他人的旅游活动，不得损害旅游经营者和旅游从业人员的合法权益。
分项义务 · 「旅游者应当履行下列义务：」
-/
def check_950f5ebbbdd9_34 := review .obligation 5
theorem rule_950f5ebbbdd9_34 (xs : List Item) :
    check_950f5ebbbdd9_34 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_950f5ebbbdd9_34 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_950f5ebbbdd9_34 (List.replicate 5 .yes) = .clear := by decide
example : check_950f5ebbbdd9_34 (List.replicate 5 .unknown) = .pending := by decide
example : check_950f5ebbbdd9_34 (List.replicate 4 .no) = .wrongCount := by decide

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文
第三十九条　旅游经营者在旅游经营活动中应当履行下列义务：
（一）遵守法律、法规，依照国家标准和行业标准提供规范化的旅游服务；
（二）遵循自愿、平等、公平、诚实信用原则，按照合同约定履行义务；
（三）保护旅游资源和旅游环境；
（四）对旅游从业人员进行法律法规、职业道德、执业规范、业务技能和安全防范培训；
（五）建立并落实旅游安全责任制度，保障旅游者的人身、财产安全；
（六）接受有关行政管理部门的监督管理；
（七）法律、法规规定的其他义务。
分项义务 · 「旅游经营者在旅游经营活动中应当履行下列义务：」
-/
def check_950f5ebbbdd9_39 := review .obligation 7
theorem rule_950f5ebbbdd9_39 (xs : List Item) :
    check_950f5ebbbdd9_39 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_950f5ebbbdd9_39 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_950f5ebbbdd9_39 (List.replicate 7 .yes) = .clear := by decide
example : check_950f5ebbbdd9_39 (List.replicate 7 .unknown) = .pending := by decide
example : check_950f5ebbbdd9_39 (List.replicate 6 .no) = .wrongCount := by decide

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文
第二条　本条例适用于本省行政区域内使用无线电频率，设置、使用无线电台（站），研制、生产、进口、销售和维修无线电发射设备，使用辐射无线电波的非无线电设备，以及相关监督管理活动。
地域和事项 · 「本条例适用于本省行政区域内使用无线电频率，设置、使用无线电台（站），研制、生产、进口、销售和维修无线电发射设备，使用辐射无线电波的非无线电设备，以及相关监督管理活动。」
-/
def domain_679c8df46a00_2 : Domain := ⟨"安徽省", "", "使用无线电频率，设置、使用无线电台（站），研制、生产、进口、销售和维修无线电发射设备，使用辐射无线电波的非无线电设备，以及相关监督管理活动", false⟩
def check_679c8df46a00_2 := route domain_679c8df46a00_2
theorem rule_679c8df46a00_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_679c8df46a00_2 p c fact other = .included ↔ territory domain_679c8df46a00_2 p c ∧
    fact domain_679c8df46a00_2.subject = .yes ∧ (domain_679c8df46a00_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_679c8df46a00_2 p c fact other
example : check_679c8df46a00_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_679c8df46a00_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_679c8df46a00_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文
第十条　使用无线电频率应当取得许可，法律、行政法规规定不需要取得许可的除外。取得无线电频率使用许可，应当符合下列条件：
（一）所申请的无线电频率符合无线电频率划分和使用规定，有明确具体的用途；
（二）使用无线电频率的技术方案可行；
（三）有相应的专业技术人员；
（四）对依法使用的其他无线电频率不会产生有害干扰。
分项义务 · 「取得无线电频率使用许可，应当符合下列条件：」
-/
def check_679c8df46a00_10 := review .obligation 4
theorem rule_679c8df46a00_10 (xs : List Item) :
    check_679c8df46a00_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_679c8df46a00_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_679c8df46a00_10 (List.replicate 4 .yes) = .clear := by decide
example : check_679c8df46a00_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_679c8df46a00_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文
第十七条　除本条例第二十条规定的业余无线电台外，设置、使用无线电台（站），应当符合下列条件：
（一）有可用的无线电频率；
（二）所使用的无线电发射设备依法取得无线电发射设备型号核准证且符合国家规定的产品质量要求；
（三）有熟悉无线电管理规定、具备相关业务技能的人员；
（四）有明确具体的用途，且技术方案可行；
（五）有能够保证无线电台（站）正常使用的电磁环境，拟设置的无线电台（站）对依法使用的其他无线电台（站）不会产生有害干扰。
设置、使用广播电视台、雷达站等大功率台（站），应当符合国家电磁辐射防护的有关限值规定，并满足电磁兼容要求。
设置固定大型无线电台（站）、公众移动通信基站，其规划布局应当在符合国土空间规划的前提下满足资源共享的要求，并与周边环境相协调。
分项义务 · 「除本条例第二十条规定的业余无线电台外，设置、使用无线电台（站），应当符合下列条件：」
-/
def check_679c8df46a00_17 := review .obligation 5
theorem rule_679c8df46a00_17 (xs : List Item) :
    check_679c8df46a00_17 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_679c8df46a00_17 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_679c8df46a00_17 (List.replicate 5 .yes) = .clear := by decide
example : check_679c8df46a00_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_679c8df46a00_17 (List.replicate 4 .no) = .wrongCount := by decide

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文
第二条　本条例适用于本省行政区域内未成年人的保护。
地域和事项 · 「本条例适用于本省行政区域内未成年人的保护。」
-/
def domain_c64f875be52e_2 : Domain := ⟨"安徽省", "", "未成年人的保护", false⟩
def check_c64f875be52e_2 := route domain_c64f875be52e_2
theorem rule_c64f875be52e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c64f875be52e_2 p c fact other = .included ↔ territory domain_c64f875be52e_2 p c ∧
    fact domain_c64f875be52e_2.subject = .yes ∧ (domain_c64f875be52e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c64f875be52e_2 p c fact other
example : check_c64f875be52e_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_c64f875be52e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c64f875be52e_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省林权管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5034137d131c
原文
第二条　本条例适用于本省行政区域内林权登记、林权流转、林权争议处理等活动。
本条例所称林权，是指森林、林木、林地的所有权、使用权以及林地的经营权。
地域和事项 · 「本条例适用于本省行政区域内林权登记、林权流转、林权争议处理等活动。」
-/
def domain_bad1e7055965_2 : Domain := ⟨"安徽省", "", "林权登记、林权流转、林权争议处理等活动", false⟩
def check_bad1e7055965_2 := route domain_bad1e7055965_2
theorem rule_bad1e7055965_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bad1e7055965_2 p c fact other = .included ↔ territory domain_bad1e7055965_2 p c ∧
    fact domain_bad1e7055965_2.subject = .yes ∧ (domain_bad1e7055965_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bad1e7055965_2 p c fact other
example : check_bad1e7055965_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_bad1e7055965_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bad1e7055965_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省林权管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5034137d131c
原文
第九条　申请初始登记，应当提交下列材料：
（一）林权登记申请表；
（二）身份证明；
（三）权属来源证明；
（四）森林、林木、林地的坐落位置、界址、面积的证明材料；
（五）法律、法规和规章规定的其他材料。
申请变更登记、抵押权登记、注销登记，应当提交林权证以及相关的合同、证明等。
分项义务 · 「申请初始登记，应当提交下列材料：」
-/
def check_bad1e7055965_9 := review .obligation 5
theorem rule_bad1e7055965_9 (xs : List Item) :
    check_bad1e7055965_9 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_bad1e7055965_9 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_bad1e7055965_9 (List.replicate 5 .yes) = .clear := by decide
example : check_bad1e7055965_9 (List.replicate 5 .unknown) = .pending := by decide
example : check_bad1e7055965_9 (List.replicate 4 .no) = .wrongCount := by decide

/- 《安徽省林权管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5034137d131c
原文
第十七条　林权流转应当遵守下列规定：
（一）依法、自愿、有偿，平等协商，任何组织和个人不得强迫或者阻挠；
（二）不得改变林地用途；
（三）公益林流转的，不得改变公益林性质；
（四）流转的期限不得超过承包期的剩余期限；
（五）流入方须有林业经营能力；
（六）在同等条件下，本集体经济组织成员享有优先权。
分项义务 · 「林权流转应当遵守下列规定：」
-/
def check_bad1e7055965_17 := review .obligation 6
theorem rule_bad1e7055965_17 (xs : List Item) :
    check_bad1e7055965_17 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_bad1e7055965_17 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_bad1e7055965_17 (List.replicate 6 .yes) = .clear := by decide
example : check_bad1e7055965_17 (List.replicate 6 .unknown) = .pending := by decide
example : check_bad1e7055965_17 (List.replicate 5 .no) = .wrongCount := by decide

/- 《安徽省林权管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5034137d131c
原文
第二十一条　流入方自主开展林业生产经营活动，应当遵守下列规定：
（一）采伐森林、林木应当依法进行，并按规定更新造林，不得造成林地荒芜和水土流失；
（二）保护和合理利用林地资源，不得毁林开垦、采石、挖沙、取土、建窑等；
（三）开展护林防火和林业有害生物防治，保护野生动植物。
分项义务 · 「流入方自主开展林业生产经营活动，应当遵守下列规定：」
-/
def check_bad1e7055965_21 := review .obligation 3
theorem rule_bad1e7055965_21 (xs : List Item) :
    check_bad1e7055965_21 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_bad1e7055965_21 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_bad1e7055965_21 (List.replicate 3 .yes) = .clear := by decide
example : check_bad1e7055965_21 (List.replicate 3 .unknown) = .pending := by decide
example : check_bad1e7055965_21 (List.replicate 2 .no) = .wrongCount := by decide

/- 《安徽省林权管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5034137d131c
原文
第三十八条　林权争议处理决定书应当载明下列事项：
（一）当事人姓名或者名称、住所；
（二）争议的主要事由和双方的主张及出具的证据；
（三）认定的事实、理由和依据；
（四）处理决定；
（五）申请行政复议或者提起行政诉讼的途径和期限；
（六）处理机关名称、日期、印章。
分项义务 · 「林权争议处理决定书应当载明下列事项：」
-/
def check_bad1e7055965_38 := review .obligation 6
theorem rule_bad1e7055965_38 (xs : List Item) :
    check_bad1e7055965_38 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_bad1e7055965_38 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_bad1e7055965_38 (List.replicate 6 .yes) = .clear := by decide
example : check_bad1e7055965_38 (List.replicate 6 .unknown) = .pending := by decide
example : check_bad1e7055965_38 (List.replicate 5 .no) = .wrongCount := by decide

/- 《安徽省林长制条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa28049322642
原文
第二条　本条例适用于本省行政区域内林长制的实施。
本条例所称林长制，是指在行政区域或者生态区域设置林长，负责领导、组织、协调区域内森林、林木、林地、野生动植物、湿地、公共绿地等林业资源及其生态系统保护发展的制度。
地域和事项 · 「本条例适用于本省行政区域内林长制的实施。」
-/
def domain_9cdf638a6ef6_2 : Domain := ⟨"安徽省", "", "林长制的实施", false⟩
def check_9cdf638a6ef6_2 := route domain_9cdf638a6ef6_2
theorem rule_9cdf638a6ef6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9cdf638a6ef6_2 p c fact other = .included ↔ territory domain_9cdf638a6ef6_2 p c ∧
    fact domain_9cdf638a6ef6_2.subject = .yes ∧ (domain_9cdf638a6ef6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9cdf638a6ef6_2 p c fact other
example : check_9cdf638a6ef6_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_9cdf638a6ef6_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9cdf638a6ef6_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省林长制条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa28049322642
原文
第七条　市、县（市、区）总林长、副总林长履行下列职责：
（一）负责本行政区域的林长制工作，创新工作机制，推进林长制实施；
（二）组织制定、实施林长制规划和工作计划，明确林业资源保护发展的目标和任务，落实林业资源保护发展目标责任制以及林业重点发展任务；
（三）组织落实科学营林和森林可持续经营措施，强化科技支撑，督促推广先进适用的林业技术，提高林业科学技术水平；
（四）协调解决林业资源保护发展中的重点和难点问题，加强森林消防队伍建设，督促本级林业主管部门和相关部门严格规范公正文明执法；
（五）组织开展巡林护林检查，接受群众投诉举报和媒体监督，督促查处、整改林业资源保护管理工作中的问题；
（六）组织建立部门联动机制，督促、协调有关部门和下一级林长履行职责；
（七）督促林业等有关部门加强林业资源保护宣传教育和知识普及，增强社会公众生态保护意识；
（八）依法应当承担的其他职责。
市级、县级林长按照分工，落实林业资源保护发展目标、任务和责任，负责协调解决影响生态功能区域林业资源安全的重点问题。
分项义务 · 「市、县（市、区）总林长、副总林长履行下列职责：」
-/
def check_9cdf638a6ef6_7 := review .obligation 8
theorem rule_9cdf638a6ef6_7 (xs : List Item) :
    check_9cdf638a6ef6_7 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_9cdf638a6ef6_7 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_9cdf638a6ef6_7 (List.replicate 8 .yes) = .clear := by decide
example : check_9cdf638a6ef6_7 (List.replicate 8 .unknown) = .pending := by decide
example : check_9cdf638a6ef6_7 (List.replicate 7 .no) = .wrongCount := by decide

/- 《安徽省林长制条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa28049322642
原文
第八条　乡镇（街道）林长、副林长履行下列职责：
（一）组织落实林业资源保护发展规划和林长制工作方案，完成林业资源保护发展的目标任务，指导、督促村级林长履行职责；
（二）组织建立基层护林队伍，建立护林巡查制度，定期开展护林巡查；
（三）组织开展森林防火宣传教育，排查森林火灾隐患，加强野外火源管控；
（四）指导、督促森林、林木、林地的所有者、使用者和经营者履行主体管护义务；
（五）及时协调处理林业有害生物、森林火灾隐患以及破坏林业资源行为，并向上级林长和相关部门报告；
（六）依法应当承担的其他职责。
分项义务 · 「乡镇（街道）林长、副林长履行下列职责：」
-/
def check_9cdf638a6ef6_8 := review .obligation 6
theorem rule_9cdf638a6ef6_8 (xs : List Item) :
    check_9cdf638a6ef6_8 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_9cdf638a6ef6_8 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_9cdf638a6ef6_8 (List.replicate 6 .yes) = .clear := by decide
example : check_9cdf638a6ef6_8 (List.replicate 6 .unknown) = .pending := by decide
example : check_9cdf638a6ef6_8 (List.replicate 5 .no) = .wrongCount := by decide

/- 《安徽省林长制条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa28049322642
原文
第九条　村（居）林长、副林长履行下列职责：
（一）开展林业资源保护管理和防火、防灾宣传教育；
（二）组织、管理、督促和检查护林员开展护林巡林；
（三）协助督促森林、林木、林地的所有者、使用者和经营者落实主体管护义务；
（四）定期开展护林巡查，及时上报和协助解决森林火灾、林业有害生物发生危害等异常情况；
（五）及时劝阻非法采伐林木、猎捕野生动物、采集野生植物等破坏林业资源行为，并向上级林长和相关部门报告。
分项义务 · 「村（居）林长、副林长履行下列职责：」
-/
def check_9cdf638a6ef6_9 := review .obligation 5
theorem rule_9cdf638a6ef6_9 (xs : List Item) :
    check_9cdf638a6ef6_9 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_9cdf638a6ef6_9 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_9cdf638a6ef6_9 (List.replicate 5 .yes) = .clear := by decide
example : check_9cdf638a6ef6_9 (List.replicate 5 .unknown) = .pending := by decide
example : check_9cdf638a6ef6_9 (List.replicate 4 .no) = .wrongCount := by decide

/- 《安徽省林长制条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa28049322642
原文
第十二条　县级以上人民政府应当设立林长制办事机构，并配备必要的工作人员，保障工作经费；林长制办事机构设在本级林业主管部门。
林长制办事机构履行下列职责：
（一）负责实施林长制工作的指导、协调，制定实施林长制的配套制度；
（二）承担林长会议、培训等实施林长制的日常工作；
（三）负责制定推进林长制规划、计划，组织开展林长制工作调研、监督、检查、考核、奖励等工作；
（四）组织建立林长管理信息系统和林长责任区域资源档案；
（五）负责将林长接受的群众投诉举报和媒体监督的有关问题交由相关部门依法处理，并将处理结果报告林长；
（六）林长交办的其他事项。
乡镇人民政府、街道办事处应当确定人员承担林长制相关工作。
分项义务 · 「林长制办事机构履行下列职责：」
-/
def check_9cdf638a6ef6_12 := review .obligation 6
theorem rule_9cdf638a6ef6_12 (xs : List Item) :
    check_9cdf638a6ef6_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_9cdf638a6ef6_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_9cdf638a6ef6_12 (List.replicate 6 .yes) = .clear := by decide
example : check_9cdf638a6ef6_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_9cdf638a6ef6_12 (List.replicate 5 .no) = .wrongCount := by decide

/- 《安徽省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecece4bba0930
原文
第二条　本条例适用于本省行政区域内的气候资源开发利用和保护等活动。
本条例所称气候资源，是指可以被人类利用的太阳辐射、风、热量、云水、大气成分等能量和自然物质。
地域和事项 · 「本条例适用于本省行政区域内的气候资源开发利用和保护等活动。」
-/
def domain_5c471251fbd6_2 : Domain := ⟨"安徽省", "", "的气候资源开发利用和保护等活动", false⟩
def check_5c471251fbd6_2 := route domain_5c471251fbd6_2
theorem rule_5c471251fbd6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5c471251fbd6_2 p c fact other = .included ↔ territory domain_5c471251fbd6_2 p c ∧
    fact domain_5c471251fbd6_2.subject = .yes ∧ (domain_5c471251fbd6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5c471251fbd6_2 p c fact other
example : check_5c471251fbd6_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_5c471251fbd6_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5c471251fbd6_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eced22df4098e
原文
第二条　本条例适用于本省行政区域内从事气象灾害的监测、预报、预防和减灾等活动。
地域和事项 · 「本条例适用于本省行政区域内从事气象灾害的监测、预报、预防和减灾等活动。」
-/
def domain_bbd810c42320_2 : Domain := ⟨"安徽省", "", "从事气象灾害的监测、预报、预防和减灾等活动", false⟩
def check_bbd810c42320_2 := route domain_bbd810c42320_2
theorem rule_bbd810c42320_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bbd810c42320_2 p c fact other = .included ↔ territory domain_bbd810c42320_2 p c ∧
    fact domain_bbd810c42320_2.subject = .yes ∧ (domain_bbd810c42320_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bbd810c42320_2 p c fact other
example : check_bbd810c42320_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_bbd810c42320_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bbd810c42320_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省气象管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fb9234620c
原文
第二条　在本省行政区域内从事气象探测、预报、服务和气象灾害防御、气候资源利用等活动，适用本条例。
地域和事项 · 「在本省行政区域内从事气象探测、预报、服务和气象灾害防御、气候资源利用等活动，适用本条例。」
-/
def domain_76b96af48ee4_2 : Domain := ⟨"安徽省", "", "从事气象探测、预报、服务和气象灾害防御、气候资源利用等活动", false⟩
def check_76b96af48ee4_2 := route domain_76b96af48ee4_2
theorem rule_76b96af48ee4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_76b96af48ee4_2 p c fact other = .included ↔ territory domain_76b96af48ee4_2 p c ∧
    fact domain_76b96af48ee4_2.subject = .yes ∧ (domain_76b96af48ee4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_76b96af48ee4_2 p c fact other
example : check_76b96af48ee4_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_76b96af48ee4_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_76b96af48ee4_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca10aa0aca
原文
第十九条　设置渡口应当具备下列条件：
（一）选址应当在水流平缓、水深足够、坡岸稳定、视野开阔、适宜船舶停靠的地点，并远离危险物品生产、堆放场所；
（二）渡口两岸建设有码头、道路、标志以及候渡、系缆、防碰、防滑等安全设施；
（三）配备必要的救生、消防等安全设备和专门管理人员。
禁止在有他船过往的水域设置缆渡。
分项义务 · 「设置渡口应当具备下列条件：」
-/
def check_43af8a84b3e8_19 := review .obligation 3
theorem rule_43af8a84b3e8_19 (xs : List Item) :
    check_43af8a84b3e8_19 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_43af8a84b3e8_19 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_43af8a84b3e8_19 (List.replicate 3 .yes) = .clear := by decide
example : check_43af8a84b3e8_19 (List.replicate 3 .unknown) = .pending := by decide
example : check_43af8a84b3e8_19 (List.replicate 2 .no) = .wrongCount := by decide

/- 《安徽省水工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180745981410ce2
原文
第二条　本条例适用于本省行政区域内水工程的管理和保护。
地域和事项 · 「本条例适用于本省行政区域内水工程的管理和保护。」
-/
def domain_8c4a1da34f05_2 : Domain := ⟨"安徽省", "", "水工程的管理和保护", false⟩
def check_8c4a1da34f05_2 := route domain_8c4a1da34f05_2
theorem rule_8c4a1da34f05_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8c4a1da34f05_2 p c fact other = .included ↔ territory domain_8c4a1da34f05_2 p c ∧
    fact domain_8c4a1da34f05_2.subject = .yes ∧ (domain_8c4a1da34f05_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8c4a1da34f05_2 p c fact other
example : check_8c4a1da34f05_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_8c4a1da34f05_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8c4a1da34f05_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0552e2a788b
原文
第二条　 
本条例适用于本省行政区域内水文站网规划与建设，水文监测与预报，水资源调查评价，水文监测资料汇交、保管与使用，水文设施与水文监测环境的保护等活动。
地域和事项 · 「本条例适用于本省行政区域内水文站网规划与建设，水文监测与预报，水资源调查评价，水文监测资料汇交、保管与使用，水文设施与水文监测环境的保护等活动。」
-/
def domain_bca1ff00ceb9_2 : Domain := ⟨"安徽省", "", "水文站网规划与建设，水文监测与预报，水资源调查评价，水文监测资料汇交、保管与使用，水文设施与水文监测环境的保护等活动", false⟩
def check_bca1ff00ceb9_2 := route domain_bca1ff00ceb9_2
theorem rule_bca1ff00ceb9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bca1ff00ceb9_2 p c fact other = .included ↔ territory domain_bca1ff00ceb9_2 p c ∧
    fact domain_bca1ff00ceb9_2.subject = .yes ∧ (domain_bca1ff00ceb9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bca1ff00ceb9_2 p c fact other
example : check_bca1ff00ceb9_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_bca1ff00ceb9_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bca1ff00ceb9_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0552e2a788b
原文
第十二条　 
设立专用水文测站，不得与国家基本水文测站重复；在国家基本水文测站覆盖的区域，确需设立专用水文测站的，应当报省水文机构批准；属于流域管理机构批准的，由省水文机构报流域管理机构批准。其中，因交通、航运、环境保护等需要设立专用水文测站的，有关主管部门批准前，应当征求省水文机构的意见。
申请设立专用水文测站应当符合下列条件：
（一）具有开展水文监测工作必要的场地和基础设施；
（二）具有必需的水文监测专用技术装备和计量器具；
（三）具有相应专业的技术人员；
（四）国家规定的其他条件。
专用水文测站由设立单位建设和管理，或者由设立单位委托水文机构管理，管理费用由设立单位承担。
分项义务 · 「申请设立专用水文测站应当符合下列条件：」
-/
def check_bca1ff00ceb9_12 := review .obligation 4
theorem rule_bca1ff00ceb9_12 (xs : List Item) :
    check_bca1ff00ceb9_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_bca1ff00ceb9_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_bca1ff00ceb9_12 (List.replicate 4 .yes) = .clear := by decide
example : check_bca1ff00ceb9_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_bca1ff00ceb9_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《安徽省水路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9f267205
原文
第二条　本条例适用于本省行政区域内从事经营性水路运输、水路运输辅助业务、水路运输业发展及其监督管理等活动。
地域和事项 · 「本条例适用于本省行政区域内从事经营性水路运输、水路运输辅助业务、水路运输业发展及其监督管理等活动。」
-/
def domain_ecdabc431c35_2 : Domain := ⟨"安徽省", "", "从事经营性水路运输、水路运输辅助业务、水路运输业发展及其监督管理等活动", false⟩
def check_ecdabc431c35_2 := route domain_ecdabc431c35_2
theorem rule_ecdabc431c35_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ecdabc431c35_2 p c fact other = .included ↔ territory domain_ecdabc431c35_2 p c ∧
    fact domain_ecdabc431c35_2.subject = .yes ∧ (domain_ecdabc431c35_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ecdabc431c35_2 p c fact other
example : check_ecdabc431c35_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_ecdabc431c35_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ecdabc431c35_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc39391b05
原文
第二条　本条例适用于本省行政区域内货物运输车辆（以下简称货运车辆）超限超载的治理活动。
本条例所称超限运输，是指货运车辆载物超过法律、法规、规章和国家标准规定或者交通标志标明的限载、限高、限宽、限长标准，在公路上行驶的行为。
本条例所称超载运输，是指货运车辆载物超过核定载质量，在公路上行驶的行为。
地域和事项 · 「本条例适用于本省行政区域内货物运输车辆（以下简称货运车辆）超限超载的治理活动。」
-/
def domain_63873c4e4175_2 : Domain := ⟨"安徽省", "", "货物运输车辆（以下简称货运车辆）超限超载的治理活动", false⟩
def check_63873c4e4175_2 := route domain_63873c4e4175_2
theorem rule_63873c4e4175_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_63873c4e4175_2 p c fact other = .included ↔ territory domain_63873c4e4175_2 p c ∧
    fact domain_63873c4e4175_2.subject = .yes ∧ (domain_63873c4e4175_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_63873c4e4175_2 p c fact other
example : check_63873c4e4175_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_63873c4e4175_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_63873c4e4175_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc39391b05
原文
第七条　从事道路货物运输装载的经营者（以下简称货运源头单位）应当遵守下列规定：
（一）明确本单位有关从业人员职责，建立并落实责任追究制度；
（二）对货物装载、开票、计重等从业人员进行培训；
（三）安装符合标准的货物计重设备和设施；
（四）对货运车辆的行驶证、营运证和驾驶人的从业资格证进行登记；
（五）按照货运车辆核定载质量和装载要求装载，如实计重、开票，签发装载证明；
（六）建立、健全货运车辆装载的登记、统计制度。
分项义务 · 「从事道路货物运输装载的经营者（以下简称货运源头单位）应当遵守下列规定：」
-/
def check_63873c4e4175_7 := review .obligation 6
theorem rule_63873c4e4175_7 (xs : List Item) :
    check_63873c4e4175_7 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_63873c4e4175_7 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_63873c4e4175_7 (List.replicate 6 .yes) = .clear := by decide
example : check_63873c4e4175_7 (List.replicate 6 .unknown) = .pending := by decide
example : check_63873c4e4175_7 (List.replicate 5 .no) = .wrongCount := by decide

/- 《安徽省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966160b0f942fa
原文
第二条　本条例适用于本省行政区域内的法律援助活动。
地域和事项 · 「本条例适用于本省行政区域内的法律援助活动。」
-/
def domain_fedb2f4f837a_2 : Domain := ⟨"安徽省", "", "的法律援助活动", false⟩
def check_fedb2f4f837a_2 := route domain_fedb2f4f837a_2
theorem rule_fedb2f4f837a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fedb2f4f837a_2 p c fact other = .included ↔ territory domain_fedb2f4f837a_2 p c ∧
    fact domain_fedb2f4f837a_2.subject = .yes ∧ (domain_fedb2f4f837a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fedb2f4f837a_2 p c fact other
example : check_fedb2f4f837a_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_fedb2f4f837a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fedb2f4f837a_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ee27de705e
原文
第二条　本条例适用于本省行政区域内从事测绘、使用测绘成果、提供地理信息服务及其监督管理活动。
地域和事项 · 「本条例适用于本省行政区域内从事测绘、使用测绘成果、提供地理信息服务及其监督管理活动。」
-/
def domain_90df118e1e40_2 : Domain := ⟨"安徽省", "", "从事测绘、使用测绘成果、提供地理信息服务及其监督管理活动", false⟩
def check_90df118e1e40_2 := route domain_90df118e1e40_2
theorem rule_90df118e1e40_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_90df118e1e40_2 p c fact other = .included ↔ territory domain_90df118e1e40_2 p c ∧
    fact domain_90df118e1e40_2.subject = .yes ∧ (domain_90df118e1e40_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_90df118e1e40_2 p c fact other
example : check_90df118e1e40_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_90df118e1e40_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_90df118e1e40_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文
第三十九条　公共娱乐场所经营单位在营业期间不得有下列危害消防安全的行为：
（一）在演出、放映场所的观众区域使用明火、燃放烟花爆竹或者使用其他产生火灾危险的烟火制品；
（二）进行电焊、气焊（割）等明火作业；
（三）将安全出口上锁、阻塞；
（四）其他危害消防安全的行为。
分项禁止 · 「公共娱乐场所经营单位在营业期间不得有下列危害消防安全的行为：」
-/
def check_797aea3f5e44_39 := review .prohibition 4
theorem rule_797aea3f5e44_39 (xs : List Item) :
    check_797aea3f5e44_39 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_797aea3f5e44_39 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_797aea3f5e44_39 (List.replicate 4 .no) = .clear := by decide
example : check_797aea3f5e44_39 (List.replicate 4 .unknown) = .pending := by decide
example : check_797aea3f5e44_39 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文
第七十条　住房和城乡建设部门、消防救援机构及其工作人员应当依法履行职权，做到公开、公正、严格、文明、廉洁、高效，不得有下列行为：
（一）对不符合消防安全要求的消防设计文件、建设工程、场所准予消防设计审查合格、消防验收合格、备案抽查合格、消防安全检查合格；
（二）无故拖延消防设计审查、消防验收、备案抽查、消防安全检查、火灾事故调查，不在法定期限内履行职责；
（三）发现火灾隐患不及时通知有关单位或者个人整改；
（四）接到报警后不立即赶赴现场；
（五）利用职务为用户、建设单位指定或者变相指定消防产品的品牌、销售单位或者消防技术服务机构、消防设施施工单位；
（六）将消防车、消防艇以及消防器材、装备和设施用于与消防和应急救援无关的事项；
（七）其他滥用职权、玩忽职守、徇私舞弊的行为。
任何单位和个人都有权对住房和城乡建设部门、消防救援机构或者其他有关机关及其工作人员在执法中的违法行为进行检举、控告。收到检举、控告的机关应当按照职责及时查处。
分项禁止 · 「住房和城乡建设部门、消防救援机构及其工作人员应当依法履行职权，做到公开、公正、严格、文明、廉洁、高效，不得有下列行为：」
-/
def check_797aea3f5e44_70 := review .prohibition 7
theorem rule_797aea3f5e44_70 (xs : List Item) :
    check_797aea3f5e44_70 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_797aea3f5e44_70 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_797aea3f5e44_70 (List.replicate 7 .no) = .clear := by decide
example : check_797aea3f5e44_70 (List.replicate 7 .unknown) = .pending := by decide
example : check_797aea3f5e44_70 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《安徽省淮河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ddbf68c33e78
原文
第十四条　新建、改建、扩建直接或者间接向水体排放污染物的建设项目和其他水上设施，应当依法进行环境影响评价。建设项目的水污染防治设施，应当符合经批准或者备案的环境影响评价文件的要求，并与主体工程同时设计、同时施工、同时投入使用。
新建、扩建、改建项目，除执行前款规定外，还应当遵守下列规定：
（一）新建项目的选址应符合城市总体规划，避开饮用水水源地和对环境有特殊要求的功能区；
（二）采用资源利用率高、污染物排放量少的先进设备和先进工艺；
（三）改建、扩建项目和技改项目应当把水污染治理纳入项目内容。
工程配套建设的水污染防治设施竣工后，建设单位应当按照国务院生态环境行政主管部门规定的标准和程序进行验收。验收合格后，方可投入使用；未经验收或者验收不合格的，不得投入生产或者使用。
分项义务 · 「新建、扩建、改建项目，除执行前款规定外，还应当遵守下列规定：」
-/
def check_4cf22a455649_14 := review .obligation 3
theorem rule_4cf22a455649_14 (xs : List Item) :
    check_4cf22a455649_14 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_4cf22a455649_14 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_4cf22a455649_14 (List.replicate 3 .yes) = .clear := by decide
example : check_4cf22a455649_14 (List.replicate 3 .unknown) = .pending := by decide
example : check_4cf22a455649_14 (List.replicate 2 .no) = .wrongCount := by decide

/- 《安徽省湖泊管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074626aaa0fe9
原文
第二条　本条例适用于本省行政区域内列入保护名录的湖泊的规划、保护、治理、利用和监督管理活动。
本条例所称湖泊是指陆地表面积水形成的比较宽广的水域，包括天然湖泊和人工湖泊。
地域和事项 · 「本条例适用于本省行政区域内列入保护名录的湖泊的规划、保护、治理、利用和监督管理活动。」
-/
def domain_859254ef0180_2 : Domain := ⟨"安徽省", "", "列入保护名录的湖泊的规划、保护、治理、利用和监督管理活动", false⟩
def check_859254ef0180_2 := route domain_859254ef0180_2
theorem rule_859254ef0180_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_859254ef0180_2 p c fact other = .included ↔ territory domain_859254ef0180_2 p c ∧
    fact domain_859254ef0180_2.subject = .yes ∧ (domain_859254ef0180_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_859254ef0180_2 p c fact other
example : check_859254ef0180_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_859254ef0180_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_859254ef0180_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d6de72d46f3
原文
第二条　本条例适用于本省行政区域内的爱国卫生工作以及相关监督管理活动。
本条例所称的爱国卫生工作，是指以改善城乡卫生环境，倡导文明健康绿色环保的生活方式，控制和消除健康危害因素，增强公共卫生意识，提高城乡居民健康素养为目的的社会性、群众性卫生活动，包括公共场所卫生治理、生产生活卫生治理、病媒生物预防控制、吸烟危害控制等工作。
地域和事项 · 「本条例适用于本省行政区域内的爱国卫生工作以及相关监督管理活动。」
-/
def domain_e5f7a5454c9e_2 : Domain := ⟨"安徽省", "", "的爱国卫生工作以及相关监督管理活动", false⟩
def check_e5f7a5454c9e_2 := route domain_e5f7a5454c9e_2
theorem rule_e5f7a5454c9e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e5f7a5454c9e_2 p c fact other = .included ↔ territory domain_e5f7a5454c9e_2 p c ∧
    fact domain_e5f7a5454c9e_2.subject = .yes ∧ (domain_e5f7a5454c9e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e5f7a5454c9e_2 p c fact other
example : check_e5f7a5454c9e_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_e5f7a5454c9e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e5f7a5454c9e_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d6de72d46f3
原文
第二十九条　单位和个人预防控制病媒生物，应当遵守下列规定：
（一）保持室内外环境整洁，清除易孳生病媒生物的积水、废物等；
（二）对管道、垃圾储运设施、存水处、厕所等病媒生物易孳生地，采取冲洗、消杀、平整、疏通等措施；
（三）对化粪池加盖密封，进行无害化处理；
（四）按照国家有关规定设置病媒生物预防控制设施；
（五）法律、法规规定的病媒生物预防控制的其他规定。
分项义务 · 「单位和个人预防控制病媒生物，应当遵守下列规定：」
-/
def check_e5f7a5454c9e_29 := review .obligation 5
theorem rule_e5f7a5454c9e_29 (xs : List Item) :
    check_e5f7a5454c9e_29 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_e5f7a5454c9e_29 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_e5f7a5454c9e_29 (List.replicate 5 .yes) = .clear := by decide
example : check_e5f7a5454c9e_29 (List.replicate 5 .unknown) = .pending := by decide
example : check_e5f7a5454c9e_29 (List.replicate 4 .no) = .wrongCount := by decide

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文
第二条　本条例适用于本省行政区域内物业管理活动及其监督管理。
本条例所称物业管理，是指业主通过选聘物业服务企业，由业主和物业服务企业按照物业服务合同约定，对建筑物、构筑物及配套的设施设备和相关场地进行维修、养护、管理，维护物业管理区域内的环境卫生和相关秩序的活动。
地域和事项 · 「本条例适用于本省行政区域内物业管理活动及其监督管理。」
-/
def domain_4e5abe519af4_2 : Domain := ⟨"安徽省", "", "物业管理活动及其监督管理", false⟩
def check_4e5abe519af4_2 := route domain_4e5abe519af4_2
theorem rule_4e5abe519af4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4e5abe519af4_2 p c fact other = .included ↔ territory domain_4e5abe519af4_2 p c ∧
    fact domain_4e5abe519af4_2.subject = .yes ∧ (domain_4e5abe519af4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4e5abe519af4_2 p c fact other
example : check_4e5abe519af4_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_4e5abe519af4_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4e5abe519af4_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文
第二十三条　业主大会会议分为定期会议和临时会议。
业主大会定期会议应当按照业主大会议事规则的规定召开；召开业主大会会议，应当于会议召开十五日前通知全体业主，并告知物业所在地的居（村）民委员会。
有下列情形之一的，业主委员会应当及时组织召开业主大会临时会议：
（一）经百分之二十以上业主提议的；
（二）发生重大或者紧急事件需要及时处理的；
（三）业主大会议事规则或者管理规约规定的其他情形。
业主委员会未按照上述规定及时组织召开业主大会临时会议的，街道办事处（乡镇人民政府）应当督促或者组织召开业主大会临时会议。
列举情形之一 · 「有下列情形之一的，业主委员会应当及时组织召开业主大会临时会议：」
-/
def check_4e5abe519af4_23 := review .alternative 3
theorem rule_4e5abe519af4_23 (xs : List Item) :
    check_4e5abe519af4_23 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_4e5abe519af4_23 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_4e5abe519af4_23 (List.replicate 3 .no) = .clear := by decide
example : check_4e5abe519af4_23 (List.replicate 3 .unknown) = .pending := by decide
example : check_4e5abe519af4_23 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文
第三十一条　业主委员会成员的任职条件、职务终止和职务罢免，依照法律和国家有关规定执行。
业主委员会及其成员不得有下列行为：
（一）挪用、侵占、擅自使用业主共有财产；
（二）虚增、截留由业主支付的建筑物及其附属设施的维修、检测等费用；
（三）索取、收受建设单位、物业服务企业或者利害关系人的不正当利益；
（四）明示、暗示物业服务企业减免业主委员会成员的物业费；
（五）泄露业主信息或者将业主信息用于与物业管理无关的活动；
（六）转移、隐匿、篡改、毁弃或者拖延提供物业管理有关文件、资料；
（七）擅自使用业主大会、业主委员会印章；
（八）拒不执行业主共同决定的事项；
（九）违反法律法规规定或者侵害业主合法权益的其他行为。
有前款行为的，业主、利害关系人有权向有关部门举报，有关部门应当依法处理。
分项禁止 · 「业主委员会及其成员不得有下列行为：」
-/
def check_4e5abe519af4_31 := review .prohibition 9
theorem rule_4e5abe519af4_31 (xs : List Item) :
    check_4e5abe519af4_31 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_4e5abe519af4_31 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_4e5abe519af4_31 (List.replicate 9 .no) = .clear := by decide
example : check_4e5abe519af4_31 (List.replicate 9 .unknown) = .pending := by decide
example : check_4e5abe519af4_31 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文
第四十八条　物业服务用房的配置应当符合下列规定：
（一）物业管理区域物业总建筑面积五万平方米以下的，按照不少于建筑面积一百五十平方米配置；
（二）物业管理区域物业总建筑面积二十五万平方米以下的，按照物业总建筑面积千分之三配置；总建筑面积超过二十五万平方米的，超过部分按千分之一的标准配置；
（三）物业服务用房应当在地面以上，相对集中，便于开展物业服务活动，并且具备采光、通风、水、电、通信等正常使用功能和具有独立的通道。
物业服务用房包括物业服务办公用房、业主委员会办公用房等，其中，用于业主委员会议事活动用房的，应当按照配置物业服务用房的比例合理确定，一般按照建筑面积二十至四十平方米配置。
物业服务用房不得计入公摊面积，所有权属于全体业主。建设单位移交物业服务用房，不得收取任何费用，并提交登记证明。
未经业主大会同意，不得改变物业服务用房的用途。
集中建设的保障性住房、拆迁安置住房应当按照不低于总建筑面积千分之三增加配置物业服务经营性用房，收益用于弥补物业费不足。
分项义务 · 「物业服务用房的配置应当符合下列规定：」
-/
def check_4e5abe519af4_48 := review .obligation 3
theorem rule_4e5abe519af4_48 (xs : List Item) :
    check_4e5abe519af4_48 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_4e5abe519af4_48 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_4e5abe519af4_48 (List.replicate 3 .yes) = .clear := by decide
example : check_4e5abe519af4_48 (List.replicate 3 .unknown) = .pending := by decide
example : check_4e5abe519af4_48 (List.replicate 2 .no) = .wrongCount := by decide

/- 《安徽省特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b60efb74000c3
原文
第十九条　开锁业经营者，应当遵守下列规定：
（一）到公安机关留存身份证件、开锁工具的相关信息；
（二）承接开锁业务的，应当要求委托人提供相关身份证明等，确认委托人拥有被锁物品的所有权或者使用权，不能确认的不得承接；
（三）现场开锁时，应当填写开锁服务记录单，由委托开锁人、开锁技术人员分别签名、注明联系方式，并留存备查；
（四）未经公安机关同意，不得进行开锁技术培训或者传授开锁技术；
（五）不得出售、出借专用开锁工具。
分项义务 · 「开锁业经营者，应当遵守下列规定：」
-/
def check_87282fd196db_19 := review .obligation 5
theorem rule_87282fd196db_19 (xs : List Item) :
    check_87282fd196db_19 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_87282fd196db_19 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_87282fd196db_19 (List.replicate 5 .yes) = .clear := by decide
example : check_87282fd196db_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_87282fd196db_19 (List.replicate 4 .no) = .wrongCount := by decide

/- 《安徽省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941afe47786812
原文
第二条　本条例适用于本省行政区域内保护和改善环境、防治污染和其他公害，以及相关监督管理活动。
地域和事项 · 「本条例适用于本省行政区域内保护和改善环境、防治污染和其他公害，以及相关监督管理活动。」
-/
def domain_9818ce7a0287_2 : Domain := ⟨"安徽省", "", "保护和改善环境、防治污染和其他公害，以及相关监督管理活动", false⟩
def check_9818ce7a0287_2 := route domain_9818ce7a0287_2
theorem rule_9818ce7a0287_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9818ce7a0287_2 p c fact other = .included ↔ territory domain_9818ce7a0287_2 p c ∧
    fact domain_9818ce7a0287_2.subject = .yes ∧ (domain_9818ce7a0287_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9818ce7a0287_2 p c fact other
example : check_9818ce7a0287_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_9818ce7a0287_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9818ce7a0287_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941afe47786812
原文
第三十六条　有下列情形之一的，县级以上人民政府生态环境主管部门经本级人民政府同意，可以与相关污染物排污单位签订污染防治协议：
（一）根据环境治理要求，对排污单位提出严于国家和省有关标准，以及排污许可证规定的排放要求的；
（二）排污单位根据技术改进和污染防治水平，主动提出削减排放要求的。
排污单位按照污染防治协议，实现约定的污染物减排目标的，人民政府应当依法采取财政、税收、价格、政府采购、信用评价等方面的政策和措施予以鼓励和支持。
列举情形之一 · 「有下列情形之一的，县级以上人民政府生态环境主管部门经本级人民政府同意，可以与相关污染物排污单位签订污染防治协议：」
-/
def check_9818ce7a0287_36 := review .alternative 2
theorem rule_9818ce7a0287_36 (xs : List Item) :
    check_9818ce7a0287_36 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_9818ce7a0287_36 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_9818ce7a0287_36 (List.replicate 2 .no) = .clear := by decide
example : check_9818ce7a0287_36 (List.replicate 2 .unknown) = .pending := by decide
example : check_9818ce7a0287_36 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《安徽省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941afe47786812
原文
第四十八条　从事餐饮服务业的经营活动，不得有下列行为：
（一）未经处理直接排放、倾倒废弃油脂和含油废物；
（二）在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目；
（三）在当地人民政府禁止的区域内露天烧烤食品或者为露天烧烤食品提供场所。
已建成的餐饮服务业的项目，应当采取治理污染的措施，防止对附近居民的正常生活环境造成污染。
分项禁止 · 「从事餐饮服务业的经营活动，不得有下列行为：」
-/
def check_9818ce7a0287_48 := review .prohibition 3
theorem rule_9818ce7a0287_48 (xs : List Item) :
    check_9818ce7a0287_48 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_9818ce7a0287_48 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_9818ce7a0287_48 (List.replicate 3 .no) = .clear := by decide
example : check_9818ce7a0287_48 (List.replicate 3 .unknown) = .pending := by decide
example : check_9818ce7a0287_48 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《安徽省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc60ac8b306b3
原文
第二条　本条例适用于本省行政区域内生活垃圾分类、投放、收集、运输、处理及其监督管理活动。
本条例所称生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的废弃物。
地域和事项 · 「本条例适用于本省行政区域内生活垃圾分类、投放、收集、运输、处理及其监督管理活动。」
-/
def domain_10eb88f5813f_2 : Domain := ⟨"安徽省", "", "生活垃圾分类、投放、收集、运输、处理及其监督管理活动", false⟩
def check_10eb88f5813f_2 := route domain_10eb88f5813f_2
theorem rule_10eb88f5813f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_10eb88f5813f_2 p c fact other = .included ↔ territory domain_10eb88f5813f_2 p c ∧
    fact domain_10eb88f5813f_2.subject = .yes ∧ (domain_10eb88f5813f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_10eb88f5813f_2 p c fact other
example : check_10eb88f5813f_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_10eb88f5813f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_10eb88f5813f_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9e8e418d1
原文
第二条　本条例适用于本省行政区域内电力设施和电能保护活动。
地域和事项 · 「本条例适用于本省行政区域内电力设施和电能保护活动。」
-/
def domain_d623e5a040e0_2 : Domain := ⟨"安徽省", "", "电力设施和电能保护活动", false⟩
def check_d623e5a040e0_2 := route domain_d623e5a040e0_2
theorem rule_d623e5a040e0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d623e5a040e0_2 p c fact other = .included ↔ territory domain_d623e5a040e0_2 p c ∧
    fact domain_d623e5a040e0_2.subject = .yes ∧ (domain_d623e5a040e0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d623e5a040e0_2 p c fact other
example : check_d623e5a040e0_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_d623e5a040e0_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d623e5a040e0_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9e8e418d1
原文
第十条　任何单位和个人不得实施下列危害电力设施的行为：
（一）移动、损坏发电厂、变电站的生产和安全设施、器材、标志；
（二）损坏、堵塞发电设施附属的输油、输水、供热、排灰、送汽等管道；
（三）损坏、封堵发电厂、变电站的专用铁路、公路、桥梁、码头；
（四）在发电厂冷却池、输水管道、沟渠的取水口100米水域范围内游泳、炸鱼；
（五）在距35千伏及以下电力线路杆塔、拉线周围5米的区域和110千伏及以上电力线路杆塔、拉线周围10米的区域内取土、开挖、打桩、钻探或者倾倒酸、碱、盐及其他有害化学物品；
（六）截断、拆卸使用或者备用中的电力线路、变压器及其附属设施；
（七）擅自攀登电力杆塔或者在电力杆塔上架设通信线、广播线、电视接收线，安装广播喇叭；
（八）危害电力设施的其他行为。
分项禁止 · 「任何单位和个人不得实施下列危害电力设施的行为：」
-/
def check_d623e5a040e0_10 := review .prohibition 8
theorem rule_d623e5a040e0_10 (xs : List Item) :
    check_d623e5a040e0_10 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_d623e5a040e0_10 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_d623e5a040e0_10 (List.replicate 8 .no) = .clear := by decide
example : check_d623e5a040e0_10 (List.replicate 8 .unknown) = .pending := by decide
example : check_d623e5a040e0_10 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《安徽省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9e8e418d1
原文
第十三条　任何单位和个人不得实施下列危害电力设施建设的行为：
（一）非法侵占电力设施建设项目依法征收或者征用的土地；
（二）损坏、擅自涂改、移动、拔除电力设施建设的测量标桩和标记；
（三）破坏、封堵施工道路，截断施工水源或者电源。
分项禁止 · 「任何单位和个人不得实施下列危害电力设施建设的行为：」
-/
def check_d623e5a040e0_13 := review .prohibition 3
theorem rule_d623e5a040e0_13 (xs : List Item) :
    check_d623e5a040e0_13 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_d623e5a040e0_13 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_d623e5a040e0_13 (List.replicate 3 .no) = .clear := by decide
example : check_d623e5a040e0_13 (List.replicate 3 .unknown) = .pending := by decide
example : check_d623e5a040e0_13 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文
第二条　本条例适用于本省行政区域内的电动自行车生产、销售、维修、登记、通行、停放以及相关保障与管理活动。
本条例所称电动自行车，是指以车载蓄电池作为辅助能源，具有脚踏骑行能力，能实现电助动、电驱动功能的两轮自行车。
地域和事项 · 「本条例适用于本省行政区域内的电动自行车生产、销售、维修、登记、通行、停放以及相关保障与管理活动。」
-/
def domain_8b0b2a698710_2 : Domain := ⟨"安徽省", "", "的电动自行车生产、销售、维修、登记、通行、停放以及相关保障与管理活动", false⟩
def check_8b0b2a698710_2 := route domain_8b0b2a698710_2
theorem rule_8b0b2a698710_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8b0b2a698710_2 p c fact other = .included ↔ territory domain_8b0b2a698710_2 p c ∧
    fact domain_8b0b2a698710_2.subject = .yes ∧ (domain_8b0b2a698710_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8b0b2a698710_2 p c fact other
example : check_8b0b2a698710_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_8b0b2a698710_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8b0b2a698710_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省畜产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760759728f3655
原文
第二条　   本条例适用于本省行政区域内畜产品质量安全管理活动。
本条例所称畜产品，是指人工饲养并用于食用的畜禽以及未经加工或者经初加工的肉、蛋、奶等畜禽产品。
地域和事项 · 「本条例适用于本省行政区域内畜产品质量安全管理活动。」
-/
def domain_5bf7acbd44e9_2 : Domain := ⟨"安徽省", "", "畜产品质量安全管理活动", false⟩
def check_5bf7acbd44e9_2 := route domain_5bf7acbd44e9_2
theorem rule_5bf7acbd44e9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5bf7acbd44e9_2 p c fact other = .included ↔ territory domain_5bf7acbd44e9_2 p c ∧
    fact domain_5bf7acbd44e9_2.subject = .yes ∧ (domain_5bf7acbd44e9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5bf7acbd44e9_2 p c fact other
example : check_5bf7acbd44e9_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_5bf7acbd44e9_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5bf7acbd44e9_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省畜产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760759728f3655
原文
第二十四条　  畜产品经营者应当遵守下列规定：
（一）购入畜产品应当查验畜产品检疫证明、验讫标志；
（二）销售畜产品应当将检疫证明摆放在显著位置；
（三）建立畜产品购销台账，载明所经营畜产品的来源、数量和其他有关情况；
（四）接受有关行政管理部门对所经营的畜产品质量安全进行检查和检测。
分项义务 · 「畜产品经营者应当遵守下列规定：」
-/
def check_5bf7acbd44e9_24 := review .obligation 4
theorem rule_5bf7acbd44e9_24 (xs : List Item) :
    check_5bf7acbd44e9_24 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_5bf7acbd44e9_24 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_5bf7acbd44e9_24 (List.replicate 4 .yes) = .clear := by decide
example : check_5bf7acbd44e9_24 (List.replicate 4 .unknown) = .pending := by decide
example : check_5bf7acbd44e9_24 (List.replicate 3 .no) = .wrongCount := by decide

/- 《安徽省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf53950c1188
原文
第二条　本条例适用于本省行政区域内知识产权创造、运用、保护、服务、管理等活动。
本条例所称知识产权，是指权利人依法就作品、发明、实用新型、外观设计、商标、地理标志、商业秘密、集成电路布图设计、植物新品种和法律规定的其他客体享有的专有的权利。
地域和事项 · 「本条例适用于本省行政区域内知识产权创造、运用、保护、服务、管理等活动。」
-/
def domain_ba9d82092c0d_2 : Domain := ⟨"安徽省", "", "知识产权创造、运用、保护、服务、管理等活动", false⟩
def check_ba9d82092c0d_2 := route domain_ba9d82092c0d_2
theorem rule_ba9d82092c0d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ba9d82092c0d_2 p c fact other = .included ↔ territory domain_ba9d82092c0d_2 p c ∧
    fact domain_ba9d82092c0d_2.subject = .yes ∧ (domain_ba9d82092c0d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ba9d82092c0d_2 p c fact other
example : check_ba9d82092c0d_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_ba9d82092c0d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ba9d82092c0d_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c837790918
原文
第二条　本条例适用于本省行政区域内的科学技术普及活动。
本条例所称科学技术普及（以下称科普），是指采取公众易于理解、接受和参与的方式，普及科学技术知识、倡导科学方法、传播科学思想、弘扬科学精神的活动。
地域和事项 · 「本条例适用于本省行政区域内的科学技术普及活动。」
-/
def domain_253f3f6f4997_2 : Domain := ⟨"安徽省", "", "的科学技术普及活动", false⟩
def check_253f3f6f4997_2 := route domain_253f3f6f4997_2
theorem rule_253f3f6f4997_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_253f3f6f4997_2 p c fact other = .included ↔ territory domain_253f3f6f4997_2 p c ∧
    fact domain_253f3f6f4997_2.subject = .yes ∧ (domain_253f3f6f4997_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_253f3f6f4997_2 p c fact other
example : check_253f3f6f4997_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_253f3f6f4997_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_253f3f6f4997_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c837790918
原文
第十七条　科普组织和科普工作者应当履行下列义务：
（一）坚持科学精神，遵守职业道德；
（二）学习科学技术知识，提高业务水平；
（三）依法开展科普活动，传播科学知识、科学方法、科学思想；
（四）抵制和揭露伪科学、反科学行为和迷信活动；
（五）法律、法规规定的其他义务。
分项义务 · 「科普组织和科普工作者应当履行下列义务：」
-/
def check_253f3f6f4997_17 := review .obligation 5
theorem rule_253f3f6f4997_17 (xs : List Item) :
    check_253f3f6f4997_17 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_253f3f6f4997_17 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_253f3f6f4997_17 (List.replicate 5 .yes) = .clear := by decide
example : check_253f3f6f4997_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_253f3f6f4997_17 (List.replicate 4 .no) = .wrongCount := by decide

/- 《安徽省粮食作物生长期保护规定》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bda3db96d02
原文
第二条　本规定适用于本省行政区域内农民和农业生产经营组织在耕地上种植粮食作物的生长期保护及其监督管理活动。
本规定所称粮食作物，包括水稻、小麦、玉米和大豆。
本规定所称粮食作物生长期，是指粮食作物从播种到收获的自然生长周期。
地域和事项 · 「本规定适用于本省行政区域内农民和农业生产经营组织在耕地上种植粮食作物的生长期保护及其监督管理活动。」
-/
def domain_93a8f2147b5d_2 : Domain := ⟨"安徽省", "", "农民和农业生产经营组织在耕地上种植粮食作物的生长期保护及其监督管理活动", false⟩
def check_93a8f2147b5d_2 := route domain_93a8f2147b5d_2
theorem rule_93a8f2147b5d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_93a8f2147b5d_2 p c fact other = .included ↔ territory domain_93a8f2147b5d_2 p c ∧
    fact domain_93a8f2147b5d_2.subject = .yes ∧ (domain_93a8f2147b5d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_93a8f2147b5d_2 p c fact other
example : check_93a8f2147b5d_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_93a8f2147b5d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_93a8f2147b5d_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc60e3c270720
原文
第二条　本条例适用于本省行政区域内红色资源的调查认定、保护管理、传承弘扬、合作协作以及相关保障措施。
本条例所称红色资源，是指五四运动以来，中国共产党领导全国各族人民在新民主主义革命时期、社会主义革命和建设时期、改革开放和社会主义现代化建设新时期、中国特色社会主义新时代所形成的具有历史价值、纪念意义、教育意义的下列物质资源和精神资源：
（一）重要旧址、遗址、纪念设施或者场所等；
（二）重要档案、文献、手稿、声像资料和有关实物等；
（三）重大事件和重要事迹等；
（四）有代表性的文学、艺术作品等；
（五）其他具有历史价值、纪念意义、教育意义的物质资源和精神资源。
地域和事项 · 「本条例适用于本省行政区域内红色资源的调查认定、保护管理、传承弘扬、合作协作以及相关保障措施。」
-/
def domain_e62c607305a7_2 : Domain := ⟨"安徽省", "", "红色资源的调查认定、保护管理、传承弘扬、合作协作以及相关保障措施", false⟩
def check_e62c607305a7_2 := route domain_e62c607305a7_2
theorem rule_e62c607305a7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e62c607305a7_2 p c fact other = .included ↔ territory domain_e62c607305a7_2 p c ∧
    fact domain_e62c607305a7_2.subject = .yes ∧ (domain_e62c607305a7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e62c607305a7_2 p c fact other
example : check_e62c607305a7_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_e62c607305a7_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e62c607305a7_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc60e3c270720
原文
第二十一条　保护责任人应当履行下列责任：
（一）开展保养、维护和修缮、修复；
（二）采取日常巡查、防火、防盗、防损坏等安全措施；
（三）发现重大险情或者隐患，立即向有关部门或者所在地乡镇人民政府、街道办事处报告并采取相应抢救保护措施；
（四）配合有关部门进行监督检查。
分项义务 · 「保护责任人应当履行下列责任：」
-/
def check_e62c607305a7_21 := review .obligation 4
theorem rule_e62c607305a7_21 (xs : List Item) :
    check_e62c607305a7_21 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e62c607305a7_21 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e62c607305a7_21 (List.replicate 4 .yes) = .clear := by decide
example : check_e62c607305a7_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_e62c607305a7_21 (List.replicate 3 .no) = .wrongCount := by decide

/- 《安徽省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27d8e0250358
原文
第二条　本条例适用于本省行政区域内绿色建筑规划、建设、运行、改造、技术推广应用、引导激励及其监督管理活动。
本条例所称绿色建筑，是指在全寿命期内，节约资源、保护环境、减少污染，为人们提供健康、适用、高效的使用空间，实现人与自然和谐共生的高质量民用建筑。
地域和事项 · 「本条例适用于本省行政区域内绿色建筑规划、建设、运行、改造、技术推广应用、引导激励及其监督管理活动。」
-/
def domain_f0a440e9a47d_2 : Domain := ⟨"安徽省", "", "绿色建筑规划、建设、运行、改造、技术推广应用、引导激励及其监督管理活动", false⟩
def check_f0a440e9a47d_2 := route domain_f0a440e9a47d_2
theorem rule_f0a440e9a47d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f0a440e9a47d_2 p c fact other = .included ↔ territory domain_f0a440e9a47d_2 p c ∧
    fact domain_f0a440e9a47d_2.subject = .yes ∧ (domain_f0a440e9a47d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f0a440e9a47d_2 p c fact other
example : check_f0a440e9a47d_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_f0a440e9a47d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f0a440e9a47d_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27d8e0250358
原文
第二十二条　绿色建筑的运行维护服务应当符合下列要求：
（一）运行管理制度完备；
（二）屋顶、外墙、外门窗等建筑围护结构完好，遮阳等设施设备运行正常；
（三）通风、空调、照明、水、电气等设备系统运行正常；
（四）节电、节水指标符合国家和省的规定；
（五）绿地率和室内的温湿度、噪声、空气品质等环境指标达到绿色建筑相应标准；
（六）废气、污水、固体废弃物及其他有害物质排放和处置符合国家和省的规定。
分项义务 · 「绿色建筑的运行维护服务应当符合下列要求：」
-/
def check_f0a440e9a47d_22 := review .obligation 6
theorem rule_f0a440e9a47d_22 (xs : List Item) :
    check_f0a440e9a47d_22 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f0a440e9a47d_22 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f0a440e9a47d_22 (List.replicate 6 .yes) = .clear := by decide
example : check_f0a440e9a47d_22 (List.replicate 6 .unknown) = .pending := by decide
example : check_f0a440e9a47d_22 (List.replicate 5 .no) = .wrongCount := by decide

/- 《安徽省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180746ce30111be
原文
第二条　本条例适用于本省行政区域内老年教育及其相关活动。
本条例所称老年教育，是指以老年人为对象，为满足老年人实现终身学习、增进身心健康、参与社会发展的需求，由老年教育机构组织实施的教育活动。
本条例所称老年教育机构，是指由政府、企业事业单位、社会团体、其他社会组织或者公民个人举办的，从事老年教育活动的机构，包括各级各类老年大学、老年开放大学、老年教育学院、老年学校等。
地域和事项 · 「本条例适用于本省行政区域内老年教育及其相关活动。」
-/
def domain_43e4e6395104_2 : Domain := ⟨"安徽省", "", "老年教育及其相关活动", false⟩
def check_43e4e6395104_2 := route domain_43e4e6395104_2
theorem rule_43e4e6395104_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_43e4e6395104_2 p c fact other = .included ↔ territory domain_43e4e6395104_2 p c ∧
    fact domain_43e4e6395104_2.subject = .yes ∧ (domain_43e4e6395104_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_43e4e6395104_2 p c fact other
example : check_43e4e6395104_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_43e4e6395104_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_43e4e6395104_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180746ce30111be
原文
第十五条　设立老年教育机构应当具备下列条件：
（一）有组织机构和章程；
（二）有与办学相适应的教师；
（三）有符合规定标准的教学场所及设施、设备等；
（四）有相应的办学经费来源。
老年教育机构的设立、变更和终止，应当按照国家有关规定办理审核、批准、注册或者备案手续。
分项义务 · 「设立老年教育机构应当具备下列条件：」
-/
def check_43e4e6395104_15 := review .obligation 4
theorem rule_43e4e6395104_15 (xs : List Item) :
    check_43e4e6395104_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_43e4e6395104_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_43e4e6395104_15 (List.replicate 4 .yes) = .clear := by decide
example : check_43e4e6395104_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_43e4e6395104_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《安徽省自建房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01856099b6b07071
原文
第二条　本条例适用于本省行政区域内自建房屋的安全使用及其监督管理活动。
本条例所称自建房屋是指自然人自行组织建设的房屋。
地域和事项 · 「本条例适用于本省行政区域内自建房屋的安全使用及其监督管理活动。」
-/
def domain_79468768a60d_2 : Domain := ⟨"安徽省", "", "自建房屋的安全使用及其监督管理活动", false⟩
def check_79468768a60d_2 := route domain_79468768a60d_2
theorem rule_79468768a60d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_79468768a60d_2 p c fact other = .included ↔ territory domain_79468768a60d_2 p c ∧
    fact domain_79468768a60d_2.subject = .yes ∧ (domain_79468768a60d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_79468768a60d_2 p c fact other
example : check_79468768a60d_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_79468768a60d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_79468768a60d_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省自建房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01856099b6b07071
原文
第九条　自建房屋所有权人、使用人、管理人不得实施下列危害自建房屋安全的行为：
（一）擅自拆除、变动房屋基础、梁、柱、楼板、内外墙等建筑主体或者承重结构的；
（二）超过原设计标准增加房屋使用荷载的；
（三）将自建房屋基本单元分割，增设或者扩大卫生间、厨房、阳台，对他人房屋安全使用造成影响的；
（四）擅自改变房屋使用功能、用途，影响自建房屋使用安全的；
（五）违法搭盖建筑物和构筑物、挖掘自建房屋地下空间的；
（六）在承重墙体、梁柱构件和楼面、楼梯结构层凿槽、钻孔，危害结构安全和耐久性的；
（七）其他危害自建房屋安全的行为。
分项禁止 · 「自建房屋所有权人、使用人、管理人不得实施下列危害自建房屋安全的行为：」
-/
def check_79468768a60d_9 := review .prohibition 7
theorem rule_79468768a60d_9 (xs : List Item) :
    check_79468768a60d_9 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_79468768a60d_9 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_79468768a60d_9 (List.replicate 7 .no) = .clear := by decide
example : check_79468768a60d_9 (List.replicate 7 .unknown) = .pending := by decide
example : check_79468768a60d_9 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《安徽省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51e50dca7018
原文
第三条　本条例适用于本省行政区域内自然保护区的建设和管理活动。
地域和事项 · 「本条例适用于本省行政区域内自然保护区的建设和管理活动。」
-/
def domain_49216ee8e179_3 : Domain := ⟨"安徽省", "", "自然保护区的建设和管理活动", false⟩
def check_49216ee8e179_3 := route domain_49216ee8e179_3
theorem rule_49216ee8e179_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_49216ee8e179_3 p c fact other = .included ↔ territory domain_49216ee8e179_3 p c ∧
    fact domain_49216ee8e179_3.subject = .yes ∧ (domain_49216ee8e179_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_49216ee8e179_3 p c fact other
example : check_49216ee8e179_3 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_49216ee8e179_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_49216ee8e179_3 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180746099a80f3e
原文
第二条　本条例适用于本省行政区域内节约用水及其管理活动。
地域和事项 · 「本条例适用于本省行政区域内节约用水及其管理活动。」
-/
def domain_bbd6fd231906_2 : Domain := ⟨"安徽省", "", "节约用水及其管理活动", false⟩
def check_bbd6fd231906_2 := route domain_bbd6fd231906_2
theorem rule_bbd6fd231906_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bbd6fd231906_2 p c fact other = .included ↔ territory domain_bbd6fd231906_2 p c ∧
    fact domain_bbd6fd231906_2.subject = .yes ∧ (domain_bbd6fd231906_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bbd6fd231906_2 p c fact other
example : check_bbd6fd231906_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_bbd6fd231906_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bbd6fd231906_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180746099a80f3e
原文
第十六条　建设项目有下列情形之一的，县级以上人民政府水行政主管部门对其取水申请不予审批：
（一）不符合国家产业政策或者列入国家产业结构调整目录淘汰类的；
（二）产品不符合行业用水定额标准的；
（三）城市公共供水管网能够满足用水需要却通过自备取水设施取用地下水的；
（四）地下水严重超采地区取用地下水的；
（五）法律、法规规定的其他情形。
对取用水总量已经达到或者超出控制指标的地区，县级以上人民政府水行政主管部门应当暂停审批其建设项目新增取水申请；对取用水总量接近控制指标的地区以及排污量超出水功能区限排总量的地区，应当限制审批其建设项目新增取水申请。
列举情形之一 · 「建设项目有下列情形之一的，县级以上人民政府水行政主管部门对其取水申请不予审批：」
-/
def check_bbd6fd231906_16 := review .alternative 5
theorem rule_bbd6fd231906_16 (xs : List Item) :
    check_bbd6fd231906_16 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_bbd6fd231906_16 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_bbd6fd231906_16 (List.replicate 5 .no) = .clear := by decide
example : check_bbd6fd231906_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_bbd6fd231906_16 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《安徽省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744c32d8c408ba
原文
第二条　本条例适用于本省行政区域内的节能管理、能源使用和节能技术的开发、推广、利用等活动。
地域和事项 · 「本条例适用于本省行政区域内的节能管理、能源使用和节能技术的开发、推广、利用等活动。」
-/
def domain_2b082d3eb167_2 : Domain := ⟨"安徽省", "", "的节能管理、能源使用和节能技术的开发、推广、利用等活动", false⟩
def check_2b082d3eb167_2 := route domain_2b082d3eb167_2
theorem rule_2b082d3eb167_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2b082d3eb167_2 p c fact other = .included ↔ territory domain_2b082d3eb167_2 p c ∧
    fact domain_2b082d3eb167_2.subject = .yes ∧ (domain_2b082d3eb167_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2b082d3eb167_2 p c fact other
example : check_2b082d3eb167_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_2b082d3eb167_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2b082d3eb167_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843dbfceb63008
原文
第四条　街道人大工委依法履行下列职责：
（一）宣传贯彻宪法、法律、法规和县级以上人民代表大会及其常务委员会的决议、决定；
（二）联系街道辖区内的人民代表大会代表，反映代表的建议、批评和意见，协助代表提出议案、建议，帮助解决代表在执行代表职务中遇到的困难和问题；
（三）组织代表联系选民和人民群众，依法参与化解矛盾纠纷，常态化开展代表为人民群众办实事活动；加强代表联络站、基层联系点等代表履职平台建设，充分发挥代表履职平台的功能作用；
（四）组织代表围绕经济社会发展、涉及人民群众切身利益事项和社会普遍关注的问题开展视察和专题调研；
（五）组织代表向原选区选民报告履职情况，协助常务委员会建立代表履职档案；
（六）根据常务委员会安排，组织代表听取街道办事处和县、不设区的市、市辖区派驻街道工作机构（以下简称有关工作机构）专项工作报告，对街道办事处和有关工作机构的工作依法进行监督；
（七）根据常务委员会安排，组织代表参加对法律、法规实施情况的执法检查；
（八）根据常务委员会安排，依法办理街道辖区内的县、不设区的市、市辖区人民代表大会代表的选举、罢免、补选等有关工作；
（九）根据常务委员会安排，对列入常务委员会会议审议的有关议题，开展调查研究，提出意见和建议；
（十）协助开展议事协商，指导街道人民群众有序参与民主管理；
（十一）法律、法规规定的其他职责。
分项义务 · 「街道人大工委依法履行下列职责：」
-/
def check_ec58fb61238f_4 := review .obligation 11
theorem rule_ec58fb61238f_4 (xs : List Item) :
    check_ec58fb61238f_4 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_ec58fb61238f_4 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_ec58fb61238f_4 (List.replicate 11 .yes) = .clear := by decide
example : check_ec58fb61238f_4 (List.replicate 11 .unknown) = .pending := by decide
example : check_ec58fb61238f_4 (List.replicate 10 .no) = .wrongCount := by decide

/- 《安徽省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5be6124d5
原文
第二条　本条例适用于本省行政区域内的财政监督活动。
本条例所称财政监督，是指县级以上人民政府财政部门（以下简称财政部门）依法对单位和个人(以下简称监督对象)涉及财政、财务、会计事项实施的监督检查和处理活动。
地域和事项 · 「本条例适用于本省行政区域内的财政监督活动。」
-/
def domain_76ddd516d4d6_2 : Domain := ⟨"安徽省", "", "的财政监督活动", false⟩
def check_76ddd516d4d6_2 := route domain_76ddd516d4d6_2
theorem rule_76ddd516d4d6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_76ddd516d4d6_2 p c fact other = .included ↔ territory domain_76ddd516d4d6_2 p c ∧
    fact domain_76ddd516d4d6_2.subject = .yes ∧ (domain_76ddd516d4d6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_76ddd516d4d6_2 p c fact other
example : check_76ddd516d4d6_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_76ddd516d4d6_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_76ddd516d4d6_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c777f76b0e5f
原文
第二条　本条例适用于本省行政区域内产品质量、工程质量和服务质量的基础支撑、创新驱动、品牌引领、保障服务等促进活动。
地域和事项 · 「本条例适用于本省行政区域内产品质量、工程质量和服务质量的基础支撑、创新驱动、品牌引领、保障服务等促进活动。」
-/
def domain_9caecd392556_2 : Domain := ⟨"安徽省", "", "产品质量、工程质量和服务质量的基础支撑、创新驱动、品牌引领、保障服务等促进活动", false⟩
def check_9caecd392556_2 := route domain_9caecd392556_2
theorem rule_9caecd392556_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9caecd392556_2 p c fact other = .included ↔ territory domain_9caecd392556_2 p c ∧
    fact domain_9caecd392556_2.subject = .yes ∧ (domain_9caecd392556_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9caecd392556_2 p c fact other
example : check_9caecd392556_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_9caecd392556_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9caecd392556_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文
第十六条　客运经营者不得有下列行为：
（一）采取欺骗手段招揽旅客或者强迫旅客乘车；
（二）中途甩客、敲诈旅客或者将旅客移交他人运输；
（三）擅自更换客运车辆；
（四）阻碍其他经营者的正常经营活动；
（五）其他侵害旅客合法权益的行为。
因客运车辆损毁、无法正常行驶，更换客运车辆或者将旅客移交他人运输的，客运经营者不得重复收费。
分项禁止 · 「客运经营者不得有下列行为：」
-/
def check_36842c2a0965_16 := review .prohibition 5
theorem rule_36842c2a0965_16 (xs : List Item) :
    check_36842c2a0965_16 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_36842c2a0965_16 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_36842c2a0965_16 (List.replicate 5 .no) = .clear := by decide
example : check_36842c2a0965_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_36842c2a0965_16 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文
第二十一条　从事出租汽车客运经营的车辆，应当具备下列条件：
（一）符合国家营运车辆标准并经检测合格；
（二）安装出租汽车顶灯、空车标志和经检定合格的出租汽车里程计价表；
（三）喷涂出租汽车客运标志；
（四）法律、法规规定的其他条件。
经检定合格的出租汽车里程计价表不得擅自更改。
分项义务 · 「从事出租汽车客运经营的车辆，应当具备下列条件：」
-/
def check_36842c2a0965_21 := review .obligation 4
theorem rule_36842c2a0965_21 (xs : List Item) :
    check_36842c2a0965_21 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_36842c2a0965_21 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_36842c2a0965_21 (List.replicate 4 .yes) = .clear := by decide
example : check_36842c2a0965_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_36842c2a0965_21 (List.replicate 3 .no) = .wrongCount := by decide

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文
第二十二条　从事出租汽车客运经营的驾驶员，应当符合下列条件：
（一）取得相应的机动车驾驶证；
（二）有三年以上驾龄且无交通肇事犯罪、危险驾驶犯罪、暴力犯罪记录，无吸毒记录，无饮酒后驾驶记录，最近连续三个记分周期内没有记满十二分记录；
（三）通过所在地设区的市人民政府交通运输主管部门组织的考试。
出租汽车驾驶员客运资格考试按照国家有关规定执行，考试范围、标准等具体办法由省人民政府交通运输主管部门制定。
分项义务 · 「从事出租汽车客运经营的驾驶员，应当符合下列条件：」
-/
def check_36842c2a0965_22 := review .obligation 3
theorem rule_36842c2a0965_22 (xs : List Item) :
    check_36842c2a0965_22 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_36842c2a0965_22 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_36842c2a0965_22 (List.replicate 3 .yes) = .clear := by decide
example : check_36842c2a0965_22 (List.replicate 3 .unknown) = .pending := by decide
example : check_36842c2a0965_22 (List.replicate 2 .no) = .wrongCount := by decide

/- 《安徽省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecef5cf160d66
原文
第二条　本条例适用于本省行政区域内的邮政业规划、建设、服务与监督管理等相关活动。
本条例所称邮政普遍服务，是指按照国家规定的业务范围、服务标准，以合理的资费标准，为所有用户持续提供的邮政服务。
本条例所称邮政特殊服务，是指邮政企业按照国家规定办理机要通信、国家规定报刊的发行，以及义务兵平常信函、盲人读物和革命烈士遗物的免费寄递等业务。
地域和事项 · 「本条例适用于本省行政区域内的邮政业规划、建设、服务与监督管理等相关活动。」
-/
def domain_38ca8aab94c8_2 : Domain := ⟨"安徽省", "", "的邮政业规划、建设、服务与监督管理等相关活动", false⟩
def check_38ca8aab94c8_2 := route domain_38ca8aab94c8_2
theorem rule_38ca8aab94c8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_38ca8aab94c8_2 p c fact other = .included ↔ territory domain_38ca8aab94c8_2 p c ∧
    fact domain_38ca8aab94c8_2.subject = .yes ∧ (domain_38ca8aab94c8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_38ca8aab94c8_2 p c fact other
example : check_38ca8aab94c8_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_38ca8aab94c8_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_38ca8aab94c8_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文
第二条　本条例适用于本省行政区域内铁路安全管理活动。
本条例所称铁路，包括国家铁路和地方铁路。
地域和事项 · 「本条例适用于本省行政区域内铁路安全管理活动。」
-/
def domain_312269b9ddcc_2 : Domain := ⟨"安徽省", "", "铁路安全管理活动", false⟩
def check_312269b9ddcc_2 := route domain_312269b9ddcc_2
theorem rule_312269b9ddcc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_312269b9ddcc_2 p c fact other = .included ↔ territory domain_312269b9ddcc_2 p c ∧
    fact domain_312269b9ddcc_2.subject = .yes ∧ (domain_312269b9ddcc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_312269b9ddcc_2 p c fact other
example : check_312269b9ddcc_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_312269b9ddcc_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_312269b9ddcc_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文
第二条　本省行政区域内的企业、个体经济组织、民办非企业单位等组织（以下简称用人单位）与职工一方就劳动关系有关事项进行集体协商，订立、履行、变更、解除和终止集体合同，适用本条例。
地域和事项 · 「本省行政区域内的企业、个体经济组织、民办非企业单位等组织（以下简称用人单位）与职工一方就劳动关系有关事项进行集体协商，订立、履行、变更、解除和终止集体合同，适用本条例。」
-/
def domain_cd8f31594cfb_2 : Domain := ⟨"安徽省", "", "的企业、个体经济组织、民办非企业单位等组织（以下简称用人单位）与职工一方就劳动关系有关事项进行集体协商，订立、履行、变更、解除和终止集体合同", false⟩
def check_cd8f31594cfb_2 := route domain_cd8f31594cfb_2
theorem rule_cd8f31594cfb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cd8f31594cfb_2 p c fact other = .included ↔ territory domain_cd8f31594cfb_2 p c ∧
    fact domain_cd8f31594cfb_2.subject = .yes ∧ (domain_cd8f31594cfb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cd8f31594cfb_2 p c fact other
example : check_cd8f31594cfb_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_cd8f31594cfb_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cd8f31594cfb_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文
第十三条　协商代表应当真实反映本方意愿，维护本方合法权益，履行下列职责：
（一）收集与集体协商有关的情况和资料，参加协商；
（二）征求本方意见，通报协商情况；
（三）参与协商争议的处理，监督集体合同的履行；
（四）其他应当履行的职责。
协商代表履行职责的期限，由被代表方确定；订立集体合同的，其履行职责的期限至集体合同期满为止。
协商代表不履行、不胜任职责，或者因工作变动等原因不能履行职责的，应当按照其产生程序予以撤换、调整。
分项义务 · 「协商代表应当真实反映本方意愿，维护本方合法权益，履行下列职责：」
-/
def check_cd8f31594cfb_13 := review .obligation 4
theorem rule_cd8f31594cfb_13 (xs : List Item) :
    check_cd8f31594cfb_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_cd8f31594cfb_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_cd8f31594cfb_13 (List.replicate 4 .yes) = .clear := by decide
example : check_cd8f31594cfb_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_cd8f31594cfb_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文
第十九条　用人单位与职工一方订立集体合同，应当包括下列内容：
（一）劳动报酬；
（二）劳动定额标准；
（三）工作时间和休息休假；
（四）劳动合同管理；
（五）劳动保护、劳动条件和职业危害防护；
（六）保险和福利；
（七）女职工和未成年工特殊保护；
（八）职工文化生活和职业技能培训；
（九）裁减人员的条件、程序和补偿标准；
（十）特殊情形下的职工权益保护；
（十一）劳动纪律和考核、奖惩制度；
（十二）集体合同期限；
（十三）变更或者解除集体合同的程序；
（十四）履行集体合同发生争议时的协商处理办法；
（十五）违反集体合同的责任；
（十六）双方认为应当协商的其他内容。
分项义务 · 「用人单位与职工一方订立集体合同，应当包括下列内容：」
-/
def check_cd8f31594cfb_19 := review .obligation 16
theorem rule_cd8f31594cfb_19 (xs : List Item) :
    check_cd8f31594cfb_19 xs = .unmet ↔ xs.length = 16 ∧ Item.no ∈ xs :=
  finding_iff .obligation 16 xs
example : check_cd8f31594cfb_19 (.no :: List.replicate 15 .unknown) = .unmet := by decide
example : check_cd8f31594cfb_19 (List.replicate 16 .yes) = .clear := by decide
example : check_cd8f31594cfb_19 (List.replicate 16 .unknown) = .pending := by decide
example : check_cd8f31594cfb_19 (List.replicate 15 .no) = .wrongCount := by decide

/- 《安徽省非煤矿山管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ce3c069c
原文
第七条　非煤矿山项目建设，应当具备下列条件：
（一）符合非煤矿山发展规划和行业准入条件；
（二）符合国家和省相关宏观调控政策；
（三）取得矿产资源管理、规划选址、项目用地、环境影响评价、安全评价等方面的批复；
（四）对项目所在地的公众利益不产生重大不利影响；
（五）法律、法规规定的其他条件。
开发国家保护性开采的特定矿种的，还应当符合国家有关特别规定。
分项义务 · 「非煤矿山项目建设，应当具备下列条件：」
-/
def check_9a6a6185dab3_7 := review .obligation 5
theorem rule_9a6a6185dab3_7 (xs : List Item) :
    check_9a6a6185dab3_7 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_9a6a6185dab3_7 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_9a6a6185dab3_7 (List.replicate 5 .yes) = .clear := by decide
example : check_9a6a6185dab3_7 (List.replicate 5 .unknown) = .pending := by decide
example : check_9a6a6185dab3_7 (List.replicate 4 .no) = .wrongCount := by decide

/- 《安徽省非煤矿山管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ce3c069c
原文
第十三条　非煤矿山建设工程的设计文件应当符合矿山安全规程和行业技术规范，并报送项目核准或者备案机关审查。
有下列情形之一的，应当变更设计文件，报送原审查机关重新审查：
（一）矿区范围发生变化的；
（二）地质条件或者建设条件发生重大变化的；
（三）采矿方法和主要生产系统发生重大变化的。
非煤矿山建设工程应当按照审查通过的设计文件组织施工。
列举情形之一 · 「有下列情形之一的，应当变更设计文件，报送原审查机关重新审查：」
-/
def check_9a6a6185dab3_13 := review .alternative 3
theorem rule_9a6a6185dab3_13 (xs : List Item) :
    check_9a6a6185dab3_13 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_9a6a6185dab3_13 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_9a6a6185dab3_13 (List.replicate 3 .no) = .clear := by decide
example : check_9a6a6185dab3_13 (List.replicate 3 .unknown) = .pending := by decide
example : check_9a6a6185dab3_13 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《安徽省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8ba2617a5
原文
第二条　本条例适用于本省行政区域内非物质文化遗产的保护、传承等活动。
地域和事项 · 「本条例适用于本省行政区域内非物质文化遗产的保护、传承等活动。」
-/
def domain_68013b865e6c_2 : Domain := ⟨"安徽省", "", "非物质文化遗产的保护、传承等活动", false⟩
def check_68013b865e6c_2 := route domain_68013b865e6c_2
theorem rule_68013b865e6c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_68013b865e6c_2 p c fact other = .included ↔ territory domain_68013b865e6c_2 p c ∧
    fact domain_68013b865e6c_2.subject = .yes ∧ (domain_68013b865e6c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_68013b865e6c_2 p c fact other
example : check_68013b865e6c_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_68013b865e6c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_68013b865e6c_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8ba2617a5
原文
第十四条　保护单位应当履行下列职责：
（一）制定并实施该项目保护计划，向本级人民政府文化主管部门定期报告代表性项目保护情况；
（二）培养该项目传承人；
（三）收集、保管该项目的实物、资料，并登记、整理、建档；
（四）保护相关的文化场所；
（五）开展该项目的展示、展演活动；
（六）依法履行的其他职责。
分项义务 · 「保护单位应当履行下列职责：」
-/
def check_68013b865e6c_14 := review .obligation 6
theorem rule_68013b865e6c_14 (xs : List Item) :
    check_68013b865e6c_14 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_68013b865e6c_14 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_68013b865e6c_14 (List.replicate 6 .yes) = .clear := by decide
example : check_68013b865e6c_14 (List.replicate 6 .unknown) = .pending := by decide
example : check_68013b865e6c_14 (List.replicate 5 .no) = .wrongCount := by decide

end LocalLaw.Supplement
