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

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文
第二条　本省行政区域内未成年人的保护，适用本条例。
地域和事项 · 「本省行政区域内未成年人的保护，适用本条例。」
-/
def domain_8e306630cda0_2 : Domain := ⟨"黑龙江省", "", "未成年人的保护", false⟩
def check_8e306630cda0_2 := route domain_8e306630cda0_2
theorem rule_8e306630cda0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8e306630cda0_2 p c fact other = .included ↔ territory domain_8e306630cda0_2 p c ∧
    fact domain_8e306630cda0_2.subject = .yes ∧ (domain_8e306630cda0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8e306630cda0_2 p c fact other
example : check_8e306630cda0_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_8e306630cda0_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8e306630cda0_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省机关事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be99463cc49b9
原文
第九条　各级机关应当加强本单位资产管理，履行下列职责：
（一）根据机关资产配置标准编制本单位的资产配置计划；
（二）建立和完善内部控制管理制度；
（三）按照有关规定对资产进行盘点、对账；
（四）法律、法规规定的其他职责。
分项义务 · 「各级机关应当加强本单位资产管理，履行下列职责：」
-/
def check_cfbe950072cf_9 := review .obligation 4
theorem rule_cfbe950072cf_9 (xs : List Item) :
    check_cfbe950072cf_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_cfbe950072cf_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_cfbe950072cf_9 (List.replicate 4 .yes) = .clear := by decide
example : check_cfbe950072cf_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_cfbe950072cf_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《黑龙江省机关事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be99463cc49b9
原文
第十七条　各级机关应当严格执行公务用车编制和配备标准，建立健全公务用车配备更新管理制度，不得从事下列行为：
（一）以特殊用途等理由超编制、超标准配备公务用车或者超标准租用车辆；
（二）为公务用车增加高档配置或者豪华内饰；
（三）以任何方式换用、借用、占用所属单位或者其他单位和个人的车辆；
（四）接受企事业单位和个人赠送的车辆。
公务用车实行政府集中采购，应当选用国产汽车，按照国家有关规定选用新能源汽车。
分项禁止 · 「各级机关应当严格执行公务用车编制和配备标准，建立健全公务用车配备更新管理制度，不得从事下列行为：」
-/
def check_cfbe950072cf_17 := review .prohibition 4
theorem rule_cfbe950072cf_17 (xs : List Item) :
    check_cfbe950072cf_17 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_cfbe950072cf_17 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_cfbe950072cf_17 (List.replicate 4 .no) = .clear := by decide
example : check_cfbe950072cf_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_cfbe950072cf_17 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《黑龙江省林长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101946792392803e8
原文
第十条　县级林长履行下列职责：
（一）组织编制责任区域林业、草原等发展规划，制定保护发展目标，组织领导林草资源保护、修复等生态文明建设工作；
（二）推动深化林业改革，引导培育林业优势特色产业，发展绿色富民经济；
（三）支持林草产业发展，加强森林经营，推动实施森林质量精准提升工程，适度发展林下经济，加强林区历史文化遗产保护；
（四）推动加强林草行政执法能力建设，加强执法力量，提升林草行业行政执法工作质量，保障林草资源安全；
（五）督促有关部门加强林草资源保护宣传教育和知识普及，增强社会公众生态保护意识；
（六）林长制工作应当履行的其他职责。
分项义务 · 「县级林长履行下列职责：」
-/
def check_08e2b34a6958_10 := review .obligation 6
theorem rule_08e2b34a6958_10 (xs : List Item) :
    check_08e2b34a6958_10 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_08e2b34a6958_10 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_08e2b34a6958_10 (List.replicate 6 .yes) = .clear := by decide
example : check_08e2b34a6958_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_08e2b34a6958_10 (List.replicate 5 .no) = .wrongCount := by decide

/- 《黑龙江省林长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101946792392803e8
原文
第十一条　乡级林长履行下列职责：
（一）落实林草资源保护发展任务，加强林草资源网格化管理，建立基层护林组织体系；
（二）督促指导村级林长履行职责，强化对生态护林员的培训和日常管理；
（三）督促指导相关权利人履行管护主体责任，指导经营主体科学发展绿色富民产业；
（四）开展林草资源保护的宣传教育和知识普及；
（五）协助处理破坏林草资源等违法犯罪问题；
（六）林长制工作应当履行的其他职责。
分项义务 · 「乡级林长履行下列职责：」
-/
def check_08e2b34a6958_11 := review .obligation 6
theorem rule_08e2b34a6958_11 (xs : List Item) :
    check_08e2b34a6958_11 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_08e2b34a6958_11 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_08e2b34a6958_11 (List.replicate 6 .yes) = .clear := by decide
example : check_08e2b34a6958_11 (List.replicate 6 .unknown) = .pending := by decide
example : check_08e2b34a6958_11 (List.replicate 5 .no) = .wrongCount := by decide

/- 《黑龙江省林长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101946792392803e8
原文
第十二条　村级林长履行下列职责：
（一）落实林草资源网格化管理责任，合理划分生态护林员管护区域，严格生态护林员的日常监督管理；
（二）对发现的破坏林草资源行为应当劝阻，并向上级林长和相关部门报告；
（三）对发现的森林草原火情、有害生物灾情应当及时上报并采取必要处理措施，协助做好相关隐患整改工作；
（四）协助督促指导相关权利人履行管护主体责任；
（五）开展林草资源保护的宣传教育；
（六）林长制工作应当履行的其他职责。
分项义务 · 「村级林长履行下列职责：」
-/
def check_08e2b34a6958_12 := review .obligation 6
theorem rule_08e2b34a6958_12 (xs : List Item) :
    check_08e2b34a6958_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_08e2b34a6958_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_08e2b34a6958_12 (List.replicate 6 .yes) = .clear := by decide
example : check_08e2b34a6958_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_08e2b34a6958_12 (List.replicate 5 .no) = .wrongCount := by decide

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文
第二条　在本省行政区域内从事档案收集、整理、保护、利用及其监督管理活动，适用本条例。
本条例所称档案，是指过去和现在的机关、团体、企业事业单位和其他组织以及个人从事经济、政治、文化、社会、生态文明、军事、外事、科技等方面活动直接形成的对国家和社会具有保存价值的各种文字、图表、声像等不同形式的历史记录。
地域和事项 · 「在本省行政区域内从事档案收集、整理、保护、利用及其监督管理活动，适用本条例。」
-/
def domain_ed81c7c294a7_2 : Domain := ⟨"黑龙江省", "", "从事档案收集、整理、保护、利用及其监督管理活动", false⟩
def check_ed81c7c294a7_2 := route domain_ed81c7c294a7_2
theorem rule_ed81c7c294a7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ed81c7c294a7_2 p c fact other = .included ↔ territory domain_ed81c7c294a7_2 p c ∧
    fact domain_ed81c7c294a7_2.subject = .yes ∧ (domain_ed81c7c294a7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ed81c7c294a7_2 p c fact other
example : check_ed81c7c294a7_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_ed81c7c294a7_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ed81c7c294a7_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文
第八条　省档案主管部门主管全省的档案工作，负责全省档案事业的统筹规划、组织协调。
县级以上档案主管部门依法履行下列职责：
（一）贯彻执行有关法律、法规、规章和国家有关方针政策；
（二）制定本行政区域档案事业发展规划、专项计划和档案工作制度规范，并组织实施；
（三）监督、指导本行政区域档案工作，对有关法律、法规、规章和国家有关方针政策的实施情况进行监督检查，依法查处档案违法行为；
（四）组织、指导本行政区域档案理论与科学技术研究、档案信息化建设、档案宣传教育、档案工作人员培训。
分项义务 · 「县级以上档案主管部门依法履行下列职责：」
-/
def check_ed81c7c294a7_8 := review .obligation 4
theorem rule_ed81c7c294a7_8 (xs : List Item) :
    check_ed81c7c294a7_8 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_ed81c7c294a7_8 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_ed81c7c294a7_8 (List.replicate 4 .yes) = .clear := by decide
example : check_ed81c7c294a7_8 (List.replicate 4 .unknown) = .pending := by decide
example : check_ed81c7c294a7_8 (List.replicate 3 .no) = .wrongCount := by decide

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文
第九条　乡镇人民政府和城市街道办事处依法履行下列职责：
（一）贯彻执行有关法律、法规、规章和国家有关方针政策，建立健全档案工作制度规范；
（二）建立档案室，指定人员负责档案的收集、整理、保管和利用工作，并按照规定向有关的县级国家档案馆移交档案；
（三）监督、指导所属单位以及基层群众性自治组织等的档案工作。
分项义务 · 「乡镇人民政府和城市街道办事处依法履行下列职责：」
-/
def check_ed81c7c294a7_9 := review .obligation 3
theorem rule_ed81c7c294a7_9 (xs : List Item) :
    check_ed81c7c294a7_9 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_ed81c7c294a7_9 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_ed81c7c294a7_9 (List.replicate 3 .yes) = .clear := by decide
example : check_ed81c7c294a7_9 (List.replicate 3 .unknown) = .pending := by decide
example : check_ed81c7c294a7_9 (List.replicate 2 .no) = .wrongCount := by decide

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文
第十一条　机关、团体、企业事业单位和其他组织应当确定档案机构或者档案工作人员负责管理本单位档案，依法履行下列职责：
（一）贯彻执行有关法律、法规、规章和国家有关方针政策，建立健全本单位档案工作制度规范；
（二）指导本单位相关材料的形成、积累、整理和归档，统一管理本单位的档案，并按照规定向有关档案馆移交档案；
（三）监督、指导所属单位的档案工作。
分项义务 · 「机关、团体、企业事业单位和其他组织应当确定档案机构或者档案工作人员负责管理本单位档案，依法履行下列职责：」
-/
def check_ed81c7c294a7_11 := review .obligation 3
theorem rule_ed81c7c294a7_11 (xs : List Item) :
    check_ed81c7c294a7_11 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_ed81c7c294a7_11 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_ed81c7c294a7_11 (List.replicate 3 .yes) = .clear := by decide
example : check_ed81c7c294a7_11 (List.replicate 3 .unknown) = .pending := by decide
example : check_ed81c7c294a7_11 (List.replicate 2 .no) = .wrongCount := by decide

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文
第十二条　县级以上国家档案馆应当配备与其职责和规模相适应的专业人员，依法履行下列职责：
（一）收集本馆分管范围内的档案；
（二）按照规定整理、保管档案；
（三）向社会开放档案，并采取各种形式研究、开发档案资源，为各方面利用档案资源提供服务；
（四）开展宣传教育，发挥爱国主义教育和历史文化教育功能。
部门档案馆和企业事业单位档案馆等其他各类档案馆，参照前款规定依法履行相应职责。
分项义务 · 「县级以上国家档案馆应当配备与其职责和规模相适应的专业人员，依法履行下列职责：」
-/
def check_ed81c7c294a7_12 := review .obligation 4
theorem rule_ed81c7c294a7_12 (xs : List Item) :
    check_ed81c7c294a7_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_ed81c7c294a7_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_ed81c7c294a7_12 (List.replicate 4 .yes) = .clear := by decide
example : check_ed81c7c294a7_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_ed81c7c294a7_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《黑龙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb7c992b1e
原文
第二条　本省行政区域内残疾人康复、教育、劳动就业、文化生活、社会保障、无障碍环境建设以及监督检查等工作，适用本条例。
地域和事项 · 「本省行政区域内残疾人康复、教育、劳动就业、文化生活、社会保障、无障碍环境建设以及监督检查等工作，适用本条例。」
-/
def domain_0c10d98d54c1_2 : Domain := ⟨"黑龙江省", "", "残疾人康复、教育、劳动就业、文化生活、社会保障、无障碍环境建设以及监督检查等工作", false⟩
def check_0c10d98d54c1_2 := route domain_0c10d98d54c1_2
theorem rule_0c10d98d54c1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0c10d98d54c1_2 p c fact other = .included ↔ territory domain_0c10d98d54c1_2 p c ∧
    fact domain_0c10d98d54c1_2.subject = .yes ∧ (domain_0c10d98d54c1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0c10d98d54c1_2 p c fact other
example : check_0c10d98d54c1_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_0c10d98d54c1_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0c10d98d54c1_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文
第二条　本省行政区域内促进民营经济发展工作，适用本条例。
本条例所称民营经济组织，是指在中华人民共和国境内依法设立的由中国公民控股或者实际控制的营利法人、非法人组织和个体工商户，以及前述组织控股或者实际控制的营利法人、非法人组织。
民营经济组织涉及外商投资的，同时适用外商投资法律法规的相关规定。
地域和事项 · 「本省行政区域内促进民营经济发展工作，适用本条例。」
-/
def domain_ed5cd00fb3b2_2 : Domain := ⟨"黑龙江省", "", "促进民营经济发展工作", false⟩
def check_ed5cd00fb3b2_2 := route domain_ed5cd00fb3b2_2
theorem rule_ed5cd00fb3b2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ed5cd00fb3b2_2 p c fact other = .included ↔ territory domain_ed5cd00fb3b2_2 p c ∧
    fact domain_ed5cd00fb3b2_2.subject = .yes ∧ (domain_ed5cd00fb3b2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ed5cd00fb3b2_2 p c fact other
example : check_ed5cd00fb3b2_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_ed5cd00fb3b2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ed5cd00fb3b2_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文
第十条　各级人民政府及其有关部门制定涉及经营主体生产经营活动的政策措施，应当符合下列要求：
（一）评估政策的科学性、合理性，确保普惠性和行业性政策相互协调，并合理把握出台节奏；
（二）进行公平竞争审查及合法性审核；
（三）听取包括民营经济组织在内各类经济组织、行业协会、商会的意见建议；
（四）设置必要的适应调整期，出台后确需立即执行的除外；
（五）国家和本省规定的其他要求。
各级人民政府及其有关部门应当通过官方网站和相关数字化平台等渠道及时公布涉及民营经济的政策及其配套规定，并同时公布明确清晰的政策解读信息。设置政策适应调整期的，政策实施部门应当指导帮助民营经济组织制定解决方案，帮助其在过渡期届满前符合政策要求。
分项义务 · 「各级人民政府及其有关部门制定涉及经营主体生产经营活动的政策措施，应当符合下列要求：」
-/
def check_ed5cd00fb3b2_10 := review .obligation 5
theorem rule_ed5cd00fb3b2_10 (xs : List Item) :
    check_ed5cd00fb3b2_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ed5cd00fb3b2_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ed5cd00fb3b2_10 (List.replicate 5 .yes) = .clear := by decide
example : check_ed5cd00fb3b2_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_ed5cd00fb3b2_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文
第三十九条　民营经济组织有下列情形之一，县级以上人民政府可以制定相关政策给予支持：
（一）获批建设国家级和省级创新平台的；
（二）自主创新进行技术研发并转化的，或者与各类高等学校、科研机构等联合进行技术研发并转化的；
（三）参与国家重大科技项目攻关和重点领域产业关键共性技术研发的；
（四）主导制定国际标准、国家标准、行业标准、地方标准的。
民营经济组织按照就高不重复的原则享受支持政策，不得多头享受。
列举情形之一 · 「民营经济组织有下列情形之一，县级以上人民政府可以制定相关政策给予支持：」
-/
def check_ed5cd00fb3b2_39 := review .alternative 4
theorem rule_ed5cd00fb3b2_39 (xs : List Item) :
    check_ed5cd00fb3b2_39 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_ed5cd00fb3b2_39 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_ed5cd00fb3b2_39 (List.replicate 4 .no) = .clear := by decide
example : check_ed5cd00fb3b2_39 (List.replicate 4 .unknown) = .pending := by decide
example : check_ed5cd00fb3b2_39 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《黑龙江省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1268d200c
原文
第二十五条　有下列情形之一的，水上搜救指挥中心报请本级人民政府同意后，可以决定终止水上搜寻救助行动：
（一）遇险人员已经成功获救或者紧急情况已经消除；
（二）水上突发事件的危害已经彻底消除或者已经得到控制，不再有扩展或者复发的可能；
（三）所有可能存在遇险人员的区域已经搜寻；
（四）遇险人员在当时的气温、水温、风浪等自然条件下已经不可能生存。
决定终止水上搜寻救助行动的，水上搜救指挥中心应当及时向参加水上搜寻救助行动的单位、人员通报。
列举情形之一 · 「有下列情形之一的，水上搜救指挥中心报请本级人民政府同意后，可以决定终止水上搜寻救助行动：」
-/
def check_918676760e8d_25 := review .alternative 4
theorem rule_918676760e8d_25 (xs : List Item) :
    check_918676760e8d_25 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_918676760e8d_25 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_918676760e8d_25 (List.replicate 4 .no) = .clear := by decide
example : check_918676760e8d_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_918676760e8d_25 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《黑龙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828da4c6ba7
原文
第二十七条　依法应当编制水土保持方案的生产建设项目，生产建设单位应当遵守下列规定：
（一）生产建设项目主体工程初步设计和施工图设计阶段，应当按照批准的水土保持方案和有关技术标准，同时完成水土保持设施设计；
（二）生产建设项目建设阶段，水土保持设施应当与主体工程同时施工；
（三）生产建设项目投产使用前，生产建设单位应当依据经批复的水土保持方案以及批复意见，组织第三方机构编制水土保持设施验收报告，向社会公开并向水土保持方案审批机关备案。
生产建设项目中的水土保持设施未经验收或者验收不合格的，生产建设项目不得投产使用。
分项义务 · 「依法应当编制水土保持方案的生产建设项目，生产建设单位应当遵守下列规定：」
-/
def check_6a7349b3b443_27 := review .obligation 3
theorem rule_6a7349b3b443_27 (xs : List Item) :
    check_6a7349b3b443_27 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_6a7349b3b443_27 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_6a7349b3b443_27 (List.replicate 3 .yes) = .clear := by decide
example : check_6a7349b3b443_27 (List.replicate 3 .unknown) = .pending := by decide
example : check_6a7349b3b443_27 (List.replicate 2 .no) = .wrongCount := by decide

/- 《黑龙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cacbbdc35d5
原文
第二条　本条例适用于本省行政区域内的江河湖泊、渠道、水库等地表水体以及地下水体污染的防治。
地域和事项 · 「本条例适用于本省行政区域内的江河湖泊、渠道、水库等地表水体以及地下水体污染的防治。」
-/
def domain_2c25f6946a96_2 : Domain := ⟨"黑龙江省", "", "的江河湖泊、渠道、水库等地表水体以及地下水体污染的防治", false⟩
def check_2c25f6946a96_2 := route domain_2c25f6946a96_2
theorem rule_2c25f6946a96_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2c25f6946a96_2 p c fact other = .included ↔ territory domain_2c25f6946a96_2 p c ∧
    fact domain_2c25f6946a96_2.subject = .yes ∧ (domain_2c25f6946a96_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2c25f6946a96_2 p c fact other
example : check_2c25f6946a96_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_2c25f6946a96_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2c25f6946a96_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d859a22587725
原文
第二条　本省行政区域内的法律援助工作及其监督管理，适用本条例。
本条例所称法律援助，是国家建立的为经济困难公民和符合法定条件的其他当事人无偿提供法律咨询、代理、刑事辩护等法律服务的制度，是公共法律服务体系的组成部分。
地域和事项 · 「本省行政区域内的法律援助工作及其监督管理，适用本条例。」
-/
def domain_f3f7af0b30d0_2 : Domain := ⟨"黑龙江省", "", "的法律援助工作及其监督管理", false⟩
def check_f3f7af0b30d0_2 := route domain_f3f7af0b30d0_2
theorem rule_f3f7af0b30d0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f3f7af0b30d0_2 p c fact other = .included ↔ territory domain_f3f7af0b30d0_2 p c ∧
    fact domain_f3f7af0b30d0_2.subject = .yes ∧ (domain_f3f7af0b30d0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f3f7af0b30d0_2 p c fact other
example : check_f3f7af0b30d0_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_f3f7af0b30d0_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f3f7af0b30d0_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d859a22587725
原文
第二十八条　有下列情形之一的，法律援助机构应当作出不予法律援助的决定：
（一）经补充材料后申请事项和请求或者相对人仍不明确；
（二）申请事项不属于人民法院、人民检察院、公安机关、行政复议机关、劳动人事争议仲裁委员会及其他法定机构受理范围，或者经申请人申请相关单位不予受理；
（三）法律援助事项办理结束后没有新的事实、证据，申请人就同一事项再次申请法律援助；
（四）法律、法规、规章规定的其他不符合法律援助条件的情形。
决定不予法律援助的，应当书面告知申请人并说明理由。
列举情形之一 · 「有下列情形之一的，法律援助机构应当作出不予法律援助的决定：」
-/
def check_f3f7af0b30d0_28 := review .alternative 4
theorem rule_f3f7af0b30d0_28 (xs : List Item) :
    check_f3f7af0b30d0_28 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_f3f7af0b30d0_28 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_f3f7af0b30d0_28 (List.replicate 4 .no) = .clear := by decide
example : check_f3f7af0b30d0_28 (List.replicate 4 .unknown) = .pending := by decide
example : check_f3f7af0b30d0_28 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《黑龙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d859a22587725
原文
第三十四条　有下列情形之一的，法律援助机构应当作出终止法律援助的决定：
（一）受援人以欺骗或者其他不正当手段获得法律援助；
（二）受援人故意隐瞒与案件有关的重要事实或者提供虚假证据；
（三）受援人利用法律援助从事违法活动；
（四）受援人的经济状况发生变化，不再符合法律援助条件；
（五）案件终止审理或者已经被撤销；
（六）受援人自行委托律师或者其他代理人；
（七）受援人有正当理由要求终止法律援助；
（八）受援人失去联系或者死亡，无法继续为其提供法律援助；
（九）受援人拒不签署应当由其本人签字的法律文书和有关材料，导致法律援助事项无法办理，但受援人属于本条例第十四条第一款、第十五条规定情形的除外；
（十）依申请提供法律援助的案件，受援人无正当理由拒绝法律援助机构指派或安排的法律援助人员为其辩护或代理；
（十一）法律法规规定的其他情形。
法律援助人员发现有前款规定情形的，应当及时向法律援助机构报告。
列举情形之一 · 「有下列情形之一的，法律援助机构应当作出终止法律援助的决定：」
-/
def check_f3f7af0b30d0_34 := review .alternative 11
theorem rule_f3f7af0b30d0_34 (xs : List Item) :
    check_f3f7af0b30d0_34 xs = .matched ↔ xs.length = 11 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 11 xs
example : check_f3f7af0b30d0_34 (.yes :: List.replicate 10 .unknown) = .matched := by decide
example : check_f3f7af0b30d0_34 (List.replicate 11 .no) = .clear := by decide
example : check_f3f7af0b30d0_34 (List.replicate 11 .unknown) = .pending := by decide
example : check_f3f7af0b30d0_34 (List.replicate 10 .yes) = .wrongCount := by decide

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文
第三十七条　旅游行业经营者，应当公开服务项目和收费标准，与消费者约定旅游线路、时间安排、交通服务安排及标准、住宿服务安排及标准、景点（景区）等内容，不得有下列行为：
（一） 对服务范围、内容、标准等作虚假和引人误解的宣传；
（二）以不合理的低价组织旅游活动，诱骗旅游者，并通过安排购物或者另行付费旅游项目获取回扣；
（三）放任从业人员或者与从业人员串通欺骗、胁迫消费者消费；
（四）不履行合同义务或者不按照合同约定的条件履行义务；
（五）出售假冒伪劣商品；
（六）其他侵害消费者合法权益的行为。
旅游行业经营者应当加强对设备、设施的日常维护和检查，保证其安全运营。
分项禁止 · 「旅游行业经营者，应当公开服务项目和收费标准，与消费者约定旅游线路、时间安排、交通服务安排及标准、住宿服务安排及标准、景点（景区）等内容，不得有下列行为：」
-/
def check_5f56872ff003_37 := review .prohibition 6
theorem rule_5f56872ff003_37 (xs : List Item) :
    check_5f56872ff003_37 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_5f56872ff003_37 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_5f56872ff003_37 (List.replicate 6 .no) = .clear := by decide
example : check_5f56872ff003_37 (List.replicate 6 .unknown) = .pending := by decide
example : check_5f56872ff003_37 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文
第三十八条　经营者应当依法使用有机、绿色、无公害标志以及地理标志等认证标志。销售带有有机、绿色、无公害标志以及地理标志等认证标志的商品的经营者，应当遵守下列规定：
（一）不得销售假冒有机、绿色、无公害标志以及地理标志等认证标志的商品；
（二）提供有机、绿色、无公害标志以及地理标志等认证标志的使用证明，出示相应的商品质量证明；
（三）禁止出售已经受到污染的带有有机、绿色、无公害标志以及地理标志等认证标志的商品。
分项义务 · 「销售带有有机、绿色、无公害标志以及地理标志等认证标志的商品的经营者，应当遵守下列规定：」
-/
def check_5f56872ff003_38 := review .obligation 3
theorem rule_5f56872ff003_38 (xs : List Item) :
    check_5f56872ff003_38 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_5f56872ff003_38 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_5f56872ff003_38 (List.replicate 3 .yes) = .clear := by decide
example : check_5f56872ff003_38 (List.replicate 3 .unknown) = .pending := by decide
example : check_5f56872ff003_38 (List.replicate 2 .no) = .wrongCount := by decide

/- 《黑龙江省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fada6a3bb7
原文
第二条　本省行政区域内电信设施的建设与保护活动，适用本条例。
地域和事项 · 「本省行政区域内电信设施的建设与保护活动，适用本条例。」
-/
def domain_dd381af9db56_2 : Domain := ⟨"黑龙江省", "", "电信设施的建设与保护活动", false⟩
def check_dd381af9db56_2 := route domain_dd381af9db56_2
theorem rule_dd381af9db56_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dd381af9db56_2 p c fact other = .included ↔ territory domain_dd381af9db56_2 p c ∧
    fact domain_dd381af9db56_2.subject = .yes ∧ (domain_dd381af9db56_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dd381af9db56_2 p c fact other
example : check_dd381af9db56_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_dd381af9db56_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dd381af9db56_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fada6a3bb7
原文
第二十七条　电信设施产权人应当履行下列职责：
（一）定期检修和维护电信设施，落实安全保护责任，完善应急措施，为开展保护电信设施工作提供必要保障；
（二）根据保护电信设施的需要，在电信设施上或者周围设置标志，标明电信设施产权人和联系方式等信息；
（三）根据保护公众身体和财产安全的需要，在电信设施上或者周围设置警示标志、围墙、栅栏等安全防护设施。
分项义务 · 「电信设施产权人应当履行下列职责：」
-/
def check_dd381af9db56_27 := review .obligation 3
theorem rule_dd381af9db56_27 (xs : List Item) :
    check_dd381af9db56_27 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_dd381af9db56_27 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_dd381af9db56_27 (List.replicate 3 .yes) = .clear := by decide
example : check_dd381af9db56_27 (List.replicate 3 .unknown) = .pending := by decide
example : check_dd381af9db56_27 (List.replicate 2 .no) = .wrongCount := by decide

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文
第十八条　任何单位和个人不得从事下列危害电力设施建设的行为：
（一）涂改、移动、损坏、拔除电力设施建设的测量标桩或者标记；
（二）破坏、封堵施工道路，截断施工水源或者电源；
（三）其他阻挠或者危害电力设施建设的行为。
分项禁止 · 「任何单位和个人不得从事下列危害电力设施建设的行为：」
-/
def check_6609f2a8cf6b_18 := review .prohibition 3
theorem rule_6609f2a8cf6b_18 (xs : List Item) :
    check_6609f2a8cf6b_18 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_6609f2a8cf6b_18 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_6609f2a8cf6b_18 (List.replicate 3 .no) = .clear := by decide
example : check_6609f2a8cf6b_18 (List.replicate 3 .unknown) = .pending := by decide
example : check_6609f2a8cf6b_18 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《黑龙江省电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584fbf411112b
原文
第二条　本省行政区域内电动车的生产、销售、登记、通行、停放、充电等行为及其相关管理活动，适用本条例。
地域和事项 · 「本省行政区域内电动车的生产、销售、登记、通行、停放、充电等行为及其相关管理活动，适用本条例。」
-/
def domain_687c4032369b_2 : Domain := ⟨"黑龙江省", "", "电动车的生产、销售、登记、通行、停放、充电等行为及其相关管理活动", false⟩
def check_687c4032369b_2 := route domain_687c4032369b_2
theorem rule_687c4032369b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_687c4032369b_2 p c fact other = .included ↔ territory domain_687c4032369b_2 p c ∧
    fact domain_687c4032369b_2.subject = .yes ∧ (domain_687c4032369b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_687c4032369b_2 p c fact other
example : check_687c4032369b_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_687c4032369b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_687c4032369b_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e997b2de4802
原文
第二条　在本省行政区域内从事电梯生产（包括制造、安装、改造、修理）、经营、使用、维护保养、检验以及相关安全监督管理和服务等活动，适用本条例。
本条例所称电梯，包括载人（货）电梯、自动扶梯、自动人行道等，具体范围按照国务院批准的特种设备目录确定。
地域和事项 · 「在本省行政区域内从事电梯生产（包括制造、安装、改造、修理）、经营、使用、维护保养、检验以及相关安全监督管理和服务等活动，适用本条例。」
-/
def domain_d706d33accc0_2 : Domain := ⟨"黑龙江省", "", "从事电梯生产（包括制造、安装、改造、修理）、经营、使用、维护保养、检验以及相关安全监督管理和服务等活动", false⟩
def check_d706d33accc0_2 := route domain_d706d33accc0_2
theorem rule_d706d33accc0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d706d33accc0_2 p c fact other = .included ↔ territory domain_d706d33accc0_2 p c ∧
    fact domain_d706d33accc0_2.subject = .yes ∧ (domain_d706d33accc0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d706d33accc0_2 p c fact other
example : check_d706d33accc0_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_d706d33accc0_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d706d33accc0_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e997b2de4802
原文
第十条　电梯制造单位应当遵守下列规定：
（一）提供安全技术规范要求的设计文件、产品质量合格证明、安装以及使用维护保养说明等相关技术资料和文件；
（二）对保修期限内的保修事项，履行保修义务；
（三）对电梯的安全运行情况进行跟踪调查和了解，发现电梯在维护保养和安全运行方面存在问题的，提出改进建议，提供必要的技术帮助。存在严重事故隐患的，应当立即向电梯使用单位提出停止使用的建议，并向所在地负责特种设备安全监督管理的部门报告。
分项义务 · 「电梯制造单位应当遵守下列规定：」
-/
def check_d706d33accc0_10 := review .obligation 3
theorem rule_d706d33accc0_10 (xs : List Item) :
    check_d706d33accc0_10 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_d706d33accc0_10 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_d706d33accc0_10 (List.replicate 3 .yes) = .clear := by decide
example : check_d706d33accc0_10 (List.replicate 3 .unknown) = .pending := by decide
example : check_d706d33accc0_10 (List.replicate 2 .no) = .wrongCount := by decide

/- 《黑龙江省电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e997b2de4802
原文
第二十六条　乘客在乘用电梯时应当遵守电梯安全警示说明和安全注意事项，不得实施下列行为：
（一）乘用明示处于非正常状态的电梯；
（二）拆除、破坏电梯安全警示标志、安全注意事项、视频监控设施、紧急报警装置等电梯部件以及附属设施；
（三）运载超重货物或者使用超载电梯；
（四）携带易燃、易爆物品乘用电梯；
（五）采用非正常手段开启电梯层门、轿门或者用身体（物品）强行阻挡电梯层门、轿门正常关闭；
（六）在自动扶梯以及自动人行道上蹦跳、打闹、逆行、在出入口滞留，擅自启动自动扶梯、自动人行道紧急停止装置；
（七）在电梯轿厢内蹦跳、打闹，推、踢、踹电梯层门、轿门，用身体倚靠、撞击电梯层门、轿门；
（八）推行购物车、婴儿车搭乘自动扶梯或者自动人行道（自动人行道专用推车除外）；
（九）在水灾、火灾、地震等灾害发生时乘用电梯；
（十）其他危及电梯安全运行的行为。
精神病人、智障者、学龄前儿童等不能控制自身行为的人乘梯，应当有能够确保其乘梯安全的成年人的陪护。
乘客发现电梯运行异常的，应当停止使用电梯，并立即告知电梯使用单位。
分项禁止 · 「乘客在乘用电梯时应当遵守电梯安全警示说明和安全注意事项，不得实施下列行为：」
-/
def check_d706d33accc0_26 := review .prohibition 10
theorem rule_d706d33accc0_26 (xs : List Item) :
    check_d706d33accc0_26 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_d706d33accc0_26 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_d706d33accc0_26 (List.replicate 10 .no) = .clear := by decide
example : check_d706d33accc0_26 (List.replicate 10 .unknown) = .pending := by decide
example : check_d706d33accc0_26 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《黑龙江省电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e997b2de4802
原文
第三十四条　在用电梯有下列情形之一的，电梯使用单位可以委托特种设备检验机构或者电梯制造单位进行电梯安全评估，并根据评估结论确定电梯继续使用的条件或者对电梯进行修理、改造、更新：
（一）故障频率较高影响正常使用的；
（二）存在严重事故隐患的；
（三）曾受水灾、火灾、地震等突发性事件影响的；
（四）使用年限超过十五年的；
（五）其他需要进行安全评估的。
居民住宅小区的使用单位应当将评估结论张贴在电梯轿厢内或者出入口的显著位置。
列举情形之一 · 「在用电梯有下列情形之一的，电梯使用单位可以委托特种设备检验机构或者电梯制造单位进行电梯安全评估，并根据评估结论确定电梯继续使用的条件或者对电梯进行修理、改造、更新：」
-/
def check_d706d33accc0_34 := review .alternative 5
theorem rule_d706d33accc0_34 (xs : List Item) :
    check_d706d33accc0_34 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_d706d33accc0_34 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_d706d33accc0_34 (List.replicate 5 .no) = .clear := by decide
example : check_d706d33accc0_34 (List.replicate 5 .unknown) = .pending := by decide
example : check_d706d33accc0_34 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文
第二条　在本省行政区域内从事畜禽屠宰和与畜禽屠宰有关的分割、冷藏、运输活动及其监督管理，适用本条例。
地域和事项 · 「在本省行政区域内从事畜禽屠宰和与畜禽屠宰有关的分割、冷藏、运输活动及其监督管理，适用本条例。」
-/
def domain_3ad135230c5a_2 : Domain := ⟨"黑龙江省", "", "从事畜禽屠宰和与畜禽屠宰有关的分割、冷藏、运输活动及其监督管理", false⟩
def check_3ad135230c5a_2 := route domain_3ad135230c5a_2
theorem rule_3ad135230c5a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3ad135230c5a_2 p c fact other = .included ↔ territory domain_3ad135230c5a_2 p c ∧
    fact domain_3ad135230c5a_2.subject = .yes ∧ (domain_3ad135230c5a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3ad135230c5a_2 p c fact other
example : check_3ad135230c5a_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_3ad135230c5a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3ad135230c5a_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省石油天然气勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04755a07600
原文
第二条　在本省行政区域内从事石油、天然气（以下简称油气）勘探开发和管理，适用本条例。
地域和事项 · 「在本省行政区域内从事石油、天然气（以下简称油气）勘探开发和管理，适用本条例。」
-/
def domain_e1b3c5ba3ab0_2 : Domain := ⟨"黑龙江省", "", "从事石油、天然气（以下简称油气）勘探开发和管理", false⟩
def check_e1b3c5ba3ab0_2 := route domain_e1b3c5ba3ab0_2
theorem rule_e1b3c5ba3ab0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e1b3c5ba3ab0_2 p c fact other = .included ↔ territory domain_e1b3c5ba3ab0_2 p c ∧
    fact domain_e1b3c5ba3ab0_2.subject = .yes ∧ (domain_e1b3c5ba3ab0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e1b3c5ba3ab0_2 p c fact other
example : check_e1b3c5ba3ab0_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_e1b3c5ba3ab0_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e1b3c5ba3ab0_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省石油天然气田治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed518c1644a6f
原文
第二条　在本省行政区域内对油气田、油气产品、油气生产设施和物资的治安保卫，适用本条例。
本条例所称油气生产设施包括输油气管道及其附属设施。
地域和事项 · 「在本省行政区域内对油气田、油气产品、油气生产设施和物资的治安保卫，适用本条例。」
-/
def domain_99e94f673fd2_2 : Domain := ⟨"黑龙江省", "", "对油气田、油气产品、油气生产设施和物资的治安保卫", false⟩
def check_99e94f673fd2_2 := route domain_99e94f673fd2_2
theorem rule_99e94f673fd2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_99e94f673fd2_2 p c fact other = .included ↔ territory domain_99e94f673fd2_2 p c ∧
    fact domain_99e94f673fd2_2.subject = .yes ∧ (domain_99e94f673fd2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_99e94f673fd2_2 p c fact other
example : check_99e94f673fd2_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_99e94f673fd2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_99e94f673fd2_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省石油天然气田治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed518c1644a6f
原文
第十二条　油气企业治安保卫人员应当经培训考核合格后，持证上岗，在油气田治安保卫工作中履行下列职责：
（一）根据需要，检查进入油气企业内部的人员证件，登记出入的车辆和物品；
（二）维护企业内部的治安秩序，制止发生在油气企业内部的违法行为，对难以制止的违法行为以及发生的治安案件、涉嫌刑事犯罪案件应当立即报警，并采取措施保护现场，配合公安部门的侦查处置工作；
（三）对严重危害生产安全和公共安全的行为，在公安部门未到达现场前，可以采取相应措施予以制止。
前款所称油气企业内部包括油气企业专用道路和户外设施周边5米范围以内。
分项义务 · 「油气企业治安保卫人员应当经培训考核合格后，持证上岗，在油气田治安保卫工作中履行下列职责：」
-/
def check_99e94f673fd2_12 := review .obligation 3
theorem rule_99e94f673fd2_12 (xs : List Item) :
    check_99e94f673fd2_12 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_99e94f673fd2_12 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_99e94f673fd2_12 (List.replicate 3 .yes) = .clear := by decide
example : check_99e94f673fd2_12 (List.replicate 3 .unknown) = .pending := by decide
example : check_99e94f673fd2_12 (List.replicate 2 .no) = .wrongCount := by decide

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文
第三十条　转让探矿权的，应当具备下列条件：
（一）自颁发勘查许可证之日起满２年或者在勘查作业区内发现可供进一步勘查、开采的矿产资源；
（二）完成规定的最低勘查投入；
（三）探矿权属无争议；
（四）按照国家有关规定已经缴纳探矿权使用费、探矿权价款；
（五）国务院地质矿产主管部门规定的其他条件。
探矿权转让的受让人，应当符合法律、法规规定的有关探矿权申请人的条件。
分项义务 · 「转让探矿权的，应当具备下列条件：」
-/
def check_0ec45ceee83f_30 := review .obligation 5
theorem rule_0ec45ceee83f_30 (xs : List Item) :
    check_0ec45ceee83f_30 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_0ec45ceee83f_30 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_0ec45ceee83f_30 (List.replicate 5 .yes) = .clear := by decide
example : check_0ec45ceee83f_30 (List.replicate 5 .unknown) = .pending := by decide
example : check_0ec45ceee83f_30 (List.replicate 4 .no) = .wrongCount := by decide

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文
第三十一条　转让采矿权的，应当具备下列条件：
（一）矿山企业依法投入采矿生产满１年；
（二）采矿权属无争议；
（三）按照国家有关规定已经缴纳采矿权使用费、采矿权价款、矿产资源补偿费和资源税；
（四）国务院地质矿产主管部门规定的其他条件。
采矿权转让的受让人，应当符合法律、法规规定的有关采矿权申请人的条件。
分项义务 · 「转让采矿权的，应当具备下列条件：」
-/
def check_0ec45ceee83f_31 := review .obligation 4
theorem rule_0ec45ceee83f_31 (xs : List Item) :
    check_0ec45ceee83f_31 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_0ec45ceee83f_31 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_0ec45ceee83f_31 (List.replicate 4 .yes) = .clear := by decide
example : check_0ec45ceee83f_31 (List.replicate 4 .unknown) = .pending := by decide
example : check_0ec45ceee83f_31 (List.replicate 3 .no) = .wrongCount := by decide

/- 《黑龙江省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3ca6d312754
原文
第二条　本省行政区域内社会信用环境建设、社会信用信息管理、守信激励和失信惩戒、信用修复等信用主体权益保护、以信用为基础的监督管理机制建设等活动，适用本条例。
地域和事项 · 「本省行政区域内社会信用环境建设、社会信用信息管理、守信激励和失信惩戒、信用修复等信用主体权益保护、以信用为基础的监督管理机制建设等活动，适用本条例。」
-/
def domain_2d20dc786b57_2 : Domain := ⟨"黑龙江省", "", "社会信用环境建设、社会信用信息管理、守信激励和失信惩戒、信用修复等信用主体权益保护、以信用为基础的监督管理机制建设等活动", false⟩
def check_2d20dc786b57_2 := route domain_2d20dc786b57_2
theorem rule_2d20dc786b57_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2d20dc786b57_2 p c fact other = .included ↔ territory domain_2d20dc786b57_2 p c ∧
    fact domain_2d20dc786b57_2.subject = .yes ∧ (domain_2d20dc786b57_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2d20dc786b57_2 p c fact other
example : check_2d20dc786b57_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_2d20dc786b57_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2d20dc786b57_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806143947c2
原文
第二条　本省行政区域内的国家机关、群众团体、企业事业单位及其他组织和公民开展、参与社会治安综合治理工作，适用本条例。
地域和事项 · 「本省行政区域内的国家机关、群众团体、企业事业单位及其他组织和公民开展、参与社会治安综合治理工作，适用本条例。」
-/
def domain_ee201675896d_2 : Domain := ⟨"黑龙江省", "", "的国家机关、群众团体、企业事业单位及其他组织和公民开展、参与社会治安综合治理工作", false⟩
def check_ee201675896d_2 := route domain_ee201675896d_2
theorem rule_ee201675896d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ee201675896d_2 p c fact other = .included ↔ territory domain_ee201675896d_2 p c ∧
    fact domain_ee201675896d_2.subject = .yes ∧ (domain_ee201675896d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ee201675896d_2 p c fact other
example : check_ee201675896d_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_ee201675896d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ee201675896d_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文
第五条　当事人在纠纷化解活动中应当履行下列义务：
（一）如实陈述纠纷事实；
（二）遵守现场秩序，尊重纠纷化解工作人员；
（三）尊重对方当事人行使权利；
（四）及时履行达成的协议和生效法律文书。
分项义务 · 「当事人在纠纷化解活动中应当履行下列义务：」
-/
def check_982cf178c284_5 := review .obligation 4
theorem rule_982cf178c284_5 (xs : List Item) :
    check_982cf178c284_5 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_982cf178c284_5 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_982cf178c284_5 (List.replicate 4 .yes) = .clear := by decide
example : check_982cf178c284_5 (List.replicate 4 .unknown) = .pending := by decide
example : check_982cf178c284_5 (List.replicate 3 .no) = .wrongCount := by decide

/- 《黑龙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826a944693d
原文
第二十一条　娱乐场所和旅馆、酒吧、洗浴、会所、互联网上网服务等场所应当建立并执行内部管理制度，加强日常巡查，防止场所内发生毒品违法犯罪行为。
本条第一款所列场所从业人员不得实施下列行为：
（一）贩卖、提供毒品；
（二）组织、强迫、教唆、引诱、欺骗、容留他人吸食、注射毒品；
（三）为进入场所的人员实施上述行为提供条件。
本条第一款所列场所从业人员发现场所内有贩毒、吸毒等违法犯罪活动的，应当立即报告公安机关并协助调查取证。
分项禁止 · 「本条第一款所列场所从业人员不得实施下列行为：」
-/
def check_f2c9fc2b78f2_21 := review .prohibition 3
theorem rule_f2c9fc2b78f2_21 (xs : List Item) :
    check_f2c9fc2b78f2_21 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_f2c9fc2b78f2_21 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_f2c9fc2b78f2_21 (List.replicate 3 .no) = .clear := by decide
example : check_f2c9fc2b78f2_21 (List.replicate 3 .unknown) = .pending := by decide
example : check_f2c9fc2b78f2_21 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《黑龙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd67b41c2f
原文
第三条　在本省行政区域内的国家机关、社会团体、企业事业单位、居民委员会、村民委员会及其他组织和公民从事科普活动，适用本条例。
地域和事项 · 「在本省行政区域内的国家机关、社会团体、企业事业单位、居民委员会、村民委员会及其他组织和公民从事科普活动，适用本条例。」
-/
def domain_5fb3084b58f7_3 : Domain := ⟨"黑龙江省", "", "的国家机关、社会团体、企业事业单位、居民委员会、村民委员会及其他组织和公民从事科普活动", false⟩
def check_5fb3084b58f7_3 := route domain_5fb3084b58f7_3
theorem rule_5fb3084b58f7_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5fb3084b58f7_3 p c fact other = .included ↔ territory domain_5fb3084b58f7_3 p c ∧
    fact domain_5fb3084b58f7_3.subject = .yes ∧ (domain_5fb3084b58f7_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_5fb3084b58f7_3 p c fact other
example : check_5fb3084b58f7_3 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_5fb3084b58f7_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5fb3084b58f7_3 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd67b41c2f
原文
第八条　科普工作联席会议负责协调本地区的科普工作，履行下列职责：
（一）审议科普工作总体规划；
（二）研究确定科普事业发展的重大政策、措施；
（三）审议科普工作年度工作要点；
（四）促进各部门及全社会支持并参与科普工作；
（五）协调本地区和部门间的科普工作；
科普工作联席会议办公室设在县级以上科学技术行政部门。
分项义务 · 「科普工作联席会议负责协调本地区的科普工作，履行下列职责：」
-/
def check_5fb3084b58f7_8 := review .obligation 5
theorem rule_5fb3084b58f7_8 (xs : List Item) :
    check_5fb3084b58f7_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_5fb3084b58f7_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_5fb3084b58f7_8 (List.replicate 5 .yes) = .clear := by decide
example : check_5fb3084b58f7_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_5fb3084b58f7_8 (List.replicate 4 .no) = .wrongCount := by decide

/- 《黑龙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02de42d2ef2
原文
第二条　在本省行政区域内从事科学技术的研究开发、成果转化应用、普及、交流以及相关的服务和行政管理等活动，适用本条例。
地域和事项 · 「在本省行政区域内从事科学技术的研究开发、成果转化应用、普及、交流以及相关的服务和行政管理等活动，适用本条例。」
-/
def domain_93e5f2919bfa_2 : Domain := ⟨"黑龙江省", "", "从事科学技术的研究开发、成果转化应用、普及、交流以及相关的服务和行政管理等活动", false⟩
def check_93e5f2919bfa_2 := route domain_93e5f2919bfa_2
theorem rule_93e5f2919bfa_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_93e5f2919bfa_2 p c fact other = .included ↔ territory domain_93e5f2919bfa_2 p c ∧
    fact domain_93e5f2919bfa_2.subject = .yes ∧ (domain_93e5f2919bfa_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_93e5f2919bfa_2 p c fact other
example : check_93e5f2919bfa_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_93e5f2919bfa_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_93e5f2919bfa_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省税收保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826ad5f6942
原文
第二条　在本省行政区域内依法由税务机关征收的各种税收的保障工作，均适用本条例。
地域和事项 · 「在本省行政区域内依法由税务机关征收的各种税收的保障工作，均适用本条例。」
-/
def domain_edb296c1ed6e_2 : Domain := ⟨"黑龙江省", "", "依法由税务机关征收的各种税收的保障工作", false⟩
def check_edb296c1ed6e_2 := route domain_edb296c1ed6e_2
theorem rule_edb296c1ed6e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_edb296c1ed6e_2 p c fact other = .included ↔ territory domain_edb296c1ed6e_2 p c ∧
    fact domain_edb296c1ed6e_2.subject = .yes ∧ (domain_edb296c1ed6e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_edb296c1ed6e_2 p c fact other
example : check_edb296c1ed6e_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_edb296c1ed6e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_edb296c1ed6e_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936664039c44de
原文
第二条　本省行政区域内从事粮食生产、储备、流通、加工、应急、节约、监管等活动，适用本条例。
法律、行政法规另有规定的，从其规定。
地域及另有规定 · 「本省行政区域内从事粮食生产、储备、流通、加工、应急、节约、监管等活动，适用本条例。法律、行政法规另有规定的，从其规定。」
-/
def domain_7a7488f3677f_2 : Domain := ⟨"黑龙江省", "", "从事粮食生产、储备、流通、加工、应急、节约、监管等活动", true⟩
def check_7a7488f3677f_2 := route domain_7a7488f3677f_2
theorem rule_7a7488f3677f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7a7488f3677f_2 p c fact other = .included ↔ territory domain_7a7488f3677f_2 p c ∧
    fact domain_7a7488f3677f_2.subject = .yes ∧ (domain_7a7488f3677f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7a7488f3677f_2 p c fact other
example : check_7a7488f3677f_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_7a7488f3677f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7a7488f3677f_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide
example : check_7a7488f3677f_2 "黑龙江省" "" (fun _ => .yes) .yes = .refer := by decide
example : check_7a7488f3677f_2 "黑龙江省" "" (fun _ => .yes) .unknown = .unconfirmed := by decide

/- 《黑龙江省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282970c66c47
原文
第六条　县级以上人民政府老龄工作机构履行下列职责：
（一）宣传、贯彻有关老年人权益保障工作的法律、法规以及政策；
（二）受政府委托，拟定并协调实施老龄事业发展规划和年度计划；
（三）组织、指导、协调、检查、督促有关单位做好老年人权益保障工作；
（四）开展老龄工作的调查研究、统计分析，参与制定涉及老年人权益的政策措施；
（五）培育、发展老年人组织，并予以指导。
县级以上人民政府其他有关部门在各自职责范围内，负责有关的老年人权益保障工作。
乡镇人民政府、街道办事处应当确定具体工作人员配合有关部门做好老年人权益保障工作。
村（居）民委员会（社区）应当协助有关部门做好老年人权益保障工作。
分项义务 · 「县级以上人民政府老龄工作机构履行下列职责：」
-/
def check_73a0691bbe17_6 := review .obligation 5
theorem rule_73a0691bbe17_6 (xs : List Item) :
    check_73a0691bbe17_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_73a0691bbe17_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_73a0691bbe17_6 (List.replicate 5 .yes) = .clear := by decide
example : check_73a0691bbe17_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_73a0691bbe17_6 (List.replicate 4 .no) = .wrongCount := by decide

/- 《黑龙江省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e9995339472b
原文
第二条　本省行政区域内节约用水及监督管理活动，适用本条例。
地域和事项 · 「本省行政区域内节约用水及监督管理活动，适用本条例。」
-/
def domain_98188cfec13d_2 : Domain := ⟨"黑龙江省", "", "节约用水及监督管理活动", false⟩
def check_98188cfec13d_2 := route domain_98188cfec13d_2
theorem rule_98188cfec13d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_98188cfec13d_2 p c fact other = .included ↔ territory domain_98188cfec13d_2 p c ∧
    fact domain_98188cfec13d_2.subject = .yes ∧ (domain_98188cfec13d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_98188cfec13d_2 p c fact other
example : check_98188cfec13d_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_98188cfec13d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_98188cfec13d_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省行政执法与监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb847c3c75
原文
第二条　在本省行政区域内从事行政执法和行政执法监督活动，适用本条例。
地域和事项 · 「在本省行政区域内从事行政执法和行政执法监督活动，适用本条例。」
-/
def domain_ab04127999c6_2 : Domain := ⟨"黑龙江省", "", "从事行政执法和行政执法监督活动", false⟩
def check_ab04127999c6_2 := route domain_ab04127999c6_2
theorem rule_ab04127999c6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ab04127999c6_2 p c fact other = .included ↔ territory domain_ab04127999c6_2 p c ∧
    fact domain_ab04127999c6_2.subject = .yes ∧ (domain_ab04127999c6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ab04127999c6_2 p c fact other
example : check_ab04127999c6_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_ab04127999c6_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ab04127999c6_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文
第二条　本省行政区域内行政许可的设定、实施和监督等工作，适用本条例。
地域和事项 · 「本省行政区域内行政许可的设定、实施和监督等工作，适用本条例。」
-/
def domain_5c0b07f7e66c_2 : Domain := ⟨"黑龙江省", "", "行政许可的设定、实施和监督等工作", false⟩
def check_5c0b07f7e66c_2 := route domain_5c0b07f7e66c_2
theorem rule_5c0b07f7e66c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5c0b07f7e66c_2 p c fact other = .included ↔ territory domain_5c0b07f7e66c_2 p c ∧
    fact domain_5c0b07f7e66c_2.subject = .yes ∧ (domain_5c0b07f7e66c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5c0b07f7e66c_2 p c fact other
example : check_5c0b07f7e66c_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_5c0b07f7e66c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5c0b07f7e66c_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文
第九条　行政许可的设定或者实施应当遵守下列规定：
（一）对同一事项，由一个行政机关实施行政许可能够解决的，不得设定由其他行政机关实施的行政许可；
（二）对可以由一个行政机关在实施行政许可中征求其他行政机关意见解决的事项，不得设定新的行政许可；
（三）对同一事项，在一个管理环节设定行政许可能够解决的，不得在多个管理环节分别设定行政许可；
（四）对同一行政许可事项或者环节，不得规定拆分实施；
（五）对同一行政许可事项，不得规定由下级行政机关初步审查。
分项义务 · 「行政许可的设定或者实施应当遵守下列规定：」
-/
def check_5c0b07f7e66c_9 := review .obligation 5
theorem rule_5c0b07f7e66c_9 (xs : List Item) :
    check_5c0b07f7e66c_9 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_5c0b07f7e66c_9 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_5c0b07f7e66c_9 (List.replicate 5 .yes) = .clear := by decide
example : check_5c0b07f7e66c_9 (List.replicate 5 .unknown) = .pending := by decide
example : check_5c0b07f7e66c_9 (List.replicate 4 .no) = .wrongCount := by decide

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文
第二十三条　成立商事调解组织应当具备下列条件：
（一）名称中应当有“商事调解”字样；
（二）有自己的住所、章程和组织机构；
（三）有调解所需的场地、设施和必要的财产；
（四）有三名以上的专职调解员。
仲裁委员会可以设立商事调解组织。
分项义务 · 「成立商事调解组织应当具备下列条件：」
-/
def check_018ffe94b876_23 := review .obligation 4
theorem rule_018ffe94b876_23 (xs : List Item) :
    check_018ffe94b876_23 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_018ffe94b876_23 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_018ffe94b876_23 (List.replicate 4 .yes) = .clear := by decide
example : check_018ffe94b876_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_018ffe94b876_23 (List.replicate 3 .no) = .wrongCount := by decide

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文
第六十三条　调解协会应当加强对调解组织和调解员的服务、管理和监督，履行下列职责：
（一）保障调解员依法调解，维护调解员的合法权益；
（二）总结、交流调解工作经验，组织开展调解理论研究和宣传工作；
（三）依法制定行业规范和惩戒规则；
（四）组织调解员职业道德、调解业务、工作纪律等培训；
（五）组织开展调解组织、调解员工作评查；
（六）对调解组织、调解员依照协会章程和工作评查结果实施奖励和惩戒；
（七）受理对调解员的投诉或者举报，处理调解员开展调解活动中发生的纠纷，受理调解员的申诉；
（八）法律、法规、规章规定的其他职责。
分项义务 · 「调解协会应当加强对调解组织和调解员的服务、管理和监督，履行下列职责：」
-/
def check_018ffe94b876_63 := review .obligation 8
theorem rule_018ffe94b876_63 (xs : List Item) :
    check_018ffe94b876_63 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_018ffe94b876_63 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_018ffe94b876_63 (List.replicate 8 .yes) = .clear := by decide
example : check_018ffe94b876_63 (List.replicate 8 .unknown) = .pending := by decide
example : check_018ffe94b876_63 (List.replicate 7 .no) = .wrongCount := by decide

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文
第二十三条　机动车维修经营者应当遵守下列规定：
（一）承修外观损坏的机动车，应当登记送修人身份证明、送修时间及机动车号牌、发动机号码、车架号码，记录外观损坏部位和损坏程度，登记资料应当保存三年；
（二）发现有交通肇事逃逸或者被盗抢嫌疑的机动车，立即报告公安机关并配合调查。
分项义务 · 「机动车维修经营者应当遵守下列规定：」
-/
def check_d3f68cd1e21b_23 := review .obligation 2
theorem rule_d3f68cd1e21b_23 (xs : List Item) :
    check_d3f68cd1e21b_23 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_d3f68cd1e21b_23 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_d3f68cd1e21b_23 (List.replicate 2 .yes) = .clear := by decide
example : check_d3f68cd1e21b_23 (List.replicate 2 .unknown) = .pending := by decide
example : check_d3f68cd1e21b_23 (List.replicate 1 .no) = .wrongCount := by decide

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文
第二十八条　在道路上行驶、停放的机动车应当符合下列规定：
（一）号牌应当按规定安装、悬挂，保持清晰、完整，严禁遮挡、污损、倒置、折叠、重叠号牌，严禁在机动车和机动车号牌上安装、喷涂、粘贴影响号牌识别的装置或者材料；
（二）载货汽车、专项作业车和大中型载客汽车驾驶室两侧应当按照国家相关规定和技术标准喷涂准乘人数、经营单位名称；
（三）载货汽车、货车底盘改装的专项作业车和挂车应当按照国家相关规定和技术标准设置车辆尾部标志板，粘贴车身反光标识并在车辆后下部及侧面安装安全防护装置；
（四）配备故障车警告标志，大中型客车应当配备有效的灭火器具；
（五）不得在车窗上粘贴、喷涂妨碍驾驶视线的文字、图案，不得使用镜面反光遮阳膜；
（六）道路施工养护、环卫清扫、设施维修及绿化等专业作业车辆，应当符合道路作业车辆安全标准；
（七）从事工程渣土、沙石等易散落货物运输的机动车应当加装封闭设施，进行封闭化运输；
（八）液体危险货物罐车应当按照国家规定加装紧急切断装置。
分项义务 · 「在道路上行驶、停放的机动车应当符合下列规定：」
-/
def check_d3f68cd1e21b_28 := review .obligation 8
theorem rule_d3f68cd1e21b_28 (xs : List Item) :
    check_d3f68cd1e21b_28 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_d3f68cd1e21b_28 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_d3f68cd1e21b_28 (List.replicate 8 .yes) = .clear := by decide
example : check_d3f68cd1e21b_28 (List.replicate 8 .unknown) = .pending := by decide
example : check_d3f68cd1e21b_28 (List.replicate 7 .no) = .wrongCount := by decide

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文
第三十条　上道路行驶的拖拉机和拖拉机运输机组应当符合下列规定：
（一）悬挂号牌，拖拉机、挂车应当按照规定安装反光标识，挂车后部喷涂放大牌号；
（二）制动、灯光、连接、安全防护等设施齐全、有效，符合技术标准，载质量符合国家标准 ；
（三）轮式拖拉机运输机组标定功率小于或等于五十八千瓦的，其外廓尺寸的长、宽、高分别不大于十米、二点五米和三米。标定功率大于五十八千瓦的，其外廓尺寸的长、宽、高分别不大于十二米、二点五米和三点五米。手扶拖拉机运输机组其外廓尺寸的长、宽、高分别不大于五米、一点七米和二点二米。
分项义务 · 「上道路行驶的拖拉机和拖拉机运输机组应当符合下列规定：」
-/
def check_d3f68cd1e21b_30 := review .obligation 3
theorem rule_d3f68cd1e21b_30 (xs : List Item) :
    check_d3f68cd1e21b_30 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_d3f68cd1e21b_30 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_d3f68cd1e21b_30 (List.replicate 3 .yes) = .clear := by decide
example : check_d3f68cd1e21b_30 (List.replicate 3 .unknown) = .pending := by decide
example : check_d3f68cd1e21b_30 (List.replicate 2 .no) = .wrongCount := by decide

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文
第七十四条　车辆借道通行或者变更车道时应当遵守下列规定：
（一）让所借道路内通行的车辆、行人优先通行；
（二）驶入主路的机动车让已在主路行驶和驶出主路的机动车先行，驶入辅路的机动车让辅路上行驶的机动车先行；
（三）进出停车场（库）、停车泊位，不得妨碍其他车辆、行人通行；
（四）不得一次连续变更两条以上机动车道；
（五）同方向行驶左右两侧车道的车辆向同一车道变更时，左侧车道的车辆让右侧车道的车辆先行。
分项义务 · 「车辆借道通行或者变更车道时应当遵守下列规定：」
-/
def check_d3f68cd1e21b_74 := review .obligation 5
theorem rule_d3f68cd1e21b_74 (xs : List Item) :
    check_d3f68cd1e21b_74 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d3f68cd1e21b_74 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d3f68cd1e21b_74 (List.replicate 5 .yes) = .clear := by decide
example : check_d3f68cd1e21b_74 (List.replicate 5 .unknown) = .pending := by decide
example : check_d3f68cd1e21b_74 (List.replicate 4 .no) = .wrongCount := by decide

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文
第八十七条　牵引故障机动车应当遵守下列规定：
（一）牵引车由有一年以上驾驶经历的驾驶人驾驶，牵引车应当与被牵引车设置联系信号；
（二）大中型载客汽车、半挂汽车列车、全挂车、运载危险物品的车辆不得牵引车辆；
（三）设有辅路的，在辅路上行驶；未设辅路的，在最右侧机动车道内行驶；
（四）夜间使用软连接牵引时，牵引装置上设置反光标识物；
（五）牵引制动器失效的故障车或者在冰雪路面牵引故障车使用硬连接牵引装置；
（六）不得牵引轮式自行机械车。
分项义务 · 「牵引故障机动车应当遵守下列规定：」
-/
def check_d3f68cd1e21b_87 := review .obligation 6
theorem rule_d3f68cd1e21b_87 (xs : List Item) :
    check_d3f68cd1e21b_87 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_d3f68cd1e21b_87 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_d3f68cd1e21b_87 (List.replicate 6 .yes) = .clear := by decide
example : check_d3f68cd1e21b_87 (List.replicate 6 .unknown) = .pending := by decide
example : check_d3f68cd1e21b_87 (List.replicate 5 .no) = .wrongCount := by decide

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文
第八十八条　机动车试车应当遵守下列规定：
（一）由有一年以上驾驶经历的驾驶人驾驶；
（二）按照公安机关交通管理部门规定的时间、路线进行；
（三）不得搭乘与试车无关的人员。
分项义务 · 「机动车试车应当遵守下列规定：」
-/
def check_d3f68cd1e21b_88 := review .obligation 3
theorem rule_d3f68cd1e21b_88 (xs : List Item) :
    check_d3f68cd1e21b_88 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_d3f68cd1e21b_88 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_d3f68cd1e21b_88 (List.replicate 3 .yes) = .clear := by decide
example : check_d3f68cd1e21b_88 (List.replicate 3 .unknown) = .pending := by decide
example : check_d3f68cd1e21b_88 (List.replicate 2 .no) = .wrongCount := by decide

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文
第八十九条　机动车临时停车应当遵守下列规定：
（一）按照顺行方向停放，车身距道路右侧边缘不得超过零点三米；
（二）在宽度不足九米的道路上，不得并列双向停车；
（三）夜间须开示廓灯、后位灯，能见度低时，还应当开启危险报警闪光灯。
分项义务 · 「机动车临时停车应当遵守下列规定：」
-/
def check_d3f68cd1e21b_89 := review .obligation 3
theorem rule_d3f68cd1e21b_89 (xs : List Item) :
    check_d3f68cd1e21b_89 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_d3f68cd1e21b_89 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_d3f68cd1e21b_89 (List.replicate 3 .yes) = .clear := by decide
example : check_d3f68cd1e21b_89 (List.replicate 3 .unknown) = .pending := by decide
example : check_d3f68cd1e21b_89 (List.replicate 2 .no) = .wrongCount := by decide

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文
第九十二条　载货汽车确需运载超限的不可解体载运物影响交通安全的，应当遵守下列规定：
（一）在车辆的显著部位悬挂明显的超限运输标志和示高、示宽标志；
（二）夜间上道路行驶的，开启示高、示宽灯；
（三）按照公安机关交通管理部门规定的时间、路线、车道和速度行驶；
（四）由有三年以上安全驾驶经历的机动车驾驶人驾驶；
（五）停车时选择安全的地点，并有专人管护。
分项义务 · 「载货汽车确需运载超限的不可解体载运物影响交通安全的，应当遵守下列规定：」
-/
def check_d3f68cd1e21b_92 := review .obligation 5
theorem rule_d3f68cd1e21b_92 (xs : List Item) :
    check_d3f68cd1e21b_92 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d3f68cd1e21b_92 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d3f68cd1e21b_92 (List.replicate 5 .yes) = .clear := by decide
example : check_d3f68cd1e21b_92 (List.replicate 5 .unknown) = .pending := by decide
example : check_d3f68cd1e21b_92 (List.replicate 4 .no) = .wrongCount := by decide

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文
第九十六条　驾驶非机动车应当遵守下列规定：
（一）上道路行驶的非机动车应当保持车况良好，车闸、车铃、反射器及牌证齐全、有效；
（二）不得进入城市快速路、高架路、专供机动车通行的立交桥或者其他机动车专用道路；
（三）与相邻行驶的非机动车保持安全距离，在混行的道路上避让行人；
（四）在大中城市中心城区内的道路上驾驶自行车、电动自行车不得带人；
（五）不得在骑行中两车以上共载一物；
（六）行经人行横道或者在允许通行的人行道上行驶时，避让行人；
（七）转弯时开启转向灯或者伸手示意；
（八）横过道路遇有车辆临近时不得突然加速横穿或者折返。
分项义务 · 「驾驶非机动车应当遵守下列规定：」
-/
def check_d3f68cd1e21b_96 := review .obligation 8
theorem rule_d3f68cd1e21b_96 (xs : List Item) :
    check_d3f68cd1e21b_96 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_d3f68cd1e21b_96 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_d3f68cd1e21b_96 (List.replicate 8 .yes) = .clear := by decide
example : check_d3f68cd1e21b_96 (List.replicate 8 .unknown) = .pending := by decide
example : check_d3f68cd1e21b_96 (List.replicate 7 .no) = .wrongCount := by decide

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文
第九十七条　行人通过路口或者横过道路，应当走人行横道或者过街设施;通过有交通信号灯的人行横道，应当按照交通信号灯指示通行;通过没有交通信号灯、人行横道的路口，或者在没有过街设施的路段横过道路，应当在确认安全后通过。
行人应当遵守下列规定：
（一）不得进入城市快速路、高架路、专供机动车通行的立交桥或者其他封闭的机动车专用道；
（二）不得在车行道上销售或者发送物品、索要财物；
（三）携带宠物时须妥善看护，不得妨碍车辆、行人通行；
（四）不得在道路上扒车、追车、强行拦车、互相追逐以及进行其他妨碍交通安全的活动。
分项义务 · 「行人应当遵守下列规定：」
-/
def check_d3f68cd1e21b_97 := review .obligation 4
theorem rule_d3f68cd1e21b_97 (xs : List Item) :
    check_d3f68cd1e21b_97 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d3f68cd1e21b_97 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d3f68cd1e21b_97 (List.replicate 4 .yes) = .clear := by decide
example : check_d3f68cd1e21b_97 (List.replicate 4 .unknown) = .pending := by decide
example : check_d3f68cd1e21b_97 (List.replicate 3 .no) = .wrongCount := by decide

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文
第一百三十条　公安机关交通管理部门或者交通警察有下列行为之一的，由主管部门或者行政监察机关按照管理权限，对直接负责的主管人员和其他直接责任人员，依法给予行政处分：
（一）对本级人民政府、同级公安机关、上级公安机关交通管理部门提出纠正的违法行政行为或者不当执法行为，不及时改正的；
（二）未按照上级公安机关交通管理部门要求另行作出交通事故认定书的；
（三）对公民举报或者投诉的问题袒护、推诿、不查处的；
（四）对公民、法人和其他组织提出的交通管理意见或者建议不及时受理和答复的；
（五）利用办理业务便利，为他人推销物品或者为其他部门收费设置前置条件的；
（六）当场作出行政处罚决定未立即发还驾驶证、行驶证等证件或者未放行车辆的；
（七）违法取证的；
（八）不及时通知驾驶人被拖拽违法车辆存放场地、接受处理的地点或者未报“110”指挥中心的；
（九）不按规定设置测速提示标志或者设置隐蔽测速取证设备的；
（十）与他人通过合作、罚款分成等方式设置、使用、管理交通技术监控设备的。
有前款第九项行为的，对单位主要领导给予记大过以上行政处分，造成恶劣影响的，给予降级以上行政处分。
列举情形之一 · 「公安机关交通管理部门或者交通警察有下列行为之一的，由主管部门或者行政监察机关按照管理权限，对直接负责的主管人员和其他直接责任人员，依法给予行政处分：」
-/
def check_d3f68cd1e21b_130 := review .alternative 10
theorem rule_d3f68cd1e21b_130 (xs : List Item) :
    check_d3f68cd1e21b_130 xs = .matched ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 10 xs
example : check_d3f68cd1e21b_130 (.yes :: List.replicate 9 .unknown) = .matched := by decide
example : check_d3f68cd1e21b_130 (List.replicate 10 .no) = .clear := by decide
example : check_d3f68cd1e21b_130 (List.replicate 10 .unknown) = .pending := by decide
example : check_d3f68cd1e21b_130 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文
第一百三十四条　机动车驾驶人、作业单位有下列行为之一的，处以一百元罚款：
（一）违反交通标志、标线、指示通行的；
（二）未将故障车移到不妨碍交通的地方停放的；
（三）行经漫水路、漫水桥、渡口、铁路道口或者上下渡船时违反规定的；
（四）在没有划分机动车道、非机动车道和人行道的道路上，未按照规定通行的；
（五）违反法律、法规、规章关于机动车停放或者临时停车规定，且驾驶人不在现场或者虽在现场但拒绝驶离，妨碍其他车辆、行人通行的；
（六）遇有前方车辆停车排队等候或者缓慢行驶时，从前方车辆两侧超越行驶、穿插或者在人行横道、网状线区域内停车等候的；
（七）借道通行或者变更车道时不按照规定让行的；
（八）载货汽车、挂车、货车底盘改装的专项作业车未按照规定设置反光标识，或者灯光信号、制动、连接、安全防护等装置不符合国家标准的；
（九）在实习期内驾驶法律、法规、规章禁止驾驶的机动车的；
（十）使用教练车时有与教学无关的人员乘坐的；
（十一）驾驶摩托车未按照规定戴安全头盔的；
（十二）进行作业的人员未按照规定穿戴反光服饰的；
（十三）道路施工养护、环卫清扫、设施维修及绿化等专业作业车辆，不符合道路作业车辆安全标准或者未按照规定使用标志灯光、示警灯和危险报警闪光灯的；
（十四）进行作业的单位未按照规定设置警告标志牌，示警灯、筒的。
列举情形之一 · 「机动车驾驶人、作业单位有下列行为之一的，处以一百元罚款：」
-/
def check_d3f68cd1e21b_134 := review .alternative 14
theorem rule_d3f68cd1e21b_134 (xs : List Item) :
    check_d3f68cd1e21b_134 xs = .matched ↔ xs.length = 14 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 14 xs
example : check_d3f68cd1e21b_134 (.yes :: List.replicate 13 .unknown) = .matched := by decide
example : check_d3f68cd1e21b_134 (List.replicate 14 .no) = .clear := by decide
example : check_d3f68cd1e21b_134 (List.replicate 14 .unknown) = .pending := by decide
example : check_d3f68cd1e21b_134 (List.replicate 13 .yes) = .wrongCount := by decide

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文
第一百四十五条　有下列行为之一的，由公安机关交通管理部门处以二千元罚款：
（一）未取得机动车驾驶证、机动车驾驶证被吊销或者被暂扣期间驾驶机动车，驾驶与驾驶证载明的准驾车型不相符合的车辆的；
（二）造成交通事故后逃逸，尚不构成犯罪的；
（三）非法安装、使用警车、消防车、救护车、工程救险车警报器、标志灯具的，非法喷涂专用的或者与其相类似的标志图案的；
（四）驾驶拼装、改装的机动车或者已达到报废标准的机动车上道路行驶的；
（五）驾驶机动车互相追逐、竞驶、频繁变更车道或者实施其他危害道路交通安全行为，尚不构成犯罪的。
摩托车、拖拉机驾驶人有前款第一项所列行为的，处以五百元罚款。
列举情形之一 · 「有下列行为之一的，由公安机关交通管理部门处以二千元罚款：」
-/
def check_d3f68cd1e21b_145 := review .alternative 5
theorem rule_d3f68cd1e21b_145 (xs : List Item) :
    check_d3f68cd1e21b_145 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_d3f68cd1e21b_145 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_d3f68cd1e21b_145 (List.replicate 5 .no) = .clear := by decide
example : check_d3f68cd1e21b_145 (List.replicate 5 .unknown) = .pending := by decide
example : check_d3f68cd1e21b_145 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文
第二条　在本省行政区域内从事道路运输经营、道路运输相关业务及其管理活动的，适用本条例。
本条例所称道路运输经营，包括公共汽（电）车客运、班线客运、包车客运、旅游客运、出租汽车客运等道路旅客运输经营（以下简称客运经营）和道路货物运输经营（以下简称货运经营）。
本条例所称道路运输相关业务，包括道路运输站（场）经营、机动车维修经营、机动车驾驶员培训和汽车租赁经营。
本条例所称管理活动是指县级以上人民政府对道路运输业发展制定相关政策，交通运输主管部门、道路运输管理机构对道路运输经营者经营许可办理、经营行为监督、为公众运输提供的社会化服务以及县级以上人民政府的有关部门按照各自职责，对道路运输进行管理的相关工作。
地域和事项 · 「在本省行政区域内从事道路运输经营、道路运输相关业务及其管理活动的，适用本条例。」
-/
def domain_12453068b92d_2 : Domain := ⟨"黑龙江省", "", "从事道路运输经营、道路运输相关业务及其管理活动的", false⟩
def check_12453068b92d_2 := route domain_12453068b92d_2
theorem rule_12453068b92d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_12453068b92d_2 p c fact other = .included ↔ territory domain_12453068b92d_2 p c ∧
    fact domain_12453068b92d_2.subject = .yes ∧ (domain_12453068b92d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_12453068b92d_2 p c fact other
example : check_12453068b92d_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_12453068b92d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_12453068b92d_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文
第二十五条　出租汽车客运经营者应当遵守下列规定：
（一）合理设置出租汽车交接班时间；
（二）不得擅自暂停、终止出租汽车经营；
（三）不得非法转让出租汽车客运经营权；
（四）不得聘用不符合法定条件的驾驶人员从事出租汽车运营；
（五）不得从事班线客运；
（六）依法应当遵守的其他规定。
分项义务 · 「出租汽车客运经营者应当遵守下列规定：」
-/
def check_12453068b92d_25 := review .obligation 6
theorem rule_12453068b92d_25 (xs : List Item) :
    check_12453068b92d_25 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_12453068b92d_25 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_12453068b92d_25 (List.replicate 6 .yes) = .clear := by decide
example : check_12453068b92d_25 (List.replicate 6 .unknown) = .pending := by decide
example : check_12453068b92d_25 (List.replicate 5 .no) = .wrongCount := by decide

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文
第二十六条　出租汽车客运驾驶人员应当遵守下列规定：
（一）在车辆醒目位置放置服务监督标志；
（二）使用经检定合格的客运出租汽车计价器，不得擅自改动、串用计价器，不得破坏计价器准确度；
（三）收取运费不得超过计价器明示的金额，并给付收费票据，但价格主管部门核准可以收取的其他费用除外；
（四）运营起始地和目的地至少有一端在核定的经营区域内；
（五）交接班前在车辆明显位置明示交接班时段和去向；
（六）不得途中甩客、倒客、故意绕道，未经乘客允许不得搭载其他乘客；
（七）不得利用车载通讯设施传播、接听与营运无关的信息；
（八）不得显示空车时拒绝载客，不得在运载乘客时显示空车信号；
（九）依法应当遵守的其他规定。
分项义务 · 「出租汽车客运驾驶人员应当遵守下列规定：」
-/
def check_12453068b92d_26 := review .obligation 9
theorem rule_12453068b92d_26 (xs : List Item) :
    check_12453068b92d_26 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_12453068b92d_26 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_12453068b92d_26 (List.replicate 9 .yes) = .clear := by decide
example : check_12453068b92d_26 (List.replicate 9 .unknown) = .pending := by decide
example : check_12453068b92d_26 (List.replicate 8 .no) = .wrongCount := by decide

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文
第五十二条　汽车租赁经营者应当遵守下列规定：
（一）在经营场所显著位置公布服务项目、收费标准、租车流程以及监督电话；
（二）与承租人签订租赁合同；
（三）按照规定进行车辆安全技术检验，对车辆进行维护保养，保证车辆技术性能良好、符合安全行驶条件；
（四）建立租赁经营管理档案和车辆管理档案；
（五）将车辆租给持有相应机动车驾驶证的承租人；
（六）不得以提供驾驶劳务等方式从事或者变相从事道路运输经营；
（七）依法应当遵守的其他规定。
分项义务 · 「汽车租赁经营者应当遵守下列规定：」
-/
def check_12453068b92d_52 := review .obligation 7
theorem rule_12453068b92d_52 (xs : List Item) :
    check_12453068b92d_52 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_12453068b92d_52 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_12453068b92d_52 (List.replicate 7 .yes) = .clear := by decide
example : check_12453068b92d_52 (List.replicate 7 .unknown) = .pending := by decide
example : check_12453068b92d_52 (List.replicate 6 .no) = .wrongCount := by decide

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文
第五十三条　汽车承租人应当随车携带承租车辆的相关手续，不得实施下列行为：
（一）利用承租车辆从事违法活动；
（二）将承租车辆抵押、变卖、转租；
（三）将承租车辆转交给未持相应机动车驾驶证的人员驾驶；
（四）依法应当禁止的其他行为。
分项禁止 · 「汽车承租人应当随车携带承租车辆的相关手续，不得实施下列行为：」
-/
def check_12453068b92d_53 := review .prohibition 4
theorem rule_12453068b92d_53 (xs : List Item) :
    check_12453068b92d_53 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_12453068b92d_53 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_12453068b92d_53 (List.replicate 4 .no) = .clear := by decide
example : check_12453068b92d_53 (List.replicate 4 .unknown) = .pending := by decide
example : check_12453068b92d_53 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《黑龙江省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2ecdad33205
原文
第三十六条　经营快递业务的企业及其从业人员不得从事下列行为：
（一）相互串通操纵市场价格，损害其他企业或者用户的合法权益；
（二）冒用他人名称、商标标识和企业标识，扰乱市场经营秩序；
（三）冒领、私自开拆、隐匿、毁弃、扣留、倒卖或者非法检查快件；
（四）将信件打包作为包裹寄递；
（五）违法泄露在从事快递服务过程中知悉的用户信息；
（六）法律、法规禁止的其他行为。
分项禁止 · 「经营快递业务的企业及其从业人员不得从事下列行为：」
-/
def check_1189bf0ba1b8_36 := review .prohibition 6
theorem rule_1189bf0ba1b8_36 (xs : List Item) :
    check_1189bf0ba1b8_36 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_1189bf0ba1b8_36 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_1189bf0ba1b8_36 (List.replicate 6 .no) = .clear := by decide
example : check_1189bf0ba1b8_36 (List.replicate 6 .unknown) = .pending := by decide
example : check_1189bf0ba1b8_36 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《黑龙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb36ba7b7f03
原文
第二条　在本省行政区域内从事地震监测预报、地震灾害预防、地震应急救援、地震灾后安置和恢复重建等防震减灾活动，适用本条例。
地域和事项 · 「在本省行政区域内从事地震监测预报、地震灾害预防、地震应急救援、地震灾后安置和恢复重建等防震减灾活动，适用本条例。」
-/
def domain_8120980145dc_2 : Domain := ⟨"黑龙江省", "", "从事地震监测预报、地震灾害预防、地震应急救援、地震灾后安置和恢复重建等防震减灾活动", false⟩
def check_8120980145dc_2 := route domain_8120980145dc_2
theorem rule_8120980145dc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8120980145dc_2 p c fact other = .included ↔ territory domain_8120980145dc_2 p c ∧
    fact domain_8120980145dc_2.subject = .yes ∧ (domain_8120980145dc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8120980145dc_2 p c fact other
example : check_8120980145dc_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_8120980145dc_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8120980145dc_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb36ba7b7f03
原文
第十八条　新建、扩建、改建建设工程，应当达到抗震设防要求。除按照规定应当由国家地震工作主管部门确定抗震设防要求外，其他抗震设防要求的确定应当遵守下列规定：
（一）重大建设工程、可能发生严重次生灾害的建设工程和其他重要建设工程，应当进行地震安全性评价，并由省地震工作管理部门根据地震安全性评价结果确定抗震设防要求；
（二）一般建设工程按照地震动参数区划图或者地震小区划结果确定抗震设防要求，在尚未开展地震小区划工作的城市或者地区由市级地震工作管理部门按照国家颁布的地震动参数区划图确定抗震设防要求；
（三）学校、医院等人员密集场所的建设工程，应当高于当地房屋建筑的抗震设防要求一档进行设计和施工。
分项义务 · 「除按照规定应当由国家地震工作主管部门确定抗震设防要求外，其他抗震设防要求的确定应当遵守下列规定：」
-/
def check_8120980145dc_18 := review .obligation 3
theorem rule_8120980145dc_18 (xs : List Item) :
    check_8120980145dc_18 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_8120980145dc_18 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_8120980145dc_18 (List.replicate 3 .yes) = .clear := by decide
example : check_8120980145dc_18 (List.replicate 3 .unknown) = .pending := by decide
example : check_8120980145dc_18 (List.replicate 2 .no) = .wrongCount := by decide

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文
第十四条　协商代表应当履行下列义务：
（一）协助维护本单位正常的生产、工作秩序；
（二）保守在协商过程中知悉的国家秘密和用人单位的商业秘密；
（三）遵守协商双方约定的纪律，不得散布或者传播协商过程中的信息。
职工协商代表应当为提出协商意见和建议的职工保守秘密。
分项义务 · 「协商代表应当履行下列义务：」
-/
def check_13379cd1c1cf_14 := review .obligation 3
theorem rule_13379cd1c1cf_14 (xs : List Item) :
    check_13379cd1c1cf_14 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_13379cd1c1cf_14 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_13379cd1c1cf_14 (List.replicate 3 .yes) = .clear := by decide
example : check_13379cd1c1cf_14 (List.replicate 3 .unknown) = .pending := by decide
example : check_13379cd1c1cf_14 (List.replicate 2 .no) = .wrongCount := by decide

/- 《黑龙江省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806dc9e4899
原文
第二条　本省行政区域内非物质文化遗产的保护、保存和开发利用等活动，适用本条例。
地域和事项 · 「本省行政区域内非物质文化遗产的保护、保存和开发利用等活动，适用本条例。」
-/
def domain_6ca64c738f2d_2 : Domain := ⟨"黑龙江省", "", "非物质文化遗产的保护、保存和开发利用等活动", false⟩
def check_6ca64c738f2d_2 := route domain_6ca64c738f2d_2
theorem rule_6ca64c738f2d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6ca64c738f2d_2 p c fact other = .included ↔ territory domain_6ca64c738f2d_2 p c ∧
    fact domain_6ca64c738f2d_2.subject = .yes ∧ (domain_6ca64c738f2d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6ca64c738f2d_2 p c fact other
example : check_6ca64c738f2d_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_6ca64c738f2d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6ca64c738f2d_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806dc9e4899
原文
第十二条　省人民政府可以从省级代表性项目名录中遴选具有重大历史、文学、艺术、科学价值的非物质文化遗产项目，向国务院文化主管部门推荐列入国家级代表性项目名录，并提出申报联合国教科文组织人类非物质文化遗产代表作名录、急需保护的非物质文化遗产名录等国家候选项目的建议。
县级以上人民政府可以将本级代表性项目名录中的项目，推荐列入上一级代表性项目名录。推荐时应当提交下列材料：
（一）项目介绍，包括项目的名称、历史、现状和价值；
（二）传承情况介绍，包括传承范围、传承谱系、传承人的技艺水平、传承活动的社会影响；
（三）保护要求，包括保护应当达到的目标和采取的措施、步骤、管理制度；
（四）其他有助于说明项目的视听资料等材料。
公民、法人和其他组织认为某项非物质文化遗产符合列入代表性项目名录条件的，可以向县级以上人民政府文化主管部门提出列入代表性项目名录的建议，并提交前款所列材料。
分项义务 · 「推荐时应当提交下列材料：」
-/
def check_6ca64c738f2d_12 := review .obligation 4
theorem rule_6ca64c738f2d_12 (xs : List Item) :
    check_6ca64c738f2d_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_6ca64c738f2d_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_6ca64c738f2d_12 (List.replicate 4 .yes) = .clear := by decide
example : check_6ca64c738f2d_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_6ca64c738f2d_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《黑龙江省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806dc9e4899
原文
第十七条　县级以上人民政府文化主管部门对本级人民政府批准公布的代表性项目，可以认定代表性传承人。
代表性传承人应当符合下列条件：
（一）熟练掌握其传承的代表性项目；
（二）在特定领域内具有代表性，并在一定区域内具有较大影响；
（三）积极开展传承活动，培养传承人才。
仅从事非物质文化遗产资料收集、整理、研究的人员以及不直接从事代表性项目传承活动的其他人员，不得被认定为代表性传承人。
分项义务 · 「代表性传承人应当符合下列条件：」
-/
def check_6ca64c738f2d_17 := review .obligation 3
theorem rule_6ca64c738f2d_17 (xs : List Item) :
    check_6ca64c738f2d_17 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_6ca64c738f2d_17 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_6ca64c738f2d_17 (List.replicate 3 .yes) = .clear := by decide
example : check_6ca64c738f2d_17 (List.replicate 3 .unknown) = .pending := by decide
example : check_6ca64c738f2d_17 (List.replicate 2 .no) = .wrongCount := by decide

/- 《黑龙江省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806dc9e4899
原文
第二十条　代表性传承人应当履行下列义务：
（一）采取收徒、培训、办学等方式传授技艺，培养传承人；
（二）妥善整理、保存相关的实物、资料；
（三）配合进行非物质文化遗产调查；
（四）在开发利用过程中保持核心技艺的真实性，具有传统工艺流程的，保持其整体性；
（五）参与非物质文化遗产公益性宣传。
分项义务 · 「代表性传承人应当履行下列义务：」
-/
def check_6ca64c738f2d_20 := review .obligation 5
theorem rule_6ca64c738f2d_20 (xs : List Item) :
    check_6ca64c738f2d_20 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_6ca64c738f2d_20 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_6ca64c738f2d_20 (List.replicate 5 .yes) = .clear := by decide
example : check_6ca64c738f2d_20 (List.replicate 5 .unknown) = .pending := by decide
example : check_6ca64c738f2d_20 (List.replicate 4 .no) = .wrongCount := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文
第六条　县级以上人民政府设立食品安全委员会，履行下列职责：
（一）贯彻落实党中央、国务院关于食品安全工作的重大方针政策，分析食品安全形势，研究制定食品安全规划和措施，部署食品安全工作；
（二）统筹协调指导本行政区域食品安全工作，督促本级人民政府有关部门和下级人民政府履行食品安全工作职责，落实食品安全属地管理责任；
（三）督促检查重大食品安全政策的落实；
（四）按照职责统筹协调指导食品安全突发事件应对、违法案件调查处理和新闻发布等工作；
（五）本级人民政府规定的其他职责。
食品安全委员会下设食品安全委员会办公室，负责食品安全委员会日常工作。
分项义务 · 「县级以上人民政府设立食品安全委员会，履行下列职责：」
-/
def check_0060519ef94d_6 := review .obligation 5
theorem rule_0060519ef94d_6 (xs : List Item) :
    check_0060519ef94d_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_0060519ef94d_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_0060519ef94d_6 (List.replicate 5 .yes) = .clear := by decide
example : check_0060519ef94d_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_0060519ef94d_6 (List.replicate 4 .no) = .wrongCount := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文
第三十二条　除应当符合食品安全法第三十三条规定外，食品生产经营还应当符合下列要求：
（一）食品生产经营场所内不得生产、存放有毒、有害及容易造成食品污染的物品；
（二）食品添加剂销售场所内不得存放化工原料等非食用物质；
（三）贮存食品和食品原料的库房应当设架分类存放，并保持通风干燥；
（四）食品生产经营设备或者设施应当定期维护，及时清洗，保持清洁卫生；
（五）食品原料、半成品、成品的盛放容器、包装材料，加工操作工具、设备，应当符合食品安全要求；
（六）接触直接入口食品的生产经营人员上岗时不得佩戴影响食品安全的饰物；
（七）采取有效措施防止食品加工机具的润滑剂污染食品；
（八）生产销售散装食品，应当在散装食品的容器、外包装上标明食品名称、生产日期或者生产批号、保质期，以及生产者名称、地址、联系方式等信息；
（九）将不同生产日期或者生产批号的散装食品混装销售的，应当标注最早的生产日期和最先到期的保质期；
（十）拆零销售食品的，原包装应当保存至销售完毕；
（十一）通过第三方平台或者自建网站销售食品的，应当在商品详情界面明示食品名称、配料表、保质期，以及生产者名称、地址、联系方式等信息。
食品生产经营者应当严格按照产品执行标准组织生产，生产经营的食品除符合食品安全标准以外，还应当符合产品明示标准和标签标注明示要求，确保产品各项质量指标合格。
分项义务 · 「除应当符合食品安全法第三十三条规定外，食品生产经营还应当符合下列要求：」
-/
def check_0060519ef94d_32 := review .obligation 11
theorem rule_0060519ef94d_32 (xs : List Item) :
    check_0060519ef94d_32 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_0060519ef94d_32 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_0060519ef94d_32 (List.replicate 11 .yes) = .clear := by decide
example : check_0060519ef94d_32 (List.replicate 11 .unknown) = .pending := by decide
example : check_0060519ef94d_32 (List.replicate 10 .no) = .wrongCount := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文
第四十六条　餐饮服务提供者应当严格执行进货查验、加工操作、清洗消毒、人员管理等规定。鼓励餐饮服务提供者通过“互联网+明厨亮灶”等方式，展示食品加工过程，接受社会监督；使用环保可降解的容器、餐具、饮具和包装材料；使用预制菜作为原料制作食品的，应当在菜单、点餐页面公示预制菜的品名、主要原料、生产者等信息。
餐饮配送应当遵守下列规定：
（一）盛放食品的容器、餐具、饮具和包装材料应当无毒、清洁，符合食品安全标准和相关要求；
（二）送餐包、箱等配送容器、工具和设备应当安全、无害，并定期清洁、消毒；
（三）送餐时应当有防止灰尘、雨水、蚊蝇等污染食品的措施；
（四）配送直接入口食品和非直接入口食品、需低温保存的食品和热食品应当分隔，采取有效措施防止直接入口食品污染，并保证食品温度符合食品安全要求；
（五）容器和包装应当严密，通过加贴封签或者其他方式，避免送餐人员直接接触食品；
（六）在容器、包装或者随附单据上，标注制作时间、保质期或者食用时间提示、经营者名称和联系方式等信息；
（七）法律、法规、规章规定的其他要求。
分项义务 · 「餐饮配送应当遵守下列规定：」
-/
def check_0060519ef94d_46 := review .obligation 7
theorem rule_0060519ef94d_46 (xs : List Item) :
    check_0060519ef94d_46 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_0060519ef94d_46 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_0060519ef94d_46 (List.replicate 7 .yes) = .clear := by decide
example : check_0060519ef94d_46 (List.replicate 7 .unknown) = .pending := by decide
example : check_0060519ef94d_46 (List.replicate 6 .no) = .wrongCount := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文
第七十五条　食品生产加工小作坊生产，应当落实食品安全法关于食品生产加工原辅材料采购验证及记录、生产过程控制、出厂检验等制度要求，并符合本条例第三十二条第一款第一项、第三项、第五项至第十一项的规定，同时还应当符合下列要求：
（一）使用的原辅材料、食品添加剂和食品相关产品符合食品安全标准；
（二）食品添加剂的使用符合相关规定；
（三）按照保证食品安全的要求贮存食品及原辅材料，及时清理变质或者超过保质期的食品及原辅材料；
（四）生产过程中防止生、熟食品和原辅材料、半成品、成品的交叉污染；
（五）用水符合国家规定的生活饮用水卫生标准；
（六）法律、法规和食品安全标准规定的其他要求。
分项义务 · 「食品生产加工小作坊生产，应当落实食品安全法关于食品生产加工原辅材料采购验证及记录、生产过程控制、出厂检验等制度要求，并符合本条例第三十二条第一款第一项、第三项、第五项至第十一项的规定，同时还应当符合下列要求：」
-/
def check_0060519ef94d_75 := review .obligation 6
theorem rule_0060519ef94d_75 (xs : List Item) :
    check_0060519ef94d_75 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_0060519ef94d_75 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_0060519ef94d_75 (List.replicate 6 .yes) = .clear := by decide
example : check_0060519ef94d_75 (List.replicate 6 .unknown) = .pending := by decide
example : check_0060519ef94d_75 (List.replicate 5 .no) = .wrongCount := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文
第七十九条　食品小经营应当符合下列要求：
（一）食品经营、贮存场所环境整洁；
（二）餐具、饮具、食品容器、工具和设备应当安全、无害，保持清洁；
（三）配备符合食品贮存温度要求的设备设施；
（四）使用的食品原料、食品添加剂和食品相关产品符合国家规定和食品安全标准；
（五）按照规定使用食品添加剂；
（六）食品加工销售人员应当保持个人卫生，加工销售食品时，应当穿戴整洁的工作服、帽等；
（七）用水符合国家规定的生活饮用水卫生标准；
（八）法律、法规和食品安全标准规定的其他要求。
分项义务 · 「食品小经营应当符合下列要求：」
-/
def check_0060519ef94d_79 := review .obligation 8
theorem rule_0060519ef94d_79 (xs : List Item) :
    check_0060519ef94d_79 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_0060519ef94d_79 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_0060519ef94d_79 (List.replicate 8 .yes) = .clear := by decide
example : check_0060519ef94d_79 (List.replicate 8 .unknown) = .pending := by decide
example : check_0060519ef94d_79 (List.replicate 7 .no) = .wrongCount := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文
第八十一条　校外托管机构食品经营除符合本条例第三十二条规定以外，还应当符合下列要求：
（一）实行分餐制；
（二）每餐食品成品应当按照相关要求留样，并保存留样记录；
（三）不得制售冷食类食品、生食类食品，不得加工制作四季豆、鲜黄花菜、野生蘑菇、发芽马铃薯等高风险食品。
分项义务 · 「校外托管机构食品经营除符合本条例第三十二条规定以外，还应当符合下列要求：」
-/
def check_0060519ef94d_81 := review .obligation 3
theorem rule_0060519ef94d_81 (xs : List Item) :
    check_0060519ef94d_81 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_0060519ef94d_81 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_0060519ef94d_81 (List.replicate 3 .yes) = .clear := by decide
example : check_0060519ef94d_81 (List.replicate 3 .unknown) = .pending := by decide
example : check_0060519ef94d_81 (List.replicate 2 .no) = .wrongCount := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文
第八十四条　设区的市级、县级人民政府应当指定部门或者机构对食品摊区进行管理。
被指定管理食品摊区的部门或者机构履行下列职责：
（一）对食品摊贩予以登记，发放食品摊贩登记卡，并将登记信息告知市场监督管理部门以及乡镇人民政府或者街道办事处；
（二）合理划分食品经营区域；
（三）设置标识牌，标明摊区名称、管理单位、经营时段；
（四）提供必要的卫生设施，保持食品摊区卫生整洁，督促食品摊贩对直接入口食品采取防尘、防蝇、防虫等防范措施；
（五）设立食品安全管理人员，建立食品安全管理制度和摊区食品经营规范；
（六）检查督促食品摊贩遵守摊区食品经营规范；
（七）发现食品安全问题及时向市场监督管理部门报告，并配合开展核查处置。
分项义务 · 「被指定管理食品摊区的部门或者机构履行下列职责：」
-/
def check_0060519ef94d_84 := review .obligation 7
theorem rule_0060519ef94d_84 (xs : List Item) :
    check_0060519ef94d_84 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_0060519ef94d_84 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_0060519ef94d_84 (List.replicate 7 .yes) = .clear := by decide
example : check_0060519ef94d_84 (List.replicate 7 .unknown) = .pending := by decide
example : check_0060519ef94d_84 (List.replicate 6 .no) = .wrongCount := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文
第八十九条　设区的市级、县级人民政府市场监督管理部门负责食品摊区食品安全监督管理，履行下列职责：
（一）对食品摊区管理单位食品安全管理人员进行食品安全监督管理业务培训；
（二）定期对食品摊区进行食品安全监督检查；
（三）对食品摊区内食品、食用农产品进行抽样检验；
（四）对食品摊贩违法经营行为及时组织核查处置；
（五）建立食品摊贩不良信用记录档案，对其增加监督检查频次。
设区的市级、县级人民政府市场监督管理部门在监督检查中发现食品摊贩违反本条例规定的经营行为，属于其他被指定管理食品摊区的部门或者机构职责的，应当及时向其通报。
县级以上人民政府城市管理执法部门负责对食品摊贩擅自占用城市道路、人行过街天桥和地下通道、广场周边等户外公共场所摆摊设点的经营行为进行依法查处。
分项义务 · 「设区的市级、县级人民政府市场监督管理部门负责食品摊区食品安全监督管理，履行下列职责：」
-/
def check_0060519ef94d_89 := review .obligation 5
theorem rule_0060519ef94d_89 (xs : List Item) :
    check_0060519ef94d_89 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_0060519ef94d_89 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_0060519ef94d_89 (List.replicate 5 .yes) = .clear := by decide
example : check_0060519ef94d_89 (List.replicate 5 .unknown) = .pending := by decide
example : check_0060519ef94d_89 (List.replicate 4 .no) = .wrongCount := by decide

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文
第二条　本省行政区域内高速公路的管理、养护、收费、服务、经营和使用，适用本条例。
地域和事项 · 「本省行政区域内高速公路的管理、养护、收费、服务、经营和使用，适用本条例。」
-/
def domain_41a05fc83c29_2 : Domain := ⟨"黑龙江省", "", "高速公路的管理、养护、收费、服务、经营和使用", false⟩
def check_41a05fc83c29_2 := route domain_41a05fc83c29_2
theorem rule_41a05fc83c29_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_41a05fc83c29_2 p c fact other = .included ↔ territory domain_41a05fc83c29_2 p c ∧
    fact domain_41a05fc83c29_2.subject = .yes ∧ (domain_41a05fc83c29_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_41a05fc83c29_2 p c fact other
example : check_41a05fc83c29_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_41a05fc83c29_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_41a05fc83c29_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文
第二十七条　高速公路服务区经营者应当公开服务内容、标准、价格，依法经营，诚实守信，文明服务，禁止下列行为：
（一）擅自扩大服务收费范围、提高服务收费标准；
（二）强制他人接受有偿服务；
（三）刁难、勒索和敲诈司乘人员；
（四）收费不开具合法有效的票据；
（五）其他违法、违规行为。
高速公路服务区所在地有关行政主管部门应当依法加强对服务区治安、食品安全、环保、经营和服务的监督管理。
分项禁止 · 「高速公路服务区经营者应当公开服务内容、标准、价格，依法经营，诚实守信，文明服务，禁止下列行为：」
-/
def check_41a05fc83c29_27 := review .prohibition 5
theorem rule_41a05fc83c29_27 (xs : List Item) :
    check_41a05fc83c29_27 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_41a05fc83c29_27 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_41a05fc83c29_27 (List.replicate 5 .no) = .clear := by decide
example : check_41a05fc83c29_27 (List.replicate 5 .unknown) = .pending := by decide
example : check_41a05fc83c29_27 (List.replicate 4 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
