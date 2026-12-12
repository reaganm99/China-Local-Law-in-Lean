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

/- 《眉山市三苏遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d0445ae7054f5
原文
第二十条　三苏遗址遗迹保护管理机构应当履行下列职责：
（一）保护遗址遗迹安全和环境风貌，防治水蚀、风化、地震等灾害对遗址遗迹的损坏；
（二）对遗址遗迹进行日常保养、维护，监测文物本体以及周边自然环境；
（三）配合遗址遗迹的考古发掘；
（四）其他与遗址遗迹保护有关的工作。
市、区县文物行政主管部门可以依法委托符合法定条件的三苏遗址遗迹保护管理机构，依法行使与遗址遗迹保护有关的部分行政处罚职能。
三苏遗址遗迹保护管理机构可以聘请文物看护人对遗址遗迹进行看护。三苏遗址遗迹看护人或者其他使用人，应当与遗址遗迹保护管理机构签订保护责任书，负责保养、维修、巡视检查和安全防范等工作，并接受市、区县文物行政主管部门和三苏遗址遗迹保护管理机构的监督指导。
分项义务 · 「三苏遗址遗迹保护管理机构应当履行下列职责：」
-/
def check_75ab04cb9e41_20 := review .obligation 4
theorem rule_75ab04cb9e41_20 (xs : List Item) :
    check_75ab04cb9e41_20 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_75ab04cb9e41_20 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_75ab04cb9e41_20 (List.replicate 4 .yes) = .clear := by decide
example : check_75ab04cb9e41_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_75ab04cb9e41_20 (List.replicate 3 .no) = .wrongCount := by decide

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
原文
第十六条　地方性法规草案有下列情形之一，可以由市人民代表大会有关的专门委员会或者常务委员会工作机构牵头，组织相关部门、相关领域的专家等组成起草小组起草：
（一）关系人民群众切身利益、群众普遍关注的；
（二）经济社会发展急需的；
（三）涉及部门多、综合性的；
（四）其他需要由市人民代表大会有关的专门委员会或者常务委员会工作机构组织起草的；
（五）法律、行政法规明确授权的。
专业性较强的地方性法规草案，可以吸收相关领域的专家参与起草工作，或者委托有关专家、教学科研单位、社会组织起草。委托机构负责委托起草工作的组织管理，并加强监督和评估。
由市人民代表大会有关的专门委员会或者常务委员会工作机构牵头起草的地方性法规草案，市人民政府有关部门应当主动参与，积极配合。
列举情形之一 · 「地方性法规草案有下列情形之一，可以由市人民代表大会有关的专门委员会或者常务委员会工作机构牵头，组织相关部门、相关领域的专家等组成起草小组起草：」
-/
def check_6fd0924362eb_16 := review .alternative 5
theorem rule_6fd0924362eb_16 (xs : List Item) :
    check_6fd0924362eb_16 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_6fd0924362eb_16 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_6fd0924362eb_16 (List.replicate 5 .no) = .clear := by decide
example : check_6fd0924362eb_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_6fd0924362eb_16 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《眉山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04787aa5506e1
原文
第二条　本条例适用于本市行政区域内的大气污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内的大气污染防治及其监督管理活动。」
-/
def domain_5ab7482024a3_2 : Domain := ⟨"四川省", "眉山市", "的大气污染防治及其监督管理活动", false⟩
def check_5ab7482024a3_2 := route domain_5ab7482024a3_2
theorem rule_5ab7482024a3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5ab7482024a3_2 p c fact other = .included ↔ territory domain_5ab7482024a3_2 p c ∧
    fact domain_5ab7482024a3_2.subject = .yes ∧ (domain_5ab7482024a3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5ab7482024a3_2 p c fact other
example : check_5ab7482024a3_2 "四川省" "眉山市" (fun _ => .yes) .no = .included := by decide
example : check_5ab7482024a3_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5ab7482024a3_2 "四川省" "眉山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文
第十二条　市容和环境卫生责任人应当履行下列义务：
（一）保持责任区容貌秩序规范、环境卫生整洁；
（二）保持责任区内的环境卫生设施完好、整洁；
（三）法律、法规规定的其他义务。
市容和环境卫生责任人对责任区内违反市容和环境卫生管理规定的行为，应当予以劝阻、制止；对不听劝阻、制止的，应当及时向相关部门报告。
分项义务 · 「市容和环境卫生责任人应当履行下列义务：」
-/
def check_97d3876da6a5_12 := review .obligation 3
theorem rule_97d3876da6a5_12 (xs : List Item) :
    check_97d3876da6a5_12 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_97d3876da6a5_12 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_97d3876da6a5_12 (List.replicate 3 .yes) = .clear := by decide
example : check_97d3876da6a5_12 (List.replicate 3 .unknown) = .pending := by decide
example : check_97d3876da6a5_12 (List.replicate 2 .no) = .wrongCount := by decide

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文
第二条　本条例适用于本市行政区域内的物业管理及相关监督管理活动。
本条例所称物业管理，是指业主通过委托物业服务人按照合同约定或者业主通过自行管理等方式，对建筑区划内的建筑物及其附属设施养护和管理，维护相关区域内的环境卫生和秩序的活动。
物业服务人包括物业服务企业和其他管理人。
地域和事项 · 「本条例适用于本市行政区域内的物业管理及相关监督管理活动。」
-/
def domain_f8d46ccd85fa_2 : Domain := ⟨"四川省", "眉山市", "的物业管理及相关监督管理活动", false⟩
def check_f8d46ccd85fa_2 := route domain_f8d46ccd85fa_2
theorem rule_f8d46ccd85fa_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f8d46ccd85fa_2 p c fact other = .included ↔ territory domain_f8d46ccd85fa_2 p c ∧
    fact domain_f8d46ccd85fa_2.subject = .yes ∧ (domain_f8d46ccd85fa_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f8d46ccd85fa_2 p c fact other
example : check_f8d46ccd85fa_2 "四川省" "眉山市" (fun _ => .yes) .no = .included := by decide
example : check_f8d46ccd85fa_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f8d46ccd85fa_2 "四川省" "眉山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文
第十九条　业主大会履行下列职责：
（一）制定、修改管理规约和业主大会议事规则；
（二）选举、更换或者罢免业主委员会委员；
（三）确定物业管理方式，选聘、续聘和解聘物业服务人，或者决定自行管理；
（四）确定物业服务适用的等级标准以及物业服务收费标准；
（五）依法筹集、管理、使用和监督住宅专项维修资金；
（六）改建、重建建筑物及其附属设施；
（七）改变共有部分用途；
（八）决定共有部分及共用设施设备的使用方案和规程，管理、分配、使用其公共收益；
（九）决定业主大会、业主委员会工作经费的筹集、管理和使用，业主委员会委员工作补贴的来源、支付标准；
（十）改变或者撤销业主委员会做出的决定；
（十一）法律、法规规定应当由业主共同决定的其他事项。
分项义务 · 「业主大会履行下列职责：」
-/
def check_f8d46ccd85fa_19 := review .obligation 11
theorem rule_f8d46ccd85fa_19 (xs : List Item) :
    check_f8d46ccd85fa_19 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_f8d46ccd85fa_19 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_f8d46ccd85fa_19 (List.replicate 11 .yes) = .clear := by decide
example : check_f8d46ccd85fa_19 (List.replicate 11 .unknown) = .pending := by decide
example : check_f8d46ccd85fa_19 (List.replicate 10 .no) = .wrongCount := by decide

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文
第二十五条　业主委员会履行下列职责：
（一）执行业主大会的决定、决议，维护全体业主的共同利益；
（二）召集业主大会会议，报告物业管理的实施情况、业主委员会工作和收支情况；
（三）根据业主大会决定代表业主与业主大会选聘或者续聘的物业服务人签订物业服务合同，并监督履行；
（四）监督管理规约的实施；
（五）组织和监督住宅专项维修资金的使用；
（六）监督管理物业服务区域的公共收益及其使用；
（七）建立完善定期接待制度，听取业主和物业使用人的意见建议，接受处理相关咨询、投诉，并及时向业主反馈意见办理结果；
（八）协调处理物业管理活动中产生的纠纷；
（九）审核需要业主共同分摊的费用，督促业主支付物业服务费等相关费用；
（十）法律、法规和业主大会赋予的其他职责。
分项义务 · 「业主委员会履行下列职责：」
-/
def check_f8d46ccd85fa_25 := review .obligation 10
theorem rule_f8d46ccd85fa_25 (xs : List Item) :
    check_f8d46ccd85fa_25 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_f8d46ccd85fa_25 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_f8d46ccd85fa_25 (List.replicate 10 .yes) = .clear := by decide
example : check_f8d46ccd85fa_25 (List.replicate 10 .unknown) = .pending := by decide
example : check_f8d46ccd85fa_25 (List.replicate 9 .no) = .wrongCount := by decide

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文
第二十八条　业主委员会及其委员不得有下列行为：
（一）阻挠、妨碍业主大会行使职权或者拒不执行业主大会的决定；
（二）篡改、转移、隐匿、毁弃或者拒绝、拖延提供物业管理有关文件、资料；
（三）违反业主大会议事规则或者未经业主大会授权与物业服务人签订物业服务合同；
（四）违反规定使用业主委员会印章；
（五）擅自动用住宅专项维修资金，侵占、挪用业主公共收益及其他财产；
（六）擅自改变物业服务区域内物业服务用房，共有部分及共用设施设备用途；
（七）泄露业主个人信息，或者将业主信息用于与物业管理无关的活动；
（八）利用职务之便索取、收受或者变相收受物业服务人等利害关系人提供的利益或者报酬；
（九）打击、报复、诽谤、陷害投诉人、举报人；
（十）违反法律、法规规定和管理规约、业主大会议事规则约定的其他情形。
业主委员会委员有前款行为的，经街道办事处（乡、镇人民政府）或者业主委员会调查核实后暂停其职务，由业主大会或者业主委员会根据业主大会的授权，终止委员资格，并在物业服务区域内显著位置公告。
分项禁止 · 「业主委员会及其委员不得有下列行为：」
-/
def check_f8d46ccd85fa_28 := review .prohibition 10
theorem rule_f8d46ccd85fa_28 (xs : List Item) :
    check_f8d46ccd85fa_28 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_f8d46ccd85fa_28 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_f8d46ccd85fa_28 (List.replicate 10 .no) = .clear := by decide
example : check_f8d46ccd85fa_28 (List.replicate 10 .unknown) = .pending := by decide
example : check_f8d46ccd85fa_28 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文
第三十九条　物业服务人应当按照物业服务合同的约定，提供相应的服务。
物业服务内容应当包括下列事项：
（一）物业共有部分及共用设施设备的使用、管理和维护；
（二）共有部分绿化养护，生活垃圾分类、清运等环境卫生管理；
（三）物业服务区域内房屋装饰装修管理；
（四）公共区域的秩序维护、安全防范、车辆停放管理等事项；
（五）物业档案和物业服务档案管理；
（六）法律、法规规定和物业服务合同约定的其他事项。
分项义务 · 「物业服务内容应当包括下列事项：」
-/
def check_f8d46ccd85fa_39 := review .obligation 6
theorem rule_f8d46ccd85fa_39 (xs : List Item) :
    check_f8d46ccd85fa_39 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f8d46ccd85fa_39 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f8d46ccd85fa_39 (List.replicate 6 .yes) = .clear := by decide
example : check_f8d46ccd85fa_39 (List.replicate 6 .unknown) = .pending := by decide
example : check_f8d46ccd85fa_39 (List.replicate 5 .no) = .wrongCount := by decide

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文
第五十三条　物业服务区域内禁止下列行为：
（一）损坏房屋承重结构，改变房屋外观或者在外墙体开设、扩大门窗；
（二）违法搭建建筑物、构筑物或者私自开挖、扩建地下室；
（三）破坏防水结构，将不具备防水条件的房间或者阳台改造为卫生间、厨房；
（四）超负荷或者违反安全规定铺放、储存物品；
（五）擅自占用共有部分，迁移或者损坏共用设施设备；
（六）擅自停用或者损坏公共消防设施和器材，妨碍公共疏散通道、安全出口、消防车通道畅通；
（七）超过规定标准排放油烟、噪声或者产生振动；
（八）侵占绿地，毁坏花草树木；
（九）乱倒垃圾，乱堆杂物，乱设摊点，乱停车辆；
（十）违反规定饲养宠物、家禽；
（十一）在建筑物、构筑物上涂写、刻画，擅自张贴广告、标语等宣传品；
（十二）在建筑物、构筑物外立面搁置、悬挂物品，存在安全隐患；
（十三）从建筑物、构筑物中抛掷物品；
（十四）擅自在住宅内开设餐饮、娱乐、生产、仓储等经营性场馆；
（十五）法律、法规以及管理规约禁止的其他行为。
发生违反治安、环保、建筑、消防等法律法规的行为，业主、物业使用人有权投诉、举报。物业服务人及业主委员会应当及时采取合理措施制止，向有关行政主管部门报告并协助处理。物业服务人未依法履行其义务的，由住房和城乡建设主管部门核实后录入信用信息档案。有关行政主管部门应当在法定期限内依法处理，并将处理结果反馈物业服务人及业主委员会。
分项禁止 · 「物业服务区域内禁止下列行为：」
-/
def check_f8d46ccd85fa_53 := review .prohibition 15
theorem rule_f8d46ccd85fa_53 (xs : List Item) :
    check_f8d46ccd85fa_53 xs = .prohibited ↔ xs.length = 15 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 15 xs
example : check_f8d46ccd85fa_53 (.yes :: List.replicate 14 .unknown) = .prohibited := by decide
example : check_f8d46ccd85fa_53 (List.replicate 15 .no) = .clear := by decide
example : check_f8d46ccd85fa_53 (List.replicate 15 .unknown) = .pending := by decide
example : check_f8d46ccd85fa_53 (List.replicate 14 .yes) = .wrongCount := by decide

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文
第六十九条　市、区县人民政府住房和城乡建设主管部门履行下列职责：
（一）负责本行政区域内物业管理活动的监督管理；
（二）建立物业服务人预选、招投标、评标等各类公共服务平台和物业管理信用评价体系；
（三）制定管理规约、业主大会议事规则、前期物业服务合同、物业服务合同、承接查验协议等示范文本；
（四）指导街道办事处（乡、镇人民政府）物业管理相关工作；
（五）责令限期改正或者撤销业主、业主大会、业主委员会违反法律法规的决定；
（六）监管住宅专项维修资金的使用；
（七）按照规定受理并处理由房屋质量问题引发的投诉，监督建设单位、施工单位履行保修义务；
（八）制定完善本地物业服务等级标准；
（九）配合价格主管部门制定普通住宅前期物业服务和保障性住房物业服务费政府指导价；
（十）配合市场监督管理主管部门监督物业服务收费公告、执行、纠纷处理；
（十一）监督物业服务人履行安全管理防范责任；
（十二）建立完善物业管理分级培训体系；
（十三）指导建立区域物业服务行业协会；
（十四）法律、法规规定的其他职责。
分项义务 · 「市、区县人民政府住房和城乡建设主管部门履行下列职责：」
-/
def check_f8d46ccd85fa_69 := review .obligation 14
theorem rule_f8d46ccd85fa_69 (xs : List Item) :
    check_f8d46ccd85fa_69 xs = .unmet ↔ xs.length = 14 ∧ Item.no ∈ xs :=
  finding_iff .obligation 14 xs
example : check_f8d46ccd85fa_69 (.no :: List.replicate 13 .unknown) = .unmet := by decide
example : check_f8d46ccd85fa_69 (List.replicate 14 .yes) = .clear := by decide
example : check_f8d46ccd85fa_69 (List.replicate 14 .unknown) = .pending := by decide
example : check_f8d46ccd85fa_69 (List.replicate 13 .no) = .wrongCount := by decide

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文
第七十一条　街道办事处（乡、镇人民政府）履行下列职责：
（一）具体负责本辖区内物业管理工作，建立健全物业管理工作长效机制；
（二）建立物业管理联席会议制度，协调处理物业管理重大事项；
（三）为物业服务区域内依法设立的党组织开展活动提供必要条件；
（四）组织、指导和监督辖区内业主大会、业主委员会依法履行职责，参与业主大会、业主委员会筹备、成立和换届工作；
（五）组织、指导和协调辖区内业主大会、业主委员会选聘、续聘、解聘物业服务人；
（六）责令限期改正或者撤销业主、业主大会、业主委员会违反法律法规的决定；
（七）制止、报告物业服务区域内的违法行为；
（八）指导、督促物业服务人执行政府依法实施的应急处置和其他管理措施；
（九）依法调解、处理物业管理矛盾纠纷；
（十）法律、法规规定的其他职责。
分项义务 · 「街道办事处（乡、镇人民政府）履行下列职责：」
-/
def check_f8d46ccd85fa_71 := review .obligation 10
theorem rule_f8d46ccd85fa_71 (xs : List Item) :
    check_f8d46ccd85fa_71 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_f8d46ccd85fa_71 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_f8d46ccd85fa_71 (List.replicate 10 .yes) = .clear := by decide
example : check_f8d46ccd85fa_71 (List.replicate 10 .unknown) = .pending := by decide
example : check_f8d46ccd85fa_71 (List.replicate 9 .no) = .wrongCount := by decide

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文
第七十二条　居民（村民）委员会履行下列职责：
（一）协助和配合街道办事处（乡、镇人民政府）开展物业管理工作；
（二）指导和协助辖区各物业服务区域设立业主大会和选举业主委员会；
（三）指导和监督辖区各物业服务区域业主委员会的日常运作，督促业主委员会和物业服务人履行职责；
（四）引导业主、业主委员会如实反映物业管理服务活动中的相关情况；
（五）配合政府部门及街道办事处（乡、镇人民政府）协调处理物业管理矛盾纠纷；
（六）法律、法规规定的其他职责。
分项义务 · 「居民（村民）委员会履行下列职责：」
-/
def check_f8d46ccd85fa_72 := review .obligation 6
theorem rule_f8d46ccd85fa_72 (xs : List Item) :
    check_f8d46ccd85fa_72 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f8d46ccd85fa_72 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f8d46ccd85fa_72 (List.replicate 6 .yes) = .clear := by decide
example : check_f8d46ccd85fa_72 (List.replicate 6 .unknown) = .pending := by decide
example : check_f8d46ccd85fa_72 (List.replicate 5 .no) = .wrongCount := by decide

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文
第二十条　地表水型集中式饮用水水源二级保护区内，除遵守法律、法规和本条例第十九条规定外，还应当遵守下列规定：
（一）禁止从事经营性取土和采石（砂）等活动；
（二）禁止设置排污口；
（三）禁止建设畜禽养殖场（小区）；
（四）禁止在消落区从事农作物种植或者畜禽、水产养殖；
（五）禁止使用农药或者滥用化肥；
（六）禁止从事网箱养殖、施肥养鱼等污染水体的活动。
禁止在集中式饮用水水源二级保护区内新建、改建、扩建排放污染物的建设项目；已建成的排放污染物的建设项目，由市、区县人民政府责令拆除或者关闭。
分项义务 · 「地表水型集中式饮用水水源二级保护区内，除遵守法律、法规和本条例第十九条规定外，还应当遵守下列规定：」
-/
def check_004236776583_20 := review .obligation 6
theorem rule_004236776583_20 (xs : List Item) :
    check_004236776583_20 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_004236776583_20 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_004236776583_20 (List.replicate 6 .yes) = .clear := by decide
example : check_004236776583_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_004236776583_20 (List.replicate 5 .no) = .wrongCount := by decide

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文
第二十一条　地表水型集中式饮用水水源一级保护区内，除遵守法律、法规和本条例第十九条、第二十条规定外，还应当遵守下列规定：
（一）禁止新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）禁止设置与保护水源无关的码头；
（三）禁止与保护水源无关的船舶停靠、装卸；
市、区县人民政府应当依法组织集中式饮用水水源一级保护区内的常住人口搬迁，原有宅基地复垦后用于生态涵养林建设。
已建成的与供水设施和保护水源无关的建设项目，由市、区县人民政府按照管理权限责令拆除或者关闭。
分项义务 · 「地表水型集中式饮用水水源一级保护区内，除遵守法律、法规和本条例第十九条、第二十条规定外，还应当遵守下列规定：」
-/
def check_004236776583_21 := review .obligation 3
theorem rule_004236776583_21 (xs : List Item) :
    check_004236776583_21 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_004236776583_21 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_004236776583_21 (List.replicate 3 .yes) = .clear := by decide
example : check_004236776583_21 (List.replicate 3 .unknown) = .pending := by decide
example : check_004236776583_21 (List.replicate 2 .no) = .wrongCount := by decide

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文
第二十二条　地下水型集中式饮用水水源保护区及准保护区内，除遵守法律、法规的规定外，还应当遵守下列规定：
（一）禁止在准保护区使用不符合国家农田灌溉水质标准的水进行灌溉；
（二）禁止在一级保护区建设与取水设施无关的建（构）筑物。
分项义务 · 「地下水型集中式饮用水水源保护区及准保护区内，除遵守法律、法规的规定外，还应当遵守下列规定：」
-/
def check_004236776583_22 := review .obligation 2
theorem rule_004236776583_22 (xs : List Item) :
    check_004236776583_22 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_004236776583_22 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_004236776583_22 (List.replicate 2 .yes) = .clear := by decide
example : check_004236776583_22 (List.replicate 2 .unknown) = .pending := by decide
example : check_004236776583_22 (List.replicate 1 .no) = .wrongCount := by decide

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文
第三十一条　市、区县人民政府水行政主管部门履行下列职责：
（一）科学制定开发利用水资源规划，加强集中式饮用水水源水量水质监测，水源地水土保持工作；
（二）制定本行政区域供水保障规划，拟定集中式饮用水水源地、备用水源地、应急水源地选址和调整方案；
（三）对主管范围内供水单位日常运行进行监督监管；
（四）合理配置水资源，枯水季节或者重大旱情等造成水量不能满足取水要求的，应当优先保证饮用水取水；
（五）法律、法规规定的其他监督管理职责。
分项义务 · 「市、区县人民政府水行政主管部门履行下列职责：」
-/
def check_004236776583_31 := review .obligation 5
theorem rule_004236776583_31 (xs : List Item) :
    check_004236776583_31 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_004236776583_31 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_004236776583_31 (List.replicate 5 .yes) = .clear := by decide
example : check_004236776583_31 (List.replicate 5 .unknown) = .pending := by decide
example : check_004236776583_31 (List.replicate 4 .no) = .wrongCount := by decide

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文
第三十二条　市、区县人民政府农业和畜牧主管部门履行下列职责：
（一）监督管理渔业和规模化畜禽养殖活动；
（二）监督管理种植活动，组织制定农药、化肥科学施用实施办法；
（三）监督管理非规模化畜禽养殖，做好畜禽养殖废弃物综合利用的指导与服务；
（四）法律、法规规定的其他监督管理职责。
分项义务 · 「市、区县人民政府农业和畜牧主管部门履行下列职责：」
-/
def check_004236776583_32 := review .obligation 4
theorem rule_004236776583_32 (xs : List Item) :
    check_004236776583_32 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_004236776583_32 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_004236776583_32 (List.replicate 4 .yes) = .clear := by decide
example : check_004236776583_32 (List.replicate 4 .unknown) = .pending := by decide
example : check_004236776583_32 (List.replicate 3 .no) = .wrongCount := by decide

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文
第三十三条　市、区县人民政府交通运输主管部门履行下列职责：
（一）在集中式饮用水水源保护区内的县乡公路、省道、国道、高速公路设置交通警示标志牌，防范敏感点事故；
（二）建立航道交通管制制度、交通运输风险源管理制度及航道巡查制度，设置航道警示标志；
（三）在穿越集中式饮用水水源保护区的交通道路建设减速装置、防撞护栏、事故导流槽、应急池，并加强管理；
（四）开展集中式饮用水水源地船舶、码头污染防治工作；
（五）法律、法规规定的其他监督管理职责。
分项义务 · 「市、区县人民政府交通运输主管部门履行下列职责：」
-/
def check_004236776583_33 := review .obligation 5
theorem rule_004236776583_33 (xs : List Item) :
    check_004236776583_33 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_004236776583_33 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_004236776583_33 (List.replicate 5 .yes) = .clear := by decide
example : check_004236776583_33 (List.replicate 5 .unknown) = .pending := by decide
example : check_004236776583_33 (List.replicate 4 .no) = .wrongCount := by decide

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文
第三十四条　市、区县人民政府城乡规划、住房建设主管部门履行下列职责：
（一）将集中式饮用水水源地保护纳入城乡规划，城乡规划主管部门编制区域总体规划，应当征求环境保护、水行政和国土资源主管部门意见，并严格控制规划用地和项目建设；
（二）加强施工项目的现场管理，监督建筑企业控制各类污染，严格按照施工方案施工，防止建设项目污染环境；
（三）法律、法规规定的其他监督管理职责。
分项义务 · 「市、区县人民政府城乡规划、住房建设主管部门履行下列职责：」
-/
def check_004236776583_34 := review .obligation 3
theorem rule_004236776583_34 (xs : List Item) :
    check_004236776583_34 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_004236776583_34 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_004236776583_34 (List.replicate 3 .yes) = .clear := by decide
example : check_004236776583_34 (List.replicate 3 .unknown) = .pending := by decide
example : check_004236776583_34 (List.replicate 2 .no) = .wrongCount := by decide

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文
第三十五条　市、区县人民政府国土资源主管部门履行下列职责：
（一）将集中式饮用水水源地保护和相关建设项目纳入土地利用总体规划和矿产资源总体规划，严格控制集中式饮用水水源保护区内新增建设用地和项目用地，严格控制禁止区域的探矿、采矿等活动；
（二）集中式饮用水水源保护区内的建设项目，应当按照有关法律、法规的规定，办理审批手续，国土资源主管部门在办理用地预审及土地供应等手续前，应当征求环境保护和水行政主管部门的意见；
（三）加强地下水资源的监测监督，防止地下水过量开采和污染造成的地质环境破坏；
（四）依法处理矿产违法勘查、开采等行为；
（五）法律、法规规定的其他监督管理职责。
分项义务 · 「市、区县人民政府国土资源主管部门履行下列职责：」
-/
def check_004236776583_35 := review .obligation 5
theorem rule_004236776583_35 (xs : List Item) :
    check_004236776583_35 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_004236776583_35 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_004236776583_35 (List.replicate 5 .yes) = .clear := by decide
example : check_004236776583_35 (List.replicate 5 .unknown) = .pending := by decide
example : check_004236776583_35 (List.replicate 4 .no) = .wrongCount := by decide

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文
第三十六条　市、区县人民政府公安机关履行下列职责：
（一）建立集中式饮用水水源地道路交通管制制度和风险源管理制度，实行交通管控；
（二）对故意损毁、盗窃集中式饮用水水源地相关设施设备的行为依法予以查处；
（三）将辖区内集中式饮用水水源地确定为监控保护的重点目标；
（四）加强水污染案件查处力度，会同环境保护、水行政等主管部门开展专项执法；
（五）法律、法规规定的其他监督管理职责。
分项义务 · 「市、区县人民政府公安机关履行下列职责：」
-/
def check_004236776583_36 := review .obligation 5
theorem rule_004236776583_36 (xs : List Item) :
    check_004236776583_36 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_004236776583_36 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_004236776583_36 (List.replicate 5 .yes) = .clear := by decide
example : check_004236776583_36 (List.replicate 5 .unknown) = .pending := by decide
example : check_004236776583_36 (List.replicate 4 .no) = .wrongCount := by decide

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文
第三十七条　市、区县人民政府林业主管部门履行下列职责：
（一）监督管理林木、花卉苗木等农药化肥施用情况；
（二）制定生态涵养林专项规划，明确退耕还林的范围和林木种类；
（三）负责水源涵养林建设，加强自然植被、湿地的保护和管理；
（四）依法对盗伐滥伐等破坏森林资源的行为进行查处；
（五）法律、法规规定的其他监督管理职责。
分项义务 · 「市、区县人民政府林业主管部门履行下列职责：」
-/
def check_004236776583_37 := review .obligation 5
theorem rule_004236776583_37 (xs : List Item) :
    check_004236776583_37 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_004236776583_37 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_004236776583_37 (List.replicate 5 .yes) = .clear := by decide
example : check_004236776583_37 (List.replicate 5 .unknown) = .pending := by decide
example : check_004236776583_37 (List.replicate 4 .no) = .wrongCount := by decide

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文
第四十一条　水库管理机构履行下列职责：
（一）配合环境保护、水行政主管部门和供水单位在水库合理布设水质水量监测点；
（二）负责库区工程设施设备的保护和管理；
（三）依法制止污染水源、损坏取水工程设施的行为；
（四）开展集中式饮用水水源二级保护区日常巡查，负责一级保护区以外准保护区以内管理和保护范围的定期保洁；
（五）对集中式饮用水水源二级保护区内违反本条例规定的禁止性行为进行劝阻、制止，并及时报告有关部门；
（六）做好集中式饮用水水源地保护法律、法规的宣传教育；
（七）设置应急物资储备库，并在环境保护和水行政主管部门的共同指导下，储备必要的应急物资；
（八）其他应当履行的职责。
分项义务 · 「水库管理机构履行下列职责：」
-/
def check_004236776583_41 := review .obligation 8
theorem rule_004236776583_41 (xs : List Item) :
    check_004236776583_41 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_004236776583_41 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_004236776583_41 (List.replicate 8 .yes) = .clear := by decide
example : check_004236776583_41 (List.replicate 8 .unknown) = .pending := by decide
example : check_004236776583_41 (List.replicate 7 .no) = .wrongCount := by decide

end LocalLaw.Supplement
