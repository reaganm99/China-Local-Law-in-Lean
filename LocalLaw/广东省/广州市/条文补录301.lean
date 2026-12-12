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

/- 《广州市不动产登记办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb514eb8f6e55
原文
第九条　共有不动产的登记应当由全体共有人共同申请。
有下列情形之一的，可以由部分共有人申请：
（一）处分按份共有的不动产的，由占份额三分之二以上的按份共有人共同申请，但共有人另有约定的除外；
（二）不动产的坐落、界址、面积、空间界限等自然状况发生变化申请变更登记的，由共有人中的一人或者多人申请；
（三）共有人姓名、名称等身份信息发生变化申请变更登记的，由姓名、名称等身份信息发生变化的共有人申请；
（四）根据人民法院、仲裁机构生效的法律文书取得不动产申请不动产登记的，可以由共有人中的一人或者多人申请；
（五）不动产权属证书或者登记证明破损、遗失、灭失，申请换证、补证登记的，由需要换证、补证的共有人申请；
（六）法律、法规等规定的其他情形。
按份共有人对其享有的份额可以申请转移登记、他项权登记，本市保障性共有产权住房另有规定的除外。按份共有人转让其享有的份额的，应当将转让条件及时通知其他共有人；其他共有人放弃优先购买权的，申请人应当提交相关证明材料。
列举情形之一 · 「有下列情形之一的，可以由部分共有人申请：」
-/
def check_7def60b050f4_9 := review .alternative 6
theorem rule_7def60b050f4_9 (xs : List Item) :
    check_7def60b050f4_9 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_7def60b050f4_9 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_7def60b050f4_9 (List.replicate 6 .no) = .clear := by decide
example : check_7def60b050f4_9 (List.replicate 6 .unknown) = .pending := by decide
example : check_7def60b050f4_9 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《广州市专利保护和促进规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bde2e7c170964
原文
第十三条　有下列情形之一的，市专利行政主管部门应当解除临时禁令：
（一）临时禁令依据的行政裁决案件已作出不侵权结论；
（二）申请人撤回临时禁令申请或者行政裁决请求；
（三）临时禁令依据的专利权被宣告无效。
临时禁令依据的专利权处于无效宣告程序中，或者被申请人提供了反担保的，市专利行政主管部门可以解除临时禁令。
列举情形之一 · 「有下列情形之一的，市专利行政主管部门应当解除临时禁令：」
-/
def check_710ef395e3dc_13 := review .alternative 3
theorem rule_710ef395e3dc_13 (xs : List Item) :
    check_710ef395e3dc_13 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_710ef395e3dc_13 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_710ef395e3dc_13 (List.replicate 3 .no) = .clear := by decide
example : check_710ef395e3dc_13 (List.replicate 3 .unknown) = .pending := by decide
example : check_710ef395e3dc_13 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《广州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019304559eba6f6f
原文
第二条　本条例适用于本市行政区域内中小学生心理健康促进工作。
本条例所称中小学生是指普通中小学校、中等职业学校、技工学校、特殊教育学校、专门学校的学生。
地域和事项 · 「本条例适用于本市行政区域内中小学生心理健康促进工作。」
-/
def domain_bdab1d75184a_2 : Domain := ⟨"广东省", "广州市", "中小学生心理健康促进工作", false⟩
def check_bdab1d75184a_2 := route domain_bdab1d75184a_2
theorem rule_bdab1d75184a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bdab1d75184a_2 p c fact other = .included ↔ territory domain_bdab1d75184a_2 p c ∧
    fact domain_bdab1d75184a_2.subject = .yes ∧ (domain_bdab1d75184a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bdab1d75184a_2 p c fact other
example : check_bdab1d75184a_2 "广东省" "广州市" (fun _ => .yes) .no = .included := by decide
example : check_bdab1d75184a_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bdab1d75184a_2 "广东省" "广州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文
第八条　知识城管委会在知识城行使市人民政府相应的行政管理权，依法履行下列职责：
（一）贯彻实施有关法律、法规、规章和政策；
（二）组织编制和实施知识城经济和社会发展规划以及相关专项规划；
（三）组织编制和实施知识城总体规划、控制性详细规划；
（四）根据市土地利用总体规划，对知识城的土地利用依法实施管理；
（五）统一管理知识城的发展改革、经贸、科技和信息化、财政、人力资源和社会保障、国土房管、环保、建设、审计、国有资产监管、规划、统计、工商、知识产权等行政工作；
（六）法律、法规规定的其他职责。
知识城管委会根据国务院及其行政管理部门、省人民政府及其行政管理部门的决定，行使其委托、下放或者以其他方式交由知识城管委会行使的行政管理权。
市人民政府应当根据本条例的规定，对知识城管委会的具体行政管理职责、公共服务的范围以及市人民政府各有关行政管理部门在知识城的职责予以明确，并向社会公布。
分项义务 · 「知识城管委会在知识城行使市人民政府相应的行政管理权，依法履行下列职责：」
-/
def check_49c462488d24_8 := review .obligation 6
theorem rule_49c462488d24_8 (xs : List Item) :
    check_49c462488d24_8 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_49c462488d24_8 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_49c462488d24_8 (List.replicate 6 .yes) = .clear := by decide
example : check_49c462488d24_8 (List.replicate 6 .unknown) = .pending := by decide
example : check_49c462488d24_8 (List.replicate 5 .no) = .wrongCount := by decide

/- 《广州市临空经济区条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d1a3d72817
原文
第七条　管委会应当依法履行下列职责：
（一）组织编制和实施临空经济区产业发展等专项规划，落实国土空间规划，对临空经济区的土地利用依法实施管理；
（二）负责临空经济区发展改革、科技、工业和信息化、财政、规划和自然资源、生态环境、住房城乡建设、水务、商务、统计、政务服务数据管理等行政管理工作；
（三）负责临空经济区内企业法人的安全生产综合监督管理工作；
（四）负责与临空经济区经济发展、园区建设相关的社会管理和公共服务工作；
（五）协调市场监督、金融、海关、铁路、民航、边检、税务、机场管理、航空公司、轨道交通等单位在临空经济区内的工作；
（六）统筹、协调有关部门在白云机场综合保税区派驻的办事机构或者人员的办公保障等相关工作；
（七）市人民政府赋予的其他职责。
属地区人民政府应当配合管委会做好临空经济区的规划编制、土地收储、招商引资、开发建设等工作，做好其他社会管理和公共服务工作。
市人民政府应当在本条例施行之日起一年内制定交由管委会行使的审批、审核事项和执法权限目录，并明确管委会的其他具体行政管理职责、公共服务的范围以及市人民政府有关职能部门、属地区人民政府在临空经济区的职责，向社会公布并动态调整。
分项义务 · 「管委会应当依法履行下列职责：」
-/
def check_4c678874e1e1_7 := review .obligation 7
theorem rule_4c678874e1e1_7 (xs : List Item) :
    check_4c678874e1e1_7 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_4c678874e1e1_7 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_4c678874e1e1_7 (List.replicate 7 .yes) = .clear := by decide
example : check_4c678874e1e1_7 (List.replicate 7 .unknown) = .pending := by decide
example : check_4c678874e1e1_7 (List.replicate 6 .no) = .wrongCount := by decide

/- 《广州市人民防空管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfedd039d49f6
原文
第二十一条　人民防空工程建设规划应当包括下列内容：
（一）防护区划分；
（二）疏散干道和主要疏散场所；
（三）重要经济目标分级与防护措施；
（四）各类人民防空工程规模、布局、防护等级和人民防空工程重点建设项目；
（五）城市中心区、重点防护区、人员密集区和主要商业区的人民防空工程建设项目；
（六）地铁、隧道及其他地下空间开发利用兼顾人民防空的措施与重点建设项目；
（七）法律、法规和规章规定的其他强制性内容。
分项义务 · 「人民防空工程建设规划应当包括下列内容：」
-/
def check_12a0c7c9fe66_21 := review .obligation 7
theorem rule_12a0c7c9fe66_21 (xs : List Item) :
    check_12a0c7c9fe66_21 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_12a0c7c9fe66_21 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_12a0c7c9fe66_21 (List.replicate 7 .yes) = .clear := by decide
example : check_12a0c7c9fe66_21 (List.replicate 7 .unknown) = .pending := by decide
example : check_12a0c7c9fe66_21 (List.replicate 6 .no) = .wrongCount := by decide

/- 《广州市人民防空管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfedd039d49f6
原文
第四十一条　人民防空工程平时维护管理责任人应当履行下列义务：
（一）确定人民防空工程维护管理人员；
（二）定期对人民防空工程、防护设备等进行维修保养；
（三）建立人民防空工程技术档案和维护保养档案；
（四）落实防火、防汛责任；
（五）接受人民防空主管部门的指导、监督和业务培训。
分项义务 · 「人民防空工程平时维护管理责任人应当履行下列义务：」
-/
def check_12a0c7c9fe66_41 := review .obligation 5
theorem rule_12a0c7c9fe66_41 (xs : List Item) :
    check_12a0c7c9fe66_41 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_12a0c7c9fe66_41 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_12a0c7c9fe66_41 (List.replicate 5 .yes) = .clear := by decide
example : check_12a0c7c9fe66_41 (List.replicate 5 .unknown) = .pending := by decide
example : check_12a0c7c9fe66_41 (List.replicate 4 .no) = .wrongCount := by decide

/- 《广州市人民防空管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfedd039d49f6
原文
第四十二条　人民防空工程平时维护管理应当符合下列要求：
（一）工程结构完好；
（二）工程内部整洁，无渗漏水，空气和饮用水符合国家有关卫生标准；
（三）防护密闭设备、设施性能良好；
（四）风、水、电、暖、通信、消防系统工作正常；
（五）金属、木质部件无锈蚀损坏；
（六）进出口道路畅通，孔口伪装及地面附属设施完好；
（七）防汛设施安全可靠。
分项义务 · 「人民防空工程平时维护管理应当符合下列要求：」
-/
def check_12a0c7c9fe66_42 := review .obligation 7
theorem rule_12a0c7c9fe66_42 (xs : List Item) :
    check_12a0c7c9fe66_42 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_12a0c7c9fe66_42 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_12a0c7c9fe66_42 (List.replicate 7 .yes) = .clear := by decide
example : check_12a0c7c9fe66_42 (List.replicate 7 .unknown) = .pending := by decide
example : check_12a0c7c9fe66_42 (List.replicate 6 .no) = .wrongCount := by decide

/- 《广州市人民防空管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfedd039d49f6
原文
第四十八条　具有下列情形之一的，人民防空工程所有权人可以根据国家规定的审批权限，向人民防空主管部门申请确认报废：
（一）工程质量低劣，直接威胁地面建筑和交通安全，且加固改造困难的；
（二）工程渗漏水严重，坍塌或者有坍塌危险，没有使用价值的；
（三）因地质条件差，工程基础下沉，结构断裂、变形、已无法使用的。
人民防空工程经人民防空主管部门确认符合前款规定的报废条件的，其所有权人应当对报废的人民防空工程予以回填处理。
人民防空工程因工程质量问题导致报废的，建设单位应当补建，符合本规定第三十条第一款规定的易地建设条件的，经批准可以易地建设。经批准易地建设的，应当缴纳易地建设费。
列举情形之一 · 「具有下列情形之一的，人民防空工程所有权人可以根据国家规定的审批权限，向人民防空主管部门申请确认报废：」
-/
def check_12a0c7c9fe66_48 := review .alternative 3
theorem rule_12a0c7c9fe66_48 (xs : List Item) :
    check_12a0c7c9fe66_48 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_12a0c7c9fe66_48 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_12a0c7c9fe66_48 (List.replicate 3 .no) = .clear := by decide
example : check_12a0c7c9fe66_48 (List.replicate 3 .unknown) = .pending := by decide
example : check_12a0c7c9fe66_48 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文
第二条　本条例适用于本市行政区域内优化营商环境工作。
本条例所称营商环境，是指企业、个体工商户等市场主体在市场经济活动中所涉及的体制机制性因素和条件，主要包括市场环境、政务环境、人文环境和法治环境等。
地域和事项 · 「本条例适用于本市行政区域内优化营商环境工作。」
-/
def domain_0b518ae15e59_2 : Domain := ⟨"广东省", "广州市", "优化营商环境工作", false⟩
def check_0b518ae15e59_2 := route domain_0b518ae15e59_2
theorem rule_0b518ae15e59_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0b518ae15e59_2 p c fact other = .included ↔ territory domain_0b518ae15e59_2 p c ∧
    fact domain_0b518ae15e59_2.subject = .yes ∧ (domain_0b518ae15e59_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0b518ae15e59_2 p c fact other
example : check_0b518ae15e59_2 "广东省" "广州市" (fun _ => .yes) .no = .included := by decide
example : check_0b518ae15e59_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0b518ae15e59_2 "广东省" "广州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广州市传统风貌建筑保护规定》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892e26c908628a
原文
第二条　本规定适用于本市行政区域内传统风貌建筑的保护及其相关活动。
本规定所称的传统风貌建筑是指能够反映历史文化内涵和地方特色，对整体风貌特征形成具有价值和意义，且未被确定为不可移动文物和历史建筑的建筑物、构筑物。
地域和事项 · 「本规定适用于本市行政区域内传统风貌建筑的保护及其相关活动。」
-/
def domain_c6754fa86e76_2 : Domain := ⟨"广东省", "广州市", "传统风貌建筑的保护及其相关活动", false⟩
def check_c6754fa86e76_2 := route domain_c6754fa86e76_2
theorem rule_c6754fa86e76_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c6754fa86e76_2 p c fact other = .included ↔ territory domain_c6754fa86e76_2 p c ∧
    fact domain_c6754fa86e76_2.subject = .yes ∧ (domain_c6754fa86e76_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c6754fa86e76_2 p c fact other
example : check_c6754fa86e76_2 "广东省" "广州市" (fun _ => .yes) .no = .included := by decide
example : check_c6754fa86e76_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c6754fa86e76_2 "广东省" "广州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广州市低空经济发展条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2b73c660ef
原文
第七条　广州空港委应当会同市人民政府有关部门及区人民政府，按照统一建设、分级管理的原则组织建设市级低空飞行综合管理服务平台，与省级低空飞行综合管理服务平台互联互通。
市级低空飞行综合管理服务平台履行下列职责：
（一）收集、分析低空飞行活动信息，掌握低空全域飞行动态；
（二）公布低空飞行基础设施运行情况等信息；
（三）提供低空飞行申报、飞行情报、气象信息、飞行告警等相关服务；
（四）协助空中交通管理机构、民用航空管理部门等开展低空飞行秩序和飞行安全管理相关工作；
（五）参与开展低空飞行应急救援报告处置等工作；
（六）制定各类低空飞行运营平台的接入标准；
（七）承担低空飞行服务的其他工作。
机关、企业、行业组织等建设运行的低空飞行运营平台应当符合标准要求并接入市级低空飞行综合管理服务平台，确保接入平台数据的真实性、完整性、准确性和及时性。
分项义务 · 「市级低空飞行综合管理服务平台履行下列职责：」
-/
def check_565ba11932a5_7 := review .obligation 7
theorem rule_565ba11932a5_7 (xs : List Item) :
    check_565ba11932a5_7 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_565ba11932a5_7 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_565ba11932a5_7 (List.replicate 7 .yes) = .clear := by decide
example : check_565ba11932a5_7 (List.replicate 7 .unknown) = .pending := by decide
example : check_565ba11932a5_7 (List.replicate 6 .no) = .wrongCount := by decide

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文
第二十四条　供水单位应当遵守下列规定：
（一）依法取得卫生许可证等；
（二）有符合国家和地方标准的取水、制水、输配水设施；
（三）具备国家和地方规定的水质检测能力，能够开展与供水规模相适应的原水和供水水质检测；
（四）供水水质、水压符合国家规定的标准，保障安全正常供水；
（五）从事制水、水泵运行、水质检验等岗位的人员应当经健康体检和专业培训合格，持证上岗；
（六）有健全的安全生产责任制度，配备专职安全生产管理人员；
（七）定期检查、维护公共供水设施以及受委托管养的住宅项目配建的户外供水设施；
（八）建立经营服务信息公开制度，定期公开水质、水压、流量、水价、供水成本等相关信息；
（九）安装的注册水表符合国家计量规定，并定期检定、维修和更换；
（十）建立投诉、查询专线和投诉处理机制，及时答复、处理用户反映的供水问题；
（十一）接受供水、卫生健康、生态环境、市场监督等有关行政管理部门的监督检查；
（十二）法律、法规规定的其他义务。
分项义务 · 「供水单位应当遵守下列规定：」
-/
def check_4e2181b9fd90_24 := review .obligation 12
theorem rule_4e2181b9fd90_24 (xs : List Item) :
    check_4e2181b9fd90_24 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_4e2181b9fd90_24 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_4e2181b9fd90_24 (List.replicate 12 .yes) = .clear := by decide
example : check_4e2181b9fd90_24 (List.replicate 12 .unknown) = .pending := by decide
example : check_4e2181b9fd90_24 (List.replicate 11 .no) = .wrongCount := by decide

/- 《广州市供用电条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f9527fd60622
原文
第二条　本条例适用于本市行政区域内供电设施的规划、建设、管理、保护，电力供应与使用以及相关监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内供电设施的规划、建设、管理、保护，电力供应与使用以及相关监督管理活动。」
-/
def domain_29dd1a75d8ad_2 : Domain := ⟨"广东省", "广州市", "供电设施的规划、建设、管理、保护，电力供应与使用以及相关监督管理活动", false⟩
def check_29dd1a75d8ad_2 := route domain_29dd1a75d8ad_2
theorem rule_29dd1a75d8ad_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_29dd1a75d8ad_2 p c fact other = .included ↔ territory domain_29dd1a75d8ad_2 p c ∧
    fact domain_29dd1a75d8ad_2.subject = .yes ∧ (domain_29dd1a75d8ad_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_29dd1a75d8ad_2 p c fact other
example : check_29dd1a75d8ad_2 "广东省" "广州市" (fun _ => .yes) .no = .included := by decide
example : check_29dd1a75d8ad_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_29dd1a75d8ad_2 "广东省" "广州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广州市供用电条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f9527fd60622
原文
第二十六条　供电企业除按照国家、省、市的有关要求提供电力供应服务外，还应当遵守下列规定：
（一）执行国家、省、市规定的电能质量、计量和电价标准，不得以强制服务、捆绑销售等方式收取不合理费用；
（二）运用网络通信、高精度智能计量装置等技术手段，提供线上用电报装、远程抄表计费服务，送达涉电业务通知；
（三）根据重要电力用户的等级、行业特性等进行分类服务和指导；
（四）制定重大活动供电保障方案，保障电力供应；
（五）电力供应紧张期间优先保障居民生活用电；
（六）开展用电安全检查，发现用电安全隐患的，及时告知并督促用户进行整改。
分项义务 · 「供电企业除按照国家、省、市的有关要求提供电力供应服务外，还应当遵守下列规定：」
-/
def check_29dd1a75d8ad_26 := review .obligation 6
theorem rule_29dd1a75d8ad_26 (xs : List Item) :
    check_29dd1a75d8ad_26 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_29dd1a75d8ad_26 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_29dd1a75d8ad_26 (List.replicate 6 .yes) = .clear := by decide
example : check_29dd1a75d8ad_26 (List.replicate 6 .unknown) = .pending := by decide
example : check_29dd1a75d8ad_26 (List.replicate 5 .no) = .wrongCount := by decide

/- 《广州市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde326b555f68
原文
第十六条　公共停车场、专用停车场和临时停车场的经营者应当遵守下列规定：
（一）在停车场入口显著位置设置公告牌，公告停车场名称、经营者、收费标准、车位数量等信息，在出口及场内显著位置公布处理异常情况的联系电话；
（二）商住一体建设项目的停车场，经营者应当公布商业、住宅停车位的配建标准，并在配建停车位的显著位置标明属于商业或者住宅停车位的明显标志；
（三）对进出车辆进行登记，保持停车场内通道畅通，维护停车秩序，并按照规定妥善保管车辆出入、视频监控等记录；
（四）采取有效措施控制机动车停放过程中扬尘、噪声对附近居民的影响；
（五）制定经营服务、车辆停放、安全保卫、消防、防汛、安全技术防范等管理制度和突发事件应急预案；
（六）在按照标准设置的车位数量范围内接受车辆停放，无正当理由不得拒绝提供车辆停放服务；
（七）采用计算机计费管理的停车场，经营者应当向本市停车信息管理系统实时上传泊位信息、车牌识别信息、车辆进出时间和收费标准；
（八）提供电子、现金等多种收费方式，并在收费后向机动车停放者开具发票，使用电子发票的停车场应当在收费后即时自动开具电子发票并推送给机动车停放者；
（九）法律、法规规定的其他事项。
分项义务 · 「公共停车场、专用停车场和临时停车场的经营者应当遵守下列规定：」
-/
def check_bf1f06d0e7b9_16 := review .obligation 9
theorem rule_bf1f06d0e7b9_16 (xs : List Item) :
    check_bf1f06d0e7b9_16 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_bf1f06d0e7b9_16 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_bf1f06d0e7b9_16 (List.replicate 9 .yes) = .clear := by decide
example : check_bf1f06d0e7b9_16 (List.replicate 9 .unknown) = .pending := by decide
example : check_bf1f06d0e7b9_16 (List.replicate 8 .no) = .wrongCount := by decide

/- 《广州市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde326b555f68
原文
第十七条　公共停车场、专用停车场和临时停车场的机动车停放者应当遵守下列规定：
（一）接受停车场工作人员的指挥调度，按照场内交通标志、标线有序停放车辆；
（二）按照允许停放的车辆类型停放车辆；
（三）按照标准支付机动车停放服务费；
（四）不得损坏停车场相关设施设备；
（五）不得驾驶装有易燃、易爆、毒害、腐蚀、放射性等危险物品或者其他违禁物品的车辆进入停车场；
（六）不得以私设地桩地锁等形式违规占用人行道、消防通道、无障碍设施通道；
（七）不得非法占用无障碍停车位；
（八）法律、法规规定的其他事项。
机动车停放者不遵守前款规定的，停车场经营者应当予以劝阻；对不听劝阻的，可以拒绝提供停车服务，并依法报告相关行政管理部门；影响治安管理秩序或者涉嫌消防违法的，应当及时报告公安机关或者消防救援机构依法处理。
分项义务 · 「公共停车场、专用停车场和临时停车场的机动车停放者应当遵守下列规定：」
-/
def check_bf1f06d0e7b9_17 := review .obligation 8
theorem rule_bf1f06d0e7b9_17 (xs : List Item) :
    check_bf1f06d0e7b9_17 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_bf1f06d0e7b9_17 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_bf1f06d0e7b9_17 (List.replicate 8 .yes) = .clear := by decide
example : check_bf1f06d0e7b9_17 (List.replicate 8 .unknown) = .pending := by decide
example : check_bf1f06d0e7b9_17 (List.replicate 7 .no) = .wrongCount := by decide

/- 《广州市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde326b555f68
原文
第二十四条　区交通运输行政主管部门负责本行政区域内道路停车泊位的具体管理工作，履行下列职责：
（一）按照道路停车泊位设置方案以及临时调整需求，划设、铲除或者修复道路停车泊位标志、标线，配置道路停车泊位设施；
（二）设置道路停车泊位标志牌，公布管理单位信息、收费标准、泊位数量、停放时段、停放方向、停放车辆类型和监督投诉电话；
（三）制定道路停车泊位停车秩序巡查和监管制度；
（四）通过本市停车信息管理系统实施智能化管理，实时公布道路停车泊位空置信息以及收费标准；
（五）提供全自动电子收费方式，设置现金缴纳服务点，按照规定标准收取道路停车泊位使用费，并出具收费专用票据；
（六）保持道路停车泊位设施正常运行。
区交通运输行政主管部门可以通过委托或者向社会购买服务等方式实施道路停车泊位及相关设施的建设、维护、巡查等日常管理工作。
分项义务 · 「区交通运输行政主管部门负责本行政区域内道路停车泊位的具体管理工作，履行下列职责：」
-/
def check_bf1f06d0e7b9_24 := review .obligation 6
theorem rule_bf1f06d0e7b9_24 (xs : List Item) :
    check_bf1f06d0e7b9_24 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_bf1f06d0e7b9_24 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_bf1f06d0e7b9_24 (List.replicate 6 .yes) = .clear := by decide
example : check_bf1f06d0e7b9_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_bf1f06d0e7b9_24 (List.replicate 5 .no) = .wrongCount := by decide

/- 《广州市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde326b555f68
原文
第二十七条　道路停车泊位使用人应当遵守下列规定：
（一）在允许停放的时段停放车辆；
（二）按照规定缴纳道路停车泊位使用费；
（三）在泊位标线内按照标示方向停放车辆；
（四）按照允许停放的车辆类型停放车辆；
（五）因交通管制、突发事件处置、应急抢险等情况需要车辆立即驶离的，应当服从处置要求；
（六）法律、法规规定的其他事项。
其他任何单位或者个人不得擅自划设或者撤除道路停车泊位，不得在道路停车泊位内设置障碍。
禁止将道路停车泊位固定给任何单位或者个人使用。
分项义务 · 「道路停车泊位使用人应当遵守下列规定：」
-/
def check_bf1f06d0e7b9_27 := review .obligation 6
theorem rule_bf1f06d0e7b9_27 (xs : List Item) :
    check_bf1f06d0e7b9_27 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_bf1f06d0e7b9_27 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_bf1f06d0e7b9_27 (List.replicate 6 .yes) = .clear := by decide
example : check_bf1f06d0e7b9_27 (List.replicate 6 .unknown) = .pending := by decide
example : check_bf1f06d0e7b9_27 (List.replicate 5 .no) = .wrongCount := by decide

/- 《广州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77
原文
第二条　本条例适用于本市行政区域内全民健身活动的组织开展以及全民健身设施的规划、建设和管理。
地域和事项 · 「本条例适用于本市行政区域内全民健身活动的组织开展以及全民健身设施的规划、建设和管理。」
-/
def domain_f8e710213dd4_2 : Domain := ⟨"广东省", "广州市", "全民健身活动的组织开展以及全民健身设施的规划、建设和管理", false⟩
def check_f8e710213dd4_2 := route domain_f8e710213dd4_2
theorem rule_f8e710213dd4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f8e710213dd4_2 p c fact other = .included ↔ territory domain_f8e710213dd4_2 p c ∧
    fact domain_f8e710213dd4_2.subject = .yes ∧ (domain_f8e710213dd4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f8e710213dd4_2 p c fact other
example : check_f8e710213dd4_2 "广东省" "广州市" (fun _ => .yes) .no = .included := by decide
example : check_f8e710213dd4_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f8e710213dd4_2 "广东省" "广州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文
第二条　本条例适用于本市行政区域内公共图书馆的设立、管理与服务等活动。
地域和事项 · 「本条例适用于本市行政区域内公共图书馆的设立、管理与服务等活动。」
-/
def domain_c0555304d246_2 : Domain := ⟨"广东省", "广州市", "公共图书馆的设立、管理与服务等活动", false⟩
def check_c0555304d246_2 := route domain_c0555304d246_2
theorem rule_c0555304d246_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c0555304d246_2 p c fact other = .included ↔ territory domain_c0555304d246_2 p c ∧
    fact domain_c0555304d246_2.subject = .yes ∧ (domain_c0555304d246_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c0555304d246_2 p c fact other
example : check_c0555304d246_2 "广东省" "广州市" (fun _ => .yes) .no = .included := by decide
example : check_c0555304d246_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c0555304d246_2 "广东省" "广州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文
第十六条　公共图书馆的建筑面积依据服务范围内的常住人口数量并适当考虑人口增长因素确定。公共图书馆每千人建筑面积应当符合下列要求：
（一）市级公共图书馆达到十平方米以上；
（二）区域总馆和镇、街道分馆合计达到37.5平方米以上，但省、市公共图书馆所在地的区可以适当低于上述标准。
市、区公共图书馆和镇、街道分馆的建筑面积不得低于国家最低标准。
公共图书馆的少年儿童阅览区域面积应当不低于全馆借阅服务区域面积的百分之二十。
分项义务 · 「公共图书馆每千人建筑面积应当符合下列要求：」
-/
def check_c0555304d246_16 := review .obligation 2
theorem rule_c0555304d246_16 (xs : List Item) :
    check_c0555304d246_16 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_c0555304d246_16 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_c0555304d246_16 (List.replicate 2 .yes) = .clear := by decide
example : check_c0555304d246_16 (List.replicate 2 .unknown) = .pending := by decide
example : check_c0555304d246_16 (List.replicate 1 .no) = .wrongCount := by decide

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文
第二十五条　中心馆应当履行下列职责：
（一）负责全市公共图书馆业务的指导和协调；
（二）负责制定和组织实施全市公共图书馆统一的业务标准和服务规范；
（三）负责统筹全市公共图书馆通借通还服务网络、信息化管理系统和数字图书馆建设；
（四）负责组织全市公共图书馆工作人员专业化培训工作；
（五）开展图书馆领域的国内外交流与合作。
分项义务 · 「中心馆应当履行下列职责：」
-/
def check_c0555304d246_25 := review .obligation 5
theorem rule_c0555304d246_25 (xs : List Item) :
    check_c0555304d246_25 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c0555304d246_25 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c0555304d246_25 (List.replicate 5 .yes) = .clear := by decide
example : check_c0555304d246_25 (List.replicate 5 .unknown) = .pending := by decide
example : check_c0555304d246_25 (List.replicate 4 .no) = .wrongCount := by decide

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文
第二十六条　区域总馆在中心馆的业务指导下，履行下列职责：
（一）负责所属分馆的统一管理；
（二）按照全市统一的业务标准，负责本馆和所属分馆文献信息资源的采购、编目和物流配送；
（三）按照全市统一的服务规范，制定本区公共图书馆（室）和服务网点的服务规范；
（四）负责本馆和所属分馆工作人员的统筹调配；
（五）开展图书馆领域的国内外交流与合作。
分项义务 · 「区域总馆在中心馆的业务指导下，履行下列职责：」
-/
def check_c0555304d246_26 := review .obligation 5
theorem rule_c0555304d246_26 (xs : List Item) :
    check_c0555304d246_26 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c0555304d246_26 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c0555304d246_26 (List.replicate 5 .yes) = .clear := by decide
example : check_c0555304d246_26 (List.replicate 5 .unknown) = .pending := by decide
example : check_c0555304d246_26 (List.replicate 4 .no) = .wrongCount := by decide

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文
第四十五条　公共图书馆用户应当遵守下列规定：
（一）依法合理利用公共图书馆资源；
（二）爱护公共图书馆的文献信息资源和设施、设备，不得损毁；
（三）妥善保管并按照规定期限归还所借馆藏文献信息资源；
（四）服从公共图书馆的管理，遵守公共秩序，在公共图书馆内不得有追逐打闹、高声喧哗等干扰、影响其他用户的行为；
（五）遵守其他规章制度。
分项义务 · 「公共图书馆用户应当遵守下列规定：」
-/
def check_c0555304d246_45 := review .obligation 5
theorem rule_c0555304d246_45 (xs : List Item) :
    check_c0555304d246_45 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c0555304d246_45 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c0555304d246_45 (List.replicate 5 .yes) = .clear := by decide
example : check_c0555304d246_45 (List.replicate 5 .unknown) = .pending := by decide
example : check_c0555304d246_45 (List.replicate 4 .no) = .wrongCount := by decide

/- 《广州市公共场所外语标识管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e65df1c0e84
原文
第二条　本规定适用于本市行政区域内公共场所外语标识的设置和相关服务、管理等活动。
本规定所称外语标识，是指在标牌、电子显示屏、灯箱、印刷招贴等各种载体上，使用一种或者多种外国文字告知名称、方位、用途、警示警告、限令禁止、指示指令或者简介有关内容等信息的标记。
在公共场所使用外语播报前款规定信息的，参照本规定执行。
外语标识设置涉及广告、地名、党政机关名称的，依照国家有关规定执行。
地域和事项 · 「本规定适用于本市行政区域内公共场所外语标识的设置和相关服务、管理等活动。」
-/
def domain_6b5e15663763_2 : Domain := ⟨"广东省", "广州市", "公共场所外语标识的设置和相关服务、管理等活动", false⟩
def check_6b5e15663763_2 := route domain_6b5e15663763_2
theorem rule_6b5e15663763_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6b5e15663763_2 p c fact other = .included ↔ territory domain_6b5e15663763_2 p c ∧
    fact domain_6b5e15663763_2.subject = .yes ∧ (domain_6b5e15663763_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6b5e15663763_2 p c fact other
example : check_6b5e15663763_2 "广东省" "广州市" (fun _ => .yes) .no = .included := by decide
example : check_6b5e15663763_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6b5e15663763_2 "广东省" "广州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文
第二十条　线路经营协议应当包括下列内容：
（一）线路走向、停靠站点、发车频率、首末班车时间、配备车辆数、车型、车辆载客限额、票价；
（二）经营期限；
（三）经营服务质量标准；
（四）对车辆、客运服务设施、从业人员、安全生产的管理和监督措施；
（五）线路经营许可的变更、延续和终止；
（六）违约责任；
（七）争议解决方式；
（八）双方约定的其他事项。
分项义务 · 「线路经营协议应当包括下列内容：」
-/
def check_ac70a1a9a5c4_20 := review .obligation 8
theorem rule_ac70a1a9a5c4_20 (xs : List Item) :
    check_ac70a1a9a5c4_20 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_ac70a1a9a5c4_20 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_ac70a1a9a5c4_20 (List.replicate 8 .yes) = .clear := by decide
example : check_ac70a1a9a5c4_20 (List.replicate 8 .unknown) = .pending := by decide
example : check_ac70a1a9a5c4_20 (List.replicate 7 .no) = .wrongCount := by decide

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文
第二十五条　公共汽车电车线路经营者投入运营的车辆应当取得车辆运营证。取得车辆运营证的车辆应当具备下列条件：
（一）车辆技术性能符合国家机动车安全标准和运营车辆综合性能技术标准；
（二）符合国家有关使用清洁能源的规定，尾气排放符合本市执行的机动车污染物排放标准；
（三）在车辆内部安装和使用公共交通电子收费、治安视频监控、智能调度设备，但不得影响车辆安全运营；
（四）在规定位置标明公共汽车电车乘车守则、线路走向示意图、票价、服务和投诉电话，设置标识图案及其他服务标志；
（五）法律、法规规定的其他条件。
鼓励公共汽车电车线路经营者在公共汽车电车内部安装和使用电子服务信息发布等设备。
分项义务 · 「取得车辆运营证的车辆应当具备下列条件：」
-/
def check_ac70a1a9a5c4_25 := review .obligation 5
theorem rule_ac70a1a9a5c4_25 (xs : List Item) :
    check_ac70a1a9a5c4_25 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ac70a1a9a5c4_25 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ac70a1a9a5c4_25 (List.replicate 5 .yes) = .clear := by decide
example : check_ac70a1a9a5c4_25 (List.replicate 5 .unknown) = .pending := by decide
example : check_ac70a1a9a5c4_25 (List.replicate 4 .no) = .wrongCount := by decide

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文
第三十一条　公共汽车电车线路经营者应当遵守下列规定：
（一）不得涂改、出租、出借或者转让车辆运营证；
（二）不得擅自改变线路、站点运营；
（三）不得违反本条例规定拒载乘客、中途逐客、滞留车站候客；
（四）按照物价部门核定的票价标准收费，向乘客提供合法有效车票凭证；
（五）使用公共交通电子收费、智能调度、治安视频监控等设备；
（六）保持运营车辆清洁，定期消毒，使其符合国家卫生标准；
（七）按照国家有关规定维修、保养和检测运营车辆，保证车辆整洁、设施完好，车辆性能、尾气排放符合相关技术标准和环保标准；
（八）按照国家有关规定更新运营车辆；
（九）接受公众的监督并受理投诉；
（十）定期向交通行政主管部门填报运营统计报表。
鼓励公共汽车电车线路经营者在公共汽车电车线路运营和管理中应用先进的科学技术和管理方法。
分项义务 · 「公共汽车电车线路经营者应当遵守下列规定：」
-/
def check_ac70a1a9a5c4_31 := review .obligation 10
theorem rule_ac70a1a9a5c4_31 (xs : List Item) :
    check_ac70a1a9a5c4_31 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_ac70a1a9a5c4_31 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_ac70a1a9a5c4_31 (List.replicate 10 .yes) = .clear := by decide
example : check_ac70a1a9a5c4_31 (List.replicate 10 .unknown) = .pending := by decide
example : check_ac70a1a9a5c4_31 (List.replicate 9 .no) = .wrongCount := by decide

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文
第三十八条　公共汽车电车驾驶员在从事驾驶服务时，除应当遵守本条例第三十一条第一款第一项至第五项的规定外，还应当遵守下列规定：
（一）安全文明行车；
（二）按照规定携带和使用证照；
（三）维护乘车秩序，为老、幼、病、残、孕妇及抱婴者提供必要的帮助；
（四）协助、配合公安等行政管理部门查处在公共汽车电车上发生的违法行为；
（五）遇到突发事件危及乘客安全时，应当及时报告公司，必要时还应当报告公安等有关行政管理部门，并疏散乘客。
公共汽车电车驾驶员违反第三十一条第一款第一项至第五项规定的，由公共汽车电车线路经营者依照本条例第五十九条的规定承担法律责任。公共汽车电车线路经营者可以依照劳动合同、公司规章制度追究公共汽车电车驾驶员的责任。
分项义务 · 「公共汽车电车驾驶员在从事驾驶服务时，除应当遵守本条例第三十一条第一款第一项至第五项的规定外，还应当遵守下列规定：」
-/
def check_ac70a1a9a5c4_38 := review .obligation 5
theorem rule_ac70a1a9a5c4_38 (xs : List Item) :
    check_ac70a1a9a5c4_38 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ac70a1a9a5c4_38 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ac70a1a9a5c4_38 (List.replicate 5 .yes) = .clear := by decide
example : check_ac70a1a9a5c4_38 (List.replicate 5 .unknown) = .pending := by decide
example : check_ac70a1a9a5c4_38 (List.replicate 4 .no) = .wrongCount := by decide

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文
第四十条　乘客应当遵守下列规定：
（一）不得携带易燃、易爆、有毒、放射性、腐蚀性、有刺激性气味以及其他危及行车安全的物品乘车；
（二）不得妨碍公共汽车电车驾驶员驾驶、影响行车安全；
（三）不得携带超大、超重、超长或者可能污损车辆、伤害其他乘客的物品；
（四）不得携带除导盲犬、扶助犬外的犬只和其他危及乘客人身安全的动物上车；
（五）不得损坏车辆和车辆上的设施；
（六）不得在车厢内吸烟、随地吐痰、乱扔废弃物；
（七）按规定支付车费、出示有效乘车票证；
（八）醉酒者、精神病患者、学龄前儿童及行动不方便者，应当有成年人陪同乘车；
（九）有序上、下车。
公共汽车电车乘车守则由市交通行政主管部门制定并公布。
提倡乘客主动为老、幼、病、残、孕妇、抱婴者让座。
分项义务 · 「乘客应当遵守下列规定：」
-/
def check_ac70a1a9a5c4_40 := review .obligation 9
theorem rule_ac70a1a9a5c4_40 (xs : List Item) :
    check_ac70a1a9a5c4_40 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_ac70a1a9a5c4_40 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_ac70a1a9a5c4_40 (List.replicate 9 .yes) = .clear := by decide
example : check_ac70a1a9a5c4_40 (List.replicate 9 .unknown) = .pending := by decide
example : check_ac70a1a9a5c4_40 (List.replicate 8 .no) = .wrongCount := by decide

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文
第三条　本条例适用于本市行政区域内公园的规划、建设、管理和服务。
地域和事项 · 「本条例适用于本市行政区域内公园的规划、建设、管理和服务。」
-/
def domain_7f49e8eb3eca_3 : Domain := ⟨"广东省", "广州市", "公园的规划、建设、管理和服务", false⟩
def check_7f49e8eb3eca_3 := route domain_7f49e8eb3eca_3
theorem rule_7f49e8eb3eca_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7f49e8eb3eca_3 p c fact other = .included ↔ territory domain_7f49e8eb3eca_3 p c ∧
    fact domain_7f49e8eb3eca_3.subject = .yes ∧ (domain_7f49e8eb3eca_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_7f49e8eb3eca_3 p c fact other
example : check_7f49e8eb3eca_3 "广东省" "广州市" (fun _ => .yes) .no = .included := by decide
example : check_7f49e8eb3eca_3 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7f49e8eb3eca_3 "广东省" "广州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文
第二十六条　公园管理机构应当履行下列职责：
（一）依据规划和有关规范进行建设和管理，配备相应的管理、技术、保洁、养护和安保人员；
（二）建立健全公园管理制度，根据需要制定公园管理细则和游园须知，并报园林行政主管部门备案；
（三）保持公园设施和绿化景观良好，做好安全管理、卫生保洁，维护正常游览秩序；
（四）管理公园内文娱健身、配套商业服务等活动；
（五）负责动植物保护；
（六）制止破坏公园财物和景观的行为，依法要求责任人赔偿；
（七）鼓励、支持并引导公众、志愿者参与公园管理服务志愿活动；
（八）园林行政主管部门规定的其他职责。
分项义务 · 「公园管理机构应当履行下列职责：」
-/
def check_7f49e8eb3eca_26 := review .obligation 8
theorem rule_7f49e8eb3eca_26 (xs : List Item) :
    check_7f49e8eb3eca_26 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_7f49e8eb3eca_26 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_7f49e8eb3eca_26 (List.replicate 8 .yes) = .clear := by decide
example : check_7f49e8eb3eca_26 (List.replicate 8 .unknown) = .pending := by decide
example : check_7f49e8eb3eca_26 (List.replicate 7 .no) = .wrongCount := by decide

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文
第二十九条　在严格管理区内携带犬只进行户外活动时，应当遵守下列规定：
（一）用犬绳牵领犬只；
（二）为犬只佩戴犬牌；
（三）避让行人尤其是老年人、残疾人、孕妇和儿童；
（四）制止犬只吠叫和攻击行为；
（五）即时清理犬只的粪便；
（六）不得由未成年人单独携带。
用犬绳牵领时，犬只体重不满二十公斤的，应当用长度为两米以下的犬绳；犬只体重二十公斤以上的，应当用长度为一点五米以下的犬绳，并为犬只佩戴口嚼或者口罩，由成年人牵领。
城市管理综合执法部门在公共场所发现违反本条第一款、第二款规定携带犬只进行户外活动的，应当予以制止，并告知公安机关处理。
分项义务 · 「在严格管理区内携带犬只进行户外活动时，应当遵守下列规定：」
-/
def check_c559b71113f0_29 := review .obligation 6
theorem rule_c559b71113f0_29 (xs : List Item) :
    check_c559b71113f0_29 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c559b71113f0_29 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c559b71113f0_29 (List.replicate 6 .yes) = .clear := by decide
example : check_c559b71113f0_29 (List.replicate 6 .unknown) = .pending := by decide
example : check_c559b71113f0_29 (List.replicate 5 .no) = .wrongCount := by decide

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文
第二条　本条例适用于本市行政区域内养老服务及其监督管理工作。
地域和事项 · 「本条例适用于本市行政区域内养老服务及其监督管理工作。」
-/
def domain_9082bdd79955_2 : Domain := ⟨"广东省", "广州市", "养老服务及其监督管理工作", false⟩
def check_9082bdd79955_2 := route domain_9082bdd79955_2
theorem rule_9082bdd79955_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9082bdd79955_2 p c fact other = .included ↔ territory domain_9082bdd79955_2 p c ∧
    fact domain_9082bdd79955_2.subject = .yes ∧ (domain_9082bdd79955_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9082bdd79955_2 p c fact other
example : check_9082bdd79955_2 "广东省" "广州市" (fun _ => .yes) .no = .included := by decide
example : check_9082bdd79955_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9082bdd79955_2 "广东省" "广州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广州市劳动关系三方协商规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128587b7e17cf
原文
第二条　本规定适用于本市行政区域内区以上人民政府劳动行政主管部门会同工会和企业方面代表建立劳动关系三方协商会议制度，共同研究解决劳动关系方面重大问题、协调劳动关系集体协商争议等方面的活动。
地域和事项 · 「本规定适用于本市行政区域内区以上人民政府劳动行政主管部门会同工会和企业方面代表建立劳动关系三方协商会议制度，共同研究解决劳动关系方面重大问题、协调劳动关系集体协商争议等方面的活动。」
-/
def domain_a711f98c7327_2 : Domain := ⟨"广东省", "广州市", "区以上人民政府劳动行政主管部门会同工会和企业方面代表建立劳动关系三方协商会议制度，共同研究解决劳动关系方面重大问题、协调劳动关系集体协商争议等方面的活动", false⟩
def check_a711f98c7327_2 := route domain_a711f98c7327_2
theorem rule_a711f98c7327_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a711f98c7327_2 p c fact other = .included ↔ territory domain_a711f98c7327_2 p c ∧
    fact domain_a711f98c7327_2.subject = .yes ∧ (domain_a711f98c7327_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a711f98c7327_2 p c fact other
example : check_a711f98c7327_2 "广东省" "广州市" (fun _ => .yes) .no = .included := by decide
example : check_a711f98c7327_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a711f98c7327_2 "广东省" "广州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广州市劳动关系三方协商规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128587b7e17cf
原文
第八条　市、区三方协商会议主要履行下列职责：
（一）研究分析本行政区域的劳动关系状况及发展趋势，对最低工资、工作时间和休息休假、社会保障等带有全局性的劳动关系方面的重大问题进行协商，提出政策性意见和建议；
（二）促进调整劳动关系方面的法律、法规、规章和政策在本行政区域的实施，对制定、修改劳动关系方面的法律、法规、规章和政策提出意见和建议；
（三）对本行政区域具有重大影响的集体劳动争议进行调查研究，提出预防和解决劳动争议的意见和建议；
（四）推进集体协商和集体合同制度在本行政区域实施；
（五）推进本行政区域的用人单位与劳动者通过工资集体协商，建立和完善合理工资形成机制、工资正常调整机制和工资支付保障机制；
（六）定期向同级人民政府提出制定区域或者行业内企业工资指导线的建议；
（七）指导本行政区域的劳动关系双方依法开展集体协商，对用人单位与劳动者发生的劳动关系集体协商争议进行调停；
（八）依法维护本行政区域劳动关系集体协商代表的权益；
（九）法律、法规规定的其他职责。
市三方协商会议应当指导和督促区三方协商会议开展工作。
分项义务 · 「市、区三方协商会议主要履行下列职责：」
-/
def check_a711f98c7327_8 := review .obligation 9
theorem rule_a711f98c7327_8 (xs : List Item) :
    check_a711f98c7327_8 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_a711f98c7327_8 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_a711f98c7327_8 (List.replicate 9 .yes) = .clear := by decide
example : check_a711f98c7327_8 (List.replicate 9 .unknown) = .pending := by decide
example : check_a711f98c7327_8 (List.replicate 8 .no) = .wrongCount := by decide

/- 《广州市劳动关系三方协商规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128587b7e17cf
原文
第二十二条　调停员应当履行下列职责：
（一）调查了解用人单位与劳动者进行集体协商和签订集体合同过程中产生争议的情况，分析和评估事态；
（二）组织劳动关系双方平等、有序协商，或者参与政府组织的劳动关系双方协商；
（三）提出争议解决建议，帮助当事人自愿达成调停协议；
（四）向三方协商会议办公室报告调停情况。
分项义务 · 「调停员应当履行下列职责：」
-/
def check_a711f98c7327_22 := review .obligation 4
theorem rule_a711f98c7327_22 (xs : List Item) :
    check_a711f98c7327_22 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_a711f98c7327_22 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_a711f98c7327_22 (List.replicate 4 .yes) = .clear := by decide
example : check_a711f98c7327_22 (List.replicate 4 .unknown) = .pending := by decide
example : check_a711f98c7327_22 (List.replicate 3 .no) = .wrongCount := by decide

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文
第十条　南沙新区管理机构在南沙新区行使市人民政府相应的管理权限，依法履行下列职责：
（一）根据南沙新区建设和发展的需要制定相关文件；
（二）根据工作职能需要，按照协调、精简、高效的原则，设置和调整相应的工作机构；
（三）组织编制和实施南沙新区总体规划，审批控制性详细规划；
（四）编制南沙新区土地利用总体规划，对南沙新区的土地利用依法实施管理；
（五）管理南沙新区的发展改革、经贸、科技和信息化、财政、人力资源和社会保障、国土、房管、环保、建设、审计、国有资产监管、规划、统计、工商、教育、卫生、民政、知识产权、旅游、农业、林业和园林、水务等工作；
（六）法律、法规规定的其他职责。
南沙新区管理机构根据国务院及其行政管理部门、省人民政府及其行政管理部门的决定，行使其委托、下放或者以其他方式交由南沙新区管理机构行使的行政管理权。
市人民政府应当在本条例施行之日起一年内制定交由南沙新区管理机构行使的市级审批权限、执法权限目录并明确南沙新区管理机构的其他具体行政管理职责、公共服务的范围以及市人民政府各有关行政管理部门在南沙新区的职责，向社会公布。交由南沙新区管理机构行使的市级审批权限和执法权限原则上不得收回。
分项义务 · 「南沙新区管理机构在南沙新区行使市人民政府相应的管理权限，依法履行下列职责：」
-/
def check_2779f59e98d6_10 := review .obligation 6
theorem rule_2779f59e98d6_10 (xs : List Item) :
    check_2779f59e98d6_10 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_2779f59e98d6_10 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_2779f59e98d6_10 (List.replicate 6 .yes) = .clear := by decide
example : check_2779f59e98d6_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_2779f59e98d6_10 (List.replicate 5 .no) = .wrongCount := by decide

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文
第二条　本规定适用于本市行政区域内博物馆的设立、管理和服务等活动。
本规定所称博物馆包括国有博物馆和非国有博物馆。国有博物馆包括利用或者主要利用财政性资金、其他国有资产设立的博物馆。
地域和事项 · 「本规定适用于本市行政区域内博物馆的设立、管理和服务等活动。」
-/
def domain_a7d4bffbd845_2 : Domain := ⟨"广东省", "广州市", "博物馆的设立、管理和服务等活动", false⟩
def check_a7d4bffbd845_2 := route domain_a7d4bffbd845_2
theorem rule_a7d4bffbd845_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a7d4bffbd845_2 p c fact other = .included ↔ territory domain_a7d4bffbd845_2 p c ∧
    fact domain_a7d4bffbd845_2.subject = .yes ∧ (domain_a7d4bffbd845_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a7d4bffbd845_2 p c fact other
example : check_a7d4bffbd845_2 "广东省" "广州市" (fun _ => .yes) .no = .included := by decide
example : check_a7d4bffbd845_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a7d4bffbd845_2 "广东省" "广州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文
第三十四条　博物馆参观人员应当遵守下列规定：
（一）爱护博物馆的展品、设备、设施，不得损毁；
（二）服从博物馆的管理，遵守公共秩序，不得在博物馆内追逐打闹、高声喧哗；
（三）未经允许，不得在展厅内摄像或者使用闪光灯拍摄，不得触摸展品；
（四）不得将动物带入博物馆，但法律、法规另有规定的除外；
（五）遵守博物馆明示的其他规章制度。
博物馆参观人员违反前款规定的，博物馆工作人员应当予以劝阻、制止；情节严重的，应当及时报告有关行政管理部门。
分项义务 · 「博物馆参观人员应当遵守下列规定：」
-/
def check_a7d4bffbd845_34 := review .obligation 5
theorem rule_a7d4bffbd845_34 (xs : List Item) :
    check_a7d4bffbd845_34 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_a7d4bffbd845_34 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_a7d4bffbd845_34 (List.replicate 5 .yes) = .clear := by decide
example : check_a7d4bffbd845_34 (List.replicate 5 .unknown) = .pending := by decide
example : check_a7d4bffbd845_34 (List.replicate 4 .no) = .wrongCount := by decide

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文
第二条　本条例适用于本市行政区域内历史文化名城的规划、保护、利用和管理等相关活动。
地域和事项 · 「本条例适用于本市行政区域内历史文化名城的规划、保护、利用和管理等相关活动。」
-/
def domain_f9130055c8cc_2 : Domain := ⟨"广东省", "广州市", "历史文化名城的规划、保护、利用和管理等相关活动", false⟩
def check_f9130055c8cc_2 := route domain_f9130055c8cc_2
theorem rule_f9130055c8cc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f9130055c8cc_2 p c fact other = .included ↔ territory domain_f9130055c8cc_2 p c ∧
    fact domain_f9130055c8cc_2.subject = .yes ∧ (domain_f9130055c8cc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f9130055c8cc_2 p c fact other
example : check_f9130055c8cc_2 "广东省" "广州市" (fun _ => .yes) .no = .included := by decide
example : check_f9130055c8cc_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f9130055c8cc_2 "广东省" "广州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692ed91aa22bf
原文
第二条　本条例适用于本市行政区域内预防和制止餐饮浪费行为以及相关宣传教育、监督管理等活动。
地域和事项 · 「本条例适用于本市行政区域内预防和制止餐饮浪费行为以及相关宣传教育、监督管理等活动。」
-/
def domain_dda2d2695802_2 : Domain := ⟨"广东省", "广州市", "预防和制止餐饮浪费行为以及相关宣传教育、监督管理等活动", false⟩
def check_dda2d2695802_2 := route domain_dda2d2695802_2
theorem rule_dda2d2695802_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dda2d2695802_2 p c fact other = .included ↔ territory domain_dda2d2695802_2 p c ∧
    fact domain_dda2d2695802_2.subject = .yes ∧ (domain_dda2d2695802_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dda2d2695802_2 p c fact other
example : check_dda2d2695802_2 "广东省" "广州市" (fun _ => .yes) .no = .included := by decide
example : check_dda2d2695802_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dda2d2695802_2 "广东省" "广州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文
第四十二条　建设项目应当严格执行规划条件，不得改变用地性质，不得提高容积率，不得降低绿地率，不得减少基础设施和公共服务配套设施。
具有下列情形之一的，建设单位和个人可以依法向市规划和自然资源行政主管部门申请按照详细规划、依程序调整规划条件，涉及建设用地使用权出让合同的，一并办理出让合同变更手续：
（一）因国土空间规划修改导致地块开发条件变化的；
（二）因国家和省重大项目建设需要的；
（三）因基础设施、公共服务设施和公共安全设施建设需要的；
（四）因符合产业政策和规划导向的工业类项目建设需要的；
（五）法律、法规规定的其他情形。
前款规定情形涉及用地性质变更为商品住宅、划拨用地变更为经营性用途或者出让合同约定收回国有建设用地使用权的，不得按照前款规定调整规划条件。
列举情形之一 · 「具有下列情形之一的，建设单位和个人可以依法向市规划和自然资源行政主管部门申请按照详细规划、依程序调整规划条件，涉及建设用地使用权出让合同的，一并办理出让合同变更手续：」
-/
def check_394abda6a156_42 := review .alternative 5
theorem rule_394abda6a156_42 (xs : List Item) :
    check_394abda6a156_42 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_394abda6a156_42 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_394abda6a156_42 (List.replicate 5 .no) = .clear := by decide
example : check_394abda6a156_42 (List.replicate 5 .unknown) = .pending := by decide
example : check_394abda6a156_42 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文
第四十六条　有下列情形之一的，建设单位和个人应当向建设项目所在地镇人民政府、区人民政府指定单位提交土地使用证明文件、建设工程设计方案、村民委员会或者农村集体经济组织的意见等材料，申请办理乡村建设规划许可证：
（一）在村庄规划确定的建设用地范围内，进行乡村公共设施或者公益事业建设；
（二）在村庄规划确定的建设用地范围内，村民经批准使用宅基地进行村民住宅建设。
符合农用地转为建设用地、建设用地使用权供应、乡村建设规划管理要求的，市规划和自然资源行政主管部门核发乡村建设规划许可证；符合前款第二项规定情形的，市规划和自然资源行政主管部门可以依法委托相关部门核发。
列举情形之一 · 「有下列情形之一的，建设单位和个人应当向建设项目所在地镇人民政府、区人民政府指定单位提交土地使用证明文件、建设工程设计方案、村民委员会或者农村集体经济组织的意见等材料，申请办理乡村建设规划许可证：」
-/
def check_394abda6a156_46 := review .alternative 2
theorem rule_394abda6a156_46 (xs : List Item) :
    check_394abda6a156_46 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_394abda6a156_46 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_394abda6a156_46 (List.replicate 2 .no) = .clear := by decide
example : check_394abda6a156_46 (List.replicate 2 .unknown) = .pending := by decide
example : check_394abda6a156_46 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《广州市地名管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b82a59f7b0106
原文
第二条　本规定适用于本市行政区域内地名规划的编制与实施，地名的命名、更名和销名，标准地名的使用，地名标志的设置与管理，地名文化的保护，地名公共服务等活动。
地域和事项 · 「本规定适用于本市行政区域内地名规划的编制与实施，地名的命名、更名和销名，标准地名的使用，地名标志的设置与管理，地名文化的保护，地名公共服务等活动。」
-/
def domain_0bddd17f4d7f_2 : Domain := ⟨"广东省", "广州市", "地名规划的编制与实施，地名的命名、更名和销名，标准地名的使用，地名标志的设置与管理，地名文化的保护，地名公共服务等活动", false⟩
def check_0bddd17f4d7f_2 := route domain_0bddd17f4d7f_2
theorem rule_0bddd17f4d7f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0bddd17f4d7f_2 p c fact other = .included ↔ territory domain_0bddd17f4d7f_2 p c ∧
    fact domain_0bddd17f4d7f_2.subject = .yes ∧ (domain_0bddd17f4d7f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0bddd17f4d7f_2 p c fact other
example : check_0bddd17f4d7f_2 "广东省" "广州市" (fun _ => .yes) .no = .included := by decide
example : check_0bddd17f4d7f_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0bddd17f4d7f_2 "广东省" "广州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广州市地名管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b82a59f7b0106
原文
第十六条　设置地名标志或者其他具有导向作用的辅助标志时，应当符合下列要求：
（一）居民地名称标志应当设置在主要出入口处；
（二）道路名称标志应当设置在道路起止点、交叉口处，起止点之间设置地名标志的数量要适度、合理；
（三）建筑物、住宅区的名称标志、门楼号牌应当设置在面向主要道路的明显位置；
（四）山、岛、湿地、湖、河、涌等自然地理实体名称标志,应当设置在所处的主要道路旁或者该自然地理实体的明显位置；
（五）公共场所、专业设施的名称标志，应当设置在面向主要道路的明显位置。
分项义务 · 「设置地名标志或者其他具有导向作用的辅助标志时，应当符合下列要求：」
-/
def check_0bddd17f4d7f_16 := review .obligation 5
theorem rule_0bddd17f4d7f_16 (xs : List Item) :
    check_0bddd17f4d7f_16 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_0bddd17f4d7f_16 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_0bddd17f4d7f_16 (List.replicate 5 .yes) = .clear := by decide
example : check_0bddd17f4d7f_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_0bddd17f4d7f_16 (List.replicate 4 .no) = .wrongCount := by decide

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文
第六十一条　市人民政府提出的地方性法规案，除应当符合本办法第六十条第一款规定的提案材料要求以外，还应当符合下列条件：
（一）制度规范符合本市地方性法规立法权限；
（二）政府部门职责明确；
（三）已对拟解决的主要问题或者对拟确立的主要制度提出合理、可行方案。
常务委员会收到提案后，有关的专门委员会应当对前款规定的提案条件进行审核，发现明显不符合的，及时告知提案人修改完善；修改后仍不符合的，有关的专门委员会应当在常务委员会会议第一次审议地方性法规案前，向主任会议报告。
分项义务 · 「市人民政府提出的地方性法规案，除应当符合本办法第六十条第一款规定的提案材料要求以外，还应当符合下列条件：」
-/
def check_c864b564e634_61 := review .obligation 3
theorem rule_c864b564e634_61 (xs : List Item) :
    check_c864b564e634_61 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_c864b564e634_61 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_c864b564e634_61 (List.replicate 3 .yes) = .clear := by decide
example : check_c864b564e634_61 (List.replicate 3 .unknown) = .pending := by decide
example : check_c864b564e634_61 (List.replicate 2 .no) = .wrongCount := by decide

/- 《广州市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4ce617317377
原文
第二条　本条例适用于本市行政区域内的城中村改造及其监督、管理等活动。
本条例所称城中村，是指位于城镇开发边界范围内失去或者基本失去耕地，实行村民自治和农村集体所有制的建成区域，以及集体土地已征为国有、已完成撤村改制，但原农村集体经济组织继受单位及原村民保留使用的低效建设用地范围内的建成区域。
城中村改造的具体范围由市人民政府根据国民经济和社会发展规划、国土空间规划划定并向社会公布。
地域和事项 · 「本条例适用于本市行政区域内的城中村改造及其监督、管理等活动。」
-/
def domain_b0f3d1000090_2 : Domain := ⟨"广东省", "广州市", "的城中村改造及其监督、管理等活动", false⟩
def check_b0f3d1000090_2 := route domain_b0f3d1000090_2
theorem rule_b0f3d1000090_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b0f3d1000090_2 p c fact other = .included ↔ territory domain_b0f3d1000090_2 p c ∧
    fact domain_b0f3d1000090_2.subject = .yes ∧ (domain_b0f3d1000090_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b0f3d1000090_2 p c fact other
example : check_b0f3d1000090_2 "广东省" "广州市" (fun _ => .yes) .no = .included := by decide
example : check_b0f3d1000090_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b0f3d1000090_2 "广东省" "广州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广州市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a54a0093a
原文
第二十条　城市管理综合执法机关实施先行登记保存，应当当场制作清单并交付当事人。清单应当由城市管理综合执法人员和当事人签名或者盖章。
先行登记保存的清单应当载明下列事项：
（一）当事人姓名或者名称、地址；
（二）先行登记保存的工具和其他物品的名称、种类、规格、数量和完好程度；
（三）当事人领回工具和其他物品的条件；
（四）行政机关的名称、印章和日期。
分项义务 · 「先行登记保存的清单应当载明下列事项：」
-/
def check_cc21165aaf13_20 := review .obligation 4
theorem rule_cc21165aaf13_20 (xs : List Item) :
    check_cc21165aaf13_20 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_cc21165aaf13_20 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_cc21165aaf13_20 (List.replicate 4 .yes) = .clear := by decide
example : check_cc21165aaf13_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_cc21165aaf13_20 (List.replicate 3 .no) = .wrongCount := by decide

/- 《广州市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a54a0093a
原文
第二十四条　城市管理综合执法机关依法实施查封、扣押的，应当制作清单和查封、扣押决定书并当场交付当事人。清单应当记明被查封、扣押的工具和其他物品的名称、种类、规格、数量和完好程度等，由城市管理综合执法人员和当事人签名或盖章。
查封、扣押决定书应当载明下列事项：
（一）当事人姓名或者名称、地址；
（二）查封、扣押的理由和依据；
（三）查封、扣押物品的名称、数量和期限；
（四）申请行政复议或者提起行政诉讼的途径和期限；
（五）行政机关的名称、印章和日期。
分项义务 · 「查封、扣押决定书应当载明下列事项：」
-/
def check_cc21165aaf13_24 := review .obligation 5
theorem rule_cc21165aaf13_24 (xs : List Item) :
    check_cc21165aaf13_24 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_cc21165aaf13_24 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_cc21165aaf13_24 (List.replicate 5 .yes) = .clear := by decide
example : check_cc21165aaf13_24 (List.replicate 5 .unknown) = .pending := by decide
example : check_cc21165aaf13_24 (List.replicate 4 .no) = .wrongCount := by decide

/- 《广州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6dcb13637e8
原文
第二条　本条例适用于本市行政区域内城市轨道交通的规划、建设、运营、综合开发及相关的管理活动。
本条例所称城市轨道交通，是指地铁、轻轨、有轨电车等城市轨道公共客运系统。
城市轨道交通设施包括城市轨道交通的路基、轨道、隧道、高架道路（含桥梁）、车站（含出入口、通道）、通风亭、车辆基地及控制中心、场站、车辆、机电设备、供电系统、通信信号系统及其附属设施等。
地域和事项 · 「本条例适用于本市行政区域内城市轨道交通的规划、建设、运营、综合开发及相关的管理活动。」
-/
def domain_bd6d64d17615_2 : Domain := ⟨"广东省", "广州市", "城市轨道交通的规划、建设、运营、综合开发及相关的管理活动", false⟩
def check_bd6d64d17615_2 := route domain_bd6d64d17615_2
theorem rule_bd6d64d17615_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bd6d64d17615_2 p c fact other = .included ↔ territory domain_bd6d64d17615_2 p c ∧
    fact domain_bd6d64d17615_2.subject = .yes ∧ (domain_bd6d64d17615_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bd6d64d17615_2 p c fact other
example : check_bd6d64d17615_2 "广东省" "广州市" (fun _ => .yes) .no = .included := by decide
example : check_bd6d64d17615_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bd6d64d17615_2 "广东省" "广州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6dcb13637e8
原文
第十四条　作业单位或者个人在城市轨道交通控制保护区内进行第十三条第一款所列活动前，应当会同城市轨道交通经营单位制定城市轨道交通安全防护方案和应急预案，并在实施阶段严格落实相关保护措施。按照相关技术规范对城市轨道交通设施安全有重大影响的作业，作业单位或者个人应当采取下列措施：
（一）开展对城市轨道交通的安全评估，并会同城市轨道交通经营单位组织专家对城市轨道交通安全防护方案和应急预案进行论证；
（二）与城市轨道交通经营单位签订安全生产管理协议；
（三）作业实施过程中委托有资质的单位对作业影响的城市轨道交通区域进行动态监测和安全监控。
城市轨道交通经营单位可以进入施工现场查看，发现施工活动危及或者可能危及城市轨道交通设施安全的，应当要求作业单位或者个人停止作业并采取相应的安全措施。作业单位或者个人拒不配合城市轨道交通经营单位巡查、拒不停止作业或者不采取相应的安全保护或者应急措施的，城市轨道交通经营单位应当报告市交通运输行政主管部门或者其他有关部门。市交通运输行政主管部门或者其他有关部门应当对城市轨道交通经营单位报告的情况进行核查并依法处理。
市、区人民政府应当将城市轨道交通纳入本地区安全监管体系。有关部门发现城市轨道交通控制保护区内有违规勘探、违法建设等危及或者可能危及城市轨道交通运营安全作业的，应当按照职责依法处理或者报交通运输行政主管部门等有关部门处理，并及时告知城市轨道交通经营单位。构成重大事故隐患的，在隐患排除前或者排除过程中无法保证安全时，市交通运输行政主管部门或者其他有关部门应当责令停止作业，重大事故隐患排除并经市交通运输行政主管部门复核后，方可恢复作业。
分项义务 · 「按照相关技术规范对城市轨道交通设施安全有重大影响的作业，作业单位或者个人应当采取下列措施：」
-/
def check_bd6d64d17615_14 := review .obligation 3
theorem rule_bd6d64d17615_14 (xs : List Item) :
    check_bd6d64d17615_14 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_bd6d64d17615_14 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_bd6d64d17615_14 (List.replicate 3 .yes) = .clear := by decide
example : check_bd6d64d17615_14 (List.replicate 3 .unknown) = .pending := by decide
example : check_bd6d64d17615_14 (List.replicate 2 .no) = .wrongCount := by decide

/- 《广州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6dcb13637e8
原文
第十七条　城市轨道交通经营单位应当履行下列职责：
（一）向社会公布运营服务质量承诺，报市交通运输行政主管部门备案，并定期报告履行情况；
（二）建立健全管理制度，做好城市轨道交通设施设备的检查维护，确保其正常运行和使用；
（三）建立公共卫生管理制度，健全卫生档案，落实卫生管理措施，保持车站、车厢的整洁卫生，保证车站、车厢等公共场所的空气质量和卫生状况符合国家卫生标准；
（四）依照国家有关标准落实污染防治措施，减少通风亭运行和地面线路列车运营时的噪声污染；
（五）保持出入口、通道的畅通，根据国家有关标准的要求，设置导向、安全、消防、疏散等各类指引和警示标志；
（六）在车站醒目位置公布首末班车行车时间、列车运行状况提示和换乘指示，列车因故延误或者调整首末班车行车时间的，应当及时向乘客告示；
（七）定期对本单位从事城市轨道交通驾驶、调度等岗位的工作人员和参与救援的工作人员进行培训和考核；
（八）合理配置岗位工作人员，维护车站和列车内秩序，及时有序疏导客流；
（九）合理设置自动售票检票设备和乘客服务窗口；
（十）为老、弱、病、残、孕和携带婴幼儿的乘客提供便利服务，并在列车内设置专座；
（十一）合理配置车站卫生间、母婴设施以及急救药箱、自动体外除颤仪等；
（十二）在列车、车站醒目位置设置紧急求助按钮、公布紧急求助电话，及时响应乘客需求；
（十三）法律、法规规定的其他职责。
分项义务 · 「城市轨道交通经营单位应当履行下列职责：」
-/
def check_bd6d64d17615_17 := review .obligation 13
theorem rule_bd6d64d17615_17 (xs : List Item) :
    check_bd6d64d17615_17 xs = .unmet ↔ xs.length = 13 ∧ Item.no ∈ xs :=
  finding_iff .obligation 13 xs
example : check_bd6d64d17615_17 (.no :: List.replicate 12 .unknown) = .unmet := by decide
example : check_bd6d64d17615_17 (List.replicate 13 .yes) = .clear := by decide
example : check_bd6d64d17615_17 (List.replicate 13 .unknown) = .pending := by decide
example : check_bd6d64d17615_17 (List.replicate 12 .no) = .wrongCount := by decide

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文
第十一条　有下列情形之一，申请房地产登记的，除本条第二款和本办法第四十一条第三款、第四十九条第三款规定的情形以外，应当由有关当事人双方共同申请：
（一）买卖；
（二）交换；
（三）赠与；
（四）抵押；
（五）法律、法规规定的其他情形。
受赠人可以凭经公证的赠与合同单方申请房地产登记。
列举情形之一 · 「有下列情形之一，申请房地产登记的，除本条第二款和本办法第四十一条第三款、第四十九条第三款规定的情形以外，应当由有关当事人双方共同申请：」
-/
def check_05334fdfe300_11 := review .alternative 5
theorem rule_05334fdfe300_11 (xs : List Item) :
    check_05334fdfe300_11 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_05334fdfe300_11 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_05334fdfe300_11 (List.replicate 5 .no) = .clear := by decide
example : check_05334fdfe300_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_05334fdfe300_11 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文
第十九条　有下列情形之一的，自然资源行政主管部门应当作出不予登记的决定：
（一）申请人不能提供合法、有效的房地产权属来源证明的；
（二）申请登记的权利与房地产权属来源证明不一致的；
（三）申请登记事项与房地产登记簿记载冲突的，但已确定房地产登记簿记载有误的更正登记除外；
（四）土地使用权未经初始登记，申请与该土地相关的其他房地产权登记的；
（五）房屋所有权未经初始登记，申请与该房屋相关的其他房地产权登记的，但依据本办法规定申请预告登记的情形除外；
（六）房地产权属纠纷尚在诉讼或者仲裁过程中的；
（七）违法建设未经依法处理的；
（八）申请标的物为临时建筑的；
（九）房地产被依法没收或者被政府依法收回，原房地产权利人申请登记的；
（十）房地产权利被司法机关、行政机关依法以查封等形式限制的；
（十一）法律、法规规定的其他应当不予登记的情形。
自然资源行政主管部门作出不予登记决定的，应当制作不予登记决定书并送达当事人，退还当事人提交的申请登记材料。不予登记决定书应当说明不予登记的理由。
不予登记情形消除的，当事人可以重新申请房地产登记。
列举情形之一 · 「有下列情形之一的，自然资源行政主管部门应当作出不予登记的决定：」
-/
def check_05334fdfe300_19 := review .alternative 11
theorem rule_05334fdfe300_19 (xs : List Item) :
    check_05334fdfe300_19 xs = .matched ↔ xs.length = 11 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 11 xs
example : check_05334fdfe300_19 (.yes :: List.replicate 10 .unknown) = .matched := by decide
example : check_05334fdfe300_19 (List.replicate 11 .no) = .clear := by decide
example : check_05334fdfe300_19 (List.replicate 11 .unknown) = .pending := by decide
example : check_05334fdfe300_19 (List.replicate 10 .yes) = .wrongCount := by decide

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文
第二十六条　权利人申请土地使用权初始登记的，应当提交下列材料：
（一）申请书；
（二）身份证明；
（三）土地权属来源证明；
（四）地籍图。
以出让方式取得的土地使用权年限届满后自动续期或者经批准续期的，权利人应当重新申请土地使用权登记。
分项义务 · 「权利人申请土地使用权初始登记的，应当提交下列材料：」
-/
def check_05334fdfe300_26 := review .obligation 4
theorem rule_05334fdfe300_26 (xs : List Item) :
    check_05334fdfe300_26 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_05334fdfe300_26 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_05334fdfe300_26 (List.replicate 4 .yes) = .clear := by decide
example : check_05334fdfe300_26 (List.replicate 4 .unknown) = .pending := by decide
example : check_05334fdfe300_26 (List.replicate 3 .no) = .wrongCount := by decide

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文
第三十六条　申请房地产抵押权设定登记，应当提交下列材料：
（一）申请书；
（二）身份证明；
（三）房地产权证书；
（四）抵押担保的主债权合同；
（五）抵押合同。
分项义务 · 「申请房地产抵押权设定登记，应当提交下列材料：」
-/
def check_05334fdfe300_36 := review .obligation 5
theorem rule_05334fdfe300_36 (xs : List Item) :
    check_05334fdfe300_36 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_05334fdfe300_36 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_05334fdfe300_36 (List.replicate 5 .yes) = .clear := by decide
example : check_05334fdfe300_36 (List.replicate 5 .unknown) = .pending := by decide
example : check_05334fdfe300_36 (List.replicate 4 .no) = .wrongCount := by decide

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文
第四十三条　申请预购商品房抵押权预告登记，当事人应当提交下列材料：
（一）申请书；
（二）身份证明；
（三）预告登记证明书；
（四）抵押担保的主债权合同；
（五）抵押合同。
预购商品房抵押权发生转让的，申请预告登记时，除提交前款规定的材料外，还应当提交转让合同。
预购商品房未经预告登记的，不予办理预购商品房抵押权的预告登记。
分项义务 · 「申请预购商品房抵押权预告登记，当事人应当提交下列材料：」
-/
def check_05334fdfe300_43 := review .obligation 5
theorem rule_05334fdfe300_43 (xs : List Item) :
    check_05334fdfe300_43 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_05334fdfe300_43 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_05334fdfe300_43 (List.replicate 5 .yes) = .clear := by decide
example : check_05334fdfe300_43 (List.replicate 5 .unknown) = .pending := by decide
example : check_05334fdfe300_43 (List.replicate 4 .no) = .wrongCount := by decide

/- 《广州市妇女权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b9662bbf4dfa
原文
第四条　市、区人民政府妇女儿童工作委员会是同级人民政府的妇女权益保障机构，履行下列职责：
（一）组织宣传男女平等基本国策以及保障妇女权益的法律、法规、规章和政策；
（二）调查、研究妇女权益保障工作的重大问题并且进行工作安排；
（三）组织、协调、指导、督促同级人民政府有关行政管理部门做好妇女权益保障工作，定期向同级人民政府报告妇女权益保障工作的情况；
（四）接受对侵害妇女权益行为的投诉、举报，督促同级人民政府有关行政管理部门依法查处侵害妇女权益的行为；
（五）表彰、奖励在妇女权益保障工作中成绩显著的组织和个人；
（六）法律、法规和规章规定的其他应当由妇女儿童工作委员会履行的职责。
市、区妇女儿童工作委员会的日常办事机构设在同级妇女联合会，工作经费列入同级人民政府财政预算。
分项义务 · 「市、区人民政府妇女儿童工作委员会是同级人民政府的妇女权益保障机构，履行下列职责：」
-/
def check_9b8b8c0ce158_4 := review .obligation 6
theorem rule_9b8b8c0ce158_4 (xs : List Item) :
    check_9b8b8c0ce158_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_9b8b8c0ce158_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_9b8b8c0ce158_4 (List.replicate 6 .yes) = .clear := by decide
example : check_9b8b8c0ce158_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_9b8b8c0ce158_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《广州市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4ae65283527
原文
第二条　本条例适用于本市行政区域内学校安全的教育、管理、应急处置与事故预防、处理等工作。
本条例所称学校，是指幼儿园、普通中小学校、中等职业学校、技工学校、特殊教育学校、专门学校。
地域和事项 · 「本条例适用于本市行政区域内学校安全的教育、管理、应急处置与事故预防、处理等工作。」
-/
def domain_ae4730b3c2da_2 : Domain := ⟨"广东省", "广州市", "学校安全的教育、管理、应急处置与事故预防、处理等工作", false⟩
def check_ae4730b3c2da_2 := route domain_ae4730b3c2da_2
theorem rule_ae4730b3c2da_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ae4730b3c2da_2 p c fact other = .included ↔ territory domain_ae4730b3c2da_2 p c ∧
    fact domain_ae4730b3c2da_2.subject = .yes ∧ (domain_ae4730b3c2da_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ae4730b3c2da_2 p c fact other
example : check_ae4730b3c2da_2 "广东省" "广州市" (fun _ => .yes) .no = .included := by decide
example : check_ae4730b3c2da_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ae4730b3c2da_2 "广东省" "广州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广州市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4ae65283527
原文
第四十三条　学校主管部门应当进行安全教育和培训，履行下列职责：
（一）负责统筹制定学校安全教育规划和实施计划，指导学校有针对性地开展学生安全教育和应急演练；
（二）组织开展学校安全教育课题研究；
（三）开发与学生年龄、学段相适应的基本安全知识、避险逃生能力和自救互救技能等学校安全教育课程；
（四）制订学校安全教育评价标准，并将其列为学校督导评估和校长、园长评价指标之一；
（五）将学校安全教育列入学校教师继续教育培训计划，并分层次组织培训。
分项义务 · 「学校主管部门应当进行安全教育和培训，履行下列职责：」
-/
def check_ae4730b3c2da_43 := review .obligation 5
theorem rule_ae4730b3c2da_43 (xs : List Item) :
    check_ae4730b3c2da_43 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ae4730b3c2da_43 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ae4730b3c2da_43 (List.replicate 5 .yes) = .clear := by decide
example : check_ae4730b3c2da_43 (List.replicate 5 .unknown) = .pending := by decide
example : check_ae4730b3c2da_43 (List.replicate 4 .no) = .wrongCount := by decide

/- 《广州市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4ae65283527
原文
第四十四条　学校应当加强学生安全意识的建立，基本安全知识技能的掌握和安全行为的形成，并履行下列职责：
（一）将防范诈骗、溺水、欺凌、暴力、毒品、酗酒、性侵害、网络沉迷，以及交通安全、校车安全、消防安全、防震减灾、危险化学品安全、食品和药品安全、网络安全、卫生防疫、心理健康等纳入校本培训和教育教学计划，对师生进行安全教育；
（二）保障安全教育时间，并将教师开展安全教育的情况作为教师考核的依据；
（三）在开学后、放假前以及开展大型集体活动前，集中开展特定内容的安全教育；
（四）按照有关规定开展应急疏散和自救互救演练，教育学生掌握必要的安全知识和应急避险技能；
（五）利用综合实践基地、体验馆等资源，组织学生开展安全实训体验活动。
分项义务 · 「学校应当加强学生安全意识的建立，基本安全知识技能的掌握和安全行为的形成，并履行下列职责：」
-/
def check_ae4730b3c2da_44 := review .obligation 5
theorem rule_ae4730b3c2da_44 (xs : List Item) :
    check_ae4730b3c2da_44 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ae4730b3c2da_44 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ae4730b3c2da_44 (List.replicate 5 .yes) = .clear := by decide
example : check_ae4730b3c2da_44 (List.replicate 5 .unknown) = .pending := by decide
example : check_ae4730b3c2da_44 (List.replicate 4 .no) = .wrongCount := by decide

/- 《广州市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4ae65283527
原文
第四十八条　发生突发事件，学校应当采取下列措施：
（一）立即启动相应的应急预案，保护事发现场，保全相关证据；
（二）造成人身伤害的，及时采取送医等措施救治伤员，减少人员伤亡，并通知当事人的监护人或者近亲属，告知事件进展情况，指引当事人及其近亲属依法维权；
（三）配合有关部门开展调查和处理工作。
除采取前款规定的措施外，学校应当在事发后十五分钟内向上级主管部门和相关部门电话报告，同时按照有关规定及时向上级主管部门和相关部门书面报告，不得隐瞒不报、谎报或者拖延报告。
分项义务 · 「发生突发事件，学校应当采取下列措施：」
-/
def check_ae4730b3c2da_48 := review .obligation 3
theorem rule_ae4730b3c2da_48 (xs : List Item) :
    check_ae4730b3c2da_48 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_ae4730b3c2da_48 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_ae4730b3c2da_48 (List.replicate 3 .yes) = .clear := by decide
example : check_ae4730b3c2da_48 (List.replicate 3 .unknown) = .pending := by decide
example : check_ae4730b3c2da_48 (List.replicate 2 .no) = .wrongCount := by decide

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文
第二十四条　负有安全生产监督管理职责的部门及其工作人员在实施安全生产培训和考核的管理时，应当遵守下列规定：
（一）不得指定特定的安全生产培训机构进行培训；
（二）可以由生产经营单位自主进行安全生产培训的，不得指定由安全生产培训机构进行培训；
（三）不得强令生产经营单位从业人员参加法律、法规规定以外的有偿安全生产教育和培训；
（四）生产经营单位主要负责人和安全生产管理人员已经培训和考核合格的，不得要求其参加相同主题、内容的培训；
（五）不得收取考核费用。
分项义务 · 「负有安全生产监督管理职责的部门及其工作人员在实施安全生产培训和考核的管理时，应当遵守下列规定：」
-/
def check_bf01e52da037_24 := review .obligation 5
theorem rule_bf01e52da037_24 (xs : List Item) :
    check_bf01e52da037_24 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_bf01e52da037_24 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_bf01e52da037_24 (List.replicate 5 .yes) = .clear := by decide
example : check_bf01e52da037_24 (List.replicate 5 .unknown) = .pending := by decide
example : check_bf01e52da037_24 (List.replicate 4 .no) = .wrongCount := by decide

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文
第二十八条　生产经营单位对重大危险源应当采取下列措施：
（一）登记建档，对其运行情况进行全程不间断监控；
（二）定期进行检测、检验并根据结果采取相应安全措施；
（三）定期进行专项安全评估并采取相应改进措施；
（四）制定专项应急救援预案，定期进行演练。
生产经营单位应当将本单位重大危险源和有关安全措施、应急救援预案报负有安全生产监督管理职责的部门备案。
生产经营单位发生合并、分立、解散、破产等情形时，应当明确安全生产责任，落实重大危险源监控措施。
分项义务 · 「生产经营单位对重大危险源应当采取下列措施：」
-/
def check_bf01e52da037_28 := review .obligation 4
theorem rule_bf01e52da037_28 (xs : List Item) :
    check_bf01e52da037_28 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_bf01e52da037_28 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_bf01e52da037_28 (List.replicate 4 .yes) = .clear := by decide
example : check_bf01e52da037_28 (List.replicate 4 .unknown) = .pending := by decide
example : check_bf01e52da037_28 (List.replicate 3 .no) = .wrongCount := by decide

/- 《广州市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e907dfbc80e33
原文
第二条　本条例适用于本市行政区域内的宗教事务及其管理活动。
地域和事项 · 「本条例适用于本市行政区域内的宗教事务及其管理活动。」
-/
def domain_e73e734fcea9_2 : Domain := ⟨"广东省", "广州市", "的宗教事务及其管理活动", false⟩
def check_e73e734fcea9_2 := route domain_e73e734fcea9_2
theorem rule_e73e734fcea9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e73e734fcea9_2 p c fact other = .included ↔ territory domain_e73e734fcea9_2 p c ∧
    fact domain_e73e734fcea9_2.subject = .yes ∧ (domain_e73e734fcea9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e73e734fcea9_2 p c fact other
example : check_e73e734fcea9_2 "广东省" "广州市" (fun _ => .yes) .no = .included := by decide
example : check_e73e734fcea9_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e73e734fcea9_2 "广东省" "广州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444db541d606f
原文
第四条　市、区人民政府应当将产业工人队伍建设改革纳入国民经济和社会发展规划，建立健全改革工作协调机制和改革目标考核评估机制。
发展和改革、教育、工业和信息化、财政、人力资源和社会保障等相关部门应当根据各自职责，推动改革任务落实。
工会应当适应产业工人队伍建设改革需要，履行下列职责：
（一）联合相关部门推动产业工人队伍建设规划制定；
（二）根据产业工人队伍发展规模、内部结构、利益诉求，健全工会组织体制、运行机制、活动方式、工作方法；
（三）联合相关部门推进产业工人地位保障制度的落实；
（四）支持和督促企业落实产业工人培养的主体责任，引导企业制定本单位产业工人培养规划和培训制度；
（五）法律、法规规定的其他职责。
企业应当强化和落实培养产业工人的主体责任，提升产业工人技能素质，畅通产业工人发展通道，保障产业工人待遇。
分项义务 · 「工会应当适应产业工人队伍建设改革需要，履行下列职责：」
-/
def check_74b8b6e1b7e0_4 := review .obligation 5
theorem rule_74b8b6e1b7e0_4 (xs : List Item) :
    check_74b8b6e1b7e0_4 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_74b8b6e1b7e0_4 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_74b8b6e1b7e0_4 (List.replicate 5 .yes) = .clear := by decide
example : check_74b8b6e1b7e0_4 (List.replicate 5 .unknown) = .pending := by decide
example : check_74b8b6e1b7e0_4 (List.replicate 4 .no) = .wrongCount := by decide

/- 《广州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444db541d606f
原文
第二十一条　市、区总工会与同级人力资源和社会保障部门、人民法院、人民检察院、司法行政部门、工商业联合会、企业联合会等加强协作，建立健全有机衔接、联动联调机制，共同开展劳动争议多元化解工作。
职工与用人单位发生劳动纠纷时，工会应当根据实际情况履行下列职责：
（一）代表职工向用人单位反映职工的意见和要求，参与或者协助职工与用人单位进行协商；
（二）依法参加劳动争议调解工作，做好调解与仲裁、诉讼衔接；
（三）职工申请劳动争议仲裁或者向人民法院起诉的，依法为职工提供法律咨询、法律援助等服务。
分项义务 · 「职工与用人单位发生劳动纠纷时，工会应当根据实际情况履行下列职责：」
-/
def check_74b8b6e1b7e0_21 := review .obligation 3
theorem rule_74b8b6e1b7e0_21 (xs : List Item) :
    check_74b8b6e1b7e0_21 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_74b8b6e1b7e0_21 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_74b8b6e1b7e0_21 (List.replicate 3 .yes) = .clear := by decide
example : check_74b8b6e1b7e0_21 (List.replicate 3 .unknown) = .pending := by decide
example : check_74b8b6e1b7e0_21 (List.replicate 2 .no) = .wrongCount := by decide

/- 《广州市巡游出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfee56bf64a4e
原文
第三条　本条例适用于本市行政区域内巡游出租汽车的客运经营、管理、服务以及其他相关活动。
地域和事项 · 「本条例适用于本市行政区域内巡游出租汽车的客运经营、管理、服务以及其他相关活动。」
-/
def domain_78c65d315673_3 : Domain := ⟨"广东省", "广州市", "巡游出租汽车的客运经营、管理、服务以及其他相关活动", false⟩
def check_78c65d315673_3 := route domain_78c65d315673_3
theorem rule_78c65d315673_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_78c65d315673_3 p c fact other = .included ↔ territory domain_78c65d315673_3 p c ∧
    fact domain_78c65d315673_3.subject = .yes ∧ (domain_78c65d315673_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_78c65d315673_3 p c fact other
example : check_78c65d315673_3 "广东省" "广州市" (fun _ => .yes) .no = .included := by decide
example : check_78c65d315673_3 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_78c65d315673_3 "广东省" "广州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广州市巡游出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfee56bf64a4e
原文
第十二条　巡游出租汽车经营者有下列情形之一的，运力指标由交通行政主管部门无偿收回：
（一）运力指标期限届满；
（二）投标者取得运力指标后达不到招标文件要求的；
（三）巡游出租汽车经营者因破产、解散、被撤销经营许可以及不可抗力等原因不能经营的；
（四）无正当理由超过一百八十天不投入运营或者运营后连续一百八十天以上停运的；
（五）法律、法规规定的其他情形。
运力指标无偿收回后，交通行政主管部门应当根据巡游出租汽车客运动态监测评估情况决定是否重新投放。决定重新投放的，应当依照本条例第十一条的规定投放。
列举情形之一 · 「巡游出租汽车经营者有下列情形之一的，运力指标由交通行政主管部门无偿收回：」
-/
def check_78c65d315673_12 := review .alternative 5
theorem rule_78c65d315673_12 (xs : List Item) :
    check_78c65d315673_12 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_78c65d315673_12 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_78c65d315673_12 (List.replicate 5 .no) = .clear := by decide
example : check_78c65d315673_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_78c65d315673_12 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《广州市巡游出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfee56bf64a4e
原文
第三十四条　巡游出租汽车电召服务平台经营者应当遵守下列规定：
（一）不得向未取得《巡游出租汽车驾驶员证》的驾驶员或者未取得《道路运输证》的车辆提供电召服务信息；
（二）保证线上提供服务的驾驶员、车辆与线下实际提供服务的驾驶员、车辆一致；
（三）按照公平原则为驾驶员和乘客提供电召信息服务，不得以竞价方式或者变相竞价方式安排客运服务。
分项义务 · 「巡游出租汽车电召服务平台经营者应当遵守下列规定：」
-/
def check_78c65d315673_34 := review .obligation 3
theorem rule_78c65d315673_34 (xs : List Item) :
    check_78c65d315673_34 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_78c65d315673_34 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_78c65d315673_34 (List.replicate 3 .yes) = .clear := by decide
example : check_78c65d315673_34 (List.replicate 3 .unknown) = .pending := by decide
example : check_78c65d315673_34 (List.replicate 2 .no) = .wrongCount := by decide

/- 《广州市巡游出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfee56bf64a4e
原文
第三十七条　乘客乘坐巡游出租汽车，应当遵守下列规定：
（一）不得向驾驶员提出不符合道路交通安全规定的要求，或者要求巡游出租汽车在禁止停车的地方停车上下客；
（二）不得携带管制器具或者爆炸性、易燃性、毒害性、放射性、腐蚀性危险物品；
（三）按照规定的收费项目和标准支付车费；
（四）携带物品不得超过车内及尾箱的容积和负荷；
（五）不得在巡游出租汽车内吸烟、吐痰、扔杂物或者损坏车辆设施；
（六）通过电信、互联网等方式提出电召服务需求的，按照约定的时间和地点乘车；取消电召服务的，按照相应流程取消订单并告知驾驶员；
（七）法律、法规规定的其他要求。
分项义务 · 「乘客乘坐巡游出租汽车，应当遵守下列规定：」
-/
def check_78c65d315673_37 := review .obligation 7
theorem rule_78c65d315673_37 (xs : List Item) :
    check_78c65d315673_37 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_78c65d315673_37 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_78c65d315673_37 (List.replicate 7 .yes) = .clear := by decide
example : check_78c65d315673_37 (List.replicate 7 .unknown) = .pending := by decide
example : check_78c65d315673_37 (List.replicate 6 .no) = .wrongCount := by decide

/- 《广州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e95532c2033e0
原文
第二条　本条例适用于本市行政区域内的平安建设活动。
地域和事项 · 「本条例适用于本市行政区域内的平安建设活动。」
-/
def domain_139a36455d9b_2 : Domain := ⟨"广东省", "广州市", "的平安建设活动", false⟩
def check_139a36455d9b_2 := route domain_139a36455d9b_2
theorem rule_139a36455d9b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_139a36455d9b_2 p c fact other = .included ↔ territory domain_139a36455d9b_2 p c ∧
    fact domain_139a36455d9b_2.subject = .yes ∧ (domain_139a36455d9b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_139a36455d9b_2 p c fact other
example : check_139a36455d9b_2 "广东省" "广州市" (fun _ => .yes) .no = .included := by decide
example : check_139a36455d9b_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_139a36455d9b_2 "广东省" "广州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e95532c2033e0
原文
第四条　市、区平安建设组织协调机构负责统筹推进本行政区域内的平安建设工作，履行下列职责：
（一）组织、指导实施平安建设相关法律、法规；
（二）贯彻、执行国家、省、市关于平安建设的决议和决定；
（三）编制平安建设规划，研究平安建设重大问题；
（四）指导、督查相关部门落实领导责任制和目标管理责任制；
（五）建立和实施平安建设考核奖惩制度；
（六）协调推进平安建设的其他事项。
市、区平安建设组织协调机构下设办公室，负责平安建设组织协调机构的日常工作。
镇、街道平安建设组织协调机构在市、区平安建设组织协调机构的领导下，组织开展群防群治、基层社会治理等活动，协调指导社区矫正、社区戒毒、社会治安防控、矛盾纠纷化解等工作。
分项义务 · 「市、区平安建设组织协调机构负责统筹推进本行政区域内的平安建设工作，履行下列职责：」
-/
def check_139a36455d9b_4 := review .obligation 6
theorem rule_139a36455d9b_4 (xs : List Item) :
    check_139a36455d9b_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_139a36455d9b_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_139a36455d9b_4 (List.replicate 6 .yes) = .clear := by decide
example : check_139a36455d9b_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_139a36455d9b_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文
第二条　本条例适用于本市行政区域内幼儿园的规划建设、投入保障以及幼儿园对三周岁以上学龄前幼儿实施的保育教育及其监督管理等活动。
地域和事项 · 「本条例适用于本市行政区域内幼儿园的规划建设、投入保障以及幼儿园对三周岁以上学龄前幼儿实施的保育教育及其监督管理等活动。」
-/
def domain_9d783a2744d0_2 : Domain := ⟨"广东省", "广州市", "幼儿园的规划建设、投入保障以及幼儿园对三周岁以上学龄前幼儿实施的保育教育及其监督管理等活动", false⟩
def check_9d783a2744d0_2 := route domain_9d783a2744d0_2
theorem rule_9d783a2744d0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9d783a2744d0_2 p c fact other = .included ↔ territory domain_9d783a2744d0_2 p c ∧
    fact domain_9d783a2744d0_2.subject = .yes ∧ (domain_9d783a2744d0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9d783a2744d0_2 p c fact other
example : check_9d783a2744d0_2 "广东省" "广州市" (fun _ => .yes) .no = .included := by decide
example : check_9d783a2744d0_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9d783a2744d0_2 "广东省" "广州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文
第十五条　本条例第十四条第三项所指符合规定标准的园舍场地、保育教育场所和设施设备等，应当具备下列条件：
（一）举办者对场地、场所拥有所有权或者使用权；
（二）场地、场所选址符合国家、省、市规定的交通、消防、环境保护、日照时间等要求，避开地质灾害易发地带，与污染源、危险源等保持安全距离；
（三）幼儿园儿童人均占地面积、建筑面积、室内面积、午休室面积、户外活动面积、绿化面积以及设施设备等符合国家和省的有关规定。
区教育行政部门可以根据本辖区的实际情况，确定小型幼儿园和单位幼儿园的场地要求，但应当符合消防、安全等强制性标准的规定。
分项义务 · 「本条例第十四条第三项所指符合规定标准的园舍场地、保育教育场所和设施设备等，应当具备下列条件：」
-/
def check_9d783a2744d0_15 := review .obligation 3
theorem rule_9d783a2744d0_15 (xs : List Item) :
    check_9d783a2744d0_15 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_9d783a2744d0_15 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_9d783a2744d0_15 (List.replicate 3 .yes) = .clear := by decide
example : check_9d783a2744d0_15 (List.replicate 3 .unknown) = .pending := by decide
example : check_9d783a2744d0_15 (List.replicate 2 .no) = .wrongCount := by decide

/- 《广州市建筑废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908422a5a26b1
原文
第二十条　运输建筑废弃物应当遵守下列规定：
（一）保持车辆整洁、密闭装载，不得沿途泄漏、遗撒，禁止车轮、车厢外侧带泥行驶；
（二）承运经批准排放的建筑废弃物或者非许可类装饰装修废弃物；
（三）将建筑废弃物运输至合法的消纳、综合利用场地；
（四）使用具有有效建筑废弃物运输车辆标识的运输车辆；
（五）使用有效运输联单，按照建筑废弃物分类标准实行分类运输；
（六）符合本市规定的运输时间和路线要求；
（七）禁止超载、超速运输建筑废弃物；
（八）依法开展运输路线风险评估和事故隐患排查，落实驾驶员安全教育培训，保障运输安全；
（九）法律、法规规定的其他要求。
分项义务 · 「运输建筑废弃物应当遵守下列规定：」
-/
def check_a50098e4f01b_20 := review .obligation 9
theorem rule_a50098e4f01b_20 (xs : List Item) :
    check_a50098e4f01b_20 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_a50098e4f01b_20 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_a50098e4f01b_20 (List.replicate 9 .yes) = .clear := by decide
example : check_a50098e4f01b_20 (List.replicate 9 .unknown) = .pending := by decide
example : check_a50098e4f01b_20 (List.replicate 8 .no) = .wrongCount := by decide

/- 《广州市建筑废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908422a5a26b1
原文
第三十一条　消纳场经营单位、综合利用项目经营单位应当遵守下列规定：
（一）按照规定消纳建筑废弃物，不得消纳工业固体废物、生活垃圾、污泥、危险废物等固体废物；
（二）设置符合规定的机械和设备以及排水、消防等设施；
（三）场地出口设置符合规定的洗车槽、车辆冲洗设备、沉淀池以及道路硬化设施，或者制定和实施因施工条件限制不能设置前述设施的替代保洁方案；
（四）采取扬尘污染防控措施，保持出入口、通行道路以及附属设施等周边环境整洁；
（五）落实环境保护和生产安全主体责任；
（六）法律、法规规定的其他要求。
市城市管理综合执法部门应当根据国家、省有关规定建立消纳建筑废弃物清单制。
分项义务 · 「消纳场经营单位、综合利用项目经营单位应当遵守下列规定：」
-/
def check_a50098e4f01b_31 := review .obligation 6
theorem rule_a50098e4f01b_31 (xs : List Item) :
    check_a50098e4f01b_31 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_a50098e4f01b_31 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_a50098e4f01b_31 (List.replicate 6 .yes) = .clear := by decide
example : check_a50098e4f01b_31 (List.replicate 6 .unknown) = .pending := by decide
example : check_a50098e4f01b_31 (List.replicate 5 .no) = .wrongCount := by decide

/- 《广州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36f2629d044e
原文
第二条　本条例适用于本市行政区域内开展的慈善活动以及与慈善促进有关的活动。
地域和事项 · 「本条例适用于本市行政区域内开展的慈善活动以及与慈善促进有关的活动。」
-/
def domain_c057acaf272e_2 : Domain := ⟨"广东省", "广州市", "开展的慈善活动以及与慈善促进有关的活动", false⟩
def check_c057acaf272e_2 := route domain_c057acaf272e_2
theorem rule_c057acaf272e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c057acaf272e_2 p c fact other = .included ↔ territory domain_c057acaf272e_2 p c ∧
    fact domain_c057acaf272e_2.subject = .yes ∧ (domain_c057acaf272e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c057acaf272e_2 p c fact other
example : check_c057acaf272e_2 "广东省" "广州市" (fun _ => .yes) .no = .included := by decide
example : check_c057acaf272e_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c057acaf272e_2 "广东省" "广州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36f2629d044e
原文
第三十七条　开展募捐活动有下列情形之一的，由民政部门依法给予处罚：
（一）不具有公开募捐资格的组织或者个人开展公开募捐的；
（二）通过虚构事实等方式欺骗、诱导募捐对象实施捐赠的；
（三）向单位或者个人摊派或者变相摊派的；
（四）妨碍公共秩序、企业生产经营或者居民生活的。
广播、电视、报刊以及网络服务提供者、电信运营商未履行本条例第三十四条规定义务的，由其主管部门予以警告，责令限期改正；逾期不改正的，予以通报批评。
列举情形之一 · 「开展募捐活动有下列情形之一的，由民政部门依法给予处罚：」
-/
def check_c057acaf272e_37 := review .alternative 4
theorem rule_c057acaf272e_37 (xs : List Item) :
    check_c057acaf272e_37 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_c057acaf272e_37 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_c057acaf272e_37 (List.replicate 4 .no) = .clear := by decide
example : check_c057acaf272e_37 (List.replicate 4 .unknown) = .pending := by decide
example : check_c057acaf272e_37 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《广州市房地产中介服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857e5af1739
原文
第二十二条　房地产中介服务人员进行中介服务活动，应当遵守下列规定：
（一）出示房地产中介服务人员注册证；
（二）及时告知服务进展情况。
分项义务 · 「房地产中介服务人员进行中介服务活动，应当遵守下列规定：」
-/
def check_b8ecd6139c28_22 := review .obligation 2
theorem rule_b8ecd6139c28_22 (xs : List Item) :
    check_b8ecd6139c28_22 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_b8ecd6139c28_22 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_b8ecd6139c28_22 (List.replicate 2 .yes) = .clear := by decide
example : check_b8ecd6139c28_22 (List.replicate 2 .unknown) = .pending := by decide
example : check_b8ecd6139c28_22 (List.replicate 1 .no) = .wrongCount := by decide

/- 《广州市房屋租赁管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174099f4b89500a
原文
第十条　出租人应当履行下列义务：
（一）向承租人出示身份证明、房屋权属证明或者房屋合法来源资料；
（二）不得向无身份证明的自然人、法人或者其他组织出租房屋；
（三）用于出租的房屋及其附属设施应当符合消防、结构、环境保护等方面的标准和要求，并具备必要的生活、生产条件；
（四）出租住宅的，居住空间的最小出租单位和人均使用面积等应当符合本市住房租赁标准的规定；
（五）厨房、卫生间、阳台、地下储藏室等原始设计为非居住用途的空间，不得单独出租供人居住；
（六）集中出租房间达到十间以上或者出租的房间内床位数总计达到十五张以上的，应当建立相应的安全管理制度，明确专门的管理人员，设置视频监控、消防设施、器材和安全通道，并进行信息登记；
（七）告知非本市户籍的承租人和居住人办理居住登记手续；
（八）督促承租人落实安全生产、消防、治安等责任，发现租赁房屋存在安全隐患的，及时排除或者督促承租人处理；
（九）协助有关行政管理部门和街道办事处、镇人民政府采集承租人和居住人依法应当填报的信息资料；
（十）配合有关行政管理部门开展对承租人和居住人违法行为的查处工作；
（十一）法律、法规规定的其他义务。
分项义务 · 「出租人应当履行下列义务：」
-/
def check_10f9a8bd0f4f_10 := review .obligation 11
theorem rule_10f9a8bd0f4f_10 (xs : List Item) :
    check_10f9a8bd0f4f_10 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_10f9a8bd0f4f_10 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_10f9a8bd0f4f_10 (List.replicate 11 .yes) = .clear := by decide
example : check_10f9a8bd0f4f_10 (List.replicate 11 .unknown) = .pending := by decide
example : check_10f9a8bd0f4f_10 (List.replicate 10 .no) = .wrongCount := by decide

/- 《广州市房屋租赁管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174099f4b89500a
原文
第十一条　承租人应当履行下列义务：
（一）向出租人出示身份证明；
（二）按照合同约定的租赁用途和使用要求，依法、合理使用房屋；
（三）及时向出租人告知居住人员变动的信息；
（四）承租人在租赁期间经出租人同意将房屋依法转租的，应当向次承租人出示承租人与出租人之间的房屋租赁合同，并与次承租人订立房屋租赁合同；
（五）落实安全生产、消防、治安等责任，发现安全隐患应当及时排除或者告知出租人处理，出租人未处理的，应当及时报告有关行政管理部门；
（六）法律、法规规定的其他义务。
分项义务 · 「承租人应当履行下列义务：」
-/
def check_10f9a8bd0f4f_11 := review .obligation 6
theorem rule_10f9a8bd0f4f_11 (xs : List Item) :
    check_10f9a8bd0f4f_11 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_10f9a8bd0f4f_11 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_10f9a8bd0f4f_11 (List.replicate 6 .yes) = .clear := by decide
example : check_10f9a8bd0f4f_11 (List.replicate 6 .unknown) = .pending := by decide
example : check_10f9a8bd0f4f_11 (List.replicate 5 .no) = .wrongCount := by decide

/- 《广州市房屋租赁管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174099f4b89500a
原文
第十四条　房屋租赁当事人办理房屋租赁登记备案的，应当提供下列材料：
（一）租赁双方当事人身份证明；
（二）房屋权属证明或者房屋合法来源资料；
（三）房屋租赁合同。
房屋租赁当事人提交的材料应当真实、合法、有效，不得提交虚假材料。
分项义务 · 「房屋租赁当事人办理房屋租赁登记备案的，应当提供下列材料：」
-/
def check_10f9a8bd0f4f_14 := review .obligation 3
theorem rule_10f9a8bd0f4f_14 (xs : List Item) :
    check_10f9a8bd0f4f_14 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_10f9a8bd0f4f_14 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_10f9a8bd0f4f_14 (List.replicate 3 .yes) = .clear := by decide
example : check_10f9a8bd0f4f_14 (List.replicate 3 .unknown) = .pending := by decide
example : check_10f9a8bd0f4f_14 (List.replicate 2 .no) = .wrongCount := by decide

/- 《广州市房屋租赁管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174099f4b89500a
原文
第十八条　街道办事处、镇人民政府应当建立日常巡查制度，对租赁房屋进行日常巡查,并履行下列职责：
（一）发现房屋租赁和人口信息登记不实的，及时完善信息登记；
（二）发现未进行房屋租赁登记备案的，督促房屋租赁当事人及时办理；
（三）发现房屋存在安全生产、消防、治安隐患的，督促房屋租赁当事人及时整改；
（四）发现违反房屋租赁、规划、治安、消防、卫生、环境保护、城市管理等法律、法规规定的行为，及时告知有关行政管理部门。
房屋、规划、消防、卫生、环境保护、城市管理综合执法等行政管理部门和公安机关对发现的违法行为，应当依法处理。
分项义务 · 「街道办事处、镇人民政府应当建立日常巡查制度，对租赁房屋进行日常巡查,并履行下列职责：」
-/
def check_10f9a8bd0f4f_18 := review .obligation 4
theorem rule_10f9a8bd0f4f_18 (xs : List Item) :
    check_10f9a8bd0f4f_18 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_10f9a8bd0f4f_18 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_10f9a8bd0f4f_18 (List.replicate 4 .yes) = .clear := by decide
example : check_10f9a8bd0f4f_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_10f9a8bd0f4f_18 (List.replicate 3 .no) = .wrongCount := by decide

/- 《广州市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f
原文
第二十八条　排水设施验收合格应当符合下列条件：
（一）符合相关标准或者技术规范；
（二）按照相关部门批准的文件和图纸施工；
（三）排水管道按照雨水、污水分流建设；
（四）符合防洪排涝的有关规定；
（五）排水设施完好、畅通。
建设单位在排水设施验收前应当按照排水管道检测与评估等有关标准和技术规程对排水管道进行检测，出具检测报告。
分项义务 · 「排水设施验收合格应当符合下列条件：」
-/
def check_a15888d3b283_28 := review .obligation 5
theorem rule_a15888d3b283_28 (xs : List Item) :
    check_a15888d3b283_28 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_a15888d3b283_28 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_a15888d3b283_28 (List.replicate 5 .yes) = .clear := by decide
example : check_a15888d3b283_28 (List.replicate 5 .unknown) = .pending := by decide
example : check_a15888d3b283_28 (List.replicate 4 .no) = .wrongCount := by decide

/- 《广州市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87dc3df972e5
原文
第二条　本条例适用于本市行政区域内对吸烟的控制。
地域和事项 · 「本条例适用于本市行政区域内对吸烟的控制。」
-/
def domain_6da637f67460_2 : Domain := ⟨"广东省", "广州市", "对吸烟的控制", false⟩
def check_6da637f67460_2 := route domain_6da637f67460_2
theorem rule_6da637f67460_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6da637f67460_2 p c fact other = .included ↔ territory domain_6da637f67460_2 p c ∧
    fact domain_6da637f67460_2.subject = .yes ∧ (domain_6da637f67460_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6da637f67460_2 p c fact other
example : check_6da637f67460_2 "广东省" "广州市" (fun _ => .yes) .no = .included := by decide
example : check_6da637f67460_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6da637f67460_2 "广东省" "广州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广州市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87dc3df972e5
原文
第八条　设置吸烟室或者划定吸烟区，应当遵守下列规定：
（一）符合消防安全要求；
（二）设置明显的标志；
（三）与非吸烟室、非吸烟区有效分隔；
（四）远离人员密集区域和行人必经的主要通道；
（五）安装独立有效的通风换气装置；
（六）配置烟灰缸（盒）并放置“吸烟有害健康”的标牌。
分项义务 · 「设置吸烟室或者划定吸烟区，应当遵守下列规定：」
-/
def check_6da637f67460_8 := review .obligation 6
theorem rule_6da637f67460_8 (xs : List Item) :
    check_6da637f67460_8 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_6da637f67460_8 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_6da637f67460_8 (List.replicate 6 .yes) = .clear := by decide
example : check_6da637f67460_8 (List.replicate 6 .unknown) = .pending := by decide
example : check_6da637f67460_8 (List.replicate 5 .no) = .wrongCount := by decide

/- 《广州市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87dc3df972e5
原文
第九条　禁止吸烟场所和限制吸烟场所的经营者或者管理者应当履行下列职责：
（一）建立禁止吸烟或者限制吸烟的管理制度；
（二）在禁止吸烟场所或者区域设置明显的禁止吸烟标志和举报投诉电话号码标牌，并保持标志和标牌完整、清晰；
（三）不得在禁止吸烟场所或者区域放置烟具和附烟草广告的物品；
（四）对在禁止吸烟场所或者区域的吸烟者予以劝导，对不听劝导的，向本条例第三条第二款规定的相关行政管理部门报告。
禁止吸烟场所的经营者或者管理者可以设禁止吸烟检查员，负责履行前款第四项所列职责。
分项义务 · 「禁止吸烟场所和限制吸烟场所的经营者或者管理者应当履行下列职责：」
-/
def check_6da637f67460_9 := review .obligation 4
theorem rule_6da637f67460_9 (xs : List Item) :
    check_6da637f67460_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_6da637f67460_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_6da637f67460_9 (List.replicate 4 .yes) = .clear := by decide
example : check_6da637f67460_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_6da637f67460_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文
第二条　本条例适用于本市行政区域内促进数字经济发展的相关活动。
地域和事项 · 「本条例适用于本市行政区域内促进数字经济发展的相关活动。」
-/
def domain_7fd2a85a6232_2 : Domain := ⟨"广东省", "广州市", "促进数字经济发展的相关活动", false⟩
def check_7fd2a85a6232_2 := route domain_7fd2a85a6232_2
theorem rule_7fd2a85a6232_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7fd2a85a6232_2 p c fact other = .included ↔ territory domain_7fd2a85a6232_2 p c ∧
    fact domain_7fd2a85a6232_2.subject = .yes ∧ (domain_7fd2a85a6232_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7fd2a85a6232_2 p c fact other
example : check_7fd2a85a6232_2 "广东省" "广州市" (fun _ => .yes) .no = .included := by decide
example : check_7fd2a85a6232_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7fd2a85a6232_2 "广东省" "广州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广州市文物保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b97c79df4eaf
原文
第二条　本规定适用于本市行政区域内的文物保护活动。
地域和事项 · 「本规定适用于本市行政区域内的文物保护活动。」
-/
def domain_e055e87aa3da_2 : Domain := ⟨"广东省", "广州市", "的文物保护活动", false⟩
def check_e055e87aa3da_2 := route domain_e055e87aa3da_2
theorem rule_e055e87aa3da_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e055e87aa3da_2 p c fact other = .included ↔ territory domain_e055e87aa3da_2 p c ∧
    fact domain_e055e87aa3da_2.subject = .yes ∧ (domain_e055e87aa3da_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e055e87aa3da_2 p c fact other
example : check_e055e87aa3da_2 "广东省" "广州市" (fun _ => .yes) .no = .included := by decide
example : check_e055e87aa3da_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e055e87aa3da_2 "广东省" "广州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广州市文物保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b97c79df4eaf
原文
第四条　市、区人民政府设立文物保护管理委员会，由同级人民政府及其文物、规划、财政、国土、房屋、公安、建设、宗教、民政、农业、市场监督管理、生态环境、水务、交通、林业和园林、旅游、城管等行政管理部门的负责人组成。
文物保护管理委员会负责组织、协调、指导、督促有关行政管理部门做好文物保护工作，履行下列职责：
（一）审查文物保护单位名单、文物保护专项资金安排及使用情况；
（二）审查文物保护单位的保护规划、文物保护重大政策措施，并督促实施；
（三）协调、指导重大文物违法案件的查处和拆除、迁移、重建文物保护单位等重大事件的处理，解决文物保护工作中的突出问题；
（四）督促文物行政主管部门以及其他相关行政管理部门依法履行职责；
（五）法规规定的其他职责。
市、区文物保护管理委员会的日常办事机构设在同级文物行政主管部门。
分项义务 · 「文物保护管理委员会负责组织、协调、指导、督促有关行政管理部门做好文物保护工作，履行下列职责：」
-/
def check_e055e87aa3da_4 := review .obligation 5
theorem rule_e055e87aa3da_4 (xs : List Item) :
    check_e055e87aa3da_4 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_e055e87aa3da_4 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_e055e87aa3da_4 (List.replicate 5 .yes) = .clear := by decide
example : check_e055e87aa3da_4 (List.replicate 5 .unknown) = .pending := by decide
example : check_e055e87aa3da_4 (List.replicate 4 .no) = .wrongCount := by decide

/- 《广州市文物保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b97c79df4eaf
原文
第二十条　不可移动文物保护管理责任人应当遵守下列规定：
（一）负责不可移动文物的修缮、保养及安全管理；
（二）不得改变不可移动文物原建筑立面、结构体系、色彩色调、基本平面布局和有特色的内部装饰等，保证不可移动文物的完整；
（三）不得损毁、擅自改建、添建或者拆除与不可移动文物相关的建筑物以及其他设施，确需进行改建、添建或者拆除的，应当依法报相关行政管理部门批准；
（四）不得擅自对不可移动文物进行装饰、装修，确需进行装饰、装修的，应当依法报文物行政主管部门批准；
（五）发现危害不可移动文物安全的险情时，立即采取救护措施并向所在地的文物行政主管部门报告；
（六）法律、法规规定的其他保护责任。
分项义务 · 「不可移动文物保护管理责任人应当遵守下列规定：」
-/
def check_e055e87aa3da_20 := review .obligation 6
theorem rule_e055e87aa3da_20 (xs : List Item) :
    check_e055e87aa3da_20 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_e055e87aa3da_20 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_e055e87aa3da_20 (List.replicate 6 .yes) = .clear := by decide
example : check_e055e87aa3da_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_e055e87aa3da_20 (List.replicate 5 .no) = .wrongCount := by decide

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文
第二条　本条例适用于本市行政区域内旅游业的促进和发展，旅游资源的开发和保护，旅游经营和旅游者的旅游活动，以及相关的监督管理。
地域和事项 · 「本条例适用于本市行政区域内旅游业的促进和发展，旅游资源的开发和保护，旅游经营和旅游者的旅游活动，以及相关的监督管理。」
-/
def domain_f7b9a5611aae_2 : Domain := ⟨"广东省", "广州市", "旅游业的促进和发展，旅游资源的开发和保护，旅游经营和旅游者的旅游活动，以及相关的监督管理", false⟩
def check_f7b9a5611aae_2 := route domain_f7b9a5611aae_2
theorem rule_f7b9a5611aae_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f7b9a5611aae_2 p c fact other = .included ↔ territory domain_f7b9a5611aae_2 p c ∧
    fact domain_f7b9a5611aae_2.subject = .yes ∧ (domain_f7b9a5611aae_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f7b9a5611aae_2 p c fact other
example : check_f7b9a5611aae_2 "广东省" "广州市" (fun _ => .yes) .no = .included := by decide
example : check_f7b9a5611aae_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f7b9a5611aae_2 "广东省" "广州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广州市智能网联汽车创新发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2edeb60a92
原文
第二十二条　开展智能网联汽车道路运输领域示范运营、商业运营活动的企业，应当符合下列条件：
（一）具备相应的道路运输经营资质和条件，或者与具备相应道路运输经营资质的企业合作；
（二）具备与经营业务相适应并经检测合格的车辆；
（三）有明确拟开展运营的道路清单、运营时间以及应急处置措施；
（四）具有健全的安全管理制度；
（五）法律、法规规定的其他条件。
符合前款规定的企业，向交通运输部门申请办理相关营运证件后，方可利用智能网联汽车从事道路运输经营活动，并可以按照有关规定收费。
分项义务 · 「开展智能网联汽车道路运输领域示范运营、商业运营活动的企业，应当符合下列条件：」
-/
def check_892ede9c75cb_22 := review .obligation 5
theorem rule_892ede9c75cb_22 (xs : List Item) :
    check_892ede9c75cb_22 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_892ede9c75cb_22 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_892ede9c75cb_22 (List.replicate 5 .yes) = .clear := by decide
example : check_892ede9c75cb_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_892ede9c75cb_22 (List.replicate 4 .no) = .wrongCount := by decide

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文
第二条　本规定适用于本市行政区域内的未成年人保护工作。
地域和事项 · 「本规定适用于本市行政区域内的未成年人保护工作。」
-/
def domain_d166b0c88325_2 : Domain := ⟨"广东省", "广州市", "的未成年人保护工作", false⟩
def check_d166b0c88325_2 := route domain_d166b0c88325_2
theorem rule_d166b0c88325_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d166b0c88325_2 p c fact other = .included ↔ territory domain_d166b0c88325_2 p c ∧
    fact domain_d166b0c88325_2.subject = .yes ∧ (domain_d166b0c88325_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d166b0c88325_2 p c fact other
example : check_d166b0c88325_2 "广东省" "广州市" (fun _ => .yes) .no = .included := by decide
example : check_d166b0c88325_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d166b0c88325_2 "广东省" "广州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文
第七条　市、区人民政府应当设立未成年人保护委员会。未成年人保护委员会由教育、公安、财政、民政、市场监督管理、司法行政、卫生、文化广电、新闻出版、人力资源和社会保障、交通、城乡建设、水务、科技、应急等管理部门和共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会、科学技术协会以及其他相关单位的负责人组成，委员会主任由同级人民政府的有关负责人担任。
未成年人保护委员会履行下列职责：
（一）制定未成年人保护规划、年度工作计划并组织实施；
（二）贯彻落实本市儿童发展规划有关未成年人保护的要求；
（三）组织、协调、指导、督促同级人民政府相关管理部门和各相关单位做好未成年人保护工作；
（四）受理未成年人保护方面的诉求并移交依法处理，向未成年人提供相关服务；
（五）收集各相关管理部门和其他相关单位有关未成年人保护方面的情况，调查、研究未成年人保护工作中的重大问题，并向同级人民政府或者相关管理部门提出意见和建议；
（六）总结、推广未成年人保护工作的经验，组织宣传有关未成年人保护的法律、法规、规章和政策；
（七）向同级人民政府提出表彰、奖励在未成年人保护工作中取得显著成绩的单位和个人的建议；
（八）法律、法规和省人民政府规定的其他应当由未成年人保护委员会履行的职责。
未成年人保护委员会的办事机构设在同级共产主义青年团，工作经费列入同级人民政府财政预算。
未成年人保护委员会每半年至少召开一次会议，有特殊需要或者委员会主任认为必要时可以召开临时会议。
未成年人保护委员会可以根据需要，建立由教育、医疗、心理、法律、社工等方面的专家组成的专家咨询委员会，协助其开展工作。
分项义务 · 「未成年人保护委员会履行下列职责：」
-/
def check_d166b0c88325_7 := review .obligation 8
theorem rule_d166b0c88325_7 (xs : List Item) :
    check_d166b0c88325_7 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_d166b0c88325_7 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_d166b0c88325_7 (List.replicate 8 .yes) = .clear := by decide
example : check_d166b0c88325_7 (List.replicate 8 .unknown) = .pending := by decide
example : check_d166b0c88325_7 (List.replicate 7 .no) = .wrongCount := by decide

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文
第四十七条　父母或者其他监护人负有保护未成年人安全的义务，不得实施下列行为：
（一）使未满八周岁的或者基于生理原因需要特别照顾的未成年人独处；
（二）将未满八周岁的或者基于生理原因需要特别照顾的未成年人交由未满十六周岁、或者有法定传染病、或者身心有严重缺陷、或者其他有可能影响未成年人安全的人代为照顾；
（三）使未满十六周岁的未成年人独处于容易触电、溺水、高空坠落等场所。
分项禁止 · 「父母或者其他监护人负有保护未成年人安全的义务，不得实施下列行为：」
-/
def check_d166b0c88325_47 := review .prohibition 3
theorem rule_d166b0c88325_47 (xs : List Item) :
    check_d166b0c88325_47 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_d166b0c88325_47 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_d166b0c88325_47 (List.replicate 3 .no) = .clear := by decide
example : check_d166b0c88325_47 (List.replicate 3 .unknown) = .pending := by decide
example : check_d166b0c88325_47 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文
第六条　各级残疾人联合会应当履行下列职责：
（一）宣传、贯彻有关残疾人事业的法律、法规、规章和政策，开展残疾预防和残疾康复知识的宣传教育；
（二）协助各级人民政府研究、制定和实施有关残疾人事业的政策、规划、计划；
（三）承担同级人民政府委托的残疾人权益保障工作；
（四）依照法律、法规和本条例的规定，监督检查各有关单位和个人履行残疾人权益保障义务的情况，并向有关行政管理部门提出意见和建议；
（五）指导、管理本地区各类残疾人组织和残疾人服务机构，推进社区残疾人权益保障工作；
（六）联系、教育本地区的残疾人，依法扶助残疾人，维护残疾人的合法权益，为残疾人服务；
（七）动员社会力量，扶持和发展残疾人事业；
（八）法律、法规规定的其他职责。
分项义务 · 「各级残疾人联合会应当履行下列职责：」
-/
def check_44d37c6babfb_6 := review .obligation 8
theorem rule_44d37c6babfb_6 (xs : List Item) :
    check_44d37c6babfb_6 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_44d37c6babfb_6 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_44d37c6babfb_6 (List.replicate 8 .yes) = .clear := by decide
example : check_44d37c6babfb_6 (List.replicate 8 .unknown) = .pending := by decide
example : check_44d37c6babfb_6 (List.replicate 7 .no) = .wrongCount := by decide

end LocalLaw.Supplement
