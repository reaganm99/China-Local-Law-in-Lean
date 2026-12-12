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

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文
第三十条　业主委员会应当执行业主大会的决定，接受业主大会和业主的监督，并履行下列职责：
（一）召集业主大会会议，报告年度物业管理的实施情况、业主委员会履职情况；
（二）代表业主与业主大会选聘的物业服务企业签订物业服务合同，与解聘的物业服务企业进行交接；
（三）拟订共有部分、共用设施设备、公共收益使用与管理办法；
（四）监督住宅专项维修资金的使用情况，组织住宅专项维修资金的补建、再次筹集；
（五）及时了解业主、物业使用人的意见和建议，督促业主交纳物业公共服务费，监督物业服务企业履行物业服务合同；
（六）监督管理规约的实施，对业主、物业使用人违反管理规约的行为进行制止；
（七）制作和保管会议记录、共有部分档案、会计凭证和账簿、财务报表等有关文件；
（八）定期向业主通报工作情况，每年公示业主委员会成员交纳物业公共服务费、汽车停放费情况；
（九）协调解决因物业使用、维护和管理产生的纠纷；
（十）在物业服务区域内配合行政执法机关开展执法工作；
（十一）配合、支持居（村）民委员会依法履行职责，并接受其指导和监督；
（十二）业主大会赋予的其他职责。
业主委员会不得决定本条例第十七条第一款规定事项。
分项义务 · 「业主委员会应当执行业主大会的决定，接受业主大会和业主的监督，并履行下列职责：」
-/
def check_d7f796a17a9e_30 := review .obligation 12
theorem rule_d7f796a17a9e_30 (xs : List Item) :
    check_d7f796a17a9e_30 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_d7f796a17a9e_30 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_d7f796a17a9e_30 (List.replicate 12 .yes) = .clear := by decide
example : check_d7f796a17a9e_30 (List.replicate 12 .unknown) = .pending := by decide
example : check_d7f796a17a9e_30 (List.replicate 11 .no) = .wrongCount := by decide

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文
第三十四条　业主委员会成员不得实施下列行为：
（一）阻挠、妨碍业主大会行使职权或者不执行业主大会决定；
（二）虚构、篡改、隐匿、毁弃物业管理活动中形成的文件资料；
（三）拒绝、拖延提供物业管理有关的文件资料，妨碍业主委员会换届交接工作；
（四）擅自使用业主委员会印章；
（五）违反业主大会议事规则或者未经业主大会授权与物业服务企业签订、变更、解除物业服务合同；
（六）将业主共有财产租借给他人或者设定担保等挪用、侵占业主共有财产；
（七）可能影响公正履行职务，与物业服务企业有经济往来或者利益交换；
（八）泄露业主信息；
（九）侵害业主合法权益的其他行为。
业主委员会成员有前款规定的行为的，街道办镇政府督促业主委员会提请业主大会终止其成员资格。在成员资格被终止前，可以根据业主大会议事规则，该成员暂停履行职责。
分项禁止 · 「业主委员会成员不得实施下列行为：」
-/
def check_d7f796a17a9e_34 := review .prohibition 9
theorem rule_d7f796a17a9e_34 (xs : List Item) :
    check_d7f796a17a9e_34 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_d7f796a17a9e_34 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_d7f796a17a9e_34 (List.replicate 9 .no) = .clear := by decide
example : check_d7f796a17a9e_34 (List.replicate 9 .unknown) = .pending := by decide
example : check_d7f796a17a9e_34 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文
第三十九条　物业服务区域内有下列情形之一的，可以成立物业管理委员会：
（一）不具备成立业主大会条件的；
（二）具备成立业主大会条件但是未成立业主大会，经物业所在地街道办镇政府指导后仍不能成立的；
（三）业主委员会长期不能正常开展工作，需要重新选举业主委员会，经物业所在地街道办镇政府多次指导组织换届选举工作组选举仍不能产生新一届业主委员会的。
未成立业主大会的，由物业管理委员会组织业主依法履行业主大会和业主委员会的职责。未能选举产生新一届业主委员会的，由物业管理委员会组织业主大会或者按照管理规约和业主大会议事规则履行职责，并执行业主大会的决定。
列举情形之一 · 「物业服务区域内有下列情形之一的，可以成立物业管理委员会：」
-/
def check_d7f796a17a9e_39 := review .alternative 3
theorem rule_d7f796a17a9e_39 (xs : List Item) :
    check_d7f796a17a9e_39 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_d7f796a17a9e_39 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_d7f796a17a9e_39 (List.replicate 3 .no) = .clear := by decide
example : check_d7f796a17a9e_39 (List.replicate 3 .unknown) = .pending := by decide
example : check_d7f796a17a9e_39 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文
第六十六条　市物业管理主管部门履行下列职责：
（一）负责全市物业管理活动的有关政策研究，建立完善专业化、社会化、市场化和法治化的物业管理机制；
（二）建立物业服务企业信用管理制度；
（三）指导、监督县级市（区）物业管理的监督管理工作；
（四）建立和完善物业管理分级培训体系，形成覆盖全市物业管理参与各方的物业服务管理能力提升机制；
（五）统筹全市住宅专项维修资金的监督管理工作；
（六）建立和管理市物业管理公共服务平台；
（七）建立、发布物业服务企业红黑名单制度，指导物业服务行业协会开展行业自律等工作；
（八）制定临时管理规约、管理规约、业主大会议事规则、前期物业服务合同、物业服务合同、承接查验协议等示范文本；
（九）法律、法规规定的其他职责。
分项义务 · 「市物业管理主管部门履行下列职责：」
-/
def check_d7f796a17a9e_66 := review .obligation 9
theorem rule_d7f796a17a9e_66 (xs : List Item) :
    check_d7f796a17a9e_66 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_d7f796a17a9e_66 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_d7f796a17a9e_66 (List.replicate 9 .yes) = .clear := by decide
example : check_d7f796a17a9e_66 (List.replicate 9 .unknown) = .pending := by decide
example : check_d7f796a17a9e_66 (List.replicate 8 .no) = .wrongCount := by decide

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文
第六十七条　县级市（区）物业管理主管部门履行下列职责：
（一）指导、监督街道办镇政府物业管理有关工作；
（二）负责前期物业招投标管理工作，指导选聘物业服务企业，指导、监督物业服务企业交接、物业承接查验和物业服务企业履约，并负责有关的备案工作；
（三）指导、监督业主大会、业主委员会、物业管理委员会筹建、换届、备案以及日常工作，建立日常培训和业务指导机制；
（四）责令限期改正或者撤销业主大会、业主委员会和物业管理委员会的违法决定；
（五）具体负责住宅专项维修资金的监督管理；
（六）负责物业管理有关参与主体信用信息的采集、复核和推送，依法落实对失信主体的约束措施；
（七）建立健全物业服务规范及其考核体系；
（八）协调旧住宅小区整治以及推进未建立物业管理的住宅小区转入物业管理；
（九）法律、法规规定的其他职责。
分项义务 · 「县级市（区）物业管理主管部门履行下列职责：」
-/
def check_d7f796a17a9e_67 := review .obligation 9
theorem rule_d7f796a17a9e_67 (xs : List Item) :
    check_d7f796a17a9e_67 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_d7f796a17a9e_67 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_d7f796a17a9e_67 (List.replicate 9 .yes) = .clear := by decide
example : check_d7f796a17a9e_67 (List.replicate 9 .unknown) = .pending := by decide
example : check_d7f796a17a9e_67 (List.replicate 8 .no) = .wrongCount := by decide

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文
第六十八条　街道办镇政府履行下列职责：
（一）具体负责本辖区内物业管理工作，完善社区公共服务体系，健全物业管理工作长效机制；
（二）建立由居（村）民委员会、公安派出所、业主委员会、物业服务企业、建设单位参与的物业管理联席会议制度，协调处理物业管理重大事项；
（三）指导、协助和监督辖区内业主大会、业主委员会的筹建、换届、备案以及物业服务企业的选聘、交接等工作，组织成立物业管理委员会；
（四）负责物业管理有关参与主体信用信息的采集；
（五）建立物业管理争议化解机制，设立物业纠纷人民调解委员会，协调处理物业管理矛盾纠纷；
（六）落实物业应急管理机制，制定辖区内物业管理应急预案；
（七）法律、法规规定的其他职责。
分项义务 · 「街道办镇政府履行下列职责：」
-/
def check_d7f796a17a9e_68 := review .obligation 7
theorem rule_d7f796a17a9e_68 (xs : List Item) :
    check_d7f796a17a9e_68 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_d7f796a17a9e_68 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_d7f796a17a9e_68 (List.replicate 7 .yes) = .clear := by decide
example : check_d7f796a17a9e_68 (List.replicate 7 .unknown) = .pending := by decide
example : check_d7f796a17a9e_68 (List.replicate 6 .no) = .wrongCount := by decide

/- 《镇江市农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e01388444443
原文
第二条　本市行政区域内农村公路建设、管理、养护和运营，适用本条例。
本条例所称农村公路是指纳入农村公路规划的县道、乡道、村道及其附属设施，包括桥梁、隧道和渡口。
地域和事项 · 「本市行政区域内农村公路建设、管理、养护和运营，适用本条例。」
-/
def domain_55469f52a95f_2 : Domain := ⟨"江苏省", "镇江市", "农村公路建设、管理、养护和运营", false⟩
def check_55469f52a95f_2 := route domain_55469f52a95f_2
theorem rule_55469f52a95f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_55469f52a95f_2 p c fact other = .included ↔ territory domain_55469f52a95f_2 p c ∧
    fact domain_55469f52a95f_2.subject = .yes ∧ (domain_55469f52a95f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_55469f52a95f_2 p c fact other
example : check_55469f52a95f_2 "江苏省" "镇江市" (fun _ => .yes) .no = .included := by decide
example : check_55469f52a95f_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_55469f52a95f_2 "江苏省" "镇江市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《镇江市农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e01388444443
原文
第十一条　农村公路建设应当符合下列标准：
（一）新建县道不低于二级公路标准，改建县道不低于三级公路标准；
（二）新建乡道不低于三级公路标准，改建乡道不低于双车道四级公路标准；
（三）新建、改建村道不低于双车道四级公路标准。
受地形、地质等自然条件限制的路段，经辖市（区）交通运输主管部门组织论证后确定无法执行前款标准的，可以按照省级标准执行。
分项义务 · 「农村公路建设应当符合下列标准：」
-/
def check_55469f52a95f_11 := review .obligation 3
theorem rule_55469f52a95f_11 (xs : List Item) :
    check_55469f52a95f_11 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_55469f52a95f_11 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_55469f52a95f_11 (List.replicate 3 .yes) = .clear := by decide
example : check_55469f52a95f_11 (List.replicate 3 .unknown) = .pending := by decide
example : check_55469f52a95f_11 (List.replicate 2 .no) = .wrongCount := by decide

/- 《镇江市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a25384b010854
原文
第二条　本市行政区域内农贸市场规划、建设、经营、监督管理等活动，适用本条例。
地域和事项 · 「本市行政区域内农贸市场规划、建设、经营、监督管理等活动，适用本条例。」
-/
def domain_2b7ce37ec522_2 : Domain := ⟨"江苏省", "镇江市", "农贸市场规划、建设、经营、监督管理等活动", false⟩
def check_2b7ce37ec522_2 := route domain_2b7ce37ec522_2
theorem rule_2b7ce37ec522_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2b7ce37ec522_2 p c fact other = .included ↔ territory domain_2b7ce37ec522_2 p c ∧
    fact domain_2b7ce37ec522_2.subject = .yes ∧ (domain_2b7ce37ec522_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2b7ce37ec522_2 p c fact other
example : check_2b7ce37ec522_2 "江苏省" "镇江市" (fun _ => .yes) .no = .included := by decide
example : check_2b7ce37ec522_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2b7ce37ec522_2 "江苏省" "镇江市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《镇江市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a25384b010854
原文
第二十一条　场内经营者应当遵守下列规定：
（一）依法办理营业执照以及其他相关许可证件，在指定区域亮照、亮证经营；
（二）实行明码标价、诚信经营；
（三）不得占道经营、摊位外溢、私拉乱接；
（四）不得乱倒垃圾、乱堆杂物；
（五）法律、法规的其他规定。
分项义务 · 「场内经营者应当遵守下列规定：」
-/
def check_2b7ce37ec522_21 := review .obligation 5
theorem rule_2b7ce37ec522_21 (xs : List Item) :
    check_2b7ce37ec522_21 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2b7ce37ec522_21 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2b7ce37ec522_21 (List.replicate 5 .yes) = .clear := by decide
example : check_2b7ce37ec522_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_2b7ce37ec522_21 (List.replicate 4 .no) = .wrongCount := by decide

/- 《镇江市南朝陵墓石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738b6eaa0e2f
原文
第二条　本市行政区域内南朝陵墓石刻的保护、管理、研究、利用和文化传承等活动，适用本条例。
本条例所称南朝陵墓石刻，是指南朝帝后陵、王侯墓的石刻、墓葬和相关陵园遗址等不可移动文物。保护对象具体包括：
（一）石兽、石柱、石础、石龟趺等遗存；
（二）墓葬、神道、陵墙以及相关附属建（构）筑物等遗存；
（三）周边环境和历史风貌。
地域和事项 · 「本市行政区域内南朝陵墓石刻的保护、管理、研究、利用和文化传承等活动，适用本条例。」
-/
def domain_c90b427a2c0c_2 : Domain := ⟨"江苏省", "镇江市", "南朝陵墓石刻的保护、管理、研究、利用和文化传承等活动", false⟩
def check_c90b427a2c0c_2 := route domain_c90b427a2c0c_2
theorem rule_c90b427a2c0c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c90b427a2c0c_2 p c fact other = .included ↔ territory domain_c90b427a2c0c_2 p c ∧
    fact domain_c90b427a2c0c_2.subject = .yes ∧ (domain_c90b427a2c0c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c90b427a2c0c_2 p c fact other
example : check_c90b427a2c0c_2 "江苏省" "镇江市" (fun _ => .yes) .no = .included := by decide
example : check_c90b427a2c0c_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c90b427a2c0c_2 "江苏省" "镇江市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《镇江市城乡网格化社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a57021fd83182
原文
第二条　本市行政区域内城乡网格化社会治理及其相关活动，适用本条例。
地域和事项 · 「本市行政区域内城乡网格化社会治理及其相关活动，适用本条例。」
-/
def domain_93acef6c4369_2 : Domain := ⟨"江苏省", "镇江市", "城乡网格化社会治理及其相关活动", false⟩
def check_93acef6c4369_2 := route domain_93acef6c4369_2
theorem rule_93acef6c4369_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_93acef6c4369_2 p c fact other = .included ↔ territory domain_93acef6c4369_2 p c ∧
    fact domain_93acef6c4369_2.subject = .yes ∧ (domain_93acef6c4369_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_93acef6c4369_2 p c fact other
example : check_93acef6c4369_2 "江苏省" "镇江市" (fun _ => .yes) .no = .included := by decide
example : check_93acef6c4369_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_93acef6c4369_2 "江苏省" "镇江市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文
第二十二条　房屋装饰装修禁止实施下列危害房屋安全的行为：
（一）拆改房屋主要承重构件、抗震措施、防火措施；
（二）超过设计标准增加房屋荷载；
（三）法律、法规禁止的其他行为。
分项禁止 · 「房屋装饰装修禁止实施下列危害房屋安全的行为：」
-/
def check_c5fafa6f8ab2_22 := review .prohibition 3
theorem rule_c5fafa6f8ab2_22 (xs : List Item) :
    check_c5fafa6f8ab2_22 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_c5fafa6f8ab2_22 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_c5fafa6f8ab2_22 (List.replicate 3 .no) = .clear := by decide
example : check_c5fafa6f8ab2_22 (List.replicate 3 .unknown) = .pending := by decide
example : check_c5fafa6f8ab2_22 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文
第二十七条　有下列情形之一，需要继续使用房屋的，应当委托房屋安全鉴定单位进行房屋安全鉴定：
（一）地基基础、墙体或者其他承重构件出现明显下沉、裂缝、变形、腐蚀等情形的；
（二）因施工、堆物、撞击、火灾、爆炸等事故受损，影响房屋安全的；
（三）因洪涝、台风、地震、山体滑坡等自然灾害受损，影响房屋安全的；
（四）达到设计使用年限仍需继续使用的；
（五）学校、医院、体育场馆、车站、商场等人员密集场所的房屋，达到设计使用年限三分之二的，应当至少每五年进行一次安全鉴定；
（六）拟改变房屋原用途，涉及公共安全的；
（七）其他可能影响房屋安全需要鉴定的情形。
前款第一项、第三项、第四项、第五项、第六项、第七项鉴定由房屋安全责任人委托；第二项鉴定由事故责任人委托，无法确定事故责任人的由房屋安全责任人委托；因自然灾害或者爆炸、火灾等事故影响一定区域内房屋安全的，市、县级市（区）住房和城乡建设部门应当及时组织房屋安全鉴定单位进行鉴定。
房屋所在地的镇人民政府、街道办事处或者县级市（区）住房和城乡建设部门，应当督促房屋安全责任人或者事故责任人委托房屋安全鉴定。拒不委托且可能影响公共安全的，房屋所在地的镇人民政府、街道办事处或者县级市（区）住房和城乡建设部门可以委托鉴定；经鉴定属于危险房屋的，鉴定费用由房屋安全责任人承担。
列举情形之一 · 「有下列情形之一，需要继续使用房屋的，应当委托房屋安全鉴定单位进行房屋安全鉴定：」
-/
def check_c5fafa6f8ab2_27 := review .alternative 7
theorem rule_c5fafa6f8ab2_27 (xs : List Item) :
    check_c5fafa6f8ab2_27 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_c5fafa6f8ab2_27 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_c5fafa6f8ab2_27 (List.replicate 7 .no) = .clear := by decide
example : check_c5fafa6f8ab2_27 (List.replicate 7 .unknown) = .pending := by decide
example : check_c5fafa6f8ab2_27 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《镇江市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f1d7c92963
原文
第二条　本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。
本条例所称扬尘污染，是指房屋建筑施工、市政基础设施工程施工、建（构）筑物拆除、建筑物装饰装修、绿化施工、水利基础设施施工、交通设施施工、道路养护保洁、物料堆放运输和加工等活动以及城镇建成区内泥地裸露产生的粉尘颗粒物造成的大气污染。
地域和事项 · 「本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。」
-/
def domain_1e7b3b9168d1_2 : Domain := ⟨"江苏省", "镇江市", "扬尘污染防治及其监督管理活动", false⟩
def check_1e7b3b9168d1_2 := route domain_1e7b3b9168d1_2
theorem rule_1e7b3b9168d1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1e7b3b9168d1_2 p c fact other = .included ↔ territory domain_1e7b3b9168d1_2 p c ∧
    fact domain_1e7b3b9168d1_2.subject = .yes ∧ (domain_1e7b3b9168d1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1e7b3b9168d1_2 p c fact other
example : check_1e7b3b9168d1_2 "江苏省" "镇江市" (fun _ => .yes) .no = .included := by decide
example : check_1e7b3b9168d1_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1e7b3b9168d1_2 "江苏省" "镇江市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《镇江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f3342a5b1046
原文
第二条　本市行政区域内文明行为促进工作，适用本条例。
本条例所称文明行为，是指遵守宪法和法律、法规规定，体现社会主义核心价值观，维护公序良俗、引领社会风尚、推动社会文明进步的行为。
地域和事项 · 「本市行政区域内文明行为促进工作，适用本条例。」
-/
def domain_a13ccf2e9f5c_2 : Domain := ⟨"江苏省", "镇江市", "文明行为促进工作", false⟩
def check_a13ccf2e9f5c_2 := route domain_a13ccf2e9f5c_2
theorem rule_a13ccf2e9f5c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a13ccf2e9f5c_2 p c fact other = .included ↔ territory domain_a13ccf2e9f5c_2 p c ∧
    fact domain_a13ccf2e9f5c_2.subject = .yes ∧ (domain_a13ccf2e9f5c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a13ccf2e9f5c_2 p c fact other
example : check_a13ccf2e9f5c_2 "江苏省" "镇江市" (fun _ => .yes) .no = .included := by decide
example : check_a13ccf2e9f5c_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a13ccf2e9f5c_2 "江苏省" "镇江市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《镇江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f3342a5b1046
原文
第二十一条　公民应当文明养犬，禁止下列行为：
（一）在限养区内饲养烈性犬只和大型犬只；
（二）驱使或者放任犬只恐吓、伤害他人；
（三）遛犬不牵绳，不清理粪便；
（四）犬吠干扰他人正常生活；
（五）携带除军警犬、引导犬之外的犬只出入学校、医院、商场、宾馆、饭店、超市等人员密集场所和搭乘公共交通工具。
前款规定的限养区，烈性犬、大型犬的体型和具体品种认定标准，由市人民政府规定并公布。
分项禁止 · 「公民应当文明养犬，禁止下列行为：」
-/
def check_a13ccf2e9f5c_21 := review .prohibition 5
theorem rule_a13ccf2e9f5c_21 (xs : List Item) :
    check_a13ccf2e9f5c_21 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_a13ccf2e9f5c_21 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_a13ccf2e9f5c_21 (List.replicate 5 .no) = .clear := by decide
example : check_a13ccf2e9f5c_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_a13ccf2e9f5c_21 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《镇江市未成年残疾人保障规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4ca28204eb2
原文
第四条　市、县级市（区）人民政府应当建立零到六周岁儿童残疾筛查机制，为未成年残疾人提供系统连续的筛查、诊断、干预、治疗、康复一体化服务。
民政部门应当加强婚检宣传，引导申请结婚登记人员自愿参加婚前卫生指导、咨询和医学检查。
卫生健康部门应当加强残疾预防工作，履行下列职责：
（一）按照愿筛尽筛的原则，落实新生儿疾病筛查工作；
（二）会同民政、妇联等部门、单位，做好婚前、孕前、孕期卫生保健宣传、指导和咨询工作，倡导开展婚前医学检查、孕前优生健康检查以及产前筛查、诊断；
（三）会同残疾人联合会定期开展零至六周岁儿童视力、听力、智力、肢体残疾、孤独症等筛查工作。
分项义务 · 「卫生健康部门应当加强残疾预防工作，履行下列职责：」
-/
def check_f7c25936246c_4 := review .obligation 3
theorem rule_f7c25936246c_4 (xs : List Item) :
    check_f7c25936246c_4 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_f7c25936246c_4 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_f7c25936246c_4 (List.replicate 3 .yes) = .clear := by decide
example : check_f7c25936246c_4 (List.replicate 3 .unknown) = .pending := by decide
example : check_f7c25936246c_4 (List.replicate 2 .no) = .wrongCount := by decide

/- 《镇江市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084eab63428c7
原文
第二条　本市行政区域内档案的收集、整理、保护、利用及其监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内档案的收集、整理、保护、利用及其监督管理活动，适用本条例。」
-/
def domain_4b1b80d56c97_2 : Domain := ⟨"江苏省", "镇江市", "档案的收集、整理、保护、利用及其监督管理活动", false⟩
def check_4b1b80d56c97_2 := route domain_4b1b80d56c97_2
theorem rule_4b1b80d56c97_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4b1b80d56c97_2 p c fact other = .included ↔ territory domain_4b1b80d56c97_2 p c ∧
    fact domain_4b1b80d56c97_2.subject = .yes ∧ (domain_4b1b80d56c97_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4b1b80d56c97_2 p c fact other
example : check_4b1b80d56c97_2 "江苏省" "镇江市" (fun _ => .yes) .no = .included := by decide
example : check_4b1b80d56c97_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4b1b80d56c97_2 "江苏省" "镇江市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文
第二条　本市行政区域内的火灾预防、扑救和相关应急救援工作，适用本条例。
地域和事项 · 「本市行政区域内的火灾预防、扑救和相关应急救援工作，适用本条例。」
-/
def domain_5f98bc38da1f_2 : Domain := ⟨"江苏省", "镇江市", "的火灾预防、扑救和相关应急救援工作", false⟩
def check_5f98bc38da1f_2 := route domain_5f98bc38da1f_2
theorem rule_5f98bc38da1f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5f98bc38da1f_2 p c fact other = .included ↔ territory domain_5f98bc38da1f_2 p c ∧
    fact domain_5f98bc38da1f_2.subject = .yes ∧ (domain_5f98bc38da1f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5f98bc38da1f_2 p c fact other
example : check_5f98bc38da1f_2 "江苏省" "镇江市" (fun _ => .yes) .no = .included := by decide
example : check_5f98bc38da1f_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5f98bc38da1f_2 "江苏省" "镇江市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《镇江市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588731209528c
原文
第十六条　电梯乘用人应当按照电梯安全注意事项和警示标志使用电梯，不得有下列行为：
（一）使用明示停用的电梯；
（二）超过额定载荷使用电梯；
（三）采用非安全手段开启电梯层门、轿厢门；
（四）破坏电梯安全标识、救援标识、零部件和其他附属设施；
（五）在电梯内吸烟、蹦跳、攀爬、打闹或者在运行的自动扶梯、自动人行道上逆行、滞留；
（六）非紧急情况下启动紧急制动装置；
（七）将电动自行车、摩托车带入载人电梯、自动扶梯或者自动人行道；
（八）运送建筑材料、建筑垃圾以及家具、电器等易造成电梯损坏的物品时，未采取安全防护、防洒漏措施；
（九）其他影响电梯安全运行的行为。
监护人应当履行对被监护人安全、文明使用电梯的监护职责。
分项禁止 · 「电梯乘用人应当按照电梯安全注意事项和警示标志使用电梯，不得有下列行为：」
-/
def check_e68a25aa4d11_16 := review .prohibition 9
theorem rule_e68a25aa4d11_16 (xs : List Item) :
    check_e68a25aa4d11_16 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_e68a25aa4d11_16 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_e68a25aa4d11_16 (List.replicate 9 .no) = .clear := by decide
example : check_e68a25aa4d11_16 (List.replicate 9 .unknown) = .pending := by decide
example : check_e68a25aa4d11_16 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《镇江市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588731209528c
原文
第二十条　有下列情形之一，可能影响电梯使用安全的，电梯所有权人、使用单位应当委托电梯检验、检测机构进行安全评估，并根据评估结论确定电梯是否继续使用或者对电梯及时进行修理、改造、更新：
（一）受到严重水浸或者火灾、雷击、地震等灾害影响的；
（二）使用期超过十五年或者故障频发的；
（三）其他需要进行安全评估的情形。
电梯零部件不能继续使用、不能保证安全性能，存在事故隐患的，应当及时更新。
列举情形之一 · 「有下列情形之一，可能影响电梯使用安全的，电梯所有权人、使用单位应当委托电梯检验、检测机构进行安全评估，并根据评估结论确定电梯是否继续使用或者对电梯及时进行修理、改造、更新：」
-/
def check_e68a25aa4d11_20 := review .alternative 3
theorem rule_e68a25aa4d11_20 (xs : List Item) :
    check_e68a25aa4d11_20 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_e68a25aa4d11_20 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_e68a25aa4d11_20 (List.replicate 3 .no) = .clear := by decide
example : check_e68a25aa4d11_20 (List.replicate 3 .unknown) = .pending := by decide
example : check_e68a25aa4d11_20 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《镇江市金山焦山北固山南山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f2c2983613
原文
第二十五条　由三山南山风景区管理机构审核的事项，应当符合下列要求：
（一）三山南山风景区总体规划和详细规划；
（二）三山南山风景区安全管理规定；
（三）建筑物、构筑物和其他设施的布局、高度、体量、造型、色彩等应当与周围景观和环境相协调；
（四）法律、法规规定的其他条件。
分项义务 · 「由三山南山风景区管理机构审核的事项，应当符合下列要求：」
-/
def check_16454eef4f5d_25 := review .obligation 4
theorem rule_16454eef4f5d_25 (xs : List Item) :
    check_16454eef4f5d_25 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_16454eef4f5d_25 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_16454eef4f5d_25 (List.replicate 4 .yes) = .clear := by decide
example : check_16454eef4f5d_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_16454eef4f5d_25 (List.replicate 3 .no) = .wrongCount := by decide

/- 《镇江市长江岸线资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f0bc032954
原文
第二条　本条例适用于本市行政区域内长江岸线资源的保护、利用和管理等活动。
地域和事项 · 「本条例适用于本市行政区域内长江岸线资源的保护、利用和管理等活动。」
-/
def domain_6e25e1714a0c_2 : Domain := ⟨"江苏省", "镇江市", "长江岸线资源的保护、利用和管理等活动", false⟩
def check_6e25e1714a0c_2 := route domain_6e25e1714a0c_2
theorem rule_6e25e1714a0c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6e25e1714a0c_2 p c fact other = .included ↔ territory domain_6e25e1714a0c_2 p c ∧
    fact domain_6e25e1714a0c_2.subject = .yes ∧ (domain_6e25e1714a0c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6e25e1714a0c_2 p c fact other
example : check_6e25e1714a0c_2 "江苏省" "镇江市" (fun _ => .yes) .no = .included := by decide
example : check_6e25e1714a0c_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6e25e1714a0c_2 "江苏省" "镇江市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《镇江市长江岸线资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f0bc032954
原文
第五条　在长江岸线资源的保护与管理中，有关部门依法履行下列职责：
（一）水行政主管部门负责对防洪安全、河势控制、水资源保护、水土保持等实施监督管理，查处非法采砂等行为；
（二）交通运输主管部门负责港口岸线的保护和管理，查处违法使用港口岸线的行为；
（三）自然资源和规划主管部门负责办理建设用地使用、登记及临时用地等手续，查处违法用地行为；
（四）生态环境主管部门负责建设项目生态环境影响报告书、生态环境影响报告表的审批，对污染防治实施监督管理。
发展改革、工业和信息化、财政、农业农村、公安、住房和城乡建设、文化和旅游等有关部门，在各自职责范围内做好长江岸线资源保护的相关工作。
分项义务 · 「在长江岸线资源的保护与管理中，有关部门依法履行下列职责：」
-/
def check_6e25e1714a0c_5 := review .obligation 4
theorem rule_6e25e1714a0c_5 (xs : List Item) :
    check_6e25e1714a0c_5 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_6e25e1714a0c_5 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_6e25e1714a0c_5 (List.replicate 4 .yes) = .clear := by decide
example : check_6e25e1714a0c_5 (List.replicate 4 .unknown) = .pending := by decide
example : check_6e25e1714a0c_5 (List.replicate 3 .no) = .wrongCount := by decide

/- 《镇江市长江岸线资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f0bc032954
原文
第二十八条　有下列情形之一的，由自然资源和规划主管部门报请有批准权的人民政府依法收回土地使用权：
（一）为公共利益需要使用土地；
（二）土地出让等有偿使用合同约定的使用期限届满，土地使用者未申请续期或者申请续期未获批准；
（三）被依法认定为闲置土地，未动工开发满两年；
（四）法律、行政法规规定的其他情形。
被依法认定为闲置土地，未动工开发满一年的，由自然资源和规划主管部门依法征缴土地闲置费。
列举情形之一 · 「有下列情形之一的，由自然资源和规划主管部门报请有批准权的人民政府依法收回土地使用权：」
-/
def check_6e25e1714a0c_28 := review .alternative 4
theorem rule_6e25e1714a0c_28 (xs : List Item) :
    check_6e25e1714a0c_28 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_6e25e1714a0c_28 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_6e25e1714a0c_28 (List.replicate 4 .no) = .clear := by decide
example : check_6e25e1714a0c_28 (List.replicate 4 .unknown) = .pending := by decide
example : check_6e25e1714a0c_28 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《镇江市非物质文化遗产项目代表性传承人条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ee27a724a
原文
第二条　本市行政区域内非物质文化遗产项目代表性传承人（以下简称非遗代表性传承人）的申报认定、权利义务、服务保障、监督管理等，适用本条例。
地域和事项 · 「本市行政区域内非物质文化遗产项目代表性传承人（以下简称非遗代表性传承人）的申报认定、权利义务、服务保障、监督管理等，适用本条例。」
-/
def domain_7da007a04c20_2 : Domain := ⟨"江苏省", "镇江市", "非物质文化遗产项目代表性传承人（以下简称非遗代表性传承人）的申报认定、权利义务、服务保障、监督管理等", false⟩
def check_7da007a04c20_2 := route domain_7da007a04c20_2
theorem rule_7da007a04c20_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7da007a04c20_2 p c fact other = .included ↔ territory domain_7da007a04c20_2 p c ∧
    fact domain_7da007a04c20_2.subject = .yes ∧ (domain_7da007a04c20_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7da007a04c20_2 p c fact other
example : check_7da007a04c20_2 "江苏省" "镇江市" (fun _ => .yes) .no = .included := by decide
example : check_7da007a04c20_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7da007a04c20_2 "江苏省" "镇江市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《镇江市非物质文化遗产项目代表性传承人条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ee27a724a
原文
第二十二条　申请项目资助的非遗代表性传承人应当在文化主管部门规定的时间内提出申请，并提交方案。方案应当包括下列内容：
（一）申请人的基本情况；
（二）申请资助的项目状况；
（三）项目资助经费的预算；
（四）开展传承、传播活动的方法、途径、步骤和预期效果；
（五）其他需要说明的事项。
分项义务 · 「方案应当包括下列内容：」
-/
def check_7da007a04c20_22 := review .obligation 5
theorem rule_7da007a04c20_22 (xs : List Item) :
    check_7da007a04c20_22 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_7da007a04c20_22 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_7da007a04c20_22 (List.replicate 5 .yes) = .clear := by decide
example : check_7da007a04c20_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_7da007a04c20_22 (List.replicate 4 .no) = .wrongCount := by decide

/- 《镇江香醋保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ca3904ad
原文
第八条　从事镇江香醋生产，应当遵守下列规范：
（一）以糯米、麸皮、大糠等为主要原料；
（二）采用传统复式糖化、酒精发酵、固态分层醋酸发酵、加炒米色淋醋等特殊工艺，在特制陶坛容器密封陈酿六个月以上；
（三）生产场所符合食醋生产卫生规范的国家标准；
（四）产品质量符合镇江香醋国家标准。
分项义务 · 「从事镇江香醋生产，应当遵守下列规范：」
-/
def check_f257aa95d353_8 := review .obligation 4
theorem rule_f257aa95d353_8 (xs : List Item) :
    check_f257aa95d353_8 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_f257aa95d353_8 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_f257aa95d353_8 (List.replicate 4 .yes) = .clear := by decide
example : check_f257aa95d353_8 (List.replicate 4 .unknown) = .pending := by decide
example : check_f257aa95d353_8 (List.replicate 3 .no) = .wrongCount := by decide

end LocalLaw.Supplement
