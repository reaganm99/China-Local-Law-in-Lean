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

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文
第二条　在本省行政区域内从事律师执业以及与律师管理相关的活动，适用本条例。
地域和事项 · 「在本省行政区域内从事律师执业以及与律师管理相关的活动，适用本条例。」
-/
def domain_90dd1051502b_2 : Domain := ⟨"陕西省", "", "从事律师执业以及与律师管理相关的活动", false⟩
def check_90dd1051502b_2 := route domain_90dd1051502b_2
theorem rule_90dd1051502b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_90dd1051502b_2 p c fact other = .included ↔ territory domain_90dd1051502b_2 p c ∧
    fact domain_90dd1051502b_2.subject = .yes ∧ (domain_90dd1051502b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_90dd1051502b_2 p c fact other
example : check_90dd1051502b_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_90dd1051502b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_90dd1051502b_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文
第十二条　律师有下列情形之一的，由省司法行政部门收回、注销其律师执业证书：
（一）受到吊销律师执业证书处罚的；
（二）原准予执业的决定被依法撤销的；
（三）丧失中华人民共和国国籍的；
（四）因本人不再从事律师职业申请注销的；
（五）因与所在律师事务所解除聘用合同或者所在的律师事务所被注销，在六个月内未被其他律师事务所聘用的；
（六）因其他原因终止律师执业的。
因前款第四项至第六项规定情形被注销律师执业证书的人员，重新申请律师执业的，按照法定程序申请。
律师正在接受司法机关、司法行政部门、律师协会立案调查期间，不得申请注销执业证书。
列举情形之一 · 「律师有下列情形之一的，由省司法行政部门收回、注销其律师执业证书：」
-/
def check_90dd1051502b_12 := review .alternative 6
theorem rule_90dd1051502b_12 (xs : List Item) :
    check_90dd1051502b_12 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_90dd1051502b_12 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_90dd1051502b_12 (List.replicate 6 .no) = .clear := by decide
example : check_90dd1051502b_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_90dd1051502b_12 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《陕西省志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd07071bce
原文
第十一条　志愿者协会和其他志愿服务组织应当履行下列职责：
（一）制订志愿服务计划并组织实施；
（二）根据应急救援、大型赛会等需要，组织志愿者提供公益性服务；
（三）建立健全和执行负责志愿者招募、培训、考核和激励等工作制度；
（四）负责志愿服务活动资金、物资的筹集、使用和管理，为志愿者提供必要帮助和保障；
（五）关心志愿者身心健康，维护志愿者的合法权益；
（六）组织开展志愿服务的宣传、交流与合作。
分项义务 · 「志愿者协会和其他志愿服务组织应当履行下列职责：」
-/
def check_9a8640773da2_11 := review .obligation 6
theorem rule_9a8640773da2_11 (xs : List Item) :
    check_9a8640773da2_11 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_9a8640773da2_11 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_9a8640773da2_11 (List.replicate 6 .yes) = .clear := by decide
example : check_9a8640773da2_11 (List.replicate 6 .unknown) = .pending := by decide
example : check_9a8640773da2_11 (List.replicate 5 .no) = .wrongCount := by decide

/- 《陕西省志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd07071bce
原文
第十五条　志愿者应当履行下列义务：
（一）履行志愿服务承诺或者协议约定的义务；
（二）无偿提供志愿服务，不向志愿服务对象索取或者变相索取报酬；
（三）尊重志愿服务对象的意愿和人格，不泄露在参加志愿服务过程中获悉的个人隐私、商业秘密和其他依法受保护的信息，维护志愿服务对象的合法权益；
（四）维护志愿服务组织和志愿者的形象，不以志愿者身份组织或者参与营利性活动以及其他违背社会公德的活动；
（五）法律、法规规定的其他义务。
分项义务 · 「志愿者应当履行下列义务：」
-/
def check_9a8640773da2_15 := review .obligation 5
theorem rule_9a8640773da2_15 (xs : List Item) :
    check_9a8640773da2_15 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_9a8640773da2_15 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_9a8640773da2_15 (List.replicate 5 .yes) = .clear := by decide
example : check_9a8640773da2_15 (List.replicate 5 .unknown) = .pending := by decide
example : check_9a8640773da2_15 (List.replicate 4 .no) = .wrongCount := by decide

/- 《陕西省放射性污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6a79652f
原文
第二条　本条例适用于本省行政区域内放射性污染的防治及其监督管理活动。
本条例所称放射性污染，是指人类活动造成物料、人体、场所、环境介质表面或者内部出现超过国家标准的放射性物质或者射线。
涉及核设施、铀（钍）矿，军队的放射性污染防治，依照国家有关规定执行。
地域和事项 · 「本条例适用于本省行政区域内放射性污染的防治及其监督管理活动。」
-/
def domain_66410aa3f088_2 : Domain := ⟨"陕西省", "", "放射性污染的防治及其监督管理活动", false⟩
def check_66410aa3f088_2 := route domain_66410aa3f088_2
theorem rule_66410aa3f088_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_66410aa3f088_2 p c fact other = .included ↔ territory domain_66410aa3f088_2 p c ∧
    fact domain_66410aa3f088_2.subject = .yes ∧ (domain_66410aa3f088_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_66410aa3f088_2 p c fact other
example : check_66410aa3f088_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_66410aa3f088_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_66410aa3f088_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省放射性污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6a79652f
原文
第三十二条　从事核技术利用的单位和其他生产经营者应当编制本单位辐射事故应急预案，报所在地县级生态环境主管部门备案。应急预案应当包括下列内容：
（一）可能发生的辐射事故及危害程度分析；
（二）应急组织指挥体系和职责分工；
（三）应急人员培训和应急物资准备；
（四）辐射事故应急响应措施；
（五）辐射事故报告和处理程序。
分项义务 · 「应急预案应当包括下列内容：」
-/
def check_66410aa3f088_32 := review .obligation 5
theorem rule_66410aa3f088_32 (xs : List Item) :
    check_66410aa3f088_32 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_66410aa3f088_32 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_66410aa3f088_32 (List.replicate 5 .yes) = .clear := by decide
example : check_66410aa3f088_32 (List.replicate 5 .unknown) = .pending := by decide
example : check_66410aa3f088_32 (List.replicate 4 .no) = .wrongCount := by decide

/- 《陕西省新型墙体材料发展应用条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4fbdf49477b
原文
第六条　墙体材料改革管理机构履行下列职责：
（一）贯彻执行发展应用新型墙体材料的法律、法规和政策；
（二）实施发展应用新型墙体材料专项规划和年度计划；
（三）指导协调新型墙体材料的研发、生产和推广应用；
（四）组织新型墙体材料的统计、信息交流和宣传培训；
（五）为生产企业和建设单位提供新型墙体材料发展应用咨询服务；
（六）其他依法应当履行的职责。
墙体材料改革管理机构所需工作经费列入本级财政预算。
分项义务 · 「墙体材料改革管理机构履行下列职责：」
-/
def check_0dc05f45e9b9_6 := review .obligation 6
theorem rule_0dc05f45e9b9_6 (xs : List Item) :
    check_0dc05f45e9b9_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_0dc05f45e9b9_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_0dc05f45e9b9_6 (List.replicate 6 .yes) = .clear := by decide
example : check_0dc05f45e9b9_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_0dc05f45e9b9_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《陕西省新型墙体材料发展应用条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4fbdf49477b
原文
第二十条　在禁止使用黏土实心砖的区域内，有关单位应当遵守下列规定：
（一）建设单位不得授意或者要求设计单位、施工单位使用黏土实心砖；
（二）设计单位应当根据禁止使用黏土实心砖的规定进行设计；
（三）施工图审查单位应当根据禁止使用黏土实心砖的规定进行施工图设计文件审查；
（四）施工单位应当根据禁止使用黏土实心砖的规定，按照设计文件要求使用的新型墙体材料进行施工；
（五）工程监理单位应当根据禁止使用黏土实心砖的规定实施监理。
分项义务 · 「在禁止使用黏土实心砖的区域内，有关单位应当遵守下列规定：」
-/
def check_0dc05f45e9b9_20 := review .obligation 5
theorem rule_0dc05f45e9b9_20 (xs : List Item) :
    check_0dc05f45e9b9_20 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_0dc05f45e9b9_20 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_0dc05f45e9b9_20 (List.replicate 5 .yes) = .clear := by decide
example : check_0dc05f45e9b9_20 (List.replicate 5 .unknown) = .pending := by decide
example : check_0dc05f45e9b9_20 (List.replicate 4 .no) = .wrongCount := by decide

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文
第十条　旅游者应当履行下列义务：
（一）遵守社会秩序和社会公德，爱护旅游设施，保护旅游资源和生态环境，文明旅游；
（二）尊重当地的风俗习惯、文化传统和宗教信仰，遵守旅游秩序和安全、卫生规定；
（三）向旅游经营者如实告知与旅游活动相关的个人健康信息；
（四）不得损害当地居民的合法权益、干扰他人的旅游活动、损害旅游经营者和旅游从业人员的合法权益；
（五）对国家应对重大突发事件暂时限制旅游活动的措施以及有关部门、机构或者旅游经营者采取的安全防范和应急处置措施，应当予以配合；
（六）出境旅游者不得在境外非法滞留，随团出境的旅游者不得擅自分团、脱团；
（七）入境旅游者不得非法滞留，随团入境的旅游者不得擅自分团、脱团；
（八）履行旅游合同所约定的义务和法律、法规规定的其他义务。
分项义务 · 「旅游者应当履行下列义务：」
-/
def check_115f71d614de_10 := review .obligation 8
theorem rule_115f71d614de_10 (xs : List Item) :
    check_115f71d614de_10 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_115f71d614de_10 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_115f71d614de_10 (List.replicate 8 .yes) = .clear := by decide
example : check_115f71d614de_10 (List.replicate 8 .unknown) = .pending := by decide
example : check_115f71d614de_10 (List.replicate 7 .no) = .wrongCount := by decide

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文
第二条　在本省行政区域内从事林业有害生物的预防、检疫、治理及其监督管理等活动，适用本条例。
地域和事项 · 「在本省行政区域内从事林业有害生物的预防、检疫、治理及其监督管理等活动，适用本条例。」
-/
def domain_c71534bd0c83_2 : Domain := ⟨"陕西省", "", "从事林业有害生物的预防、检疫、治理及其监督管理等活动", false⟩
def check_c71534bd0c83_2 := route domain_c71534bd0c83_2
theorem rule_c71534bd0c83_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c71534bd0c83_2 p c fact other = .included ↔ territory domain_c71534bd0c83_2 p c ∧
    fact domain_c71534bd0c83_2.subject = .yes ∧ (domain_c71534bd0c83_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c71534bd0c83_2 p c fact other
example : check_c71534bd0c83_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_c71534bd0c83_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c71534bd0c83_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省果业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1b9305411fa
原文
第二条　本条例适用于本省行政区域内的果业生产及其相关活动。
地域和事项 · 「本条例适用于本省行政区域内的果业生产及其相关活动。」
-/
def domain_b0d0a0fc89a5_2 : Domain := ⟨"陕西省", "", "的果业生产及其相关活动", false⟩
def check_b0d0a0fc89a5_2 := route domain_b0d0a0fc89a5_2
theorem rule_b0d0a0fc89a5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b0d0a0fc89a5_2 p c fact other = .included ↔ territory domain_b0d0a0fc89a5_2 p c ∧
    fact domain_b0d0a0fc89a5_2.subject = .yes ∧ (domain_b0d0a0fc89a5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b0d0a0fc89a5_2 p c fact other
example : check_b0d0a0fc89a5_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_b0d0a0fc89a5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b0d0a0fc89a5_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa33a10f2d4c
原文
第二条　本省行政区域内标准的制定、实施、监督管理等活动，适用本条例。
地域和事项 · 「本省行政区域内标准的制定、实施、监督管理等活动，适用本条例。」
-/
def domain_68fd06760ad0_2 : Domain := ⟨"陕西省", "", "标准的制定、实施、监督管理等活动", false⟩
def check_68fd06760ad0_2 := route domain_68fd06760ad0_2
theorem rule_68fd06760ad0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_68fd06760ad0_2 p c fact other = .included ↔ territory domain_68fd06760ad0_2 p c ∧
    fact domain_68fd06760ad0_2.subject = .yes ∧ (domain_68fd06760ad0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_68fd06760ad0_2 p c fact other
example : check_68fd06760ad0_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_68fd06760ad0_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_68fd06760ad0_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省档案条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01743413e92f7cff
原文
第三条　本条例适用于本省行政区域内档案的管理、收集、整理、保护和利用等活动。
地域和事项 · 「本条例适用于本省行政区域内档案的管理、收集、整理、保护和利用等活动。」
-/
def domain_39788490fa08_3 : Domain := ⟨"陕西省", "", "档案的管理、收集、整理、保护和利用等活动", false⟩
def check_39788490fa08_3 := route domain_39788490fa08_3
theorem rule_39788490fa08_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_39788490fa08_3 p c fact other = .included ↔ territory domain_39788490fa08_3 p c ∧
    fact domain_39788490fa08_3.subject = .yes ∧ (domain_39788490fa08_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_39788490fa08_3 p c fact other
example : check_39788490fa08_3 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_39788490fa08_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_39788490fa08_3 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017434bafbbc7d5d
原文
第二条　本条例适用于本省行政区域内森林公园的设立、规划建设、保护和管理等活动。
地域和事项 · 「本条例适用于本省行政区域内森林公园的设立、规划建设、保护和管理等活动。」
-/
def domain_47c4715ba7f8_2 : Domain := ⟨"陕西省", "", "森林公园的设立、规划建设、保护和管理等活动", false⟩
def check_47c4715ba7f8_2 := route domain_47c4715ba7f8_2
theorem rule_47c4715ba7f8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_47c4715ba7f8_2 p c fact other = .included ↔ territory domain_47c4715ba7f8_2 p c ∧
    fact domain_47c4715ba7f8_2.subject = .yes ∧ (domain_47c4715ba7f8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_47c4715ba7f8_2 p c fact other
example : check_47c4715ba7f8_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_47c4715ba7f8_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_47c4715ba7f8_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8a761b0843
原文
第二条　在本省行政区域内从事森林、林木的保护、培育、利用和森林、林木、林地的经营管理活动，适用本条例。
地域和事项 · 「在本省行政区域内从事森林、林木的保护、培育、利用和森林、林木、林地的经营管理活动，适用本条例。」
-/
def domain_d5a3e04a9e1a_2 : Domain := ⟨"陕西省", "", "从事森林、林木的保护、培育、利用和森林、林木、林地的经营管理活动", false⟩
def check_d5a3e04a9e1a_2 := route domain_d5a3e04a9e1a_2
theorem rule_d5a3e04a9e1a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d5a3e04a9e1a_2 p c fact other = .included ↔ territory domain_d5a3e04a9e1a_2 p c ∧
    fact domain_d5a3e04a9e1a_2.subject = .yes ∧ (domain_d5a3e04a9e1a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d5a3e04a9e1a_2 p c fact other
example : check_d5a3e04a9e1a_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_d5a3e04a9e1a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d5a3e04a9e1a_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9ce7992e1f
原文
第二条　本条例适用于本省行政区域内的民办教育活动。
地域和事项 · 「本条例适用于本省行政区域内的民办教育活动。」
-/
def domain_87562f6119c7_2 : Domain := ⟨"陕西省", "", "的民办教育活动", false⟩
def check_87562f6119c7_2 := route domain_87562f6119c7_2
theorem rule_87562f6119c7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_87562f6119c7_2 p c fact other = .included ↔ territory domain_87562f6119c7_2 p c ∧
    fact domain_87562f6119c7_2.subject = .yes ∧ (domain_87562f6119c7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_87562f6119c7_2 p c fact other
example : check_87562f6119c7_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_87562f6119c7_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_87562f6119c7_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd1ac64b6f08
原文
第二条　本省行政区域内县（市、区）、乡（镇）民生实事项目的征集提出、审议票决、实施监督及相关活动，适用本规定。
地域和事项 · 「本省行政区域内县（市、区）、乡（镇）民生实事项目的征集提出、审议票决、实施监督及相关活动，适用本规定。」
-/
def domain_5eb254539494_2 : Domain := ⟨"陕西省", "", "县（市、区）、乡（镇）民生实事项目的征集提出、审议票决、实施监督及相关活动", false⟩
def check_5eb254539494_2 := route domain_5eb254539494_2
theorem rule_5eb254539494_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5eb254539494_2 p c fact other = .included ↔ territory domain_5eb254539494_2 p c ∧
    fact domain_5eb254539494_2.subject = .yes ∧ (domain_5eb254539494_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5eb254539494_2 p c fact other
example : check_5eb254539494_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_5eb254539494_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5eb254539494_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文
第二条　本省行政区域内民用建筑的节能与绿色发展及其相关监督管理活动，适用本条例。
地域和事项 · 「本省行政区域内民用建筑的节能与绿色发展及其相关监督管理活动，适用本条例。」
-/
def domain_60dc079f50f2_2 : Domain := ⟨"陕西省", "", "民用建筑的节能与绿色发展及其相关监督管理活动", false⟩
def check_60dc079f50f2_2 := route domain_60dc079f50f2_2
theorem rule_60dc079f50f2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_60dc079f50f2_2 p c fact other = .included ↔ territory domain_60dc079f50f2_2 p c ∧
    fact domain_60dc079f50f2_2.subject = .yes ∧ (domain_60dc079f50f2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_60dc079f50f2_2 p c fact other
example : check_60dc079f50f2_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_60dc079f50f2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_60dc079f50f2_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f1d5efc0b77
原文
第二条　在本省行政区域内从事气候资源保护和利用等活动，适用本条例。
本条例所称气候资源，是指可以被人类生产生活利用的太阳光照、风、热量、云水、降水、大气成分等自然物质和能量。
地域和事项 · 「在本省行政区域内从事气候资源保护和利用等活动，适用本条例。」
-/
def domain_d97334135891_2 : Domain := ⟨"陕西省", "", "从事气候资源保护和利用等活动", false⟩
def check_d97334135891_2 := route domain_d97334135891_2
theorem rule_d97334135891_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d97334135891_2 p c fact other = .included ↔ territory domain_d97334135891_2 p c ∧
    fact domain_d97334135891_2.subject = .yes ∧ (domain_d97334135891_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d97334135891_2 p c fact other
example : check_d97334135891_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_d97334135891_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d97334135891_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970f7d5d2478
原文
第二条　本条例适用于本省行政区域内的气象灾害防御活动。
本条例所称气象灾害，是指暴雨（雪）、寒潮、大风、沙尘暴、低温、高温、干旱、雷电、冰雹、霜冻、冰冻、连阴雨、冻雨、大雾、霾等所造成的灾害。
水旱灾害、地质灾害、森林草原火灾等因气象因素引发的衍生、次生灾害的防御工作，适用有关法律、行政法规的规定。
地域和事项 · 「本条例适用于本省行政区域内的气象灾害防御活动。」
-/
def domain_12e4d23439a2_2 : Domain := ⟨"陕西省", "", "的气象灾害防御活动", false⟩
def check_12e4d23439a2_2 := route domain_12e4d23439a2_2
theorem rule_12e4d23439a2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_12e4d23439a2_2 p c fact other = .included ↔ territory domain_12e4d23439a2_2 p c ∧
    fact domain_12e4d23439a2_2.subject = .yes ∧ (domain_12e4d23439a2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_12e4d23439a2_2 p c fact other
example : check_12e4d23439a2_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_12e4d23439a2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_12e4d23439a2_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970f7d5d2478
原文
第十七条　气象灾害防御重点单位应当履行下列职责：
（一）制定、完善本单位气象灾害应急预案，组织开展气象灾害防御培训，并定期组织应急演练和隐患排查；
（二）确定气象灾害防御重点部位，配备气象灾害防御设施设备和应急物资，设置安全警示标志；
（三）定期巡查气象灾害防御重点部位，建立气象灾害防御档案；
（四）配备必要的救援装备，并根据需要组建应急救援队伍；
（五）法律、法规规定的其他职责。
分项义务 · 「气象灾害防御重点单位应当履行下列职责：」
-/
def check_12e4d23439a2_17 := review .obligation 5
theorem rule_12e4d23439a2_17 (xs : List Item) :
    check_12e4d23439a2_17 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_12e4d23439a2_17 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_12e4d23439a2_17 (List.replicate 5 .yes) = .clear := by decide
example : check_12e4d23439a2_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_12e4d23439a2_17 (List.replicate 4 .no) = .wrongCount := by decide

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文
第二条　本条例适用于本省行政区域内的水路交通活动。
本条例所称水路交通，包括航道和港口的规划建设与管理、港口经营、船舶检验、水路运输与水路运输辅助业务、水上交通安全及其有关活动。
地域和事项 · 「本条例适用于本省行政区域内的水路交通活动。」
-/
def domain_6a6d80b280cc_2 : Domain := ⟨"陕西省", "", "的水路交通活动", false⟩
def check_6a6d80b280cc_2 := route domain_6a6d80b280cc_2
theorem rule_6a6d80b280cc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6a6d80b280cc_2 p c fact other = .included ↔ territory domain_6a6d80b280cc_2 p c ∧
    fact domain_6a6d80b280cc_2.subject = .yes ∧ (domain_6a6d80b280cc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6a6d80b280cc_2 p c fact other
example : check_6a6d80b280cc_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_6a6d80b280cc_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6a6d80b280cc_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文
第二十七条　水路运输经营者应当遵守下列规定：
（一）持经审验的有效证照，在核准的经营范围内从事经营活动；
（二）公平竞争，提供安全、优质、文明的服务；
（三）按照核准的班次、航线、停靠站点从事客货运输；
（四）按照国家和本省的规定缴纳相关费用；
（五）使用国家和本省规定的票据；
（六）为客运船舶投保承运人责任保险或者取得相应的财务担保。
分项义务 · 「水路运输经营者应当遵守下列规定：」
-/
def check_6a6d80b280cc_27 := review .obligation 6
theorem rule_6a6d80b280cc_27 (xs : List Item) :
    check_6a6d80b280cc_27 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_6a6d80b280cc_27 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_6a6d80b280cc_27 (List.replicate 6 .yes) = .clear := by decide
example : check_6a6d80b280cc_27 (List.replicate 6 .unknown) = .pending := by decide
example : check_6a6d80b280cc_27 (List.replicate 5 .no) = .wrongCount := by decide

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文
第三十四条　船舶航行时不得有下列行为：
（一）超载运输货物或者旅客；
（二）跨航区、航线运输；
（三）在不适航条件下冒险航行或者夜航；
（四）在控制航段追越或者进行编队、解队作业；
（五）非客运船舶载客；
（六）不具备驾驶资格的人员驾驶船舶。
禁止无船名牌、无船籍港、无船舶证书的船舶航行、作业。
分项禁止 · 「船舶航行时不得有下列行为：」
-/
def check_6a6d80b280cc_34 := review .prohibition 6
theorem rule_6a6d80b280cc_34 (xs : List Item) :
    check_6a6d80b280cc_34 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_6a6d80b280cc_34 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_6a6d80b280cc_34 (List.replicate 6 .no) = .clear := by decide
example : check_6a6d80b280cc_34 (List.replicate 6 .unknown) = .pending := by decide
example : check_6a6d80b280cc_34 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《陕西省汉江丹江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fc6ef6a0f622b
原文
第二条　本条例适用于本省行政区域内汉江、丹江流域的地表水体和地下水体的污染防治。
地域和事项 · 「本条例适用于本省行政区域内汉江、丹江流域的地表水体和地下水体的污染防治。」
-/
def domain_57107dad1d56_2 : Domain := ⟨"陕西省", "", "汉江、丹江流域的地表水体和地下水体的污染防治", false⟩
def check_57107dad1d56_2 := route domain_57107dad1d56_2
theorem rule_57107dad1d56_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_57107dad1d56_2 p c fact other = .included ↔ territory domain_57107dad1d56_2 p c ∧
    fact domain_57107dad1d56_2.subject = .yes ∧ (domain_57107dad1d56_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_57107dad1d56_2 p c fact other
example : check_57107dad1d56_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_57107dad1d56_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_57107dad1d56_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cfbd164515d
原文
第十七条　在河道管理范围内禁止下列行为：
（一）修建围堤、阻水渠道、阻水道路；
（二）倾倒弃置垃圾、矿渣、石渣、煤灰、泥土和其他废弃物；
（三）种植阻水林木、高秆作物；
（四）设置拦河渔具；
（五）堆放、倾倒、掩埋、排放污染水体的物体；在河道内清洗装贮过油类或者有毒污染物的车辆、容器。
在堤防和护堤地，禁止建房、放牧、开渠、打井、挖窖、葬坟、晒粮、存放物料、开采地下资源、进行考古发掘以及开展集市贸易活动。
分项禁止 · 「在河道管理范围内禁止下列行为：」
-/
def check_5ad3c0fecc48_17 := review .prohibition 5
theorem rule_5ad3c0fecc48_17 (xs : List Item) :
    check_5ad3c0fecc48_17 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_5ad3c0fecc48_17 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_5ad3c0fecc48_17 (List.replicate 5 .no) = .clear := by decide
example : check_5ad3c0fecc48_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_5ad3c0fecc48_17 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《陕西省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342975b74144
原文
第二条　本条例适用于本省行政区域内货物运输车辆超限超载的治理活动。
本条例所称超限超载，是指货物运输车辆的车货外廓尺寸、轴荷、总质量超过国家规定的限值标准或者超过公路交通标志标明的限载、限高、限宽、限长标准。
地域和事项 · 「本条例适用于本省行政区域内货物运输车辆超限超载的治理活动。」
-/
def domain_11747e6df200_2 : Domain := ⟨"陕西省", "", "货物运输车辆超限超载的治理活动", false⟩
def check_11747e6df200_2 := route domain_11747e6df200_2
theorem rule_11747e6df200_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_11747e6df200_2 p c fact other = .included ↔ territory domain_11747e6df200_2 p c ∧
    fact domain_11747e6df200_2.subject = .yes ∧ (domain_11747e6df200_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_11747e6df200_2 p c fact other
example : check_11747e6df200_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_11747e6df200_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_11747e6df200_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194e4b4937e1c48
原文
第十二条　法律援助机构组织实施法律援助工作，依法履行下列职责：
（一）通过服务窗口、电话、网络等多种方式提供法律咨询服务，提示当事人享有依法申请法律援助的权利，并告知申请法律援助的条件和程序；
（二）受理、审查法律援助申请，及时作出给予或者不给予法律援助的决定；
（三）指派或者安排法律援助人员提供法律援助服务；
（四）支付法律援助补贴；
（五）根据工作需要设置法律援助工作站或者联络点；
（六）配合司法行政部门组织对法律援助人员进行培训；
（七）定期向社会公布法律援助资金使用、案件办理、质量考核结果等信息，接受社会监督；
（八）其他依法应当履行的职责。
分项义务 · 「法律援助机构组织实施法律援助工作，依法履行下列职责：」
-/
def check_2567c2f6331b_12 := review .obligation 8
theorem rule_2567c2f6331b_12 (xs : List Item) :
    check_2567c2f6331b_12 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_2567c2f6331b_12 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_2567c2f6331b_12 (List.replicate 8 .yes) = .clear := by decide
example : check_2567c2f6331b_12 (List.replicate 8 .unknown) = .pending := by decide
example : check_2567c2f6331b_12 (List.replicate 7 .no) = .wrongCount := by decide

/- 《陕西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194e4b4937e1c48
原文
第三十五条　法律援助事项有下列情形之一的，法律援助人员应当及时向法律援助机构报告：
（一）刑事法律援助案件的受援人拒绝其辩护或者代理；
（二）发现与本案存在利害关系或者因客观原因无法继续承办案件；
（三）涉及群体性事件；
（四）有依法应当终止法律援助的情形；
（五）其他应当报告的情形。
法律援助机构收到报告后，应当及时调查了解情况，作出相应处理。
列举情形之一 · 「法律援助事项有下列情形之一的，法律援助人员应当及时向法律援助机构报告：」
-/
def check_2567c2f6331b_35 := review .alternative 5
theorem rule_2567c2f6331b_35 (xs : List Item) :
    check_2567c2f6331b_35 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_2567c2f6331b_35 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_2567c2f6331b_35 (List.replicate 5 .no) = .clear := by decide
example : check_2567c2f6331b_35 (List.replicate 5 .unknown) = .pending := by decide
example : check_2567c2f6331b_35 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《陕西省测绘成果管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed8de1112953
原文
第二条　本省行政区域内测绘成果的生产、更新、汇交、保管、提供、利用、销毁和质量管理，以及重要地理信息数据的审核与公布，适用本条例。
地域和事项 · 「本省行政区域内测绘成果的生产、更新、汇交、保管、提供、利用、销毁和质量管理，以及重要地理信息数据的审核与公布，适用本条例。」
-/
def domain_089c427b2d2f_2 : Domain := ⟨"陕西省", "", "测绘成果的生产、更新、汇交、保管、提供、利用、销毁和质量管理，以及重要地理信息数据的审核与公布", false⟩
def check_089c427b2d2f_2 := route domain_089c427b2d2f_2
theorem rule_089c427b2d2f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_089c427b2d2f_2 p c fact other = .included ↔ territory domain_089c427b2d2f_2 p c ∧
    fact domain_089c427b2d2f_2.subject = .yes ∧ (domain_089c427b2d2f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_089c427b2d2f_2 p c fact other
example : check_089c427b2d2f_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_089c427b2d2f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_089c427b2d2f_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174342c3c287a3c
原文
第四条　县级以上测绘地理信息主管部门主要履行下列职责：
（一）宣传和贯彻执行测绘法律、法规；
（二）组织编制和实施基础测绘规划，协调有关部门编制和实施年度计划；
（三）管理监督测绘活动和测绘资质；
（四）做好突发事件应急测绘保障工作；
（五）组织测绘成果的汇交、储存、信息服务和监督管理；
（六）管理监督地图编制及其相关活动；
（七）管理和维护测量标志；
（八）规范和指导卫星导航定位基准站建设和运行维护；
（九）开展地理国情监测；
（十）依法查处测绘违法案件；
（十一）法律、法规规定的其他职责。
分项义务 · 「县级以上测绘地理信息主管部门主要履行下列职责：」
-/
def check_e5abfe534a05_4 := review .obligation 11
theorem rule_e5abfe534a05_4 (xs : List Item) :
    check_e5abfe534a05_4 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_e5abfe534a05_4 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_e5abfe534a05_4 (List.replicate 11 .yes) = .clear := by decide
example : check_e5abfe534a05_4 (List.replicate 11 .unknown) = .pending := by decide
example : check_e5abfe534a05_4 (List.replicate 10 .no) = .wrongCount := by decide

/- 《陕西省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcfb5e64e97
原文
第九条　提出机关提出价格认定应当填写价格认定协助书，并附涉案财物相关材料。价格认定协助书应当包括下列内容：
（一）价格认定机构名称；
（二）价格认定目的；
（三）涉案财物名称、种类、品牌、规格、型号、购置时间、数量、质量等基本情况；
（四）价格内涵；
（五）价格认定基准日；
（六）提出材料的名称、份数；
（七）提出协助的日期；
（八）提出机关名称、联系地址、联系人、联系方式；
（九）其他需要说明的事项。
价格认定协助书及涉案财物相关材料应当加盖提出机关公章。
分项义务 · 「价格认定协助书应当包括下列内容：」
-/
def check_9667a1721f6c_9 := review .obligation 9
theorem rule_9667a1721f6c_9 (xs : List Item) :
    check_9667a1721f6c_9 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_9667a1721f6c_9 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_9667a1721f6c_9 (List.replicate 9 .yes) = .clear := by decide
example : check_9667a1721f6c_9 (List.replicate 9 .unknown) = .pending := by decide
example : check_9667a1721f6c_9 (List.replicate 8 .no) = .wrongCount := by decide

/- 《陕西省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcfb5e64e97
原文
第十一条　有下列情形之一的，价格认定机构应当向提出机关出具补充材料通知书：
（一）价格认定协助书内容不符合要求的；
（二）应当提供有效的真伪、质量、技术等检测或者鉴定报告而未提供的；
（三）涉案财物灭失或者其状况与价格认定基准日相比发生较大变化，而提出机关未提供价格认定所需材料的；
（四）其他涉案财物价格认定所需材料不齐全的。
提出机关按照要求补充材料后，价格认定机构应当受理。补充材料的时间不计入审查期限。
列举情形之一 · 「有下列情形之一的，价格认定机构应当向提出机关出具补充材料通知书：」
-/
def check_9667a1721f6c_11 := review .alternative 4
theorem rule_9667a1721f6c_11 (xs : List Item) :
    check_9667a1721f6c_11 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_9667a1721f6c_11 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_9667a1721f6c_11 (List.replicate 4 .no) = .clear := by decide
example : check_9667a1721f6c_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_9667a1721f6c_11 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《陕西省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcfb5e64e97
原文
第十五条　价格认定人员或者价格认定机构负责人有下列情形之一的，应当自行回避：
（一）本人是案件当事人、代理人或者当事人、代理人近亲属的；
（二）本人或者近亲属与案件有利害关系的；
（三）其他可能影响价格认定客观公正的情形。
价格认定人员或者价格认定机构负责人有前款规定情形而未自行回避的，提出机关、当事人或者利害关系人有权申请其回避。
价格认定人员的回避由价格认定机构负责人决定，价格认定机构负责人的回避由价格主管部门负责人决定。
列举情形之一 · 「价格认定人员或者价格认定机构负责人有下列情形之一的，应当自行回避：」
-/
def check_9667a1721f6c_15 := review .alternative 3
theorem rule_9667a1721f6c_15 (xs : List Item) :
    check_9667a1721f6c_15 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_9667a1721f6c_15 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_9667a1721f6c_15 (List.replicate 3 .no) = .clear := by decide
example : check_9667a1721f6c_15 (List.replicate 3 .unknown) = .pending := by decide
example : check_9667a1721f6c_15 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《陕西省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcfb5e64e97
原文
第二十一条　价格认定结论书应当包括下列内容：
（一）提出机关名称；
（二）涉案财物名称、数量等基本情况；
（三）价格认定依据；
（四）价格认定过程和方法；
（五）价格认定结论；
（六）价格认定限定条件；
（七）价格认定结论复核申请期限；
（八）其他需要说明的事项。
价格认定结论书应当注明日期，并加盖价格认定机构公章。
分项义务 · 「价格认定结论书应当包括下列内容：」
-/
def check_9667a1721f6c_21 := review .obligation 8
theorem rule_9667a1721f6c_21 (xs : List Item) :
    check_9667a1721f6c_21 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_9667a1721f6c_21 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_9667a1721f6c_21 (List.replicate 8 .yes) = .clear := by decide
example : check_9667a1721f6c_21 (List.replicate 8 .unknown) = .pending := by decide
example : check_9667a1721f6c_21 (List.replicate 7 .no) = .wrongCount := by decide

/- 《陕西省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcfb5e64e97
原文
第二十三条　有下列情形之一的，价格认定机构应当中止价格认定，并向提出机关出具价格认定中止通知书：
（一）提出机关书面提出中止价格认定的；
（二）提出机关未按照规定或者约定提供相关材料的；
（三）其他导致价格认定暂时无法进行的情形。
中止价格认定的原因消除后，价格认定机构应当及时恢复价格认定。
列举情形之一 · 「有下列情形之一的，价格认定机构应当中止价格认定，并向提出机关出具价格认定中止通知书：」
-/
def check_9667a1721f6c_23 := review .alternative 3
theorem rule_9667a1721f6c_23 (xs : List Item) :
    check_9667a1721f6c_23 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_9667a1721f6c_23 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_9667a1721f6c_23 (List.replicate 3 .no) = .clear := by decide
example : check_9667a1721f6c_23 (List.replicate 3 .unknown) = .pending := by decide
example : check_9667a1721f6c_23 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文
第五十条　县级以上水行政主管部门应当落实堤防管理职责，加强渭河干流及其支流河道堤防工程安全的日常巡查和监督管理。河道堤防上禁止下列行为：
（一）占用防汛抢险通道；
（二）与防汛抢险无关人员、车辆在防汛抢险期间上堤；
（三）车辆在因降雨雪等造成堤顶泥泞期间通行，但防汛抢险车辆除外；
（四）履带式机动车辆、影响堤防安全的载重车辆沿堤顶通行；
（五）其他影响堤防安全的行为。
旅游观光、农业生产车辆沿堤顶通行应当服从水行政主管部门的管理。
分项禁止 · 「河道堤防上禁止下列行为：」
-/
def check_872bf1468634_50 := review .prohibition 5
theorem rule_872bf1468634_50 (xs : List Item) :
    check_872bf1468634_50 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_872bf1468634_50 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_872bf1468634_50 (List.replicate 5 .no) = .clear := by decide
example : check_872bf1468634_50 (List.replicate 5 .unknown) = .pending := by decide
example : check_872bf1468634_50 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《陕西省煤炭石油天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee64eb760ead
原文
第三条　本省行政区域内煤炭、石油、天然气开发的生态环境保护及其监督管理活动，适用本条例。
地域和事项 · 「本省行政区域内煤炭、石油、天然气开发的生态环境保护及其监督管理活动，适用本条例。」
-/
def domain_92a292533651_3 : Domain := ⟨"陕西省", "", "煤炭、石油、天然气开发的生态环境保护及其监督管理活动", false⟩
def check_92a292533651_3 := route domain_92a292533651_3
theorem rule_92a292533651_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_92a292533651_3 p c fact other = .included ↔ territory domain_92a292533651_3 p c ∧
    fact domain_92a292533651_3.subject = .yes ∧ (domain_92a292533651_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_92a292533651_3 p c fact other
example : check_92a292533651_3 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_92a292533651_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_92a292533651_3 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9b92282def
原文
第三十六条　燃气用户应当遵守下列规定：
（一）遵守安全用气规则，正确使用燃气和燃气燃烧器具；
（二）按照核准的燃气价格和用气计量表具的记录，交纳燃气费；
（三）发现燃气设施有异常情况，应当立即向燃气企业或者有关部门报告；
（四）单位用户应当落实安全管理制度，设立专职或兼职的经培训的用气管理人员。
分项义务 · 「燃气用户应当遵守下列规定：」
-/
def check_5a07a741cbbe_36 := review .obligation 4
theorem rule_5a07a741cbbe_36 (xs : List Item) :
    check_5a07a741cbbe_36 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_5a07a741cbbe_36 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_5a07a741cbbe_36 (List.replicate 4 .yes) = .clear := by decide
example : check_5a07a741cbbe_36 (List.replicate 4 .unknown) = .pending := by decide
example : check_5a07a741cbbe_36 (List.replicate 3 .no) = .wrongCount := by decide

/- 《陕西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9b92282def
原文
第三十七条　燃气用户及相关单位和个人不得有下列行为：
（一）在不具备安全条件的场所使用、储存燃气；
（二）用燃气管道作为负重支架或者接地引线；
（三）进行危害燃气设施安全的装饰、装修活动；
（四）安装、使用不符合气源要求或者国家明令淘汰的燃气燃烧器具；
（五）擅自拆卸、安装、改装户内燃气设施和燃气计量器具；
（六）加热、摔、砸燃气气瓶或者在使用时倒卧燃气气瓶；
（七）自行处理燃气气瓶残液；
（八）改变燃气用途或者转供燃气；
（九）擅自改动燃气管道；
（十）擅自改变燃气气瓶检验标志和漆色；
（十一）在同一房间内使用两种及以上燃气；
（十二）拒绝对燃气设施进行安全检查；
（十三）盗用燃气；
（十四）法律、法规禁止的其他行为。
分项禁止 · 「燃气用户及相关单位和个人不得有下列行为：」
-/
def check_5a07a741cbbe_37 := review .prohibition 14
theorem rule_5a07a741cbbe_37 (xs : List Item) :
    check_5a07a741cbbe_37 xs = .prohibited ↔ xs.length = 14 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 14 xs
example : check_5a07a741cbbe_37 (.yes :: List.replicate 13 .unknown) = .prohibited := by decide
example : check_5a07a741cbbe_37 (List.replicate 14 .no) = .clear := by decide
example : check_5a07a741cbbe_37 (List.replicate 14 .unknown) = .pending := by decide
example : check_5a07a741cbbe_37 (List.replicate 13 .yes) = .wrongCount := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文
第二条　本条例适用于本省行政区域内的物业服务管理及其监督管理活动。
地域和事项 · 「本条例适用于本省行政区域内的物业服务管理及其监督管理活动。」
-/
def domain_8fbd45f5ed53_2 : Domain := ⟨"陕西省", "", "的物业服务管理及其监督管理活动", false⟩
def check_8fbd45f5ed53_2 := route domain_8fbd45f5ed53_2
theorem rule_8fbd45f5ed53_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8fbd45f5ed53_2 p c fact other = .included ↔ territory domain_8fbd45f5ed53_2 p c ∧
    fact domain_8fbd45f5ed53_2.subject = .yes ∧ (domain_8fbd45f5ed53_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8fbd45f5ed53_2 p c fact other
example : check_8fbd45f5ed53_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_8fbd45f5ed53_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8fbd45f5ed53_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文
第三十条　业主应当依法履行下列义务：
（一）遵守管理规约（临时管理规约）、业主大会议事规则以及物业服务区域内治安、环保、消防、公共卫生、动物管理以及物业装饰装修和使用等方面的法律、法规；
（二）执行业主大会、业主委员会或者物业管理委员会依法作出的决定；
（三）依照物业服务合同约定交纳物业费；
（四）依照规定缴纳维修资金；
（五）配合物业服务人实施物业服务以及配合物业服务人执行政府依法实施的应急响应预案和其他管理措施；
（六）法律、法规规定的其他义务。
分项义务 · 「业主应当依法履行下列义务：」
-/
def check_8fbd45f5ed53_30 := review .obligation 6
theorem rule_8fbd45f5ed53_30 (xs : List Item) :
    check_8fbd45f5ed53_30 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_8fbd45f5ed53_30 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_8fbd45f5ed53_30 (List.replicate 6 .yes) = .clear := by decide
example : check_8fbd45f5ed53_30 (List.replicate 6 .unknown) = .pending := by decide
example : check_8fbd45f5ed53_30 (List.replicate 5 .no) = .wrongCount := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文
第三十六条　业主大会筹备组应当依法履行下列职责：
（一）确定召开首次业主大会会议的时间、地点、形式和内容；
（二）拟定管理规约草案和业主大会议事规则草案；
（三）确认业主身份和专有部分面积，制作业主名册，确定业主在首次业主大会会议上的投票权数；
（四）拟定业主委员会选举办法；
（五）提出业主委员会成员候选人名单；
（六）承担召开首次业主大会会议的其他准备工作。
业主大会筹备组应当在首次业主大会会议召开的十五日前将前款规定的内容在物业服务区域内显著位置公示。
分项义务 · 「业主大会筹备组应当依法履行下列职责：」
-/
def check_8fbd45f5ed53_36 := review .obligation 6
theorem rule_8fbd45f5ed53_36 (xs : List Item) :
    check_8fbd45f5ed53_36 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_8fbd45f5ed53_36 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_8fbd45f5ed53_36 (List.replicate 6 .yes) = .clear := by decide
example : check_8fbd45f5ed53_36 (List.replicate 6 .unknown) = .pending := by decide
example : check_8fbd45f5ed53_36 (List.replicate 5 .no) = .wrongCount := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文
第四十三条　业主委员会是业主大会的执行机构，由业主大会选举产生，向业主大会负责并报告工作，在社区党组织的指导下开展工作，受业主大会和业主监督。业主委员会应当履行下列职责：
（一）召集业主大会会议，报告物业服务的实施情况；
（二）代表业主与物业服务人签订物业服务合同；
（三）及时了解业主、其他物业使用人的意见和建议，监督和协助物业服务人履行物业服务合同；
（四）监督管理规约的实施；
（五）业主大会赋予的其他职责。
分项义务 · 「业主委员会应当履行下列职责：」
-/
def check_8fbd45f5ed53_43 := review .obligation 5
theorem rule_8fbd45f5ed53_43 (xs : List Item) :
    check_8fbd45f5ed53_43 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_8fbd45f5ed53_43 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_8fbd45f5ed53_43 (List.replicate 5 .yes) = .clear := by decide
example : check_8fbd45f5ed53_43 (List.replicate 5 .unknown) = .pending := by decide
example : check_8fbd45f5ed53_43 (List.replicate 4 .no) = .wrongCount := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文
第四十八条　业主委员会成员不得有下列行为：
（一）接受本物业服务区域的物业服务人及其利害关系人提供的利益或者财物；
（二）承揽本物业服务区域的物业服务人的业务或者推荐他人到该物业服务人处工作；
（三）其他可能妨碍公正履行职务或者损害业主利益的行为。
街道办事处或者乡（镇）人民政府应当对业主委员会及其成员的履职情况予以监督。对于业主委员会及其成员履职中违反法律、法规的行为，应当及时制止和通报全体业主，并向业主大会提出撤销业主委员会成员资格或者重新选举业主委员会的建议。
分项禁止 · 「业主委员会成员不得有下列行为：」
-/
def check_8fbd45f5ed53_48 := review .prohibition 3
theorem rule_8fbd45f5ed53_48 (xs : List Item) :
    check_8fbd45f5ed53_48 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_8fbd45f5ed53_48 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_8fbd45f5ed53_48 (List.replicate 3 .no) = .clear := by decide
example : check_8fbd45f5ed53_48 (List.replicate 3 .unknown) = .pending := by decide
example : check_8fbd45f5ed53_48 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《陕西省特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128501dca0fea
原文
第十四条　特种设备的制造活动应当符合下列要求：
（一）依据设计文件组织制造；
（二）按照安全技术规范要求，应当进行型式试验的特种设备产品、部件或者试制特种设备新产品、新部件、新材料，必须进行型式试验和效能测试；
（三）按照国家有关规定，制造过程应当经国务院特种设备安全监督管理部门核准的检验检测机构按照安全技术规范要求进行监督检验，未经监督检验合格的特种设备不得出厂或者交付使用。
分项义务 · 「特种设备的制造活动应当符合下列要求：」
-/
def check_0d63188a0bfd_14 := review .obligation 3
theorem rule_0d63188a0bfd_14 (xs : List Item) :
    check_0d63188a0bfd_14 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_0d63188a0bfd_14 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_0d63188a0bfd_14 (List.replicate 3 .yes) = .clear := by decide
example : check_0d63188a0bfd_14 (List.replicate 3 .unknown) = .pending := by decide
example : check_0d63188a0bfd_14 (List.replicate 2 .no) = .wrongCount := by decide

/- 《陕西省特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128501dca0fea
原文
第十八条　特种设备使用单位应当遵守下列规定：
（一）使用的特种设备应当具有安全技术规范要求的设计文件、产品质量合格证明、安装及使用维修说明、监督检验证明等文件；
（二）在用特种设备应当在规定期限内向经核准的检验检测机构申请定期检验，未经检验检测或者检验检测不合格的，不得继续使用；
（三）高耗能特种设备应当定期进行能效测试，不符合能效指标的不得继续使用。
禁止使用强制报废的特种设备。
分项义务 · 「特种设备使用单位应当遵守下列规定：」
-/
def check_0d63188a0bfd_18 := review .obligation 3
theorem rule_0d63188a0bfd_18 (xs : List Item) :
    check_0d63188a0bfd_18 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_0d63188a0bfd_18 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_0d63188a0bfd_18 (List.replicate 3 .yes) = .clear := by decide
example : check_0d63188a0bfd_18 (List.replicate 3 .unknown) = .pending := by decide
example : check_0d63188a0bfd_18 (List.replicate 2 .no) = .wrongCount := by decide

/- 《陕西省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434cbf2d7008a
原文
第二条　本条例适用于本省行政区域内现代农业园区的建设经营、权益保护、服务保障及其风险防范等相关活动。
地域和事项 · 「本条例适用于本省行政区域内现代农业园区的建设经营、权益保护、服务保障及其风险防范等相关活动。」
-/
def domain_959e08de7261_2 : Domain := ⟨"陕西省", "", "现代农业园区的建设经营、权益保护、服务保障及其风险防范等相关活动", false⟩
def check_959e08de7261_2 := route domain_959e08de7261_2
theorem rule_959e08de7261_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_959e08de7261_2 p c fact other = .included ↔ territory domain_959e08de7261_2 p c ∧
    fact domain_959e08de7261_2.subject = .yes ∧ (domain_959e08de7261_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_959e08de7261_2 p c fact other
example : check_959e08de7261_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_959e08de7261_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_959e08de7261_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434cbf2d7008a
原文
第六条　县级以上人民政府农业农村行政主管部门负责本行政区域内现代农业园区综合协调、业务指导和监督管理等工作，具体履行下列职责：
（一）指导现代农业园区建设，协调处理园区发展中的重大问题；
（二）负责土地承包经营权流转市场信息化建设，指导土地承包经营权流转；
（三）负责园区认定审核和园区建设项目监督管理；
（四）依法组织开展土地承包经营权流转纠纷调解、仲裁；
（五）法律、法规赋予的其他管理职权。
分项义务 · 「县级以上人民政府农业农村行政主管部门负责本行政区域内现代农业园区综合协调、业务指导和监督管理等工作，具体履行下列职责：」
-/
def check_959e08de7261_6 := review .obligation 5
theorem rule_959e08de7261_6 (xs : List Item) :
    check_959e08de7261_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_959e08de7261_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_959e08de7261_6 (List.replicate 5 .yes) = .clear := by decide
example : check_959e08de7261_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_959e08de7261_6 (List.replicate 4 .no) = .wrongCount := by decide

/- 《陕西省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434cbf2d7008a
原文
第十四条　现代农业园区应当具备下列条件：
（一）经营主体明确，提供登记注册或者法人资格证明文件；
（二）园区土地相对集中达到规定规模，且产权清晰，土地经营权流转合同规范，委托和备案手续完备；
（三）园区供水、供电、道路以及生态发环境保护等基础设施配套完善；
（四）园区内主导产业的规模或者产值占比达到60％以上；
（五）生产、加工、物流、销售产业链较为完善，机械化水平较高；
（六）农业技术应用领先，经营管理制度科学完备；
（七）农业技术标准体系和农产品质量安全检测检验体系健全，取得无公害农产品认证；
（八）疫病防控、技术培训等服务保障体系完善；
（九）对农民增收带动效应明显，综合效益较为显著。
省、设区的市、县三级现代农业园区的认定命名具体标准和条件，由县级以上农业农村行政主管部门会同同级林业、水利、扶贫等行政主管部门，根据自然条件、产业类型、经营主体类型等因素确定。
分项义务 · 「现代农业园区应当具备下列条件：」
-/
def check_959e08de7261_14 := review .obligation 9
theorem rule_959e08de7261_14 (xs : List Item) :
    check_959e08de7261_14 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_959e08de7261_14 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_959e08de7261_14 (List.replicate 9 .yes) = .clear := by decide
example : check_959e08de7261_14 (List.replicate 9 .unknown) = .pending := by decide
example : check_959e08de7261_14 (List.replicate 8 .no) = .wrongCount := by decide

/- 《陕西省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434cbf2d7008a
原文
第二十条　经县级以上人民政府命名的现代农业园区，由园区经营者按照有关规定设立标牌。园区标牌应当载明下列事项：
（一）现代农业园区名称、标识；
（二）经营主体名称、类型；
（三）主导产业和执行农业技术标准的名称；
（四）园区地域范围；
（五）园区规划图例。
分项义务 · 「园区标牌应当载明下列事项：」
-/
def check_959e08de7261_20 := review .obligation 5
theorem rule_959e08de7261_20 (xs : List Item) :
    check_959e08de7261_20 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_959e08de7261_20 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_959e08de7261_20 (List.replicate 5 .yes) = .clear := by decide
example : check_959e08de7261_20 (List.replicate 5 .unknown) = .pending := by decide
example : check_959e08de7261_20 (List.replicate 4 .no) = .wrongCount := by decide

/- 《陕西省生态环境监测服务监督管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fee6514672aab
原文
第二条　本省行政区域内生态环境监测服务活动的监督管理，适用本规定。
本规定所称的生态环境监测服务机构，是指依法成立，按照相关标准或者技术规范，利用仪器设备、生态环境设施等技术条件和专业技能，开展生态环境质量监测、污染源监测的生态环境监测机构和开展生态环境监测设备维护、运营的生态环境运维机构。
本规定所称的生态环境监测服务，是指通过合同约定等市场化方式开展生态环境质量监测和污染排放监测，以及开展生态环境监测设备维护、运营的技术服务。
地域和事项 · 「本省行政区域内生态环境监测服务活动的监督管理，适用本规定。」
-/
def domain_459b02bc5b9d_2 : Domain := ⟨"陕西省", "", "生态环境监测服务活动的监督管理", false⟩
def check_459b02bc5b9d_2 := route domain_459b02bc5b9d_2
theorem rule_459b02bc5b9d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_459b02bc5b9d_2 p c fact other = .included ↔ territory domain_459b02bc5b9d_2 p c ∧
    fact domain_459b02bc5b9d_2.subject = .yes ∧ (domain_459b02bc5b9d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_459b02bc5b9d_2 p c fact other
example : check_459b02bc5b9d_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_459b02bc5b9d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_459b02bc5b9d_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd2748c10ac
原文
第二十四条　生活垃圾分类投放管理责任主体应当履行下列责任：
（一）制定生活垃圾分类日常管理制度；
（二）开展生活垃圾分类知识宣传，普及分类投放知识；
（三）按照分类标准和实际需要设置生活垃圾分类收集点，配备分类收集容器，并保持分类收集容器及周边清洁；现有生活垃圾分类投放收集设施不符合生活垃圾分类标准的，应当予以改造；收集容器出现破旧、污损、溢出或者数量不足的，应当及时维修、更换、清理或者补设；
（四）合理确定生活垃圾的投放时间、地点，组织责任区域内的分类收集工作，建立生活垃圾分类管理台账；
（五）引导、监督单位和个人分类投放生活垃圾，纠正不按照分类标准投放、混合已分类生活垃圾的行为；
（六）将分类投放的生活垃圾交由符合规定的单位收集、运输。
生活垃圾分类投放管理责任主体可以采取购买服务等方式做好前款规定相关工作，但不免除其管理责任。
分项义务 · 「生活垃圾分类投放管理责任主体应当履行下列责任：」
-/
def check_8c4495325ef9_24 := review .obligation 6
theorem rule_8c4495325ef9_24 (xs : List Item) :
    check_8c4495325ef9_24 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_8c4495325ef9_24 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_8c4495325ef9_24 (List.replicate 6 .yes) = .clear := by decide
example : check_8c4495325ef9_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_8c4495325ef9_24 (List.replicate 5 .no) = .wrongCount := by decide

/- 《陕西省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd2748c10ac
原文
第二十八条　生活垃圾收集、运输单位应当遵守下列规定：
（一）配备符合要求的专用运输工具和人员；使用符合规定的标有生活垃圾类别标志的密闭化车辆，并采取防扬散、防流失、防渗漏或者其他防止污染环境的措施；
（二）按照规定的时间、频次将分类收集的生活垃圾运输至规定的地点，不得沿途倾倒、丢弃、抛撒、遗撒生活垃圾以及滴漏污水；
（三）及时清理作业场地、复位收集容器，保持生活垃圾收集、转运设施及周边环境干净整洁；
（四）不得将分类投放的生活垃圾混合收集、运输，不得将其他类型的废弃物混入生活垃圾收集、运输；
（五）建立生活垃圾分类管理台账，记录生活垃圾来源、类别、数量和去向等情况；
（六）法律、法规规定的其他事项。
分项义务 · 「生活垃圾收集、运输单位应当遵守下列规定：」
-/
def check_8c4495325ef9_28 := review .obligation 6
theorem rule_8c4495325ef9_28 (xs : List Item) :
    check_8c4495325ef9_28 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_8c4495325ef9_28 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_8c4495325ef9_28 (List.replicate 6 .yes) = .clear := by decide
example : check_8c4495325ef9_28 (List.replicate 6 .unknown) = .pending := by decide
example : check_8c4495325ef9_28 (List.replicate 5 .no) = .wrongCount := by decide

/- 《陕西省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd2748c10ac
原文
第三十二条　生活垃圾处理单位应当遵守下列规定：
（一）制定安全生产管理制度和应急预案，配备合格的管理人员、操作人员和必要的安全设施；
（二）按照规定的分类标准接收生活垃圾；
（三）保持生活垃圾处理设施、设备正常运行，按照有关规定和技术标准处理生活垃圾，不得将已经分类的生活垃圾混合处理；
（四）按照有关规定安装使用监测设备，实时监测污染物的排放情况，在显著位置设立显示屏，将污染排放数据实时公开，监测设备应当与所在地生态环境主管部门的监控设备联网；
（五）按照有关规定设置化验室或者委托专业化验机构，对生活垃圾、渗沥液等处理过程中常规参数进行检测，并建立检测档案；
（六）建立台账管理制度，记录每日生活垃圾的处理数量、类别、处理方式、处理结果以及可回收物去向等信息，并按照国家和本省规定向设区的市、县（市、区）环境卫生主管部门报送信息；
（七）国家和本省有关生活垃圾处理的其他规定。
分项义务 · 「生活垃圾处理单位应当遵守下列规定：」
-/
def check_8c4495325ef9_32 := review .obligation 7
theorem rule_8c4495325ef9_32 (xs : List Item) :
    check_8c4495325ef9_32 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_8c4495325ef9_32 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_8c4495325ef9_32 (List.replicate 7 .yes) = .clear := by decide
example : check_8c4495325ef9_32 (List.replicate 7 .unknown) = .pending := by decide
example : check_8c4495325ef9_32 (List.replicate 6 .no) = .wrongCount := by decide

/- 《陕西省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d64f9b154d
原文
第三十三条　电力设施和电能保护监察人员应当具备下列条件：
（一）具有大专以上文化程度；
（二）熟悉电力法律、法规；
（三）熟悉电力业务知识，并具有两年以上工作经验；
（四）坚持原则、秉公办事。
电力设施和电能保护监察人员应当依法取得省人民政府制发的行政执法证件。
分项义务 · 「电力设施和电能保护监察人员应当具备下列条件：」
-/
def check_4fd6db380f87_33 := review .obligation 4
theorem rule_4fd6db380f87_33 (xs : List Item) :
    check_4fd6db380f87_33 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_4fd6db380f87_33 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_4fd6db380f87_33 (List.replicate 4 .yes) = .clear := by decide
example : check_4fd6db380f87_33 (List.replicate 4 .unknown) = .pending := by decide
example : check_4fd6db380f87_33 (List.replicate 3 .no) = .wrongCount := by decide

/- 《陕西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b267193b208f4
原文
第二条　本条例适用于本省行政区域内的畜禽屠宰经营及其监督管理活动。
地域和事项 · 「本条例适用于本省行政区域内的畜禽屠宰经营及其监督管理活动。」
-/
def domain_68a00af2e0b4_2 : Domain := ⟨"陕西省", "", "的畜禽屠宰经营及其监督管理活动", false⟩
def check_68a00af2e0b4_2 := route domain_68a00af2e0b4_2
theorem rule_68a00af2e0b4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_68a00af2e0b4_2 p c fact other = .included ↔ territory domain_68a00af2e0b4_2 p c ∧
    fact domain_68a00af2e0b4_2.subject = .yes ∧ (domain_68a00af2e0b4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_68a00af2e0b4_2 p c fact other
example : check_68a00af2e0b4_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_68a00af2e0b4_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_68a00af2e0b4_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b267193b208f4
原文
第二十四条　运输畜禽产品的车辆，除符合动物防疫法相关规定外，还应当遵守下列规定：
（一）使用专用的密闭运载工具；
（二）牲畜胴体或者鲜片肉应当吊挂运输；
（三）畜禽分割产品应当使用专用容器或者专用包装；
（四）运输有温度要求的畜禽产品应当使用相应的低温运输工具。
运输畜禽、畜禽产品的车辆和设施设备在装载前和卸载后，应当及时清洗、消毒。
分项义务 · 「运输畜禽产品的车辆，除符合动物防疫法相关规定外，还应当遵守下列规定：」
-/
def check_68a00af2e0b4_24 := review .obligation 4
theorem rule_68a00af2e0b4_24 (xs : List Item) :
    check_68a00af2e0b4_24 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_68a00af2e0b4_24 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_68a00af2e0b4_24 (List.replicate 4 .yes) = .clear := by decide
example : check_68a00af2e0b4_24 (List.replicate 4 .unknown) = .pending := by decide
example : check_68a00af2e0b4_24 (List.replicate 3 .no) = .wrongCount := by decide

/- 《陕西省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eb65f6bc32cbd
原文
第二条　本省行政区域内知识产权创造、运用、保护、管理、服务以及相关活动，适用本条例。
地域和事项 · 「本省行政区域内知识产权创造、运用、保护、管理、服务以及相关活动，适用本条例。」
-/
def domain_4c67cd539f8b_2 : Domain := ⟨"陕西省", "", "知识产权创造、运用、保护、管理、服务以及相关活动", false⟩
def check_4c67cd539f8b_2 := route domain_4c67cd539f8b_2
theorem rule_4c67cd539f8b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4c67cd539f8b_2 p c fact other = .included ↔ territory domain_4c67cd539f8b_2 p c ∧
    fact domain_4c67cd539f8b_2.subject = .yes ∧ (domain_4c67cd539f8b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4c67cd539f8b_2 p c fact other
example : check_4c67cd539f8b_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_4c67cd539f8b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4c67cd539f8b_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a1c62ce5f25
原文
第三条　本省行政区域内社会信用体系建设、信用信息管理与使用、信用激励与约束、信用主体权益保护、信用服务市场规范与发展等活动，适用本条例。
地域和事项 · 「本省行政区域内社会信用体系建设、信用信息管理与使用、信用激励与约束、信用主体权益保护、信用服务市场规范与发展等活动，适用本条例。」
-/
def domain_4f2315f8572f_3 : Domain := ⟨"陕西省", "", "社会信用体系建设、信用信息管理与使用、信用激励与约束、信用主体权益保护、信用服务市场规范与发展等活动", false⟩
def check_4f2315f8572f_3 := route domain_4f2315f8572f_3
theorem rule_4f2315f8572f_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4f2315f8572f_3 p c fact other = .included ↔ territory domain_4f2315f8572f_3 p c ∧
    fact domain_4f2315f8572f_3.subject = .yes ∧ (domain_4f2315f8572f_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_4f2315f8572f_3 p c fact other
example : check_4f2315f8572f_3 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_4f2315f8572f_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4f2315f8572f_3 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d30507ca9
原文
第四条　本条例适用于本省行政区域内的国家机关、社会团体、企业事业单位及其他组织和公民。
地域和事项 · 「本条例适用于本省行政区域内的国家机关、社会团体、企业事业单位及其他组织和公民。」
-/
def domain_e3264b2340ff_4 : Domain := ⟨"陕西省", "", "的国家机关、社会团体、企业事业单位及其他组织和公民", false⟩
def check_e3264b2340ff_4 := route domain_e3264b2340ff_4
theorem rule_e3264b2340ff_4 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e3264b2340ff_4 p c fact other = .included ↔ territory domain_e3264b2340ff_4 p c ∧
    fact domain_e3264b2340ff_4.subject = .yes ∧ (domain_e3264b2340ff_4.hasReferral = false ∨ other = .no) :=
  included_iff domain_e3264b2340ff_4 p c fact other
example : check_e3264b2340ff_4 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_e3264b2340ff_4 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e3264b2340ff_4 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d30507ca9
原文
第十九条　科普工作者应当履行下列义务：
（一）坚持科学精神，遵守职业道德；
（二）开展科普工作，传播推广科学技术知识、科学方法和科学思想；
（三）抵制和揭露伪科学、反科学行为和迷信活动；
（四）学习现代科学技术知识，提高科普工作水平；
（五）法律、法规规定的其他义务。
分项义务 · 「科普工作者应当履行下列义务：」
-/
def check_e3264b2340ff_19 := review .obligation 5
theorem rule_e3264b2340ff_19 (xs : List Item) :
    check_e3264b2340ff_19 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_e3264b2340ff_19 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_e3264b2340ff_19 (List.replicate 5 .yes) = .clear := by decide
example : check_e3264b2340ff_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_e3264b2340ff_19 (List.replicate 4 .no) = .wrongCount := by decide

/- 《陕西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b6242e70fb5
原文
第二条　本省行政区域内开展科学技术进步以及相关服务和管理等活动，适用本条例。
地域和事项 · 「本省行政区域内开展科学技术进步以及相关服务和管理等活动，适用本条例。」
-/
def domain_44af9bd304ee_2 : Domain := ⟨"陕西省", "", "开展科学技术进步以及相关服务和管理等活动", false⟩
def check_44af9bd304ee_2 := route domain_44af9bd304ee_2
theorem rule_44af9bd304ee_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_44af9bd304ee_2 p c fact other = .included ↔ territory domain_44af9bd304ee_2 p c ∧
    fact domain_44af9bd304ee_2.subject = .yes ∧ (domain_44af9bd304ee_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_44af9bd304ee_2 p c fact other
example : check_44af9bd304ee_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_44af9bd304ee_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_44af9bd304ee_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbda000c25
原文
第二条　本条例适用于本省行政区域内设立的股份合作企业。
地域和事项 · 「本条例适用于本省行政区域内设立的股份合作企业。」
-/
def domain_10fc39ce3a38_2 : Domain := ⟨"陕西省", "", "设立的股份合作企业", false⟩
def check_10fc39ce3a38_2 := route domain_10fc39ce3a38_2
theorem rule_10fc39ce3a38_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_10fc39ce3a38_2 p c fact other = .included ↔ territory domain_10fc39ce3a38_2 p c ∧
    fact domain_10fc39ce3a38_2.subject = .yes ∧ (domain_10fc39ce3a38_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_10fc39ce3a38_2 p c fact other
example : check_10fc39ce3a38_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_10fc39ce3a38_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_10fc39ce3a38_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbda000c25
原文
第五条　实行股份合作的企业应当遵循下列原则：
（一）职工全员入股，资本与劳动相结合；
（二）自主经营，自负盈亏，利益共享，风险共担；
（三）职工股东共同劳动，民主管理；
（四）按劳分配与按股分红相结合。
分项义务 · 「实行股份合作的企业应当遵循下列原则：」
-/
def check_10fc39ce3a38_5 := review .obligation 4
theorem rule_10fc39ce3a38_5 (xs : List Item) :
    check_10fc39ce3a38_5 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_10fc39ce3a38_5 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_10fc39ce3a38_5 (List.replicate 4 .yes) = .clear := by decide
example : check_10fc39ce3a38_5 (List.replicate 4 .unknown) = .pending := by decide
example : check_10fc39ce3a38_5 (List.replicate 3 .no) = .wrongCount := by decide

/- 《陕西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbda000c25
原文
第八条　股份合作企业章程应当载明下列事项：
（一）企业名称和住所；
（二）经营范围和经营方式；
（三）注册资本；
（四）企业的设立方式、股金来源及股权设置；
（五）财务、人事、劳动管理制度；
（六）组织机构的设置、程序、职权、议事规则；
（七）法定代表人和其他高级管理人员的产生程序以及相应的职权；
（八）股东的权利和义务；
（九）收益分配办法；
（十）企业的合并、分立、终止的条件和程序；
（十一）股份转让的条件和程序；
（十二）企业章程修订程序；
（十三）股东会认为需要规定的其他事项。
分项义务 · 「股份合作企业章程应当载明下列事项：」
-/
def check_10fc39ce3a38_8 := review .obligation 13
theorem rule_10fc39ce3a38_8 (xs : List Item) :
    check_10fc39ce3a38_8 xs = .unmet ↔ xs.length = 13 ∧ Item.no ∈ xs :=
  finding_iff .obligation 13 xs
example : check_10fc39ce3a38_8 (.no :: List.replicate 12 .unknown) = .unmet := by decide
example : check_10fc39ce3a38_8 (List.replicate 13 .yes) = .clear := by decide
example : check_10fc39ce3a38_8 (List.replicate 13 .unknown) = .pending := by decide
example : check_10fc39ce3a38_8 (List.replicate 12 .no) = .wrongCount := by decide

/- 《陕西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbda000c25
原文
第二十七条　有下列情形之一的，不得担任企业的董事、经理（厂长）、监事：
（一）无民事行为能力或者限制民事行为能力；
（二）因犯有贪污贿赂罪、侵犯财产罪或者破坏社会主义市场经济秩序罪，被判处刑罚，执行期满未逾三年或者因犯罪被剥夺政治权利，执行期满未逾三年；
（三）担任因经营不善破产清算的企业的董事或者厂长、经理，并对该企业的破产负有个人责任，自该企业破产清算完结之日起未逾二年；
（四）担任因违法被吊销营业执照的企业的法定代表人，并负有个人责任的，自该企业被吊销营业执照之日起未逾二年；
（五）个人所负数额较大的债务到期未清偿。
企业违反前款规定选举董事、监事或者聘任经理（厂长）的，该选举或者聘任无效。
列举情形之一 · 「有下列情形之一的，不得担任企业的董事、经理（厂长）、监事：」
-/
def check_10fc39ce3a38_27 := review .alternative 5
theorem rule_10fc39ce3a38_27 (xs : List Item) :
    check_10fc39ce3a38_27 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_10fc39ce3a38_27 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_10fc39ce3a38_27 (List.replicate 5 .no) = .clear := by decide
example : check_10fc39ce3a38_27 (List.replicate 5 .unknown) = .pending := by decide
example : check_10fc39ce3a38_27 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文
第二条　本省行政区域内的艾滋病防治活动，适用本条例。
地域和事项 · 「本省行政区域内的艾滋病防治活动，适用本条例。」
-/
def domain_cd25b39cb4e5_2 : Domain := ⟨"陕西省", "", "的艾滋病防治活动", false⟩
def check_cd25b39cb4e5_2 := route domain_cd25b39cb4e5_2
theorem rule_cd25b39cb4e5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cd25b39cb4e5_2 p c fact other = .included ↔ territory domain_cd25b39cb4e5_2 p c ∧
    fact domain_cd25b39cb4e5_2.subject = .yes ∧ (domain_cd25b39cb4e5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cd25b39cb4e5_2 p c fact other
example : check_cd25b39cb4e5_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_cd25b39cb4e5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cd25b39cb4e5_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b1126d2
原文
第二条　本条例适用于本省行政区域内能源开发、加工、转换、经营、利用、管理等活动。
地域和事项 · 「本条例适用于本省行政区域内能源开发、加工、转换、经营、利用、管理等活动。」
-/
def domain_4c1341e9c87e_2 : Domain := ⟨"陕西省", "", "能源开发、加工、转换、经营、利用、管理等活动", false⟩
def check_4c1341e9c87e_2 := route domain_4c1341e9c87e_2
theorem rule_4c1341e9c87e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4c1341e9c87e_2 p c fact other = .included ↔ territory domain_4c1341e9c87e_2 p c ∧
    fact domain_4c1341e9c87e_2.subject = .yes ∧ (domain_4c1341e9c87e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4c1341e9c87e_2 p c fact other
example : check_4c1341e9c87e_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_4c1341e9c87e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4c1341e9c87e_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914f2d47f8
原文
第二条　本省行政区域内行政事业性收费的设立和实施，适用本条例。
地域和事项 · 「本省行政区域内行政事业性收费的设立和实施，适用本条例。」
-/
def domain_3a6329e2eed0_2 : Domain := ⟨"陕西省", "", "行政事业性收费的设立和实施", false⟩
def check_3a6329e2eed0_2 := route domain_3a6329e2eed0_2
theorem rule_3a6329e2eed0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3a6329e2eed0_2 p c fact other = .included ↔ territory domain_3a6329e2eed0_2 p c ∧
    fact domain_3a6329e2eed0_2.subject = .yes ∧ (domain_3a6329e2eed0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3a6329e2eed0_2 p c fact other
example : check_3a6329e2eed0_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_3a6329e2eed0_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3a6329e2eed0_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914f2d47f8
原文
第十八条　省人民政府及其财政部门、价格主管部门审批行政事业性收费应当遵循下列原则：
（一）公平、公正、公开和效率的原则；
（二）满足社会公共管理需要，合理补偿管理或者服务成本，并与社会承受能力相适应的原则；
（三）促进环境保护、资源节约和有效利用，以及经济和社会事业可持续发展的原则；
（四）符合国际惯例的原则。
分项义务 · 「省人民政府及其财政部门、价格主管部门审批行政事业性收费应当遵循下列原则：」
-/
def check_3a6329e2eed0_18 := review .obligation 4
theorem rule_3a6329e2eed0_18 (xs : List Item) :
    check_3a6329e2eed0_18 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_3a6329e2eed0_18 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_3a6329e2eed0_18 (List.replicate 4 .yes) = .clear := by decide
example : check_3a6329e2eed0_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_3a6329e2eed0_18 (List.replicate 3 .no) = .wrongCount := by decide

/- 《陕西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c328b665812eb
原文
第二十二条　辅警在履行职责中应当遵守下列规定：
（一）遵守法律、法规和规章规定；
（二）服从公安机关管理，听从人民警察指挥；
（三）忠于职守，勤勉尽责，文明履职；
（四）廉洁奉公、不徇私情；
（五）保守国家秘密和工作秘密，对在履行职责中知悉的商业秘密、个人隐私和个人信息予以保密；
（六）国家和本省规定的其他履职要求。
分项义务 · 「辅警在履行职责中应当遵守下列规定：」
-/
def check_e4fbd3fe73ca_22 := review .obligation 6
theorem rule_e4fbd3fe73ca_22 (xs : List Item) :
    check_e4fbd3fe73ca_22 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_e4fbd3fe73ca_22 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_e4fbd3fe73ca_22 (List.replicate 6 .yes) = .clear := by decide
example : check_e4fbd3fe73ca_22 (List.replicate 6 .unknown) = .pending := by decide
example : check_e4fbd3fe73ca_22 (List.replicate 5 .no) = .wrongCount := by decide

/- 《陕西省财政预算执行情况及其他财政收支情况审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a417db4
原文
第二条　本省行政区域内各级审计部门依法对财政预算执行情况及其他财政收支情况的审计监督，适用本条例。
地域和事项 · 「本省行政区域内各级审计部门依法对财政预算执行情况及其他财政收支情况的审计监督，适用本条例。」
-/
def domain_e77297139ef6_2 : Domain := ⟨"陕西省", "", "各级审计部门依法对财政预算执行情况及其他财政收支情况的审计监督", false⟩
def check_e77297139ef6_2 := route domain_e77297139ef6_2
theorem rule_e77297139ef6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e77297139ef6_2 p c fact other = .included ↔ territory domain_e77297139ef6_2 p c ∧
    fact domain_e77297139ef6_2.subject = .yes ∧ (domain_e77297139ef6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e77297139ef6_2 p c fact other
example : check_e77297139ef6_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_e77297139ef6_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e77297139ef6_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文
第二条　本条例适用于本省行政区域内的邮政设施建设、邮政服务、快递服务及其监督管理。
地域和事项 · 「本条例适用于本省行政区域内的邮政设施建设、邮政服务、快递服务及其监督管理。」
-/
def domain_1dd78c77459d_2 : Domain := ⟨"陕西省", "", "的邮政设施建设、邮政服务、快递服务及其监督管理", false⟩
def check_1dd78c77459d_2 := route domain_1dd78c77459d_2
theorem rule_1dd78c77459d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1dd78c77459d_2 p c fact other = .included ↔ territory domain_1dd78c77459d_2 p c ∧
    fact domain_1dd78c77459d_2.subject = .yes ∧ (domain_1dd78c77459d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1dd78c77459d_2 p c fact other
example : check_1dd78c77459d_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_1dd78c77459d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1dd78c77459d_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文
第二条　在本省行政区域内从事地震监测预报预警、地震灾害预防、地震应急救援、地震灾后恢复重建等防震减灾活动，适用本条例。
地域和事项 · 「在本省行政区域内从事地震监测预报预警、地震灾害预防、地震应急救援、地震灾后恢复重建等防震减灾活动，适用本条例。」
-/
def domain_0e4ea36d8450_2 : Domain := ⟨"陕西省", "", "从事地震监测预报预警、地震灾害预防、地震应急救援、地震灾后恢复重建等防震减灾活动", false⟩
def check_0e4ea36d8450_2 := route domain_0e4ea36d8450_2
theorem rule_0e4ea36d8450_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0e4ea36d8450_2 p c fact other = .included ↔ territory domain_0e4ea36d8450_2 p c ∧
    fact domain_0e4ea36d8450_2.subject = .yes ∧ (domain_0e4ea36d8450_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0e4ea36d8450_2 p c fact other
example : check_0e4ea36d8450_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_0e4ea36d8450_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0e4ea36d8450_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文
第三十七条　新建、扩建、改建建设工程，应当达到抗震设防要求。抗震设防要求的确定应当遵守下列规定：
（一）一般建设工程按照地震动参数区划图或者地震小区划结果确定抗震设防要求；
（二）重大建设工程、可能产生严重次生灾害的建设工程和其他重要建设工程，应当进行地震安全性评价，并根据地震安全性评价结果确定抗震设防要求；
（三）位于地震动参数区划分界线两侧各四公里区域和地震研究程度及资料详细程度较差地区的建设工程，应当进行地震动参数复核，并根据地震动参数复核结果确定抗震设防要求。
学校、医院和其他人员密集场所的建设工程，应当按照高于当地房屋建筑的抗震设防要求进行设计和施工。
地震灾区区域性抗震设防要求需要变更的，由省地震工作主管部门按照规定报国家有关部门审批。
分项义务 · 「抗震设防要求的确定应当遵守下列规定：」
-/
def check_0e4ea36d8450_37 := review .obligation 3
theorem rule_0e4ea36d8450_37 (xs : List Item) :
    check_0e4ea36d8450_37 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_0e4ea36d8450_37 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_0e4ea36d8450_37 (List.replicate 3 .yes) = .clear := by decide
example : check_0e4ea36d8450_37 (List.replicate 3 .unknown) = .pending := by decide
example : check_0e4ea36d8450_37 (List.replicate 2 .no) = .wrongCount := by decide

/- 《陕西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de59031d1c
原文
第十五条　县（市、区）人民政府可以从本级非物质文化遗产代表性项目名录中，向设区的市文化主管部门推荐列入市级非物质文化遗产代表性项目名录的项目；设区的市人民政府可以从本级非物质文化遗产代表性项目名录中，向省文化主管部门推荐列入省级非物质文化遗产代表性项目名录的项目。推荐时应当提交下列材料：
（一）项目介绍，包括项目的名称、历史、现状和价值；
（二）传承情况介绍，包括传承范围、传承谱系、传承人的技艺水平、传承活动的社会影响；
（三）保护要求，包括保护应当达到的目标和应当采取的措施、步骤、管理制度；
（四）有助于说明项目的实物图片、视听资料等材料。
分项义务 · 「推荐时应当提交下列材料：」
-/
def check_cd97ca87bbe7_15 := review .obligation 4
theorem rule_cd97ca87bbe7_15 (xs : List Item) :
    check_cd97ca87bbe7_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_cd97ca87bbe7_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_cd97ca87bbe7_15 (List.replicate 4 .yes) = .clear := by decide
example : check_cd97ca87bbe7_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_cd97ca87bbe7_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《陕西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de59031d1c
原文
第二十一条　列入非物质文化遗产代表性项目名录的项目，县级以上文化主管部门应当确定保护单位。项目保护单位应当具备实施保护规划和开展传承展示活动的能力，并履行下列职责：
（一）依据项目保护规划制定年度保护计划；
（二）收集实物、资料，并登记、整理、建档；
（三）保护相关场所；
（四）开展传承、展示、交流和利用活动；
（五）按规定使用项目保护资金，为项目保护提供保障条件；
（六）推荐本项目代表性传承人，支持其开展传承活动；
（七）定期报告项目保护实施情况。
项目保护单位不履行前款职责的，县级以上文化主管部门责令限期改正，逾期未改正的，可以撤销其项目保护单位资格，重新确定项目保护单位。
分项义务 · 「项目保护单位应当具备实施保护规划和开展传承展示活动的能力，并履行下列职责：」
-/
def check_cd97ca87bbe7_21 := review .obligation 7
theorem rule_cd97ca87bbe7_21 (xs : List Item) :
    check_cd97ca87bbe7_21 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_cd97ca87bbe7_21 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_cd97ca87bbe7_21 (List.replicate 7 .yes) = .clear := by decide
example : check_cd97ca87bbe7_21 (List.replicate 7 .unknown) = .pending := by decide
example : check_cd97ca87bbe7_21 (List.replicate 6 .no) = .wrongCount := by decide

/- 《陕西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de59031d1c
原文
第二十七条　非物质文化遗产代表性传承人应当履行下列义务：
（一）开展传承活动，培养后继人才；
（二）妥善保存有关实物和资料；
（三）配合有关部门进行非物质文化遗产调查；
（四）参加非物质文化遗产展演、展示、传播等公益性活动。
分项义务 · 「非物质文化遗产代表性传承人应当履行下列义务：」
-/
def check_cd97ca87bbe7_27 := review .obligation 4
theorem rule_cd97ca87bbe7_27 (xs : List Item) :
    check_cd97ca87bbe7_27 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_cd97ca87bbe7_27 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_cd97ca87bbe7_27 (List.replicate 4 .yes) = .clear := by decide
example : check_cd97ca87bbe7_27 (List.replicate 4 .unknown) = .pending := by decide
example : check_cd97ca87bbe7_27 (List.replicate 3 .no) = .wrongCount := by decide

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文
第二十四条　县级以上人民代表大会常务委员会对预算执行的监督应当包括下列内容：
（一）执行有关法律、法规和本级人民代表大会及其常务委员会与预算相关的决议、决定的情况；
（二）预算收入依法征缴情况和非税收入管理情况；
（三）预算批复、支出拨付、结转结余资金使用情况；
（四）各预算部门、预算单位的预算安排和预算执行等情况；
（五）重点支出和重大投资项目的预算执行情况；
（六）超收收入的管理情况，短收及其处理情况；
（七）专项资金、预备费、预算周转金、预算稳定调节基金的使用情况；
（八）政府采购预算和政府购买服务计划的预算管理情况；
（九）上级转移支付资金的安排和使用情况、向下级财政转移支付情况；
（十）国有资产、社会保险基金和政府债务管理情况；
（十一）各部门、各单位不同预算科目间的预算资金确需调剂使用的，是否按有关规定办理；
（十二）其他与预算执行有关的事项。
预算执行情况报告应当对前款规定的监督内容、预算执行中存在的问题、上一年度预算执行和其他财政收支审计查出的突出问题及整改情况和采取的措施等作出说明。
分项义务 · 「县级以上人民代表大会常务委员会对预算执行的监督应当包括下列内容：」
-/
def check_6fa6cdae210a_24 := review .obligation 12
theorem rule_6fa6cdae210a_24 (xs : List Item) :
    check_6fa6cdae210a_24 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_6fa6cdae210a_24 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_6fa6cdae210a_24 (List.replicate 12 .yes) = .clear := by decide
example : check_6fa6cdae210a_24 (List.replicate 12 .unknown) = .pending := by decide
example : check_6fa6cdae210a_24 (List.replicate 11 .no) = .wrongCount := by decide

/- 《陕西省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd22ec57a55
原文
第二条　本省行政区域内风景名胜区的设立、规划、建设、保护、利用和管理活动，适用本条例。
地域和事项 · 「本省行政区域内风景名胜区的设立、规划、建设、保护、利用和管理活动，适用本条例。」
-/
def domain_d47ff023e80b_2 : Domain := ⟨"陕西省", "", "风景名胜区的设立、规划、建设、保护、利用和管理活动", false⟩
def check_d47ff023e80b_2 := route domain_d47ff023e80b_2
theorem rule_d47ff023e80b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d47ff023e80b_2 p c fact other = .included ↔ territory domain_d47ff023e80b_2 p c ∧
    fact domain_d47ff023e80b_2.subject = .yes ∧ (domain_d47ff023e80b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d47ff023e80b_2 p c fact other
example : check_d47ff023e80b_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_d47ff023e80b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d47ff023e80b_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd22ec57a55
原文
第十条　风景名胜区应当编制总体规划和详细规划。
总体规划应当包括下列内容：
（一）风景资源评价；
（二）生态资源保护措施、重大建设项目布局、开发利用强度；
（三）风景名胜区的功能结构和空间布局；
（四）禁止开发和限制开发的范围；
（五）风景名胜区的游客容量；
（六）有关专项规划。
详细规划应当根据核心景区和其他景区的不同要求编制，确定基础设施、旅游设施、文化设施等建设项目的选址、布局与规模，并明确建设用地范围和规划设计条件。
风景名胜区详细规划，应当符合风景名胜区总体规划。
分项义务 · 「总体规划应当包括下列内容：」
-/
def check_d47ff023e80b_10 := review .obligation 6
theorem rule_d47ff023e80b_10 (xs : List Item) :
    check_d47ff023e80b_10 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_d47ff023e80b_10 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_d47ff023e80b_10 (List.replicate 6 .yes) = .clear := by decide
example : check_d47ff023e80b_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_d47ff023e80b_10 (List.replicate 5 .no) = .wrongCount := by decide

/- 《陕西省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd22ec57a55
原文
第二十条　风景名胜区内禁止下列行为：
（一）乱扔废弃物，攀折林木花草，在景物或者设施上刻划、涂污；
（二）在非指定区域吸烟、用火、取土；
（三）占道经营，圈占景点收费；
（四）开山、开矿、采石、挖砂、开荒、填堵自然水系等破坏景观、植被和地形地貌的活动；
（五）修坟立碑、损害古树名木、狩猎或者捕捉野生动物；
（六）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
（七）损害风景名胜资源的其他行为。
法律、法规另有规定的，依照其规定。
分项禁止 · 「风景名胜区内禁止下列行为：」
-/
def check_d47ff023e80b_20 := review .prohibition 7
theorem rule_d47ff023e80b_20 (xs : List Item) :
    check_d47ff023e80b_20 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_d47ff023e80b_20 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_d47ff023e80b_20 (List.replicate 7 .no) = .clear := by decide
example : check_d47ff023e80b_20 (List.replicate 7 .unknown) = .pending := by decide
example : check_d47ff023e80b_20 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文
第二条　本省行政区域内食品生产加工小作坊（以下简称食品小作坊）、小餐饮和食品摊贩从事食品生产经营活动以及对其实施监督管理和服务，适用本条例。
地域和事项 · 「本省行政区域内食品生产加工小作坊（以下简称食品小作坊）、小餐饮和食品摊贩从事食品生产经营活动以及对其实施监督管理和服务，适用本条例。」
-/
def domain_24bcf4fbd2f5_2 : Domain := ⟨"陕西省", "", "食品生产加工小作坊（以下简称食品小作坊）、小餐饮和食品摊贩从事食品生产经营活动以及对其实施监督管理和服务", false⟩
def check_24bcf4fbd2f5_2 := route domain_24bcf4fbd2f5_2
theorem rule_24bcf4fbd2f5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_24bcf4fbd2f5_2 p c fact other = .included ↔ territory domain_24bcf4fbd2f5_2 p c ∧
    fact domain_24bcf4fbd2f5_2.subject = .yes ∧ (domain_24bcf4fbd2f5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_24bcf4fbd2f5_2 p c fact other
example : check_24bcf4fbd2f5_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_24bcf4fbd2f5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_24bcf4fbd2f5_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文
第二十五条　食品小作坊生产场所的出租者应当履行下列责任：
（一）不得将房屋出租给无身份证件的食品生产经营者；
（二）租赁期限内，发现食品生产经营者无证经营或者经营行为与食品小作坊许可证不符的，及时向乡（镇）人民政府、街道办事处或者市场监督管理部门报告；
（三）发现出租的房屋内有涉嫌生产经营假冒伪劣食品、使用非食品原料生产食品的违法活动的，及时向公安机关报告。
分项义务 · 「食品小作坊生产场所的出租者应当履行下列责任：」
-/
def check_24bcf4fbd2f5_25 := review .obligation 3
theorem rule_24bcf4fbd2f5_25 (xs : List Item) :
    check_24bcf4fbd2f5_25 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_24bcf4fbd2f5_25 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_24bcf4fbd2f5_25 (List.replicate 3 .yes) = .clear := by decide
example : check_24bcf4fbd2f5_25 (List.replicate 3 .unknown) = .pending := by decide
example : check_24bcf4fbd2f5_25 (List.replicate 2 .no) = .wrongCount := by decide

/- 《陕西省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a3ca4463e8e
原文
第二条　本省行政区域内食盐的生产、销售、运输、储备等活动及其监督管理，适用本条例。
地域和事项 · 「本省行政区域内食盐的生产、销售、运输、储备等活动及其监督管理，适用本条例。」
-/
def domain_3dbf31db2e1d_2 : Domain := ⟨"陕西省", "", "食盐的生产、销售、运输、储备等活动及其监督管理", false⟩
def check_3dbf31db2e1d_2 := route domain_3dbf31db2e1d_2
theorem rule_3dbf31db2e1d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3dbf31db2e1d_2 p c fact other = .included ↔ territory domain_3dbf31db2e1d_2 p c ∧
    fact domain_3dbf31db2e1d_2.subject = .yes ∧ (domain_3dbf31db2e1d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3dbf31db2e1d_2 p c fact other
example : check_3dbf31db2e1d_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_3dbf31db2e1d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3dbf31db2e1d_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a3ca4463e8e
原文
第十六条　食盐定点生产企业、批发企业在生产经营中，应当遵循自愿、平等、公平、诚信的原则，遵守法律、法规和商业道德，不得有扰乱市场竞争秩序，损害其他经营者或者消费者的合法权益的行为。
食盐生产经营禁止下列行为：
（一）将液体盐（含天然卤水）作为食盐销售；
（二）将工业用盐等非食用盐作为食盐销售；
（三）将盐土、硝土或者工业废渣、废液制作的盐作为食盐销售；
（四）将井矿盐卤水熬制的盐作为食盐销售；
（五）生产经营掺假掺杂、混有异物的食盐；
（六）生产经营其他不符合法律、法规、规章和食品安全标准的食盐。
食盐零售单位应当从食盐定点批发企业购进食盐。禁止食盐零售单位销售散装食盐，禁止餐饮服务提供者采购、贮存、使用散装食盐。
分项禁止 · 「食盐生产经营禁止下列行为：」
-/
def check_3dbf31db2e1d_16 := review .prohibition 6
theorem rule_3dbf31db2e1d_16 (xs : List Item) :
    check_3dbf31db2e1d_16 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_3dbf31db2e1d_16 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_3dbf31db2e1d_16 (List.replicate 6 .no) = .clear := by decide
example : check_3dbf31db2e1d_16 (List.replicate 6 .unknown) = .pending := by decide
example : check_3dbf31db2e1d_16 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《陕西省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee656f350f36
原文
第二条　本条例适用于本省行政区域内饮用水水源保护及其监督管理活动。
本条例所称饮用水水源，是指用于或者规划用于城乡居民生活饮用的地表水和地下水水源。按照规模划分为集中式饮用水水源和分散式饮用水水源，包括河流、湖泊、水库、水井、水窖等。
集中式饮用水水源，是指进入输水管网送到用户和具有一定供水规模（供水人口一般大于1000人）的现用、备用和规划饮用水水源。
分散式饮用水水源，是指供水小于一定规模（供水人口一般在1000人以下）的现用、备用和规划饮用水水源。
地域和事项 · 「本条例适用于本省行政区域内饮用水水源保护及其监督管理活动。」
-/
def domain_0d6822fc71dd_2 : Domain := ⟨"陕西省", "", "饮用水水源保护及其监督管理活动", false⟩
def check_0d6822fc71dd_2 := route domain_0d6822fc71dd_2
theorem rule_0d6822fc71dd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0d6822fc71dd_2 p c fact other = .included ↔ territory domain_0d6822fc71dd_2 p c ∧
    fact domain_0d6822fc71dd_2.subject = .yes ∧ (domain_0d6822fc71dd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0d6822fc71dd_2 p c fact other
example : check_0d6822fc71dd_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_0d6822fc71dd_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0d6822fc71dd_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee656f350f36
原文
第二十五条　在地表水饮用水水源一级保护区内，除第二十三条、第二十四条禁止的行为外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）堆放、倾倒生活垃圾等其他废弃物；
（三）停靠与保护水源无关的机动船舶；
（四）从事畜禽养殖、网箱养殖；
（五）使用化肥；
（六）从事旅游、游泳、垂钓或者其他污染饮用水水体的活动。
在地表水饮用水水源一级保护区内，已建成的与供水设施和保护水源无关的建设项目，由县级以上人民政府责令拆除或者关闭。
县（市、区）、乡（镇）人民政府应当采取优先实施生态搬迁等措施引导地表水饮用水水源一级保护区内的居民有序迁出。
分项禁止 · 「在地表水饮用水水源一级保护区内，除第二十三条、第二十四条禁止的行为外，还禁止下列行为：」
-/
def check_0d6822fc71dd_25 := review .prohibition 6
theorem rule_0d6822fc71dd_25 (xs : List Item) :
    check_0d6822fc71dd_25 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_0d6822fc71dd_25 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_0d6822fc71dd_25 (List.replicate 6 .no) = .clear := by decide
example : check_0d6822fc71dd_25 (List.replicate 6 .unknown) = .pending := by decide
example : check_0d6822fc71dd_25 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《陕西省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee656f350f36
原文
第二十八条　在地下水饮用水水源一级保护区内，除第二十六条、第二十七条禁止的行为外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）堆放、倾倒生活垃圾等其他废弃物；
（三）从事农牧业活动。
在地下水饮用水水源一级保护区内，已建成的与供水设施和保护水源无关的建设项目，由县级以上人民政府责令拆除或者关闭。
分项禁止 · 「在地下水饮用水水源一级保护区内，除第二十六条、第二十七条禁止的行为外，还禁止下列行为：」
-/
def check_0d6822fc71dd_28 := review .prohibition 3
theorem rule_0d6822fc71dd_28 (xs : List Item) :
    check_0d6822fc71dd_28 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_0d6822fc71dd_28 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_0d6822fc71dd_28 (List.replicate 3 .no) = .clear := by decide
example : check_0d6822fc71dd_28 (List.replicate 3 .unknown) = .pending := by decide
example : check_0d6822fc71dd_28 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《陕西省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50637634907
原文
第二条　本条例适用于本省行政区域内高新技术产业发展及相关活动。
地域和事项 · 「本条例适用于本省行政区域内高新技术产业发展及相关活动。」
-/
def domain_28b65dc24aef_2 : Domain := ⟨"陕西省", "", "高新技术产业发展及相关活动", false⟩
def check_28b65dc24aef_2 := route domain_28b65dc24aef_2
theorem rule_28b65dc24aef_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_28b65dc24aef_2 p c fact other = .included ↔ territory domain_28b65dc24aef_2 p c ∧
    fact domain_28b65dc24aef_2.subject = .yes ∧ (domain_28b65dc24aef_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_28b65dc24aef_2 p c fact other
example : check_28b65dc24aef_2 "陕西省" "" (fun _ => .yes) .no = .included := by decide
example : check_28b65dc24aef_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_28b65dc24aef_2 "陕西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《陕西省黄帝陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e4bc961932e4
原文
第十五条　黄帝陵保护范围内禁止下列行为：
（一）挖山取土、修建坟墓、排放污水、丢弃废弃物和其他可能损害文物安全、破坏生态环境的行为；
（二）张贴、涂污、刻划、攀登文物本体及保护设施等；
（三）砍伐、刻划钉钉、剥皮挖根、攀树折枝、缠绕悬挂物品以及擅自移植等损害古树名木的行为；
（四）设置户外广告设施；
（五）擅自进入未开放区域；
（六）携带火种，点放孔明灯、野炊、焚烧垃圾等行为；
（七）放养牲畜，非法猎捕放生野生动物、采集野生植物，或者引进外来物种；
（八）未经批准使用无人机或者其他航空器低空飞行；
（九）存放易燃、易爆等危险物品；
（十）其他影响文物保护、文化传承利用和破坏历史风貌、周边自然环境的行为。
禁止以任何形式歪曲、贬损、亵渎黄帝陵文化。
分项禁止 · 「黄帝陵保护范围内禁止下列行为：」
-/
def check_8a1329c7f4f4_15 := review .prohibition 10
theorem rule_8a1329c7f4f4_15 (xs : List Item) :
    check_8a1329c7f4f4_15 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_8a1329c7f4f4_15 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_8a1329c7f4f4_15 (List.replicate 10 .no) = .clear := by decide
example : check_8a1329c7f4f4_15 (List.replicate 10 .unknown) = .pending := by decide
example : check_8a1329c7f4f4_15 (List.replicate 9 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
