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

/- 《常州市三星村遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c94051003360f
原文
第六条　金坛区人民政府设立的三星村遗址保护机构负责三星村遗址保护的具体工作，履行下列职责：
（一）具体实施遗址保护规划；
（二）开展遗址日常保护和管理工作；
（三）建立遗址保护管理制度和保护管理档案；
（四）协助开展遗址考古工作，配合有关部门对遗址内的考古工作实施监督；
（五）组织开展遗址价值发掘、阐释、研究、教育、利用和传播工作；
（六）引导支持当地村民、民间组织等参与遗址保护；
（七）受理与遗址保护相关的投诉、举报；
（八）其他与遗址保护有关的工作。
分项义务 · 「金坛区人民政府设立的三星村遗址保护机构负责三星村遗址保护的具体工作，履行下列职责：」
-/
def check_2b711e4313dd_6 := review .obligation 8
theorem rule_2b711e4313dd_6 (xs : List Item) :
    check_2b711e4313dd_6 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_2b711e4313dd_6 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_2b711e4313dd_6 (List.replicate 8 .yes) = .clear := by decide
example : check_2b711e4313dd_6 (List.replicate 8 .unknown) = .pending := by decide
example : check_2b711e4313dd_6 (List.replicate 7 .no) = .wrongCount := by decide

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文
第二条　本市行政区域内优化营商环境工作，适用本条例。
本条例所称营商环境，是指各类经营主体在市场经济活动中所涉及的体制机制性因素和条件。
地域和事项 · 「本市行政区域内优化营商环境工作，适用本条例。」
-/
def domain_1b1079f1390b_2 : Domain := ⟨"江苏省", "常州市", "优化营商环境工作", false⟩
def check_1b1079f1390b_2 := route domain_1b1079f1390b_2
theorem rule_1b1079f1390b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1b1079f1390b_2 p c fact other = .included ↔ territory domain_1b1079f1390b_2 p c ∧
    fact domain_1b1079f1390b_2.subject = .yes ∧ (domain_1b1079f1390b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1b1079f1390b_2 p c fact other
example : check_1b1079f1390b_2 "江苏省" "常州市" (fun _ => .yes) .no = .included := by decide
example : check_1b1079f1390b_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1b1079f1390b_2 "江苏省" "常州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文
第二条　本市行政区域内的住宅物业管理及其监督管理活动，适用本条例。
本条例所称住宅物业管理（以下简称物业管理），是指住宅物业、住宅小区内非住宅物业和与住宅楼结构相连的非住宅物业的业主，通过选聘物业服务企业或者自行对物业管理区域内的建筑物、构筑物及配套的设施设备和场地进行维修、养护、管理，维护环境卫生和相关秩序的活动。
地域和事项 · 「本市行政区域内的住宅物业管理及其监督管理活动，适用本条例。」
-/
def domain_b8e68550ffb2_2 : Domain := ⟨"江苏省", "常州市", "的住宅物业管理及其监督管理活动", false⟩
def check_b8e68550ffb2_2 := route domain_b8e68550ffb2_2
theorem rule_b8e68550ffb2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b8e68550ffb2_2 p c fact other = .included ↔ territory domain_b8e68550ffb2_2 p c ∧
    fact domain_b8e68550ffb2_2.subject = .yes ∧ (domain_b8e68550ffb2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b8e68550ffb2_2 p c fact other
example : check_b8e68550ffb2_2 "江苏省" "常州市" (fun _ => .yes) .no = .included := by decide
example : check_b8e68550ffb2_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b8e68550ffb2_2 "江苏省" "常州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文
第二十四条　业主委员会执行业主大会的决定事项，履行下列职责：
（一）召集业主大会会议，报告物业管理的实施情况、业主委员会工作情况和业主大会收支情况；
（二）根据业主大会决定代表业主与业主大会选聘或者续聘的物业服务企业签订物业服务合同；
（三）监督和协助物业服务合同的履行，监督管理规约、物业管理制度的实施；
（四）组织编制物业共用部位、共用设施设备维修、更新、改造的年度计划和方案，提请业主大会审议；
（五）组织和监督住宅专项维修资金的筹集和使用；
（六）监督管理公共收入、公共收益及其使用；
（七）审核需要业主分摊的费用；
（八）督促业主按照规定或者约定交纳物业费等相关费用；
（九）建立定期接待制度，听取业主和物业使用人对物业服务与管理以及业主委员会日常工作的意见和建议，接受并及时处理业主和物业使用人的咨询、投诉；
（十）协调处理物业管理活动中产生的纠纷；
（十一）法律、法规规定和业主大会赋予的其他职责。
分项义务 · 「业主委员会执行业主大会的决定事项，履行下列职责：」
-/
def check_b8e68550ffb2_24 := review .obligation 11
theorem rule_b8e68550ffb2_24 (xs : List Item) :
    check_b8e68550ffb2_24 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_b8e68550ffb2_24 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_b8e68550ffb2_24 (List.replicate 11 .yes) = .clear := by decide
example : check_b8e68550ffb2_24 (List.replicate 11 .unknown) = .pending := by decide
example : check_b8e68550ffb2_24 (List.replicate 10 .no) = .wrongCount := by decide

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文
第三十二条　街道办事处（镇人民政府）负责组建物业管理委员会。物业管理委员会作为临时机构，组织业主共同决定物业管理事项，监督物业服务企业履行职责。
物业管理区域有下列情形之一的，可以成立物业管理委员会：
（一）不具备成立业主大会条件；
（二）具备成立业主大会条件但因多种原因未成立业主大会，经物业所在地街道办事处（镇人民政府）指导后仍不能成立；
（三）业主大会成立后，未能选举产生业主委员会或者业主委员会未完成换届选举，经物业所在地街道办事处（镇人民政府）多次指导后仍未能选举产生业主委员会或者新一届业主委员会。
物业管理委员会履行职责期间，街道办事处（镇人民政府）应当推动符合条件的物业管理区域成立业主大会、选举产生业主委员会。
列举情形之一 · 「物业管理区域有下列情形之一的，可以成立物业管理委员会：」
-/
def check_b8e68550ffb2_32 := review .alternative 3
theorem rule_b8e68550ffb2_32 (xs : List Item) :
    check_b8e68550ffb2_32 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_b8e68550ffb2_32 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_b8e68550ffb2_32 (List.replicate 3 .no) = .clear := by decide
example : check_b8e68550ffb2_32 (List.replicate 3 .unknown) = .pending := by decide
example : check_b8e68550ffb2_32 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文
第七十三条　市物业管理主管部门履行下列职责：
（一）负责全市物业管理活动的相关政策研究和制定，建立完善专业化、社会化、市场化和法治化的物业管理机制；
（二）指导、监督县级市（区）物业管理的监督管理工作；
（三）建立完善物业管理分级培训体系，形成覆盖全市物业管理参与各方的物业服务管理能力提升机制；
（四）统筹全市住宅专项维修资金的监督管理工作；
（五）配合市场监督管理部门对物业服务收费、停车收费等价格行为实施监督检查；
（六）建立和管理市物业管理公共服务平台和物业管理信用信息系统；
（七）制定临时管理规约、管理规约、首次业主大会表决规则、业主大会议事规则、业主委员会成员候选人产生办法、业主委员会选举办法等示范文本，前期物业服务合同、物业服务合同、承接查验协议等合同范本；
（八）法律、法规规定的其他职责。
分项义务 · 「市物业管理主管部门履行下列职责：」
-/
def check_b8e68550ffb2_73 := review .obligation 8
theorem rule_b8e68550ffb2_73 (xs : List Item) :
    check_b8e68550ffb2_73 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_b8e68550ffb2_73 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_b8e68550ffb2_73 (List.replicate 8 .yes) = .clear := by decide
example : check_b8e68550ffb2_73 (List.replicate 8 .unknown) = .pending := by decide
example : check_b8e68550ffb2_73 (List.replicate 7 .no) = .wrongCount := by decide

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文
第七十四条　县级市（区）物业管理主管部门履行下列职责：
（一）组织实施物业管理相关制度和政策；
（二）指导、监督街道办事处（镇人民政府）物业管理相关工作；
（三）负责前期物业招投标管理工作，指导选聘物业服务企业，指导、监督物业服务企业交接、物业承接查验和物业服务企业履约，并负责相关的备案工作；
（四）指导、监督业主大会、业主委员会、物业管理委员会筹建、换届、备案以及日常工作，建立日常培训和业务指导机制；责令限期改正或者撤销业主大会、业主委员会和物业管理委员会的违法决定；
（五）负责住宅专项维修资金的监督管理；
（六）负责物业管理相关参与主体信用信息的采集、复核和推送，参与对失信行为的惩戒；
（七）协调老旧住宅小区整治及推进未建立物业管理的住宅小区转入物业管理；
（八）法律、法规规定的其他职责。
分项义务 · 「县级市（区）物业管理主管部门履行下列职责：」
-/
def check_b8e68550ffb2_74 := review .obligation 8
theorem rule_b8e68550ffb2_74 (xs : List Item) :
    check_b8e68550ffb2_74 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_b8e68550ffb2_74 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_b8e68550ffb2_74 (List.replicate 8 .yes) = .clear := by decide
example : check_b8e68550ffb2_74 (List.replicate 8 .unknown) = .pending := by decide
example : check_b8e68550ffb2_74 (List.replicate 7 .no) = .wrongCount := by decide

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文
第七十五条　街道办事处（镇人民政府）履行下列职责：
（一）具体负责本辖区内物业管理工作，完善社区公共服务体系，健全物业管理工作长效机制；
（二）建立由居（村）民委员会、公安派出所、业主委员会、物业服务企业、建设单位参与的物业管理联席会议制度，协调处理物业管理重大事项；
（三）指导、协助和监督辖区内业主大会、业主委员会的筹建、换届以及物业服务企业的选聘、交接等工作，组织成立物业管理委员会，并负责相关的备案工作；
（四）负责物业管理相关参与主体信用信息的采集；
（五）建立物业管理争议化解机制，设立物业纠纷人民调解委员会，协调处理物业管理矛盾纠纷；
（六）落实物业应急管理机制，制定辖区内物业管理应急预案；
（七）法律、法规规定的其他职责。
分项义务 · 「街道办事处（镇人民政府）履行下列职责：」
-/
def check_b8e68550ffb2_75 := review .obligation 7
theorem rule_b8e68550ffb2_75 (xs : List Item) :
    check_b8e68550ffb2_75 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_b8e68550ffb2_75 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_b8e68550ffb2_75 (List.replicate 7 .yes) = .clear := by decide
example : check_b8e68550ffb2_75 (List.replicate 7 .unknown) = .pending := by decide
example : check_b8e68550ffb2_75 (List.replicate 6 .no) = .wrongCount := by decide

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文
第七十六条　居（村）民委员会履行下列职责：
（一）指导和监督业主自治，协助和配合街道办事处（镇人民政府），建立健全物业管理工作机制；
（二）牵头建立由业主、业主委员会、物业服务企业、居（村）民委员会组成的日常沟通、协商机制；
（三）建立物业纠纷调解机制，及时协调、处理本社区内的物业管理矛盾纠纷；
（四）参与监督住宅专项维修资金和公共收入、公共收益的管理和使用；
（五）法律、法规规定的其他职责。
分项义务 · 「居（村）民委员会履行下列职责：」
-/
def check_b8e68550ffb2_76 := review .obligation 5
theorem rule_b8e68550ffb2_76 (xs : List Item) :
    check_b8e68550ffb2_76 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b8e68550ffb2_76 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b8e68550ffb2_76 (List.replicate 5 .yes) = .clear := by decide
example : check_b8e68550ffb2_76 (List.replicate 5 .unknown) = .pending := by decide
example : check_b8e68550ffb2_76 (List.replicate 4 .no) = .wrongCount := by decide

/- 《常州市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f39a6b8d0d95
原文
第二条　本市行政区域内促进智能制造发展的相关活动，适用本条例。
本条例所称智能制造，是指基于先进制造技术与新一代信息技术深度融合，贯穿于设计、生产、物流、销售、服务等产品全生命周期，具有自感知、自决策、自执行、自适应、自学习等功能，旨在提高制造业质量和创新能力、效率效益和柔性的先进生产方式。
地域和事项 · 「本市行政区域内促进智能制造发展的相关活动，适用本条例。」
-/
def domain_d736eb92c986_2 : Domain := ⟨"江苏省", "常州市", "促进智能制造发展的相关活动", false⟩
def check_d736eb92c986_2 := route domain_d736eb92c986_2
theorem rule_d736eb92c986_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d736eb92c986_2 p c fact other = .included ↔ territory domain_d736eb92c986_2 p c ∧
    fact domain_d736eb92c986_2.subject = .yes ∧ (domain_d736eb92c986_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d736eb92c986_2 p c fact other
example : check_d736eb92c986_2 "江苏省" "常州市" (fun _ => .yes) .no = .included := by decide
example : check_d736eb92c986_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d736eb92c986_2 "江苏省" "常州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《常州市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad
原文
第二条　本条例适用于本市行政区域内公共汽车客运的规划建设、运营服务、运营安全及监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内公共汽车客运的规划建设、运营服务、运营安全及监督管理活动。」
-/
def domain_f610e5a9c0ba_2 : Domain := ⟨"江苏省", "常州市", "公共汽车客运的规划建设、运营服务、运营安全及监督管理活动", false⟩
def check_f610e5a9c0ba_2 := route domain_f610e5a9c0ba_2
theorem rule_f610e5a9c0ba_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f610e5a9c0ba_2 p c fact other = .included ↔ territory domain_f610e5a9c0ba_2 p c ∧
    fact domain_f610e5a9c0ba_2.subject = .yes ∧ (domain_f610e5a9c0ba_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f610e5a9c0ba_2 p c fact other
example : check_f610e5a9c0ba_2 "江苏省" "常州市" (fun _ => .yes) .no = .included := by decide
example : check_f610e5a9c0ba_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f610e5a9c0ba_2 "江苏省" "常州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《常州市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad
原文
第十六条　交通运输主管部门对公共汽车客运服务设施实行统一监督管理，履行下列职责：
（一）制定公共汽车客运服务设施管理规范和管理要求；
（二）会同有关产权单位采用招标、委托等方式确定公共汽车客运服务设施的日常管理单位；
（三）督促有关产权单位和日常管理单位对公共汽车客运服务设施进行日常维护保养，保证其技术、安全性能符合相关标准；
（四）协调解决有关单位在公共汽车客运服务设施管理、建设、变动过程中的相关问题。
公共汽车客运服务设施管理的具体规定由市人民政府制定。
分项义务 · 「交通运输主管部门对公共汽车客运服务设施实行统一监督管理，履行下列职责：」
-/
def check_f610e5a9c0ba_16 := review .obligation 4
theorem rule_f610e5a9c0ba_16 (xs : List Item) :
    check_f610e5a9c0ba_16 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_f610e5a9c0ba_16 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_f610e5a9c0ba_16 (List.replicate 4 .yes) = .clear := by decide
example : check_f610e5a9c0ba_16 (List.replicate 4 .unknown) = .pending := by decide
example : check_f610e5a9c0ba_16 (List.replicate 3 .no) = .wrongCount := by decide

/- 《常州市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad
原文
第三十四条　有下列情形之一的，公共汽车客运经营企业应当按照政府依法作出的行政指令和交通运输主管部门的要求，及时组织车辆、人员进行运输，并服从其统一调度和指挥：
（一）抢险救灾；
（二）主要客运集散点运力严重不足；
（三）举行重大公共活动；
（四）发生突发事件需要应急疏散；
（五）其他需要应急运输的情形。
公共汽车客运经营企业因承担行政指令任务所发生的支出，相关部门、单位应当给予合理补偿。
列举情形之一 · 「有下列情形之一的，公共汽车客运经营企业应当按照政府依法作出的行政指令和交通运输主管部门的要求，及时组织车辆、人员进行运输，并服从其统一调度和指挥：」
-/
def check_f610e5a9c0ba_34 := review .alternative 5
theorem rule_f610e5a9c0ba_34 (xs : List Item) :
    check_f610e5a9c0ba_34 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_f610e5a9c0ba_34 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_f610e5a9c0ba_34 (List.replicate 5 .no) = .clear := by decide
example : check_f610e5a9c0ba_34 (List.replicate 5 .unknown) = .pending := by decide
example : check_f610e5a9c0ba_34 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《常州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d709a096fb8
原文
第十二条　个人养犬的，应当具有完全民事行为能力、有固定住所并独户居住、有本市户籍或者居住证，无因遗弃或者虐待犬只被处罚的记录，无三年内犬只被没收或者被吊销养犬登记证的处罚记录。
个人申请养犬登记应当提供下列材料：
（一）个人身份证明、户口簿或者居住证；
（二）不动产权属证明或者经备案的房屋租赁合同；
（三）犬只狂犬病免疫证明。
分项义务 · 「个人申请养犬登记应当提供下列材料：」
-/
def check_c36c09a03563_12 := review .obligation 3
theorem rule_c36c09a03563_12 (xs : List Item) :
    check_c36c09a03563_12 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_c36c09a03563_12 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_c36c09a03563_12 (List.replicate 3 .yes) = .clear := by decide
example : check_c36c09a03563_12 (List.replicate 3 .unknown) = .pending := by decide
example : check_c36c09a03563_12 (List.replicate 2 .no) = .wrongCount := by decide

/- 《常州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d709a096fb8
原文
第十三条　单位确因护卫工作需要养犬的，应当配备犬笼、犬舍、围墙等封闭安全防护设施，设置明显的养犬标志，安排专人饲养和管理犬只，且无三年内犬只被没收或者被吊销养犬登记证的处罚记录。
单位申请养犬登记应当提供下列材料：
（一）统一社会信用代码凭证；
（二）单位法定代表人或者主要负责人、犬只专门管理人的身份证明；
（三）养犬必要性的说明；
（四）犬只狂犬病免疫证明；
（五）单位饲养场所、安全防护设施的证明；
（六）单位养犬安全管理制度。
分项义务 · 「单位申请养犬登记应当提供下列材料：」
-/
def check_c36c09a03563_13 := review .obligation 6
theorem rule_c36c09a03563_13 (xs : List Item) :
    check_c36c09a03563_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c36c09a03563_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c36c09a03563_13 (List.replicate 6 .yes) = .clear := by decide
example : check_c36c09a03563_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_c36c09a03563_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文
第二十二条　历史建筑保护规划应当包括下列内容：
（一）历史建筑的风貌特色及其相关环境要素；
（二）历史建筑的保护范围，包括历史建筑本身和必要的风貌协调区；
（三）历史建筑的保护和利用要求。
分项义务 · 「历史建筑保护规划应当包括下列内容：」
-/
def check_b939f66f4944_22 := review .obligation 3
theorem rule_b939f66f4944_22 (xs : List Item) :
    check_b939f66f4944_22 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_b939f66f4944_22 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_b939f66f4944_22 (List.replicate 3 .yes) = .clear := by decide
example : check_b939f66f4944_22 (List.replicate 3 .unknown) = .pending := by decide
example : check_b939f66f4944_22 (List.replicate 2 .no) = .wrongCount := by decide

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文
第四十三条　在历史文化街区、历史文化名镇、历史文化名村、中国传统村落、历史地段和历史建筑保护范围内，实施修缮保护，应当符合下列要求：
（一）按照保护规划和保护方案进行保护范围内的传统格局和历史风貌的有机更新；
（二）严格保护传统街巷的格局、走向、界面、空间尺度和景观特征，不得新建或者拓宽；确需新建或者拓宽的，应当符合街巷的传统格局和历史风貌；
（三）织补、大修后的建筑高度、体量、色彩、材质、结构等应当与传统格局和历史风貌相协调；
（四）严格保护历史环境要素以及与之相依存的历史环境。
以居住使用功能为主的保护片区，应当延续保持其居住功能，控制人口密度，延续传统文化生活业态。
分项义务 · 「在历史文化街区、历史文化名镇、历史文化名村、中国传统村落、历史地段和历史建筑保护范围内，实施修缮保护，应当符合下列要求：」
-/
def check_b939f66f4944_43 := review .obligation 4
theorem rule_b939f66f4944_43 (xs : List Item) :
    check_b939f66f4944_43 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b939f66f4944_43 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b939f66f4944_43 (List.replicate 4 .yes) = .clear := by decide
example : check_b939f66f4944_43 (List.replicate 4 .unknown) = .pending := by decide
example : check_b939f66f4944_43 (List.replicate 3 .no) = .wrongCount := by decide

/- 《常州市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169
原文
第五条　市住房城乡建设主管部门是地下管线综合管理部门，负责本市地下管线的综合协调和综合管理工作，并会同市自然资源和规划主管部门组织实施本条例。县级市（区）人民政府指定的地下管线综合管理部门负责本行政区域内地下管线的综合协调和综合管理工作。地下管线综合管理部门履行下列职责：
（一）统筹协调、管理、指导和监督地下管线建设；
（二）统筹推进综合管廊建设与管理；
（三）统筹推进地下管线保护与安全隐患排查治理；
（四）协调相关部门和单位及时处理地下管线突发事件；
（五）其他综合协调和综合管理职责。
自然资源和规划主管部门负责地下管线规划、测绘和数据信息及其共享利用的监督管理。
管线行业主管部门依照有关法律、法规和本条例的规定，对本行业地下管线工程建设、日常维护和应急抢险等工作实施行业监督管理。
发展改革、公安、财政、生态环境、市政工程、城市管理、交通运输、水行政、应急管理、数据、市场监督管理、消防救援、保密等部门，按照各自职责做好地下管线管理相关工作。
分项义务 · 「地下管线综合管理部门履行下列职责：」
-/
def check_365cc74902ec_5 := review .obligation 5
theorem rule_365cc74902ec_5 (xs : List Item) :
    check_365cc74902ec_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_365cc74902ec_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_365cc74902ec_5 (List.replicate 5 .yes) = .clear := by decide
example : check_365cc74902ec_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_365cc74902ec_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《常州市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169
原文
第三十二条　管线权属单位、运营维护单位负责地下管线的日常管理和维护工作，保障地下管线安全运行，履行下列职责：
（一）建立地下管线安全管理制度，设置安全技术防范设施；
（二）对地下管线进行日常巡查和维护，定期进行运行状态评估和安全评估，及时排查消除安全隐患；对地下管线存在的外部安全隐患，自行排除确有困难的，应当及时向管线行业主管部门报告；
（三）建立地下管线安全监测预警机制，重点监测监控输送有毒有害、易燃易爆等物质以及其他可能产生危险情形的地下管线；
（四）编制地下管线应急预案，报管线行业主管部门备案，并定期组织演练；
（五）建立地下管线档案信息管理制度，配合做好地下管线普查、补测补绘、信息更新等工作；
（六）宣传地下管线安全和保护知识；
（七）法律、法规、规章规定的其他职责。
分项义务 · 「管线权属单位、运营维护单位负责地下管线的日常管理和维护工作，保障地下管线安全运行，履行下列职责：」
-/
def check_365cc74902ec_32 := review .obligation 7
theorem rule_365cc74902ec_32 (xs : List Item) :
    check_365cc74902ec_32 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_365cc74902ec_32 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_365cc74902ec_32 (List.replicate 7 .yes) = .clear := by decide
example : check_365cc74902ec_32 (List.replicate 7 .unknown) = .pending := by decide
example : check_365cc74902ec_32 (List.replicate 6 .no) = .wrongCount := by decide

/- 《常州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d65af0fd010b
原文
第二十四条　绿化管理责任人应当履行下列职责：
（一）按照城市绿化养护相关标准和技术规范实施浇灌、施肥、修剪、病虫害防治、绿化设施日常维护等，并做好绿化废弃物的处置；
（二）植物死亡的，及时予以补植；
（三）建立安全检查制度，避免树木妨碍交通，危害建筑物、相关设施和人身安全；
（四）加强巡查，发现损害城市绿化行为的，及时劝阻、制止、报告城市绿化主管部门或者其他相关部门；
（五）其他法定和约定的义务。
公园管理责任人应当在公园绿地主要出入口显著位置公示公园管理规定，在公园危险区域设置警示标识。
政府投资建设和管理的绿地，应当按照招投标、政府采购等规定明确养护单位，实施专业化养护管理。
分项义务 · 「绿化管理责任人应当履行下列职责：」
-/
def check_262b98132db9_24 := review .obligation 5
theorem rule_262b98132db9_24 (xs : List Item) :
    check_262b98132db9_24 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_262b98132db9_24 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_262b98132db9_24 (List.replicate 5 .yes) = .clear := by decide
example : check_262b98132db9_24 (List.replicate 5 .unknown) = .pending := by decide
example : check_262b98132db9_24 (List.replicate 4 .no) = .wrongCount := by decide

/- 《常州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d65af0fd010b
原文
第二十六条　城市中的树木，不论其所有权归属，任何单位和个人不得擅自移植和砍伐。对因种植过密影响树木正常生长的绿地，城市绿化主管部门应当指导绿化管理责任人按照相关规定进行疏解。
有下列情形之一，确需移植和砍伐的，应当经城市绿化主管部门批准，并按照规定补植树木或者采取其他补救措施：
（一）城市建设需要的；
（二）对现有绿化进行提升改造的；
（三）严重影响采光、通风的；
（四）对人身安全、交通安全或者其他设施安全构成威胁的；
（五）法律、法规规定的其他情形。
申请移植、砍伐十棵以上或者胸径五十厘米以上的行道树，还应当提交公开征求意见情况和绿化专家评审论证结论。
列举情形之一 · 「有下列情形之一，确需移植和砍伐的，应当经城市绿化主管部门批准，并按照规定补植树木或者采取其他补救措施：」
-/
def check_262b98132db9_26 := review .alternative 5
theorem rule_262b98132db9_26 (xs : List Item) :
    check_262b98132db9_26 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_262b98132db9_26 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_262b98132db9_26 (List.replicate 5 .no) = .clear := by decide
example : check_262b98132db9_26 (List.replicate 5 .unknown) = .pending := by decide
example : check_262b98132db9_26 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《常州市天目湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6b501eb0f6b
原文
第二条　本市行政区域内天目湖的规划、保护、管理和利用等，适用本条例。
本条例所称天目湖，包括溧阳市沙河水库和大溪水库及其流域。天目湖流域的具体范围由溧阳市人民政府结合天目湖保护要求依法划定。
地域和事项 · 「本市行政区域内天目湖的规划、保护、管理和利用等，适用本条例。」
-/
def domain_766cd8f4d8c7_2 : Domain := ⟨"江苏省", "常州市", "天目湖的规划、保护、管理和利用等", false⟩
def check_766cd8f4d8c7_2 := route domain_766cd8f4d8c7_2
theorem rule_766cd8f4d8c7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_766cd8f4d8c7_2 p c fact other = .included ↔ territory domain_766cd8f4d8c7_2 p c ∧
    fact domain_766cd8f4d8c7_2.subject = .yes ∧ (domain_766cd8f4d8c7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_766cd8f4d8c7_2 p c fact other
example : check_766cd8f4d8c7_2 "江苏省" "常州市" (fun _ => .yes) .no = .included := by decide
example : check_766cd8f4d8c7_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_766cd8f4d8c7_2 "江苏省" "常州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《常州市天目湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6b501eb0f6b
原文
第十八条　在核心保护区内，除禁止本条例第十六条、第十七条规定的行为外，禁止下列行为：
（一）围垦、填库、圈圩；
（二）建设宾馆、饭店、酒店、度假村、疗养院或者进行房地产开发；
（三）在滩地、堤坡种植农作物；
（四）从事游泳、垂钓或者其他可能污染水体的活动；
（五）排放污水和弃置废弃物；
（六）从事法律、法规禁止的其他活动。
在本条例第十条第一项规定的区域内，除禁止第十六条、第十七条和前款规定的行为外，禁止从事旅游活动，停靠船舶、排筏或者新建、改建、扩建与供水设施和保护水源无关的其他建设项目。
分项禁止 · 「在核心保护区内，除禁止本条例第十六条、第十七条规定的行为外，禁止下列行为：」
-/
def check_766cd8f4d8c7_18 := review .prohibition 6
theorem rule_766cd8f4d8c7_18 (xs : List Item) :
    check_766cd8f4d8c7_18 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_766cd8f4d8c7_18 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_766cd8f4d8c7_18 (List.replicate 6 .no) = .clear := by decide
example : check_766cd8f4d8c7_18 (List.replicate 6 .unknown) = .pending := by decide
example : check_766cd8f4d8c7_18 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《常州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a
原文
第二条　本市行政区域内居家养老服务以及相关扶持保障、监督管理等活动，适用本条例。
本条例所称居家养老服务，是指以家庭为基础、城乡社区为依托、社会保障制度为支撑，由基本公共服务、市场化服务和公益互助服务等共同组成的，为居家老年人提供的养老服务。
地域和事项 · 「本市行政区域内居家养老服务以及相关扶持保障、监督管理等活动，适用本条例。」
-/
def domain_6849e1409f67_2 : Domain := ⟨"江苏省", "常州市", "居家养老服务以及相关扶持保障、监督管理等活动", false⟩
def check_6849e1409f67_2 := route domain_6849e1409f67_2
theorem rule_6849e1409f67_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6849e1409f67_2 p c fact other = .included ↔ territory domain_6849e1409f67_2 p c ∧
    fact domain_6849e1409f67_2.subject = .yes ∧ (domain_6849e1409f67_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6849e1409f67_2 p c fact other
example : check_6849e1409f67_2 "江苏省" "常州市" (fun _ => .yes) .no = .included := by decide
example : check_6849e1409f67_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6849e1409f67_2 "江苏省" "常州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《常州市居民住宅区消防安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6abf4f5e41
原文
第二条　本市行政区域内居民住宅区消防安全工作，适用本条例。
本条例所称居民住宅区，是指住宅建筑相对集中布局的区域，包括城镇居民住宅小区和其他居民、村民住宅集中区域。
地域和事项 · 「本市行政区域内居民住宅区消防安全工作，适用本条例。」
-/
def domain_245a87d91a38_2 : Domain := ⟨"江苏省", "常州市", "居民住宅区消防安全工作", false⟩
def check_245a87d91a38_2 := route domain_245a87d91a38_2
theorem rule_245a87d91a38_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_245a87d91a38_2 p c fact other = .included ↔ territory domain_245a87d91a38_2 p c ∧
    fact domain_245a87d91a38_2.subject = .yes ∧ (domain_245a87d91a38_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_245a87d91a38_2 p c fact other
example : check_245a87d91a38_2 "江苏省" "常州市" (fun _ => .yes) .no = .included := by decide
example : check_245a87d91a38_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_245a87d91a38_2 "江苏省" "常州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《常州市居民住宅区消防安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6abf4f5e41
原文
第九条　居民住宅区的业主、房屋使用人是消防安全责任主体，对消防安全负责。
业主、房屋使用人应当遵守下列规定：
（一）遵守防火安全公约和管理规约中的消防安全事项，执行业主大会和业主委员会依法作出的有关消防安全管理工作的决定；
（二）配合消防安全统一管理人做好消防安全管理工作；
（三）按照规定承担消防设施、器材的维护管理和更新、改造的相关费用；
（四）做好自用房屋、自用设备和场地的消防安全工作，及时消除火灾隐患；
（五）遵守租赁住房的消防安全规定；
（六）学习消防安全知识，掌握相应的火灾预防、报警、灭火和逃生自救方法，按照规定接受消防安全教育，参加消防演练；
（七）配合、支持政府以及有关部门和单位、村民委员会、居民委员会做好消防安全工作；
（八）法律、法规、规章规定的其他消防安全责任。
分项义务 · 「业主、房屋使用人应当遵守下列规定：」
-/
def check_245a87d91a38_9 := review .obligation 8
theorem rule_245a87d91a38_9 (xs : List Item) :
    check_245a87d91a38_9 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_245a87d91a38_9 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_245a87d91a38_9 (List.replicate 8 .yes) = .clear := by decide
example : check_245a87d91a38_9 (List.replicate 8 .unknown) = .pending := by decide
example : check_245a87d91a38_9 (List.replicate 7 .no) = .wrongCount := by decide

/- 《常州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d71c4f7327f
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
本条例所称文明行为，是指遵守宪法和法律、法规规定，体现社会主义核心价值观，符合社会主义道德要求，弘扬新风正气、维护公序良俗、推动社会文明进步的行为。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_7972025b1b45_2 : Domain := ⟨"江苏省", "常州市", "的文明行为促进工作", false⟩
def check_7972025b1b45_2 := route domain_7972025b1b45_2
theorem rule_7972025b1b45_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7972025b1b45_2 p c fact other = .included ↔ territory domain_7972025b1b45_2 p c ∧
    fact domain_7972025b1b45_2.subject = .yes ∧ (domain_7972025b1b45_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7972025b1b45_2 p c fact other
example : check_7972025b1b45_2 "江苏省" "常州市" (fun _ => .yes) .no = .included := by decide
example : check_7972025b1b45_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7972025b1b45_2 "江苏省" "常州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《常州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e
原文
第二条　本市行政区域内有关促进旅游发展的规划引导、产业发展、服务保障、规范管理等活动，适用本条例。
地域和事项 · 「本市行政区域内有关促进旅游发展的规划引导、产业发展、服务保障、规范管理等活动，适用本条例。」
-/
def domain_e3a47bcb1548_2 : Domain := ⟨"江苏省", "常州市", "有关促进旅游发展的规划引导、产业发展、服务保障、规范管理等活动", false⟩
def check_e3a47bcb1548_2 := route domain_e3a47bcb1548_2
theorem rule_e3a47bcb1548_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e3a47bcb1548_2 p c fact other = .included ↔ territory domain_e3a47bcb1548_2 p c ∧
    fact domain_e3a47bcb1548_2.subject = .yes ∧ (domain_e3a47bcb1548_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e3a47bcb1548_2 p c fact other
example : check_e3a47bcb1548_2 "江苏省" "常州市" (fun _ => .yes) .no = .included := by decide
example : check_e3a47bcb1548_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e3a47bcb1548_2 "江苏省" "常州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《常州市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca41753ef55bb
原文
第三十八条　市、县级市（区）、镇（街道）承担河长制具体工作的工作机构，负责做好组织、协调、分办、督办工作，具体履行下列职责：
（一）根据本级总河长、本级河长决策事项拟定河长制年度工作任务；
（二）督促协调河长制成员单位落实工作任务；
（三）承办河长制督察督办、监督考核工作；
（四）统筹编制一河一策方案，建立一河一档；
（五）协助本级河长做好河道巡查等日常工作；
（六）国家、省、市规定的其他职责。
分项义务 · 「市、县级市（区）、镇（街道）承担河长制具体工作的工作机构，负责做好组织、协调、分办、督办工作，具体履行下列职责：」
-/
def check_9009cfd5370c_38 := review .obligation 6
theorem rule_9009cfd5370c_38 (xs : List Item) :
    check_9009cfd5370c_38 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_9009cfd5370c_38 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_9009cfd5370c_38 (List.replicate 6 .yes) = .clear := by decide
example : check_9009cfd5370c_38 (List.replicate 6 .unknown) = .pending := by decide
example : check_9009cfd5370c_38 (List.replicate 5 .no) = .wrongCount := by decide

/- 《常州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
原文
第二条　本市行政区域内生活垃圾的分类投放、分类收集、分类运输、分类处理、源头减量及其相关监督管理等活动，适用本条例。
本条例所称生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物。
地域和事项 · 「本市行政区域内生活垃圾的分类投放、分类收集、分类运输、分类处理、源头减量及其相关监督管理等活动，适用本条例。」
-/
def domain_677d81819e91_2 : Domain := ⟨"江苏省", "常州市", "生活垃圾的分类投放、分类收集、分类运输、分类处理、源头减量及其相关监督管理等活动", false⟩
def check_677d81819e91_2 := route domain_677d81819e91_2
theorem rule_677d81819e91_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_677d81819e91_2 p c fact other = .included ↔ territory domain_677d81819e91_2 p c ∧
    fact domain_677d81819e91_2.subject = .yes ∧ (domain_677d81819e91_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_677d81819e91_2 p c fact other
example : check_677d81819e91_2 "江苏省" "常州市" (fun _ => .yes) .no = .included := by decide
example : check_677d81819e91_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_677d81819e91_2 "江苏省" "常州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《常州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08
原文
第二条　本市行政区域内电梯生产（含制造、安装、改造、修理）、使用、维护保养、检验检测、应急处置及其监督管理等活动，适用本条例。
本条例所称电梯包括乘客电梯、载货电梯、自动扶梯和自动人行道等，具体范围按照国家规定的特种设备目录确定。
个人或者单个家庭自用电梯改作公共使用的，按照本条例执行。
地域和事项 · 「本市行政区域内电梯生产（含制造、安装、改造、修理）、使用、维护保养、检验检测、应急处置及其监督管理等活动，适用本条例。」
-/
def domain_31a59af7b458_2 : Domain := ⟨"江苏省", "常州市", "电梯生产（含制造、安装、改造、修理）、使用、维护保养、检验检测、应急处置及其监督管理等活动", false⟩
def check_31a59af7b458_2 := route domain_31a59af7b458_2
theorem rule_31a59af7b458_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_31a59af7b458_2 p c fact other = .included ↔ territory domain_31a59af7b458_2 p c ∧
    fact domain_31a59af7b458_2.subject = .yes ∧ (domain_31a59af7b458_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_31a59af7b458_2 p c fact other
example : check_31a59af7b458_2 "江苏省" "常州市" (fun _ => .yes) .no = .included := by decide
example : check_31a59af7b458_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_31a59af7b458_2 "江苏省" "常州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《常州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08
原文
第二十六条　电梯有下列情形之一的，电梯使用单位应当委托电梯检验检测机构或者电梯制造单位进行安全评估，并根据评估结论作出相应处理，消除安全隐患：
（一）因电梯故障导致人员伤亡的；
（二）遭遇严重水浸或者火灾、雷击、地震等灾害影响的；
（三）故障频率高，使用单位认为需要进行安全评估的。
电梯使用单位应当在电梯显著位置公布安全评估结论。
电梯需要移装的，电梯使用单位应当委托电梯检验检测机构或者电梯制造单位进行安全评估。
电梯安全评估单位应当按照规定开展安全评估活动，对评估结论的真实性、公正性负责，并及时将评估结论报电梯所在地特种设备安全监督管理部门。
列举情形之一 · 「电梯有下列情形之一的，电梯使用单位应当委托电梯检验检测机构或者电梯制造单位进行安全评估，并根据评估结论作出相应处理，消除安全隐患：」
-/
def check_31a59af7b458_26 := review .alternative 3
theorem rule_31a59af7b458_26 (xs : List Item) :
    check_31a59af7b458_26 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_31a59af7b458_26 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_31a59af7b458_26 (List.replicate 3 .no) = .clear := by decide
example : check_31a59af7b458_26 (List.replicate 3 .unknown) = .pending := by decide
example : check_31a59af7b458_26 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《常州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08
原文
第二十九条　乘用人应当文明有序乘用电梯，遵守电梯安全使用说明和安全注意事项的要求，服从相关工作人员的管理，不得实施下列行为：
（一）乘用明示处于非安全状态的电梯；
（二）乘用超过额定载荷的电梯；
（三）采用非正常手段开启电梯层门、轿厢门；
（四）破坏电梯标志、标识、报警装置或者电梯零部件；
（五）在电梯内嬉戏、打闹、蹦跳，或者在运行的自动扶梯、自动人行道逆行和在其出入口滞留；
（六）其他危及人身安全或者影响电梯安全运行的行为。
学龄前儿童应当在看护人陪同下乘用电梯。看护人应当保障被看护人安全，并教育引导被看护人文明使用电梯。
分项禁止 · 「乘用人应当文明有序乘用电梯，遵守电梯安全使用说明和安全注意事项的要求，服从相关工作人员的管理，不得实施下列行为：」
-/
def check_31a59af7b458_29 := review .prohibition 6
theorem rule_31a59af7b458_29 (xs : List Item) :
    check_31a59af7b458_29 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_31a59af7b458_29 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_31a59af7b458_29 (List.replicate 6 .no) = .clear := by decide
example : check_31a59af7b458_29 (List.replicate 6 .unknown) = .pending := by decide
example : check_31a59af7b458_29 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《常州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08
原文
第四十五条　镇人民政府、街道办事处、园区管理机构应当履行下列职责：
（一）落实电梯使用单位，协调筹措电梯日常运行、维护保养、修理、改造、更新和加装等费用；
（二）协助有关部门处理涉及电梯安全问题的投诉和纠纷；
（三）法律、法规规定的其他职责。
分项义务 · 「镇人民政府、街道办事处、园区管理机构应当履行下列职责：」
-/
def check_31a59af7b458_45 := review .obligation 3
theorem rule_31a59af7b458_45 (xs : List Item) :
    check_31a59af7b458_45 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_31a59af7b458_45 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_31a59af7b458_45 (List.replicate 3 .yes) = .clear := by decide
example : check_31a59af7b458_45 (List.replicate 3 .unknown) = .pending := by decide
example : check_31a59af7b458_45 (List.replicate 2 .no) = .wrongCount := by decide

/- 《常州市租赁厂房安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c40e3b971394
原文
第二条　本市行政区域内租赁厂房安全管理，适用本规定。
本规定所称租赁厂房，是指租赁用于工业生产经营的工业建筑。
地域和事项 · 「本市行政区域内租赁厂房安全管理，适用本规定。」
-/
def domain_ea3d823dac28_2 : Domain := ⟨"江苏省", "常州市", "租赁厂房安全管理", false⟩
def check_ea3d823dac28_2 := route domain_ea3d823dac28_2
theorem rule_ea3d823dac28_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ea3d823dac28_2 p c fact other = .included ↔ territory domain_ea3d823dac28_2 p c ∧
    fact domain_ea3d823dac28_2.subject = .yes ∧ (domain_ea3d823dac28_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ea3d823dac28_2 p c fact other
example : check_ea3d823dac28_2 "江苏省" "常州市" (fun _ => .yes) .no = .included := by decide
example : check_ea3d823dac28_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ea3d823dac28_2 "江苏省" "常州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《常州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272
原文
第二条　本市行政区域内轨道交通的规划、建设、运营、综合开发以及相关监督管理活动，适用本条例。
本条例所称轨道交通，是指地铁、轻轨等城市轨道公共客运系统。
地域和事项 · 「本市行政区域内轨道交通的规划、建设、运营、综合开发以及相关监督管理活动，适用本条例。」
-/
def domain_29712bb6cde3_2 : Domain := ⟨"江苏省", "常州市", "轨道交通的规划、建设、运营、综合开发以及相关监督管理活动", false⟩
def check_29712bb6cde3_2 := route domain_29712bb6cde3_2
theorem rule_29712bb6cde3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_29712bb6cde3_2 p c fact other = .included ↔ territory domain_29712bb6cde3_2 p c ∧
    fact domain_29712bb6cde3_2.subject = .yes ∧ (domain_29712bb6cde3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_29712bb6cde3_2 p c fact other
example : check_29712bb6cde3_2 "江苏省" "常州市" (fun _ => .yes) .no = .included := by decide
example : check_29712bb6cde3_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_29712bb6cde3_2 "江苏省" "常州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文
第十七条　机动车在道路上停车，应当遵守下列规定：
（一）在道路停车泊位内按照顺行方向或者停车泊位标示的方向入位停车，车身不得超出停车泊位，不得超过规定时间使用；
（二）遇有停车场或者道路停车泊位已满，无法进入时，除公安机关交通管理部门划定的临时等候区外，占用道路等候不得妨碍其他车辆和行人通行；
（三）不得非法占用残疾人车辆、新能源分时租赁汽车等专用道路停车泊位。
大型客运车辆、中型以上货运车辆和危险品运输车辆应当在指定的停车场（库）内停放，不得占用道路停放。
分项义务 · 「机动车在道路上停车，应当遵守下列规定：」
-/
def check_924585373bff_17 := review .obligation 3
theorem rule_924585373bff_17 (xs : List Item) :
    check_924585373bff_17 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_924585373bff_17 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_924585373bff_17 (List.replicate 3 .yes) = .clear := by decide
example : check_924585373bff_17 (List.replicate 3 .unknown) = .pending := by decide
example : check_924585373bff_17 (List.replicate 2 .no) = .wrongCount := by decide

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文
第二十一条　驾驶机动车上道路行驶，应当遵守下列规定：
（一）机动车号牌、临时行驶车号牌应当悬挂或者粘贴在规定的位置；
（二）禁止遮挡、涂描、倒置、折叠、重叠机动车号牌等妨碍识别机动车号牌的行为；
（三）载客汽车车厢内不得放置超过椅背高度遮挡车窗影响安全驾驶的物品；
（四）在机动车前后挡风玻璃上粘贴、悬挂物品不得妨碍驾驶视线；
（五）不得在机动车外车身放置、粘贴个性化玩偶等影响交通安全的物品；
（六）机动车喷涂、粘贴标识或者车身广告不得影响安全驾驶；
（七）不得拆除机动车消音装置；
（八）法律、法规的其他规定。
分项义务 · 「驾驶机动车上道路行驶，应当遵守下列规定：」
-/
def check_924585373bff_21 := review .obligation 8
theorem rule_924585373bff_21 (xs : List Item) :
    check_924585373bff_21 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_924585373bff_21 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_924585373bff_21 (List.replicate 8 .yes) = .clear := by decide
example : check_924585373bff_21 (List.replicate 8 .unknown) = .pending := by decide
example : check_924585373bff_21 (List.replicate 7 .no) = .wrongCount := by decide

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文
第二十七条　道路运输经营者应当建立、落实道路交通安全管理责任制，保障安全管理专项资金，并履行下列职责：
（一）明确道路交通运输安全管理主要负责人和安全管理人员；
（二）制定车辆和驾驶人安全管理制度，定期查验驾驶人驾驶资格和车辆投保情况；
（三）对驾驶人进行道路交通安全和文明驾驶宣传教育及培训；
（四）对车辆运行情况进行监管，发现超速、超载、超限、超员、疲劳驾驶等影响道路交通安全情形的，应当及时提醒纠正；
（五）督促驾驶人及时处理道路交通违法行为；
（六）及时检验、报废车辆，确保车辆安全性能良好；
（七）及时排查和消除各类交通安全隐患，及时报告并协助处理道路交通事故。
分项义务 · 「道路运输经营者应当建立、落实道路交通安全管理责任制，保障安全管理专项资金，并履行下列职责：」
-/
def check_924585373bff_27 := review .obligation 7
theorem rule_924585373bff_27 (xs : List Item) :
    check_924585373bff_27 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_924585373bff_27 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_924585373bff_27 (List.replicate 7 .yes) = .clear := by decide
example : check_924585373bff_27 (List.replicate 7 .unknown) = .pending := by decide
example : check_924585373bff_27 (List.replicate 6 .no) = .wrongCount := by decide

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文
第三十二条　在道路上驾驶非机动车，应当遵守下列规定：
（一）在非机动车道内行驶，没有非机动车道的靠车行道右侧行驶；
（二）行经人行横道、公交站台时，应当减速慢行，注意避让；
（三）在夜间或者雾、霾、雨、雪等低能见度情况下，设有照明灯的应当开启照明灯；
（四）不得逆向行驶，横过机动车道时应当下车推行；
（五）通过有交通信号灯控制的交叉路口，遇停止信号时，不得越线停车；
（六）不得有持移动电话拨打接听、查看发送信息或者浏览电子设备等妨碍安全驾驶的行为；
（七）不得违反规定载人载物；
（八）不得驾驶不符合安全技术标准的非机动车；
（九）设有转向灯的，转弯时应当开启转向灯；
（十）进入环形路口时，应当减速慢行、按照交通信号指示方向行驶，让已在路口内的车辆优先通行；
（十一）不得进入高速公路、城市快速路行驶；
（十二）法律、法规的其他规定。
分项义务 · 「在道路上驾驶非机动车，应当遵守下列规定：」
-/
def check_924585373bff_32 := review .obligation 12
theorem rule_924585373bff_32 (xs : List Item) :
    check_924585373bff_32 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_924585373bff_32 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_924585373bff_32 (List.replicate 12 .yes) = .clear := by decide
example : check_924585373bff_32 (List.replicate 12 .unknown) = .pending := by decide
example : check_924585373bff_32 (List.replicate 11 .no) = .wrongCount := by decide

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文
第三十三条　行人应当遵守下列规定：
（一）通过路口或者横过道路时，不得持移动电话查看发送信息或者浏览电子设备；
（二）不得钻爬、跨越、倚坐道路隔离设施；
（三）不得在机动车道内停留、追逐、拉客、乞讨、兜售物品、散发物品；
（四）不得扒车、追车、强行拦车、抛物击车；
（五）不得在道路上使用滑板（车）、电动平衡车、旱冰鞋等滑行工具；
（六）不得进入高速公路、城市快速路；
（七）法律、法规的其他规定。
分项义务 · 「行人应当遵守下列规定：」
-/
def check_924585373bff_33 := review .obligation 7
theorem rule_924585373bff_33 (xs : List Item) :
    check_924585373bff_33 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_924585373bff_33 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_924585373bff_33 (List.replicate 7 .yes) = .clear := by decide
example : check_924585373bff_33 (List.replicate 7 .unknown) = .pending := by decide
example : check_924585373bff_33 (List.replicate 6 .no) = .wrongCount := by decide

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文
第三十四条　乘车人应当遵守下列规定：
（一）不得有辱骂、殴打正在驾驶公共交通工具的驾驶员或者抢夺其方向盘等妨碍安全驾驶的行为；
（二）乘坐公共交通工具应当在站（点）或者指定地点候车，依次上下车；
（三）不得违反规定携带限制、禁止携带的物品乘坐公共交通工具；
（四）不得有干扰驾驶人安全驾驶的行为；
（五）乘坐汽车时，不得将身体或者携带的物品伸出车外或者超出车身范围，不得向车外抛撒物品；
（六）下车后需要横过道路的，应当等待机动车驶离后安全通过；
（七）法律、法规的其他规定。
分项义务 · 「乘车人应当遵守下列规定：」
-/
def check_924585373bff_34 := review .obligation 7
theorem rule_924585373bff_34 (xs : List Item) :
    check_924585373bff_34 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_924585373bff_34 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_924585373bff_34 (List.replicate 7 .yes) = .clear := by decide
example : check_924585373bff_34 (List.replicate 7 .unknown) = .pending := by decide
example : check_924585373bff_34 (List.replicate 6 .no) = .wrongCount := by decide

/- 《常州市锡剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56c146132fbb
原文
第二条　本市行政区域内锡剧的保护、传承以及相关工作，适用本条例。
地域和事项 · 「本市行政区域内锡剧的保护、传承以及相关工作，适用本条例。」
-/
def domain_ed37d0668b9d_2 : Domain := ⟨"江苏省", "常州市", "锡剧的保护、传承以及相关工作", false⟩
def check_ed37d0668b9d_2 := route domain_ed37d0668b9d_2
theorem rule_ed37d0668b9d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ed37d0668b9d_2 p c fact other = .included ↔ territory domain_ed37d0668b9d_2 p c ∧
    fact domain_ed37d0668b9d_2.subject = .yes ∧ (domain_ed37d0668b9d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ed37d0668b9d_2 p c fact other
example : check_ed37d0668b9d_2 "江苏省" "常州市" (fun _ => .yes) .no = .included := by decide
example : check_ed37d0668b9d_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ed37d0668b9d_2 "江苏省" "常州市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
