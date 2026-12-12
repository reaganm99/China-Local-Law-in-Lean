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

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文
第八条　自贸试验区各片区管理机构（以下简称片区管理机构）行使市级相关管理权限，负责片区改革试验的具体事务，履行下列职责：
（一）负责实施《中国（湖北）自由贸易试验区总体方案》，落实国家和省、市有关自贸试验区的各项政策措施；
（二）组织实施自贸试验区各项发展规划，协调推进改革试点任务和重大投资建设项目；
（三）负责自贸试验区内投资贸易、金融服务、科技创新、生态环境保护、产业发展、人才支撑、市场监管等有关工作；
（四）协调海关、边防、金融、税务等部门在自贸试验区的相关事务；
（五）依法履行知识产权保护职责，配合做好反垄断审查、国家安全审查；
（六）建立综合统计制度和信息发布机制，及时发布自贸试验区相关信息；
（七）履行省、市人民政府赋予的其他职责。
分项义务 · 「自贸试验区各片区管理机构（以下简称片区管理机构）行使市级相关管理权限，负责片区改革试验的具体事务，履行下列职责：」
-/
def check_42a3bf1a96dd_8 := review .obligation 7
theorem rule_42a3bf1a96dd_8 (xs : List Item) :
    check_42a3bf1a96dd_8 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_42a3bf1a96dd_8 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_42a3bf1a96dd_8 (List.replicate 7 .yes) = .clear := by decide
example : check_42a3bf1a96dd_8 (List.replicate 7 .unknown) = .pending := by decide
example : check_42a3bf1a96dd_8 (List.replicate 6 .no) = .wrongCount := by decide

/- 《湖北省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282eb55d721f
原文
第二条　本条例适用于本省行政区域内专利的创造、运用、保护、服务和管理等活动。
地域和事项 · 「本条例适用于本省行政区域内专利的创造、运用、保护、服务和管理等活动。」
-/
def domain_5516b293877e_2 : Domain := ⟨"湖北省", "", "专利的创造、运用、保护、服务和管理等活动", false⟩
def check_5516b293877e_2 := route domain_5516b293877e_2
theorem rule_5516b293877e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5516b293877e_2 p c fact other = .included ↔ territory domain_5516b293877e_2 p c ∧
    fact domain_5516b293877e_2.subject = .yes ∧ (domain_5516b293877e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5516b293877e_2 p c fact other
example : check_5516b293877e_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_5516b293877e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5516b293877e_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171245662d83392
原文
第二条　本条例适用于本省行政区域内乡村振兴战略的实施、保障及监督等工作。
地域和事项 · 「本条例适用于本省行政区域内乡村振兴战略的实施、保障及监督等工作。」
-/
def domain_e980e999d395_2 : Domain := ⟨"湖北省", "", "乡村振兴战略的实施、保障及监督等工作", false⟩
def check_e980e999d395_2 := route domain_e980e999d395_2
theorem rule_e980e999d395_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e980e999d395_2 p c fact other = .included ↔ territory domain_e980e999d395_2 p c ∧
    fact domain_e980e999d395_2.subject = .yes ∧ (domain_e980e999d395_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e980e999d395_2 p c fact other
example : check_e980e999d395_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_e980e999d395_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e980e999d395_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804de374683
原文
第九条　乡镇人民代表大会主席、副主席履行下列职责：
（一）负责联系本级人民代表大会代表，根据主席团的安排组织代表开展活动，为代表履职提供服务保障；
（二）受理代表和人民群众的来信、来访，反映代表和人民群众对乡镇人民政府工作的建议、批评和意见；
（三）指导代表组建代表小组，建设代表活动场所；
（四）受理代表在闭会期间提出的建议、批评和意见，督办代表建议办理工作，向主席团报告代表建议交办情况，并印发下一次人民代表大会会议；
（五）组织代表参加履职学习培训；
（六）负责处理主席团的日常工作；
（七）召集并主持主席团会议，协调安排主席团成员做好主席团的各项工作；
（八）负责处理上级人民代表大会及其常务委员会委托的其他事项。
分项义务 · 「乡镇人民代表大会主席、副主席履行下列职责：」
-/
def check_520d7301fdcd_9 := review .obligation 8
theorem rule_520d7301fdcd_9 (xs : List Item) :
    check_520d7301fdcd_9 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_520d7301fdcd_9 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_520d7301fdcd_9 (List.replicate 8 .yes) = .clear := by decide
example : check_520d7301fdcd_9 (List.replicate 8 .unknown) = .pending := by decide
example : check_520d7301fdcd_9 (List.replicate 7 .no) = .wrongCount := by decide

/- 《湖北省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804de374683
原文
第十一条　乡镇人民代表大会主席团在本级人民代表大会会议期间履行下列职责：
（一）主持人民代表大会会议；
（二）提出会议议程草案、选举办法草案和代表议案及建议、批评和意见处理办法草案，提请人民代表大会审议通过；
（三）提出议案、罢免案；
（四）提名乡镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长人选，向代表如实介绍候选人情况，并主持人民代表大会选举工作；
（五）提出各项决议、决定草案，提请人民代表大会审议和表决；
（六）处理代表提出的议案、质询案、罢免案等有关事项；
（七）将会议期间代表提出的建议、批评和意见转交有关机关和组织研究办理并答复代表；
（八）法律、法规规定会议期间应当由主席团负责处理的其他事项。
分项义务 · 「乡镇人民代表大会主席团在本级人民代表大会会议期间履行下列职责：」
-/
def check_520d7301fdcd_11 := review .obligation 8
theorem rule_520d7301fdcd_11 (xs : List Item) :
    check_520d7301fdcd_11 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_520d7301fdcd_11 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_520d7301fdcd_11 (List.replicate 8 .yes) = .clear := by decide
example : check_520d7301fdcd_11 (List.replicate 8 .unknown) = .pending := by decide
example : check_520d7301fdcd_11 (List.replicate 7 .no) = .wrongCount := by decide

/- 《湖北省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804de374683
原文
第十二条　乡镇人民代表大会主席团在本级人民代表大会闭会期间履行下列职责：
（一）选择关系本行政区域人民群众切身利益和社会普遍关注的问题，有计划地安排代表听取和讨论本级人民政府的专项工作报告，开展视察、调研、执法检查和工作评议等活动；
（二）根据代表的要求，联系安排本级或者上级人民代表大会代表持代表证就地进行视察、约见本级国家机关负责人；
（三）听取、反映代表和人民群众对本级人民政府工作的建议、批评和意见；
（四）将闭会期间代表提出的建议、批评和意见转交有关机关和组织研究办理，并督促其将研究办理情况及时答复代表；
（五）督促乡镇人民政府依法办理代表提出的建议、批评和意见，听取和审议办理情况的报告，印发下一次人民代表大会会议，并向社会公开；
（六）定期组织代表向原选区选民报告履职情况；
（七）在换届选举和补选代表时，根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，并公布代表名单；
（八）组织开展代表接待选民、代表培训等活动，建立网络工作平台，公示代表信息，协调组织代表联系人民群众；
（九）建立代表履职档案，收集代表履职情况，并向社会公开；
（十）负责筹备、召集下一次人民代表大会会议；
（十一）督促乡镇人民政府做好提交大会审议的工作报告和有关议案的准备工作；
（十二）办理本级人民代表大会和上级人民代表大会及其常务委员会交办或者委托的其他事项。
分项义务 · 「乡镇人民代表大会主席团在本级人民代表大会闭会期间履行下列职责：」
-/
def check_520d7301fdcd_12 := review .obligation 12
theorem rule_520d7301fdcd_12 (xs : List Item) :
    check_520d7301fdcd_12 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_520d7301fdcd_12 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_520d7301fdcd_12 (List.replicate 12 .yes) = .clear := by decide
example : check_520d7301fdcd_12 (List.replicate 12 .unknown) = .pending := by decide
example : check_520d7301fdcd_12 (List.replicate 11 .no) = .wrongCount := by decide

/- 《湖北省交通建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a77142905
原文
第二条　本省行政区域内从事新建与改建等级公路、水运工程及其配套设施工程建设活动，适用本条例。
地域和事项 · 「本省行政区域内从事新建与改建等级公路、水运工程及其配套设施工程建设活动，适用本条例。」
-/
def domain_23f9fa0dddb8_2 : Domain := ⟨"湖北省", "", "从事新建与改建等级公路、水运工程及其配套设施工程建设活动", false⟩
def check_23f9fa0dddb8_2 := route domain_23f9fa0dddb8_2
theorem rule_23f9fa0dddb8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_23f9fa0dddb8_2 p c fact other = .included ↔ territory domain_23f9fa0dddb8_2 p c ∧
    fact domain_23f9fa0dddb8_2.subject = .yes ∧ (domain_23f9fa0dddb8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_23f9fa0dddb8_2 p c fact other
example : check_23f9fa0dddb8_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_23f9fa0dddb8_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_23f9fa0dddb8_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省交通建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a77142905
原文
第九条　进入交通建设市场的从业单位必须具备下列条件：
（一）有从事交通建设经营范围的营业执照；
（二）有相应等级的建筑业企业资质证书；
（三）从事交通建设的业绩和信誉良好；
（四）有相应的人员、设备和资金。
禁止将交通建设项目发包给不具备上述条件的从业单位。
分项义务 · 「进入交通建设市场的从业单位必须具备下列条件：」
-/
def check_23f9fa0dddb8_9 := review .obligation 4
theorem rule_23f9fa0dddb8_9 (xs : List Item) :
    check_23f9fa0dddb8_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_23f9fa0dddb8_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_23f9fa0dddb8_9 (List.replicate 4 .yes) = .clear := by decide
example : check_23f9fa0dddb8_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_23f9fa0dddb8_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《湖北省人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c25aaf
原文
第二条　本省行政区域内人体器官捐献及其有关活动，适用本条例。
本条例所称人体器官捐献，是指自愿、无偿提供具有特定生理功能的心脏、肺脏、肝脏、肾脏、胰腺或者小肠等人体器官的全部或者部分用于移植的活动。
地域和事项 · 「本省行政区域内人体器官捐献及其有关活动，适用本条例。」
-/
def domain_f66958f37e39_2 : Domain := ⟨"湖北省", "", "人体器官捐献及其有关活动", false⟩
def check_f66958f37e39_2 := route domain_f66958f37e39_2
theorem rule_f66958f37e39_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f66958f37e39_2 p c fact other = .included ↔ territory domain_f66958f37e39_2 p c ∧
    fact domain_f66958f37e39_2.subject = .yes ∧ (domain_f66958f37e39_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f66958f37e39_2 p c fact other
example : check_f66958f37e39_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_f66958f37e39_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f66958f37e39_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cfa583d0e06
原文
第二条　本条例适用于本省行政区域内人力资源市场的培育、规范、服务和监督管理。
地域和事项 · 「本条例适用于本省行政区域内人力资源市场的培育、规范、服务和监督管理。」
-/
def domain_e89c8cff8cf9_2 : Domain := ⟨"湖北省", "", "人力资源市场的培育、规范、服务和监督管理", false⟩
def check_e89c8cff8cf9_2 := route domain_e89c8cff8cf9_2
theorem rule_e89c8cff8cf9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e89c8cff8cf9_2 p c fact other = .included ↔ territory domain_e89c8cff8cf9_2 p c ∧
    fact domain_e89c8cff8cf9_2.subject = .yes ∧ (domain_e89c8cff8cf9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e89c8cff8cf9_2 p c fact other
example : check_e89c8cff8cf9_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_e89c8cff8cf9_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e89c8cff8cf9_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cb71b5f7e9c
原文
第十一条　专门委员会依法协助省人民代表大会及其常务委员会开展立法工作，履行下列职责：
（一）提出立法规划和年度立法计划项目的建议，组织开展立法调研；
（二）组织起草综合性、全局性、基础性以及其他重要的地方性法规草案，提前参与指导有关方面组织的地方性法规草案的起草工作；
（三）对地方性法规案进行审议，提出审议意见，在起草和审议地方性法规草案过程中，征求人民代表大会代表和社会公众意见；
（四）按照常务委员会工作安排，参与立法协调、法规清理、区域协同立法等工作，对设区的市、自治州立法工作给予指导；
（五）完成省人民代表大会及其常务委员会交办的其他立法工作。
分项义务 · 「专门委员会依法协助省人民代表大会及其常务委员会开展立法工作，履行下列职责：」
-/
def check_d82efa15a255_11 := review .obligation 5
theorem rule_d82efa15a255_11 (xs : List Item) :
    check_d82efa15a255_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d82efa15a255_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d82efa15a255_11 (List.replicate 5 .yes) = .clear := by decide
example : check_d82efa15a255_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_d82efa15a255_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《湖北省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cb71b5f7e9c
原文
第十五条　专门委员会应当依法协助省人民代表大会及其常务委员会做好监督工作，围绕常务委员会年度监督工作计划，履行下列职责：
（一）对拟听取和审议的工作报告或者专项工作报告提出修改意见建议、对工作报告或者专项工作报告审议意见的处理情况提出意见；
（二）具体组织实施执法检查、专题询问等工作，围绕专题询问的选题提前开展调研，听取有关部门汇报，提出有关建议；
（三）审议和研究法规实施机关提出的法规实施情况报告；
（四）根据省人民代表大会主席团或者常务委员会会议、主任会议的决定，听取有关受质询机关对相关质询案的答复，并提交答复质询案情况的报告；
（五）提出下一年度与本委员会相关的监督事项建议；
（六）组织实施省人民代表大会及其常务委员会交办的其他监督工作。
分项义务 · 「专门委员会应当依法协助省人民代表大会及其常务委员会做好监督工作，围绕常务委员会年度监督工作计划，履行下列职责：」
-/
def check_d82efa15a255_15 := review .obligation 6
theorem rule_d82efa15a255_15 (xs : List Item) :
    check_d82efa15a255_15 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_d82efa15a255_15 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_d82efa15a255_15 (List.replicate 6 .yes) = .clear := by decide
example : check_d82efa15a255_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_d82efa15a255_15 (List.replicate 5 .no) = .wrongCount := by decide

/- 《湖北省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128045a0545f6
原文
第二条　本省行政区域内发生的价格行为及其监督管理活动，适用本条例。
本条例所称价格包括商品价格和服务价格。
地域和事项 · 「本省行政区域内发生的价格行为及其监督管理活动，适用本条例。」
-/
def domain_6de1381e0511_2 : Domain := ⟨"湖北省", "", "发生的价格行为及其监督管理活动", false⟩
def check_6de1381e0511_2 := route domain_6de1381e0511_2
theorem rule_6de1381e0511_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6de1381e0511_2 p c fact other = .included ↔ territory domain_6de1381e0511_2 p c ∧
    fact domain_6de1381e0511_2.subject = .yes ∧ (domain_6de1381e0511_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6de1381e0511_2 p c fact other
example : check_6de1381e0511_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_6de1381e0511_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6de1381e0511_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86f076b6094d
原文
第二十一条　履行出资人职责的机构任命或者建议任命的董事、监事、高级管理人员，应当具备下列条件：
（一）遵守宪法、法律，履行忠实义务和勤勉义务；
（二）有符合职位要求的专业知识和工作能力；
（三）有能够正常履行职责的身体条件；
（四）法律、法规规定的其他条件。
董事、监事、高级管理人员在任职期间出现不符合前款规定情形或者出现《中华人民共和国公司法》规定的不得担任公司董事、监事、高级管理人员情形的，履行出资人职责的机构应当依法予以免职或者提出免职建议。
分项义务 · 「履行出资人职责的机构任命或者建议任命的董事、监事、高级管理人员，应当具备下列条件：」
-/
def check_1607f82761db_21 := review .obligation 4
theorem rule_1607f82761db_21 (xs : List Item) :
    check_1607f82761db_21 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_1607f82761db_21 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_1607f82761db_21 (List.replicate 4 .yes) = .clear := by decide
example : check_1607f82761db_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_1607f82761db_21 (List.replicate 3 .no) = .wrongCount := by decide

/- 《湖北省企业工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1b28b54c8
原文
第十六条　企业工会主席履行下列职责：
（一）负责召集工会委员会会议，主持工会日常工作；
（二）密切与职工的联系，促进企业与职工的沟通，反映职工的意见和要求，帮助职工解决实际困难，努力为职工服务；
（三）参加企业涉及职工切身利益和有关生产经营重大问题的会议，代表职工和工会提出意见；
（四）以职工方首席代表身份，代表和组织职工与企业进行平等协商、签订集体合同；
（五）代表和组织职工参与企业民主管理；
（六）代表和组织职工依法监督企业执行劳动安全卫生与环境等法律法规，要求纠正侵犯职工和工会合法权益的行为；
（七）主持或者参与企业劳动争议调解工作；
（八）代表企业工会委员会向会员大会或者会员代表大会报告工作；
（九）向上级工会反映企业工会工作重要情况；
（十）负责管理工会资产和经费。
分项义务 · 「企业工会主席履行下列职责：」
-/
def check_a5e0560f81e7_16 := review .obligation 10
theorem rule_a5e0560f81e7_16 (xs : List Item) :
    check_a5e0560f81e7_16 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_a5e0560f81e7_16 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_a5e0560f81e7_16 (List.replicate 10 .yes) = .clear := by decide
example : check_a5e0560f81e7_16 (List.replicate 10 .unknown) = .pending := by decide
example : check_a5e0560f81e7_16 (List.replicate 9 .no) = .wrongCount := by decide

/- 《湖北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1fbd254cb
原文
第二条　本省行政区域内的企业实行民主管理，适用本条例。
本条例所称企业民主管理，是指企业和职工依照有关法律、法规的规定，通过职工代表大会、厂务公开和与企业相适应的其他形式实施民主管理的制度。
地域和事项 · 「本省行政区域内的企业实行民主管理，适用本条例。」
-/
def domain_b9e68fa0a43b_2 : Domain := ⟨"湖北省", "", "的企业实行民主管理", false⟩
def check_b9e68fa0a43b_2 := route domain_b9e68fa0a43b_2
theorem rule_b9e68fa0a43b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b9e68fa0a43b_2 p c fact other = .included ↔ territory domain_b9e68fa0a43b_2 p c ∧
    fact domain_b9e68fa0a43b_2.subject = .yes ∧ (domain_b9e68fa0a43b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b9e68fa0a43b_2 p c fact other
example : check_b9e68fa0a43b_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_b9e68fa0a43b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b9e68fa0a43b_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1fbd254cb
原文
第十八条　企业工会是企业民主管理的日常工作机构，履行下列职责：
（一）组织职工选举职工代表，征集职工和职工代表提案，负责职工代表大会和其他民主管理活动的筹备和组织工作，提出议题建议；
（二）主持召开职工代表团（组）长和专门委员会（小组）负责人联席会议；
（三）组织专门委员会（小组）和职工代表检查监督职工代表大会决议、决定执行情况，职工和职工代表提案、合理化建议落实情况，厂务公开情况，集体合同及劳动安全卫生、女职工权益保护、工资调整机制等专项集体合同履行情况；
（四）提名进入董事会、监事会的职工代表和参加平等协商职工代表候选人；
（五）组织职工和职工代表学习法律、政策、业务和管理知识，负责职工代表培训、评议工作，受理职工代表的申诉和建议；
（六）办理企业民主管理的其他事项。
分项义务 · 「企业工会是企业民主管理的日常工作机构，履行下列职责：」
-/
def check_b9e68fa0a43b_18 := review .obligation 6
theorem rule_b9e68fa0a43b_18 (xs : List Item) :
    check_b9e68fa0a43b_18 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b9e68fa0a43b_18 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b9e68fa0a43b_18 (List.replicate 6 .yes) = .clear := by decide
example : check_b9e68fa0a43b_18 (List.replicate 6 .unknown) = .pending := by decide
example : check_b9e68fa0a43b_18 (List.replicate 5 .no) = .wrongCount := by decide

/- 《湖北省企业负担监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805477546e5
原文
第四条　省人民政府的经济委员会主管全省企业负担监督工作，市、州、县（区）人民政府经济（经贸）委员会（局）主管本行政区域内企业负担监督工作（以下简称企业负担监督主管部门）。
企业负担监督主管部门履行下列职责：
（一）监督检查涉及企业负担的法律、法规、规章以及其他规范性文件的执行情况，并就企业负担监督工作向同级人民政府提出建议；
（二）受理有关企业负担的举报、投诉，提出意见移交有关部门处理，并组织查处重大复杂的举报、投诉；
（三）督促、协调同级人民政府有关部门、下一级人民政府及其企业负担监督主管部门查处增加企业负担的案件。
分项义务 · 「企业负担监督主管部门履行下列职责：」
-/
def check_26ab622a738a_4 := review .obligation 3
theorem rule_26ab622a738a_4 (xs : List Item) :
    check_26ab622a738a_4 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_26ab622a738a_4 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_26ab622a738a_4 (List.replicate 3 .yes) = .clear := by decide
example : check_26ab622a738a_4 (List.replicate 3 .unknown) = .pending := by decide
example : check_26ab622a738a_4 (List.replicate 2 .no) = .wrongCount := by decide

/- 《湖北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a0ea9c54bc
原文
第二条　本条例适用于本省行政区域内优化营商环境工作及活动。
地域和事项 · 「本条例适用于本省行政区域内优化营商环境工作及活动。」
-/
def domain_fccf89162cd6_2 : Domain := ⟨"湖北省", "", "优化营商环境工作及活动", false⟩
def check_fccf89162cd6_2 := route domain_fccf89162cd6_2
theorem rule_fccf89162cd6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fccf89162cd6_2 p c fact other = .included ↔ territory domain_fccf89162cd6_2 p c ∧
    fact domain_fccf89162cd6_2.subject = .yes ∧ (domain_fccf89162cd6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fccf89162cd6_2 p c fact other
example : check_fccf89162cd6_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_fccf89162cd6_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fccf89162cd6_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e837d14b21
原文
第二条　本条例适用于本省行政区域内茶叶种植与加工、质量管控、品牌建设、文化推广、产业扶持与服务等茶产业发展的相关活动。
地域和事项 · 「本条例适用于本省行政区域内茶叶种植与加工、质量管控、品牌建设、文化推广、产业扶持与服务等茶产业发展的相关活动。」
-/
def domain_77bfe32ea24e_2 : Domain := ⟨"湖北省", "", "茶叶种植与加工、质量管控、品牌建设、文化推广、产业扶持与服务等茶产业发展的相关活动", false⟩
def check_77bfe32ea24e_2 := route domain_77bfe32ea24e_2
theorem rule_77bfe32ea24e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_77bfe32ea24e_2 p c fact other = .included ↔ territory domain_77bfe32ea24e_2 p c ∧
    fact domain_77bfe32ea24e_2.subject = .yes ∧ (domain_77bfe32ea24e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_77bfe32ea24e_2 p c fact other
example : check_77bfe32ea24e_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_77bfe32ea24e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_77bfe32ea24e_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86cda3b30bb7
原文
第二条　本省行政区域内的信息化发展规划与建设、信息产业发展、信息技术推广应用、信息资源开发利用、信息安全保障以及相关管理活动，适用本条例。
地域和事项 · 「本省行政区域内的信息化发展规划与建设、信息产业发展、信息技术推广应用、信息资源开发利用、信息安全保障以及相关管理活动，适用本条例。」
-/
def domain_fc111b2819ed_2 : Domain := ⟨"湖北省", "", "的信息化发展规划与建设、信息产业发展、信息技术推广应用、信息资源开发利用、信息安全保障以及相关管理活动", false⟩
def check_fc111b2819ed_2 := route domain_fc111b2819ed_2
theorem rule_fc111b2819ed_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fc111b2819ed_2 p c fact other = .included ↔ territory domain_fc111b2819ed_2 p c ∧
    fact domain_fc111b2819ed_2.subject = .yes ∧ (domain_fc111b2819ed_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fc111b2819ed_2 p c fact other
example : check_fc111b2819ed_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_fc111b2819ed_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fc111b2819ed_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cbe179a7ef3
原文
第二条　本条例适用于本省行政区域内全民健身活动的开展及其服务、保障，全民健身设施的规划、建设、使用和管理。
地域和事项 · 「本条例适用于本省行政区域内全民健身活动的开展及其服务、保障，全民健身设施的规划、建设、使用和管理。」
-/
def domain_6b7b02789fb2_2 : Domain := ⟨"湖北省", "", "全民健身活动的开展及其服务、保障，全民健身设施的规划、建设、使用和管理", false⟩
def check_6b7b02789fb2_2 := route domain_6b7b02789fb2_2
theorem rule_6b7b02789fb2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6b7b02789fb2_2 p c fact other = .included ↔ territory domain_6b7b02789fb2_2 p c ∧
    fact domain_6b7b02789fb2_2.subject = .yes ∧ (domain_6b7b02789fb2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6b7b02789fb2_2 p c fact other
example : check_6b7b02789fb2_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_6b7b02789fb2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6b7b02789fb2_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cbe179a7ef3
原文
第五条　县级以上人民政府体育主管部门负责本行政区域内的全民健身工作，履行下列职责：
（一）宣传、贯彻与全民健身工作有关的法律、法规；
（二）组织实施全民健身计划，推动落实基本公共体育服务标准化建设；
（三）推行国家体育锻炼标准，定期开展国民体质监测和全民健身活动现状调查，公布国民体质状况；
（四）组织、指导全民健身活动的开展，普及健身知识，发布科学健身指引；
（五）指导、监督全民健身设施的建设、运营和管理；
（六）管理、培训、考核、评定社会体育指导员；
（七）指导体育社会组织发展，支持社会力量开展全民健身活动；
（八）法律、法规规定的其他职责。
县级以上人民政府发展和改革、教育、公安、民政、财政、人力资源和社会保障、自然资源、住房和城乡建设、农业农村、文化和旅游、卫生健康、应急管理、市场监督管理等有关部门应当在各自职责范围内，做好全民健身工作。
分项义务 · 「县级以上人民政府体育主管部门负责本行政区域内的全民健身工作，履行下列职责：」
-/
def check_6b7b02789fb2_5 := review .obligation 8
theorem rule_6b7b02789fb2_5 (xs : List Item) :
    check_6b7b02789fb2_5 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_6b7b02789fb2_5 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_6b7b02789fb2_5 (List.replicate 8 .yes) = .clear := by decide
example : check_6b7b02789fb2_5 (List.replicate 8 .unknown) = .pending := by decide
example : check_6b7b02789fb2_5 (List.replicate 7 .no) = .wrongCount := by decide

/- 《湖北省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cba12317ed1
原文
第三条　本条例适用于本省行政区域内公共图书馆的设立、运行与服务等活动。
地域和事项 · 「本条例适用于本省行政区域内公共图书馆的设立、运行与服务等活动。」
-/
def domain_50741d75a530_3 : Domain := ⟨"湖北省", "", "公共图书馆的设立、运行与服务等活动", false⟩
def check_50741d75a530_3 := route domain_50741d75a530_3
theorem rule_50741d75a530_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_50741d75a530_3 p c fact other = .included ↔ territory domain_50741d75a530_3 p c ∧
    fact domain_50741d75a530_3.subject = .yes ∧ (domain_50741d75a530_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_50741d75a530_3 p c fact other
example : check_50741d75a530_3 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_50741d75a530_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_50741d75a530_3 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c03002922a08
原文
第二条　本条例适用于本省行政区域内的公共文化服务及其保障活动。
本条例所称公共文化服务，是指由政府主导、社会力量参与，以满足公民基本文化需求为主要目的而提供的公共文化设施、文化产品、文化活动以及其他相关服务。
本条例所称公共文化设施，是指用于提供公共文化服务的建筑物、场地和设备。
地域和事项 · 「本条例适用于本省行政区域内的公共文化服务及其保障活动。」
-/
def domain_944564c8d6fe_2 : Domain := ⟨"湖北省", "", "的公共文化服务及其保障活动", false⟩
def check_944564c8d6fe_2 := route domain_944564c8d6fe_2
theorem rule_944564c8d6fe_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_944564c8d6fe_2 p c fact other = .included ↔ territory domain_944564c8d6fe_2 p c ∧
    fact domain_944564c8d6fe_2.subject = .yes ∧ (domain_944564c8d6fe_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_944564c8d6fe_2 p c fact other
example : check_944564c8d6fe_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_944564c8d6fe_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_944564c8d6fe_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cf4e96b0dd3
原文
第二条　本条例适用于本省行政区域内公共法律服务及其监督管理活动。
地域和事项 · 「本条例适用于本省行政区域内公共法律服务及其监督管理活动。」
-/
def domain_bd33d7233293_2 : Domain := ⟨"湖北省", "", "公共法律服务及其监督管理活动", false⟩
def check_bd33d7233293_2 := route domain_bd33d7233293_2
theorem rule_bd33d7233293_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bd33d7233293_2 p c fact other = .included ↔ territory domain_bd33d7233293_2 p c ∧
    fact domain_bd33d7233293_2.subject = .yes ∧ (domain_bd33d7233293_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bd33d7233293_2 p c fact other
example : check_bd33d7233293_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_bd33d7233293_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bd33d7233293_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省公共资源招标投标监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86d649670868
原文
第二条　本条例适用于本省行政区域内公共资源招标投标活动的监督管理。
本条例所称公共资源招标投标是指使用国有资金的项目、国家融资的项目、国际组织或者外国政府贷款及援助资金的项目和其他涉及公共安全、公共利益的项目的招标投标活动。
前款所列项目，依法必须进行招标投标的，应当列入公共资源招标投标目录。
地域和事项 · 「本条例适用于本省行政区域内公共资源招标投标活动的监督管理。」
-/
def domain_f89ec83c9176_2 : Domain := ⟨"湖北省", "", "公共资源招标投标活动的监督管理", false⟩
def check_f89ec83c9176_2 := route domain_f89ec83c9176_2
theorem rule_f89ec83c9176_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f89ec83c9176_2 p c fact other = .included ↔ territory domain_f89ec83c9176_2 p c ∧
    fact domain_f89ec83c9176_2.subject = .yes ∧ (domain_f89ec83c9176_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f89ec83c9176_2 p c fact other
example : check_f89ec83c9176_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_f89ec83c9176_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f89ec83c9176_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省公共资源招标投标监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86d649670868
原文
第四条　县级以上人民政府公共资源交易管理委员会负责本行政区域内公共资源招标投标活动的指导、协调；公共资源交易综合监督管理机构（简称综合监督管理机构）作为管理委员会办公室，负责具体工作。
县级以上人民政府综合监督管理机构履行下列职责：
（一）依法对进入公共资源交易中心的招标投标活动实施综合监督管理；
（二）制定公共资源招标投标交易规则、管理制度和工作流程；
（三）协调处理公共资源招标投标活动中的争议和矛盾，依法查处公共资源招标投标活动中的违法行为；
（四）建立和管理公共资源综合评标专家库，建立公共资源招标投标信用管理体系；
（五）建立联动执法工作制度，协调招标投标执法工作，组织开展监督检查活动；
（六）推进招标投标信息化工作；
（七）法律法规规定的其他职责。
县级以上人民政府发展改革、经济信息、财政、自然资源、住房和城乡建设、交通运输、水利、商务、国有资产监督管理等有关部门（简称有关行政监督部门），依法在各自职责范围内对公共资源招标投标活动实施监督管理。
监察机关依法对公共资源招标投标活动有关监察对象实施监察。
分项义务 · 「县级以上人民政府综合监督管理机构履行下列职责：」
-/
def check_f89ec83c9176_4 := review .obligation 7
theorem rule_f89ec83c9176_4 (xs : List Item) :
    check_f89ec83c9176_4 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_f89ec83c9176_4 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_f89ec83c9176_4 (List.replicate 7 .yes) = .clear := by decide
example : check_f89ec83c9176_4 (List.replicate 7 .unknown) = .pending := by decide
example : check_f89ec83c9176_4 (List.replicate 6 .no) = .wrongCount := by decide

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文
第二条　本条例适用于本省行政区域内养老服务及其监督管理等活动。
本条例所称养老服务，是指在家庭成员以及其他赡养人、扶养人承担赡养、扶养义务的基础上，由政府和社会为老年人提供的生活照料、医疗保健、康复护理、文体娱乐、精神慰藉、心理咨询、紧急救援、安宁疗护等服务。
地域和事项 · 「本条例适用于本省行政区域内养老服务及其监督管理等活动。」
-/
def domain_1fe3565e0c3c_2 : Domain := ⟨"湖北省", "", "养老服务及其监督管理等活动", false⟩
def check_1fe3565e0c3c_2 := route domain_1fe3565e0c3c_2
theorem rule_1fe3565e0c3c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1fe3565e0c3c_2 p c fact other = .included ↔ territory domain_1fe3565e0c3c_2 p c ∧
    fact domain_1fe3565e0c3c_2.subject = .yes ∧ (domain_1fe3565e0c3c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1fe3565e0c3c_2 p c fact other
example : check_1fe3565e0c3c_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_1fe3565e0c3c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1fe3565e0c3c_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929ee820855f74
原文
第十一条　内部审计机构应当按照国家、省有关规定和本单位要求，主要履行下列职责：
（一）对本单位及所属单位发展规划、战略决策、重大措施、年度业务计划执行情况以及信息系统管理情况进行审计；
（二）对本单位及所属单位贯彻落实上级重大决策部署、财政收支、财务收支、经济活动、数据资产管理、内部控制、风险管理、绩效管理以及内部管理的领导人员履行经济责任、自然资源资产管理和生态环境保护责任等情况进行审计；
（三）对本单位及所属单位的境外机构、境外资产和境外经济活动进行审计；
（四）报告内部审计工作情况，以及审计发现的重大损失、重大风险和违纪违法问题线索等重要事项；
（五）提出处理违法违规行为和改进管理的意见、建议，督促落实内部审计查出问题整改工作。
分项义务 · 「内部审计机构应当按照国家、省有关规定和本单位要求，主要履行下列职责：」
-/
def check_2db6416b9e89_11 := review .obligation 5
theorem rule_2db6416b9e89_11 (xs : List Item) :
    check_2db6416b9e89_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2db6416b9e89_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2db6416b9e89_11 (List.replicate 5 .yes) = .clear := by decide
example : check_2db6416b9e89_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_2db6416b9e89_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《湖北省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929ee820855f74
原文
第三十三条　审计机关应当建立健全内部审计工作指导、监督机制，明确内部职能机构和专门人员，依法履行下列职责：
（一）推动单位建立健全内部审计制度、操作规程；
（二）督促单位按照规定设立内部审计机构，配备内部审计人员；
（三）指导内部审计机构开展内部审计工作；
（四）推动单位内部审计工作信息化建设；
（五）法律、法规规定的其他职责。
分项义务 · 「审计机关应当建立健全内部审计工作指导、监督机制，明确内部职能机构和专门人员，依法履行下列职责：」
-/
def check_2db6416b9e89_33 := review .obligation 5
theorem rule_2db6416b9e89_33 (xs : List Item) :
    check_2db6416b9e89_33 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2db6416b9e89_33 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2db6416b9e89_33 (List.replicate 5 .yes) = .clear := by decide
example : check_2db6416b9e89_33 (List.replicate 5 .unknown) = .pending := by decide
example : check_2db6416b9e89_33 (List.replicate 4 .no) = .wrongCount := by decide

/- 《湖北省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86f425bd0ec2
原文
第三条　在本省行政区域内从事农业机械科研、生产、经营、推广、使用、教育培训和监督管理等活动，适用本条例。
地域和事项 · 「在本省行政区域内从事农业机械科研、生产、经营、推广、使用、教育培训和监督管理等活动，适用本条例。」
-/
def domain_8b7b746f2e6a_3 : Domain := ⟨"湖北省", "", "从事农业机械科研、生产、经营、推广、使用、教育培训和监督管理等活动", false⟩
def check_8b7b746f2e6a_3 := route domain_8b7b746f2e6a_3
theorem rule_8b7b746f2e6a_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8b7b746f2e6a_3 p c fact other = .included ↔ territory domain_8b7b746f2e6a_3 p c ∧
    fact domain_8b7b746f2e6a_3.subject = .yes ∧ (domain_8b7b746f2e6a_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_8b7b746f2e6a_3 p c fact other
example : check_8b7b746f2e6a_3 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_8b7b746f2e6a_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8b7b746f2e6a_3 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86f425bd0ec2
原文
第二十五条　农业机械驾驶、操作人员必须遵守国家有关法律、法规和农业机械安全操作规程，不得实施下列行为：
（一）拖拉机违法载人或者超载货物；
（二）驾驶、操作安全设备不全或者机件失灵的农业机械；
（三）饮酒或者患有妨碍安全驾驶的疾病者驾驶、操作农业机械；
（四）使用伪造、变造的登记证书、行驶证、驾驶证、号牌及检验合格标志。
分项禁止 · 「农业机械驾驶、操作人员必须遵守国家有关法律、法规和农业机械安全操作规程，不得实施下列行为：」
-/
def check_8b7b746f2e6a_25 := review .prohibition 4
theorem rule_8b7b746f2e6a_25 (xs : List Item) :
    check_8b7b746f2e6a_25 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_8b7b746f2e6a_25 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_8b7b746f2e6a_25 (List.replicate 4 .no) = .clear := by decide
example : check_8b7b746f2e6a_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_8b7b746f2e6a_25 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《湖北省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4a0737df8
原文
第二条　在本省行政区域内从事与农业生态环境保护有关的生产、生活、经营、科研等活动，适用本条例。
本条例所称农业生态环境，是指农业生物赖以生存和繁衍的各种天然和人工改造的自然因素的总体，包括土壤、水体、大气、生物等。
地域和事项 · 「在本省行政区域内从事与农业生态环境保护有关的生产、生活、经营、科研等活动，适用本条例。」
-/
def domain_aefc36a52986_2 : Domain := ⟨"湖北省", "", "从事与农业生态环境保护有关的生产、生活、经营、科研等活动", false⟩
def check_aefc36a52986_2 := route domain_aefc36a52986_2
theorem rule_aefc36a52986_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_aefc36a52986_2 p c fact other = .included ↔ territory domain_aefc36a52986_2 p c ∧
    fact domain_aefc36a52986_2.subject = .yes ∧ (domain_aefc36a52986_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_aefc36a52986_2 p c fact other
example : check_aefc36a52986_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_aefc36a52986_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_aefc36a52986_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文
第二十五条　农产品生产过程中不得实施下列行为：
（一）使用国家禁止使用的农业投入品以及其他有毒有害物质；
（二）超范围、超剂量使用农药、兽药、肥料、饲料和饲料添加剂、环境改良剂等农业投入品危及农产品质量安全；
（三）不执行农业投入品使用安全间隔期或者休药期的规定；
（四）法律、法规禁止的其他行为。
蔬菜、瓜果、茶叶、菌类、中草药材等国家规定的农产品生产中禁止使用剧毒、高毒农药；禁止超范围、超剂量使用膨大、催熟等生长调节剂。水产养殖中禁止使用农药、人用药和原料药。
农产品初加工使用的容器和设备应当安全无害，生产、储存场所应当符合卫生要求。
分项禁止 · 「农产品生产过程中不得实施下列行为：」
-/
def check_c543ab12af9d_25 := review .prohibition 4
theorem rule_c543ab12af9d_25 (xs : List Item) :
    check_c543ab12af9d_25 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_c543ab12af9d_25 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_c543ab12af9d_25 (List.replicate 4 .no) = .clear := by decide
example : check_c543ab12af9d_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_c543ab12af9d_25 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《湖北省农村五保供养条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb28079900b09
原文
第二条　本省行政区域内的农村五保供养，适用本条例。
本条例所称农村五保供养，是指对符合五保供养条件的农村居民，在吃、穿、住、医、葬等方面给予生活照顾、资金和物质保障。
地域和事项 · 「本省行政区域内的农村五保供养，适用本条例。」
-/
def domain_d1ef06c1e5ea_2 : Domain := ⟨"湖北省", "", "的农村五保供养", false⟩
def check_d1ef06c1e5ea_2 := route domain_d1ef06c1e5ea_2
theorem rule_d1ef06c1e5ea_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d1ef06c1e5ea_2 p c fact other = .included ↔ territory domain_d1ef06c1e5ea_2 p c ∧
    fact domain_d1ef06c1e5ea_2.subject = .yes ∧ (domain_d1ef06c1e5ea_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d1ef06c1e5ea_2 p c fact other
example : check_d1ef06c1e5ea_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_d1ef06c1e5ea_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d1ef06c1e5ea_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805de2c478b
原文
第二条　本省行政区域内农村公路的规划、建设、养护和管理，适用本条例。
本条例所称农村公路，是指按照国家技术标准修建的县道、乡道和村道。
地域和事项 · 「本省行政区域内农村公路的规划、建设、养护和管理，适用本条例。」
-/
def domain_d1ff492bedb4_2 : Domain := ⟨"湖北省", "", "农村公路的规划、建设、养护和管理", false⟩
def check_d1ff492bedb4_2 := route domain_d1ff492bedb4_2
theorem rule_d1ff492bedb4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d1ff492bedb4_2 p c fact other = .included ↔ territory domain_d1ff492bedb4_2 p c ∧
    fact domain_d1ff492bedb4_2.subject = .yes ∧ (domain_d1ff492bedb4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d1ff492bedb4_2 p c fact other
example : check_d1ff492bedb4_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_d1ff492bedb4_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d1ff492bedb4_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d44a3351fb
原文
第三条　在本省行政区域内从事农村可再生能源开发利用及建设管理等活动，适用本条例。
地域和事项 · 「在本省行政区域内从事农村可再生能源开发利用及建设管理等活动，适用本条例。」
-/
def domain_93db01053232_3 : Domain := ⟨"湖北省", "", "从事农村可再生能源开发利用及建设管理等活动", false⟩
def check_93db01053232_3 := route domain_93db01053232_3
theorem rule_93db01053232_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_93db01053232_3 p c fact other = .included ↔ territory domain_93db01053232_3 p c ∧
    fact domain_93db01053232_3.subject = .yes ∧ (domain_93db01053232_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_93db01053232_3 p c fact other
example : check_93db01053232_3 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_93db01053232_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_93db01053232_3 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文
第二条　本条例适用于本省行政区域内农村土地承包经营管理活动。
本条例所称农村土地，是指农民集体所有和国家所有依法由农民集体使用的耕地、林地、草地、养殖水面，以及其他依法用于农业的土地。
国有农牧渔良种场的土地承包经营参照本条例执行。
地域和事项 · 「本条例适用于本省行政区域内农村土地承包经营管理活动。」
-/
def domain_5f82e110aae9_2 : Domain := ⟨"湖北省", "", "农村土地承包经营管理活动", false⟩
def check_5f82e110aae9_2 := route domain_5f82e110aae9_2
theorem rule_5f82e110aae9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5f82e110aae9_2 p c fact other = .included ↔ territory domain_5f82e110aae9_2 p c ∧
    fact domain_5f82e110aae9_2.subject = .yes ∧ (domain_5f82e110aae9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5f82e110aae9_2 p c fact other
example : check_5f82e110aae9_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_5f82e110aae9_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5f82e110aae9_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文
第二十六条　承包期内，发包方不得擅自调整承包地。有下列情形之一的，经本集体经济组织成员的村民会议三分之二以上成员或者三分之二以上村民代表同意，报乡级人民政府和县级以上人民政府土地承包经营管理部门批准，可以依法对承包地作适当调整：
（一）因自然灾害严重毁损承包地的；
（二）因建设公共设施、兴办公益事业占用承包地的；
（三）承包期内应当取得承包地而没有取得的；
（四）因土地被国家征收，承包方自愿放弃经济补偿（地上附着物和青苗补偿费除外），要求继续承包土地的；
（五）法律、法规规定的其他情形。
列举情形之一 · 「有下列情形之一的，经本集体经济组织成员的村民会议三分之二以上成员或者三分之二以上村民代表同意，报乡级人民政府和县级以上人民政府土地承包经营管理部门批准，可以依法对承包地作适当调整：」
-/
def check_5f82e110aae9_26 := review .alternative 5
theorem rule_5f82e110aae9_26 (xs : List Item) :
    check_5f82e110aae9_26 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_5f82e110aae9_26 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_5f82e110aae9_26 (List.replicate 5 .no) = .clear := by decide
example : check_5f82e110aae9_26 (List.replicate 5 .unknown) = .pending := by decide
example : check_5f82e110aae9_26 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文
第四十八条　承包地有下列情形之一的，应当依法变更承包合同，办理土地承包经营权证变更手续：
（一）被部分征收或者退耕还林的；
（二）土地整理发生变动的；
（三）依法调整的；
（四）因互换、转让以外的其他方式致使承包经营权分立、合并的；
（五）承包方自愿交回部分承包地的；
（六）法律法规规定的其他情形。
承包方依法应当申请办理土地承包经营权证变更登记手续而未申请办理的，由发包方申请办理。
变更家庭承包合同不得改变原承包期。
列举情形之一 · 「承包地有下列情形之一的，应当依法变更承包合同，办理土地承包经营权证变更手续：」
-/
def check_5f82e110aae9_48 := review .alternative 6
theorem rule_5f82e110aae9_48 (xs : List Item) :
    check_5f82e110aae9_48 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_5f82e110aae9_48 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_5f82e110aae9_48 (List.replicate 6 .no) = .clear := by decide
example : check_5f82e110aae9_48 (List.replicate 6 .unknown) = .pending := by decide
example : check_5f82e110aae9_48 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文
第五十二条　承包地有下列情形之一的，应当解除或者终止承包合同，由发证机关依法收回土地承包经营权证：
（一）承包方自愿全部交回的；
（二）全部征收的；
（三）全部转让的；
（四）承包期满的；
（五）发包方依法全部收回的；
（六）法律法规规定的其他情形。
承包方无正当理由拒绝交回土地承包经营权证的，由原发证机关依法注销该证，并予以公告；承包方不服的，可以依法提出行政复议或者行政诉讼。
列举情形之一 · 「承包地有下列情形之一的，应当解除或者终止承包合同，由发证机关依法收回土地承包经营权证：」
-/
def check_5f82e110aae9_52 := review .alternative 6
theorem rule_5f82e110aae9_52 (xs : List Item) :
    check_5f82e110aae9_52 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_5f82e110aae9_52 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_5f82e110aae9_52 (List.replicate 6 .no) = .clear := by decide
example : check_5f82e110aae9_52 (List.replicate 6 .unknown) = .pending := by decide
example : check_5f82e110aae9_52 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《湖北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddc23494f2372
原文
第二十条　动物诊疗机构应当建立健全内部管理制度，按照规定做好诊疗活动中与动物疫病医源性感染有关的危险因素的监测、安全防护、消毒、隔离、动物疫情报告和医疗废弃物处置等工作，不得有下列行为：
（一）聘用未取得执业兽医资格证书或者未办理备案的人员从事动物诊疗活动；
（二）随意抛弃病死动物、动物病理组织或者医疗废弃物；
（三）排放未经无害化处理或者处理不达标的诊疗废水、废液；
（四）使用假、劣兽药；
（五）无兽药经营许可证从事兽药经营活动；
（六）使用不规范的兽医处方笺或者无诊疗记录；
（七）其他违反国家有关规定的行为。
动物诊疗机构依法兼营动物用品、动物美容、动物寄养等项目的，兼营区域与动物诊疗区域应当物理分隔、独立设置。
分项禁止 · 「动物诊疗机构应当建立健全内部管理制度，按照规定做好诊疗活动中与动物疫病医源性感染有关的危险因素的监测、安全防护、消毒、隔离、动物疫情报告和医疗废弃物处置等工作，不得有下列行为：」
-/
def check_9375f55d4569_20 := review .prohibition 7
theorem rule_9375f55d4569_20 (xs : List Item) :
    check_9375f55d4569_20 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_9375f55d4569_20 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_9375f55d4569_20 (List.replicate 7 .no) = .clear := by decide
example : check_9375f55d4569_20 (List.replicate 7 .unknown) = .pending := by decide
example : check_9375f55d4569_20 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《湖北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802ad46444c
原文
第十二条　劳动和社会保障行政部门进行监察时，应当遵守下列规定：
（一）由两名以上监察人员共同进行，监察人员应当向被检查单位出示执法证件和监察通知书；
（二）告知监察的依据、内容、要求和方法；
（三）询问或者现场检查应当制作笔录或者记录，笔录和记录应当由监察人员和被询问人或者被检查单位的有关人员签名或者盖章。被询问人或者被检查单位的有关人员拒绝签字或者盖章的，应当注明拒绝事由。
劳动和社会保障行政部门可以根据需要向被检查单位下达询问通知书，被检查单位应当按照询问通知书的要求接受询问或者作出书面答复。
分项义务 · 「劳动和社会保障行政部门进行监察时，应当遵守下列规定：」
-/
def check_09dc49391441_12 := review .obligation 3
theorem rule_09dc49391441_12 (xs : List Item) :
    check_09dc49391441_12 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_09dc49391441_12 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_09dc49391441_12 (List.replicate 3 .yes) = .clear := by decide
example : check_09dc49391441_12 (List.replicate 3 .unknown) = .pending := by decide
example : check_09dc49391441_12 (List.replicate 2 .no) = .wrongCount := by decide

/- 《湖北省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281118835185
原文
第二条　本条例适用于本省行政区域内华侨合法权益的保护。
本条例所称华侨，是指定居在国外的中国公民。华侨身份的界定和确认，按照国家有关规定执行。
地域和事项 · 「本条例适用于本省行政区域内华侨合法权益的保护。」
-/
def domain_e4b29cf23f13_2 : Domain := ⟨"湖北省", "", "华侨合法权益的保护", false⟩
def check_e4b29cf23f13_2 := route domain_e4b29cf23f13_2
theorem rule_e4b29cf23f13_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e4b29cf23f13_2 p c fact other = .included ↔ territory domain_e4b29cf23f13_2 p c ∧
    fact domain_e4b29cf23f13_2.subject = .yes ∧ (domain_e4b29cf23f13_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e4b29cf23f13_2 p c fact other
example : check_e4b29cf23f13_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_e4b29cf23f13_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e4b29cf23f13_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文
第十条　选举委员会履行下列职责：
（一）制定选举工作方案，宣传选举工作的法律法规，组织各项选举活动；
（二）划分选区，分配各选区应选代表的名额；
（三）进行选民登记，审查选民资格，公布选民名单，印发选民证；受理对于选民名单不同意见的申诉，并作出决定；
（四）确定选举日期；
（五）组织推荐代表候选人，公布代表候选人名单、基本情况，了解核实并组织介绍代表候选人的情况；根据较多数选民的意见，确定和公布正式代表候选人名单；
（六）主持投票选举；
（七）确定选举结果是否有效，公布当选代表名单；
（八）负责选举经费的管理和使用；
（九）审定选举工作情况报告，向上一级报告选举工作情况；
（十）法律法规规定的其他职责。
选举委员会应当及时公布选民名单、选举日期、代表候选人名单及基本情况、当选代表名单等选举信息。
分项义务 · 「选举委员会履行下列职责：」
-/
def check_1baae04b3e56_10 := review .obligation 10
theorem rule_1baae04b3e56_10 (xs : List Item) :
    check_1baae04b3e56_10 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_1baae04b3e56_10 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_1baae04b3e56_10 (List.replicate 10 .yes) = .clear := by decide
example : check_1baae04b3e56_10 (List.replicate 10 .unknown) = .pending := by decide
example : check_1baae04b3e56_10 (List.replicate 9 .no) = .wrongCount := by decide

/- 《湖北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a5dcb46cf05b7
原文
第二条　本条例适用于本省行政区域内预防、处置家庭暴力及相关工作。
本条例所称家庭暴力，是指家庭成员之间以殴打、捆绑、残害、限制人身自由以及经常性谩骂、恐吓等方式,或者利用其他手段实施的身体、精神等侵害行为。
地域和事项 · 「本条例适用于本省行政区域内预防、处置家庭暴力及相关工作。」
-/
def domain_6a402c77fa88_2 : Domain := ⟨"湖北省", "", "预防、处置家庭暴力及相关工作", false⟩
def check_6a402c77fa88_2 := route domain_6a402c77fa88_2
theorem rule_6a402c77fa88_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6a402c77fa88_2 p c fact other = .included ↔ territory domain_6a402c77fa88_2 p c ∧
    fact domain_6a402c77fa88_2.subject = .yes ∧ (domain_6a402c77fa88_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6a402c77fa88_2 p c fact other
example : check_6a402c77fa88_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_6a402c77fa88_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6a402c77fa88_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a5dcb46cf05b7
原文
第二十八条　临时庇护场所应当符合下列条件：
（一）有必要的经费、设施、专业人员和固定场所，能够稳定持续运营；
（二）有安全保障，能够防止加害人继续实施加害行为；
（三）与公安机关以及接受家庭暴力投诉的机构、组织有畅通的合作与转介机制。
民政部门负责对社会力量设立的临时庇护场所依法进行监督、管理。
分项义务 · 「临时庇护场所应当符合下列条件：」
-/
def check_6a402c77fa88_28 := review .obligation 3
theorem rule_6a402c77fa88_28 (xs : List Item) :
    check_6a402c77fa88_28 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_6a402c77fa88_28 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_6a402c77fa88_28 (List.replicate 3 .yes) = .clear := by decide
example : check_6a402c77fa88_28 (List.replicate 3 .unknown) = .pending := by decide
example : check_6a402c77fa88_28 (List.replicate 2 .no) = .wrongCount := by decide

/- 《湖北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a5dcb46cf05b7
原文
第三十三条　申请人身安全保护令，应当具备下列条件：
（一）有明确的被申请人；
（二）有具体的请求；
（三）有遭受家庭暴力或者面临家庭暴力现实危险的情形。
申请人身安全保护令应当以书面方式提出；书面申请确有困难的，可以口头申请，由人民法院记入笔录。
分项义务 · 「申请人身安全保护令，应当具备下列条件：」
-/
def check_6a402c77fa88_33 := review .obligation 3
theorem rule_6a402c77fa88_33 (xs : List Item) :
    check_6a402c77fa88_33 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_6a402c77fa88_33 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_6a402c77fa88_33 (List.replicate 3 .yes) = .clear := by decide
example : check_6a402c77fa88_33 (List.replicate 3 .unknown) = .pending := by decide
example : check_6a402c77fa88_33 (List.replicate 2 .no) = .wrongCount := by decide

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文
第二条　本条例适用于本省行政区域内的司法鉴定及其服务保障和监督管理活动。
本条例所称司法鉴定，是指在诉讼活动中司法鉴定人运用科学技术或者专门知识对诉讼涉及的专门性问题进行鉴别和判断并提供鉴定意见的活动,包括法医类鉴定、物证类鉴定、声像资料鉴定、环境损害鉴定以及国家规定的其他鉴定事项。
本条例所称司法鉴定机构和司法鉴定人，是指符合本条例规定条件，经司法行政部门登记，从事前款规定司法鉴定业务的机构和人员。
地域和事项 · 「本条例适用于本省行政区域内的司法鉴定及其服务保障和监督管理活动。」
-/
def domain_8d9affa2c75a_2 : Domain := ⟨"湖北省", "", "的司法鉴定及其服务保障和监督管理活动", false⟩
def check_8d9affa2c75a_2 := route domain_8d9affa2c75a_2
theorem rule_8d9affa2c75a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8d9affa2c75a_2 p c fact other = .included ↔ territory domain_8d9affa2c75a_2 p c ∧
    fact domain_8d9affa2c75a_2.subject = .yes ∧ (domain_8d9affa2c75a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8d9affa2c75a_2 p c fact other
example : check_8d9affa2c75a_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_8d9affa2c75a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8d9affa2c75a_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文
第十一条　司法鉴定机构应当履行下列职责：
（一）建立健全执业、收费、公示、鉴定材料、鉴定档案、财务、投诉举报处理等管理制度；
（二）在登记的业务范围内接受司法鉴定委托，指派司法鉴定人并组织实施司法鉴定；
（三）管理本机构人员，监督司法鉴定人执业活动；
（四）接受司法行政部门的监督管理；
（五）协助、配合司法行政部门和有关部门调查、处理涉及本机构的投诉、举报；
（六）依法组织开展司法鉴定援助；
（七）执行司法鉴定收费管理规定；
（八）组织本机构人员的业务培训；
（九）法律、法规规定的其他职责。
分项义务 · 「司法鉴定机构应当履行下列职责：」
-/
def check_8d9affa2c75a_11 := review .obligation 9
theorem rule_8d9affa2c75a_11 (xs : List Item) :
    check_8d9affa2c75a_11 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_8d9affa2c75a_11 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_8d9affa2c75a_11 (List.replicate 9 .yes) = .clear := by decide
example : check_8d9affa2c75a_11 (List.replicate 9 .unknown) = .pending := by decide
example : check_8d9affa2c75a_11 (List.replicate 8 .no) = .wrongCount := by decide

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文
第二十一条　司法鉴定人应当履行下列义务：
（一）受所在司法鉴定机构指派按照时限完成鉴定工作，并出具鉴定意见； 
（二）对鉴定意见负责； 
（三）依法回避； 
（四）妥善保管鉴定材料，如需进行破坏性检验检测，必须征得委托人同意；
（五）保守在执业活动中知悉的国家秘密、商业秘密和个人隐私； 
（六）依法出庭作证，回答与鉴定有关的询问； 
（七）接受司法行政部门的监督管理； 
（八）参加司法鉴定教育培训； 
（九）法律、法规规定的其他义务。
分项义务 · 「司法鉴定人应当履行下列义务：」
-/
def check_8d9affa2c75a_21 := review .obligation 9
theorem rule_8d9affa2c75a_21 (xs : List Item) :
    check_8d9affa2c75a_21 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_8d9affa2c75a_21 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_8d9affa2c75a_21 (List.replicate 9 .yes) = .clear := by decide
example : check_8d9affa2c75a_21 (List.replicate 9 .unknown) = .pending := by decide
example : check_8d9affa2c75a_21 (List.replicate 8 .no) = .wrongCount := by decide

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文
第二十九条　司法鉴定人有下列情形之一的，应当回避：
（一）本人或者其近亲属与当事人或者鉴定事项涉及的案件有利害关系的；
（二）曾参加过同一鉴定事项的鉴定或者为其提供过咨询意见的；
（三）作为有专门知识的人出庭，就同一鉴定事项的鉴定意见提出意见的；
（四）法律、法规规定应当回避的其他情形。
司法鉴定人自行提出回避的，由其所在的司法鉴定机构决定；委托人要求司法鉴定人回避的，应当向司法鉴定人所在的司法鉴定机构提出，由司法鉴定机构决定。委托人对司法鉴定机构是否回避的决定有异议的，可以撤销鉴定委托。
列举情形之一 · 「司法鉴定人有下列情形之一的，应当回避：」
-/
def check_8d9affa2c75a_29 := review .alternative 4
theorem rule_8d9affa2c75a_29 (xs : List Item) :
    check_8d9affa2c75a_29 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_8d9affa2c75a_29 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_8d9affa2c75a_29 (List.replicate 4 .no) = .clear := by decide
example : check_8d9affa2c75a_29 (List.replicate 4 .unknown) = .pending := by decide
example : check_8d9affa2c75a_29 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文
第三十二条　在鉴定过程中有下列情形之一的，司法鉴定机构可以终止鉴定：
（一）发现有本条例第二十七条第一款第二项至第七项规定情形的；
（二）鉴定材料发生耗损，委托人不能补充提供的；
（三）委托人拒不履行司法鉴定委托书规定的义务，被鉴定人拒不配合或者鉴定活动受到严重干扰，致使鉴定无法继续进行的；
（四）委托人主动撤销鉴定委托，或者委托人、当事人拒绝支付鉴定费用的；
（五）因不可抗力致使鉴定无法继续进行的；
（六）法律、法规规定需要终止鉴定的其他情形。
终止鉴定的，司法鉴定机构应当书面通知委托人，说明理由并退还鉴定材料。
列举情形之一 · 「在鉴定过程中有下列情形之一的，司法鉴定机构可以终止鉴定：」
-/
def check_8d9affa2c75a_32 := review .alternative 6
theorem rule_8d9affa2c75a_32 (xs : List Item) :
    check_8d9affa2c75a_32 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_8d9affa2c75a_32 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_8d9affa2c75a_32 (List.replicate 6 .no) = .clear := by decide
example : check_8d9affa2c75a_32 (List.replicate 6 .unknown) = .pending := by decide
example : check_8d9affa2c75a_32 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文
第三十三条　有下列情形之一的，司法鉴定机构可以根据委托人的要求进行补充鉴定：
（一）原委托鉴定事项有遗漏的；
（二）委托人就原委托鉴定事项提供新的鉴定材料的；
（三）法律、法规规定需要补充鉴定的其他情形。
补充鉴定是原委托鉴定的组成部分，应当由原司法鉴定人进行。
列举情形之一 · 「有下列情形之一的，司法鉴定机构可以根据委托人的要求进行补充鉴定：」
-/
def check_8d9affa2c75a_33 := review .alternative 3
theorem rule_8d9affa2c75a_33 (xs : List Item) :
    check_8d9affa2c75a_33 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_8d9affa2c75a_33 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_8d9affa2c75a_33 (List.replicate 3 .no) = .clear := by decide
example : check_8d9affa2c75a_33 (List.replicate 3 .unknown) = .pending := by decide
example : check_8d9affa2c75a_33 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《湖北省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177c9d1c7744fd2
原文
第七条　合同当事人不得有下列危害国家利益和社会公共利益的行为：
（一）以欺诈、贿赂、胁迫等手段订立合同损害国家利益和社会公共利益；
（二）利用合同经销国家禁止或者特许经营、限制经营物资；
（三）利用合同非法发包、分包、转包，牟取非法利益；
（四）利用合同垄断经营、限制竞争，破坏市场公平竞争秩序；
（五）其他利用合同危害国家利益、社会公共利益的行为。
分项禁止 · 「合同当事人不得有下列危害国家利益和社会公共利益的行为：」
-/
def check_9334f90994ee_7 := review .prohibition 5
theorem rule_9334f90994ee_7 (xs : List Item) :
    check_9334f90994ee_7 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_9334f90994ee_7 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_9334f90994ee_7 (List.replicate 5 .no) = .clear := by decide
example : check_9334f90994ee_7 (List.replicate 5 .unknown) = .pending := by decide
example : check_9334f90994ee_7 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《湖北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb295a9350cc4
原文
第八条　县级以上人民政府生态环境主管部门对本行政区域内的土壤污染防治工作实施统一监督管理，具体履行下列职责：
（一）实施土壤污染防治的法律、法规和政策措施；
（二）会同有关部门编制土壤污染防治规划；
（三）组织开展土壤环境质量状况调查；
（四）建立土壤环境监测制度和监测数据共享机制，定期发布土壤环境质量信息；
（五）批准污染地块的土壤污染控制计划或者修复方案，并监督实施；
（六）编制土壤污染突发事件应急预案，调查处理土壤污染事件；
（七）依法开展土壤环境保护督查、执法；
（八）法律、法规规定的其他职责。
县级以上人民政府应当建立健全基层土壤环境监察执法体系，加强土壤环境保护执法队伍建设，组织开展教育培训，规范执法行为，提高基层环境保护执法能力和执法水平。
分项义务 · 「县级以上人民政府生态环境主管部门对本行政区域内的土壤污染防治工作实施统一监督管理，具体履行下列职责：」
-/
def check_b306c911ce54_8 := review .obligation 8
theorem rule_b306c911ce54_8 (xs : List Item) :
    check_b306c911ce54_8 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_b306c911ce54_8 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_b306c911ce54_8 (List.replicate 8 .yes) = .clear := by decide
example : check_b306c911ce54_8 (List.replicate 8 .unknown) = .pending := by decide
example : check_b306c911ce54_8 (List.replicate 7 .no) = .wrongCount := by decide

/- 《湖北省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701795f72f2a52050
原文
第二条　本条例适用于本省行政区域内地方金融组织及其活动的监督管理、地方金融的发展与服务以及风险防范与处置。
本条例所称地方金融组织，是指依法设立的小额贷款公司、融资担保公司、区域性股权市场、典当行、融资租赁公司、商业保理公司、地方资产管理公司以及法律、行政法规和国务院授权地方人民政府监督管理的从事金融业务活动的其他组织及其分支机构。
本条例所称地方金融监督管理部门，是指县级以上人民政府设立的地方金融监督管理局（地方金融工作局）或者承担相应监督管理职责的政府有关部门。
地域和事项 · 「本条例适用于本省行政区域内地方金融组织及其活动的监督管理、地方金融的发展与服务以及风险防范与处置。」
-/
def domain_4f44de9d7fdf_2 : Domain := ⟨"湖北省", "", "地方金融组织及其活动的监督管理、地方金融的发展与服务以及风险防范与处置", false⟩
def check_4f44de9d7fdf_2 := route domain_4f44de9d7fdf_2
theorem rule_4f44de9d7fdf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4f44de9d7fdf_2 p c fact other = .included ↔ territory domain_4f44de9d7fdf_2 p c ∧
    fact domain_4f44de9d7fdf_2.subject = .yes ∧ (domain_4f44de9d7fdf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4f44de9d7fdf_2 p c fact other
example : check_4f44de9d7fdf_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_4f44de9d7fdf_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4f44de9d7fdf_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文
第二条　在本省行政区域内制定和实施城乡规划，在规划区内进行建设活动，适用本条例。
本条例所称城乡规划，包括城镇体系规划、城市规划、镇规划、乡规划和村庄规划。城镇体系规划分为省域城镇体系规划、跨行政区域城镇体系规划、市（县）域城镇体系规划。城市规划、镇规划分为总体规划和详细规划。详细规划分为控制性详细规划和修建性详细规划。
本条例所称规划区，是指城市、镇、乡和村庄的建成区以及因城乡建设和发展需要，必须实行规划控制的区域。
地域和事项 · 「在本省行政区域内制定和实施城乡规划，在规划区内进行建设活动，适用本条例。」
-/
def domain_8182a9dcd187_2 : Domain := ⟨"湖北省", "", "制定和实施城乡规划，在规划区内进行建设活动", false⟩
def check_8182a9dcd187_2 := route domain_8182a9dcd187_2
theorem rule_8182a9dcd187_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8182a9dcd187_2 p c fact other = .included ↔ territory domain_8182a9dcd187_2 p c ∧
    fact domain_8182a9dcd187_2.subject = .yes ∧ (domain_8182a9dcd187_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8182a9dcd187_2 p c fact other
example : check_8182a9dcd187_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_8182a9dcd187_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8182a9dcd187_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文
第二十六条　有下列情形之一的，组织编制机关方可按照国家规定的权限和程序修改控制性详细规划：
（一）因总体规划修改需要对控制性详细规划进行修改的；
（二）因实施重大基础设施和公共服务设施、防灾减灾等重点工程项目需要修改的；
（三）经评估确需修改的；
（四）法律、法规规定的其他情形。
控制性详细规划修改前，组织编制机关应当对修改的必要性组织论证，征求规划地段内利害关系人的意见，并向社会公示，提出报告，经原审批机关同意；修改涉及总体规划强制性内容的，应当先修改总体规划。
修建性详细规划的修改，应当进行公示，并听取利害关系人的意见。
列举情形之一 · 「有下列情形之一的，组织编制机关方可按照国家规定的权限和程序修改控制性详细规划：」
-/
def check_8182a9dcd187_26 := review .alternative 4
theorem rule_8182a9dcd187_26 (xs : List Item) :
    check_8182a9dcd187_26 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_8182a9dcd187_26 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_8182a9dcd187_26 (List.replicate 4 .no) = .clear := by decide
example : check_8182a9dcd187_26 (List.replicate 4 .unknown) = .pending := by decide
example : check_8182a9dcd187_26 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《湖北省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cf54a14573
原文
第三十七条　市容环境卫生责任人应当履行下列责任：
（一）保持市容整洁，无乱设摊、乱搭建、乱张贴、乱涂写、乱刻画、乱吊挂、乱堆放等行为；
（二）保持环境卫生整洁，无暴露垃圾、粪便、污水、污迹、渣土，路面无积水、无污泥；
（三）保持环境卫生设施的整洁、完好。
责任人对在市容环境卫生责任区内发生的损害、破坏市容环境卫生行为，有权予以劝阻、制止，并向市容环卫主管部门举报。
市容环卫主管部门对市容环境卫生责任人不履行责任的，可以予以通报。
分项义务 · 「市容环境卫生责任人应当履行下列责任：」
-/
def check_9cd7a1ce2d4c_37 := review .obligation 3
theorem rule_9cd7a1ce2d4c_37 (xs : List Item) :
    check_9cd7a1ce2d4c_37 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_9cd7a1ce2d4c_37 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_9cd7a1ce2d4c_37 (List.replicate 3 .yes) = .clear := by decide
example : check_9cd7a1ce2d4c_37 (List.replicate 3 .unknown) = .pending := by decide
example : check_9cd7a1ce2d4c_37 (List.replicate 2 .no) = .wrongCount := by decide

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文
第二条　本条例适用于本省行政区域内城镇供水、用水、节水及其相关管理活动。
地域和事项 · 「本条例适用于本省行政区域内城镇供水、用水、节水及其相关管理活动。」
-/
def domain_8d89cff50cae_2 : Domain := ⟨"湖北省", "", "城镇供水、用水、节水及其相关管理活动", false⟩
def check_8d89cff50cae_2 := route domain_8d89cff50cae_2
theorem rule_8d89cff50cae_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8d89cff50cae_2 p c fact other = .included ↔ territory domain_8d89cff50cae_2 p c ∧
    fact domain_8d89cff50cae_2.subject = .yes ∧ (domain_8d89cff50cae_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8d89cff50cae_2 p c fact other
example : check_8d89cff50cae_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_8d89cff50cae_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8d89cff50cae_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文
第十三条　城镇供水水源应当优先利用地表水，严格保护地下水源。有下列情形之一的，不得批准取用地下水：
（一）可以利用地表水供水的；
（二）在地下水超采区域内的；
（三）在建筑物或者构筑物安全保护区内的；
（四）可能污染地下水的；
（五）在城镇公共供水管网覆盖范围内的。
对原取用地下水作供水水源，具有前款情形之一的，应当由县级以上人民政府制定限期关闭计划，并监督实施。
列举情形之一 · 「有下列情形之一的，不得批准取用地下水：」
-/
def check_8d89cff50cae_13 := review .alternative 5
theorem rule_8d89cff50cae_13 (xs : List Item) :
    check_8d89cff50cae_13 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_8d89cff50cae_13 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_8d89cff50cae_13 (List.replicate 5 .no) = .clear := by decide
example : check_8d89cff50cae_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_8d89cff50cae_13 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文
第三十一条　供水单位应当遵守下列规定：
（一）供水水质符合国家生活饮用水卫生标准；
（二）按照规定设置供水管网水压测试点，并保证供水管网压力符合城镇供水水压标准；
（三）保障稳定、不间断供水；
（四）安装的结算水表符合国家计量规定，并定期检定、维修和更换；
（五）建立经营服务信息公开制度，公开水质、水价等相关信息，接受公众监督；
（六）建立投诉、查询专线和投诉处理机制，及时答复、处理用户反映的供水问题；
（七）按照城镇供水、卫生健康主管部门的要求，报送有关资料；
（八）法律、法规规定的其他义务。
分项义务 · 「供水单位应当遵守下列规定：」
-/
def check_8d89cff50cae_31 := review .obligation 8
theorem rule_8d89cff50cae_31 (xs : List Item) :
    check_8d89cff50cae_31 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_8d89cff50cae_31 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_8d89cff50cae_31 (List.replicate 8 .yes) = .clear := by decide
example : check_8d89cff50cae_31 (List.replicate 8 .unknown) = .pending := by decide
example : check_8d89cff50cae_31 (List.replicate 7 .no) = .wrongCount := by decide

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文
第二条　本条例适用于本省行政区域内大气污染防治及其监督管理。
地域和事项 · 「本条例适用于本省行政区域内大气污染防治及其监督管理。」
-/
def domain_5be3f7717b57_2 : Domain := ⟨"湖北省", "", "大气污染防治及其监督管理", false⟩
def check_5be3f7717b57_2 := route domain_5be3f7717b57_2
theorem rule_5be3f7717b57_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5be3f7717b57_2 p c fact other = .included ↔ territory domain_5be3f7717b57_2 p c ∧
    fact domain_5be3f7717b57_2.subject = .yes ∧ (domain_5be3f7717b57_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5be3f7717b57_2 p c fact other
example : check_5be3f7717b57_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_5be3f7717b57_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5be3f7717b57_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文
第五条　县级以上人民政府生态环境主管部门对大气污染防治实施统一监督管理，履行下列职责：
（一）贯彻实施有关大气污染防治的法律法规、政策措施；
（二）依法拟定地方大气环境质量标准和大气污染物排放标准；
（三）依法编制大气环境质量限期达标规划；
（四）依法开展大气环境质量和大气污染源监测、预警；
（五）组织实施重点大气污染物排放总量控制；
（六）组织开展大气环境质量改善目标、大气污染防治重点任务完成情况考核工作；
（七）依法开展大气污染防治执法；
（八）法律、法规规定的其他职责。
分项义务 · 「县级以上人民政府生态环境主管部门对大气污染防治实施统一监督管理，履行下列职责：」
-/
def check_5be3f7717b57_5 := review .obligation 8
theorem rule_5be3f7717b57_5 (xs : List Item) :
    check_5be3f7717b57_5 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_5be3f7717b57_5 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_5be3f7717b57_5 (List.replicate 8 .yes) = .clear := by decide
example : check_5be3f7717b57_5 (List.replicate 8 .unknown) = .pending := by decide
example : check_5be3f7717b57_5 (List.replicate 7 .no) = .wrongCount := by decide

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文
第四十五条　在用机动车船应当依法进行排放检验。
机动车排放检验机构应当履行下列义务：
（一）公开检验资质、检验制度、检验程序、检验方法、污染物排放限值、收费标准、监督投诉电话；
（二）按照技术规范进行检验，出具真实、准确的检验报告；
（三）按照规定保存检验数据、视频；
（四）不得要求机动车到指定的场所进行排放污染维修、保养；
（五）法律、法规规定的其他义务。
船舶检验机构在对船舶进行检验时，应当按照规定对船舶发动机及有关设备进行排放检验。经排放检验合格的船舶，方可投入运营；经排放检验不合格的船舶，应当暂停运营，对船舶进行维修或者加装污染控制装置。
县级以上人民政府生态环境、交通运输和市场监督管理主管部门应当对机动车排放检验机构和船舶检验机构的排放检验情况进行监督检查。
分项义务 · 「机动车排放检验机构应当履行下列义务：」
-/
def check_5be3f7717b57_45 := review .obligation 5
theorem rule_5be3f7717b57_45 (xs : List Item) :
    check_5be3f7717b57_45 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_5be3f7717b57_45 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_5be3f7717b57_45 (List.replicate 5 .yes) = .clear := by decide
example : check_5be3f7717b57_45 (List.replicate 5 .unknown) = .pending := by decide
example : check_5be3f7717b57_45 (List.replicate 4 .no) = .wrongCount := by decide

/- 《湖北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730efbbc0629f6
原文
第二条　本条例适用于本省行政区域内的学校安全管理、应急与事故处置等相关工作。
本条例所称学校，包括幼儿园、中小学校（含普通中小学、中等职业学校、特殊教育学校、专门学校）、高等学校等。
本条例所称学校安全，包括学校（含校园及周边）和学校组织的校外活动中学生和教职工人身财产安全以及学校的正常教育教学秩序。
地域和事项 · 「本条例适用于本省行政区域内的学校安全管理、应急与事故处置等相关工作。」
-/
def domain_baff3bd55a11_2 : Domain := ⟨"湖北省", "", "的学校安全管理、应急与事故处置等相关工作", false⟩
def check_baff3bd55a11_2 := route domain_baff3bd55a11_2
theorem rule_baff3bd55a11_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_baff3bd55a11_2 p c fact other = .included ↔ territory domain_baff3bd55a11_2 p c ∧
    fact domain_baff3bd55a11_2.subject = .yes ∧ (domain_baff3bd55a11_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_baff3bd55a11_2 p c fact other
example : check_baff3bd55a11_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_baff3bd55a11_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_baff3bd55a11_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文
第二十四条　生产经营单位发包生产经营项目、出租场所的，应当遵守下列规定：
（一）签订安全生产管理协议，或者在相关协议中约定各自的安全生产管理职责，书面告知发包项目、出租场所的基本情况和安全生产要求；
（二）统一协调管理承包方、承租方安全生产工作；
（三）定期进行安全检查，督促承包方、承租方及时消除事故隐患。
承包方、承租方应当依法负责本单位安全生产工作；发生生产安全事故时，应当及时报告负有安全生产监督管理职责的部门，并告知发包方、出租方。
矿山、金属冶炼建设项目和用于生产、储存、装卸危险物品的建设项目的施工单位应当加强对施工项目的安全管理，不得倒卖、出租、出借、挂靠或者以其他形式非法转让施工资质，不得将其承包的全部建设工程转包给第三人或者将其承包的全部建设工程支解以后以分包的名义分别转包给第三人，不得将工程分包给不具备相应资质条件的单位。
分项义务 · 「生产经营单位发包生产经营项目、出租场所的，应当遵守下列规定：」
-/
def check_aada10e7d458_24 := review .obligation 3
theorem rule_aada10e7d458_24 (xs : List Item) :
    check_aada10e7d458_24 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_aada10e7d458_24 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_aada10e7d458_24 (List.replicate 3 .yes) = .clear := by decide
example : check_aada10e7d458_24 (List.replicate 3 .unknown) = .pending := by decide
example : check_aada10e7d458_24 (List.replicate 2 .no) = .wrongCount := by decide

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文
第二十七条　存在粉尘爆炸危险的生产经营单位应当遵守下列规定：
（一）作业场所符合标准要求，禁止设置在违规多层房、安全间距不达标厂房和居民区内；
（二）按照标准设计、安装、使用和维护除尘、防尘、防雷、防静电等安全设施，存在铝镁等金属粉尘的作业场所配备防水防潮设施；
（三）执行安全操作规程，禁止从业人员不按照规定佩戴使用防尘、防静电等劳动防护用品作业；
（四）除尘系统停止运行或者粉尘超标时，立即停止作业，撤出作业人员。
分项义务 · 「存在粉尘爆炸危险的生产经营单位应当遵守下列规定：」
-/
def check_aada10e7d458_27 := review .obligation 4
theorem rule_aada10e7d458_27 (xs : List Item) :
    check_aada10e7d458_27 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_aada10e7d458_27 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_aada10e7d458_27 (List.replicate 4 .yes) = .clear := by decide
example : check_aada10e7d458_27 (List.replicate 4 .unknown) = .pending := by decide
example : check_aada10e7d458_27 (List.replicate 3 .no) = .wrongCount := by decide

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文
第三十八条　人员密集场所的生产经营单位应当遵守下列规定：
（一）场所的空气质量、采光照明、噪声等符合有关标准、规范要求；
（二）不得改变场所建筑物主体和承重结构或者设置影响逃生和救援的障碍物；
（三）保障安全出口和疏散通道畅通，并按照规定设置明显标志；
（四）按照规定配备应急广播和指挥系统、应急照明设施、消防器材、监控系统，并确保完好、有效；
（五）制定并及时修订生产安全事故应急救援预案，配备应急救援人员，定期组织事故应急救援演练；
（六）场所实际容纳的人员不超过规定的容纳人数，临近规定容纳人数时，应当采取措施严格控制人员进入并及时疏散。
分项义务 · 「人员密集场所的生产经营单位应当遵守下列规定：」
-/
def check_aada10e7d458_38 := review .obligation 6
theorem rule_aada10e7d458_38 (xs : List Item) :
    check_aada10e7d458_38 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_aada10e7d458_38 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_aada10e7d458_38 (List.replicate 6 .yes) = .clear := by decide
example : check_aada10e7d458_38 (List.replicate 6 .unknown) = .pending := by decide
example : check_aada10e7d458_38 (List.replicate 5 .no) = .wrongCount := by decide

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文
第四十五条　县级以上人民政府安全生产委员会是本级人民政府安全生产议事协调机构，履行下列职责：
（一）研究确定各成员单位职责分工，指导协调、监督检查成员单位安全生产工作；
（二）及时组织研判重大安全风险，全面排查、有效化解重大事故隐患，防止和减少生产安全事故；
（三）组织巡查考核下级人民政府安全生产工作；
（四）按照规定组织对发生生产安全事故，或者未有效监督治理事故隐患的本级人民政府有关部门和下级人民政府负责人进行约谈；
（五）统筹协调、推动解决本行政区域内安全生产工作中的重大事项和重大问题；
（六）法律、法规和本级人民政府规定的其他职责。
安全生产委员会可以根据需要设立专业委员会，对重点行业、领域安全生产工作实施统筹协调和指导。
分项义务 · 「县级以上人民政府安全生产委员会是本级人民政府安全生产议事协调机构，履行下列职责：」
-/
def check_aada10e7d458_45 := review .obligation 6
theorem rule_aada10e7d458_45 (xs : List Item) :
    check_aada10e7d458_45 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_aada10e7d458_45 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_aada10e7d458_45 (List.replicate 6 .yes) = .clear := by decide
example : check_aada10e7d458_45 (List.replicate 6 .unknown) = .pending := by decide
example : check_aada10e7d458_45 (List.replicate 5 .no) = .wrongCount := by decide

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文
第二条　本条例适用于本省行政区域内的宗教事务及其管理活动。
地域和事项 · 「本条例适用于本省行政区域内的宗教事务及其管理活动。」
-/
def domain_eb60720ae008_2 : Domain := ⟨"湖北省", "", "的宗教事务及其管理活动", false⟩
def check_eb60720ae008_2 := route domain_eb60720ae008_2
theorem rule_eb60720ae008_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_eb60720ae008_2 p c fact other = .included ↔ territory domain_eb60720ae008_2 p c ∧
    fact domain_eb60720ae008_2.subject = .yes ∧ (domain_eb60720ae008_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_eb60720ae008_2 p c fact other
example : check_eb60720ae008_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_eb60720ae008_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_eb60720ae008_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文
第八条　代表应当履行下列义务：
（一）模范地遵守宪法和法律法规，保守国家秘密，在自己参加的生产、工作和社会活动中，协助宪法和法律法规的实施；
（二）按时出席本级人民代表大会会议，认真审议各项议案、报告和其他议题，发表意见，参加选举和表决，遵守会议纪律，做好会议期间的各项工作；
（三）带头宣传贯彻本级人民代表大会会议精神；
（四）积极参加统一组织的视察、专题调研、执法检查等履职活动；
（五）加强履职学习和调查研究，不断提高履职能力；
（六）与原选区选民或者原选举单位和人民群众保持密切联系，听取和反映他们的意见和要求，努力为人民服务；
（七）带头践行社会主义核心价值观，铸牢中华民族共同体意识，自觉遵守社会公德、职业道德，廉洁自律，公道正派，勤勉尽责；
（八）法律法规规定的其他义务。
分项义务 · 「代表应当履行下列义务：」
-/
def check_8ce4bcdbcd26_8 := review .obligation 8
theorem rule_8ce4bcdbcd26_8 (xs : List Item) :
    check_8ce4bcdbcd26_8 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_8ce4bcdbcd26_8 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_8ce4bcdbcd26_8 (List.replicate 8 .yes) = .clear := by decide
example : check_8ce4bcdbcd26_8 (List.replicate 8 .unknown) = .pending := by decide
example : check_8ce4bcdbcd26_8 (List.replicate 7 .no) = .wrongCount := by decide

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文
第十二条　有下列情形之一的，县级以上的地方各级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团给予褒扬激励：
（一）代表议案、建议、批评和意见等发挥重要作用的；
（二）代表小组、代表联络站做出突出贡献的；
（三）有关机关、组织高质量办理代表建议、批评和意见的；
（四）有关机关、组织密切联系代表、联系人民群众的；
（五）其他在代表工作中发挥重要作用的。
县级以上的地方各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团应当通过多种方式宣传代表依法履职、发挥作用的典型事迹，展现代表践行全过程人民民主的生动实践。
列举情形之一 · 「有下列情形之一的，县级以上的地方各级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团给予褒扬激励：」
-/
def check_8ce4bcdbcd26_12 := review .alternative 5
theorem rule_8ce4bcdbcd26_12 (xs : List Item) :
    check_8ce4bcdbcd26_12 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_8ce4bcdbcd26_12 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_8ce4bcdbcd26_12 (List.replicate 5 .no) = .clear := by decide
example : check_8ce4bcdbcd26_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_8ce4bcdbcd26_12 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《湖北省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ae2e5114
原文
第二条　本省行政区域内国防动员的准备、实施以及相关活动，适用本办法。
地域和事项 · 「本省行政区域内国防动员的准备、实施以及相关活动，适用本办法。」
-/
def domain_34a2ba448c9c_2 : Domain := ⟨"湖北省", "", "国防动员的准备、实施以及相关活动", false⟩
def check_34a2ba448c9c_2 := route domain_34a2ba448c9c_2
theorem rule_34a2ba448c9c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_34a2ba448c9c_2 p c fact other = .included ↔ territory domain_34a2ba448c9c_2 p c ∧
    fact domain_34a2ba448c9c_2.subject = .yes ∧ (domain_34a2ba448c9c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_34a2ba448c9c_2 p c fact other
example : check_34a2ba448c9c_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_34a2ba448c9c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_34a2ba448c9c_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ae2e5114
原文
第十二条　省国防动员委员会履行下列工作职责：
（一）贯彻执行国务院、中央军事委员会和上级国防动员委员会有关国防动员工作的方针、政策和命令，依法开展国防动员工作；
（二）组织、指导、协调人民武装动员、国民经济动员、科技动员、政治动员、信息动员、医疗卫生动员、装备动员和人民防空、交通战备、国防教育等工作；
（三）组织编制省国防动员计划和实施预案；
（四）检查评估省国防动员计划和实施预案的落实情况；
（五）组织协调本省国防动员潜力统计调查工作；
（六）指导市、县级国防动员委员会做好国防动员的各项工作；
（七）法律、法规和上级国防动员委员会赋予的其他职责。
分项义务 · 「省国防动员委员会履行下列工作职责：」
-/
def check_34a2ba448c9c_12 := review .obligation 7
theorem rule_34a2ba448c9c_12 (xs : List Item) :
    check_34a2ba448c9c_12 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_34a2ba448c9c_12 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_34a2ba448c9c_12 (List.replicate 7 .yes) = .clear := by decide
example : check_34a2ba448c9c_12 (List.replicate 7 .unknown) = .pending := by decide
example : check_34a2ba448c9c_12 (List.replicate 6 .no) = .wrongCount := by decide

/- 《湖北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2b016632a8
原文
第二条　本办法适用于本省行政区域内的工会组织及其相关活动。
地域和事项 · 「本办法适用于本省行政区域内的工会组织及其相关活动。」
-/
def domain_6d2ca807370c_2 : Domain := ⟨"湖北省", "", "的工会组织及其相关活动", false⟩
def check_6d2ca807370c_2 := route domain_6d2ca807370c_2
theorem rule_6d2ca807370c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6d2ca807370c_2 p c fact other = .included ↔ territory domain_6d2ca807370c_2 p c ∧
    fact domain_6d2ca807370c_2.subject = .yes ∧ (domain_6d2ca807370c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6d2ca807370c_2 p c fact other
example : check_6d2ca807370c_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_6d2ca807370c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6d2ca807370c_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省实施《中华人民共和国广告法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e9dcef0dee
原文
第二条　本办法适用于本省行政区域内从事广告经营管理活动的单位和个人。
本办法所称广告，是指商品经营者或者服务提供者通过一定媒介和形式直接或者间接介绍自己所推销的商品或者所提供的服务的商业广告。
地域和事项 · 「本办法适用于本省行政区域内从事广告经营管理活动的单位和个人。」
-/
def domain_926344260f0c_2 : Domain := ⟨"湖北省", "", "从事广告经营管理活动的单位和个人", false⟩
def check_926344260f0c_2 := route domain_926344260f0c_2
theorem rule_926344260f0c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_926344260f0c_2 p c fact other = .included ↔ territory domain_926344260f0c_2 p c ∧
    fact domain_926344260f0c_2.subject = .yes ∧ (domain_926344260f0c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_926344260f0c_2 p c fact other
example : check_926344260f0c_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_926344260f0c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_926344260f0c_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb271854f0a56
原文
第七条　村民委员会应当依法履行下列职责：
（一）宣传和贯彻宪法、法律、法规和国家政策，教育引导村民依法行使权利、履行义务，遵守并组织实施村民自治章程和村规民约，维护村民的合法权益，接受村民监督；
（二）召集村民会议、村民代表会议并向其报告工作，负责实施村民会议、村民代表会议的决定、决议；
（三）组织实施本村经济和社会发展规划、村庄规划、年度计划，办理本村的公共事务和公益事业，兴修和维护道路、水利等基础设施，改善村民生活环境和居住条件；
（四）支持和组织村民依法发展各种形式的经济，承担本村生产经营的服务和协调工作；
（五）支持集体经济组织依法进行经济活动，推进以家庭经营为基础，集体经营、合作经营、企业经营共同发展的农业经营方式，支持各类新型农业经营主体和新型职业农民的发展培育，保障集体经济组织和村民、承包经营户、联户或者合伙的合法财产权和其他合法权益；
（六）管理本村财务、政府拨款和捐赠资金，建立健全民主理财制度，依法依规定期向村民公开财务收支情况；
（七）依法管理本村属于村民集体所有的土地和其他财产，引导村民合理利用自然资源，保护和改善生态环境；
（八）支持和引导村民保护传统村落和民居等历史文物古迹，传承优秀文化遗产；
（九）开展健康有益的文化体育活动，普及农村实用科学技术知识，促进男女平等，做好卫生和计划生育工作，倡导移风易俗、尊老爱幼、扶贫济困、助残扶孤、见义勇为，反对封建迷信、邪教活动，树立社会主义新风尚；
（十）支持服务性、公益性、互助性社会组织依法开展活动，推动农村社区建设；
（十一）调解民间纠纷，促进村民之间、村与村之间团结、互助，协调本村与驻村机关、团体、部队和企业事业单位之间的关系，组织村民预防自然灾害、安全事故，协助人民政府维护社会治安和社会稳定；
（十二）在多民族村民居住的村，教育和引导各民族村民互相尊重、互相团结、共同发展；
（十三）履行法律、法规、规章规定的其他职责。
分项义务 · 「村民委员会应当依法履行下列职责：」
-/
def check_d83a689ed2cf_7 := review .obligation 13
theorem rule_d83a689ed2cf_7 (xs : List Item) :
    check_d83a689ed2cf_7 xs = .unmet ↔ xs.length = 13 ∧ Item.no ∈ xs :=
  finding_iff .obligation 13 xs
example : check_d83a689ed2cf_7 (.no :: List.replicate 12 .unknown) = .unmet := by decide
example : check_d83a689ed2cf_7 (List.replicate 13 .yes) = .clear := by decide
example : check_d83a689ed2cf_7 (List.replicate 13 .unknown) = .pending := by decide
example : check_d83a689ed2cf_7 (List.replicate 12 .no) = .wrongCount := by decide

/- 《湖北省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da5c257e67
原文
第十四条　有下列情形之一的，水土保持方案不予批准：
（一）国土空间规划确定的禁止开发区域内不符合主体功能定位的生产建设项目；
（二）在二十五度以上陡坡地实施的非水土流失预防和治理的开发项目；
（三）崩塌、滑坡危险区和泥石流易发区内开垦、取土、挖砂、开矿、采石、伐木的项目；
（四）水工程不符合流域综合规划的；
（五）位于重要江河、湖泊水功能一级区的保护区和保留区内可能严重影响水质的项目，以及对水功能二级区的饮用水水源区水质有影响的项目；
（六）实行分期建设，其前期工程存在水土保持方案未报批、未落实或者水土保持设施未验收等违法行为，尚未改正的；
（七）法律、法规规定的其他情形。
依法应当编制水土保持方案的生产建设项目，生产建设单位未编制水土保持方案或者水土保持方案未经水行政主管部门批准的，不得开工建设。
列举情形之一 · 「有下列情形之一的，水土保持方案不予批准：」
-/
def check_278d154d3bcf_14 := review .alternative 7
theorem rule_278d154d3bcf_14 (xs : List Item) :
    check_278d154d3bcf_14 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_278d154d3bcf_14 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_278d154d3bcf_14 (List.replicate 7 .no) = .clear := by decide
example : check_278d154d3bcf_14 (List.replicate 7 .unknown) = .pending := by decide
example : check_278d154d3bcf_14 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《湖北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da15777e5e
原文
第二条　在本省行政区域内保护、开发、利用、节约和管理水资源，防治水害，适用本办法。
地域和事项 · 「在本省行政区域内保护、开发、利用、节约和管理水资源，防治水害，适用本办法。」
-/
def domain_516d8b90dda1_2 : Domain := ⟨"湖北省", "", "保护、开发、利用、节约和管理水资源，防治水害", false⟩
def check_516d8b90dda1_2 := route domain_516d8b90dda1_2
theorem rule_516d8b90dda1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_516d8b90dda1_2 p c fact other = .included ↔ territory domain_516d8b90dda1_2 p c ∧
    fact domain_516d8b90dda1_2.subject = .yes ∧ (domain_516d8b90dda1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_516d8b90dda1_2 p c fact other
example : check_516d8b90dda1_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_516d8b90dda1_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_516d8b90dda1_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a8133290d
原文
第二条　在本省行政区域内从事养殖和捕捞水生动物、水生植物等渔业生产活动，适用本办法。
地域和事项 · 「在本省行政区域内从事养殖和捕捞水生动物、水生植物等渔业生产活动，适用本办法。」
-/
def domain_0cb718d21210_2 : Domain := ⟨"湖北省", "", "从事养殖和捕捞水生动物、水生植物等渔业生产活动", false⟩
def check_0cb718d21210_2 := route domain_0cb718d21210_2
theorem rule_0cb718d21210_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0cb718d21210_2 p c fact other = .included ↔ territory domain_0cb718d21210_2 p c ∧
    fact domain_0cb718d21210_2.subject = .yes ∧ (domain_0cb718d21210_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0cb718d21210_2 p c fact other
example : check_0cb718d21210_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_0cb718d21210_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0cb718d21210_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9d00d3a92
原文
第五条　县以上人民政府卫生行政部门承担具体工作，履行下列职责：
（一）宣传动员和组织无偿献血；
（二）根据当地用血需求情况；拟定并报请本级人民政府下达公民献血年度计划；
（三）组织、调配血源；
（四）管理和发放《无偿献血证》；
（五）管理和审批医疗用血。
分项义务 · 「县以上人民政府卫生行政部门承担具体工作，履行下列职责：」
-/
def check_464f23542bda_5 := review .obligation 5
theorem rule_464f23542bda_5 (xs : List Item) :
    check_464f23542bda_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_464f23542bda_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_464f23542bda_5 (List.replicate 5 .yes) = .clear := by decide
example : check_464f23542bda_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_464f23542bda_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《湖北省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612070f502b9
原文
第二条　本办法适用于本省行政区域内的老年人权益保障及相关活动。
地域和事项 · 「本办法适用于本省行政区域内的老年人权益保障及相关活动。」
-/
def domain_ae7d3f2562ee_2 : Domain := ⟨"湖北省", "", "的老年人权益保障及相关活动", false⟩
def check_ae7d3f2562ee_2 := route domain_ae7d3f2562ee_2
theorem rule_ae7d3f2562ee_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ae7d3f2562ee_2 p c fact other = .included ↔ territory domain_ae7d3f2562ee_2 p c ∧
    fact domain_ae7d3f2562ee_2.subject = .yes ∧ (domain_ae7d3f2562ee_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ae7d3f2562ee_2 p c fact other
example : check_ae7d3f2562ee_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_ae7d3f2562ee_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ae7d3f2562ee_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1034b16579c
原文
第二条　在本省行政区域内从事能源利用、监督管理和节能技术的开发、应用等活动，适用本办法。
地域和事项 · 「在本省行政区域内从事能源利用、监督管理和节能技术的开发、应用等活动，适用本办法。」
-/
def domain_60eb3371f326_2 : Domain := ⟨"湖北省", "", "从事能源利用、监督管理和节能技术的开发、应用等活动", false⟩
def check_60eb3371f326_2 := route domain_60eb3371f326_2
theorem rule_60eb3371f326_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_60eb3371f326_2 p c fact other = .included ↔ territory domain_60eb3371f326_2 p c ∧
    fact domain_60eb3371f326_2.subject = .yes ∧ (domain_60eb3371f326_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_60eb3371f326_2 p c fact other
example : check_60eb3371f326_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_60eb3371f326_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_60eb3371f326_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文
第二条　本办法适用于本省行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人。
地域和事项 · 「本办法适用于本省行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人。」
-/
def domain_c95c89e21102_2 : Domain := ⟨"湖北省", "", "的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人", false⟩
def check_c95c89e21102_2 := route domain_c95c89e21102_2
theorem rule_c95c89e21102_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c95c89e21102_2 p c fact other = .included ↔ territory domain_c95c89e21102_2 p c ∧
    fact domain_c95c89e21102_2.subject = .yes ∧ (domain_c95c89e21102_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c95c89e21102_2 p c fact other
example : check_c95c89e21102_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_c95c89e21102_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c95c89e21102_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文
第三十六条　机动车在高速公路上行驶时，必须遵守下列规定：
（一）超车时应当与前后车辆保持安全的距离，并按规定使用转向灯；
（二）遇前方因交通事故、交通管制导致交通阻塞，以低于高速公路规定最低时速通行时，除执行救援、清障等任务的专用车辆外，其他车辆应当开启危险报警闪光灯并在行车道上依次排队停车等候或缓慢跟行，不得占用紧急停车带停车或行车；
（三）不得在匝道、加速车道或者减速车道上超车、停车；
（四）不得在行车道、加速车道、减速车道、匝道上停车检修车辆；
（五）除遇到障碍、发生故障以及发生交通事故必须停车外，不得随意停车；
（六）摩托车在高速公路上行驶时不得载人，并在最右侧行车道靠右侧通行；
（七）通过施工路段时，不得违反禁令、警示标志和标线的指示行驶；
（八）不得在高速公路上停车上下乘客。
分项义务 · 「机动车在高速公路上行驶时，必须遵守下列规定：」
-/
def check_c95c89e21102_36 := review .obligation 8
theorem rule_c95c89e21102_36 (xs : List Item) :
    check_c95c89e21102_36 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_c95c89e21102_36 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_c95c89e21102_36 (List.replicate 8 .yes) = .clear := by decide
example : check_c95c89e21102_36 (List.replicate 8 .unknown) = .pending := by decide
example : check_c95c89e21102_36 (List.replicate 7 .no) = .wrongCount := by decide

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文
第六十五条　行人、乘车人有下列行为之一的，处警告或者50元罚款：
（一）扒车、强行拦车或者抛物击车的；
（二）跨越、倚坐道路隔离设施的；
（三）行人进入高速公路、城市快速路的；
（四）乘车人向车外抛撒物品的；
（五）在机动车道内兜售物品、散发广告的；
（六）在高速公路上车辆发生故障或者事故后，乘车人不迅速转移到右侧路肩上或者应急车道内的。
对进入高速公路、城市快速路的行人除处罚外，应当责令其迅速离去。
列举情形之一 · 「行人、乘车人有下列行为之一的，处警告或者50元罚款：」
-/
def check_c95c89e21102_65 := review .alternative 6
theorem rule_c95c89e21102_65 (xs : List Item) :
    check_c95c89e21102_65 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_c95c89e21102_65 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_c95c89e21102_65 (List.replicate 6 .no) = .clear := by decide
example : check_c95c89e21102_65 (List.replicate 6 .unknown) = .pending := by decide
example : check_c95c89e21102_65 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文
第六十六条　非机动车驾驶人有下列行为之一的，处警告或者50元罚款：
（一）非机动车未依法登记，上道路行驶的；
（二）非下肢残疾人驾驶残疾人机动轮椅车的；
（三）驾驶非机动车进入高速公路、城市快速路的；
（四）驾驶非机动车不按交通信号规定通行的；
（五）驾驶非机动车违反规定载人载物的；
（六）驾驶非机动车在机动车之间穿行的；
（七）醉酒驾驶非机动车的；
（八）驾驶非机动车牵引、攀扶车辆或者被其他车辆牵引的；
（九）自行车、人力三轮车加装动力装置的；
（十）擅自改变电动自行车、残疾人机动轮椅车结构、主要技术参数和性能的。
对驾驶非机动车进入高速公路、城市快速路的，除处罚外，应当责令其迅速离去；拒绝接受罚款处罚的，可以扣留非机动车。
列举情形之一 · 「非机动车驾驶人有下列行为之一的，处警告或者50元罚款：」
-/
def check_c95c89e21102_66 := review .alternative 10
theorem rule_c95c89e21102_66 (xs : List Item) :
    check_c95c89e21102_66 xs = .matched ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 10 xs
example : check_c95c89e21102_66 (.yes :: List.replicate 9 .unknown) = .matched := by decide
example : check_c95c89e21102_66 (List.replicate 10 .no) = .clear := by decide
example : check_c95c89e21102_66 (List.replicate 10 .unknown) = .pending := by decide
example : check_c95c89e21102_66 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文
第六十八条　机动车驾驶人驾驶机动车有下列行为之一的，处警告或者50元罚款：
（一）摩托车驾驶人未按规定戴安全头盔的；
（二）驾驶摩托车手离车把或者在车把上悬挂物品的；
（三）摩托车违反载人规定载人的；
（四）未按规定使用安全带的；
（五）在车门、车厢没有关好时行车的；
（六）向车外抛撒物品的；
（七）行车时拨打、接听手持电话，观看视频节目的；
（八）违反警告标志、警告标线指示的；
（九）不按规定使用灯光的；
（十）不在机动车道内行驶或者不按规定车道行驶或者违反规定使用公交专用车道的；
（十一）变更车道影响其他车辆正常行驶的；
（十二）遇前方机动车停车排队等候或者缓慢行驶时，在人行横道、网状线区域停车等候的；
（十三）通过路口遇停止信号停在停车线以内或者路口内的；
（十四）非营运机动车载客超过核定人数的；
（十五）违反挂车规定的。
列举情形之一 · 「机动车驾驶人驾驶机动车有下列行为之一的，处警告或者50元罚款：」
-/
def check_c95c89e21102_68 := review .alternative 15
theorem rule_c95c89e21102_68 (xs : List Item) :
    check_c95c89e21102_68 xs = .matched ↔ xs.length = 15 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 15 xs
example : check_c95c89e21102_68 (.yes :: List.replicate 14 .unknown) = .matched := by decide
example : check_c95c89e21102_68 (List.replicate 15 .no) = .clear := by decide
example : check_c95c89e21102_68 (List.replicate 15 .unknown) = .pending := by decide
example : check_c95c89e21102_68 (List.replicate 14 .yes) = .wrongCount := by decide

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文
第七十条　机动车驾驶人有下列行为之一的，处警告或者200元罚款：
（一）未取得机动车号牌上道路行驶的；
（二）上道路行驶的机动车未悬挂机动车号牌的；
（三）不按交通信号灯规定通行的；
（四）机动车逆向行驶的；
（五）驾驶与驾驶证载明的准驾车型不相符合的车辆的；
（六）驾驶安全设施不全或者机件不符合安全技术标准等存在安全隐患的机动车的；
（七）连续驾驶机动车超过4小时未停车休息或者停车休息时间少于20分钟的；
（八）服用国家管制的精神药品、麻醉药品或者患有妨碍安全驾驶的疾病仍继续驾驶机动车的；
（九）在实习期内驾驶不准驾驶的机动车的；
（十）违反规定运载危险物品的；
（十一）运载货物长度、宽度、高度超过规定的；
（十二）运载超限物品未悬挂明显标志或者违反指定时间、路线、行驶速度的；
（十三）其他机动车喷涂特种车特定标志图案的；
（十四）故意遮挡、污损牌号导致牌号辨认不清的；
（十五）未按规定喷涂放大的牌号的。
列举情形之一 · 「机动车驾驶人有下列行为之一的，处警告或者200元罚款：」
-/
def check_c95c89e21102_70 := review .alternative 15
theorem rule_c95c89e21102_70 (xs : List Item) :
    check_c95c89e21102_70 xs = .matched ↔ xs.length = 15 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 15 xs
example : check_c95c89e21102_70 (.yes :: List.replicate 14 .unknown) = .matched := by decide
example : check_c95c89e21102_70 (List.replicate 15 .no) = .clear := by decide
example : check_c95c89e21102_70 (List.replicate 15 .unknown) = .pending := by decide
example : check_c95c89e21102_70 (List.replicate 14 .yes) = .wrongCount := by decide

/- 《湖北省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9ed59664b4e
原文
第二条　本条例适用于本省行政区域内家庭教育的实施、指导、服务等活动。
本条例所称家庭教育，是指未成年人的父母或者其他监护人、共同生活的其他成年家庭成员对未成年人的正面教育、引导和积极影响。
地域和事项 · 「本条例适用于本省行政区域内家庭教育的实施、指导、服务等活动。」
-/
def domain_ab603a8d45d2_2 : Domain := ⟨"湖北省", "", "家庭教育的实施、指导、服务等活动", false⟩
def check_ab603a8d45d2_2 := route domain_ab603a8d45d2_2
theorem rule_ab603a8d45d2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ab603a8d45d2_2 p c fact other = .included ↔ territory domain_ab603a8d45d2_2 p c ∧
    fact domain_ab603a8d45d2_2.subject = .yes ∧ (domain_ab603a8d45d2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ab603a8d45d2_2 p c fact other
example : check_ab603a8d45d2_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_ab603a8d45d2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ab603a8d45d2_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9ed59664b4e
原文
第三十二条　未成年人的父母应当与未成年子女共同生活，提高亲子陪伴质量，并保持良好的亲子沟通。
未成年人的父母或者其他监护人因工作、学习等原因在一定期限内不能完全履行监护职责的，应当履行下列义务：
（一）委托具有照护能力的完全民事行为能力人代为照护，并与被委托人共同实施家庭教育；
（二）及时将委托照护情况告知未成年人所在学校、幼儿园和居住地的村（居）民委员会，加强和未成年人所在学校、幼儿园的沟通；
（三）与未成年人、被委托人至少每周联系和交流一次，了解未成年人的生活、学习、心理等情况，并给予未成年人亲情关爱；
（四）接到被委托人、村（居）民委员会、学校、幼儿园等关于未成年人心理、行为异常的通知后，应当及时采取干预措施。
分项义务 · 「未成年人的父母或者其他监护人因工作、学习等原因在一定期限内不能完全履行监护职责的，应当履行下列义务：」
-/
def check_ab603a8d45d2_32 := review .obligation 4
theorem rule_ab603a8d45d2_32 (xs : List Item) :
    check_ab603a8d45d2_32 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_ab603a8d45d2_32 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_ab603a8d45d2_32 (List.replicate 4 .yes) = .clear := by decide
example : check_ab603a8d45d2_32 (List.replicate 4 .unknown) = .pending := by decide
example : check_ab603a8d45d2_32 (List.replicate 3 .no) = .wrongCount := by decide

/- 《湖北省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f13063127e4
原文
第二条　本省行政区域内各级人民政府、用人单位、劳动者、公共就业服务机构、职业中介机构和其他组织进行的与就业有关的活动，适用本条例。
地域和事项 · 「本省行政区域内各级人民政府、用人单位、劳动者、公共就业服务机构、职业中介机构和其他组织进行的与就业有关的活动，适用本条例。」
-/
def domain_436973e351c5_2 : Domain := ⟨"湖北省", "", "各级人民政府、用人单位、劳动者、公共就业服务机构、职业中介机构和其他组织进行的与就业有关的活动", false⟩
def check_436973e351c5_2 := route domain_436973e351c5_2
theorem rule_436973e351c5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_436973e351c5_2 p c fact other = .included ↔ territory domain_436973e351c5_2 p c ∧
    fact domain_436973e351c5_2.subject = .yes ∧ (domain_436973e351c5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_436973e351c5_2 p c fact other
example : check_436973e351c5_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_436973e351c5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_436973e351c5_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文
第二条　本办法适用于本省行政区域内居民委员会的选举工作。
地域和事项 · 「本办法适用于本省行政区域内居民委员会的选举工作。」
-/
def domain_a588f2b4c5d3_2 : Domain := ⟨"湖北省", "", "居民委员会的选举工作", false⟩
def check_a588f2b4c5d3_2 := route domain_a588f2b4c5d3_2
theorem rule_a588f2b4c5d3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a588f2b4c5d3_2 p c fact other = .included ↔ territory domain_a588f2b4c5d3_2 p c ∧
    fact domain_a588f2b4c5d3_2.subject = .yes ∧ (domain_a588f2b4c5d3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a588f2b4c5d3_2 p c fact other
example : check_a588f2b4c5d3_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_a588f2b4c5d3_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a588f2b4c5d3_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文
第十条　居民委员会换届选举期间，县（市、区）和街道分别成立居民委员会选举工作指导组，履行下列职责：
（一）宣传有关居民委员会选举的法律、法规和政策；
（二）制定选举工作指导方案，并报上一级基层群众自治指导监督部门备案；
（三）指导和监督居民选举委员会依法开展工作，培训选举工作人员；
（四）掌握选举工作情况，及时报告、依法处理相关问题；
（五）受理有关选举工作的举报、来信来访和申诉；
（六）指导、协调、监督居民委员会完成工作移交；
（七）处理选举工作中的其他事项。
分项义务 · 「居民委员会换届选举期间，县（市、区）和街道分别成立居民委员会选举工作指导组，履行下列职责：」
-/
def check_a588f2b4c5d3_10 := review .obligation 7
theorem rule_a588f2b4c5d3_10 (xs : List Item) :
    check_a588f2b4c5d3_10 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_a588f2b4c5d3_10 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_a588f2b4c5d3_10 (List.replicate 7 .yes) = .clear := by decide
example : check_a588f2b4c5d3_10 (List.replicate 7 .unknown) = .pending := by decide
example : check_a588f2b4c5d3_10 (List.replicate 6 .no) = .wrongCount := by decide

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文
第十二条　居民选举委员会在居民委员会选举工作指导组的指导下，履行下列职责：
（一）开展宣传动员工作，告知居民选举事项，解答有关选举的询问，指导居民依法行使选举权利；
（二）制定选举工作方案，经居民会议或者居民代表会议讨论通过，报街道居民委员会选举工作指导组备案；
（三）提名并公布监票人、唱票人、计票人等选举工作人员；
（四）组织开展选举工作人员培训；
（五）公布选举方式、选举日期和日程安排等；
（六）审查居民选举资格，登记并公布选民名单；
（七）组织推选户的代表、居民代表并公布名单；
（八）确定居民委员会成员候选人名额，组织候选人推选工作，审查候选人资格，依法确定、公布候选人名单，组织候选人与居民见面；
（九）审查委托投票申请，公布委托人和受委托人名单；
（十）主持选举大会，组织投票选举，确认并公布选举结果；
（十一）受理居民意见和申诉；
（十二）主持居民委员会的工作移交；
（十三）建立选举工作档案，总结和上报选举工作情况；
（十四）处理选举工作中的其他事项。
分项义务 · 「居民选举委员会在居民委员会选举工作指导组的指导下，履行下列职责：」
-/
def check_a588f2b4c5d3_12 := review .obligation 14
theorem rule_a588f2b4c5d3_12 (xs : List Item) :
    check_a588f2b4c5d3_12 xs = .unmet ↔ xs.length = 14 ∧ Item.no ∈ xs :=
  finding_iff .obligation 14 xs
example : check_a588f2b4c5d3_12 (.no :: List.replicate 13 .unknown) = .unmet := by decide
example : check_a588f2b4c5d3_12 (List.replicate 14 .yes) = .clear := by decide
example : check_a588f2b4c5d3_12 (List.replicate 14 .unknown) = .pending := by decide
example : check_a588f2b4c5d3_12 (List.replicate 13 .no) = .wrongCount := by decide

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文
第二十一条　居民委员会成员候选人应当具备下列条件：
（一）符合本办法规定，已登记参加选举；
（二）拥护中国共产党的领导、奉公守法、品行良好、公道正派、热心公益；
（三）具有一定的文化水平和组织、协调、管理能力，热心为群众服务、善于做群众工作。
被开除中国共产党党籍，因犯罪受过刑事处罚，利用黑恶势力从事非法活动，组织或者参加非法宗教活动或者邪教活动的，不得作为候选人。
分项义务 · 「居民委员会成员候选人应当具备下列条件：」
-/
def check_a588f2b4c5d3_21 := review .obligation 3
theorem rule_a588f2b4c5d3_21 (xs : List Item) :
    check_a588f2b4c5d3_21 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_a588f2b4c5d3_21 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_a588f2b4c5d3_21 (List.replicate 3 .yes) = .clear := by decide
example : check_a588f2b4c5d3_21 (List.replicate 3 .unknown) = .pending := by decide
example : check_a588f2b4c5d3_21 (List.replicate 2 .no) = .wrongCount := by decide

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文
第四十一条　居民委员会成员有下列情形之一的，其职务自行终止：
（一）死亡的；
（二）丧失行为能力的；
（三）被判处刑罚的；
（四）连续两次民主评议不称职的；
（五）法律、法规规定的其他情形。
居民委员会成员职务自行终止的，居民委员会应当公告，并报街道办事处和县（市、区）基层群众自治指导监督部门备案。
列举情形之一 · 「居民委员会成员有下列情形之一的，其职务自行终止：」
-/
def check_a588f2b4c5d3_41 := review .alternative 5
theorem rule_a588f2b4c5d3_41 (xs : List Item) :
    check_a588f2b4c5d3_41 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_a588f2b4c5d3_41 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_a588f2b4c5d3_41 (List.replicate 5 .no) = .clear := by decide
example : check_a588f2b4c5d3_41 (List.replicate 5 .unknown) = .pending := by decide
example : check_a588f2b4c5d3_41 (List.replicate 4 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
