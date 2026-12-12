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

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文
第二条　本市行政区域内的优化营商环境工作，适用本条例。
地域和事项 · 「本市行政区域内的优化营商环境工作，适用本条例。」
-/
def domain_6933ba02e798_2 : Domain := ⟨"江苏省", "盐城市", "的优化营商环境工作", false⟩
def check_6933ba02e798_2 := route domain_6933ba02e798_2
theorem rule_6933ba02e798_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6933ba02e798_2 p c fact other = .included ↔ territory domain_6933ba02e798_2 p c ∧
    fact domain_6933ba02e798_2.subject = .yes ∧ (domain_6933ba02e798_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6933ba02e798_2 p c fact other
example : check_6933ba02e798_2 "江苏省" "盐城市" (fun _ => .yes) .no = .included := by decide
example : check_6933ba02e798_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6933ba02e798_2 "江苏省" "盐城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文
第十二条　商业银行等金融机构在提供金融服务中不得实施下列行为：
（一）违规收费；
（二）在授信中对民营企业、中小微企业设置歧视性规定、限制性门槛；
（三）在授信中强制搭售产品；
（四）强制约定将企业的部分贷款转为存款；
（五）以存款作为审批和发放贷款的前提条件；
（六）在经营主体提供符合要求的贷款担保措施外，强制要求提供附加担保；
（七）设置其他不合理的限制条件。
分项禁止 · 「商业银行等金融机构在提供金融服务中不得实施下列行为：」
-/
def check_6933ba02e798_12 := review .prohibition 7
theorem rule_6933ba02e798_12 (xs : List Item) :
    check_6933ba02e798_12 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_6933ba02e798_12 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_6933ba02e798_12 (List.replicate 7 .no) = .clear := by decide
example : check_6933ba02e798_12 (List.replicate 7 .unknown) = .pending := by decide
example : check_6933ba02e798_12 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文
第五十条　依法保护经营主体及其经营者人身权利、财产权利以及经营自主权等合法权益。任何单位和个人不得实施下列行为：
（一）干预应当由经营主体依法自主决策的定价、内部治理、经营模式等事项；
（二）非法向经营主体实施任何形式的收费和摊派行为；
（三）非法实施行政强制措施或者侵犯经营主体及其经营者合法权益的其他行为；
（四）捏造或者歪曲事实，造谣诽谤，损害经营主体的名誉；
（五）法律、法规禁止的其他行为。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_6933ba02e798_50 := review .prohibition 5
theorem rule_6933ba02e798_50 (xs : List Item) :
    check_6933ba02e798_50 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_6933ba02e798_50 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_6933ba02e798_50 (List.replicate 5 .no) = .clear := by decide
example : check_6933ba02e798_50 (List.replicate 5 .unknown) = .pending := by decide
example : check_6933ba02e798_50 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《盐城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843628dec319de
原文
第十五条　重点管理区内，禁止单位饲养犬只。
一般管理区内，单位因护卫工作需要饲养犬只的，应当配备犬笼、犬舍、围墙等封闭安全防护设施，设置明显的养犬标志，安排专人饲养和管理犬只。
单位申请养犬登记应当提供下列材料：
（一）单位登记证明；
（二）单位法定代表人或者主要负责人、犬只专门管理人的身份证明；
（三）犬只的品种、数量以及养犬必要性的说明；
（四）犬只狂犬病免疫证明；
（五）单位饲养场所、安全防护设施的证明；
（六）单位养犬安全管理制度；
（七）犬只近期正面、侧面照片；
（八）法律、法规规定的其他材料。
分项义务 · 「单位申请养犬登记应当提供下列材料：」
-/
def check_4fa7f10b09c5_15 := review .obligation 8
theorem rule_4fa7f10b09c5_15 (xs : List Item) :
    check_4fa7f10b09c5_15 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_4fa7f10b09c5_15 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_4fa7f10b09c5_15 (List.replicate 8 .yes) = .clear := by decide
example : check_4fa7f10b09c5_15 (List.replicate 8 .unknown) = .pending := by decide
example : check_4fa7f10b09c5_15 (List.replicate 7 .no) = .wrongCount := by decide

/- 《盐城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843628dec319de
原文
第二十二条　养犬人应当遵守下列行为规范：
（一）不得干扰他人正常生活，犬吠干扰他人时应当采取有效措施及时制止；
（二）不得危及他人人身安全；
（三）不得影响交通秩序和安全；
（四）不得影响环境卫生、破坏公共设施；
（五）中小学以及幼儿园上学放学时，不得在校园周边遛犬；
（六）不得在公共楼道、楼顶、架空层、地下车库、开放式露台等建筑物共有部分饲养犬只、遛犬；
（七）不得虐待、遗弃犬只；
（八）不得随意弃置犬只尸体；
（九）不得实施法律、法规禁止的其他行为。
分项义务 · 「养犬人应当遵守下列行为规范：」
-/
def check_4fa7f10b09c5_22 := review .obligation 9
theorem rule_4fa7f10b09c5_22 (xs : List Item) :
    check_4fa7f10b09c5_22 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_4fa7f10b09c5_22 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_4fa7f10b09c5_22 (List.replicate 9 .yes) = .clear := by decide
example : check_4fa7f10b09c5_22 (List.replicate 9 .unknown) = .pending := by decide
example : check_4fa7f10b09c5_22 (List.replicate 8 .no) = .wrongCount := by decide

/- 《盐城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843628dec319de
原文
第二十三条　携带犬只外出的，应当遵守下列规定：
（一）为犬只佩戴犬牌；
（二）由完全民事行为能力人使用长度不超过一点五米的牵引带牵引；
（三）主动避让他人，尤其是老年人、残疾人、孕妇和儿童；
（四）在电梯、楼道以及人员密集场所，采取收紧牵引带、戴犬嘴套、怀抱、装入犬袋或者犬笼等安全措施；
（五）即时清理所携犬只在公共场所产生的粪便；
（六）法律、法规的其他规定。
分项义务 · 「携带犬只外出的，应当遵守下列规定：」
-/
def check_4fa7f10b09c5_23 := review .obligation 6
theorem rule_4fa7f10b09c5_23 (xs : List Item) :
    check_4fa7f10b09c5_23 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_4fa7f10b09c5_23 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_4fa7f10b09c5_23 (List.replicate 6 .yes) = .clear := by decide
example : check_4fa7f10b09c5_23 (List.replicate 6 .unknown) = .pending := by decide
example : check_4fa7f10b09c5_23 (List.replicate 5 .no) = .wrongCount := by decide

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文
第二条　本市行政区域内养老服务及其监督管理、发展促进工作，适用本条例。
本条例所称养老服务，是指在家庭成员承担赡养、扶养义务的基础上，由政府、社会为老年人提供生活照料、健康管理、康复护理、教育培训、精神慰藉以及紧急救援等服务。
地域和事项 · 「本市行政区域内养老服务及其监督管理、发展促进工作，适用本条例。」
-/
def domain_b2f8fe3a0bd9_2 : Domain := ⟨"江苏省", "盐城市", "养老服务及其监督管理、发展促进工作", false⟩
def check_b2f8fe3a0bd9_2 := route domain_b2f8fe3a0bd9_2
theorem rule_b2f8fe3a0bd9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b2f8fe3a0bd9_2 p c fact other = .included ↔ territory domain_b2f8fe3a0bd9_2 p c ∧
    fact domain_b2f8fe3a0bd9_2.subject = .yes ∧ (domain_b2f8fe3a0bd9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b2f8fe3a0bd9_2 p c fact other
example : check_b2f8fe3a0bd9_2 "江苏省" "盐城市" (fun _ => .yes) .no = .included := by decide
example : check_b2f8fe3a0bd9_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b2f8fe3a0bd9_2 "江苏省" "盐城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《盐城市农作物秸秆综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d84da52721
原文
第二条　本条例适用于本市行政区域内秸秆综合利用及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内秸秆综合利用及其监督管理活动。」
-/
def domain_d2944538e56a_2 : Domain := ⟨"江苏省", "盐城市", "秸秆综合利用及其监督管理活动", false⟩
def check_d2944538e56a_2 := route domain_d2944538e56a_2
theorem rule_d2944538e56a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d2944538e56a_2 p c fact other = .included ↔ territory domain_d2944538e56a_2 p c ∧
    fact domain_d2944538e56a_2.subject = .yes ∧ (domain_d2944538e56a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d2944538e56a_2 p c fact other
example : check_d2944538e56a_2 "江苏省" "盐城市" (fun _ => .yes) .no = .included := by decide
example : check_d2944538e56a_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d2944538e56a_2 "江苏省" "盐城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《盐城市反食品浪费规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93d288da2ed4
原文
第二条　本规定适用于本市行政区域内反食品浪费以及相关的宣传教育、监督管理等活动。
地域和事项 · 「本规定适用于本市行政区域内反食品浪费以及相关的宣传教育、监督管理等活动。」
-/
def domain_fed31ad9f2e7_2 : Domain := ⟨"江苏省", "盐城市", "反食品浪费以及相关的宣传教育、监督管理等活动", false⟩
def check_fed31ad9f2e7_2 := route domain_fed31ad9f2e7_2
theorem rule_fed31ad9f2e7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fed31ad9f2e7_2 p c fact other = .included ↔ territory domain_fed31ad9f2e7_2 p c ∧
    fact domain_fed31ad9f2e7_2.subject = .yes ∧ (domain_fed31ad9f2e7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fed31ad9f2e7_2 p c fact other
example : check_fed31ad9f2e7_2 "江苏省" "盐城市" (fun _ => .yes) .no = .included := by decide
example : check_fed31ad9f2e7_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fed31ad9f2e7_2 "江苏省" "盐城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文
第二条　在本市行政区域内制定、修改和实施城乡规划，在规划区内进行建设活动、对建设活动实施监督管理，适用本条例。
地域和事项 · 「在本市行政区域内制定、修改和实施城乡规划，在规划区内进行建设活动、对建设活动实施监督管理，适用本条例。」
-/
def domain_28c886dec12c_2 : Domain := ⟨"江苏省", "盐城市", "制定、修改和实施城乡规划，在规划区内进行建设活动、对建设活动实施监督管理", false⟩
def check_28c886dec12c_2 := route domain_28c886dec12c_2
theorem rule_28c886dec12c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_28c886dec12c_2 p c fact other = .included ↔ territory domain_28c886dec12c_2 p c ∧
    fact domain_28c886dec12c_2.subject = .yes ∧ (domain_28c886dec12c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_28c886dec12c_2 p c fact other
example : check_28c886dec12c_2 "江苏省" "盐城市" (fun _ => .yes) .no = .included := by decide
example : check_28c886dec12c_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_28c886dec12c_2 "江苏省" "盐城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文
第二十五条　建设单位或者个人依法向市或者县（市）人民政府城乡规划主管部门申请核发建设项目选址意见书，应当提交下列材料：
（一）包含建设单位、项目性质、建设规模、选址意向等情况说明的选址申请书；
（二）批准类建设项目的项目建议书批复文件，核准类建设项目的项目申请报告或者可行性研究报告；
（三）标明拟选址位置的地形图；
（四）在成片规划建设用地范围外独立选址的建设项目或者可能对城乡规划产生重大影响的区域性基础设施项目的选址论证材料；
（五）法律、法规规定的其他材料。
建设项目选址意见书的内容，应当包括建设项目的选址位置、用地面积、建设规模和规划要求，附选址位置图。
分项义务 · 「建设单位或者个人依法向市或者县（市）人民政府城乡规划主管部门申请核发建设项目选址意见书，应当提交下列材料：」
-/
def check_28c886dec12c_25 := review .obligation 5
theorem rule_28c886dec12c_25 (xs : List Item) :
    check_28c886dec12c_25 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_28c886dec12c_25 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_28c886dec12c_25 (List.replicate 5 .yes) = .clear := by decide
example : check_28c886dec12c_25 (List.replicate 5 .unknown) = .pending := by decide
example : check_28c886dec12c_25 (List.replicate 4 .no) = .wrongCount := by decide

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文
第三十一条　申请办理建设工程规划许可证，应当提交下列材料：
（一）建设工程规划许可证申请书；
（二）使用土地的有关证明文件，原有建筑物改建、扩建的，还应当提供房屋产权证明文件；
（三）建设工程设计方案；
（四）建设工程施工图设计文件，包括拟建工程的总平面图、建筑单体的平面图、立面图、剖面图；
（五）法律、法规规定的其他材料。
分项义务 · 「申请办理建设工程规划许可证，应当提交下列材料：」
-/
def check_28c886dec12c_31 := review .obligation 5
theorem rule_28c886dec12c_31 (xs : List Item) :
    check_28c886dec12c_31 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_28c886dec12c_31 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_28c886dec12c_31 (List.replicate 5 .yes) = .clear := by decide
example : check_28c886dec12c_31 (List.replicate 5 .unknown) = .pending := by decide
example : check_28c886dec12c_31 (List.replicate 4 .no) = .wrongCount := by decide

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文
第十二条　生产经营单位分管安全生产的负责人应当履行下列职责：
（一）组织安全生产日常监督管理工作，督促落实安全生产责任制、规章制度和技术标准、操作规程；
（二）检查安全生产管理机构履行职责情况；
（三）落实安全生产投入；
（四）实施安全生产教育和培训计划；
（五）组织开展安全生产风险辨识和评估、重大危险源管理、事故隐患排查及整改、生产安全事故应急管理工作；
（六）协调解决安全生产工作中的问题；
（七）向主要负责人报告安全生产突出问题；
（八）法律、法规规定的其他安全生产职责。
生产经营单位其他负责人应当按照各自分工，在分管的业务范围内或者生产区域内履行安全生产工作职责。生产经营单位部门负责人在部门业务范围内履行安全生产工作职责。
分项义务 · 「生产经营单位分管安全生产的负责人应当履行下列职责：」
-/
def check_0919c8706069_12 := review .obligation 8
theorem rule_0919c8706069_12 (xs : List Item) :
    check_0919c8706069_12 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_0919c8706069_12 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_0919c8706069_12 (List.replicate 8 .yes) = .clear := by decide
example : check_0919c8706069_12 (List.replicate 8 .unknown) = .pending := by decide
example : check_0919c8706069_12 (List.replicate 7 .no) = .wrongCount := by decide

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文
第四十条　镇人民政府、街道办事处以及开发区、工业园区、港区等功能区的管理机构应当履行下列职责：
（一）完善安全生产责任体系，推进安全风险网格化管理；
（二）督促职能机构履行安全生产管理职责，指导村民委员会、居民委员会做好安全生产工作；
（三）监督、检查本辖区内生产经营单位的安全生产工作，根据有关规定开展安全生产行政执法；
（四）按照规定向有关负有安全生产监督管理职责的部门和上一级人民政府报告安全生产事故，并协助做好事故调查处理工作；
（五）法律、法规规定的其他职责。
分项义务 · 「镇人民政府、街道办事处以及开发区、工业园区、港区等功能区的管理机构应当履行下列职责：」
-/
def check_0919c8706069_40 := review .obligation 5
theorem rule_0919c8706069_40 (xs : List Item) :
    check_0919c8706069_40 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_0919c8706069_40 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_0919c8706069_40 (List.replicate 5 .yes) = .clear := by decide
example : check_0919c8706069_40 (List.replicate 5 .unknown) = .pending := by decide
example : check_0919c8706069_40 (List.replicate 4 .no) = .wrongCount := by decide

/- 《盐城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d8bb260cf4
原文
第二条　本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。」
-/
def domain_7cea6337b33b_2 : Domain := ⟨"江苏省", "盐城市", "扬尘污染防治及其监督管理活动", false⟩
def check_7cea6337b33b_2 := route domain_7cea6337b33b_2
theorem rule_7cea6337b33b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7cea6337b33b_2 p c fact other = .included ↔ territory domain_7cea6337b33b_2 p c ∧
    fact domain_7cea6337b33b_2.subject = .yes ∧ (domain_7cea6337b33b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7cea6337b33b_2 p c fact other
example : check_7cea6337b33b_2 "江苏省" "盐城市" (fun _ => .yes) .no = .included := by decide
example : check_7cea6337b33b_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7cea6337b33b_2 "江苏省" "盐城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《盐城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d8bb260cf4
原文
第五条　市、县（市、区）人民政府负责本行政区域的扬尘污染防治工作，履行下列职责：
（一）根据大气污染防治规划，制定扬尘污染防治专项规划，组织划定城市扬尘污染控制区域，明确城市扬尘污染控制区域的目标和措施；
（二）建立扬尘污染防治统筹协调、长效管理和资金投入保障机制；
（三）建立重污染天气监测预警机制，组织制定应急预案。
分项义务 · 「市、县（市、区）人民政府负责本行政区域的扬尘污染防治工作，履行下列职责：」
-/
def check_7cea6337b33b_5 := review .obligation 3
theorem rule_7cea6337b33b_5 (xs : List Item) :
    check_7cea6337b33b_5 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_7cea6337b33b_5 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_7cea6337b33b_5 (List.replicate 3 .yes) = .clear := by decide
example : check_7cea6337b33b_5 (List.replicate 3 .unknown) = .pending := by decide
example : check_7cea6337b33b_5 (List.replicate 2 .no) = .wrongCount := by decide

/- 《盐城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d8bb260cf4
原文
第十条　工程建设单位应当履行下列职责：
（一）承担建设工程扬尘污染防治主体责任；
（二）报批的建设项目生态环境影响报告书、生态环境影响报告表应当包括扬尘污染防治内容；
（三）将扬尘污染防治费用列入工程造价，专款专用；
（四）工程建设单位招标文件中应当要求投标人制定施工现场扬尘污染防治实施方案，列入评审内容，并且在工程承包合同中明确施工单位扬尘污染防治责任。
分项义务 · 「工程建设单位应当履行下列职责：」
-/
def check_7cea6337b33b_10 := review .obligation 4
theorem rule_7cea6337b33b_10 (xs : List Item) :
    check_7cea6337b33b_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_7cea6337b33b_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_7cea6337b33b_10 (List.replicate 4 .yes) = .clear := by decide
example : check_7cea6337b33b_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_7cea6337b33b_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《盐城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d
原文
第二条　本市行政区域内文明行为促进工作，适用本条例。
本条例所称文明行为，是指遵守宪法和法律、法规规定，符合社会主义道德要求，体现社会主义核心价值观，维护公序良俗、引领社会风尚、推动社会文明进步的行为。
地域和事项 · 「本市行政区域内文明行为促进工作，适用本条例。」
-/
def domain_cee220edd7db_2 : Domain := ⟨"江苏省", "盐城市", "文明行为促进工作", false⟩
def check_cee220edd7db_2 := route domain_cee220edd7db_2
theorem rule_cee220edd7db_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cee220edd7db_2 p c fact other = .included ↔ territory domain_cee220edd7db_2 p c ∧
    fact domain_cee220edd7db_2.subject = .yes ∧ (domain_cee220edd7db_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cee220edd7db_2 p c fact other
example : check_cee220edd7db_2 "江苏省" "盐城市" (fun _ => .yes) .no = .included := by decide
example : check_cee220edd7db_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cee220edd7db_2 "江苏省" "盐城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《盐城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d
原文
第五条　市、县（市、区）精神文明建设指导委员会统筹推进本行政区域内文明行为促进工作。
市、县（市、区）精神文明建设工作机构应当履行下列工作职责：
（一）拟定本行政区域的文明行为促进工作规划和计划；
（二）指导、协调相关部门开展文明行为促进工作；
（三）督促、检查文明行为促进工作落实情况；
（四）定期评估和通报本条例的实施情况；
（五）办理对文明行为促进工作的建议、投诉；
（六）做好其他文明行为促进工作。
有关部门、人民团体和具有管理公共事务职能的组织应当按照各自职责，共同做好文明行为促进工作。
分项义务 · 「市、县（市、区）精神文明建设工作机构应当履行下列工作职责：」
-/
def check_cee220edd7db_5 := review .obligation 6
theorem rule_cee220edd7db_5 (xs : List Item) :
    check_cee220edd7db_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_cee220edd7db_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_cee220edd7db_5 (List.replicate 6 .yes) = .clear := by decide
example : check_cee220edd7db_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_cee220edd7db_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文
第二条　本市行政区域内的残疾人保障工作，适用本条例。
地域和事项 · 「本市行政区域内的残疾人保障工作，适用本条例。」
-/
def domain_2b8fd40a3316_2 : Domain := ⟨"江苏省", "盐城市", "的残疾人保障工作", false⟩
def check_2b8fd40a3316_2 := route domain_2b8fd40a3316_2
theorem rule_2b8fd40a3316_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2b8fd40a3316_2 p c fact other = .included ↔ territory domain_2b8fd40a3316_2 p c ∧
    fact domain_2b8fd40a3316_2.subject = .yes ∧ (domain_2b8fd40a3316_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2b8fd40a3316_2 p c fact other
example : check_2b8fd40a3316_2 "江苏省" "盐城市" (fun _ => .yes) .no = .included := by decide
example : check_2b8fd40a3316_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2b8fd40a3316_2 "江苏省" "盐城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《盐城市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
原文
第二十五条　新建、改建、扩建建设工程，建设单位应当同步建设电动自行车集中停放、充电场所，配置充电设施或者预留充电设施建设条件。已建成住宅小区应当按照有关规定和标准，结合住宅小区可利用用地空间合理设置电动自行车集中停放和充电设施。学校、医院、商业区、办公楼和其他公共场所应当设置集中或者相对集中的电动自行车停放、充电区域和充电设施。
电动自行车使用人应当遵守消防安全相关法律、法规、规章等规定，不得有下列行为：
（一）在建筑物的公共门厅、共用走廊、楼梯间、疏散通道、安全出口等公共区域以及消防车通道及其两侧影响通行的区域停放电动自行车或者为其充电；
（二）违反消防安全规定，在住宅、宿舍、办公楼等室内场所存放电动自行车蓄电池或者为其充电；
（三）违反用电安全要求，私拉电线和插座为电动自行车充电；
（四）携带电动自行车或者其蓄电池进入乘客电梯和公共交通工具。
鼓励采取电梯加装电动自行车及其蓄电池智能阻止系统等措施，消除消防安全风险隐患。
分项禁止 · 「电动自行车使用人应当遵守消防安全相关法律、法规、规章等规定，不得有下列行为：」
-/
def check_95551916b0be_25 := review .prohibition 4
theorem rule_95551916b0be_25 (xs : List Item) :
    check_95551916b0be_25 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_95551916b0be_25 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_95551916b0be_25 (List.replicate 4 .no) = .clear := by decide
example : check_95551916b0be_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_95551916b0be_25 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《盐城市淮剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5
原文
第二条　本市行政区域内的淮剧保护、传承、发展和传播活动，适用本条例。
地域和事项 · 「本市行政区域内的淮剧保护、传承、发展和传播活动，适用本条例。」
-/
def domain_d3e36e1a80fc_2 : Domain := ⟨"江苏省", "盐城市", "的淮剧保护、传承、发展和传播活动", false⟩
def check_d3e36e1a80fc_2 := route domain_d3e36e1a80fc_2
theorem rule_d3e36e1a80fc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d3e36e1a80fc_2 p c fact other = .included ↔ territory domain_d3e36e1a80fc_2 p c ∧
    fact domain_d3e36e1a80fc_2.subject = .yes ∧ (domain_d3e36e1a80fc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d3e36e1a80fc_2 p c fact other
example : check_d3e36e1a80fc_2 "江苏省" "盐城市" (fun _ => .yes) .no = .included := by decide
example : check_d3e36e1a80fc_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d3e36e1a80fc_2 "江苏省" "盐城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《盐城市淮剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5
原文
第十五条　淮剧项目的保护单位应当履行下列义务：
（一）制定并实施项目保护和传承计划；
（二）全面收集项目的资料、实物，并登记、整理、建档；
推荐项目代表性传承人，并为其开展传承活动提供必要条件；
保护项目相关的资料、实物、建（构）筑物和场所等；
开展项目的宣传推介活动；
定期向文化主管部门报告项目保护及专项资金使用情况，并接受监督；
配合文化主管部门和其他有关部门进行淮剧资源调查；
其他与淮剧保护相关的义务。
淮剧项目的保护单位无正当理由不履行前款规定义务，或者因客观原因无法继续履行保护义务的，文化主管部门可以取消其保护单位资格，重新认定该项目的保护单位。
分项义务 · 「淮剧项目的保护单位应当履行下列义务：」
-/
def check_d3e36e1a80fc_15 := review .obligation 2
theorem rule_d3e36e1a80fc_15 (xs : List Item) :
    check_d3e36e1a80fc_15 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_d3e36e1a80fc_15 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_d3e36e1a80fc_15 (List.replicate 2 .yes) = .clear := by decide
example : check_d3e36e1a80fc_15 (List.replicate 2 .unknown) = .pending := by decide
example : check_d3e36e1a80fc_15 (List.replicate 1 .no) = .wrongCount := by decide

/- 《盐城市淮剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5
原文
第十七条　淮剧项目的代表性传承人应当履行下列义务：
（一）妥善保存、保护所掌握的知识、技艺以及有关原始资料、实物、建（构）筑物、场所等；
（二）采取师承或者其他方式培养后继人才；
（三）积极参与淮剧公益性宣传、展示、表演、交流、传播等活动；
（四）配合文化主管部门和其他有关部门进行淮剧资源调查；
（五）其他与淮剧保护相关的义务。
代表性传承人无正当理由不履行传承义务，或者因其他原因无法履行传承义务的，文化主管部门可以取消其代表性传承人资格，重新认定该项目的代表性传承人。
分项义务 · 「淮剧项目的代表性传承人应当履行下列义务：」
-/
def check_d3e36e1a80fc_17 := review .obligation 5
theorem rule_d3e36e1a80fc_17 (xs : List Item) :
    check_d3e36e1a80fc_17 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d3e36e1a80fc_17 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d3e36e1a80fc_17 (List.replicate 5 .yes) = .clear := by decide
example : check_d3e36e1a80fc_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_d3e36e1a80fc_17 (List.replicate 4 .no) = .wrongCount := by decide

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文
第二条　本市行政区域内物业的使用、维护、服务及其监督管理活动，适用本条例。
本条例所称物业管理，是指物业管理区域内的业主通过选聘物业服务人或者业主自行对物业管理区域内的建筑物及其附属设施设备进行维修、养护、管理，维护环境卫生和相关秩序的活动。
本条例所称业主，是指房屋所有权人。
本条例所称物业服务人，包括物业服务企业和其他管理人。
地域和事项 · 「本市行政区域内物业的使用、维护、服务及其监督管理活动，适用本条例。」
-/
def domain_f185a5f37f86_2 : Domain := ⟨"江苏省", "盐城市", "物业的使用、维护、服务及其监督管理活动", false⟩
def check_f185a5f37f86_2 := route domain_f185a5f37f86_2
theorem rule_f185a5f37f86_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f185a5f37f86_2 p c fact other = .included ↔ territory domain_f185a5f37f86_2 p c ∧
    fact domain_f185a5f37f86_2.subject = .yes ∧ (domain_f185a5f37f86_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f185a5f37f86_2 p c fact other
example : check_f185a5f37f86_2 "江苏省" "盐城市" (fun _ => .yes) .no = .included := by decide
example : check_f185a5f37f86_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f185a5f37f86_2 "江苏省" "盐城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文
第五条　市、县（市、区）人民政府住房和城乡建设行政主管部门（以下简称物业管理行政主管部门）负责本行政区域内物业管理活动的监督管理工作，履行下列职责：
（一）制定物业管理有关政策并组织实施；
（二）指导和协助设立业主大会、选举业主委员会，并建立日常培训和业务指导机制；
（三）指导和监督物业服务人履行法定义务，建立物业服务质量监督机制；
（四）制定物业服务领域信用管理制度，对物业服务人信用状况进行认定，并实行分级分类监督管理；
（五）制定临时管理规约、管理规约、业主大会议事规则等示范文本；
（六）负责前期物业招标投标管理工作，指导选聘物业服务人，指导和监督物业服务人交接、物业承接查验等工作；
（七）组织开展物业管理相关法律、法规和政策的宣传和业务培训；
（八）指导和监督住宅专项维修资金的筹集和使用工作；
（九）建立物业管理公共服务平台，为业主决策投票、物业服务招投标、物业管理信息公开公示、物业服务投诉等活动提供便利条件；
（十）指导和监督物业服务行业协会开展行业自律和服务工作；
（十一）督促建设单位、施工单位及时履行物业交付后保修期内房屋以及相关设施设备的保修责任，按照规定受理并处理由房屋质量问题引发的投诉；
（十二）法律、法规规定的其他职责。
分项义务 · 「市、县（市、区）人民政府住房和城乡建设行政主管部门（以下简称物业管理行政主管部门）负责本行政区域内物业管理活动的监督管理工作，履行下列职责：」
-/
def check_f185a5f37f86_5 := review .obligation 12
theorem rule_f185a5f37f86_5 (xs : List Item) :
    check_f185a5f37f86_5 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_f185a5f37f86_5 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_f185a5f37f86_5 (List.replicate 12 .yes) = .clear := by decide
example : check_f185a5f37f86_5 (List.replicate 12 .unknown) = .pending := by decide
example : check_f185a5f37f86_5 (List.replicate 11 .no) = .wrongCount := by decide

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文
第七条　街道办事处（镇人民政府）履行下列职责：
（一）指导、协助和监督本辖区内设立业主大会、选举业主委员会和换届选举；
（二）指导和监督业主大会、业主委员会依法履行职责；
（三）协同县（市、区）物业管理行政主管部门指导和监督本辖区内物业承接查验、物业管理项目移交和接管工作；
（四）建立物业管理举报投诉机制，调解、处理物业纠纷，协调建设单位、物业服务人、业主之间的关系；
（五）指导物业服务人、业主委员会开展突发公共事件应对工作，并给予物资和资金支持；
（六）法律、法规规定的其他职责。
分项义务 · 「街道办事处（镇人民政府）履行下列职责：」
-/
def check_f185a5f37f86_7 := review .obligation 6
theorem rule_f185a5f37f86_7 (xs : List Item) :
    check_f185a5f37f86_7 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f185a5f37f86_7 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f185a5f37f86_7 (List.replicate 6 .yes) = .clear := by decide
example : check_f185a5f37f86_7 (List.replicate 6 .unknown) = .pending := by decide
example : check_f185a5f37f86_7 (List.replicate 5 .no) = .wrongCount := by decide

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文
第十五条　在物业管理活动中，业主应当履行下列义务：
（一）遵守临时管理规约、管理规约、业主大会议事规则；
（二）遵守物业管理区域内物业共用部位和共用设施设备的使用、公共秩序和环境卫生的维护等方面的规章制度；
（三）执行业主大会的决定和业主大会授权业主委员会作出的决定；
（四）按照有关规定支付住宅专项维修资金；
（五）按照约定支付物业费、车位（库）租金、汽车停放费等；
（六）依法配合物业服务人执行政府应对突发公共事件依法实施的应急处置措施和其他管理措施；
（七）法律、法规规定的其他义务。
分项义务 · 「在物业管理活动中，业主应当履行下列义务：」
-/
def check_f185a5f37f86_15 := review .obligation 7
theorem rule_f185a5f37f86_15 (xs : List Item) :
    check_f185a5f37f86_15 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_f185a5f37f86_15 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_f185a5f37f86_15 (List.replicate 7 .yes) = .clear := by decide
example : check_f185a5f37f86_15 (List.replicate 7 .unknown) = .pending := by decide
example : check_f185a5f37f86_15 (List.replicate 6 .no) = .wrongCount := by decide

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文
第二十六条　业主委员会是业主大会的执行机构，执行业主大会的决定事项，对全体业主负责，接受业主监督，履行下列职责：
（一）召集业主大会会议，定期向业主大会报告物业管理实施情况、业主委员会工作情况、财务收支情况等；
（二）根据业主大会决定，与选聘或者续聘的物业服务人签订物业服务合同，监督和协助物业服务人履行物业服务合同；
（三）督促业主按照规定或者约定支付物业费等相关费用；
（四）拟订业主共有部分经营管理方案以及收益的管理、使用和分配方案并报业主大会决定，监督物业服务人对业主共有部分的经营和使用情况；
（五）依法组织和监督住宅专项维修资金的使用；
（六）制定档案和印章管理制度，制作和妥善保管会议记录、共有部分档案、会计凭证、会计账簿、财务报表等有关文件，并建立相关档案；
（七）听取业主的意见和建议；
（八）监督管理规约的实施；
（九）协助街道办事处（镇人民政府）调解、处理物业纠纷；
（十）法律、法规规定和业主大会赋予的其他职责。
分项义务 · 「业主委员会是业主大会的执行机构，执行业主大会的决定事项，对全体业主负责，接受业主监督，履行下列职责：」
-/
def check_f185a5f37f86_26 := review .obligation 10
theorem rule_f185a5f37f86_26 (xs : List Item) :
    check_f185a5f37f86_26 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_f185a5f37f86_26 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_f185a5f37f86_26 (List.replicate 10 .yes) = .clear := by decide
example : check_f185a5f37f86_26 (List.replicate 10 .unknown) = .pending := by decide
example : check_f185a5f37f86_26 (List.replicate 9 .no) = .wrongCount := by decide

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文
第三十二条　业主委员会成员不得有下列行为：
（一）拒不执行业主大会决定；
（二）未经业主大会决定，擅自与物业服务人签订或者解除物业服务合同；
（三）违反规定使用或者转移、隐匿、毁弃业主大会、业主委员会印章；
（四）挪用、侵占住宅专项维修资金、公共收益等业主共有财产；
（五）利用业主委员会成员身份谋取私利；
（六）非法采集、使用或者出售、泄露业主、物业使用人信息；
（七）法律、法规禁止的其他行为。
业主委员会成员有前款行为之一的，按照业主大会议事规则提请业主大会决定是否予以罢免。
分项禁止 · 「业主委员会成员不得有下列行为：」
-/
def check_f185a5f37f86_32 := review .prohibition 7
theorem rule_f185a5f37f86_32 (xs : List Item) :
    check_f185a5f37f86_32 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_f185a5f37f86_32 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_f185a5f37f86_32 (List.replicate 7 .no) = .clear := by decide
example : check_f185a5f37f86_32 (List.replicate 7 .unknown) = .pending := by decide
example : check_f185a5f37f86_32 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文
第十一条　建设工程安装电梯的，建设单位应当履行下列义务：
（一）保证电梯井道、底坑、机房、导轨安装基础等工程专项设计符合电梯安装、使用、底坑防漏防潮、机房温度湿度调节的要求；
（二）监督电梯土建工程施工单位按照工程设计图纸和施工技术标准施工；
（三）电梯安装前，组织设计、施工、监理、电梯安装等单位对电梯井道、底坑、机房、导轨支架预埋等土建结构进行现场查验，查验合格后方可安装电梯；
（四）不得将乘客电梯用于建筑材料、建筑垃圾的运载等工程建设施工作业；
（五）新安装的电梯交付使用前，会同基础电信企业完成电梯井道、轿厢内通信信号有效覆盖；
住宅小区安装电梯的，应当合理设置，采取减少振动、降低噪声的措施，符合民用建筑隔声设计相关标准要求。
安装消防电梯应当符合建筑防火设计规范和消防电梯相关规范要求，满足救援、消防需要。
分项义务 · 「建设工程安装电梯的，建设单位应当履行下列义务：」
-/
def check_47ce0af61449_11 := review .obligation 5
theorem rule_47ce0af61449_11 (xs : List Item) :
    check_47ce0af61449_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_47ce0af61449_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_47ce0af61449_11 (List.replicate 5 .yes) = .clear := by decide
example : check_47ce0af61449_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_47ce0af61449_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文
第二十三条　乘客应当文明、安全使用电梯，不得实施下列行为：
（一）乘用明示处于禁止使用状态下的电梯；
（二）强行开启电梯层门、轿厢门或者阻挡关闭电梯门；
（三）在电梯轿厢内蹦跳、打闹、吸烟、使用明火；
（四）在运行的自动扶梯、自动人行道上攀爬、逆行；
（五）用乘客电梯运载电动自行车或者其蓄电池；
（六）拆除、损坏电梯零部件、附属设施或者标志、标识；
（七）超过额定载荷使用电梯；
（八）携带易燃易爆物品、危险物质或者其他可能影响电梯安全的物品；
（九）未采取安全防护措施、防洒漏措施运送装修材料，在电梯轿厢内遗散建筑（装修）垃圾、生活垃圾；
（十）携带犬只时，未采取收紧牵引带、戴犬嘴套、怀抱、装入犬袋或者犬笼等安全措施；
（十一）非紧急状态下使用紧急停止装置；
（十二）法律、法规规定的其他影响电梯安全运行的行为。
有前款所列行为之一的，电梯使用单位应当及时劝阻、制止；劝阻、制止无效的，应当及时报告有关部门，有关部门应当及时依法处理。
分项禁止 · 「乘客应当文明、安全使用电梯，不得实施下列行为：」
-/
def check_47ce0af61449_23 := review .prohibition 12
theorem rule_47ce0af61449_23 (xs : List Item) :
    check_47ce0af61449_23 xs = .prohibited ↔ xs.length = 12 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 12 xs
example : check_47ce0af61449_23 (.yes :: List.replicate 11 .unknown) = .prohibited := by decide
example : check_47ce0af61449_23 (List.replicate 12 .no) = .clear := by decide
example : check_47ce0af61449_23 (List.replicate 12 .unknown) = .pending := by decide
example : check_47ce0af61449_23 (List.replicate 11 .yes) = .wrongCount := by decide

/- 《盐城市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d934f50cf5
原文
第三条　本条例适用于本市行政区域内畜禽养殖污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内畜禽养殖污染防治及其监督管理活动。」
-/
def domain_7429da386683_3 : Domain := ⟨"江苏省", "盐城市", "畜禽养殖污染防治及其监督管理活动", false⟩
def check_7429da386683_3 := route domain_7429da386683_3
theorem rule_7429da386683_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7429da386683_3 p c fact other = .included ↔ territory domain_7429da386683_3 p c ∧
    fact domain_7429da386683_3.subject = .yes ∧ (domain_7429da386683_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_7429da386683_3 p c fact other
example : check_7429da386683_3 "江苏省" "盐城市" (fun _ => .yes) .no = .included := by decide
example : check_7429da386683_3 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7429da386683_3 "江苏省" "盐城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《盐城市革命遗址和纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a3ca8d5f06bd
原文
第二条　本市行政区域内革命遗址和纪念设施的认定、保护、管理和利用，适用本条例。
地域和事项 · 「本市行政区域内革命遗址和纪念设施的认定、保护、管理和利用，适用本条例。」
-/
def domain_5af94f86c7f5_2 : Domain := ⟨"江苏省", "盐城市", "革命遗址和纪念设施的认定、保护、管理和利用", false⟩
def check_5af94f86c7f5_2 := route domain_5af94f86c7f5_2
theorem rule_5af94f86c7f5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5af94f86c7f5_2 p c fact other = .included ↔ territory domain_5af94f86c7f5_2 p c ∧
    fact domain_5af94f86c7f5_2.subject = .yes ∧ (domain_5af94f86c7f5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5af94f86c7f5_2 p c fact other
example : check_5af94f86c7f5_2 "江苏省" "盐城市" (fun _ => .yes) .no = .included := by decide
example : check_5af94f86c7f5_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5af94f86c7f5_2 "江苏省" "盐城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《盐城市革命遗址和纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a3ca8d5f06bd
原文
第十九条　任何组织和个人应当保持革命遗址和纪念设施庄严、肃穆、清净的环境和氛围，在其保护范围内不得实施下列行为：
（一）从事有损环境和氛围的娱乐、健身活动以及商业活动；
（二）破坏、污损革命遗址和纪念设施；
（三）侵占革命遗址和纪念设施保护范围内的土地和设施；
（四）法律、法规禁止的其他行为。
分项禁止 · 「任何组织和个人应当保持革命遗址和纪念设施庄严、肃穆、清净的环境和氛围，在其保护范围内不得实施下列行为：」
-/
def check_5af94f86c7f5_19 := review .prohibition 4
theorem rule_5af94f86c7f5_19 (xs : List Item) :
    check_5af94f86c7f5_19 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_5af94f86c7f5_19 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_5af94f86c7f5_19 (List.replicate 4 .no) = .clear := by decide
example : check_5af94f86c7f5_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_5af94f86c7f5_19 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《盐城市革命遗址和纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a3ca8d5f06bd
原文
第二十七条　革命遗址和纪念设施保护管理责任人应当履行下列责任：
（一）学习宣传有关法律、法规；
（二）负责日常巡查和修缮、保养、保洁；
（三）落实防火、防水、防虫、防盗、防坍塌、防破坏等安全措施；
（四）保持革命遗址和纪念设施原状，不得损毁或者擅自改建、拆除其所依存的建筑物、构筑物以及其他设施；
（五）配合有关部门实施抢救修缮；
（六）法律、法规规定的其他保护管理责任。
分项义务 · 「革命遗址和纪念设施保护管理责任人应当履行下列责任：」
-/
def check_5af94f86c7f5_27 := review .obligation 6
theorem rule_5af94f86c7f5_27 (xs : List Item) :
    check_5af94f86c7f5_27 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5af94f86c7f5_27 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5af94f86c7f5_27 (List.replicate 6 .yes) = .clear := by decide
example : check_5af94f86c7f5_27 (List.replicate 6 .unknown) = .pending := by decide
example : check_5af94f86c7f5_27 (List.replicate 5 .no) = .wrongCount := by decide

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文
第二条　本市行政区域内从事饮用水生产服务、安全保护及其监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内从事饮用水生产服务、安全保护及其监督管理活动，适用本条例。」
-/
def domain_10e8fa9cbdc0_2 : Domain := ⟨"江苏省", "盐城市", "从事饮用水生产服务、安全保护及其监督管理活动", false⟩
def check_10e8fa9cbdc0_2 := route domain_10e8fa9cbdc0_2
theorem rule_10e8fa9cbdc0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_10e8fa9cbdc0_2 p c fact other = .included ↔ territory domain_10e8fa9cbdc0_2 p c ∧
    fact domain_10e8fa9cbdc0_2.subject = .yes ∧ (domain_10e8fa9cbdc0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_10e8fa9cbdc0_2 p c fact other
example : check_10e8fa9cbdc0_2 "江苏省" "盐城市" (fun _ => .yes) .no = .included := by decide
example : check_10e8fa9cbdc0_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_10e8fa9cbdc0_2 "江苏省" "盐城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《盐城市黄海湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d7e3ed271c
原文
第二条　在本市行政区域内从事黄海湿地的保护、利用和管理等活动，适用本条例。
地域和事项 · 「在本市行政区域内从事黄海湿地的保护、利用和管理等活动，适用本条例。」
-/
def domain_621d53efe274_2 : Domain := ⟨"江苏省", "盐城市", "从事黄海湿地的保护、利用和管理等活动", false⟩
def check_621d53efe274_2 := route domain_621d53efe274_2
theorem rule_621d53efe274_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_621d53efe274_2 p c fact other = .included ↔ territory domain_621d53efe274_2 p c ∧
    fact domain_621d53efe274_2.subject = .yes ∧ (domain_621d53efe274_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_621d53efe274_2 p c fact other
example : check_621d53efe274_2 "江苏省" "盐城市" (fun _ => .yes) .no = .included := by decide
example : check_621d53efe274_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_621d53efe274_2 "江苏省" "盐城市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
