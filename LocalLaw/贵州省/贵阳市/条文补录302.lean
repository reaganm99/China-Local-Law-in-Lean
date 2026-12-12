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

/- 《贵阳市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197b0e612f90208
原文
第二条　本条例适用于本市行政区域内科技创新促进活动。
地域和事项 · 「本条例适用于本市行政区域内科技创新促进活动。」
-/
def domain_8cbb6ac70293_2 : Domain := ⟨"贵州省", "贵阳市", "科技创新促进活动", false⟩
def check_8cbb6ac70293_2 := route domain_8cbb6ac70293_2
theorem rule_8cbb6ac70293_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8cbb6ac70293_2 p c fact other = .included ↔ territory domain_8cbb6ac70293_2 p c ∧
    fact domain_8cbb6ac70293_2.subject = .yes ∧ (domain_8cbb6ac70293_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8cbb6ac70293_2 p c fact other
example : check_8cbb6ac70293_2 "贵州省" "贵阳市" (fun _ => .yes) .no = .included := by decide
example : check_8cbb6ac70293_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8cbb6ac70293_2 "贵州省" "贵阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵阳市算力产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197b0b0941c54e0
原文
第二条　本条例适用于本市行政区域内促进算力产业发展的相关活动。
地域和事项 · 「本条例适用于本市行政区域内促进算力产业发展的相关活动。」
-/
def domain_3df7a14eb5b1_2 : Domain := ⟨"贵州省", "贵阳市", "促进算力产业发展的相关活动", false⟩
def check_3df7a14eb5b1_2 := route domain_3df7a14eb5b1_2
theorem rule_3df7a14eb5b1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3df7a14eb5b1_2 p c fact other = .included ↔ territory domain_3df7a14eb5b1_2 p c ∧
    fact domain_3df7a14eb5b1_2.subject = .yes ∧ (domain_3df7a14eb5b1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3df7a14eb5b1_2 p c fact other
example : check_3df7a14eb5b1_2 "贵州省" "贵阳市" (fun _ => .yes) .no = .included := by decide
example : check_3df7a14eb5b1_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3df7a14eb5b1_2 "贵州省" "贵阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵阳市统计监督管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3ae6d7692
原文
第二条　本市行政区域内的政府统计活动及其监督管理工作，适用本规定。
地域和事项 · 「本市行政区域内的政府统计活动及其监督管理工作，适用本规定。」
-/
def domain_92c84456dc13_2 : Domain := ⟨"贵州省", "贵阳市", "的政府统计活动及其监督管理工作", false⟩
def check_92c84456dc13_2 := route domain_92c84456dc13_2
theorem rule_92c84456dc13_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_92c84456dc13_2 p c fact other = .included ↔ territory domain_92c84456dc13_2 p c ∧
    fact domain_92c84456dc13_2.subject = .yes ∧ (domain_92c84456dc13_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_92c84456dc13_2 p c fact other
example : check_92c84456dc13_2 "贵州省" "贵阳市" (fun _ => .yes) .no = .included := by decide
example : check_92c84456dc13_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_92c84456dc13_2 "贵州省" "贵阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵阳市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c2777e37da8
原文
第二条　本条例适用于本市行政区域内绿化的规划、建设、保护、管理及其相关活动。
本条例所称绿化，是指在宜林、宜竹、宜花、宜草的区域、地段和山体，种植、养护树、竹、花、草，保护、扩大和修复植被的活动。
义务植树和古树、名木、大树的保护管理，依照相关法律法规的规定执行。
地域和事项 · 「本条例适用于本市行政区域内绿化的规划、建设、保护、管理及其相关活动。」
-/
def domain_43158a6b936e_2 : Domain := ⟨"贵州省", "贵阳市", "绿化的规划、建设、保护、管理及其相关活动", false⟩
def check_43158a6b936e_2 := route domain_43158a6b936e_2
theorem rule_43158a6b936e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_43158a6b936e_2 p c fact other = .included ↔ territory domain_43158a6b936e_2 p c ∧
    fact domain_43158a6b936e_2.subject = .yes ∧ (domain_43158a6b936e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_43158a6b936e_2 p c fact other
example : check_43158a6b936e_2 "贵州省" "贵阳市" (fun _ => .yes) .no = .included := by decide
example : check_43158a6b936e_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_43158a6b936e_2 "贵州省" "贵阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵阳市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c2777e37da8
原文
第十五条　城镇范围内新建、改建、扩建工程项目的绿化用地面积与项目总用地面积的比例应当符合下列规定：
（一）居住区不低于30％；
（二）城市道路红线宽度大于45米的不低于30%，红线宽度大于30米小于等于45米的不低于25%，红线宽度大于15米小于等于30米的不低于20%，红线宽度小于等于15米的因地制宜，合理实施；
（三）机关、团体、部队、学校、医院、疗养院、广场、公共文化设施等不低于35％；
（四）交通枢纽、商贸中心、传统街区等不低于20％；
（五）工业企业、仓储按照国家有关标准规范执行，排放粉尘、硫化物、氮氧化物等大气污染物的工业企业不低于30％，并根据国家标准设立防护林带；
（六）其他工程项目不低于25％。
除前款第五项外，属于棚户区、城中村等城市旧区改造的，前款规定比例可以适当降低，但降低幅度不得超过5％。
法律、法规另有规定的，从其规定。
分项义务 · 「城镇范围内新建、改建、扩建工程项目的绿化用地面积与项目总用地面积的比例应当符合下列规定：」
-/
def check_43158a6b936e_15 := review .obligation 6
theorem rule_43158a6b936e_15 (xs : List Item) :
    check_43158a6b936e_15 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_43158a6b936e_15 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_43158a6b936e_15 (List.replicate 6 .yes) = .clear := by decide
example : check_43158a6b936e_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_43158a6b936e_15 (List.replicate 5 .no) = .wrongCount := by decide

/- 《贵阳市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6c3981f0ce1
原文
第三十一条　网格管理员实行一岗多责，主要履行下列职责：
（一）采集辖区居民、企事业单位和其他社会组织等有关基础数据信息；
（二）收集社情民意，做好走访服务、宣传发动等工作；
（三）兼任生态文明建设监督员，收集和报告辖区内破坏生态环境、违反国土空间规划和主体功能定位等信息；
（四）巡查并上报发现的问题；
（五）街道办事处明确的其他职责。
网格管理员应当依法承担保密义务，保障数据信息安全。
网格管理员已采集的数据信息，应当依法实行共享、开放，有关职能部门不得重复采集。
分项义务 · 「网格管理员实行一岗多责，主要履行下列职责：」
-/
def check_84d00649208b_31 := review .obligation 5
theorem rule_84d00649208b_31 (xs : List Item) :
    check_84d00649208b_31 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_84d00649208b_31 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_84d00649208b_31 (List.replicate 5 .yes) = .clear := by decide
example : check_84d00649208b_31 (List.replicate 5 .unknown) = .pending := by decide
example : check_84d00649208b_31 (List.replicate 4 .no) = .wrongCount := by decide

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文
第二条　本条例适用于本市行政区域内道路交通安全的规划建设、交通参与、道路通行、事故处理和服务管理等相关活动。
地域和事项 · 「本条例适用于本市行政区域内道路交通安全的规划建设、交通参与、道路通行、事故处理和服务管理等相关活动。」
-/
def domain_ff29260a9f8b_2 : Domain := ⟨"贵州省", "贵阳市", "道路交通安全的规划建设、交通参与、道路通行、事故处理和服务管理等相关活动", false⟩
def check_ff29260a9f8b_2 := route domain_ff29260a9f8b_2
theorem rule_ff29260a9f8b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ff29260a9f8b_2 p c fact other = .included ↔ territory domain_ff29260a9f8b_2 p c ∧
    fact domain_ff29260a9f8b_2.subject = .yes ∧ (domain_ff29260a9f8b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ff29260a9f8b_2 p c fact other
example : check_ff29260a9f8b_2 "贵州省" "贵阳市" (fun _ => .yes) .no = .included := by decide
example : check_ff29260a9f8b_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ff29260a9f8b_2 "贵州省" "贵阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文
第四条　县级以上人民政府应当加强道路交通安全管理工作的组织领导和统筹协调，履行下列职责：
（一）将道路交通安全纳入国民经济和社会发展规划、国土空间总体规划以及城市综合交通规划；
（二）督促相关部门落实道路交通安全责任制，实施综合治理；
（三）定期听取道路交通安全重要工作情况，研究解决重大问题；
（四）将道路交通安全宣传教育、管理装备和设施建设、维护、更新等所需经费列入本级财政预算予以保障；
（五）将道路交通安全工作纳入同级人民政府安全生产专项考核和年度目标绩效考核；
（六）法律、法规规定和上级人民政府明确的其他职责。
分项义务 · 「县级以上人民政府应当加强道路交通安全管理工作的组织领导和统筹协调，履行下列职责：」
-/
def check_ff29260a9f8b_4 := review .obligation 6
theorem rule_ff29260a9f8b_4 (xs : List Item) :
    check_ff29260a9f8b_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_ff29260a9f8b_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_ff29260a9f8b_4 (List.replicate 6 .yes) = .clear := by decide
example : check_ff29260a9f8b_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_ff29260a9f8b_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文
第三十八条　驾驶非机动车应当遵守下列规定：
（一）不得在禁止通行的时间、路段、车道内行驶；
（二）行经人行横道时减速慢行；
（三）遇有行人正在通过人行横道时停车让行；
（四）驾驶残疾人机动轮椅车随身携带行驶证、《中华人民共和国残疾人证》，悬挂号牌；
（五）设有主道、辅道的道路，在辅道内靠右通行；
（六）不得曲折竞驶；
（七）行驶时速不得超过15公里。
在无非机动车道的道路上推行非机动车时，应当在车行道最右侧推行。
实行过渡期管理的电动自行车在过渡期内上道路行驶的，应当遵守非机动车通行管理规定。过渡期满后，不得上道路行驶。
禁止将非机动车提供给未达到驾驶年龄的未成年人使用。
分项义务 · 「驾驶非机动车应当遵守下列规定：」
-/
def check_ff29260a9f8b_38 := review .obligation 7
theorem rule_ff29260a9f8b_38 (xs : List Item) :
    check_ff29260a9f8b_38 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_ff29260a9f8b_38 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_ff29260a9f8b_38 (List.replicate 7 .yes) = .clear := by decide
example : check_ff29260a9f8b_38 (List.replicate 7 .unknown) = .pending := by decide
example : check_ff29260a9f8b_38 (List.replicate 6 .no) = .wrongCount := by decide

/- 《贵阳市青岩古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655f9aaa1da0
原文
第六条　市人民政府设立的青岩古镇保护管理机构（以下简称古镇管理机构）主要履行下列职责：
（一）组织实施保护规划；
（二）组织编制和实施消防规划；
（三）组织编制青岩古镇保护名录；
（四）组织编制和实施青岩古镇风貌保护和民居外部修缮装饰、添加设施导则（以下简称导则）；
（五）建设、管理和维护基础设施、公共设施；
（六）组织开展青岩古镇保护、管理方面的教育培训、学术研究和对外交流；
（七）按照本条例的规定实施行政处罚；
（八）协调配合有关部门实施监督管理。
分项义务 · 「市人民政府设立的青岩古镇保护管理机构（以下简称古镇管理机构）主要履行下列职责：」
-/
def check_d95d3177fdf7_6 := review .obligation 8
theorem rule_d95d3177fdf7_6 (xs : List Item) :
    check_d95d3177fdf7_6 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_d95d3177fdf7_6 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_d95d3177fdf7_6 (List.replicate 8 .yes) = .clear := by decide
example : check_d95d3177fdf7_6 (List.replicate 8 .unknown) = .pending := by decide
example : check_d95d3177fdf7_6 (List.replicate 7 .no) = .wrongCount := by decide

/- 《贵阳市非公有制经济组织工会规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d4af8f719a
原文
第二条　本市行政区域内的非公有制经济组织职工依法建立工会，开展工会活动，适用本规定。
地域和事项 · 「本市行政区域内的非公有制经济组织职工依法建立工会，开展工会活动，适用本规定。」
-/
def domain_ff41234132fb_2 : Domain := ⟨"贵州省", "贵阳市", "的非公有制经济组织职工依法建立工会，开展工会活动", false⟩
def check_ff41234132fb_2 := route domain_ff41234132fb_2
theorem rule_ff41234132fb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ff41234132fb_2 p c fact other = .included ↔ territory domain_ff41234132fb_2 p c ∧
    fact domain_ff41234132fb_2.subject = .yes ∧ (domain_ff41234132fb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ff41234132fb_2 p c fact other
example : check_ff41234132fb_2 "贵州省" "贵阳市" (fun _ => .yes) .no = .included := by decide
example : check_ff41234132fb_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ff41234132fb_2 "贵州省" "贵阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵阳综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3c7a7769b
原文
第七条　贵阳综合保税区管理委员会（以下简称管委会）是市人民政府的派出机构，按照授权或者委托对综保区内的规划、建设、管理等行政事务实施管理，主要履行下列职责：
（一）组织编制区域内的专项规划和详细规划，按照程序报经批准后实施；
（二）制定建设发展规划、产业发展目录，统筹指导产业布局和开发建设活动，协调推进重大项目建设；
（三）负责发展改革、建设、商务、科技、工信、财政、人力资源、统计、安全生产和国有资产管理等方面的工作；
（四）协调配合海关、外汇管理、生态环境、自然资源和规划、市场监管、税务等部门的工作；
（五）省、市人民政府授予的其他行政管理职责。
前款第三项规定涉及法律、法规、规章规定的行政许可、行政处罚事项，由管委会依法实施。其中建筑工程施工许可等事项的审批，应当在原许可部门的指导下依法作出决定，并且报原许可部门备案。
管委会经依法批准，可以设立一个行政审批机构，相对集中行使行政许可权。
分项义务 · 「贵阳综合保税区管理委员会（以下简称管委会）是市人民政府的派出机构，按照授权或者委托对综保区内的规划、建设、管理等行政事务实施管理，主要履行下列职责：」
-/
def check_61a23c41406f_7 := review .obligation 5
theorem rule_61a23c41406f_7 (xs : List Item) :
    check_61a23c41406f_7 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_61a23c41406f_7 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_61a23c41406f_7 (List.replicate 5 .yes) = .clear := by decide
example : check_61a23c41406f_7 (List.replicate 5 .unknown) = .pending := by decide
example : check_61a23c41406f_7 (List.replicate 4 .no) = .wrongCount := by decide

end LocalLaw.Supplement
