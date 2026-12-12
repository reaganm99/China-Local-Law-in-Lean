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

/- 《湖南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd248eb052e3
原文
第二条　在本省行政区域内开展矛盾纠纷多元预防化解工作，适用本条例。
本条例所称矛盾纠纷多元预防化解，是指通过和解、调解等各种合法途径，形成有机衔接、协调联动的工作机制，及时有效预防化解矛盾纠纷。
地域和事项 · 「在本省行政区域内开展矛盾纠纷多元预防化解工作，适用本条例。」
-/
def domain_5972eb4140d5_2 : Domain := ⟨"湖南省", "", "开展矛盾纠纷多元预防化解工作", false⟩
def check_5972eb4140d5_2 := route domain_5972eb4140d5_2
theorem rule_5972eb4140d5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5972eb4140d5_2 p c fact other = .included ↔ territory domain_5972eb4140d5_2 p c ∧
    fact domain_5972eb4140d5_2.subject = .yes ∧ (domain_5972eb4140d5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5972eb4140d5_2 p c fact other
example : check_5972eb4140d5_2 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_5972eb4140d5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5972eb4140d5_2 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖南省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6d9babb5d25
原文
第二条　本省行政区域内知识产权创造、运用、保护、管理、服务以及相关活动，适用本条例。
本条例所称知识产权，是指权利人依法就作品、发明、实用新型、外观设计、商标、地理标志、商业秘密、集成电路布图设计、植物新品种以及法律规定的其他客体享有的专有权利。
地域和事项 · 「本省行政区域内知识产权创造、运用、保护、管理、服务以及相关活动，适用本条例。」
-/
def domain_e35dfb48d30c_2 : Domain := ⟨"湖南省", "", "知识产权创造、运用、保护、管理、服务以及相关活动", false⟩
def check_e35dfb48d30c_2 := route domain_e35dfb48d30c_2
theorem rule_e35dfb48d30c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e35dfb48d30c_2 p c fact other = .included ↔ territory domain_e35dfb48d30c_2 p c ∧
    fact domain_e35dfb48d30c_2.subject = .yes ∧ (domain_e35dfb48d30c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e35dfb48d30c_2 p c fact other
example : check_e35dfb48d30c_2 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_e35dfb48d30c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e35dfb48d30c_2 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖南省社会保险基金监管条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c391bf8685a7a
原文
第二条　本条例适用于本省行政区域内基本养老保险、基本医疗保险、工伤保险、失业保险和生育保险等社会保险基金收支、管理、投资运营等全过程的监管。
地域和事项 · 「本条例适用于本省行政区域内基本养老保险、基本医疗保险、工伤保险、失业保险和生育保险等社会保险基金收支、管理、投资运营等全过程的监管。」
-/
def domain_6201debd981a_2 : Domain := ⟨"湖南省", "", "基本养老保险、基本医疗保险、工伤保险、失业保险和生育保险等社会保险基金收支、管理、投资运营等全过程的监管", false⟩
def check_6201debd981a_2 := route domain_6201debd981a_2
theorem rule_6201debd981a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6201debd981a_2 p c fact other = .included ↔ territory domain_6201debd981a_2 p c ∧
    fact domain_6201debd981a_2.subject = .yes ∧ (domain_6201debd981a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6201debd981a_2 p c fact other
example : check_6201debd981a_2 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_6201debd981a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6201debd981a_2 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816524c9f322f1
原文
第二条　本省行政区域内社会信用环境建设、社会信用信息征集与披露、社会信用信息应用、信用主体权益保护、信用服务行业规范与发展等活动，适用本条例。
本条例所称社会信用，是指具有完全民事行为能力的自然人、法人和非法人组织（以下统称信用主体）在社会和经济活动中履行法定义务和约定义务的状态。
本条例所称社会信用信息，是指可用以识别、分析、判断信用主体信用状况的客观数据和资料，包括公共信用信息和非公共信用信息。公共信用信息，是指国家机关、法律法规授权的具有管理公共事务职能的组织等（以下统称公共信用信息提供单位）在依法履行职能、提供服务过程中产生或者获取的社会信用信息。非公共信用信息，是指信用服务机构、行业协会商会、其他企事业单位和组织等（以下统称非公共信用信息提供单位）在生产经营、提供服务过程中产生或者获取的社会信用信息，以及信用主体以声明、自主申报、社会承诺等形式提供的自身信用信息。
地域和事项 · 「本省行政区域内社会信用环境建设、社会信用信息征集与披露、社会信用信息应用、信用主体权益保护、信用服务行业规范与发展等活动，适用本条例。」
-/
def domain_891491d45673_2 : Domain := ⟨"湖南省", "", "社会信用环境建设、社会信用信息征集与披露、社会信用信息应用、信用主体权益保护、信用服务行业规范与发展等活动", false⟩
def check_891491d45673_2 := route domain_891491d45673_2
theorem rule_891491d45673_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_891491d45673_2 p c fact other = .included ↔ territory domain_891491d45673_2 p c ∧
    fact domain_891491d45673_2.subject = .yes ∧ (domain_891491d45673_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_891491d45673_2 p c fact other
example : check_891491d45673_2 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_891491d45673_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_891491d45673_2 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖南省紫鹊界梯田梅山龙宫风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693a34cf4187b
原文
第十三条　在风景名胜区核心景区内，禁止下列行为：
（一）建设宾馆、招待所、饭店、培训中心、疗养院以及与风景名胜资源保护无关的其他建（构）筑物；
（二）采砂、淘金；
（三）烧砖瓦、烧薪炭。
禁止违反风景名胜区规划，在风景名胜区内设立各类开发区。
已经在风景名胜区内设立各类开发区和在核心景区内建设宾馆、招待所、培训中心、疗养院以及与风景名胜资源保护无关的其他建筑物，应当按照风景名胜区规划，逐步迁出。
分项禁止 · 「在风景名胜区核心景区内，禁止下列行为：」
-/
def check_702541819ee8_13 := review .prohibition 3
theorem rule_702541819ee8_13 (xs : List Item) :
    check_702541819ee8_13 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_702541819ee8_13 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_702541819ee8_13 (List.replicate 3 .no) = .clear := by decide
example : check_702541819ee8_13 (List.replicate 3 .unknown) = .pending := by decide
example : check_702541819ee8_13 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《湖南省红色资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58619e010f73
原文
第二十二条　不可移动红色资源的保护管理责任人应当履行下列职责：
（一）开展日常保养、维护和巡查；
（二）配合有关部门进行监督检查、维修保养、宣传教育等工作；
（三）采取防火、防盗、防雷击、防坍塌、防水损等安全措施，发现重大安全隐患，立即向有关部门报告并采取相应抢救保护措施；
（四）法律、法规规定的其他保护责任。
红色资源管理部门应当与保护管理责任人签订红色资源保护协议，明确双方的权利义务关系。
分项义务 · 「不可移动红色资源的保护管理责任人应当履行下列职责：」
-/
def check_01b09441d620_22 := review .obligation 4
theorem rule_01b09441d620_22 (xs : List Item) :
    check_01b09441d620_22 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_01b09441d620_22 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_01b09441d620_22 (List.replicate 4 .yes) = .clear := by decide
example : check_01b09441d620_22 (List.replicate 4 .unknown) = .pending := by decide
example : check_01b09441d620_22 (List.replicate 3 .no) = .wrongCount := by decide

/- 《湖南省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019adcd4fef018e9
原文
第二条　本条例适用于本省行政区域内各级人民政府、县级以上人民政府统计机构和有关部门组织实施的统计活动。
地域和事项 · 「本条例适用于本省行政区域内各级人民政府、县级以上人民政府统计机构和有关部门组织实施的统计活动。」
-/
def domain_e7735d7e2f8d_2 : Domain := ⟨"湖南省", "", "各级人民政府、县级以上人民政府统计机构和有关部门组织实施的统计活动", false⟩
def check_e7735d7e2f8d_2 := route domain_e7735d7e2f8d_2
theorem rule_e7735d7e2f8d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e7735d7e2f8d_2 p c fact other = .included ↔ territory domain_e7735d7e2f8d_2 p c ∧
    fact domain_e7735d7e2f8d_2.subject = .yes ∧ (domain_e7735d7e2f8d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e7735d7e2f8d_2 p c fact other
example : check_e7735d7e2f8d_2 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_e7735d7e2f8d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e7735d7e2f8d_2 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖南省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019adcd4fef018e9
原文
第四条　县级以上人民政府有关部门依法履行下列职责：
（一）组织实施本部门、本行业的统计调查工作；
（二）指导和监督本部门、本行业的统计工作，落实统计数据质量管理责任；
（三）指导和监督本部门、本行业符合纳入统计调查条件的对象申报建立统计调查关系；
（四）按照规定保存、管理和公布本部门、本行业的统计资料；
（五）按照规定向本级人民政府统计机构提供有关行政记录资料，做好统计信息共享工作；
（六）法律、法规规定的其他统计职责。
分项义务 · 「县级以上人民政府有关部门依法履行下列职责：」
-/
def check_e7735d7e2f8d_4 := review .obligation 6
theorem rule_e7735d7e2f8d_4 (xs : List Item) :
    check_e7735d7e2f8d_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_e7735d7e2f8d_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_e7735d7e2f8d_4 (List.replicate 6 .yes) = .clear := by decide
example : check_e7735d7e2f8d_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_e7735d7e2f8d_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《湖南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2db3b63c2954
原文
第二条　在本省行政区域内从事绿色建筑规划、建设、运行、改造等活动以及对绿色建筑活动的监督管理和促进，适用本条例。
本条例所称绿色建筑，是指在建筑的全寿命期内，节约资源、保护环境、减少污染，为人们提供健康、安全、适用、高效的使用空间，实现人与自然和谐共生的高质量民用建筑。绿色建筑等级按照国家标准，由低到高划分为基本级、一星级、二星级、三星级。
地域和事项 · 「在本省行政区域内从事绿色建筑规划、建设、运行、改造等活动以及对绿色建筑活动的监督管理和促进，适用本条例。」
-/
def domain_373c4c22b665_2 : Domain := ⟨"湖南省", "", "从事绿色建筑规划、建设、运行、改造等活动以及对绿色建筑活动的监督管理和促进", false⟩
def check_373c4c22b665_2 := route domain_373c4c22b665_2
theorem rule_373c4c22b665_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_373c4c22b665_2 p c fact other = .included ↔ territory domain_373c4c22b665_2 p c ∧
    fact domain_373c4c22b665_2.subject = .yes ∧ (domain_373c4c22b665_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_373c4c22b665_2 p c fact other
example : check_373c4c22b665_2 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_373c4c22b665_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_373c4c22b665_2 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2db3b63c2954
原文
第二十七条　绿色建筑的运行和管理应当符合下列要求：
（一）运行管理制度完备；
（二）屋顶、外墙、外门窗等建筑节能围护结构完好，遮阳等设施设备运行正常；
（三）通风、空调、照明、供水、供电、供气等设备能耗分项计量以及数据采集传输系统运行正常；
（四）节能、节水指标符合国家和本省规定；
（五）室内的温湿度、噪声、采光、空气品质等环境指标达标；
（六）废气、污水、固体废弃物以及其他有害物质的排放、处置符合国家和本省规定；
（七）植被完好；
（八）国家和本省规定的其他绿色运行要求。
物业服务人应当将绿色建筑设施的运行状况定期公示。
分项义务 · 「绿色建筑的运行和管理应当符合下列要求：」
-/
def check_373c4c22b665_27 := review .obligation 8
theorem rule_373c4c22b665_27 (xs : List Item) :
    check_373c4c22b665_27 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_373c4c22b665_27 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_373c4c22b665_27 (List.replicate 8 .yes) = .clear := by decide
example : check_373c4c22b665_27 (List.replicate 8 .unknown) = .pending := by decide
example : check_373c4c22b665_27 (List.replicate 7 .no) = .wrongCount := by decide

/- 《湖南省耕地质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d619e5ea7
原文
第二条　在本省行政区域内从事耕地质量保护、建设、监督管理及其相关活动，适用本条例。
本条例所称耕地质量,是指由耕地地力、田间基础设施、耕地环境等构成的满足农作物安全和持续产出的能力。
耕地质量标准由省人民政府农业行政主管部门会同有关部门制定。
地域和事项 · 「在本省行政区域内从事耕地质量保护、建设、监督管理及其相关活动，适用本条例。」
-/
def domain_76716ab7445e_2 : Domain := ⟨"湖南省", "", "从事耕地质量保护、建设、监督管理及其相关活动", false⟩
def check_76716ab7445e_2 := route domain_76716ab7445e_2
theorem rule_76716ab7445e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_76716ab7445e_2 p c fact other = .included ↔ territory domain_76716ab7445e_2 p c ∧
    fact domain_76716ab7445e_2.subject = .yes ∧ (domain_76716ab7445e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_76716ab7445e_2 p c fact other
example : check_76716ab7445e_2 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_76716ab7445e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_76716ab7445e_2 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817192657b0
原文
第二十八条　企业、事业单位工会委员会作为职工代表大会的工作机构，履行下列职责：
(一)组织职工选举职工代表；
(二)征集职工代表提案，提出职工代表大会建议议题，主持职工代表大会筹备工作和会议组织工作；
(三)组织专门委员会、专门小组或者职工代表开展日常的监督和调查研究，向职工代表大会提出建议；
(四)提前七个工作日以书面形式向职工代表公布职工代表大会的建议议题；
(五)动员职工执行职工代表大会决议、决定，督促职工代表大会决议、决定的执行和提案的办理；
(六)培训职工代表，提高职工代表素质；
(七)建立与职工代表的联系制度，受理职工代表的申诉和提案，维护职工代表的合法权益；
(八)提名或者组织提名参加平等协商的职工方协商代表和职工董事、职工监事候选人；
(九)完成职工代表大会交办的其他工作。
分项义务 · 「企业、事业单位工会委员会作为职工代表大会的工作机构，履行下列职责：」
-/
def check_ea90f1dccf19_28 := review .obligation 9
theorem rule_ea90f1dccf19_28 (xs : List Item) :
    check_ea90f1dccf19_28 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_ea90f1dccf19_28 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_ea90f1dccf19_28 (List.replicate 9 .yes) = .clear := by decide
example : check_ea90f1dccf19_28 (List.replicate 9 .unknown) = .pending := by decide
example : check_ea90f1dccf19_28 (List.replicate 8 .no) = .wrongCount := by decide

/- 《湖南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c2f71e606f
原文
第二条　在本省行政区域内的行政事业性收费，均适用本条例。
地域和事项 · 「在本省行政区域内的行政事业性收费，均适用本条例。」
-/
def domain_0e36a742b807_2 : Domain := ⟨"湖南省", "", "的行政事业性收费", false⟩
def check_0e36a742b807_2 := route domain_0e36a742b807_2
theorem rule_0e36a742b807_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0e36a742b807_2 p c fact other = .included ↔ territory domain_0e36a742b807_2 p c ∧
    fact domain_0e36a742b807_2.subject = .yes ∧ (domain_0e36a742b807_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0e36a742b807_2 p c fact other
example : check_0e36a742b807_2 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_0e36a742b807_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0e36a742b807_2 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285235e311e9
原文
第二十二条　行政执法人员有下列情形之一的，应当回避，当事人也可以申请回避：
（一）是本案当事人或者当事人的近亲属；
（二）与本案有其他直接利害关系。
行政执法人员的回避，由行政执法机关负责人决定；行政执法机关负责人的回避，由同级人民政府决定。
列举情形之一 · 「行政执法人员有下列情形之一的，应当回避，当事人也可以申请回避：」
-/
def check_012111d661a3_22 := review .alternative 2
theorem rule_012111d661a3_22 (xs : List Item) :
    check_012111d661a3_22 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_012111d661a3_22 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_012111d661a3_22 (List.replicate 2 .no) = .clear := by decide
example : check_012111d661a3_22 (List.replicate 2 .unknown) = .pending := by decide
example : check_012111d661a3_22 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《湖南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b69034ea44e6
原文
第二十五条　警务辅助人员有下列情形之一的，应当依法解除劳动关系：
（一）试用期考核不合格的；
（二）不能胜任工作，经过培训或者调整工作岗位，仍不能胜任工作的；
（三）严重违反警务辅助人员管理规章制度的；
（四）严重失职造成重大损害或者不良影响的；
（五）被依法追究刑事责任的；
（六）法律、法规规定的其他情形。
警务辅助人员离职时，县级以上公安机关应当收回所配发的工作证件、服装、标识以及装备。
列举情形之一 · 「警务辅助人员有下列情形之一的，应当依法解除劳动关系：」
-/
def check_59148009aa74_25 := review .alternative 6
theorem rule_59148009aa74_25 (xs : List Item) :
    check_59148009aa74_25 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_59148009aa74_25 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_59148009aa74_25 (List.replicate 6 .no) = .clear := by decide
example : check_59148009aa74_25 (List.replicate 6 .unknown) = .pending := by decide
example : check_59148009aa74_25 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《湖南省通信条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1aad5d43f3a
原文
第二条　本省行政区域内通信设施的建设和保护、通信服务的规范、通信安全的保障以及通信业监督管理等活动，适用本条例。
本条例所称通信，是指个人、组织相互之间利用有线、无线的电磁系统或者光电系统传送、发射、接收语音、文字、数据、图像以及其他形式信息，实现信息互通的活动。
本条例所称通信设施，是指为社会公众提供通信服务，用于实现通信功能的交换设备、传输设备和配套设备等；通信基础设施，是指通信机房、通信光缆、电缆、通信杆路、移动基站等通信设施。
地域和事项 · 「本省行政区域内通信设施的建设和保护、通信服务的规范、通信安全的保障以及通信业监督管理等活动，适用本条例。」
-/
def domain_7fc5fe70fe96_2 : Domain := ⟨"湖南省", "", "通信设施的建设和保护、通信服务的规范、通信安全的保障以及通信业监督管理等活动", false⟩
def check_7fc5fe70fe96_2 := route domain_7fc5fe70fe96_2
theorem rule_7fc5fe70fe96_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7fc5fe70fe96_2 p c fact other = .included ↔ territory domain_7fc5fe70fe96_2 p c ∧
    fact domain_7fc5fe70fe96_2.subject = .yes ∧ (domain_7fc5fe70fe96_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7fc5fe70fe96_2 p c fact other
example : check_7fc5fe70fe96_2 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_7fc5fe70fe96_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7fc5fe70fe96_2 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖南省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04626a66a2102
原文
第二条　本省行政区域内通用机场规划建设与运营管理、低空空域划设与使用、飞行服务、安全监管、产业培育等通用航空相关活动，适用本条例。
地域和事项 · 「本省行政区域内通用机场规划建设与运营管理、低空空域划设与使用、飞行服务、安全监管、产业培育等通用航空相关活动，适用本条例。」
-/
def domain_32d2c9be3bea_2 : Domain := ⟨"湖南省", "", "通用机场规划建设与运营管理、低空空域划设与使用、飞行服务、安全监管、产业培育等通用航空相关活动", false⟩
def check_32d2c9be3bea_2 := route domain_32d2c9be3bea_2
theorem rule_32d2c9be3bea_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_32d2c9be3bea_2 p c fact other = .included ↔ territory domain_32d2c9be3bea_2 p c ∧
    fact domain_32d2c9be3bea_2.subject = .yes ∧ (domain_32d2c9be3bea_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_32d2c9be3bea_2 p c fact other
example : check_32d2c9be3bea_2 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_32d2c9be3bea_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_32d2c9be3bea_2 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d74cc483f3b45
原文
第十四条　执收单位应当履行下列职责：
（一）向社会公布由本执收单位负责征收的非税收入项目及其依据、对象、范围、标准、期限、方式等；
（二）编报非税收入年度预算；
（三）按照规定的非税收入项目、征收范围和征收标准等向缴纳义务人及时足额征收，对欠缴、少缴的非税收入依法实施催缴，不得违规多征、提前征收或者擅自缓征、减征、免征；
（四）及时足额上缴非税收入；
（五）受理非税收入退付业务；
（六）记录、汇总、核对非税收入征缴情况，并报送同级人民政府财政部门；
（七）建立健全内部控制制度，加强对非税收入征收工作的监督管理；
（八）执行非税收入管理的其他有关规定。
税务部门作为执收单位的，应当履行前款第二项规定以外的职责。
有关部门、单位和个人应当配合执收单位依法征收非税收入。
分项义务 · 「执收单位应当履行下列职责：」
-/
def check_a3755dbfc8d0_14 := review .obligation 8
theorem rule_a3755dbfc8d0_14 (xs : List Item) :
    check_a3755dbfc8d0_14 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_a3755dbfc8d0_14 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_a3755dbfc8d0_14 (List.replicate 8 .yes) = .clear := by decide
example : check_a3755dbfc8d0_14 (List.replicate 8 .unknown) = .pending := by decide
example : check_a3755dbfc8d0_14 (List.replicate 7 .no) = .wrongCount := by decide

/- 《湖南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d74cc483f3b45
原文
第二十三条　非税收入有下列情形之一的，应当办理退付：
（一）因政策变化等原因需要退付；
（二）因错缴、误收等原因需要退付；
（三）经财政部门核准的其他退付事项。
非税收入退付的具体管理办法由省人民政府财政部门会同有关部门制定。
列举情形之一 · 「非税收入有下列情形之一的，应当办理退付：」
-/
def check_a3755dbfc8d0_23 := review .alternative 3
theorem rule_a3755dbfc8d0_23 (xs : List Item) :
    check_a3755dbfc8d0_23 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_a3755dbfc8d0_23 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_a3755dbfc8d0_23 (List.replicate 3 .no) = .clear := by decide
example : check_a3755dbfc8d0_23 (List.replicate 3 .unknown) = .pending := by decide
example : check_a3755dbfc8d0_23 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《湖南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176936dfe001600
原文
第二条　本省行政区域内风景名胜区的设立、规划、保护、建设和管理，适用本条例。
本条例所称风景名胜区，是指经国务院或者省人民政府批准设立，具有观赏、文化或者科学价值，自然景观、人文景观比较集中，环境优美，可供人们游览或者进行科学、文化活动的区域。
地域和事项 · 「本省行政区域内风景名胜区的设立、规划、保护、建设和管理，适用本条例。」
-/
def domain_5c502569772d_2 : Domain := ⟨"湖南省", "", "风景名胜区的设立、规划、保护、建设和管理", false⟩
def check_5c502569772d_2 := route domain_5c502569772d_2
theorem rule_5c502569772d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5c502569772d_2 p c fact other = .included ↔ territory domain_5c502569772d_2 p c ∧
    fact domain_5c502569772d_2.subject = .yes ∧ (domain_5c502569772d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5c502569772d_2 p c fact other
example : check_5c502569772d_2 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_5c502569772d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5c502569772d_2 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖南省食品生产加工小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f66d571265d
原文
第十一条　小作坊应当在生产经营场所醒目位置公示营业执照、许可证和从业人员有效健康证明等相关信息。
小作坊从事食品生产加工活动，应当遵守下列规定：
（一）采购或者使用的食品原料、食品添加剂、食品相关产品等符合食品安全标准，用水符合国家规定的生活饮用水卫生标准；
（二）保持食品加工经营场所环境和贮存食品原料的场所、设备设施清洁；
（三）配备并定期维护食品加工、贮存、陈列、消毒、保洁、保温、冷藏、冷冻、防尘、防鼠、防蝇、废弃物收集等设备设施，确保正常运转和使用；
（四）按照保证食品安全的要求贮存食品，不得存放有毒、有害物品，及时清理变质和超过保质期的食品，专区（柜）存放并按照国家标准和规定使用食品添加剂；
（五）贮存、运输、装卸食品的容器、工具和设备安全、无害，保持清洁，不得将食品与有毒、有害物品一同贮存、运输；
（六）使用符合标准的洗涤剂、消毒剂；
（七）从业人员应当保持个人卫生，知晓食品安全法律法规和相关知识，从事接触直接入口食品工作的从业人员具备有效健康证明；
（八）不得接受食品生产企业和其他小作坊的委托生产加工或者分装食品；
（九）法律法规规章等规定的其他要求。
分项义务 · 「小作坊从事食品生产加工活动，应当遵守下列规定：」
-/
def check_8f5076f2d086_11 := review .obligation 9
theorem rule_8f5076f2d086_11 (xs : List Item) :
    check_8f5076f2d086_11 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_8f5076f2d086_11 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_8f5076f2d086_11 (List.replicate 9 .yes) = .clear := by decide
example : check_8f5076f2d086_11 (List.replicate 9 .unknown) = .pending := by decide
example : check_8f5076f2d086_11 (List.replicate 8 .no) = .wrongCount := by decide

/- 《湖南省食品生产加工小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f66d571265d
原文
第十九条　小餐饮应当在经营场所醒目位置公示营业执照、许可证和从业人员有效健康证明等相关信息。
小餐饮从事食品经营活动，应当遵守下列规定：
（一）本条例第十一条第二款第一项至第七项规定；
（二）对餐具、饮具进行清洗并按照规定消毒，使用专用消毒餐具、饮具的应当查验餐具、饮具消毒合格证明文件；
（三）直接入口的食品应当使用无毒、清洁的包装材料、餐具、饮具和容器；
（四）法律法规规章等规定的其他要求。
分项义务 · 「小餐饮从事食品经营活动，应当遵守下列规定：」
-/
def check_8f5076f2d086_19 := review .obligation 4
theorem rule_8f5076f2d086_19 (xs : List Item) :
    check_8f5076f2d086_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_8f5076f2d086_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_8f5076f2d086_19 (List.replicate 4 .yes) = .clear := by decide
example : check_8f5076f2d086_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_8f5076f2d086_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《湖南省食品生产加工小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f66d571265d
原文
第二十五条　食品摊贩应当在醒目位置摆放或者悬挂食品摊贩登记证和有效健康证明。
食品摊贩从事食品经营活动，应当遵守下列规定：
（一）本条例第十一条第二款第一项至第三项、第六项、第七项规定；
（二）提供餐饮服务的，还应当遵守本条例第十九条第二款第二项、第三项规定；
（三）法律法规规章等规定的其他要求。
分项义务 · 「食品摊贩从事食品经营活动，应当遵守下列规定：」
-/
def check_8f5076f2d086_25 := review .obligation 3
theorem rule_8f5076f2d086_25 (xs : List Item) :
    check_8f5076f2d086_25 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_8f5076f2d086_25 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_8f5076f2d086_25 (List.replicate 3 .yes) = .clear := by decide
example : check_8f5076f2d086_25 (List.replicate 3 .unknown) = .pending := by decide
example : check_8f5076f2d086_25 (List.replicate 2 .no) = .wrongCount := by decide

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文
第二条　本省行政区域内高速公路的规划、投资、建设、养护、经营、服务、使用和管理等活动，适用本条例。
地域和事项 · 「本省行政区域内高速公路的规划、投资、建设、养护、经营、服务、使用和管理等活动，适用本条例。」
-/
def domain_d85874de50f2_2 : Domain := ⟨"湖南省", "", "高速公路的规划、投资、建设、养护、经营、服务、使用和管理等活动", false⟩
def check_d85874de50f2_2 := route domain_d85874de50f2_2
theorem rule_d85874de50f2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d85874de50f2_2 p c fact other = .included ↔ territory domain_d85874de50f2_2 p c ∧
    fact domain_d85874de50f2_2.subject = .yes ∧ (domain_d85874de50f2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d85874de50f2_2 p c fact other
example : check_d85874de50f2_2 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_d85874de50f2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d85874de50f2_2 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
