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

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文
第二十七条　乡镇人民代表大会会议期间，主席团履行下列职责：
（一）决定会议日程；
（二）向乡镇人民代表大会报告工作；
（三）提出会议选举办法草案；
（四）决定代表提出议案的截止时间，决定代表提出的议案是否列入大会议程；
（五）通过本级预算、决算的审查结果报告；
（六）通过议案处理意见的报告；
（七）依照法定程序确定乡镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长的候选人名单；
（八）决定对质询案的处理和将罢免案提请大会审议；
（九）依法提出民生实事项目票决办法草案；
（十）提出各项决议、决定草案，提请大会审议和表决；
（十一）组织依法选举产生的国家工作人员进行宪法宣誓；
（十二）发布公告；
（十三）其他依法需由主席团讨论决定的事项。
分项义务 · 「乡镇人民代表大会会议期间，主席团履行下列职责：」
-/
def check_3763467d367c_27 := review .obligation 13
theorem rule_3763467d367c_27 (xs : List Item) :
    check_3763467d367c_27 xs = .unmet ↔ xs.length = 13 ∧ Item.no ∈ xs :=
  finding_iff .obligation 13 xs
example : check_3763467d367c_27 (.no :: List.replicate 12 .unknown) = .unmet := by decide
example : check_3763467d367c_27 (List.replicate 13 .yes) = .clear := by decide
example : check_3763467d367c_27 (List.replicate 13 .unknown) = .pending := by decide
example : check_3763467d367c_27 (List.replicate 12 .no) = .wrongCount := by decide

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文
第二十八条　乡镇人民代表大会闭会期间，主席团履行下列职责：
（一）宣传贯彻宪法、法律、法规，上级人民代表大会及其常务委员会和本级人民代表大会的决议、决定；
（二）每年选择若干关系本乡镇群众切身利益和社会普遍关注的问题，有计划地安排代表听取和讨论乡镇人民政府的专项工作报告，对法律、法规实施情况进行检查，开展视察、调研等活动，听取和反映代表和群众对本级人民政府工作的建议、批评和意见；
（三）调查研究本行政区域内的重大问题，提请人民代表大会审议；
（四）建立和完善代表联系原选区选民和人民群众制度，定期组织代表向原选区选民报告履职情况，开展选民评议代表活动，接受选民监督；
（五）加强代表履职管理，建立代表履职档案，记录代表履职情况；
（六）向本级有关机关和组织交办代表提出的建议、批评和意见，对办理工作进行检查督促；
（七）听取代表资格审查委员会的代表资格审查报告，确认代表的资格或者确定代表的当选无效，公布代表名单；
（八）组织选民依法补选、罢免本级人民代表大会代表；
（九）办理本级人民代表大会交办和上级人民代表大会常务委员会委托办理的有关事项；
（十）其他依法需由主席团办理的事项。
主席团应当制定年度工作计划，对全面履行前款规定职责作出具体安排和部署。
分项义务 · 「乡镇人民代表大会闭会期间，主席团履行下列职责：」
-/
def check_3763467d367c_28 := review .obligation 10
theorem rule_3763467d367c_28 (xs : List Item) :
    check_3763467d367c_28 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_3763467d367c_28 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_3763467d367c_28 (List.replicate 10 .yes) = .clear := by decide
example : check_3763467d367c_28 (List.replicate 10 .unknown) = .pending := by decide
example : check_3763467d367c_28 (List.replicate 9 .no) = .wrongCount := by decide

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文
第三十一条　乡镇人民代表大会主席在主席团的领导下处理本级人民代表大会闭会期间的日常事务工作，主要履行下列职责：
（一）召集和主持本级人民代表大会主席团会议；
（二）负责筹备本级人民代表大会会议，组织实施本级人民代表大会和主席团决定的事项以及主席团年度工作计划；
（三）组织代表学习培训，组织、指导、协助代表小组开展活动；
（四）联系本级人民代表大会代表，根据主席团的安排，组织代表开展视察、调研等活动，了解和反映代表和群众对本级人民政府工作的建议、批评和意见，处理本级人民代表大会代表和人民群众的来信来访；
（五）受上级人民代表大会常务委员会委托，联系在本行政区域内居住和工作的上级人民代表大会代表；
（六）受理代表提出约见有关国家机关负责人的要求，联系和安排有关事宜；
（七）督促有关机关、组织办理本级人民代表大会代表提出的建议、批评和意见，并将办理情况向本级人民代表大会报告；
（八）负责代表联络站、代表联络室等代表联系群众平台的建设、管理；
（九）办理上级人民代表大会常务委员会和本级人民代表大会及其主席团交办或委托的工作事项。
乡镇人民代表大会副主席协助主席工作。主席因故不能履行职责时，由副主席代理主席职责。
分项义务 · 「乡镇人民代表大会主席在主席团的领导下处理本级人民代表大会闭会期间的日常事务工作，主要履行下列职责：」
-/
def check_3763467d367c_31 := review .obligation 9
theorem rule_3763467d367c_31 (xs : List Item) :
    check_3763467d367c_31 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_3763467d367c_31 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_3763467d367c_31 (List.replicate 9 .yes) = .clear := by decide
example : check_3763467d367c_31 (List.replicate 9 .unknown) = .pending := by decide
example : check_3763467d367c_31 (List.replicate 8 .no) = .wrongCount := by decide

/- 《海南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccc1c75f655c7
原文
第二条　在本省行政区域内从事产品生产、销售及质量监督活动，适用本条例。
地域和事项 · 「在本省行政区域内从事产品生产、销售及质量监督活动，适用本条例。」
-/
def domain_817c99c75cae_2 : Domain := ⟨"海南省", "", "从事产品生产、销售及质量监督活动", false⟩
def check_817c99c75cae_2 := route domain_817c99c75cae_2
theorem rule_817c99c75cae_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_817c99c75cae_2 p c fact other = .included ↔ territory domain_817c99c75cae_2 p c ∧
    fact domain_817c99c75cae_2.subject = .yes ∧ (domain_817c99c75cae_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_817c99c75cae_2 p c fact other
example : check_817c99c75cae_2 "海南省" "" (fun _ => .yes) .no = .included := by decide
example : check_817c99c75cae_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_817c99c75cae_2 "海南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海南省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018272b5cc045921
原文
第十四条　政府有关监督管理部门对企业实施执法监督检查，企业应当主动配合检查。有下列情形之一的，企业有权予以拒绝：
（一）执法人员少于两人的；
（二）不出示有效执法证件的；
（三）不出具执法监督检查文书的；
（四）没有明确的执法监督检查事项的；
（五）没有明确的法律、法规依据的。
因紧急检查未能出具执法监督检查文书的，政府有关监督管理部门应当于事后及时补送。
本条第一款规定的执法监督检查文书应当列明检查依据、检查事项、检查时限、检查人员及其负责人，并加盖本部门公章。
列举情形之一 · 「有下列情形之一的，企业有权予以拒绝：」
-/
def check_a1b660aa61e4_14 := review .alternative 5
theorem rule_a1b660aa61e4_14 (xs : List Item) :
    check_a1b660aa61e4_14 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_a1b660aa61e4_14 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_a1b660aa61e4_14 (List.replicate 5 .no) = .clear := by decide
example : check_a1b660aa61e4_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_a1b660aa61e4_14 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《海南省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280510c446b9
原文
第二十条　  
企业工会是职工代表大会的日常工作机构，在企业民主管理中履行下列职责：
（一）组织职工选举职工代表，征集职工和职工代表提案，负责职工代表大会和其它民主管理活动的筹备和组织工作，提出议题建议；
（二）组织专门委员会（小组）和职工代表检查监督职工代表大会决议、决定执行情况，职工和职工代表提案、合理化建议落实情况，厂务公开情况，集体合同及劳动安全卫生、女职工权益保护、工资调整机制等专项集体合同履行情况；
（三）提名进入董事会、监事会的职工代表和参加集体协商职工代表候选人；
（四）组织职工和职工代表学习法律、政策、业务和管理知识，负责职工代表培训、评议工作，受理职工代表的申诉和建议。
企业工会应当每年至少向上一级工会报告一次企业民主管理工作情况。
分项义务 · 「企业工会是职工代表大会的日常工作机构，在企业民主管理中履行下列职责：」
-/
def check_3d9a3046d31d_20 := review .obligation 4
theorem rule_3d9a3046d31d_20 (xs : List Item) :
    check_3d9a3046d31d_20 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_3d9a3046d31d_20 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_3d9a3046d31d_20 (List.replicate 4 .yes) = .clear := by decide
example : check_3d9a3046d31d_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_3d9a3046d31d_20 (List.replicate 3 .no) = .wrongCount := by decide

/- 《海南省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280510c446b9
原文
第二十四条　职工代表应当履行下列义务：
（一）学习并遵守法律、法规、政策和企业的规章制度，做好本职工作；
（二）参加企业各项民主管理活动，征求和反映职工的意见和要求，并客观真实地向企业反映；
（三）向职工报告履职情况，接受选举单位职工的监督；
（四）执行职工代表大会的决议、决定，完成职工代表大会交办的工作；
（五）法律、法规规定的其他义务。
分项义务 · 「职工代表应当履行下列义务：」
-/
def check_3d9a3046d31d_24 := review .obligation 5
theorem rule_3d9a3046d31d_24 (xs : List Item) :
    check_3d9a3046d31d_24 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_3d9a3046d31d_24 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_3d9a3046d31d_24 (List.replicate 5 .yes) = .clear := by decide
example : check_3d9a3046d31d_24 (List.replicate 5 .unknown) = .pending := by decide
example : check_3d9a3046d31d_24 (List.replicate 4 .no) = .wrongCount := by decide

/- 《海南省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280081b941d9
原文
第二条　在本省行政区域内从事公路的规划、建设、养护、经营、使用和管理，适用本条例。
本条例所称公路，包括国道、省道、县道、乡道和村道。
农垦公路分别纳入省道、县道、乡道、村道进行规划、建设、养护和管理。
地域和事项 · 「在本省行政区域内从事公路的规划、建设、养护、经营、使用和管理，适用本条例。」
-/
def domain_d41770e9370c_2 : Domain := ⟨"海南省", "", "从事公路的规划、建设、养护、经营、使用和管理", false⟩
def check_d41770e9370c_2 := route domain_d41770e9370c_2
theorem rule_d41770e9370c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d41770e9370c_2 p c fact other = .included ↔ territory domain_d41770e9370c_2 p c ∧
    fact domain_d41770e9370c_2.subject = .yes ∧ (domain_d41770e9370c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d41770e9370c_2 p c fact other
example : check_d41770e9370c_2 "海南省" "" (fun _ => .yes) .no = .included := by decide
example : check_d41770e9370c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d41770e9370c_2 "海南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188ad596aad2f9f
原文
第二条　本省行政区域内的养老服务以及相关扶持保障、监督管理等活动，适用本条例。
本条例所称养老服务，是指在家庭成员承担赡养、扶养义务的基础上，由政府和社会为老年人提供的生活照料、医疗保健、康复护理、文体娱乐、精神慰藉、紧急救援、安宁疗护等服务。
本条例所称养老服务机构，是指养老机构、居家社区养老服务机构，以及经营范围和组织章程中包含养老服务内容的其他企业事业单位和社会组织。
地域和事项 · 「本省行政区域内的养老服务以及相关扶持保障、监督管理等活动，适用本条例。」
-/
def domain_0fd56186d8c8_2 : Domain := ⟨"海南省", "", "的养老服务以及相关扶持保障、监督管理等活动", false⟩
def check_0fd56186d8c8_2 := route domain_0fd56186d8c8_2
theorem rule_0fd56186d8c8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0fd56186d8c8_2 p c fact other = .included ↔ territory domain_0fd56186d8c8_2 p c ∧
    fact domain_0fd56186d8c8_2.subject = .yes ∧ (domain_0fd56186d8c8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0fd56186d8c8_2 p c fact other
example : check_0fd56186d8c8_2 "海南省" "" (fun _ => .yes) .no = .included := by decide
example : check_0fd56186d8c8_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0fd56186d8c8_2 "海南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海南省养老机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb20473c0b
原文
第二条　本省行政区域内养老机构的设立、变更与注销，服务管理，扶持与监管，适用本条例。
本条例所称的养老机构，是指为老年人提供集中食宿和照料护理服务的机构。
地域和事项 · 「本省行政区域内养老机构的设立、变更与注销，服务管理，扶持与监管，适用本条例。」
-/
def domain_0d894aa28dd8_2 : Domain := ⟨"海南省", "", "养老机构的设立、变更与注销，服务管理，扶持与监管", false⟩
def check_0d894aa28dd8_2 := route domain_0d894aa28dd8_2
theorem rule_0d894aa28dd8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0d894aa28dd8_2 p c fact other = .included ↔ territory domain_0d894aa28dd8_2 p c ∧
    fact domain_0d894aa28dd8_2.subject = .yes ∧ (domain_0d894aa28dd8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0d894aa28dd8_2 p c fact other
example : check_0d894aa28dd8_2 "海南省" "" (fun _ => .yes) .no = .included := by decide
example : check_0d894aa28dd8_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0d894aa28dd8_2 "海南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海南省养老机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb20473c0b
原文
第二十二条　服务协议应当载明下列事项：
（一）养老机构的名称、住所、法定代表人或者主要负责人、联系方式；
（二）老年人及其代理人和老年人指定的经常联系人的姓名、住址、身份证明、联系方式；
（三）服务内容和服务方式；
（四）照料护理等级；
（五）收费标准以及费用支付方式；
（六）服务期限和地点；
（七）协议变更、解除与终止的条件；
（八）暂停服务的情形以及安置义务；
（九）终止的情形以及安置义务；
（十）意外伤害责任认定；
（十一）违约和争议解决方式；
（十二）当事人的权利和义务；
（十三）当事人协商一致的其他内容。
省民政部门应当提供服务协议示范文本，供养老机构与入住老年人或者其代理人参照使用。
分项义务 · 「服务协议应当载明下列事项：」
-/
def check_0d894aa28dd8_22 := review .obligation 13
theorem rule_0d894aa28dd8_22 (xs : List Item) :
    check_0d894aa28dd8_22 xs = .unmet ↔ xs.length = 13 ∧ Item.no ∈ xs :=
  finding_iff .obligation 13 xs
example : check_0d894aa28dd8_22 (.no :: List.replicate 12 .unknown) = .unmet := by decide
example : check_0d894aa28dd8_22 (List.replicate 13 .yes) = .clear := by decide
example : check_0d894aa28dd8_22 (List.replicate 13 .unknown) = .pending := by decide
example : check_0d894aa28dd8_22 (List.replicate 12 .no) = .wrongCount := by decide

/- 《海南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc60ad8354ea1
原文
第六条　各级人民政府农业机械化主管部门履行下列职责：
（一）贯彻执行有关农业机械管理的法律、法规；
（二）提出农业机械化发展规划草案，组织实施农业机械化发展规划；
（三）指导农业机械综合服务网络建设，协调开展农业机械社会化服务；
（四）指导农业机械科学研究、技术推广、教育培训；
（五）负责农业机械化的信息、统计和资金、物资的管理工作；
（六）负责农业机械安全监督管理工作，会同有关部门对农业机械产品质量、作业服务市场进行监督管理；
（七）法律、法规规定的其他职责。
分项义务 · 「各级人民政府农业机械化主管部门履行下列职责：」
-/
def check_3f7d5215997a_6 := review .obligation 7
theorem rule_3f7d5215997a_6 (xs : List Item) :
    check_3f7d5215997a_6 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_3f7d5215997a_6 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_3f7d5215997a_6 (List.replicate 7 .yes) = .clear := by decide
example : check_3f7d5215997a_6 (List.replicate 7 .unknown) = .pending := by decide
example : check_3f7d5215997a_6 (List.replicate 6 .no) = .wrongCount := by decide

/- 《海南省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764b9ba21e6ccb
原文
第二条　本条例适用于本省行政区域内华侨合法权益的保护。
本条例所称华侨，是指定居在国外的中国公民。华侨身份的认定，由县级以上侨务主管部门按照国家有关规定执行。
地域和事项 · 「本条例适用于本省行政区域内华侨合法权益的保护。」
-/
def domain_ce186ae79d0c_2 : Domain := ⟨"海南省", "", "华侨合法权益的保护", false⟩
def check_ce186ae79d0c_2 := route domain_ce186ae79d0c_2
theorem rule_ce186ae79d0c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ce186ae79d0c_2 p c fact other = .included ↔ territory domain_ce186ae79d0c_2 p c ∧
    fact domain_ce186ae79d0c_2.subject = .yes ∧ (domain_ce186ae79d0c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ce186ae79d0c_2 p c fact other
example : check_ce186ae79d0c_2 "海南省" "" (fun _ => .yes) .no = .included := by decide
example : check_ce186ae79d0c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ce186ae79d0c_2 "海南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海南省古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4000dd2289e
原文
第二条　本规定适用于本省行政区域内古树名木的保护管理工作。
地域和事项 · 「本规定适用于本省行政区域内古树名木的保护管理工作。」
-/
def domain_615757c8efba_2 : Domain := ⟨"海南省", "", "古树名木的保护管理工作", false⟩
def check_615757c8efba_2 := route domain_615757c8efba_2
theorem rule_615757c8efba_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_615757c8efba_2 p c fact other = .included ↔ territory domain_615757c8efba_2 p c ∧
    fact domain_615757c8efba_2.subject = .yes ∧ (domain_615757c8efba_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_615757c8efba_2 p c fact other
example : check_615757c8efba_2 "海南省" "" (fun _ => .yes) .no = .included := by decide
example : check_615757c8efba_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_615757c8efba_2 "海南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海南省各级人民代表大会及其常务委员会审查监督预算条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0085418054a5
原文
第十一条　预算草案初步方案应当包括下列内容：
（一）上一年度预算执行基本情况；
（二）预算的指导思想、政策要求、编制原则及有关说明；
（三）预算收入预测情况；
（四）支出预算总量与结构基本情况；
（五）政府债务有关情况；
（六）重点支出和重大项目安排和绩效目标情况；重大投资项目与国民经济和社会发展规划相衔接情况；
（七）上级转移支付和对下级转移支付提前告知情况；
（八）其他与预算有关的重要事项。
分项义务 · 「预算草案初步方案应当包括下列内容：」
-/
def check_3becb9c2f46d_11 := review .obligation 8
theorem rule_3becb9c2f46d_11 (xs : List Item) :
    check_3becb9c2f46d_11 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_3becb9c2f46d_11 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_3becb9c2f46d_11 (List.replicate 8 .yes) = .clear := by decide
example : check_3becb9c2f46d_11 (List.replicate 8 .unknown) = .pending := by decide
example : check_3becb9c2f46d_11 (List.replicate 7 .no) = .wrongCount := by decide

/- 《海南省各级人民代表大会及其常务委员会审查监督预算条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0085418054a5
原文
第三十条　县级以上人大常委会审查和批准决算时，应当听取和审议本级人民政府提出的审计机关关于上一年度预算执行和其他财政收支的审计工作报告，结合审计工作报告对本级决算草案进行审查。
审计工作报告应当包括下列内容：
（一）本级预算执行、决算草案、重要政策实施和财政资金绩效，以及其他财政收支的审计情况；
（二）国有资产管理、政府债务管理、重大政府投资项目等重点事项审计情况；
（三）审计查出的主要问题与原因以及改进工作的建议；
（四）其他需要报告的重要事项。
审计工作报告应当附问题清单，以及本级财政预算管理、国有资产管理等专项审计情况报告。
县级以上人大常委会认为必要时，可以对审计工作报告作出决议；根据监督工作需要，可以要求本级人民政府就有关问题进行专项审计，并报告审计结果。
分项义务 · 「审计工作报告应当包括下列内容：」
-/
def check_3becb9c2f46d_30 := review .obligation 4
theorem rule_3becb9c2f46d_30 (xs : List Item) :
    check_3becb9c2f46d_30 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_3becb9c2f46d_30 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_3becb9c2f46d_30 (List.replicate 4 .yes) = .clear := by decide
example : check_3becb9c2f46d_30 (List.replicate 4 .unknown) = .pending := by decide
example : check_3becb9c2f46d_30 (List.replicate 3 .no) = .wrongCount := by decide

/- 《海南省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f859ec38f3
原文
第十条　各级人民政府有关部门、社会团体、群众组织和人民武装部门在国防教育工作中分别履行下列职责：
(一)国防教育联席会议指定的部门负责国防教育的统筹安排、统一部署；
(二)教育部门应当将国防教育作为各级各类学校教育的重要内容，纳入教学计划；
(三)民政、人事、司法行政部门应当结合拥军优属、转业复员退伍军人安置和法制宣传工作，开展国防教育；
(四)人民武装、人民防空部门应当在民兵建设、预备役建设、征兵、人民防空等工作中进行经常性的国防教育，并主动与有关部门协调，保证国防教育工作的落实；
(五)文化、新闻、出版、广播、电影、电视等部门应当密切配合，采取多种形式开展国防教育；
(六)体育、卫生部门应当积极开展国防体育、战地救护等国防教育活动；
(七)工会、共青团、妇联及社会团体应当结合自己的工作，开展群众性国防教育活动。
分项义务 · 「各级人民政府有关部门、社会团体、群众组织和人民武装部门在国防教育工作中分别履行下列职责：」
-/
def check_40bead4a1e9c_10 := review .obligation 7
theorem rule_40bead4a1e9c_10 (xs : List Item) :
    check_40bead4a1e9c_10 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_40bead4a1e9c_10 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_40bead4a1e9c_10 (List.replicate 7 .yes) = .clear := by decide
example : check_40bead4a1e9c_10 (List.replicate 7 .unknown) = .pending := by decide
example : check_40bead4a1e9c_10 (List.replicate 6 .no) = .wrongCount := by decide

/- 《海南省地方志工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d412e4db7
原文
第四条　县级以上人民政府地方志工作机构主管本行政区域的地方志工作，履行下列职责：
（一）组织、指导、督促和检查地方志工作；
（二）拟定地方志工作规划和编纂方案；
（三）组织编纂地方志书、地方综合年鉴，制定地方志编纂业务规范；
（四）组织地方志稿件的审查和验收；
（五）搜集、整理和保存地方志资料，组织整理旧志；
（六）开发利用地方志资源，推动地方志理论研究与宣传工作，培训地方志编纂人员。
分项义务 · 「县级以上人民政府地方志工作机构主管本行政区域的地方志工作，履行下列职责：」
-/
def check_2cb58eb95cb1_4 := review .obligation 6
theorem rule_2cb58eb95cb1_4 (xs : List Item) :
    check_2cb58eb95cb1_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_2cb58eb95cb1_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_2cb58eb95cb1_4 (List.replicate 6 .yes) = .clear := by decide
example : check_2cb58eb95cb1_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_2cb58eb95cb1_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《海南省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f8d37081454d
原文
第二十四条　供水单位应当履行下列义务：
（一）保障稳定、不间断供水；
（二）按照规定对供水设施进行清洗、消毒，供水水质、水压符合国家规定的标准；
（三）及时检修、抢修供水设施；
（四）按时准确抄表，提供安全、便捷、高效的水费查询和结算服务；
（五）安装的结算水表符合国家计量规定，并定期检定、维修和更换；
（六）建立经营服务信息公开制度，通过实体营业厅、网络等渠道公开业务受理范围、办事程序和水质、水价等相关信息，接受公众监督；
（七）设立查询热线，建立投诉处理机制，快速响应、及时答复和处理用户反映的问题；
（八）完善生产经营管理和安全生产责任制度，加强供水从业人员的岗位培训和管理，依法设置安全生产机构或者配备安全生产管理人员；
（九）法律法规规定的其他义务。
分项义务 · 「供水单位应当履行下列义务：」
-/
def check_f50b929bac03_24 := review .obligation 9
theorem rule_f50b929bac03_24 (xs : List Item) :
    check_f50b929bac03_24 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_f50b929bac03_24 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_f50b929bac03_24 (List.replicate 9 .yes) = .clear := by decide
example : check_f50b929bac03_24 (List.replicate 9 .unknown) = .pending := by decide
example : check_f50b929bac03_24 (List.replicate 8 .no) = .wrongCount := by decide

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文
第三十三条　居民应当维护城市环境卫生，禁止下列行为：
（一）随地吐痰、吐槟榔渣汁、吐口香糖、便溺；
（二）乱扔果皮、纸屑、烟蒂、饮料罐、塑料袋等废弃物；
（三）乱倒生活垃圾、污水、粪便；
（四）法律、法规、规章规定的其他影响城市环境卫生的行为。
违反本条规定的，责令清除，处五十元罚款。
分项禁止 · 「居民应当维护城市环境卫生，禁止下列行为：」
-/
def check_062b51c15ee9_33 := review .prohibition 4
theorem rule_062b51c15ee9_33 (xs : List Item) :
    check_062b51c15ee9_33 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_062b51c15ee9_33 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_062b51c15ee9_33 (List.replicate 4 .no) = .clear := by decide
example : check_062b51c15ee9_33 (List.replicate 4 .unknown) = .pending := by decide
example : check_062b51c15ee9_33 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文
第五十七条　县级以上人民政府应当加强城乡容貌和环境卫生管理工作执法队伍建设，规范管理，明确执法程序。
城乡容貌和环境卫生行政主管部门及其工作人员，不得有下列行为：
（一）违法实施行政许可或者行政处罚的；
（二）对投诉、举报不依法受理的；
（三）侮辱、打骂或者以暴力方式对待当事人的；
（四）行政执法中故意损坏当事人物品的；
（五）侵占、私分暂扣物品、物件的；
（六）不出示证件执法或者不使用罚没专用票据的；
（七）其他滥用职权、玩忽职守、徇私舞弊、贪污受贿的行为。
违反前款规定的，由其上级机关或者监察机关对直接负责的主管人员和其他直接责任人员，依法给予行政处分；构成犯罪的，依法追究刑事责任；给当事人造成损失的，依法承担赔偿责任。
分项禁止 · 「城乡容貌和环境卫生行政主管部门及其工作人员，不得有下列行为：」
-/
def check_062b51c15ee9_57 := review .prohibition 7
theorem rule_062b51c15ee9_57 (xs : List Item) :
    check_062b51c15ee9_57 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_062b51c15ee9_57 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_062b51c15ee9_57 (List.replicate 7 .no) = .clear := by decide
example : check_062b51c15ee9_57 (List.replicate 7 .unknown) = .pending := by decide
example : check_062b51c15ee9_57 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文
第三十四条　在城市排水设施范围内，禁止下列行为：
（一）擅自在排水管道上圈占用地或兴建构筑物；
（二）向排水明沟、检查井、雨水口内倾倒垃圾、粪便、渣土等杂物；
（三）非维修、建设需要，在检查井、排水道口及排水明沟内，设闸堵水或安泵抽水；
（四）排水系统采取分流制的，不得将雨水管和污水管混接；
（五）其他损害城市排水设施的行为。
有毒、有害、含有易燃、易爆物质的污水，必须经过自行处理，达到国家规定的排放标准后，方可排入城市排水管道。
分项禁止 · 「在城市排水设施范围内，禁止下列行为：」
-/
def check_814bb514de71_34 := review .prohibition 5
theorem rule_814bb514de71_34 (xs : List Item) :
    check_814bb514de71_34 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_814bb514de71_34 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_814bb514de71_34 (List.replicate 5 .no) = .clear := by decide
example : check_814bb514de71_34 (List.replicate 5 .unknown) = .pending := by decide
example : check_814bb514de71_34 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《海南省城镇从业人员失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4b722a64c5a
原文
第二十二条　省社会保险行政部门是本省城镇从业人员失业保险的主管机关，履行下列职责：
（一）贯彻实施有关失业保险的法律、法规和规章；
（二）制定本省失业保险发展规划；
（三）指导失业保险经办机构的工作；
（四）对失业保险基金的收缴、管理和使用进行监督检查。
市、县、自治县社会保险行政部门是本市、县、自治县从业人员失业保险的主管机关。
分项义务 · 「省社会保险行政部门是本省城镇从业人员失业保险的主管机关，履行下列职责：」
-/
def check_5be887f8ce9a_22 := review .obligation 4
theorem rule_5be887f8ce9a_22 (xs : List Item) :
    check_5be887f8ce9a_22 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_5be887f8ce9a_22 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_5be887f8ce9a_22 (List.replicate 4 .yes) = .clear := by decide
example : check_5be887f8ce9a_22 (List.replicate 4 .unknown) = .pending := by decide
example : check_5be887f8ce9a_22 (List.replicate 3 .no) = .wrongCount := by decide

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文
第三十四条　禁止下列危害园林绿化及其设施的行为：
（一）偷盗、践踏、损毁树木花草；
（二）擅自在树木上悬挂或者张贴广告；
（三）在绿地内倾倒垃圾、有害废渣废水、油类或者堆放杂物；
（四）在绿地内建设建筑物和构筑物；
（五）在绿地内取土或者焚烧；
（六）违反规划在绿地内设置各类摊点；
（七）损坏座凳、雕塑、护栏、喷灌等园林设施；
（八）其他危害绿化或者绿化设施的行为。
在古树名木及古树后续资源保护范围内还不得敷设管线、架设电线、硬化地面及擅自移动或者破坏标志牌及保护设施。
分项禁止 · 「禁止下列危害园林绿化及其设施的行为：」
-/
def check_aeadc4615c3a_34 := review .prohibition 8
theorem rule_aeadc4615c3a_34 (xs : List Item) :
    check_aeadc4615c3a_34 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_aeadc4615c3a_34 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_aeadc4615c3a_34 (List.replicate 8 .no) = .clear := by decide
example : check_aeadc4615c3a_34 (List.replicate 8 .unknown) = .pending := by decide
example : check_aeadc4615c3a_34 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《海南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1348f1acd7c96
原文
第二条　本条例适用于本省行政区域内大气污染防治及其监督管理。
地域和事项 · 「本条例适用于本省行政区域内大气污染防治及其监督管理。」
-/
def domain_2d7c3fc23df0_2 : Domain := ⟨"海南省", "", "大气污染防治及其监督管理", false⟩
def check_2d7c3fc23df0_2 := route domain_2d7c3fc23df0_2
theorem rule_2d7c3fc23df0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2d7c3fc23df0_2 p c fact other = .included ↔ territory domain_2d7c3fc23df0_2 p c ∧
    fact domain_2d7c3fc23df0_2.subject = .yes ∧ (domain_2d7c3fc23df0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2d7c3fc23df0_2 p c fact other
example : check_2d7c3fc23df0_2 "海南省" "" (fun _ => .yes) .no = .included := by decide
example : check_2d7c3fc23df0_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2d7c3fc23df0_2 "海南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海南省妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841ddc75160357
原文
第三条　县级以上人民政府妇女儿童工作委员会组织实施本规定，负责协调、指导、督促本行政区域内妇女权益保障工作，具体履行下列职责：
（一）组织宣传男女平等基本国策以及保障妇女权益的法律、法规、规章和公共政策，检查、督促有关法律、法规、规章和公共政策的贯彻实施；
（二）研究、决定妇女权益保障工作的重大事项，参与涉及保障妇女权益重大问题的法规、规章和公共政策的制定；
（三）协调、指导有关部门做好妇女权益保障工作；
（四）督促有关部门依法查处侵害妇女权益的行为；
（五）表彰、奖励在妇女权益保障工作中成绩显著的组织和个人；
（六）其他应当由妇女儿童工作委员会履行的职责。
分项义务 · 「县级以上人民政府妇女儿童工作委员会组织实施本规定，负责协调、指导、督促本行政区域内妇女权益保障工作，具体履行下列职责：」
-/
def check_ca28d14acef3_3 := review .obligation 6
theorem rule_ca28d14acef3_3 (xs : List Item) :
    check_ca28d14acef3_3 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_ca28d14acef3_3 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_ca28d14acef3_3 (List.replicate 6 .yes) = .clear := by decide
example : check_ca28d14acef3_3 (List.replicate 6 .unknown) = .pending := by decide
example : check_ca28d14acef3_3 (List.replicate 5 .no) = .wrongCount := by decide

/- 《海南省宗教事务管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185098c16b37db2
原文
第二条　本规定适用于本省行政区域内的宗教事务及其管理活动。
地域和事项 · 「本规定适用于本省行政区域内的宗教事务及其管理活动。」
-/
def domain_01f12d90b26e_2 : Domain := ⟨"海南省", "", "的宗教事务及其管理活动", false⟩
def check_01f12d90b26e_2 := route domain_01f12d90b26e_2
theorem rule_01f12d90b26e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_01f12d90b26e_2 p c fact other = .included ↔ territory domain_01f12d90b26e_2 p c ∧
    fact domain_01f12d90b26e_2.subject = .yes ∧ (domain_01f12d90b26e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_01f12d90b26e_2 p c fact other
example : check_01f12d90b26e_2 "海南省" "" (fun _ => .yes) .no = .included := by decide
example : check_01f12d90b26e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_01f12d90b26e_2 "海南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128006bf941be
原文
第二十八条　有下列情形之一的，应当解除或者终止承包合同，并注销土地承包经营权证或者林权证：
（一）承包方提出书面申请，自愿交回全部承包地的；
（二）承包方的全部承包地被依法征收、征用的；
（三）承包方的全部承包地通过转让方式流转的；
（四）承包方的全部承包地被乡镇、村公共设施、公益事业建设依法占用的；
（五）承包期满的；
（六）承包方家庭成员全部死亡的；
（七）法律、法规规定的其他情形。
承包期内，承包方全家户口迁入设区的市、不设区的地级市城区和其他市、县、自治县人民政府所在地的城镇，转为非农业户口的，其以家庭承包方式承包的耕地应当交回发包方，同时解除承包合同，注销土地承包经营权证或者林木所有权证。承包方不交回的，发包方可以收回承包的耕地。
承包期内，发包方依法收回承包土地的，应当待当季农作物收获后再收回。承包方交回承包地或者发包方依法收回承包地时，承包方对其在承包地上种植长期经济作物的，有权获得相应的补偿。
列举情形之一 · 「有下列情形之一的，应当解除或者终止承包合同，并注销土地承包经营权证或者林权证：」
-/
def check_12f4262db827_28 := review .alternative 7
theorem rule_12f4262db827_28 (xs : List Item) :
    check_12f4262db827_28 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_12f4262db827_28 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_12f4262db827_28 (List.replicate 7 .no) = .clear := by decide
example : check_12f4262db827_28 (List.replicate 7 .unknown) = .pending := by decide
example : check_12f4262db827_28 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《海南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601733305bd130fd9
原文
第四条　县级以上人民政府负责妇女儿童工作的机构，负责组织、协调、指导、督促有关部门做好反家庭暴力工作，具体履行下列职责：
（一）组织宣传反家庭暴力有关法律、法规、规章，检查、督促其贯彻实施；
（二）组织研究反家庭暴力工作重大问题，提出解决方案和制定政策措施的建议；
（三）组织建立健全反家庭暴力工作联动机制，推动反家庭暴力多部门合作；
（四）组织开展与反家庭暴力有关的其他工作。
分项义务 · 「县级以上人民政府负责妇女儿童工作的机构，负责组织、协调、指导、督促有关部门做好反家庭暴力工作，具体履行下列职责：」
-/
def check_e7f397a13336_4 := review .obligation 4
theorem rule_e7f397a13336_4 (xs : List Item) :
    check_e7f397a13336_4 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e7f397a13336_4 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e7f397a13336_4 (List.replicate 4 .yes) = .clear := by decide
example : check_e7f397a13336_4 (List.replicate 4 .unknown) = .pending := by decide
example : check_e7f397a13336_4 (List.replicate 3 .no) = .wrongCount := by decide

/- 《海南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601733305bd130fd9
原文
第十四条　家庭暴力受害人及其法定代理人、近亲属可以向加害人或者受害人所在单位、居民委员会、村民委员会、妇女联合会、共产主义青年团、残疾人联合会等组织投诉、反映或者求助。有关组织接到家庭暴力投诉、反映或者求助后，应当采取下列措施：
（一）劝阻家庭暴力行为，批评教育加害人；
（二）协助受害人报案、就医、鉴定伤情、寻求庇护；
（三）进行调解，提供法律帮助和社会服务。
家庭暴力受害人及其法定代理人、近亲属也可以向公安机关报案或者依法向人民法院起诉。人民法院应当依法对家庭暴力受害人缓收、减收或者免收诉讼费用。
前款规定以外的组织和个人发现正在发生的家庭暴力行为，有权及时劝阻或者向公安机关报案。
分项义务 · 「有关组织接到家庭暴力投诉、反映或者求助后，应当采取下列措施：」
-/
def check_e7f397a13336_14 := review .obligation 3
theorem rule_e7f397a13336_14 (xs : List Item) :
    check_e7f397a13336_14 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_e7f397a13336_14 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_e7f397a13336_14 (List.replicate 3 .yes) = .clear := by decide
example : check_e7f397a13336_14 (List.replicate 3 .unknown) = .pending := by decide
example : check_e7f397a13336_14 (List.replicate 2 .no) = .wrongCount := by decide

/- 《海南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601733305bd130fd9
原文
第二十七条　公安机关协助人民法院执行人身安全保护令，应当采取下列措施：
（一）监督被申请人遵守人身安全保护令，保护申请人安全；
（二）接到被申请人违反人身安全保护令的报警后，及时出警处置，并向人民法院通报被申请人违反人身安全保护令和处置情况。
居民委员会、村民委员会、申请人和被申请人所在单位发现被申请人存在违反人身安全保护令行为的，应当及时报警或者向原作出人身安全保护令裁定的人民法院报告。
分项义务 · 「公安机关协助人民法院执行人身安全保护令，应当采取下列措施：」
-/
def check_e7f397a13336_27 := review .obligation 2
theorem rule_e7f397a13336_27 (xs : List Item) :
    check_e7f397a13336_27 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_e7f397a13336_27 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_e7f397a13336_27 (List.replicate 2 .yes) = .clear := by decide
example : check_e7f397a13336_27 (List.replicate 2 .unknown) = .pending := by decide
example : check_e7f397a13336_27 (List.replicate 1 .no) = .wrongCount := by decide

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文
第二条　本办法适用于本省行政区域内的政府采购活动。
本办法所称政府采购是指本省各级国家机关、事业单位和团体组织，全部或者部分使用财政性资金采购依法制定的集中采购目录以内或者采购限额标准以上的货物、工程和服务的行为。
第二款所称财政性资金，包括财政预算资金和纳入财政管理的其他资金。以财政性资金作为还款来源的借贷资金、以事业单位和团体组织占有或者使用的国有资产作担保的借贷资金视同财政性资金。
地域和事项 · 「本办法适用于本省行政区域内的政府采购活动。」
-/
def domain_fcd4a79e07d1_2 : Domain := ⟨"海南省", "", "的政府采购活动", false⟩
def check_fcd4a79e07d1_2 := route domain_fcd4a79e07d1_2
theorem rule_fcd4a79e07d1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fcd4a79e07d1_2 p c fact other = .included ↔ territory domain_fcd4a79e07d1_2 p c ∧
    fact domain_fcd4a79e07d1_2.subject = .yes ∧ (domain_fcd4a79e07d1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fcd4a79e07d1_2 p c fact other
example : check_fcd4a79e07d1_2 "海南省" "" (fun _ => .yes) .no = .included := by decide
example : check_fcd4a79e07d1_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fcd4a79e07d1_2 "海南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文
第十六条　采购代理机构开展政府采购活动，应当符合下列要求：
（一）编制政府采购文件，并送交采购人审核、确认；
（二）组织项目评审，维护评审纪律，做好相关服务；
（三）根据评审结果向采购人提交中标、成交候选供应商名单或者根据委托协议向采购人报告中标供应商；
（四）答复供应商的询问、质疑；
（五）及时公布政府采购信息，保存政府采购档案资料；
（六）法律、法规规定的其他事项。
采购代理机构应当建立健全各项规章制度，加强内部管理，配备必要的具有任职条件的采购工作人员，对采购工作人员进行培训考核和定期岗位轮换，提高工作效率，降低采购成本，保障服务质量。
分项义务 · 「采购代理机构开展政府采购活动，应当符合下列要求：」
-/
def check_fcd4a79e07d1_16 := review .obligation 6
theorem rule_fcd4a79e07d1_16 (xs : List Item) :
    check_fcd4a79e07d1_16 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_fcd4a79e07d1_16 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_fcd4a79e07d1_16 (List.replicate 6 .yes) = .clear := by decide
example : check_fcd4a79e07d1_16 (List.replicate 6 .unknown) = .pending := by decide
example : check_fcd4a79e07d1_16 (List.replicate 5 .no) = .wrongCount := by decide

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文
第十七条　采购代理机构在政府采购活动中不得有下列行为：
（一）故意拖延代理；
（二）转委托；
（三）违反规定收取代理费；
（四）采购价格高于同一地区同期同一品牌、型号市场平均价格；
（五）货物、工程和服务不符合采购需求；
（六）贿赂采购人及其他相关人员或者为其提供其他不正当利益。
集中采购机构还不得拒绝政府集中采购目录中通用类项目的采购代理。
分项禁止 · 「采购代理机构在政府采购活动中不得有下列行为：」
-/
def check_fcd4a79e07d1_17 := review .prohibition 6
theorem rule_fcd4a79e07d1_17 (xs : List Item) :
    check_fcd4a79e07d1_17 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_fcd4a79e07d1_17 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_fcd4a79e07d1_17 (List.replicate 6 .no) = .clear := by decide
example : check_fcd4a79e07d1_17 (List.replicate 6 .unknown) = .pending := by decide
example : check_fcd4a79e07d1_17 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文
第十九条　供应商参加政府采购活动，应当符合下列要求：
（一）具备法律、行政法规和采购人规定的条件；
（二）依法提供有关资料并接受采购人或者其委托的采购代理机构的资格审查，不得弄虚作假骗取政府采购供应商资格，不得提供虚假资料谋取中标或者成交；
（三）不得贿赂采购人、采购代理机构及其相关人员或者为其提供其他不正当利益；
（四）在投标过程中，不得以一致抬高投标报价，轮流以高价位或者低价位中标以及先内定中标者再参加投标及其他恶意串通手段参与投标；
（五）中标或者成交后，应当按规定与采购人签订采购合同，并严格履行合同；
（六）提供的货物、工程、服务应当价格合理，质量良好；
（七）对政府采购活动提出质疑或者投诉的，应当按照国家有关规定提出并附送有关证据材料；
（八）法律、法规规定的其他事项。
分项义务 · 「供应商参加政府采购活动，应当符合下列要求：」
-/
def check_fcd4a79e07d1_19 := review .obligation 8
theorem rule_fcd4a79e07d1_19 (xs : List Item) :
    check_fcd4a79e07d1_19 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_fcd4a79e07d1_19 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_fcd4a79e07d1_19 (List.replicate 8 .yes) = .clear := by decide
example : check_fcd4a79e07d1_19 (List.replicate 8 .unknown) = .pending := by decide
example : check_fcd4a79e07d1_19 (List.replicate 7 .no) = .wrongCount := by decide

/- 《海南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdae514d74e52
原文
第五条　村民委员会应当履行下列职责：
（一）建立健全各种工作制度，执行村民会议和村民代表会议的决定、决议，组织实施村民自治章程和村规民约，自觉接受村民监督；
（二）提出和组织实施本村发展规划，制定村民委员会年度工作计划，支持和组织村民依法发展各种形式的合作经济和其他经济，承担本村生产的服务和协调工作，尊重并支持农村集体经济组织依法独立进行经济活动的自主权，维护以家庭承包经营为基础、统分结合的双层经营体制，支持各类新型农业经营主体和新型职业农民的发展培育，保障农村集体经济组织和村民、承包经营户、联户或者合伙的财产权和其他合法权益；
（三）按照村庄规划和美丽乡村建设要求，整治村容村貌，改善居住环境，组织开展农村生产、生活服务设施建设，指导村民建设住宅；
（四）引导村民合理利用自然资源，保护和改善生态环境；
（五）管理本村财务、政府拨款和捐赠资金，建立健全民主理财制度，依法依规定期向村民公开财务收支情况；
（六）宣传宪法、法律、法规，宣传党和国家的政策，支持和推动村民履行法律规定的义务，维护村民的合法权益，协助维护社会治安，协助禁止黄、赌、毒，协助组织村民参与群防群治，协助处理信访事项和协调化解矛盾纠纷，协助做好社区矫正工作和刑满释放人员帮教工作；
（七）支持和引导村民践行社会主义核心价值观，开展社会主义精神文明建设活动，铸牢中华民族共同体意识，发展文化教育，普及科技知识，促进男女平等和家庭和睦，关心关爱老年人、留守儿童、残疾人和困难村民，增强团结互助，推进移风易俗，树立社会主义农村新风尚；
（八）支持和引导社会组织、社会工作者、志愿者等社会力量参与乡村治理和服务，推动乡村建设；
（九）组织村民参加抢险救灾和开展公益活动，并及时向乡镇人民政府报告灾害、疫情等突发事件，协助做好突发事件应对工作；
（十）协助乡镇人民政府开展工作，向人民政府及其有关部门反映村民的意见、要求和提出建议；
（十一）法律、法规、规章规定的其他职责。
村民委员会具有基层群众性自治组织法人资格，村民委员会主任为法定代表人。村民委员会可以从事为履行职能所需要的民事活动，但是不得提供担保。
分项义务 · 「村民委员会应当履行下列职责：」
-/
def check_c0a2890281fb_5 := review .obligation 11
theorem rule_c0a2890281fb_5 (xs : List Item) :
    check_c0a2890281fb_5 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_c0a2890281fb_5 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_c0a2890281fb_5 (List.replicate 11 .yes) = .clear := by decide
example : check_c0a2890281fb_5 (List.replicate 11 .unknown) = .pending := by decide
example : check_c0a2890281fb_5 (List.replicate 10 .no) = .wrongCount := by decide

/- 《海南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdae514d74e52
原文
第十八条　村民小组在村民委员会的组织下开展活动。
村民小组长应当履行下列职责：
（一）组织本小组村民开展各种生产、生活服务，组织办理本村民小组的公共事务和公益事业，协助村民委员会办理本村的有关事务；
（二）组织实施村民会议、村民代表会议、村民小组会议以及村民委员会作出的有关决定；
（三）召集村民小组会议讨论决定本小组的有关事项；
（四）收集并反映本小组村民的意见、建议。
分项义务 · 「村民小组长应当履行下列职责：」
-/
def check_c0a2890281fb_18 := review .obligation 4
theorem rule_c0a2890281fb_18 (xs : List Item) :
    check_c0a2890281fb_18 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_c0a2890281fb_18 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_c0a2890281fb_18 (List.replicate 4 .yes) = .clear := by decide
example : check_c0a2890281fb_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_c0a2890281fb_18 (List.replicate 3 .no) = .wrongCount := by decide

/- 《海南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdae514d74e52
原文
第二十八条　村务监督委员会应当履行下列职责：
（一）监督落实村民民主理财制度；
（二）监督落实村务公开制度；
（三）监督落实村民会议、村民代表会议、村民委员会会议、村民小组会议讨论决定的事项；
（四）法律、法规、规章规定的其他监督事项。
分项义务 · 「村务监督委员会应当履行下列职责：」
-/
def check_c0a2890281fb_28 := review .obligation 4
theorem rule_c0a2890281fb_28 (xs : List Item) :
    check_c0a2890281fb_28 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_c0a2890281fb_28 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_c0a2890281fb_28 (List.replicate 4 .yes) = .clear := by decide
example : check_c0a2890281fb_28 (List.replicate 4 .unknown) = .pending := by decide
example : check_c0a2890281fb_28 (List.replicate 3 .no) = .wrongCount := by decide

/- 《海南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba7fbd82678b
原文
第二十六条　从事生产建设活动，生产建设单位和个人应当遵守下列规定：
（一）减少地表扰动范围和土石方挖填量，提高土石方的利用效率；
（二）需要开挖地表土的，应当对地表土进行分层剥离，合理保护和利用；
（三）在生产建设施工过程中，应当采取截排水、沉沙、拦挡、苫盖、洒水等临时防护措施；
（四）生产建设活动结束后，应当及时在取土场、开挖面和渣土存放地的裸露土地上植树种草、恢复植被，对闭库的尾矿库进行复垦。
在干旱缺水地区从事生产建设活动，应当采取防止风力侵蚀措施，设置降水蓄渗设施，充分利用降水资源。
分项义务 · 「从事生产建设活动，生产建设单位和个人应当遵守下列规定：」
-/
def check_1a0fea2e80a9_26 := review .obligation 4
theorem rule_1a0fea2e80a9_26 (xs : List Item) :
    check_1a0fea2e80a9_26 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_1a0fea2e80a9_26 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_1a0fea2e80a9_26 (List.replicate 4 .yes) = .clear := by decide
example : check_1a0fea2e80a9_26 (List.replicate 4 .unknown) = .pending := by decide
example : check_1a0fea2e80a9_26 (List.replicate 3 .no) = .wrongCount := by decide

/- 《海南省实施《中华人民共和国海域使用管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d1eca909757e
原文
第二十七条　有下列情形之一的，原批准用海或者出让方案的人民政府可以依法收回海域使用权：
（一）取得海域使用权后连续闲置满二年的；
（二）以非有偿方式取得的海域使用权，虽然期限未满，但不再使用的；
（三）海域使用权人未按时缴纳海域使用金，经催缴后拒不缴纳的；
（四）擅自改变海域用途且拒不改正的；
（五）因公共利益或者国家安全需要在海域使用权期限届满前收回的；
（六）法律、法规规定或者海域使用权出让合同约定需要收回的其他情形。
因海域使用权人自身原因导致海域连续闲置满二年的，或者具有前款第二项、第三项、第四项规定的情形的，应当依法无偿收回海域使用权；因政府原因、不可抗力导致海域连续闲置满二年的，应当协商收回或者采取置换等方式处置；具有前款第五项规定的情形的，应当收回并根据海域使用年限和开发利用情况等依法给予补偿。
海域使用权收回的具体办法，由省人民政府自然资源和规划主管部门制定。
列举情形之一 · 「有下列情形之一的，原批准用海或者出让方案的人民政府可以依法收回海域使用权：」
-/
def check_8cd26a304bbc_27 := review .alternative 6
theorem rule_8cd26a304bbc_27 (xs : List Item) :
    check_8cd26a304bbc_27 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_8cd26a304bbc_27 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_8cd26a304bbc_27 (List.replicate 6 .no) = .clear := by decide
example : check_8cd26a304bbc_27 (List.replicate 6 .unknown) = .pending := by decide
example : check_8cd26a304bbc_27 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《海南省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807224748e7
原文
第十五条　单位和个人从事水域、滩涂养殖活动的，应当遵守下列规定：
（一）养殖范围和规模符合水域、滩涂养殖规划；
（二）不得使用国家和本省明令禁止的渔药、饵料、饲料、添加剂和化学药品，不得使用人用药品；
（三）不得向养殖区倾倒垃圾、弃置废弃的养殖设施；
（四）不得危害饮用水水源，不得妨碍农业灌溉；
（五）对病死的养殖水生动物、植物及时进行无害化处理；
（六）做好水产养殖用药、生产、销售记录，并保存2年；
（七）法律、法规和省人民政府的其他有关规定。
分项义务 · 「单位和个人从事水域、滩涂养殖活动的，应当遵守下列规定：」
-/
def check_0e1f08581592_15 := review .obligation 7
theorem rule_0e1f08581592_15 (xs : List Item) :
    check_0e1f08581592_15 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_0e1f08581592_15 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_0e1f08581592_15 (List.replicate 7 .yes) = .clear := by decide
example : check_0e1f08581592_15 (List.replicate 7 .unknown) = .pending := by decide
example : check_0e1f08581592_15 (List.replicate 6 .no) = .wrongCount := by decide

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文
第二条　本办法适用于本省行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人。
地域和事项 · 「本办法适用于本省行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人。」
-/
def domain_e83476478a4d_2 : Domain := ⟨"海南省", "", "的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人", false⟩
def check_e83476478a4d_2 := route domain_e83476478a4d_2
theorem rule_e83476478a4d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e83476478a4d_2 p c fact other = .included ↔ territory domain_e83476478a4d_2 p c ∧
    fact domain_e83476478a4d_2.subject = .yes ∧ (domain_e83476478a4d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e83476478a4d_2 p c fact other
example : check_e83476478a4d_2 "海南省" "" (fun _ => .yes) .no = .included := by decide
example : check_e83476478a4d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e83476478a4d_2 "海南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文
第三十三条　公共汽车、出租汽车、校车驶入停靠站应当遵守下列规定：
（一）在停靠站依次靠边停车；
（二）不得在停靠站以外的地点停车上下乘客；
（三）不得在停靠站内待客、揽客。
分项义务 · 「公共汽车、出租汽车、校车驶入停靠站应当遵守下列规定：」
-/
def check_e83476478a4d_33 := review .obligation 3
theorem rule_e83476478a4d_33 (xs : List Item) :
    check_e83476478a4d_33 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_e83476478a4d_33 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_e83476478a4d_33 (List.replicate 3 .yes) = .clear := by decide
example : check_e83476478a4d_33 (List.replicate 3 .unknown) = .pending := by decide
example : check_e83476478a4d_33 (List.replicate 2 .no) = .wrongCount := by decide

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文
第三十四条　牵引机动车应当遵守下列规定：
（一）牵引车与被牵引车应当由取得机动车驾驶证1年以上的驾驶人驾驶；
（二）道路设有两条以上机动车道的，在慢速车道内行驶；
（三）道路设有主路、辅路的，在辅路上行驶；
（四）全挂拖斗车、运载危险化学品车辆不得牵引车辆；
（五）使用软连接牵引时，牵引装置上设置反光标识物；
（六）不得牵引轮式专用机械车及其他轮式机械。
分项义务 · 「牵引机动车应当遵守下列规定：」
-/
def check_e83476478a4d_34 := review .obligation 6
theorem rule_e83476478a4d_34 (xs : List Item) :
    check_e83476478a4d_34 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_e83476478a4d_34 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_e83476478a4d_34 (List.replicate 6 .yes) = .clear := by decide
example : check_e83476478a4d_34 (List.replicate 6 .unknown) = .pending := by decide
example : check_e83476478a4d_34 (List.replicate 5 .no) = .wrongCount := by decide

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文
第六十三条　驾驶非机动车有下列行为之一的，处警告或者50元罚款：
（一）不按照交通信号规定通行或者不服从交通警察现场指挥通行；
（二）行经没有交通信号灯控制也没有交通警察指挥的交叉路口时，不让交通标志、标线指示优先通行的一方先行；
（三）在行车道内停车滞留或者在机动车之间穿行；
（四）逆向行驶，或者划有非机动车道不在非机动车道内行驶；
（五）在道路上2人以上骑行、驾驶独轮自行车或者驾驶不符合标准的自行车；
（六）在路段上有人行横道、行人过街设施的，不从人行横道、行人过街设施推行横过机动车道；
（七）牵引或者攀扶机动车、非机动车或者被机动车、非机动车牵引；
（八）驾驶没有鸣笛设备的有动力装置驱动的非机动车；
（九）非下肢残疾人驾驶残疾人机动轮椅车；
（十）双手离把、扶身并行、互相追逐、超速行驶、曲折竞驶；
（十一）进入高速公路或者禁止非机动车通行的立交桥和其他桥梁；
（十二）驾驶擅自改装的非机动车；
（十三）驾驶依法应当注册登记而未经注册登记的非机动车；
（十四）驾驶未安装制动装置或者制动装置失效的非机动车上道路行驶；
（十五）饮酒、吸毒后驾驶。
列举情形之一 · 「驾驶非机动车有下列行为之一的，处警告或者50元罚款：」
-/
def check_e83476478a4d_63 := review .alternative 15
theorem rule_e83476478a4d_63 (xs : List Item) :
    check_e83476478a4d_63 xs = .matched ↔ xs.length = 15 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 15 xs
example : check_e83476478a4d_63 (.yes :: List.replicate 14 .unknown) = .matched := by decide
example : check_e83476478a4d_63 (List.replicate 15 .no) = .clear := by decide
example : check_e83476478a4d_63 (List.replicate 15 .unknown) = .pending := by decide
example : check_e83476478a4d_63 (List.replicate 14 .yes) = .wrongCount := by decide

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文
第六十九条　在高速公路上驾驶、乘坐机动车有下列行为之一的，处200元罚款：
（一）倒车、逆行、穿越中央分隔带掉头或者在高速公路车道内停车；
（二）在匝道、减速车道上超车；
（三）上下乘客或者试车；
（四）在正常情况下低于规定的最低时速行驶；
（五）遇紧急情况停车未按规定设置警示标志；
（六）除执行任务的警车、消防车、救护车、工程救险车、公路养护车、公路作业车辆、公路监督检查车外，非紧急情况时在应急车道上或者路肩上行驶、停车；
（七）载货汽车车厢载人；
（八）非救援车、清障车在高速公路上拖曳故障车、肇事车；
（九）向车外抛扔物品；
（十）驾驶禁止驶入的机动车进入高速公路。
营运机动车在高速公路上下乘客的，除依照前款规定处罚外，对车辆所属运输单位处5000元罚款。
列举情形之一 · 「在高速公路上驾驶、乘坐机动车有下列行为之一的，处200元罚款：」
-/
def check_e83476478a4d_69 := review .alternative 10
theorem rule_e83476478a4d_69 (xs : List Item) :
    check_e83476478a4d_69 xs = .matched ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 10 xs
example : check_e83476478a4d_69 (.yes :: List.replicate 9 .unknown) = .matched := by decide
example : check_e83476478a4d_69 (List.replicate 10 .no) = .clear := by decide
example : check_e83476478a4d_69 (List.replicate 10 .unknown) = .pending := by decide
example : check_e83476478a4d_69 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文
第七十九条　交通警察有下列行为之一的，依法给予行政处分：
（一）违反规定条件、程序做出审批决定或者发放牌证、许可证；
（二）违法扣留车辆、机动车行驶证、驾驶证、车辆号牌；
（三）违反规定当场收缴罚款，依法当场收缴罚款但不开具罚款收据、不开具简易程序处罚决定或者不如实填写罚款金额；
（四）违法使用警报器、标志灯具；
（五）故意刁难违法行为人；
（六）因自身的过错与违法行为人或者群众发生纠纷或者冲突；
（七）徇私舞弊，不公正处理交通事故；
（八）接到具有重大影响的交通事故报告后，故意隐瞒不报、拖延报告，或者不及时处置，或者因处置不力导致事故后果扩大；
（九）利用职务上的便利收受他人财物或者谋取其他利益；
（十）其他违反法律法规的行为。
公安机关交通管理部门有前款所列行为之一的，对直接负责的主管人员和其他直接责任人员给予相应的行政处分。
列举情形之一 · 「交通警察有下列行为之一的，依法给予行政处分：」
-/
def check_e83476478a4d_79 := review .alternative 10
theorem rule_e83476478a4d_79 (xs : List Item) :
    check_e83476478a4d_79 xs = .matched ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 10 xs
example : check_e83476478a4d_79 (.yes :: List.replicate 9 .unknown) = .matched := by decide
example : check_e83476478a4d_79 (List.replicate 10 .no) = .clear := by decide
example : check_e83476478a4d_79 (List.replicate 10 .unknown) = .pending := by decide
example : check_e83476478a4d_79 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《海南省少数民族文化保护与开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806e79748a4
原文
第十四条　列入省少数民族文化保护名录的项目，省人民政府文化主管部门应当会同省人民政府民族工作部门确定相应的保护责任单位；保护责任单位应当具有该项目相对完整的资料，具备实施该项目保护计划的能力和开展传承、展示活动的场所及条件。
保护责任单位应当履行下列职责：
（一）收集该项目的资料、实物，并登记、整理、建档；
（二）保护该项目相关的文化场所；
（三）开展该项目的展示展演活动；
（四）为该项目传承及相关活动提供必要条件；
（五）定期报告该项目保护实施情况，并接受监督。
分项义务 · 「保护责任单位应当履行下列职责：」
-/
def check_a301548b3d4d_14 := review .obligation 5
theorem rule_a301548b3d4d_14 (xs : List Item) :
    check_a301548b3d4d_14 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_a301548b3d4d_14 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_a301548b3d4d_14 (List.replicate 5 .yes) = .clear := by decide
example : check_a301548b3d4d_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_a301548b3d4d_14 (List.replicate 4 .no) = .wrongCount := by decide

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文
第二条　本条例适用于本省行政区域内的一切单位、个人和接兵人员。
本条例所称征兵工作，是指平时依法征集义务兵的行为。
地域和事项 · 「本条例适用于本省行政区域内的一切单位、个人和接兵人员。」
-/
def domain_01ae8465a5f7_2 : Domain := ⟨"海南省", "", "的一切单位、个人和接兵人员", false⟩
def check_01ae8465a5f7_2 := route domain_01ae8465a5f7_2
theorem rule_01ae8465a5f7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_01ae8465a5f7_2 p c fact other = .included ↔ territory domain_01ae8465a5f7_2 p c ∧
    fact domain_01ae8465a5f7_2.subject = .yes ∧ (domain_01ae8465a5f7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_01ae8465a5f7_2 p c fact other
example : check_01ae8465a5f7_2 "海南省" "" (fun _ => .yes) .no = .included := by decide
example : check_01ae8465a5f7_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_01ae8465a5f7_2 "海南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文
第四十条　适龄公民、应征公民有下列行为之一的，一年内不予晋职、晋级、评定职称和晋升工资，不得报考升学和报考国家公务员，不得申请从事工商业经营，属在职人员的，并由所在单位给予行政处分：
(一)拒绝或者逃避兵役登记、征集的；
(二)体格检查时弄虚作假的。
拒绝或者逃避兵役登记、征集，经教育不改的，基层人民政府应当强制其履行兵役义务。
列举情形之一 · 「适龄公民、应征公民有下列行为之一的，一年内不予晋职、晋级、评定职称和晋升工资，不得报考升学和报考国家公务员，不得申请从事工商业经营，属在职人员的，并由所在单位给予行政处分：」
-/
def check_01ae8465a5f7_40 := review .alternative 2
theorem rule_01ae8465a5f7_40 (xs : List Item) :
    check_01ae8465a5f7_40 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_01ae8465a5f7_40 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_01ae8465a5f7_40 (List.replicate 2 .no) = .clear := by decide
example : check_01ae8465a5f7_40 (List.replicate 2 .unknown) = .pending := by decide
example : check_01ae8465a5f7_40 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《海南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa57d63b1e
原文
第二条　本条例适用于本省行政区域内的志愿服务活动。
地域和事项 · 「本条例适用于本省行政区域内的志愿服务活动。」
-/
def domain_6f1dcee04ca7_2 : Domain := ⟨"海南省", "", "的志愿服务活动", false⟩
def check_6f1dcee04ca7_2 := route domain_6f1dcee04ca7_2
theorem rule_6f1dcee04ca7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6f1dcee04ca7_2 p c fact other = .included ↔ territory domain_6f1dcee04ca7_2 p c ∧
    fact domain_6f1dcee04ca7_2.subject = .yes ∧ (domain_6f1dcee04ca7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6f1dcee04ca7_2 p c fact other
example : check_6f1dcee04ca7_2 "海南省" "" (fun _ => .yes) .no = .included := by decide
example : check_6f1dcee04ca7_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6f1dcee04ca7_2 "海南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa57d63b1e
原文
第十五条　志愿者应当履行下列义务：
（一）履行志愿服务承诺，服从志愿服务活动组织者的管理和安排；
（二）不损害志愿服务对象的合法权益，尊重志愿服务对象的意愿、人格和隐私，保守在志愿服务活动中获悉的依法受保护的秘密；
（三）不得向志愿服务对象索取或者变相索取报酬；
（四）不得以志愿者身份从事营利性活动或违背社会公德的活动；
（五）不能继续从事志愿服务活动时，提前告知志愿服务组织；
（六）依法应当承担的其他义务。
分项义务 · 「志愿者应当履行下列义务：」
-/
def check_6f1dcee04ca7_15 := review .obligation 6
theorem rule_6f1dcee04ca7_15 (xs : List Item) :
    check_6f1dcee04ca7_15 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_6f1dcee04ca7_15 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_6f1dcee04ca7_15 (List.replicate 6 .yes) = .clear := by decide
example : check_6f1dcee04ca7_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_6f1dcee04ca7_15 (List.replicate 5 .no) = .wrongCount := by decide

/- 《海南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb04f73beb
原文
第八条　执收单位应当履行下列职责：
（一）向社会公布由本单位负责执收的政府非税收入依据、项目、标准、范围、对象、期限和程序；
（二）使用省人民政府财政部门统一印（监）制的政府非税收入票据执收政府非税收入；
（三）按照规定及时、足额收缴政府非税收入款项；
（四）记录、汇总、核对政府非税收入收缴情况，并定期报送同级财政部门；
（五）向社会公布本单位及其主管部门和同级财政、监察、审计、价格等部门的举报电话或者电子邮箱；
（六）法律、法规、规章规定的执收政府非税收入管理的其他职责。
分项义务 · 「执收单位应当履行下列职责：」
-/
def check_0c926f0b3f59_8 := review .obligation 6
theorem rule_0c926f0b3f59_8 (xs : List Item) :
    check_0c926f0b3f59_8 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_0c926f0b3f59_8 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_0c926f0b3f59_8 (List.replicate 6 .yes) = .clear := by decide
example : check_0c926f0b3f59_8 (List.replicate 6 .unknown) = .pending := by decide
example : check_0c926f0b3f59_8 (List.replicate 5 .no) = .wrongCount := by decide

/- 《海南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb04f73beb
原文
第十五条　执收的政府非税收入有下列情形之一的，应当办理退付：
（一）违法执收的；
（二）依法确认为误缴、误征需要退付的；
（三）待结算收入符合有关规定需要退付的；
（四）因征收依据调整需要退付的；
（五）经财政部门核准的其他退付情形。
按照规定应当由财政安排支出的事项，不得用退付处理。
列举情形之一 · 「执收的政府非税收入有下列情形之一的，应当办理退付：」
-/
def check_0c926f0b3f59_15 := review .alternative 5
theorem rule_0c926f0b3f59_15 (xs : List Item) :
    check_0c926f0b3f59_15 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_0c926f0b3f59_15 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_0c926f0b3f59_15 (List.replicate 5 .no) = .clear := by decide
example : check_0c926f0b3f59_15 (List.replicate 5 .unknown) = .pending := by decide
example : check_0c926f0b3f59_15 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《海南省旅游景区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f424633435
原文
第十一条　旅游景区开放应当具备下列条件：
（一）有必要的旅游配套服务和辅助设施；
（二）有必要的安全设施及制度，经过安全风险评估，满足安全条件；
（三）有必要的环境保护设施和生态保护措施；
（四）法律、法规规定的其他条件。
旅游景区开放前应当将证明景区开放条件的相关材料报市、县、自治县人民政府旅游主管部门备案。
分项义务 · 「旅游景区开放应当具备下列条件：」
-/
def check_1b2cdf90fd3b_11 := review .obligation 4
theorem rule_1b2cdf90fd3b_11 (xs : List Item) :
    check_1b2cdf90fd3b_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_1b2cdf90fd3b_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_1b2cdf90fd3b_11 (List.replicate 4 .yes) = .clear := by decide
example : check_1b2cdf90fd3b_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_1b2cdf90fd3b_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文
第十五条　有下列情形之一的，省人民政府无线电主管部门可以调整或者提前收回已许可的无线电频率：
（一）国家修改无线电频率划分或者规划的；
（二）根据重大公共安全和公共利益需要调整无线电频率的；
（三）法律、法规规定的其他情形。
因调整或者提前收回无线电频率，给无线电频率使用人造成财产损失的，应当依法给予补偿。
列举情形之一 · 「有下列情形之一的，省人民政府无线电主管部门可以调整或者提前收回已许可的无线电频率：」
-/
def check_f42452526143_15 := review .alternative 3
theorem rule_f42452526143_15 (xs : List Item) :
    check_f42452526143_15 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_f42452526143_15 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_f42452526143_15 (List.replicate 3 .no) = .clear := by decide
example : check_f42452526143_15 (List.replicate 3 .unknown) = .pending := by decide
example : check_f42452526143_15 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《海南省无障碍环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c02d3dec1b9a
原文
第十四条　建设无障碍设施应当遵守下列规定：
（一）主要道路、大型商业区和人口密集的居住区等的人行天桥和人行地下通道应当配备无障碍设施，人行道的路口、出入口位置应当设置缘石坡道，人行道信号灯应当设置语音提示装置；
（二）公共建筑的售票处、服务台、公用电话、饮水器等应当设置低位服务设施；
（三）公共建筑、公共交通设施的玻璃门、玻璃墙、楼梯口、电梯口和通道等处应当设置警示标志、信号或者指示装置；
（四）公共交通工具应当为残疾人、老年人等社会成员设置专座，并逐步安装字幕、语音报站装置和供视力障碍者识别的车辆导盲系统；停靠站设置盲文站牌的，站牌的位置、高度、形式和内容应当方便视觉障碍者使用；
（五）公交公司等应当配置一定比例方便乘坐轮椅乘客使用的无障碍车辆；
（六）公共建筑、室外公共厕所应当设置含有残疾人专用厕位和出入口坡道的无障碍卫生间。
分项义务 · 「建设无障碍设施应当遵守下列规定：」
-/
def check_a5a87b670d7f_14 := review .obligation 6
theorem rule_a5a87b670d7f_14 (xs : List Item) :
    check_a5a87b670d7f_14 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_a5a87b670d7f_14 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_a5a87b670d7f_14 (List.replicate 6 .yes) = .clear := by decide
example : check_a5a87b670d7f_14 (List.replicate 6 .unknown) = .pending := by decide
example : check_a5a87b670d7f_14 (List.replicate 5 .no) = .wrongCount := by decide

/- 《海南省机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13483cf097c13
原文
第二条　本省行政区域内机动车排气污染的防治，适用本规定。
地域和事项 · 「本省行政区域内机动车排气污染的防治，适用本规定。」
-/
def domain_020c32d3a2f5_2 : Domain := ⟨"海南省", "", "机动车排气污染的防治", false⟩
def check_020c32d3a2f5_2 := route domain_020c32d3a2f5_2
theorem rule_020c32d3a2f5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_020c32d3a2f5_2 p c fact other = .included ↔ territory domain_020c32d3a2f5_2 p c ∧
    fact domain_020c32d3a2f5_2.subject = .yes ∧ (domain_020c32d3a2f5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_020c32d3a2f5_2 p c fact other
example : check_020c32d3a2f5_2 "海南省" "" (fun _ => .yes) .no = .included := by decide
example : check_020c32d3a2f5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_020c32d3a2f5_2 "海南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海南省机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13483cf097c13
原文
第十五条　机动车排放污染维修治理企业应当遵守下列规定：
（一）具备机动车排放污染维修治理能力，配备相应的维修治理设备和专业技术人员，保证维修治理设备的正常运行；
（二）严格按照机动车排气污染防治的要求和有关技术规范、标准进行维修；
（三）与省人民政府交通运输主管部门联网，实时传输维修车辆相关信息，记录并备份排放达标维修情况；
（四）建立完整的机动车排放达标维修档案，实行档案电子化管理。
分项义务 · 「机动车排放污染维修治理企业应当遵守下列规定：」
-/
def check_020c32d3a2f5_15 := review .obligation 4
theorem rule_020c32d3a2f5_15 (xs : List Item) :
    check_020c32d3a2f5_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_020c32d3a2f5_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_020c32d3a2f5_15 (List.replicate 4 .yes) = .clear := by decide
example : check_020c32d3a2f5_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_020c32d3a2f5_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文
第十三条　村民选举委员会成员或者其近亲属被提名为村民委员会成员候选人的，应当退出村民选举委员会。
村民选举委员会成员在选举期间有下列情形之一的，其职务自行终止：
（一）无正当理由三次不参加村民选举委员会会议的；
（二）丧失行为能力或者被判处刑罚的；
（三）被羁押正在受侦查、起诉、审判的。
村民选举委员会成员不履行职责的，经村民会议、村民代表会议或者各村民小组会议同意，予以免职。
村民选举委员会成员缺额的，按原推选时的得票数，由得票多的递补；没有递补的，可以另行推选。
村民选举委员会成员变动的，由村民选举委员会公告，并报乡镇人民政府备案。
列举情形之一 · 「村民选举委员会成员在选举期间有下列情形之一的，其职务自行终止：」
-/
def check_95be9d924bec_13 := review .alternative 3
theorem rule_95be9d924bec_13 (xs : List Item) :
    check_95be9d924bec_13 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_95be9d924bec_13 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_95be9d924bec_13 (List.replicate 3 .no) = .clear := by decide
example : check_95be9d924bec_13 (List.replicate 3 .unknown) = .pending := by decide
example : check_95be9d924bec_13 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文
第三十九条　村民委员会成员在任期内有下列情形之一的，其职务自行终止：
（一）死亡、丧失行为能力的；
（二）被判处刑罚的；
（三）连续两次被民主评议不称职的；
（四）具有法律、法规规定的其他情形。
村民委员会成员在任期内被羁押正在受侦查、起诉、审判的，其职务自行中止。
列举情形之一 · 「村民委员会成员在任期内有下列情形之一的，其职务自行终止：」
-/
def check_95be9d924bec_39 := review .alternative 4
theorem rule_95be9d924bec_39 (xs : List Item) :
    check_95be9d924bec_39 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_95be9d924bec_39 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_95be9d924bec_39 (List.replicate 4 .no) = .clear := by decide
example : check_95be9d924bec_39 (List.replicate 4 .unknown) = .pending := by decide
example : check_95be9d924bec_39 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《海南省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83601d433e90
原文
第二条　在本省行政区域内从事林木种质资源保护、品种选育和林木种子生产经营、使用和管理等活动，适用本条例。
地域和事项 · 「在本省行政区域内从事林木种质资源保护、品种选育和林木种子生产经营、使用和管理等活动，适用本条例。」
-/
def domain_b74b4ce88ee8_2 : Domain := ⟨"海南省", "", "从事林木种质资源保护、品种选育和林木种子生产经营、使用和管理等活动", false⟩
def check_b74b4ce88ee8_2 := route domain_b74b4ce88ee8_2
theorem rule_b74b4ce88ee8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b74b4ce88ee8_2 p c fact other = .included ↔ territory domain_b74b4ce88ee8_2 p c ∧
    fact domain_b74b4ce88ee8_2.subject = .yes ∧ (domain_b74b4ce88ee8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b74b4ce88ee8_2 p c fact other
example : check_b74b4ce88ee8_2 "海南省" "" (fun _ => .yes) .no = .included := by decide
example : check_b74b4ce88ee8_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b74b4ce88ee8_2 "海南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海南省林长制规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c1c3578b679e
原文
第二条　本省行政区域内实施林长制，适用本规定。
本规定所称林长制，是指在行政区域或者生态区域内设立林长，负责领导、组织、协调、督促区域内林业资源及其生态系统保护发展的制度。
本规定所称林业资源，包括森林、林木、林地、野生动植物、湿地、草地等有关资源。
地域和事项 · 「本省行政区域内实施林长制，适用本规定。」
-/
def domain_6da3d22aaf0e_2 : Domain := ⟨"海南省", "", "实施林长制", false⟩
def check_6da3d22aaf0e_2 := route domain_6da3d22aaf0e_2
theorem rule_6da3d22aaf0e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6da3d22aaf0e_2 p c fact other = .included ↔ territory domain_6da3d22aaf0e_2 p c ∧
    fact domain_6da3d22aaf0e_2.subject = .yes ∧ (domain_6da3d22aaf0e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6da3d22aaf0e_2 p c fact other
example : check_6da3d22aaf0e_2 "海南省" "" (fun _ => .yes) .no = .included := by decide
example : check_6da3d22aaf0e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6da3d22aaf0e_2 "海南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海南省林长制规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c1c3578b679e
原文
第九条　乡镇（街道）林长、副林长履行下列职责：
（一）组织落实林业保护发展规划、林长制工作计划和工作方案，落实林业监督执法责任，完成林业资源保护发展的目标任务；
（二）督促指导村（社区）林长、副林长和生态护林员履行职责；
（三）督促指导森林、林木、林地的所有者、使用者和经营者履行主体管护责任，指导林业经营主体发展生产；
（四）加强野生动植物及其栖息地管护巡护，排查森林火灾隐患，督促加强野外火源管理；
（五）及时协调处理林业有害生物灾害、森林火灾隐患以及破坏林业资源等问题，并向上一级林长和有关部门报告；
（六）组织开展林业资源保护发展宣传教育；
（七）依据林长制要求和依法应当承担的其他职责。
分项义务 · 「乡镇（街道）林长、副林长履行下列职责：」
-/
def check_6da3d22aaf0e_9 := review .obligation 7
theorem rule_6da3d22aaf0e_9 (xs : List Item) :
    check_6da3d22aaf0e_9 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_6da3d22aaf0e_9 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_6da3d22aaf0e_9 (List.replicate 7 .yes) = .clear := by decide
example : check_6da3d22aaf0e_9 (List.replicate 7 .unknown) = .pending := by decide
example : check_6da3d22aaf0e_9 (List.replicate 6 .no) = .wrongCount := by decide

/- 《海南省林长制规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c1c3578b679e
原文
第十条　村（社区）林长、副林长履行下列职责：
（一）及时发现并劝阻违规野外用火、破坏林业资源等违法行为，并向乡镇（街道）林长、副林长或者相关部门报告，配合执法部门打击破坏林业资源违法犯罪行为；
（二）及时上报森林火灾、林业有害生物灾害、陆生野生动物疫源疫病、林木采伐、迹地更新等异常情况，协助做好森林火情早期处理等林业防灾减灾工作；
（三）协助督促指导森林、林木、林地的所有者、使用者和经营者履行管护主体责任；
（四）协助开展林业资源保护发展宣传教育；
（五）依据林长制要求和依法应当承担的其他职责。
分项义务 · 「村（社区）林长、副林长履行下列职责：」
-/
def check_6da3d22aaf0e_10 := review .obligation 5
theorem rule_6da3d22aaf0e_10 (xs : List Item) :
    check_6da3d22aaf0e_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_6da3d22aaf0e_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_6da3d22aaf0e_10 (List.replicate 5 .yes) = .clear := by decide
example : check_6da3d22aaf0e_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_6da3d22aaf0e_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《海南省林长制规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c1c3578b679e
原文
第十三条　省、市、县（区）林长制办事机构设在同级人民政府林业主管部门，配备专门工作人员，具体负责林长制日常工作。
林长制办事机构履行下列职责：
（一）负责实施林长制工作的指导、协调；
（二）拟定林长制相关制度、林长制工作计划和工作方案等，报同级林长同意后组织实施；
（三）组织开展林长制工作监督、检查、考核、调研等工作；
（四）承担林长制相关会议、信息公开、宣传培训等工作，推进部门协作；
（五）承担同级林长巡林的相关具体工作，并提供责任区林业资源清单、问题清单、工作提示单以及其他巡林资料，及时将巡林工作中发现的问题移交相关单位处理，跟踪落实并将处理结果报告林长；
（六）督促落实林长会议部署的工作；
（七）组织建立林长制智慧信息管理系统，推动林长制网格化、信息化建设，建立林业资源信息共享机制；
（八）完成林长交办的其他工作。
乡镇人民政府、街道办事处应当明确承担林长制工作的机构或者人员。
分项义务 · 「林长制办事机构履行下列职责：」
-/
def check_6da3d22aaf0e_13 := review .obligation 8
theorem rule_6da3d22aaf0e_13 (xs : List Item) :
    check_6da3d22aaf0e_13 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_6da3d22aaf0e_13 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_6da3d22aaf0e_13 (List.replicate 8 .yes) = .clear := by decide
example : check_6da3d22aaf0e_13 (List.replicate 8 .unknown) = .pending := by decide
example : check_6da3d22aaf0e_13 (List.replicate 7 .no) = .wrongCount := by decide

/- 《海南省查处违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e6604794
原文
第二十三条　违法建筑具有下列情形之一的，属于本规定第九条所称不能拆除的城镇违法建筑：
（一）
部分拆除影响建筑物、构筑物主体结构安全或者整体拆除影响相邻建筑物、构筑物主体结构安全的；
（二） 现有拆除技术条件和地理环境无法实施拆除的；
（三） 拆除将对公共利益造成重大损害或者其他严重后果的。
负有查处职责的机关在认定不能拆除的城镇违法建筑时，应当会同土地、住房等行政管理部门组织专家进行论证；案情重大、复杂的，还应当征求该城镇违法建筑所在地人民政府的意见。
列举情形之一 · 「违法建筑具有下列情形之一的，属于本规定第九条所称不能拆除的城镇违法建筑：」
-/
def check_6d3e15d1f6f2_23 := review .alternative 3
theorem rule_6d3e15d1f6f2_23 (xs : List Item) :
    check_6d3e15d1f6f2_23 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_6d3e15d1f6f2_23 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_6d3e15d1f6f2_23 (List.replicate 3 .no) = .clear := by decide
example : check_6d3e15d1f6f2_23 (List.replicate 3 .unknown) = .pending := by decide
example : check_6d3e15d1f6f2_23 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《海南省校外托管机构管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01912bb26f410144
原文
第五条　从事校外托管服务应当符合下列要求：
（一）依法进行市场主体登记或者民办非企业单位登记；
（二）服务场所、设施符合消防、建筑、卫生、食品经营、食品安全法律、法规、规章和本规定要求的相关条件；
（三）有与开办规模相适应的工作人员；
（四）法律、法规和规章规定的其他条件。
自然人、法人以及非法人组织设立营利性校外托管机构，应当依法向市场监督管理部门申请办理市场主体登记。校外托管机构的经营范围统一登记为“中小学生校外托管服务”。设立非营利性校外托管机构，应当经教育行政部门审查同意后依法向民政部门申请办理民办非企业单位登记。
分项义务 · 「从事校外托管服务应当符合下列要求：」
-/
def check_07ca87ca45ce_5 := review .obligation 4
theorem rule_07ca87ca45ce_5 (xs : List Item) :
    check_07ca87ca45ce_5 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_07ca87ca45ce_5 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_07ca87ca45ce_5 (List.replicate 4 .yes) = .clear := by decide
example : check_07ca87ca45ce_5 (List.replicate 4 .unknown) = .pending := by decide
example : check_07ca87ca45ce_5 (List.replicate 3 .no) = .wrongCount := by decide

/- 《海南省校外托管机构管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01912bb26f410144
原文
第十二条　校外托管机构及其工作人员不得实施下列行为：
（一）违规开展中小学课程教育和学习辅导活动；
（二）采取强迫或者诱导的方式向托管学生推销商品或者服务；
（三）宣扬含有淫秽、色情、暴力、邪教、迷信、赌博等危害学生身心健康或者违背公序良俗内容的信息；
（四）放任、唆使或者利用托管学生实施违法犯罪活动；
（五）法律、法规规定不得实施的其他行为。
分项禁止 · 「校外托管机构及其工作人员不得实施下列行为：」
-/
def check_07ca87ca45ce_12 := review .prohibition 5
theorem rule_07ca87ca45ce_12 (xs : List Item) :
    check_07ca87ca45ce_12 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_07ca87ca45ce_12 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_07ca87ca45ce_12 (List.replicate 5 .no) = .clear := by decide
example : check_07ca87ca45ce_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_07ca87ca45ce_12 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《海南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d56e2c927a1
原文
第二条　在本省行政区域内从事气象灾害防御活动，适用本条例。
本条例所称气象灾害，是指台风、暴雨、干旱、雷电、大风、低温、高温、大雾、冰雹、霾和龙卷风等所造成的灾害。
地域和事项 · 「在本省行政区域内从事气象灾害防御活动，适用本条例。」
-/
def domain_8dff7c4621df_2 : Domain := ⟨"海南省", "", "从事气象灾害防御活动", false⟩
def check_8dff7c4621df_2 := route domain_8dff7c4621df_2
theorem rule_8dff7c4621df_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8dff7c4621df_2 p c fact other = .included ↔ territory domain_8dff7c4621df_2 p c ∧
    fact domain_8dff7c4621df_2.subject = .yes ∧ (domain_8dff7c4621df_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8dff7c4621df_2 p c fact other
example : check_8dff7c4621df_2 "海南省" "" (fun _ => .yes) .no = .included := by decide
example : check_8dff7c4621df_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8dff7c4621df_2 "海南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d56e2c927a1
原文
第十三条　县级以上人民政府、有关部门应当根据气象灾害防御规划，结合本地气象灾害的特点和可能造成的危害，组织制定本行政区域、本部门的气象灾害应急预案，报上一级人民政府、有关部门备案，并向社会公布。
气象灾害应急预案应当包括下列内容：
（一）气象灾害应急组织指挥体系与职责；
（二）气象灾害预防与预警机制；
（三）气象灾害应急预案启动和响应程序；
（四）气象灾害应急处置和保障措施；
（五）灾后恢复、重建措施。
分项义务 · 「气象灾害应急预案应当包括下列内容：」
-/
def check_8dff7c4621df_13 := review .obligation 5
theorem rule_8dff7c4621df_13 (xs : List Item) :
    check_8dff7c4621df_13 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_8dff7c4621df_13 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_8dff7c4621df_13 (List.replicate 5 .yes) = .clear := by decide
example : check_8dff7c4621df_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_8dff7c4621df_13 (List.replicate 4 .no) = .wrongCount := by decide

/- 《海南省永久基本农田保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170326981de4bec
原文
第六条　划定永久基本农田时应当遵循下列原则：
（一）符合国土空间规划；
（二）有利于生态建设，正确处理耕地保护与经济发展、环境保护的关系；
（三）有利于农业生产结构调整，促进农业和农村经济的发展；
（四）不得改变土地承包者的承包经营权。
分项义务 · 「划定永久基本农田时应当遵循下列原则：」
-/
def check_64607af8c7d6_6 := review .obligation 4
theorem rule_64607af8c7d6_6 (xs : List Item) :
    check_64607af8c7d6_6 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_64607af8c7d6_6 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_64607af8c7d6_6 (List.replicate 4 .yes) = .clear := by decide
example : check_64607af8c7d6_6 (List.replicate 4 .unknown) = .pending := by decide
example : check_64607af8c7d6_6 (List.replicate 3 .no) = .wrongCount := by decide

/- 《海南省永久基本农田保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170326981de4bec
原文
第十一条　永久基本农田保护区划定成果经省自然资源主管部门和省农业农村主管部门验收确认后，各市、县、自治县人民政府应当设置保护标志牌和保护界桩，并予以公告。公告应当载明下列内容：
（一）永久基本农田保护区划区定界图；
（二）保护区地块名称、编号、四至范围与面积；
（三）其他应当载明的内容。
分项义务 · 「公告应当载明下列内容：」
-/
def check_64607af8c7d6_11 := review .obligation 3
theorem rule_64607af8c7d6_11 (xs : List Item) :
    check_64607af8c7d6_11 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_64607af8c7d6_11 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_64607af8c7d6_11 (List.replicate 3 .yes) = .clear := by decide
example : check_64607af8c7d6_11 (List.replicate 3 .unknown) = .pending := by decide
example : check_64607af8c7d6_11 (List.replicate 2 .no) = .wrongCount := by decide

/- 《海南省河道采砂管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc5cc33ee46b1
原文
第十二条　申请河道采砂权的单位或者个人应当具备下列条件：
（一）有经营河砂业务的营业执照；
（二）有符合规定的采砂作业方式；
（三）有符合要求的采砂设备和技术人员；
（四）用船舶采砂的，船舶登记证书、检验证书、船员证书齐全；
（五）法律、法规规定的其他条件。
河道采砂权由县级以上人民政府水行政主管部门通过招标、拍卖、挂牌等方式公开出让。
分项义务 · 「申请河道采砂权的单位或者个人应当具备下列条件：」
-/
def check_b021d08ccdaf_12 := review .obligation 5
theorem rule_b021d08ccdaf_12 (xs : List Item) :
    check_b021d08ccdaf_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b021d08ccdaf_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b021d08ccdaf_12 (List.replicate 5 .yes) = .clear := by decide
example : check_b021d08ccdaf_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_b021d08ccdaf_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《海南省河道采砂管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc5cc33ee46b1
原文
第十六条　从事河道采砂的单位或者个人应当遵守下列规定：
（一）按照许可开采范围、开采量采砂；
（二）在通航河道采砂作业应当符合通航安全管理要求并设立明显标志；
（三）采砂船舶、机具在禁采期按指定地点停泊、停放；
（四）未取得河道采砂许可手续的船舶、机具不得在可采区内滞留；
（五）采砂船舶、机具不得在禁采区、保留区内滞留。
分项义务 · 「从事河道采砂的单位或者个人应当遵守下列规定：」
-/
def check_b021d08ccdaf_16 := review .obligation 5
theorem rule_b021d08ccdaf_16 (xs : List Item) :
    check_b021d08ccdaf_16 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b021d08ccdaf_16 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b021d08ccdaf_16 (List.replicate 5 .yes) = .clear := by decide
example : check_b021d08ccdaf_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_b021d08ccdaf_16 (List.replicate 4 .no) = .wrongCount := by decide

/- 《海南省河道采砂管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc5cc33ee46b1
原文
第十七条　从事河道采砂的单位或者个人不得从事下列行为：
（一）危及水工程、水文、管线等设施以及岸坡安全；
（二）破坏河道、航道及沿岸生态环境；
（三）伪造、涂改采砂许可证；
（四）买卖、出租、出借或者以其他方式转让河道采砂许可证。
任何单位和个人不得在违法采砂现场装载河砂。
分项禁止 · 「从事河道采砂的单位或者个人不得从事下列行为：」
-/
def check_b021d08ccdaf_17 := review .prohibition 4
theorem rule_b021d08ccdaf_17 (xs : List Item) :
    check_b021d08ccdaf_17 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_b021d08ccdaf_17 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_b021d08ccdaf_17 (List.replicate 4 .no) = .clear := by decide
example : check_b021d08ccdaf_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_b021d08ccdaf_17 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文
第二十五条　有下列情形之一的，省公安边防机关经商有关机关，可以设立海上治安警戒区域等沿海边防治安特别管理区域：
（一）维护国家主权需要的；
（二）保护南海资源需要的；
（三）重大活动、赛事等安保勤务需要的；
（四）保护重大违法犯罪行为现场需要的；
（五）其他法定情形。
公安边防机关设立海上治安警戒区域等沿海边防治安特别管理区域的，应当明确区域的范围、期限、管理措施等事项并予以公告。
列举情形之一 · 「有下列情形之一的，省公安边防机关经商有关机关，可以设立海上治安警戒区域等沿海边防治安特别管理区域：」
-/
def check_6ac0902661c9_25 := review .alternative 5
theorem rule_6ac0902661c9_25 (xs : List Item) :
    check_6ac0902661c9_25 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_6ac0902661c9_25 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_6ac0902661c9_25 (List.replicate 5 .no) = .clear := by decide
example : check_6ac0902661c9_25 (List.replicate 5 .unknown) = .pending := by decide
example : check_6ac0902661c9_25 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《海南省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128007add41cf
原文
第二条　本省行政区域内的国家机关、社会团体、企业事业单位以及其他组织开展法制宣传教育，适用本条例。
地域和事项 · 「本省行政区域内的国家机关、社会团体、企业事业单位以及其他组织开展法制宣传教育，适用本条例。」
-/
def domain_5f1c1849c1ef_2 : Domain := ⟨"海南省", "", "的国家机关、社会团体、企业事业单位以及其他组织开展法制宣传教育", false⟩
def check_5f1c1849c1ef_2 := route domain_5f1c1849c1ef_2
theorem rule_5f1c1849c1ef_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5f1c1849c1ef_2 p c fact other = .included ↔ territory domain_5f1c1849c1ef_2 p c ∧
    fact domain_5f1c1849c1ef_2.subject = .yes ∧ (domain_5f1c1849c1ef_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5f1c1849c1ef_2 p c fact other
example : check_5f1c1849c1ef_2 "海南省" "" (fun _ => .yes) .no = .included := by decide
example : check_5f1c1849c1ef_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5f1c1849c1ef_2 "海南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海南省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128007add41cf
原文
第七条　县级以上司法行政部门是本行政区域法制宣传教育工作的主管部门，履行下列职责：
（一）贯彻执行有关法制宣传教育的法律、法规、决议、决定；
（二）会同有关部门组织、指导、协调和检查本行政区域法制宣传教育规划的实施，推进依法治理和法治创建工作；
（三）会同有关部门制定并组织实施本行政区域的法制宣传教育年度计划；
（四）组织法制宣传教育培训和考试；
（五）开展调查研究，总结推广法制宣传教育工作的典型经验；
（六）其他法制宣传教育事项。
分项义务 · 「县级以上司法行政部门是本行政区域法制宣传教育工作的主管部门，履行下列职责：」
-/
def check_5f1c1849c1ef_7 := review .obligation 6
theorem rule_5f1c1849c1ef_7 (xs : List Item) :
    check_5f1c1849c1ef_7 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5f1c1849c1ef_7 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5f1c1849c1ef_7 (List.replicate 6 .yes) = .clear := by decide
example : check_5f1c1849c1ef_7 (List.replicate 6 .unknown) = .pending := by decide
example : check_5f1c1849c1ef_7 (List.replicate 5 .no) = .wrongCount := by decide

/- 《海南省法律援助规定》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501819391cd4108f1
原文
第八条　有下列情形之一，当事人申请法律援助的，不受经济困难条件的限制：
（一）英雄烈士近亲属为维护英雄烈士的人格权益；
（二）因见义勇为行为主张相关民事权益；
（三）再审改判无罪请求国家赔偿；
（四）遭受虐待、遗弃或者家庭暴力的受害人主张相关权益；
（五）进城务工人员请求支付劳动报酬、工伤赔偿或者给予社会保险待遇；
（六）法律、法规、规章规定的其他情形。
残疾人有第六条第一款、第七条规定情形申请法律援助的，不受经济困难条件的限制。
列举情形之一 · 「有下列情形之一，当事人申请法律援助的，不受经济困难条件的限制：」
-/
def check_0b01b1ab2899_8 := review .alternative 6
theorem rule_0b01b1ab2899_8 (xs : List Item) :
    check_0b01b1ab2899_8 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_0b01b1ab2899_8 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_0b01b1ab2899_8 (List.replicate 6 .no) = .clear := by decide
example : check_0b01b1ab2899_8 (List.replicate 6 .unknown) = .pending := by decide
example : check_0b01b1ab2899_8 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《海南省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee30802dff
原文
第二十一条　有下列情形之一的，可以中止搜救行动：
（一）受气象、海况、技术状况等客观条件的限制，致使海上搜救行动无法或者难以进行的；
（二）继续搜救将严重危及参与搜救的船舶、设施、航空器和人员自身安全的。
上述情形消失时，应当恢复搜救行动。
列举情形之一 · 「有下列情形之一的，可以中止搜救行动：」
-/
def check_40a5c8f5e54a_21 := review .alternative 2
theorem rule_40a5c8f5e54a_21 (xs : List Item) :
    check_40a5c8f5e54a_21 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_40a5c8f5e54a_21 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_40a5c8f5e54a_21 (List.replicate 2 .no) = .clear := by decide
example : check_40a5c8f5e54a_21 (List.replicate 2 .unknown) = .pending := by decide
example : check_40a5c8f5e54a_21 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《海南省海岸治安管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03cf4e8d1f7c
原文
第十一条　有下列情形之一的，公安机关海岸管理部门可以决定有关船舶停航、改变航向、停止作业或者驶向指定地点，并通知农业农村、交通运输等部门和海事、海警等机构予以协助：
（一）反恐怖活动；
（二）处置严重暴力犯罪行为、保护重大刑事案件犯罪现场、追捕重大犯罪嫌疑人；
（三）处理重大治安事件或者保护重大治安事件现场；
（四）重大安全保卫任务；
（五）法律、法规规定的其他情形。
以上情形消失后，公安机关海岸管理部门应当立即解除有关措施，并通知农业农村、交通运输等部门和海事、海警等机构。
列举情形之一 · 「有下列情形之一的，公安机关海岸管理部门可以决定有关船舶停航、改变航向、停止作业或者驶向指定地点，并通知农业农村、交通运输等部门和海事、海警等机构予以协助：」
-/
def check_86af813c2d78_11 := review .alternative 5
theorem rule_86af813c2d78_11 (xs : List Item) :
    check_86af813c2d78_11 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_86af813c2d78_11 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_86af813c2d78_11 (List.replicate 5 .no) = .clear := by decide
example : check_86af813c2d78_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_86af813c2d78_11 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《海南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193af6a146456ea
原文
第十六条　任何单位和个人不得违反相关规定充装、运输、储存瓶装燃气。
瓶装燃气的经营者应当遵守下列规定：
（一）应当按照特种设备管理的规定办理气瓶使用登记，进行定期检验，不得给未办理使用登记、不符合安全技术规范要求的气瓶充装燃气；
（二）对残液量超过规定的气瓶，应当进行清残处理；
（三）对出站气瓶应当进行复检，合格后贴上充装合格证，未贴合格证的，不得出站；
（四）禁止违反安全标准超量充装瓶装燃气；
（五）禁止将移动式压力容器或者气瓶内的气体直接对气瓶进行倒装；
（六）在具备安全条件和符合安全距离的场所存放气瓶；
（七）储存的瓶装燃气应当符合国家规定的核定数量；
（八）不得擅自为非自有气瓶充装燃气；
（九）不得销售未经许可的充装单位充装的瓶装燃气或者销售充装单位擅自为非自有气瓶充装的瓶装燃气；
（十）法律、法规规定的其他要求。
分项义务 · 「瓶装燃气的经营者应当遵守下列规定：」
-/
def check_1f668803a248_16 := review .obligation 10
theorem rule_1f668803a248_16 (xs : List Item) :
    check_1f668803a248_16 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_1f668803a248_16 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_1f668803a248_16 (List.replicate 10 .yes) = .clear := by decide
example : check_1f668803a248_16 (List.replicate 10 .unknown) = .pending := by decide
example : check_1f668803a248_16 (List.replicate 9 .no) = .wrongCount := by decide

/- 《海南省珊瑚礁和砗磲保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7540737cf
原文
第二条　本规定适用于本省行政区域内珊瑚礁、砗磲的保护。
本规定所称珊瑚礁，是指各类以造礁石珊瑚为基础、与其他生物及非生物物质共同形成的生物性礁体和在其中生长的珊瑚物种，以及其他列入国家重点保护野生动物名录的珊瑚物种。
本规定所称砗磲，是指列入国家重点保护野生动物名录以及列入《濒危野生动植物种国际贸易公约》附录中的砗磲的所有种，包括活体和死体。
地域和事项 · 「本规定适用于本省行政区域内珊瑚礁、砗磲的保护。」
-/
def domain_d6b24cae87af_2 : Domain := ⟨"海南省", "", "珊瑚礁、砗磲的保护", false⟩
def check_d6b24cae87af_2 := route domain_d6b24cae87af_2
theorem rule_d6b24cae87af_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d6b24cae87af_2 p c fact other = .included ↔ territory domain_d6b24cae87af_2 p c ∧
    fact domain_d6b24cae87af_2.subject = .yes ∧ (domain_d6b24cae87af_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d6b24cae87af_2 p c fact other
example : check_d6b24cae87af_2 "海南省" "" (fun _ => .yes) .no = .included := by decide
example : check_d6b24cae87af_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d6b24cae87af_2 "海南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海南省生态保护红线管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a8bc79664369
原文
第二条　  本省行政区域内生态保护红线的划定和管理，适用本规定。
本规定所称生态保护红线，是指在生态空间范围内具有特殊重要生态功能、应当强制性严格保护的区域。
地域和事项 · 「本省行政区域内生态保护红线的划定和管理，适用本规定。」
-/
def domain_5b94af03ea2b_2 : Domain := ⟨"海南省", "", "生态保护红线的划定和管理", false⟩
def check_5b94af03ea2b_2 := route domain_5b94af03ea2b_2
theorem rule_5b94af03ea2b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5b94af03ea2b_2 p c fact other = .included ↔ territory domain_5b94af03ea2b_2 p c ∧
    fact domain_5b94af03ea2b_2.subject = .yes ∧ (domain_5b94af03ea2b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5b94af03ea2b_2 p c fact other
example : check_5b94af03ea2b_2 "海南省" "" (fun _ => .yes) .no = .included := by decide
example : check_5b94af03ea2b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5b94af03ea2b_2 "海南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海南省生态环境监测和评价规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a100e48d2506e
原文
第十五条　生态环境监测机构、依托自身开展自行监测的排污单位应当具备相应的场所、设施设备和专业技术人员。依法纳入检验检测机构资质认定管理的生态环境监测机构，应当取得检验检测机构资质认定证书。
从事生态环境监测活动的人员应当符合下列条件：
（一）具备与所处岗位相适应的相关专业知识；
（二）承担生态环境监测工作前应当经过必要的专业技能培训和能力确认；
（三）无法律法规禁止和限制从事生态环境监测活动的情形。
生态环境监测机构，包括生态环境主管部门和有关部门设立的生态环境监测机构，以及从事生态环境检验检测、生态环境监测设备运营维护等活动的社会生态环境监测机构。
分项义务 · 「从事生态环境监测活动的人员应当符合下列条件：」
-/
def check_764739cdae21_15 := review .obligation 3
theorem rule_764739cdae21_15 (xs : List Item) :
    check_764739cdae21_15 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_764739cdae21_15 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_764739cdae21_15 (List.replicate 3 .yes) = .clear := by decide
example : check_764739cdae21_15 (List.replicate 3 .unknown) = .pending := by decide
example : check_764739cdae21_15 (List.replicate 2 .no) = .wrongCount := by decide

/- 《海南省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673bd55e40747
原文
第二条　本省行政区域内电信设施建设与保护，适用本条例。
地域和事项 · 「本省行政区域内电信设施建设与保护，适用本条例。」
-/
def domain_9cae984094d0_2 : Domain := ⟨"海南省", "", "电信设施建设与保护", false⟩
def check_9cae984094d0_2 := route domain_9cae984094d0_2
theorem rule_9cae984094d0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9cae984094d0_2 p c fact other = .included ↔ territory domain_9cae984094d0_2 p c ∧
    fact domain_9cae984094d0_2.subject = .yes ∧ (domain_9cae984094d0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9cae984094d0_2 p c fact other
example : check_9cae984094d0_2 "海南省" "" (fun _ => .yes) .no = .included := by decide
example : check_9cae984094d0_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9cae984094d0_2 "海南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海南省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673bd55e40747
原文
第十八条　在国家机关、企事业单位办公和民用建筑物上设置小型天线、移动通信基站等公用电信设施时，应当遵守下列规定：
（一）满足建筑物的荷载；
（二）维护建筑物的安全性；
（三）保证建筑物的正常使用。
分项义务 · 「在国家机关、企事业单位办公和民用建筑物上设置小型天线、移动通信基站等公用电信设施时，应当遵守下列规定：」
-/
def check_9cae984094d0_18 := review .obligation 3
theorem rule_9cae984094d0_18 (xs : List Item) :
    check_9cae984094d0_18 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_9cae984094d0_18 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_9cae984094d0_18 (List.replicate 3 .yes) = .clear := by decide
example : check_9cae984094d0_18 (List.replicate 3 .unknown) = .pending := by decide
example : check_9cae984094d0_18 (List.replicate 2 .no) = .wrongCount := by decide

/- 《海南省电力建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a15328b294c8b
原文
第二条　本省行政区域内的电力规划、建设、生产、保护以及相关监督管理活动，适用本条例。
地域和事项 · 「本省行政区域内的电力规划、建设、生产、保护以及相关监督管理活动，适用本条例。」
-/
def domain_b939f600d908_2 : Domain := ⟨"海南省", "", "的电力规划、建设、生产、保护以及相关监督管理活动", false⟩
def check_b939f600d908_2 := route domain_b939f600d908_2
theorem rule_b939f600d908_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b939f600d908_2 p c fact other = .included ↔ territory domain_b939f600d908_2 p c ∧
    fact domain_b939f600d908_2.subject = .yes ∧ (domain_b939f600d908_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b939f600d908_2 p c fact other
example : check_b939f600d908_2 "海南省" "" (fun _ => .yes) .no = .included := by decide
example : check_b939f600d908_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b939f600d908_2 "海南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海南省电力建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a15328b294c8b
原文
第十四条　任何单位和个人不得从事下列危害电力线路以及其他电力设施安全的行为：
（一）在变电站围墙外缘三百米、架空电力线路两侧各三百米内放风筝、气球等，或者在变电站围墙外缘一千米、架空电力线路两侧各一千米内燃放“孔明灯”等可能影响电力设施安全的升空物体；
（二）堆砌、填埋、取土导致电力设施埋设深度改变，在架空电力线路下堆砌物体、抬高地面高程、增加建筑物以及构筑物高度导致线路安全距离不足的；
（三）侵入、破坏发电、输电、变电生产计算机信息系统，电力调度信息系统或者电力交易信息系统；
（四）法律法规禁止的危害电力设施安全的其他行为。
在发电厂、变电站（所）、换流站上空和架空电力线路保护区内不得进行无人驾驶航空器放飞和滑翔伞等活动；因农业、水利、交通运输、生态环境保护、测绘等作业需要放飞无人驾驶航空器的，应当征得电力设施所有人、管理人同意。电力设施所有人、管理人应当及时回复，告知相关安全技术要求。
分项禁止 · 「任何单位和个人不得从事下列危害电力线路以及其他电力设施安全的行为：」
-/
def check_b939f600d908_14 := review .prohibition 4
theorem rule_b939f600d908_14 (xs : List Item) :
    check_b939f600d908_14 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_b939f600d908_14 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_b939f600d908_14 (List.replicate 4 .no) = .clear := by decide
example : check_b939f600d908_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_b939f600d908_14 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文
第四十条　实行社会治安综合治理一票否决权制。
社会治安综合治理一票否决权，由县级以上社会治安综合治理委员会行使。
有下列情形之一的，实行社会治安综合治理一票否决：
(一)未能履行社会治安综合治理的责任，本行政区域、本部门、本单位治安问题突出，发生特大案件或者恶性事故，造成严重经济损失或者严重后果的；
(二)不及时化解社会矛盾，导致矛盾激化，危害社会稳定的；
(三)严重失职。导致社会治安秩序混乱或者发生影响当地社会稳定的重大治安事件的。
受一票否决的地区、部门、单位在当年及第二年度内不得评选为社会主义精神文明或者综合性先进单位，有关责任人在本地区、本部门、本单位的治安面貌改变之前，不得评选为先进、模范，不得晋职晋级或者奖励。
列举情形之一 · 「有下列情形之一的，实行社会治安综合治理一票否决：」
-/
def check_87004d71769d_40 := review .alternative 3
theorem rule_87004d71769d_40 (xs : List Item) :
    check_87004d71769d_40 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_87004d71769d_40 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_87004d71769d_40 (List.replicate 3 .no) = .clear := by decide
example : check_87004d71769d_40 (List.replicate 3 .unknown) = .pending := by decide
example : check_87004d71769d_40 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《海南省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdea0d1276e9b
原文
第二条　本条例适用于本省行政区域内的税收保障活动。
地域和事项 · 「本条例适用于本省行政区域内的税收保障活动。」
-/
def domain_4aad6caace83_2 : Domain := ⟨"海南省", "", "的税收保障活动", false⟩
def check_4aad6caace83_2 := route domain_4aad6caace83_2
theorem rule_4aad6caace83_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4aad6caace83_2 p c fact other = .included ↔ territory domain_4aad6caace83_2 p c ∧
    fact domain_4aad6caace83_2.subject = .yes ∧ (domain_4aad6caace83_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4aad6caace83_2 p c fact other
example : check_4aad6caace83_2 "海南省" "" (fun _ => .yes) .no = .included := by decide
example : check_4aad6caace83_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4aad6caace83_2 "海南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海南省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280713c348d6
原文
第九条　县级以上红十字会履行下列职责：
（一）宣传、贯彻有关红十字方面的法律、法规和规章；
（二）开展日常性募捐和专项募捐；
（三）开展备灾救灾工作，在自然灾害和突发事件中，对伤病人员和其他需要帮助的人员进行救助；
（四）普及卫生救护知识，组织开展现场急救技能培训，参与组织群众、志愿者参加自然灾害、事故灾难的现场救护；
（五）开展无偿献血和捐献造血干细胞、器官（组织）、遗体的宣传、动员以及有关组织工作；
（六）组织红十字会会员和志愿者开展便民利民的社区服务；
（七）对青少年进行红十字会知识、宗旨及健康和救护知识的宣传教育，组织开展有益于身心健康的红十字青少年活动和红十字志愿服务；
（八）普及预防艾滋病等疾病知识，组织开展医疗救助、义诊和咨询活动；
（九）开展专项社会救助活动，发展与红十字会宗旨相符的社会福利或者服务项目，开展项目化运作；
（十）加强与国内省、自治区、直辖市红十字会的交流合作，开展同香港、澳门、台湾红十字组织以及国外地方红十字会或者红新月会的交流合作；
（十一）承办本级人民政府和上级红十字会委托的相关事宜；
（十二）开展符合红十字会宗旨的其他活动。
分项义务 · 「县级以上红十字会履行下列职责：」
-/
def check_71b23470f524_9 := review .obligation 12
theorem rule_71b23470f524_9 (xs : List Item) :
    check_71b23470f524_9 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_71b23470f524_9 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_71b23470f524_9 (List.replicate 12 .yes) = .clear := by decide
example : check_71b23470f524_9 (List.replicate 12 .unknown) = .pending := by decide
example : check_71b23470f524_9 (List.replicate 11 .no) = .wrongCount := by decide

/- 《海南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840e18fcf2044c
原文
第二条　在本省行政区域内从事绿色建筑规划、建设、运行、改造等活动以及对绿色建筑的监督管理和促进激励，适用本条例。
本条例所称绿色建筑，是指在建筑的全寿命期内，节约资源、保护环境、减少污染，为人们提供健康、适用、高效的使用空间，最大限度地实现人与自然和谐共生的高质量建筑，包括民用建筑、工业建筑和市政基础设施。
地域和事项 · 「在本省行政区域内从事绿色建筑规划、建设、运行、改造等活动以及对绿色建筑的监督管理和促进激励，适用本条例。」
-/
def domain_6f95e019e52d_2 : Domain := ⟨"海南省", "", "从事绿色建筑规划、建设、运行、改造等活动以及对绿色建筑的监督管理和促进激励", false⟩
def check_6f95e019e52d_2 := route domain_6f95e019e52d_2
theorem rule_6f95e019e52d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6f95e019e52d_2 p c fact other = .included ↔ territory domain_6f95e019e52d_2 p c ∧
    fact domain_6f95e019e52d_2.subject = .yes ∧ (domain_6f95e019e52d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6f95e019e52d_2 p c fact other
example : check_6f95e019e52d_2 "海南省" "" (fun _ => .yes) .no = .included := by decide
example : check_6f95e019e52d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6f95e019e52d_2 "海南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840e18fcf2044c
原文
第十八条　绿色建筑的运行应当符合下列要求：
（一）运行管理制度完备；
（二）屋顶、外墙、外门窗等建筑围护结构完好，遮阳等设施设备运行正常；
（三）通风、空调、照明、水、电气、计量等设备系统运行正常；
（四）节能、节水指标符合国家和本省的规定；
（五）室内的温湿度、噪声、空气质量等环境指标达标；
（六）废气、污水、固体废弃物及其他有害物质排放和处置符合国家和本省的规定；
（七）国家和本省其他相关规定。
分项义务 · 「绿色建筑的运行应当符合下列要求：」
-/
def check_6f95e019e52d_18 := review .obligation 7
theorem rule_6f95e019e52d_18 (xs : List Item) :
    check_6f95e019e52d_18 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_6f95e019e52d_18 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_6f95e019e52d_18 (List.replicate 7 .yes) = .clear := by decide
example : check_6f95e019e52d_18 (List.replicate 7 .unknown) = .pending := by decide
example : check_6f95e019e52d_18 (List.replicate 6 .no) = .wrongCount := by decide

/- 《海南省网格化服务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d94119de11c9e
原文
第十一条　网格员有下列情形之一的，按照有关规定退出网格员队伍：
（一）不能胜任工作且经过培训仍不能胜任工作的，或者连续二年年度考核确定为不合格等次的；
（二）因不作为、乱作为，发生重大责任事故，造成恶劣影响或者严重后果的；
（三）违反本规定第十条规定，造成恶劣影响或者严重后果的；
（四）被依法追究刑事责任的；
（五）国家和本省规定不适合从事网格化服务管理工作的其他情形。
网格员退出由市、县（区）网格主管部门审核。市、县（区）网格主管部门在作出退出决定前，应当听取当事人的陈述和申辩。
列举情形之一 · 「网格员有下列情形之一的，按照有关规定退出网格员队伍：」
-/
def check_60bfad2c2212_11 := review .alternative 5
theorem rule_60bfad2c2212_11 (xs : List Item) :
    check_60bfad2c2212_11 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_60bfad2c2212_11 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_60bfad2c2212_11 (List.replicate 5 .no) = .clear := by decide
example : check_60bfad2c2212_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_60bfad2c2212_11 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《海南省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba49c0f5648f
原文
第二条　本省行政区域内节约能源（以下简称节能）及其相关的管理活动，适用本条例。
地域和事项 · 「本省行政区域内节约能源（以下简称节能）及其相关的管理活动，适用本条例。」
-/
def domain_2eb23fab9946_2 : Domain := ⟨"海南省", "", "节约能源（以下简称节能）及其相关的管理活动", false⟩
def check_2eb23fab9946_2 := route domain_2eb23fab9946_2
theorem rule_2eb23fab9946_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2eb23fab9946_2 p c fact other = .included ↔ territory domain_2eb23fab9946_2 p c ∧
    fact domain_2eb23fab9946_2.subject = .yes ∧ (domain_2eb23fab9946_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2eb23fab9946_2 p c fact other
example : check_2eb23fab9946_2 "海南省" "" (fun _ => .yes) .no = .included := by decide
example : check_2eb23fab9946_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2eb23fab9946_2 "海南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文
第四十一条　快递企业及其从业人员不得实施下列行为：
（一）违反国家规定，寄递禁止寄递的物品，或者未按规定寄递限制寄递的物品；
（二）相互串通操纵市场价格，损害其他快递企业或者用户的合法权益；
（三）冒用他人名称、商标标识和企业标识，扰乱市场经营秩序；
（四）私自开拆、隐匿、毁弃、扣留、盗窃用户快件；
（五）违法泄露在从事快递服务过程中知悉的用户信息；
（六）法律、法规禁止的其他行为。
分项禁止 · 「快递企业及其从业人员不得实施下列行为：」
-/
def check_54f7ec134c97_41 := review .prohibition 6
theorem rule_54f7ec134c97_41 (xs : List Item) :
    check_54f7ec134c97_41 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_54f7ec134c97_41 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_54f7ec134c97_41 (List.replicate 6 .no) = .clear := by decide
example : check_54f7ec134c97_41 (List.replicate 6 .unknown) = .pending := by decide
example : check_54f7ec134c97_41 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《海南省铁路安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e1010497d3b40
原文
第二条　本省行政区域内铁路的安全管理活动，适用本规定。
地域和事项 · 「本省行政区域内铁路的安全管理活动，适用本规定。」
-/
def domain_bdadb3aadfc6_2 : Domain := ⟨"海南省", "", "铁路的安全管理活动", false⟩
def check_bdadb3aadfc6_2 := route domain_bdadb3aadfc6_2
theorem rule_bdadb3aadfc6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bdadb3aadfc6_2 p c fact other = .included ↔ territory domain_bdadb3aadfc6_2 p c ∧
    fact domain_bdadb3aadfc6_2.subject = .yes ∧ (domain_bdadb3aadfc6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bdadb3aadfc6_2 p c fact other
example : check_bdadb3aadfc6_2 "海南省" "" (fun _ => .yes) .no = .included := by decide
example : check_bdadb3aadfc6_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bdadb3aadfc6_2 "海南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海南省院前医疗急救管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a30788e9028e8
原文
第六条　本省实行全省统一指挥调度运行与协作，由指定的指挥调度机构作为全省院前医疗急救统一指挥调度中心，承接全省院前医疗急救指挥调度日常工作，依托指挥调度信息化平台对院前医疗急救机构进行全省同城化指挥调度，按照统收分拣、属地负责的原则，实现急救呼叫统一受理，院前医疗急救救护车、急救人员统一调度，破除以行政区域划分范围的院前医疗急救格局。
指挥调度机构履行下列职责：
（一）负责本行政区域内院前医疗急救工作的业务指导，具体开展院前医疗急救服务质量控制工作，向卫生健康主管部门提供质量控制报告；
（二）参与指挥重大活动医疗保障、突发公共事件的紧急医疗救援工作；
（三）负责本行政区域内院前医疗急救工作的指挥和调度监管；
（四）法律、法规规定的其他职责。
分项义务 · 「指挥调度机构履行下列职责：」
-/
def check_8e86b1c274aa_6 := review .obligation 4
theorem rule_8e86b1c274aa_6 (xs : List Item) :
    check_8e86b1c274aa_6 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_8e86b1c274aa_6 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_8e86b1c274aa_6 (List.replicate 4 .yes) = .clear := by decide
example : check_8e86b1c274aa_6 (List.replicate 4 .unknown) = .pending := by decide
example : check_8e86b1c274aa_6 (List.replicate 3 .no) = .wrongCount := by decide

end LocalLaw.Supplement
