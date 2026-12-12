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

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文
第二条　本市行政区域内优化营商环境工作，适用本条例。
地域和事项 · 「本市行政区域内优化营商环境工作，适用本条例。」
-/
def domain_b18b82cdcd80_2 : Domain := ⟨"江苏省", "泰州市", "优化营商环境工作", false⟩
def check_b18b82cdcd80_2 := route domain_b18b82cdcd80_2
theorem rule_b18b82cdcd80_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b18b82cdcd80_2 p c fact other = .included ↔ territory domain_b18b82cdcd80_2 p c ∧
    fact domain_b18b82cdcd80_2.subject = .yes ∧ (domain_b18b82cdcd80_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b18b82cdcd80_2 p c fact other
example : check_b18b82cdcd80_2 "江苏省" "泰州市" (fun _ => .yes) .no = .included := by decide
example : check_b18b82cdcd80_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b18b82cdcd80_2 "江苏省" "泰州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文
第二条　本市行政区域内的住宅物业管理活动及其监督管理，适用本条例。
本条例所称住宅物业管理，是指住宅物业、住宅小区内的非住宅物业和与住宅楼结构相连的非住宅物业的业主，通过选聘物业服务人或者自行对住宅物业管理区域内的建筑物、构筑物及其配套的设施设备和相关场地进行维修、养护、管理，维护基本秩序和环境卫生的活动。
本条例所称物业服务人包括物业服务企业和其他管理人。
地域和事项 · 「本市行政区域内的住宅物业管理活动及其监督管理，适用本条例。」
-/
def domain_c919c7221288_2 : Domain := ⟨"江苏省", "泰州市", "的住宅物业管理活动及其监督管理", false⟩
def check_c919c7221288_2 := route domain_c919c7221288_2
theorem rule_c919c7221288_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c919c7221288_2 p c fact other = .included ↔ territory domain_c919c7221288_2 p c ∧
    fact domain_c919c7221288_2.subject = .yes ∧ (domain_c919c7221288_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c919c7221288_2 p c fact other
example : check_c919c7221288_2 "江苏省" "泰州市" (fun _ => .yes) .no = .included := by decide
example : check_c919c7221288_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c919c7221288_2 "江苏省" "泰州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文
第十七条　业主委员会执行业主大会的决定事项，履行下列职责：
（一）召集业主大会会议，报告住宅物业管理的实施情况；
（二）代表业主与业主大会选聘的物业服务人签订物业服务合同；
（三）及时了解业主、物业使用人的意见和建议，监督和协助物业服务人履行物业服务合同；
（四）监督管理规约的实施；
（五）督促业主按照约定支付物业费；
（六）组织和监督住宅专项维修资金的筹集、使用；
（七）监督物业服务人对业主共有部分的经营和收益收支情况；
（八）协调处理住宅物业管理活动中的矛盾纠纷；
（九）业主大会赋予的其他职责。
业主委员会应当按照业主大会议事规则和业主大会决定召开会议。业主委员会应当在会议召开前，将会议议题告知村民委员会、居民委员会，听取村民委员会、居民委员会的意见和建议。村民委员会、居民委员会可以根据情况派员参加。
分项义务 · 「业主委员会执行业主大会的决定事项，履行下列职责：」
-/
def check_c919c7221288_17 := review .obligation 9
theorem rule_c919c7221288_17 (xs : List Item) :
    check_c919c7221288_17 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_c919c7221288_17 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_c919c7221288_17 (List.replicate 9 .yes) = .clear := by decide
example : check_c919c7221288_17 (List.replicate 9 .unknown) = .pending := by decide
example : check_c919c7221288_17 (List.replicate 8 .no) = .wrongCount := by decide

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文
第十八条　业主委员会成员不得有下列行为：
（一）阻挠业主大会行使职权，拒绝执行业主大会决定，或者怠于履行职责；
（二）违反规定使用业主委员会印章；
（三）转移、隐匿、篡改、毁弃有关文件、资料，或者拒绝、拖延提供业主有权查询的文件、资料；
（四）未经业主大会决定，擅自与物业服务人签订或者解除物业服务合同；
（五）骗取、挪用、侵占住宅专项维修资金或者公共收益等业主共有财产；
（六）索取、收受房屋建设、物业服务、维修保养等单位或者有利害关系的业主提供的财物或者其他利益；
（七）利用职务之便为自己或者他人在物业费支付、汽车停放等方面谋取不当利益；
（八）损坏房屋承重结构、违法搭建、破坏房屋外观、擅自改变房屋使用性质、违法出租房屋；
（九）打击报复、诽谤、陷害有关投诉人、举报人；
（十）其他侵害业主合法权益的行为。
业主委员会成员有前款行为之一的，业主大会可以按照议事规则予以罢免，并在住宅物业管理区域内显著位置公告。住宅物业所在地县级市（区）住宅物业管理主管部门、村民委员会、居民委员会应当给予指导和协助。
分项禁止 · 「业主委员会成员不得有下列行为：」
-/
def check_c919c7221288_18 := review .prohibition 10
theorem rule_c919c7221288_18 (xs : List Item) :
    check_c919c7221288_18 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_c919c7221288_18 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_c919c7221288_18 (List.replicate 10 .no) = .clear := by decide
example : check_c919c7221288_18 (List.replicate 10 .unknown) = .pending := by decide
example : check_c919c7221288_18 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《泰州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018585396669132e
原文
第二条　本市行政区域内全民健身场地设施的规划、建设、使用、管理、维护，全民健身活动的开展、服务和保障，适用本条例。
本条例所称全民健身场地设施，是指用于全民健身活动的建筑物、构筑物、场地和设备，包括公共体育场地设施、学校体育场地设施、居民住宅区体育场地设施、经营性体育场地设施，以及国家机关、企业事业单位和其他组织内部的体育场地设施。
地域和事项 · 「本市行政区域内全民健身场地设施的规划、建设、使用、管理、维护，全民健身活动的开展、服务和保障，适用本条例。」
-/
def domain_213cdfb1590b_2 : Domain := ⟨"江苏省", "泰州市", "全民健身场地设施的规划、建设、使用、管理、维护，全民健身活动的开展、服务和保障", false⟩
def check_213cdfb1590b_2 := route domain_213cdfb1590b_2
theorem rule_213cdfb1590b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_213cdfb1590b_2 p c fact other = .included ↔ territory domain_213cdfb1590b_2 p c ∧
    fact domain_213cdfb1590b_2.subject = .yes ∧ (domain_213cdfb1590b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_213cdfb1590b_2 p c fact other
example : check_213cdfb1590b_2 "江苏省" "泰州市" (fun _ => .yes) .no = .included := by decide
example : check_213cdfb1590b_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_213cdfb1590b_2 "江苏省" "泰州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《泰州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018585396669132e
原文
第二十三条　全民健身场地设施管理维护单位应当履行下列职责：
（一）建立健全安全管理制度和服务规范；
（二）公示服务项目、开放时间、收费标准和联系方式等事项；
（三）在设施醒目位置标明使用方法、注意事项以及安全警示标志；
（四）使用符合国家标准的设施，并定期进行检查、维护，保证设施的安全完好和正常使用，对超过国家标准规定的安全使用寿命期的全民健身设施予以报废拆除；
（五）向未成年人开放的设施，采取必要的安全防护措施；
（六）按照国家标准配备安全防护人员和监控设备；
（七）其他依法应当履行的职责。
分项义务 · 「全民健身场地设施管理维护单位应当履行下列职责：」
-/
def check_213cdfb1590b_23 := review .obligation 7
theorem rule_213cdfb1590b_23 (xs : List Item) :
    check_213cdfb1590b_23 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_213cdfb1590b_23 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_213cdfb1590b_23 (List.replicate 7 .yes) = .clear := by decide
example : check_213cdfb1590b_23 (List.replicate 7 .unknown) = .pending := by decide
example : check_213cdfb1590b_23 (List.replicate 6 .no) = .wrongCount := by decide

/- 《泰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412
原文
第二条　本市行政区域内养老服务以及相关扶持保障、监督管理等活动，适用本条例。
本条例所称养老服务，是指在家庭成员以及其他赡养人、扶养人承担赡养、扶养义务的基础上，由政府和社会为老年人提供的生活照料、康复护理、健康管理、文化娱乐、精神慰藉、紧急救援、安宁疗护等服务。
地域和事项 · 「本市行政区域内养老服务以及相关扶持保障、监督管理等活动，适用本条例。」
-/
def domain_7ba8c41acfe3_2 : Domain := ⟨"江苏省", "泰州市", "养老服务以及相关扶持保障、监督管理等活动", false⟩
def check_7ba8c41acfe3_2 := route domain_7ba8c41acfe3_2
theorem rule_7ba8c41acfe3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7ba8c41acfe3_2 p c fact other = .included ↔ territory domain_7ba8c41acfe3_2 p c ∧
    fact domain_7ba8c41acfe3_2.subject = .yes ∧ (domain_7ba8c41acfe3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7ba8c41acfe3_2 p c fact other
example : check_7ba8c41acfe3_2 "江苏省" "泰州市" (fun _ => .yes) .no = .included := by decide
example : check_7ba8c41acfe3_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7ba8c41acfe3_2 "江苏省" "泰州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《泰州市城市快速路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc561d3aa3a5b
原文
第二条　本市行政区域内城市快速路的养护、维修、路政管理和交通安全管理，适用本条例。
地域和事项 · 「本市行政区域内城市快速路的养护、维修、路政管理和交通安全管理，适用本条例。」
-/
def domain_1dec30e61c4c_2 : Domain := ⟨"江苏省", "泰州市", "城市快速路的养护、维修、路政管理和交通安全管理", false⟩
def check_1dec30e61c4c_2 := route domain_1dec30e61c4c_2
theorem rule_1dec30e61c4c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1dec30e61c4c_2 p c fact other = .included ↔ territory domain_1dec30e61c4c_2 p c ∧
    fact domain_1dec30e61c4c_2.subject = .yes ∧ (domain_1dec30e61c4c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1dec30e61c4c_2 p c fact other
example : check_1dec30e61c4c_2 "江苏省" "泰州市" (fun _ => .yes) .no = .included := by decide
example : check_1dec30e61c4c_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1dec30e61c4c_2 "江苏省" "泰州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《泰州市城市快速路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc561d3aa3a5b
原文
第九条　机动车在城市快速路通行时，不得有下列行为：
（一）停车（遇障碍、发生故障等必须停车的情况除外）、倒车、逆行或者掉头；
（二）在匝道、加速车道或者减速车道上超车；
（三）骑、轧车行道分界线；
（四）学习驾驶机动车；
（五）试车；
（六）上下人员、装卸货物；
（七）违反道路交通安全法律、法规其他道路通行规定的行为。
车辆因遇故障需要停车检修的，应当提前开启右转向灯驶离城市快速路。确因故障不能行驶的，应当按照规定设置警告标志，做好安全防护措施。故障无法及时排除的，应当向公安机关交通管理部门报告。
分项禁止 · 「机动车在城市快速路通行时，不得有下列行为：」
-/
def check_1dec30e61c4c_9 := review .prohibition 7
theorem rule_1dec30e61c4c_9 (xs : List Item) :
    check_1dec30e61c4c_9 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_1dec30e61c4c_9 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_1dec30e61c4c_9 (List.replicate 7 .no) = .clear := by decide
example : check_1dec30e61c4c_9 (List.replicate 7 .unknown) = .pending := by decide
example : check_1dec30e61c4c_9 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《泰州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce81320e79
原文
第二条　本市行政区域内合法建造并投入使用房屋的安全管理，适用本条例。
本条例所称房屋安全管理，包括房屋使用安全管理、房屋安全鉴定管理、危险房屋防治管理、房屋安全应急管理、房屋白蚁防治管理等活动。
房屋的消防安全，电梯、燃气、供电、供水等专业设施设备的使用安全管理，军队、宗教以及文物保护单位的房屋安全管理，依照有关法律、法规的规定执行。
地域和事项 · 「本市行政区域内合法建造并投入使用房屋的安全管理，适用本条例。」
-/
def domain_37e02e8eeca7_2 : Domain := ⟨"江苏省", "泰州市", "合法建造并投入使用房屋的安全管理", false⟩
def check_37e02e8eeca7_2 := route domain_37e02e8eeca7_2
theorem rule_37e02e8eeca7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_37e02e8eeca7_2 p c fact other = .included ↔ territory domain_37e02e8eeca7_2 p c ∧
    fact domain_37e02e8eeca7_2.subject = .yes ∧ (domain_37e02e8eeca7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_37e02e8eeca7_2 p c fact other
example : check_37e02e8eeca7_2 "江苏省" "泰州市" (fun _ => .yes) .no = .included := by decide
example : check_37e02e8eeca7_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_37e02e8eeca7_2 "江苏省" "泰州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《泰州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce81320e79
原文
第十七条　有下列情形之一的，应当进行房屋安全鉴定：
（一）房屋遭受自然灾害，出现异常后仍需继续使用的；
（二）房屋遭受人为损坏或者爆炸、火灾等事故，出现异常后仍需继续使用的；
（三）房屋达到设计使用年限仍需继续使用的；
（四）房屋承重构件出现结构裂缝、变形、腐蚀等结构损伤的；
（五）房屋出现地基不均匀沉降，导致房屋倾斜或者承重结构受损的；
（六）其他可能影响房屋安全需要进行鉴定的情形。
房屋达到设计使用年限仍需继续使用的，应当在达到设计使用年限当年进行房屋安全鉴定，此后至少每五年进行一次房屋安全鉴定。
学校、幼儿园、医院、体育场馆、车站、商场、宾馆、饭店、集贸市场、旅游景区、公共娱乐场所等人员密集场所的房屋，房屋安全责任人应当在房屋达到设计使用年限三分之二的当年进行房屋安全鉴定。
建筑幕墙自竣工验收交付使用后，应当每十年进行一次安全鉴定，达到设计使用年限仍需继续使用的，应当每年进行一次安全鉴定。
列举情形之一 · 「有下列情形之一的，应当进行房屋安全鉴定：」
-/
def check_37e02e8eeca7_17 := review .alternative 6
theorem rule_37e02e8eeca7_17 (xs : List Item) :
    check_37e02e8eeca7_17 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_37e02e8eeca7_17 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_37e02e8eeca7_17 (List.replicate 6 .no) = .clear := by decide
example : check_37e02e8eeca7_17 (List.replicate 6 .unknown) = .pending := by decide
example : check_37e02e8eeca7_17 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《泰州市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566
原文
第二条　本市行政区域内文明行为规范与倡导工作，适用本条例。
本条例所称文明行为，是指遵守宪法和法律、法规规定，践行社会主义核心价值观，符合社会主义道德要求，维护公序良俗、引领社会风尚、推动社会文明进步的行为。
地域和事项 · 「本市行政区域内文明行为规范与倡导工作，适用本条例。」
-/
def domain_d81e3b84bb66_2 : Domain := ⟨"江苏省", "泰州市", "文明行为规范与倡导工作", false⟩
def check_d81e3b84bb66_2 := route domain_d81e3b84bb66_2
theorem rule_d81e3b84bb66_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d81e3b84bb66_2 p c fact other = .included ↔ territory domain_d81e3b84bb66_2 p c ∧
    fact domain_d81e3b84bb66_2.subject = .yes ∧ (domain_d81e3b84bb66_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d81e3b84bb66_2 p c fact other
example : check_d81e3b84bb66_2 "江苏省" "泰州市" (fun _ => .yes) .no = .included := by decide
example : check_d81e3b84bb66_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d81e3b84bb66_2 "江苏省" "泰州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《泰州市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566
原文
第十二条　公民应当爱护公共环境卫生，不得从事下列行为：
（一）随地吐痰、便溺；
（二）乱丢瓜皮果核、纸屑、烟头、口香糖、饮料罐、塑料袋等废弃物；
（三）乱倒垃圾、污水、粪便等废弃物，乱弃动物尸体；
（四）乱丢废电池、荧光灯管、电子显示屏等有毒有害废弃物；
（五）在树木、地面、建筑物、构筑物或者其他设施上刻画、涂写；
（六）损坏环境卫生设施及其附属设施，随意占用、迁移环境卫生设施或者改变其用途，擅自关闭、闲置或者拆除环境卫生设施；
（七）在公共场所散发广告、传单；
（八）在市、县级市人民政府禁止的时段和区域内燃放烟花爆竹；
（九）法律、法规规定的其他影响公共环境卫生的行为。
分项禁止 · 「公民应当爱护公共环境卫生，不得从事下列行为：」
-/
def check_d81e3b84bb66_12 := review .prohibition 9
theorem rule_d81e3b84bb66_12 (xs : List Item) :
    check_d81e3b84bb66_12 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_d81e3b84bb66_12 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_d81e3b84bb66_12 (List.replicate 9 .no) = .clear := by decide
example : check_d81e3b84bb66_12 (List.replicate 9 .unknown) = .pending := by decide
example : check_d81e3b84bb66_12 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《泰州市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566
原文
第十四条　公民应当文明出行，不得从事下列行为：
（一）驾驶车辆时，拨打、接听、手持电话或者浏览电子设备；
（二）车辆停放占用人行道、盲道和消防、医疗救急等公共通道，或者妨碍其他车辆和行人通行；
（三）驾驶、乘坐车辆时，向车外抛洒物品；
（四）在公共交通工具行驶过程中，抢控方向盘、变速杆等驾驶操纵装置，辱骂、拉拽、殴打驾驶人员，或者实施其他妨害安全驾驶的行为；
（五）跨越、穿越、倚坐道路隔离设施；
（六）在机动车道、非机动车道上停留、乞讨、兜售物品、散发宣传品等；
（七）法律、法规规定的其他影响交通安全的行为。
分项禁止 · 「公民应当文明出行，不得从事下列行为：」
-/
def check_d81e3b84bb66_14 := review .prohibition 7
theorem rule_d81e3b84bb66_14 (xs : List Item) :
    check_d81e3b84bb66_14 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_d81e3b84bb66_14 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_d81e3b84bb66_14 (List.replicate 7 .no) = .clear := by decide
example : check_d81e3b84bb66_14 (List.replicate 7 .unknown) = .pending := by decide
example : check_d81e3b84bb66_14 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《泰州市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566
原文
第十五条　公民应当维护公共区域文明，不得从事下列行为：
（一）擅自占用或者损坏公用部位、公用设施设备；
（二）擅自在街道两侧和公共场地堆放物料，搭建建筑物、构筑物或者其他设施；
（三）在道路以及其他公共场地的护栏、电线杆、树木、绿篱等处晾晒衣物或者吊挂物品；
（四）在建筑物、构筑物外悬挂、摆放影响市容或者可能危害公共安全的物品；
（五）从建筑物、构筑物或者其他设施向外抛掷物品；
（六）在住宅小区内饲养畜禽，破坏绿化，扒翻种植；
（七）在住宅小区内或者周边和广场、公园等公共场所开展露天演唱、广场舞等活动，制造噪声影响他人正常工作、生活；
（八）进行房屋装饰装修影响他人正常工作、生活；
（九）法律、法规规定的其他破坏公共区域环境和秩序的行为。
分项禁止 · 「公民应当维护公共区域文明，不得从事下列行为：」
-/
def check_d81e3b84bb66_15 := review .prohibition 9
theorem rule_d81e3b84bb66_15 (xs : List Item) :
    check_d81e3b84bb66_15 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_d81e3b84bb66_15 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_d81e3b84bb66_15 (List.replicate 9 .no) = .clear := by decide
example : check_d81e3b84bb66_15 (List.replicate 9 .unknown) = .pending := by decide
example : check_d81e3b84bb66_15 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《泰州市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703ccd492855b8
原文
第二条　本市行政区域内标准的制定、实施及其监督管理等活动，适用本条例。
地域和事项 · 「本市行政区域内标准的制定、实施及其监督管理等活动，适用本条例。」
-/
def domain_8b345bf64c37_2 : Domain := ⟨"江苏省", "泰州市", "标准的制定、实施及其监督管理等活动", false⟩
def check_8b345bf64c37_2 := route domain_8b345bf64c37_2
theorem rule_8b345bf64c37_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8b345bf64c37_2 p c fact other = .included ↔ territory domain_8b345bf64c37_2 p c ∧
    fact domain_8b345bf64c37_2.subject = .yes ∧ (domain_8b345bf64c37_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8b345bf64c37_2 p c fact other
example : check_8b345bf64c37_2 "江苏省" "泰州市" (fun _ => .yes) .no = .included := by decide
example : check_8b345bf64c37_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8b345bf64c37_2 "江苏省" "泰州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《泰州市水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf52ff0f39
原文
第二条　本市行政区域内的江、河、湖、荡、湿地等各类地表水体、地下水体和水工程及其管理范围的水环境保护，适用本条例。
地域和事项 · 「本市行政区域内的江、河、湖、荡、湿地等各类地表水体、地下水体和水工程及其管理范围的水环境保护，适用本条例。」
-/
def domain_91529792f64c_2 : Domain := ⟨"江苏省", "泰州市", "的江、河、湖、荡、湿地等各类地表水体、地下水体和水工程及其管理范围的水环境保护", false⟩
def check_91529792f64c_2 := route domain_91529792f64c_2
theorem rule_91529792f64c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_91529792f64c_2 p c fact other = .included ↔ territory domain_91529792f64c_2 p c ∧
    fact domain_91529792f64c_2.subject = .yes ∧ (domain_91529792f64c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_91529792f64c_2 p c fact other
example : check_91529792f64c_2 "江苏省" "泰州市" (fun _ => .yes) .no = .included := by decide
example : check_91529792f64c_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_91529792f64c_2 "江苏省" "泰州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《泰州市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc62c90fa3c26
原文
第二条　本市行政区域内实施河长制工作，适用本条例。
地域和事项 · 「本市行政区域内实施河长制工作，适用本条例。」
-/
def domain_4aee7ae41467_2 : Domain := ⟨"江苏省", "泰州市", "实施河长制工作", false⟩
def check_4aee7ae41467_2 := route domain_4aee7ae41467_2
theorem rule_4aee7ae41467_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4aee7ae41467_2 p c fact other = .included ↔ territory domain_4aee7ae41467_2 p c ∧
    fact domain_4aee7ae41467_2.subject = .yes ∧ (domain_4aee7ae41467_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4aee7ae41467_2 p c fact other
example : check_4aee7ae41467_2 "江苏省" "泰州市" (fun _ => .yes) .no = .included := by decide
example : check_4aee7ae41467_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4aee7ae41467_2 "江苏省" "泰州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《泰州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb3df3b8439f
原文
第二条　本市行政区域内的火灾预防、扑救和应急救援等消防工作，适用本条例。
地域和事项 · 「本市行政区域内的火灾预防、扑救和应急救援等消防工作，适用本条例。」
-/
def domain_4aaa91f4290a_2 : Domain := ⟨"江苏省", "泰州市", "的火灾预防、扑救和应急救援等消防工作", false⟩
def check_4aaa91f4290a_2 := route domain_4aaa91f4290a_2
theorem rule_4aaa91f4290a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4aaa91f4290a_2 p c fact other = .included ↔ territory domain_4aaa91f4290a_2 p c ∧
    fact domain_4aaa91f4290a_2.subject = .yes ∧ (domain_4aaa91f4290a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4aaa91f4290a_2 p c fact other
example : check_4aaa91f4290a_2 "江苏省" "泰州市" (fun _ => .yes) .no = .included := by decide
example : check_4aaa91f4290a_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4aaa91f4290a_2 "江苏省" "泰州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《泰州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb3df3b8439f
原文
第二十四条　有下列情形之一的，应当确定为区域性火灾隐患：
（一）存在住宿与生产、储存、经营等一种或者几种用途混合设置在同一连通空间，且相对集中、数量较多的区域；
（二）存在擅自改变房屋使用性质、违法搭建等行为，且相对集中、数量较多的区域；
（三）建（构）筑物密集、耐火等级低、公共消防设施不符合消防安全要求的城中村、老旧小区；
（四）其他消防安全布局不符合消防安全要求的区域。
消防救援机构发现本地区存在区域性火灾隐患的，应当书面报告本级人民政府。接到报告的人民政府应当及时核实情况，制定综合整治方案，组织或者责成有关部门、单位、个人采取措施，予以整改。
列举情形之一 · 「有下列情形之一的，应当确定为区域性火灾隐患：」
-/
def check_4aaa91f4290a_24 := review .alternative 4
theorem rule_4aaa91f4290a_24 (xs : List Item) :
    check_4aaa91f4290a_24 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_4aaa91f4290a_24 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_4aaa91f4290a_24 (List.replicate 4 .no) = .clear := by decide
example : check_4aaa91f4290a_24 (List.replicate 4 .unknown) = .pending := by decide
example : check_4aaa91f4290a_24 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《泰州市电力保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5708594131b0
原文
第二条　本市行政区域内的电力建设保护、电力设施保护、电能保护和电力应急管理，适用本条例。
地域和事项 · 「本市行政区域内的电力建设保护、电力设施保护、电能保护和电力应急管理，适用本条例。」
-/
def domain_60f694c8ea35_2 : Domain := ⟨"江苏省", "泰州市", "的电力建设保护、电力设施保护、电能保护和电力应急管理", false⟩
def check_60f694c8ea35_2 := route domain_60f694c8ea35_2
theorem rule_60f694c8ea35_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_60f694c8ea35_2 p c fact other = .included ↔ territory domain_60f694c8ea35_2 p c ∧
    fact domain_60f694c8ea35_2.subject = .yes ∧ (domain_60f694c8ea35_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_60f694c8ea35_2 p c fact other
example : check_60f694c8ea35_2 "江苏省" "泰州市" (fun _ => .yes) .no = .included := by decide
example : check_60f694c8ea35_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_60f694c8ea35_2 "江苏省" "泰州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《泰州市电力保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5708594131b0
原文
第十二条　任何单位和个人不得从事下列危害电力设施建设的行为：
（一）非法侵占电力设施建设项目依法征收的土地；
（二）涂改、移动、损害、拔除电力设施建设的测量标桩、标记；
（三）破坏、封堵施工道路，截断施工水源、电源，以及阻碍电力设施建设单位的人员和车辆、机械、设备、器材进入施工现场；
（四）其他危害电力设施建设的行为。
分项禁止 · 「任何单位和个人不得从事下列危害电力设施建设的行为：」
-/
def check_60f694c8ea35_12 := review .prohibition 4
theorem rule_60f694c8ea35_12 (xs : List Item) :
    check_60f694c8ea35_12 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_60f694c8ea35_12 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_60f694c8ea35_12 (List.replicate 4 .no) = .clear := by decide
example : check_60f694c8ea35_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_60f694c8ea35_12 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《泰州市电力保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5708594131b0
原文
第十七条　任何单位和个人不得从事下列危害电力设施的行为：
（一）在发电厂、变电站围墙外缘三百米和架空电力线路导线两侧各三百米范围内，放风筝或者其他空中漂移物以及未采取固定措施敷设塑料薄膜、彩钢瓦等遮盖物的；
（二）在电力设施保护区内燃放烟花爆竹的；
（三）在电力设施巡视检修专用通道内堆放杂物、堆晒谷物、停放车辆，或者在电缆竖井、电缆沟道中堆放杂物、易燃物、易爆物，倾倒垃圾的；
（四）损坏、涂改、遮挡、擅自移动用电信息采集与控制装置、电力设施标志的；
（五）围建、侵占变电站、线路杆塔、环网柜、配电站（所）等电力设施的；
（六）在架空电力线路保护区内垂钓，或者组织、经营垂钓活动的；
（七）堆砌、填埋、取土导致电力设施埋设深度改变，或者在架空电力线路下堆砌物体、抬高地面高程、增加建筑物（构筑物）高度导致安全距离不足的；
（八）擅自打开或者损坏电力设施箱门、电缆盖板、井盖的；
（九）破坏、侵入电力工控系统网络、电力信息网络，干扰信息网络正常功能，窃取、泄露电力企业和用户网络数据的；
（十）法律、法规禁止的其他危害电力设施的行为。
分项禁止 · 「任何单位和个人不得从事下列危害电力设施的行为：」
-/
def check_60f694c8ea35_17 := review .prohibition 10
theorem rule_60f694c8ea35_17 (xs : List Item) :
    check_60f694c8ea35_17 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_60f694c8ea35_17 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_60f694c8ea35_17 (List.replicate 10 .no) = .clear := by decide
example : check_60f694c8ea35_17 (List.replicate 10 .unknown) = .pending := by decide
example : check_60f694c8ea35_17 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《泰州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d8f12b4708c
原文
第二条　本市行政区域内电梯的选型配置、生产（包括制造、安装、改造、修理）、使用、维护保养、检验、检测以及电梯安全的监督管理和应急处置等活动，适用本条例。
本条例所称电梯，包括载人电梯、载货电梯、自动扶梯和自动人行道等，具体范围按照国家规定的特种设备目录确定。
非公共场所安装且仅供单一家庭使用的电梯，改作公共使用的，依照本条例执行。
地域和事项 · 「本市行政区域内电梯的选型配置、生产（包括制造、安装、改造、修理）、使用、维护保养、检验、检测以及电梯安全的监督管理和应急处置等活动，适用本条例。」
-/
def domain_1fbe2c8d7213_2 : Domain := ⟨"江苏省", "泰州市", "电梯的选型配置、生产（包括制造、安装、改造、修理）、使用、维护保养、检验、检测以及电梯安全的监督管理和应急处置等活动", false⟩
def check_1fbe2c8d7213_2 := route domain_1fbe2c8d7213_2
theorem rule_1fbe2c8d7213_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1fbe2c8d7213_2 p c fact other = .included ↔ territory domain_1fbe2c8d7213_2 p c ∧
    fact domain_1fbe2c8d7213_2.subject = .yes ∧ (domain_1fbe2c8d7213_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1fbe2c8d7213_2 p c fact other
example : check_1fbe2c8d7213_2 "江苏省" "泰州市" (fun _ => .yes) .no = .included := by decide
example : check_1fbe2c8d7213_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1fbe2c8d7213_2 "江苏省" "泰州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《泰州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d8f12b4708c
原文
第十九条　电梯乘用人应当按照电梯安全注意事项和警示标志的要求，安全、文明使用电梯，不得有下列行为：
（一）乘用明示处于停止使用状态的电梯；
（二）超过电梯额定载重量使用电梯；
（三）倚靠电梯门，在运行的自动扶梯、自动人行道上攀爬、逆行，或者在其出入口滞留；
（四）强行开启或者阻挡关闭电梯门；
（五）拆除、损坏电梯的零部件、紧急报警装置（对讲系统）、附属设施、安全注意事项或者电梯安全相关的标志、标识；
（六）携带易燃、易爆等危险物品，或者未采取防护、防洒漏措施运送装修材料、建筑垃圾以及其他可能影响电梯安全的物品；
（七）非紧急状态下使用紧急停止装置；
（八）在电梯轿厢内打闹、蹦跳、吸烟、遗撒垃圾、便溺；
（九）其他影响电梯安全、文明使用的行为。
监护人应当履行对被监护人安全、文明使用电梯的监护职责。
发现乘用人违反本条第一款规定行为的，其他乘用人有权进行劝阻；电梯使用单位应当予以劝阻、制止，不听劝阻、制止的，应当报告有关部门依法处理。
分项禁止 · 「电梯乘用人应当按照电梯安全注意事项和警示标志的要求，安全、文明使用电梯，不得有下列行为：」
-/
def check_1fbe2c8d7213_19 := review .prohibition 9
theorem rule_1fbe2c8d7213_19 (xs : List Item) :
    check_1fbe2c8d7213_19 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_1fbe2c8d7213_19 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_1fbe2c8d7213_19 (List.replicate 9 .no) = .clear := by decide
example : check_1fbe2c8d7213_19 (List.replicate 9 .unknown) = .pending := by decide
example : check_1fbe2c8d7213_19 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《泰州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d8f12b4708c
原文
第二十条　电梯有下列情形之一，需要继续使用的，电梯使用单位应当委托检验、检测机构进行安全评估，根据评估结论确定电梯是否继续使用或者对电梯进行更新、改造、修理：
（一）因电梯故障导致人员死亡或者严重人身伤害的；
（二）遭遇严重水浸或者火灾、雷击、地震等灾害影响停止使用的；
（三）故障率高，电梯使用单位认为需要进行安全评估的；
（四）其他需要进行安全评估的情形。
有前款第一项、第二项情形的，应当在电梯恢复使用之前完成安全评估。
电梯使用单位应当在电梯显著位置公示安全评估结论。
受委托的电梯检验、检测机构应当按照规定开展安全评估，对评估结论的真实性、公正性负责，并将评估报告报送电梯所在地市场监督管理部门。
列举情形之一 · 「电梯有下列情形之一，需要继续使用的，电梯使用单位应当委托检验、检测机构进行安全评估，根据评估结论确定电梯是否继续使用或者对电梯进行更新、改造、修理：」
-/
def check_1fbe2c8d7213_20 := review .alternative 4
theorem rule_1fbe2c8d7213_20 (xs : List Item) :
    check_1fbe2c8d7213_20 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_1fbe2c8d7213_20 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_1fbe2c8d7213_20 (List.replicate 4 .no) = .clear := by decide
example : check_1fbe2c8d7213_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_1fbe2c8d7213_20 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《泰州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084fe1dbf36dc
原文
第二条　本市行政区域内绿化的规划、建设、保护和管理，适用本条例。
地域和事项 · 「本市行政区域内绿化的规划、建设、保护和管理，适用本条例。」
-/
def domain_737f61e9ffd7_2 : Domain := ⟨"江苏省", "泰州市", "绿化的规划、建设、保护和管理", false⟩
def check_737f61e9ffd7_2 := route domain_737f61e9ffd7_2
theorem rule_737f61e9ffd7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_737f61e9ffd7_2 p c fact other = .included ↔ territory domain_737f61e9ffd7_2 p c ∧
    fact domain_737f61e9ffd7_2.subject = .yes ∧ (domain_737f61e9ffd7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_737f61e9ffd7_2 p c fact other
example : check_737f61e9ffd7_2 "江苏省" "泰州市" (fun _ => .yes) .no = .included := by decide
example : check_737f61e9ffd7_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_737f61e9ffd7_2 "江苏省" "泰州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《泰州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084fe1dbf36dc
原文
第二十三条　禁止擅自过度修剪、移植城镇树木。
有下列情形之一，需要过度修剪、移植城镇树木的，应当经园林绿化行政主管部门批准：
（一）因公共基础设施建设需要或者妨碍公共基础设施安全的；
（二）对人身、财产安全构成威胁的；
（三）严重影响相邻建筑物采光、通风的；
（四）严重影响行人以及车辆通行的；
（五）法律、法规规定的其他情形。
绿化保护和管理责任单位对城镇树木进行修剪、移植的，公安、交通运输、通讯、电力等部门和单位应当予以配合。
列举情形之一 · 「有下列情形之一，需要过度修剪、移植城镇树木的，应当经园林绿化行政主管部门批准：」
-/
def check_737f61e9ffd7_23 := review .alternative 5
theorem rule_737f61e9ffd7_23 (xs : List Item) :
    check_737f61e9ffd7_23 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_737f61e9ffd7_23 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_737f61e9ffd7_23 (List.replicate 5 .no) = .clear := by decide
example : check_737f61e9ffd7_23 (List.replicate 5 .unknown) = .pending := by decide
example : check_737f61e9ffd7_23 (List.replicate 4 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
