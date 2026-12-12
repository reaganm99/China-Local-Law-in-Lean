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

/- 《河南省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837464776c6
原文
第十二条　遇有下列情形之一，主管机关认为按照申请的时间、地点、路线举行集会、游行、示威，将对交通秩序和社会秩序造成严重影响的，在决定许可时或者决定许可后，可以变更原申请举行集会、游行、示威的时间、地点、路线，并及时通知其负责人：
（一）申请在交通拥挤路段或主要路段的交通高峰时间内举行集会、游行、示威的；
（二）在申请举行集会、游行、示威的同一时间、地点和途经路线已有他人申请并已获许可的；
（三）在申请举行集会、游行、示威的同一时间、地点和途经路线有重要外事活动或者其他重大活动的；
（四）申请举行集会、游行、示威的时间、地点和途经路线，因道路施工或其他市政建设使交通受到限制的；
（五）申请举行集会、游行、示威的地点和途经路线正在发生传染病疫情的；
（六）可能严重影响交通秩序和社会秩序的其他情况。
列举情形之一 · 「遇有下列情形之一，主管机关认为按照申请的时间、地点、路线举行集会、游行、示威，将对交通秩序和社会秩序造成严重影响的，在决定许可时或者决定许可后，可以变更原申请举行集会、游行、示威的时间、地点、路线，并及时通知其负责人：」
-/
def check_8fdd60fcc0de_12 := review .alternative 6
theorem rule_8fdd60fcc0de_12 (xs : List Item) :
    check_8fdd60fcc0de_12 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_8fdd60fcc0de_12 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_8fdd60fcc0de_12 (List.replicate 6 .no) = .clear := by decide
example : check_8fdd60fcc0de_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_8fdd60fcc0de_12 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《河南省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837464776c6
原文
第二十六条　举行集会、游行、示威时，集会、游行、示威的负责人应当履行下列责任：
（一）保证集会、游行、示威按照主管机关许可的目的、方式、标语、口号、起止时间、地点、路线及其他事项进行；
（二）负责维持集会、游行、示威的秩序，严格防止其他人加入，随时与人民警察现场负责人保持联系，必要时，应当指定专人（一般不少于参加总人数的十分之一）协助人民警察维持秩序，负责维持秩序的人员应当佩带经主管机关认可的标志；
（三）参加集会、游行、示威的人员有超出许可事项和违法的行为时，必须采取有效措施予以劝阻或制止。
集会、游行、示威的负责人应对集会、游行、示威的全过程负责。
分项义务 · 「举行集会、游行、示威时，集会、游行、示威的负责人应当履行下列责任：」
-/
def check_8fdd60fcc0de_26 := review .obligation 3
theorem rule_8fdd60fcc0de_26 (xs : List Item) :
    check_8fdd60fcc0de_26 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_8fdd60fcc0de_26 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_8fdd60fcc0de_26 (List.replicate 3 .yes) = .clear := by decide
example : check_8fdd60fcc0de_26 (List.replicate 3 .unknown) = .pending := by decide
example : check_8fdd60fcc0de_26 (List.replicate 2 .no) = .wrongCount := by decide

/- 《河南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e9ee8dd666b
原文
第二条　本省行政区域内开展中医医疗、预防、康复、养生保健服务和中医药保护、科研、教育、文化、对外交流、产业发展以及监督管理等活动，适用本条例。
地域和事项 · 「本省行政区域内开展中医医疗、预防、康复、养生保健服务和中医药保护、科研、教育、文化、对外交流、产业发展以及监督管理等活动，适用本条例。」
-/
def domain_43f39eac41b4_2 : Domain := ⟨"河南省", "", "开展中医医疗、预防、康复、养生保健服务和中医药保护、科研、教育、文化、对外交流、产业发展以及监督管理等活动", false⟩
def check_43f39eac41b4_2 := route domain_43f39eac41b4_2
theorem rule_43f39eac41b4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_43f39eac41b4_2 p c fact other = .included ↔ territory domain_43f39eac41b4_2 p c ∧
    fact domain_43f39eac41b4_2.subject = .yes ∧ (domain_43f39eac41b4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_43f39eac41b4_2 p c fact other
example : check_43f39eac41b4_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_43f39eac41b4_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_43f39eac41b4_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04f4bb115693
原文
第十六条　专门委员会依法开展立法工作，履行下列职责：
（一）提出与本委员会相关的立法规划和立法计划项目的建议；
（二）组织起草综合性、全局性、基础性以及其他与本委员会相关的重要地方性法规草案，或者提前参与指导有关方面组织的地方性法规草案的起草工作；
（三）对地方性法规案进行审议，提出审议意见，在起草和审议地方性法规草案过程中，开展立法调研并广泛征求意见；
（四）完成省人民代表大会及其常务委员会交办的其他立法工作。
分项义务 · 「专门委员会依法开展立法工作，履行下列职责：」
-/
def check_5030e1fb82bc_16 := review .obligation 4
theorem rule_5030e1fb82bc_16 (xs : List Item) :
    check_5030e1fb82bc_16 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_5030e1fb82bc_16 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_5030e1fb82bc_16 (List.replicate 4 .yes) = .clear := by decide
example : check_5030e1fb82bc_16 (List.replicate 4 .unknown) = .pending := by decide
example : check_5030e1fb82bc_16 (List.replicate 3 .no) = .wrongCount := by decide

/- 《河南省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04f4bb115693
原文
第十八条　专门委员会依法做好监督工作，履行下列职责：
（一）提出与本委员会相关的年度监督事项的建议；
（二）承担省人民代表大会常务委员会听取和审议专项工作报告、执法检查、专题询问等的具体组织实施工作；
（三）按照省人民代表大会常务委员会工作安排，听取省人民政府工作部门和省监察委员会、省高级人民法院、省人民检察院的专题汇报，提出建议；
（四）对属于省人民代表大会及其常务委员会职权范围内与本委员会有关的问题，进行调查研究，提出建议；
（五）根据省人民代表大会主席团或者省人民代表大会常务委员会主任会议的决定，听取有关受质询机关对相关质询案的答复，并提交答复质询案情况的报告；
（六）办理省人民代表大会及其常务委员会交办的其他监督工作。
分项义务 · 「专门委员会依法做好监督工作，履行下列职责：」
-/
def check_5030e1fb82bc_18 := review .obligation 6
theorem rule_5030e1fb82bc_18 (xs : List Item) :
    check_5030e1fb82bc_18 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5030e1fb82bc_18 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5030e1fb82bc_18 (List.replicate 6 .yes) = .clear := by decide
example : check_5030e1fb82bc_18 (List.replicate 6 .unknown) = .pending := by decide
example : check_5030e1fb82bc_18 (List.replicate 5 .no) = .wrongCount := by decide

/- 《河南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec05092bb6
原文
第二条　本省行政区域内的企业与职工进行工资集体协商，适用本条例。
地域和事项 · 「本省行政区域内的企业与职工进行工资集体协商，适用本条例。」
-/
def domain_1cd99d1303c2_2 : Domain := ⟨"河南省", "", "的企业与职工进行工资集体协商", false⟩
def check_1cd99d1303c2_2 := route domain_1cd99d1303c2_2
theorem rule_1cd99d1303c2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1cd99d1303c2_2 p c fact other = .included ↔ territory domain_1cd99d1303c2_2 p c ∧
    fact domain_1cd99d1303c2_2.subject = .yes ∧ (domain_1cd99d1303c2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1cd99d1303c2_2 p c fact other
example : check_1cd99d1303c2_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_1cd99d1303c2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1cd99d1303c2_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec05092bb6
原文
第十五条　协商代表应当履行下列职责：
（一）参加工资集体协商；
（二）及时向本方人员通报协商情况，并征求意见、接受询问；
（三）提供与工资集体协商有关的情况和资料；
（四）代表本方参加工资集体协商争议的处理；
（五）监督工资专项集体合同的履行；
（六）法律、法规规定的其他职责。
分项义务 · 「协商代表应当履行下列职责：」
-/
def check_1cd99d1303c2_15 := review .obligation 6
theorem rule_1cd99d1303c2_15 (xs : List Item) :
    check_1cd99d1303c2_15 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_1cd99d1303c2_15 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_1cd99d1303c2_15 (List.replicate 6 .yes) = .clear := by decide
example : check_1cd99d1303c2_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_1cd99d1303c2_15 (List.replicate 5 .no) = .wrongCount := by decide

/- 《河南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec05092bb6
原文
第三十二条　有下列情形之一的，可以变更、解除或者终止工资专项集体合同：
（一）双方协商一致的；
（二）企业因被兼并、解散、破产等原因，致使工资专项集体合同无法履行的；
（三）因不可抗力等原因致使工资专项集体合同无法履行或者部分无法履行的；
（四）工资专项集体合同约定的变更、解除或者终止条件出现的；
（五）法律、法规规定的其他情形。
变更、解除或者终止工资专项集体合同适用本条例规定的工资集体协商程序。
列举情形之一 · 「有下列情形之一的，可以变更、解除或者终止工资专项集体合同：」
-/
def check_1cd99d1303c2_32 := review .alternative 5
theorem rule_1cd99d1303c2_32 (xs : List Item) :
    check_1cd99d1303c2_32 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_1cd99d1303c2_32 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_1cd99d1303c2_32 (List.replicate 5 .no) = .clear := by decide
example : check_1cd99d1303c2_32 (List.replicate 5 .unknown) = .pending := by decide
example : check_1cd99d1303c2_32 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《河南省企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8163d08f6
原文
第二条　本条例适用于本省行政区域内的各类企业。
地域和事项 · 「本条例适用于本省行政区域内的各类企业。」
-/
def domain_f0fc8ef0cdff_2 : Domain := ⟨"河南省", "", "的各类企业", false⟩
def check_f0fc8ef0cdff_2 := route domain_f0fc8ef0cdff_2
theorem rule_f0fc8ef0cdff_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f0fc8ef0cdff_2 p c fact other = .included ↔ territory domain_f0fc8ef0cdff_2 p c ∧
    fact domain_f0fc8ef0cdff_2.subject = .yes ∧ (domain_f0fc8ef0cdff_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f0fc8ef0cdff_2 p c fact other
example : check_f0fc8ef0cdff_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_f0fc8ef0cdff_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f0fc8ef0cdff_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc5d9c1b26
原文
第二条　本条例适用于本省行政区域内的各类企业。
地域和事项 · 「本条例适用于本省行政区域内的各类企业。」
-/
def domain_7badb2e6bccf_2 : Domain := ⟨"河南省", "", "的各类企业", false⟩
def check_7badb2e6bccf_2 := route domain_7badb2e6bccf_2
theorem rule_7badb2e6bccf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7badb2e6bccf_2 p c fact other = .included ↔ territory domain_7badb2e6bccf_2 p c ∧
    fact domain_7badb2e6bccf_2.subject = .yes ∧ (domain_7badb2e6bccf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7badb2e6bccf_2 p c fact other
example : check_7badb2e6bccf_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_7badb2e6bccf_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7badb2e6bccf_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文
第二条　本省行政区域内的优化营商环境工作，适用本条例。
本条例所称营商环境，是指企业、个体工商户等经营主体在市场经济活动中所涉及的体制机制性因素和条件。
地域和事项 · 「本省行政区域内的优化营商环境工作，适用本条例。」
-/
def domain_691b26ad3739_2 : Domain := ⟨"河南省", "", "的优化营商环境工作", false⟩
def check_691b26ad3739_2 := route domain_691b26ad3739_2
theorem rule_691b26ad3739_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_691b26ad3739_2 p c fact other = .included ↔ territory domain_691b26ad3739_2 p c ∧
    fact domain_691b26ad3739_2.subject = .yes ∧ (domain_691b26ad3739_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_691b26ad3739_2 p c fact other
example : check_691b26ad3739_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_691b26ad3739_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_691b26ad3739_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文
第二十五条　行业协会商会应当加强行业自律，反映行业诉求，化解行业纠纷，维护会员合法权益。
经营主体依法享有自主加入和退出行业协会商会的权利。除法律、法规或者章程另有规定外，禁止强制或者变相强制经营主体加入、退出行业协会商会。
行业协会商会及其工作人员不得有下列行为：
（一）违反法律、法规规定向经营主体收费，强制要求经营主体捐赠、赞助等；
（二）违反法律、法规规定强制经营主体到特定机构检测、认证等；
（三）没有法律、法规依据，强制或者变相强制经营主体参加评比、达标、表彰、培训、考核、考试等活动；
（四）出具虚假证明或者报告，谋取不正当利益；
（五）对已取消的资格资质变相进行认定；
（六）组织本行业的经营者达成或者实施垄断协议排除、限制竞争；
（七）其他干扰经营主体正常生产经营活动或者扰乱市场秩序的行为。
分项禁止 · 「行业协会商会及其工作人员不得有下列行为：」
-/
def check_691b26ad3739_25 := review .prohibition 7
theorem rule_691b26ad3739_25 (xs : List Item) :
    check_691b26ad3739_25 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_691b26ad3739_25 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_691b26ad3739_25 (List.replicate 7 .no) = .clear := by decide
example : check_691b26ad3739_25 (List.replicate 7 .unknown) = .pending := by decide
example : check_691b26ad3739_25 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文
第二条　本条例适用于本省行政区域内住房公积金的缴存、提取、使用、管理和监督。
地域和事项 · 「本条例适用于本省行政区域内住房公积金的缴存、提取、使用、管理和监督。」
-/
def domain_df76a975640b_2 : Domain := ⟨"河南省", "", "住房公积金的缴存、提取、使用、管理和监督", false⟩
def check_df76a975640b_2 := route domain_df76a975640b_2
theorem rule_df76a975640b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_df76a975640b_2 p c fact other = .included ↔ territory domain_df76a975640b_2 p c ∧
    fact domain_df76a975640b_2.subject = .yes ∧ (domain_df76a975640b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_df76a975640b_2 p c fact other
example : check_df76a975640b_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_df76a975640b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_df76a975640b_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文
第十条　住房公积金管理委员会在住房公积金管理方面履行下列职责：
（一）依据有关法律、法规和政策，制定和调整住房公积金的具体管理措施，并监督实施；
（二）依法拟订住房公积金的具体缴存比例；
（三）确定住房公积金个人住房贷款最高额度；
（四）审批住房公积金归集、使用计划及其执行情况的报告；
（五）审议住房公积金年度预算、决算；
（六）审议住房公积金增值收益分配方案；
（七）审议住房公积金呆坏账核销申请；
（八）审批缓缴住房公积金或者暂时降低住房公积金缴存比例的申请；
（九）审批设立住房公积金业务经办网点；
（十）推荐住房公积金管理中心主任、副主任人选；
（十一）需要决策的其他事项。
分项义务 · 「住房公积金管理委员会在住房公积金管理方面履行下列职责：」
-/
def check_df76a975640b_10 := review .obligation 11
theorem rule_df76a975640b_10 (xs : List Item) :
    check_df76a975640b_10 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_df76a975640b_10 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_df76a975640b_10 (List.replicate 11 .yes) = .clear := by decide
example : check_df76a975640b_10 (List.replicate 11 .unknown) = .pending := by decide
example : check_df76a975640b_10 (List.replicate 10 .no) = .wrongCount := by decide

/- 《河南省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0f059f30e1
原文
第二条　在本省行政区域内从事体育工作、体育活动、体育经营，适用本条例。
地域和事项 · 「在本省行政区域内从事体育工作、体育活动、体育经营，适用本条例。」
-/
def domain_4568346432a9_2 : Domain := ⟨"河南省", "", "从事体育工作、体育活动、体育经营", false⟩
def check_4568346432a9_2 := route domain_4568346432a9_2
theorem rule_4568346432a9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4568346432a9_2 p c fact other = .included ↔ territory domain_4568346432a9_2 p c ∧
    fact domain_4568346432a9_2.subject = .yes ∧ (domain_4568346432a9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4568346432a9_2 p c fact other
example : check_4568346432a9_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_4568346432a9_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4568346432a9_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文
第二十九条　任何单位或者个人不得实施下列危害电网建设的行为：
（一）侵占已依法征用的电网建设用地；
（二）涂改、移动、拆除或者毁损电网建设测量标桩或者其他标志；
（三）破坏、封堵电网建设施工道路或者进出工作场所道路，截断施工水源、电源或者通讯网络等；
（四）破坏在建电力设施；
（五）其他非法阻碍电网建设的行为。
分项禁止 · 「任何单位或者个人不得实施下列危害电网建设的行为：」
-/
def check_257d9f1ff3e6_29 := review .prohibition 5
theorem rule_257d9f1ff3e6_29 (xs : List Item) :
    check_257d9f1ff3e6_29 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_257d9f1ff3e6_29 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_257d9f1ff3e6_29 (List.replicate 5 .no) = .clear := by decide
example : check_257d9f1ff3e6_29 (List.replicate 5 .unknown) = .pending := by decide
example : check_257d9f1ff3e6_29 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《河南省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed885cf6447ea
原文
第二条　本省行政区域内供销合作社及其经营与管理活动，适用本条例。
地域和事项 · 「本省行政区域内供销合作社及其经营与管理活动，适用本条例。」
-/
def domain_c61d383ebe2d_2 : Domain := ⟨"河南省", "", "供销合作社及其经营与管理活动", false⟩
def check_c61d383ebe2d_2 := route domain_c61d383ebe2d_2
theorem rule_c61d383ebe2d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c61d383ebe2d_2 p c fact other = .included ↔ territory domain_c61d383ebe2d_2 p c ∧
    fact domain_c61d383ebe2d_2.subject = .yes ∧ (domain_c61d383ebe2d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c61d383ebe2d_2 p c fact other
example : check_c61d383ebe2d_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_c61d383ebe2d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c61d383ebe2d_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省促进高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d883b11777
原文
第二条　在本省行政区域内从事高新技术产业以及与高新技术产业相关的活动，适用本条例。
地域和事项 · 「在本省行政区域内从事高新技术产业以及与高新技术产业相关的活动，适用本条例。」
-/
def domain_5e5278600723_2 : Domain := ⟨"河南省", "", "从事高新技术产业以及与高新技术产业相关的活动", false⟩
def check_5e5278600723_2 := route domain_5e5278600723_2
theorem rule_5e5278600723_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5e5278600723_2 p c fact other = .included ↔ territory domain_5e5278600723_2 p c ∧
    fact domain_5e5278600723_2.subject = .yes ∧ (domain_5e5278600723_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5e5278600723_2 p c fact other
example : check_5e5278600723_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_5e5278600723_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5e5278600723_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省保障税收服务发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4072373550bb
原文
第二条　本省行政区域内的涉税信息共享和开放、税收协助和保障、税收优惠和服务等活动，适用本条例。
地域和事项 · 「本省行政区域内的涉税信息共享和开放、税收协助和保障、税收优惠和服务等活动，适用本条例。」
-/
def domain_79443357d75e_2 : Domain := ⟨"河南省", "", "的涉税信息共享和开放、税收协助和保障、税收优惠和服务等活动", false⟩
def check_79443357d75e_2 := route domain_79443357d75e_2
theorem rule_79443357d75e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_79443357d75e_2 p c fact other = .included ↔ territory domain_79443357d75e_2 p c ∧
    fact domain_79443357d75e_2.subject = .yes ∧ (domain_79443357d75e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_79443357d75e_2 p c fact other
example : check_79443357d75e_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_79443357d75e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_79443357d75e_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efefe62fc0
原文
第二条　本省行政区域内的信息化规划与建设、信息资源开发利用、信息产业发展、信息技术推广应用、信息安全保障以及相关管理活动，适用本条例。
地域和事项 · 「本省行政区域内的信息化规划与建设、信息资源开发利用、信息产业发展、信息技术推广应用、信息安全保障以及相关管理活动，适用本条例。」
-/
def domain_87e005b3f4a7_2 : Domain := ⟨"河南省", "", "的信息化规划与建设、信息资源开发利用、信息产业发展、信息技术推广应用、信息安全保障以及相关管理活动", false⟩
def check_87e005b3f4a7_2 := route domain_87e005b3f4a7_2
theorem rule_87e005b3f4a7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_87e005b3f4a7_2 p c fact other = .included ↔ territory domain_87e005b3f4a7_2 p c ∧
    fact domain_87e005b3f4a7_2.subject = .yes ∧ (domain_87e005b3f4a7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_87e005b3f4a7_2 p c fact other
example : check_87e005b3f4a7_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_87e005b3f4a7_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_87e005b3f4a7_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省信阳南湾水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e2250046dd
原文
第二十条　南湾水库饮用水水源二级保护区内，除准保护区禁止的行为以外，还禁止下列行为：
（一）设置排污口；
（二）新建、改建、扩建排放污染物的建设项目；
（三）设置化工原料、废渣、矿物油类及有毒有害物品的贮存场所，以及生活垃圾、工业固体废弃物和危险废物的堆放场所和转运站；
（四）修建墓地；
（五）在水体清洗装贮过油类、有毒污染物的车辆或者容器；
（六）未经批准，从事船舶水上拆解、打捞和其他水上、水下船舶施工作业；
（七）建设畜禽养殖场。
已建成的排放污染物的建设项目，由县级以上人民政府责令拆除或者关闭。
分项禁止 · 「南湾水库饮用水水源二级保护区内，除准保护区禁止的行为以外，还禁止下列行为：」
-/
def check_396681e8ad0c_20 := review .prohibition 7
theorem rule_396681e8ad0c_20 (xs : List Item) :
    check_396681e8ad0c_20 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_396681e8ad0c_20 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_396681e8ad0c_20 (List.replicate 7 .no) = .clear := by decide
example : check_396681e8ad0c_20 (List.replicate 7 .unknown) = .pending := by decide
example : check_396681e8ad0c_20 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《河南省信阳南湾水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e2250046dd
原文
第二十一条　南湾水库饮用水水源一级保护区内，除二级保护区和准保护区禁止的行为以外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）网箱养殖、组织进行旅游、游泳、垂钓或者其他可能污染饮用水水体的活动；
（三）与水库管理和水源保护无关的船舶通行。
已建成的与供水设施和保护水源无关的建设项目，由县级以上人民政府责令拆除或者关闭。
分项禁止 · 「南湾水库饮用水水源一级保护区内，除二级保护区和准保护区禁止的行为以外，还禁止下列行为：」
-/
def check_396681e8ad0c_21 := review .prohibition 3
theorem rule_396681e8ad0c_21 (xs : List Item) :
    check_396681e8ad0c_21 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_396681e8ad0c_21 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_396681e8ad0c_21 (List.replicate 3 .no) = .clear := by decide
example : check_396681e8ad0c_21 (List.replicate 3 .unknown) = .pending := by decide
example : check_396681e8ad0c_21 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《河南省公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cbbea7c32
原文
第十条　公共场所的经营活动必须遵守下列要求：
（一）音响器材、灯光的使用和限员场所的经营，不得违反治安管理规定；
（二）不得在安全疏散通道营业或者放置物品；
（三）不得赌博或者为赌博提供条件；
（四）不得使用淫亵性名称、广告招牌，张贴淫秽图片，利用色情招徕顾客；
（五）不得设置便利色情淫亵等违法活动的设施；
（六）不得提供淫亵性按摩和色情陪侍服务；
（七）不得欺骗、敲诈、勒索顾客；
（八）不得违反其他法律、法规的规定。
分项义务 · 「公共场所的经营活动必须遵守下列要求：」
-/
def check_3cac3d42e318_10 := review .obligation 8
theorem rule_3cac3d42e318_10 (xs : List Item) :
    check_3cac3d42e318_10 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_3cac3d42e318_10 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_3cac3d42e318_10 (List.replicate 8 .yes) = .clear := by decide
example : check_3cac3d42e318_10 (List.replicate 8 .unknown) = .pending := by decide
example : check_3cac3d42e318_10 (List.replicate 7 .no) = .wrongCount := by decide

/- 《河南省公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cbbea7c32
原文
第十一条　公共场所治安责任人及从业人员，应当履行下列责任：
（一）组织落实各项安全措施；
（二）接受公安机关治安管理，按照要求及时整改治安隐患；
（三）发现违法人员，立即报告或者扭送公安机关；
（四）发生治安灾害事故或者刑事案件时，立即报告公安机关，保护现场，抢救伤员；
（五）对观众、游客、顾客遗失或者群众拾交的财物，详细登记，妥善保管，公告招领或者送交公安机关；
（六）招聘雇佣外地从业人员，按照有关规定向公安机关申报暂住户口；
（七）临时举办大型商贸、文化、娱乐、体育以及重大节庆等活动，履行审批手续，采取相应的安全措施。
分项义务 · 「公共场所治安责任人及从业人员，应当履行下列责任：」
-/
def check_3cac3d42e318_11 := review .obligation 7
theorem rule_3cac3d42e318_11 (xs : List Item) :
    check_3cac3d42e318_11 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_3cac3d42e318_11 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_3cac3d42e318_11 (List.replicate 7 .yes) = .clear := by decide
example : check_3cac3d42e318_11 (List.replicate 7 .unknown) = .pending := by decide
example : check_3cac3d42e318_11 (List.replicate 6 .no) = .wrongCount := by decide

/- 《河南省公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842e3a2025f
原文
第二条　本省行政区域内技防系统的设计、安装、运营、信息使用等活动，适用本条例。
地域和事项 · 「本省行政区域内技防系统的设计、安装、运营、信息使用等活动，适用本条例。」
-/
def domain_c5560bdb8e23_2 : Domain := ⟨"河南省", "", "技防系统的设计、安装、运营、信息使用等活动", false⟩
def check_c5560bdb8e23_2 := route domain_c5560bdb8e23_2
theorem rule_c5560bdb8e23_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c5560bdb8e23_2 p c fact other = .included ↔ territory domain_c5560bdb8e23_2 p c ∧
    fact domain_c5560bdb8e23_2.subject = .yes ∧ (domain_c5560bdb8e23_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c5560bdb8e23_2 p c fact other
example : check_c5560bdb8e23_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_c5560bdb8e23_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c5560bdb8e23_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0dfe41389b
原文
第二条　在本省行政区域内进行的公路建设、公路养护和管理，适用本条例。
地域和事项 · 「在本省行政区域内进行的公路建设、公路养护和管理，适用本条例。」
-/
def domain_23b4da955db5_2 : Domain := ⟨"河南省", "", "进行的公路建设、公路养护和管理", false⟩
def check_23b4da955db5_2 := route domain_23b4da955db5_2
theorem rule_23b4da955db5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_23b4da955db5_2 p c fact other = .included ↔ territory domain_23b4da955db5_2 p c ∧
    fact domain_23b4da955db5_2.subject = .yes ∧ (domain_23b4da955db5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_23b4da955db5_2 p c fact other
example : check_23b4da955db5_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_23b4da955db5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_23b4da955db5_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0dfe41389b
原文
第二十五条　在公路、公路用地范围内禁止下列行为：
（一）设置电杆、变压器及其他类似设施；
（二）擅自设置棚屋、摆摊设点、搭建临时设施；
（三）堆放垃圾、建筑材料、堆积物料及其他物品；
（四）打场、晒粮、焚烧物品；
（五）采矿、取土、制坯、积肥、任意引水灌溉、排放污水；
（六）违章利用、侵占、损坏公路、公路用地及公路设施的其他行为。
在公路、公路用地范围内埋设管线，应经县级以上交通运输主管部门批准。
分项禁止 · 「在公路、公路用地范围内禁止下列行为：」
-/
def check_23b4da955db5_25 := review .prohibition 6
theorem rule_23b4da955db5_25 (xs : List Item) :
    check_23b4da955db5_25 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_23b4da955db5_25 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_23b4da955db5_25 (List.replicate 6 .no) = .clear := by decide
example : check_23b4da955db5_25 (List.replicate 6 .unknown) = .pending := by decide
example : check_23b4da955db5_25 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文
第二条　本省行政区域内的养老服务及其监督管理活动，适用本条例。
地域和事项 · 「本省行政区域内的养老服务及其监督管理活动，适用本条例。」
-/
def domain_6c7ad6bbc85f_2 : Domain := ⟨"河南省", "", "的养老服务及其监督管理活动", false⟩
def check_6c7ad6bbc85f_2 := route domain_6c7ad6bbc85f_2
theorem rule_6c7ad6bbc85f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6c7ad6bbc85f_2 p c fact other = .included ↔ territory domain_6c7ad6bbc85f_2 p c ∧
    fact domain_6c7ad6bbc85f_2.subject = .yes ∧ (domain_6c7ad6bbc85f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6c7ad6bbc85f_2 p c fact other
example : check_6c7ad6bbc85f_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_6c7ad6bbc85f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6c7ad6bbc85f_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文
第四十条　港口经营人不得实施下列行为：
（一）出租、出借或者以其他形式非法转让港口经营许可证；
（二）强迫他人接受其提供的港口服务；
（三）违法收取港口经营服务费；
（四）法律、法规禁止的其他行为。
分项禁止 · 「港口经营人不得实施下列行为：」
-/
def check_35f68b6191dd_40 := review .prohibition 4
theorem rule_35f68b6191dd_40 (xs : List Item) :
    check_35f68b6191dd_40 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_35f68b6191dd_40 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_35f68b6191dd_40 (List.replicate 4 .no) = .clear := by decide
example : check_35f68b6191dd_40 (List.replicate 4 .unknown) = .pending := by decide
example : check_35f68b6191dd_40 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文
第四十二条　水路运输经营者不得实施下列行为：
（一）船舶超载运输；
（二）出租、出借水路运输经营许可证件，或者以其他形式非法转让水路运输经营资格；
（三）船舶配员未达到最低标准或者船员不适任；
（四）载运旅客的客船，同时装运危险货物航行；
（五）法律、法规禁止的其他行为。
分项禁止 · 「水路运输经营者不得实施下列行为：」
-/
def check_35f68b6191dd_42 := review .prohibition 5
theorem rule_35f68b6191dd_42 (xs : List Item) :
    check_35f68b6191dd_42 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_35f68b6191dd_42 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_35f68b6191dd_42 (List.replicate 5 .no) = .clear := by decide
example : check_35f68b6191dd_42 (List.replicate 5 .unknown) = .pending := by decide
example : check_35f68b6191dd_42 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文
第四十三条　水路运输辅助业务经营者不得实施下列行为：
（一）以承运人的身份从事水路运输经营活动；
（二）为未依法取得水路运输业务经营许可或者超越许可范围的经营者提供水路运输辅助服务；
（三）未订立书面合同、强行代理或者代办业务；
（四）滥用优势地位，限制委托人选择其他代理或者船舶管理服务提供者；
（五）发布虚假信息招揽业务；
（六）以不正当方式或者不规范行为提供其他水路运输辅助服务，扰乱市场秩序；
（七）法律、法规禁止的其他行为。
分项禁止 · 「水路运输辅助业务经营者不得实施下列行为：」
-/
def check_35f68b6191dd_43 := review .prohibition 7
theorem rule_35f68b6191dd_43 (xs : List Item) :
    check_35f68b6191dd_43 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_35f68b6191dd_43 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_35f68b6191dd_43 (List.replicate 7 .no) = .clear := by decide
example : check_35f68b6191dd_43 (List.replicate 7 .unknown) = .pending := by decide
example : check_35f68b6191dd_43 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《河南省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef818ff756c6
原文
第二条　本条例适用于本省行政区域内农民专业合作社的设立、运行、指导、扶持、服务等活动。
地域和事项 · 「本条例适用于本省行政区域内农民专业合作社的设立、运行、指导、扶持、服务等活动。」
-/
def domain_7d6005b5c16f_2 : Domain := ⟨"河南省", "", "农民专业合作社的设立、运行、指导、扶持、服务等活动", false⟩
def check_7d6005b5c16f_2 := route domain_7d6005b5c16f_2
theorem rule_7d6005b5c16f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7d6005b5c16f_2 p c fact other = .included ↔ territory domain_7d6005b5c16f_2 p c ∧
    fact domain_7d6005b5c16f_2.subject = .yes ∧ (domain_7d6005b5c16f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7d6005b5c16f_2 p c fact other
example : check_7d6005b5c16f_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_7d6005b5c16f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7d6005b5c16f_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840a4e10026
原文
第六条　各级劳动保障行政部门应当有与其工作任务相适应的劳动保障监察工作人员，并履行下列职责：
（一）宣传贯彻劳动和社会保障法律、法规；
（二）监督检查用人单位遵守劳动和社会保障法律、法规的情况；
（三）受理对违反劳动和社会保障法律、法规行为的检举、控告；
（四）依法处理违反劳动和社会保障法律、法规的行为；
（五）法律、法规规定的其他劳动保障监察职责。
分项义务 · 「各级劳动保障行政部门应当有与其工作任务相适应的劳动保障监察工作人员，并履行下列职责：」
-/
def check_693524add130_6 := review .obligation 5
theorem rule_693524add130_6 (xs : List Item) :
    check_693524add130_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_693524add130_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_693524add130_6 (List.replicate 5 .yes) = .clear := by decide
example : check_693524add130_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_693524add130_6 (List.replicate 4 .no) = .wrongCount := by decide

/- 《河南省医学科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919324c1be1af2
原文
第二条　本省行政区域内省医学科学院的体制机制、创新发展、保障促进，与中原医学科学城、生物医药大健康产业的融合发展，以及与各级人民政府、高等院校、科研院所、医疗卫生机构和相关企业的合作，适用本条例。
地域和事项 · 「本省行政区域内省医学科学院的体制机制、创新发展、保障促进，与中原医学科学城、生物医药大健康产业的融合发展，以及与各级人民政府、高等院校、科研院所、医疗卫生机构和相关企业的合作，适用本条例。」
-/
def domain_724feb0f9d73_2 : Domain := ⟨"河南省", "", "省医学科学院的体制机制、创新发展、保障促进，与中原医学科学城、生物医药大健康产业的融合发展，以及与各级人民政府、高等院校、科研院所、医疗卫生机构和相关企业的合作", false⟩
def check_724feb0f9d73_2 := route domain_724feb0f9d73_2
theorem rule_724feb0f9d73_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_724feb0f9d73_2 p c fact other = .included ↔ territory domain_724feb0f9d73_2 p c ∧
    fact domain_724feb0f9d73_2.subject = .yes ∧ (domain_724feb0f9d73_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_724feb0f9d73_2 p c fact other
example : check_724feb0f9d73_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_724feb0f9d73_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_724feb0f9d73_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省医学科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919324c1be1af2
原文
第十一条　理事会应当履行下列职责：
（一）审议省医学科学院章程；
（二）审议省医学科学院中长期发展规划、年度工作计划，听取年度工作报告；
（三）审议省医学科学院的财务预算方案、决算报告；
（四）筹集省医学科学院运行和科研经费；
（五）聘任或者解聘院长；
（六）省医学科学院章程规定的其他职责。
分项义务 · 「理事会应当履行下列职责：」
-/
def check_724feb0f9d73_11 := review .obligation 6
theorem rule_724feb0f9d73_11 (xs : List Item) :
    check_724feb0f9d73_11 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_724feb0f9d73_11 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_724feb0f9d73_11 (List.replicate 6 .yes) = .clear := by decide
example : check_724feb0f9d73_11 (List.replicate 6 .unknown) = .pending := by decide
example : check_724feb0f9d73_11 (List.replicate 5 .no) = .wrongCount := by decide

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文
第十九条　在饮用水水源一级保护区内，除二级保护区禁止的行为以外，还应当禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）停靠与保护水源无关的船舶；
（三）使用化肥；
（四）从事旅游或者其他污染饮用水水体的活动。
已建成的与供水设施和保护水源无关的建设项目，由县级以上人民政府依法拆除或者关闭。
分项禁止 · 「在饮用水水源一级保护区内，除二级保护区禁止的行为以外，还应当禁止下列行为：」
-/
def check_8c4887704ab6_19 := review .prohibition 4
theorem rule_8c4887704ab6_19 (xs : List Item) :
    check_8c4887704ab6_19 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_8c4887704ab6_19 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_8c4887704ab6_19 (List.replicate 4 .no) = .clear := by decide
example : check_8c4887704ab6_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_8c4887704ab6_19 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文
第五十二条　省人民政府对南水北调饮用水水源保护工作负总责。
南水北调饮用水水源保护范围内的设区的市、县（市、区）人民政府应当履行下列职责：
（一）加强对本辖区内饮用水水源保护工作的领导，建立责任制，并督促落实；
（二）按照饮用水水源保护规划，制定实施方案；
（三）按照生态环境保护专项规划，排除水污染事件隐患，做好突发水污染事件的应急处置工作；
（四）其他应当履行的职责。
分项义务 · 「南水北调饮用水水源保护范围内的设区的市、县（市、区）人民政府应当履行下列职责：」
-/
def check_8c4887704ab6_52 := review .obligation 4
theorem rule_8c4887704ab6_52 (xs : List Item) :
    check_8c4887704ab6_52 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_8c4887704ab6_52 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_8c4887704ab6_52 (List.replicate 4 .yes) = .clear := by decide
example : check_8c4887704ab6_52 (List.replicate 4 .unknown) = .pending := by decide
example : check_8c4887704ab6_52 (List.replicate 3 .no) = .wrongCount := by decide

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文
第五十三条　生态环境主管部门应当履行下列职责：
（一）建设南水北调饮用水水源的水质监测信息系统，实时监测水质，开展新污染物监测，定期向社会公开水质监测信息；
（二）依法查处影响南水北调饮用水水源水质的违法行为；
（三）其他应当履行的职责。
省生态环境主管部门应当会同省水行政、应急管理部门，建设南水北调饮用水水源保护范围一体化监测监控系统，优化监测监控网络，完善监测监控设施和水环境质量监测评价体系。
分项义务 · 「生态环境主管部门应当履行下列职责：」
-/
def check_8c4887704ab6_53 := review .obligation 3
theorem rule_8c4887704ab6_53 (xs : List Item) :
    check_8c4887704ab6_53 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_8c4887704ab6_53 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_8c4887704ab6_53 (List.replicate 3 .yes) = .clear := by decide
example : check_8c4887704ab6_53 (List.replicate 3 .unknown) = .pending := by decide
example : check_8c4887704ab6_53 (List.replicate 2 .no) = .wrongCount := by decide

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文
第五十四条　水行政主管部门应当履行下列职责：
（一）制定年度水量调度计划，合理配置水资源；
（二）做好水土流失综合防治；
（三）加强涉水工程建设项目的监督管理；
（四）其他应当履行的职责。
分项义务 · 「水行政主管部门应当履行下列职责：」
-/
def check_8c4887704ab6_54 := review .obligation 4
theorem rule_8c4887704ab6_54 (xs : List Item) :
    check_8c4887704ab6_54 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_8c4887704ab6_54 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_8c4887704ab6_54 (List.replicate 4 .yes) = .clear := by decide
example : check_8c4887704ab6_54 (List.replicate 4 .unknown) = .pending := by decide
example : check_8c4887704ab6_54 (List.replicate 3 .no) = .wrongCount := by decide

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文
第五十五条　省人民政府和南水北调饮用水水源保护范围内设区的市、县（市、区）人民政府其他有关部门应当履行下列职责：
（一）农业农村部门加强对南水北调饮用水水源保护范围内种植业、养殖业的监督管理，指导农民发展绿色农业和科学施用农药、肥料，减少面源污染；
（二）公安机关负责南水北调饮用水水源保护范围内的治安管理、危险品车辆通行管理以及环境污染犯罪案件的查处；
（三）自然资源部门负责南水北调饮用水水源保护范围内土地、矿产资源的使用审批和监督管理，审批事项应当符合饮用水水源保护相关规定；
（四）住房城乡建设部门负责监督南水北调饮用水水源保护范围内的污水、垃圾收集处理设施的建设与运行；
（五）林业部门负责组织实施林业生态保护和修复、石漠化治理，规划建设湿地类自然保护地、水源涵养林、生态廊道等；
（六）交通运输部门负责饮用水水源保护区内的车辆、船舶、码头的管理。
政府其他有关职能部门，应当按照各自职责依法做好饮用水水源保护工作。
分项义务 · 「省人民政府和南水北调饮用水水源保护范围内设区的市、县（市、区）人民政府其他有关部门应当履行下列职责：」
-/
def check_8c4887704ab6_55 := review .obligation 6
theorem rule_8c4887704ab6_55 (xs : List Item) :
    check_8c4887704ab6_55 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_8c4887704ab6_55 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_8c4887704ab6_55 (List.replicate 6 .yes) = .clear := by decide
example : check_8c4887704ab6_55 (List.replicate 6 .unknown) = .pending := by decide
example : check_8c4887704ab6_55 (List.replicate 5 .no) = .wrongCount := by decide

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文
第五十六条　南水北调工程管理单位应当履行下列职责：
（一）负责工程管理范围内的水质保护工作；
（二）配合生态环境主管部门合理布设水质监测点；
（三）负责管理范围内工程设施的保护和管理，建立健全巡查制度，定期进行巡查；
（四）发现管理范围内水质异常，应当在一小时内向生态环境主管部门报告并采取措施；
（五）对管理范围内违反本条例规定的禁止性行为进行劝阻、制止，并及时向有关部门报告，提供必要的证据资料；
（六）做好南水北调饮用水水源保护法律、法规的宣传教育；
（七）其他应当履行的职责。
分项义务 · 「南水北调工程管理单位应当履行下列职责：」
-/
def check_8c4887704ab6_56 := review .obligation 7
theorem rule_8c4887704ab6_56 (xs : List Item) :
    check_8c4887704ab6_56 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_8c4887704ab6_56 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_8c4887704ab6_56 (List.replicate 7 .yes) = .clear := by decide
example : check_8c4887704ab6_56 (List.replicate 7 .unknown) = .pending := by decide
example : check_8c4887704ab6_56 (List.replicate 6 .no) = .wrongCount := by decide

/- 《河南省历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850cf2e108e
原文
第二条　本条例适用于本省行政区域内历史文化名城的保护、规划、建设、管理。
地域和事项 · 「本条例适用于本省行政区域内历史文化名城的保护、规划、建设、管理。」
-/
def domain_053fc9e6f8cb_2 : Domain := ⟨"河南省", "", "历史文化名城的保护、规划、建设、管理", false⟩
def check_053fc9e6f8cb_2 := route domain_053fc9e6f8cb_2
theorem rule_053fc9e6f8cb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_053fc9e6f8cb_2 p c fact other = .included ↔ territory domain_053fc9e6f8cb_2 p c ∧
    fact domain_053fc9e6f8cb_2.subject = .yes ∧ (domain_053fc9e6f8cb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_053fc9e6f8cb_2 p c fact other
example : check_053fc9e6f8cb_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_053fc9e6f8cb_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_053fc9e6f8cb_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14276acf65a73
原文
第二条　本省行政区域内发展规划以及细化落实发展规划的专项规划、区域规划的编制、审查和批准、实施及其监督等工作，适用本条例。
本条例所称发展规划，是指国民经济和社会发展五年规划纲要，包括根据需要提出的远景目标。
地域和事项 · 「本省行政区域内发展规划以及细化落实发展规划的专项规划、区域规划的编制、审查和批准、实施及其监督等工作，适用本条例。」
-/
def domain_d8803f276de1_2 : Domain := ⟨"河南省", "", "发展规划以及细化落实发展规划的专项规划、区域规划的编制、审查和批准、实施及其监督等工作", false⟩
def check_d8803f276de1_2 := route domain_d8803f276de1_2
theorem rule_d8803f276de1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d8803f276de1_2 p c fact other = .included ↔ territory domain_d8803f276de1_2 p c ∧
    fact domain_d8803f276de1_2.subject = .yes ∧ (domain_d8803f276de1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d8803f276de1_2 p c fact other
example : check_d8803f276de1_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_d8803f276de1_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d8803f276de1_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb3a6b0b8d
原文
第八条　司法鉴定工作委员会履行下列职责：
（一）指导本行政区域内的司法鉴定工作；
（二）协调本行政区域内重大、复杂、疑难、争议等司法鉴定事项；
（三）对本行政区域内的司法鉴定活动进行监督。
分项义务 · 「司法鉴定工作委员会履行下列职责：」
-/
def check_d3a4547c00b5_8 := review .obligation 3
theorem rule_d3a4547c00b5_8 (xs : List Item) :
    check_d3a4547c00b5_8 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_d3a4547c00b5_8 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_d3a4547c00b5_8 (List.replicate 3 .yes) = .clear := by decide
example : check_d3a4547c00b5_8 (List.replicate 3 .unknown) = .pending := by decide
example : check_d3a4547c00b5_8 (List.replicate 2 .no) = .wrongCount := by decide

/- 《河南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb3a6b0b8d
原文
第二十六条　有下列情形之一的，司法鉴定机构可以终止鉴定：
（一）在鉴定过程中发现自身难以解决的技术性问题；
（二）确需补充鉴定材料而无法补充的；
（三）委托人要求终止鉴定的。
司法鉴定机构决定终止鉴定的，应当向鉴定委托人书面说明理由。
列举情形之一 · 「有下列情形之一的，司法鉴定机构可以终止鉴定：」
-/
def check_d3a4547c00b5_26 := review .alternative 3
theorem rule_d3a4547c00b5_26 (xs : List Item) :
    check_d3a4547c00b5_26 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_d3a4547c00b5_26 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_d3a4547c00b5_26 (List.replicate 3 .no) = .clear := by decide
example : check_d3a4547c00b5_26 (List.replicate 3 .unknown) = .pending := by decide
example : check_d3a4547c00b5_26 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文
第二条　在本省行政区域内从事土壤污染防治及相关活动，适用本条例。
本条例所称土壤污染，是指因人为因素导致某种物质进入陆地表层土壤，引起土壤化学、物理、生物等方面特性的改变，影响土壤功能和有效利用，危害公众健康或者破坏生态环境的现象。
地域和事项 · 「在本省行政区域内从事土壤污染防治及相关活动，适用本条例。」
-/
def domain_e299141fd178_2 : Domain := ⟨"河南省", "", "从事土壤污染防治及相关活动", false⟩
def check_e299141fd178_2 := route domain_e299141fd178_2
theorem rule_e299141fd178_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e299141fd178_2 p c fact other = .included ↔ territory domain_e299141fd178_2 p c ∧
    fact domain_e299141fd178_2.subject = .yes ∧ (domain_e299141fd178_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e299141fd178_2 p c fact other
example : check_e299141fd178_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_e299141fd178_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e299141fd178_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文
第五十九条　有下列情形之一的，省人民政府生态环境主管部门应当会同有关部门约谈县级以上人民政府以及有关部门主要负责人，要求其采取措施限期整改：
（一）造成土壤环境质量恶化的；
（二）防治工作不力，未完成土壤环境质量改善目标的；
（三）土壤污染问题突出，公众反映强烈的；
（四）其他依法应当约谈的情形。
约谈以及整改情况应当向社会公开。
列举情形之一 · 「有下列情形之一的，省人民政府生态环境主管部门应当会同有关部门约谈县级以上人民政府以及有关部门主要负责人，要求其采取措施限期整改：」
-/
def check_e299141fd178_59 := review .alternative 4
theorem rule_e299141fd178_59 (xs : List Item) :
    check_e299141fd178_59 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_e299141fd178_59 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_e299141fd178_59 (List.replicate 4 .no) = .clear := by decide
example : check_e299141fd178_59 (List.replicate 4 .unknown) = .pending := by decide
example : check_e299141fd178_59 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《河南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0d29aa0e8d
原文
第二条　在本省行政区域内从事地质环境调查评价与监测，矿山地质环境保护、恢复治理、生态修复，地质灾害防治，地质遗迹保护以及影响地质环境的开发建设等活动，适用本条例。
本条例所称地质环境，是指人类赖以生存和发展的岩体、土体、矿藏、地下水等地质要素和地质作用的总和。
本条例所称地质灾害，包括自然因素或者人为活动引发的危害人民生命和财产安全的山体崩塌、滑坡、泥石流、地面塌陷、地裂缝、地面沉降等与地质作用有关的灾害。
本条例所称地质遗迹，是指在地球演化的地质历史时期，由于各种内外动力地质作用，形成、发展并遗留下来的珍贵的、不可再生的地质自然遗产。
本条例所称地质环境化学污染，是指在矿产资源勘查、开采等活动中，所造成有毒有害物质释放扩散给地质环境造成的污染。
地域和事项 · 「在本省行政区域内从事地质环境调查评价与监测，矿山地质环境保护、恢复治理、生态修复，地质灾害防治，地质遗迹保护以及影响地质环境的开发建设等活动，适用本条例。」
-/
def domain_c9dd69faef50_2 : Domain := ⟨"河南省", "", "从事地质环境调查评价与监测，矿山地质环境保护、恢复治理、生态修复，地质灾害防治，地质遗迹保护以及影响地质环境的开发建设等活动", false⟩
def check_c9dd69faef50_2 := route domain_c9dd69faef50_2
theorem rule_c9dd69faef50_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c9dd69faef50_2 p c fact other = .included ↔ territory domain_c9dd69faef50_2 p c ∧
    fact domain_c9dd69faef50_2.subject = .yes ∧ (domain_c9dd69faef50_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c9dd69faef50_2 p c fact other
example : check_c9dd69faef50_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_c9dd69faef50_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c9dd69faef50_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd71cf06c9e
原文
第二十五条　商品房预售实行预售许可证制度。房地产开发企业预售商品房，应当符合下列条件：
（一）具有房地产开发企业资质证书；
（二）已交付全部土地使用权出让金，取得土地使用权证书；
（三）持有建设工程规划许可证和施工许可证；
（四）按照提供的预售商品房计算，投入开发建设的资金达到工程建设总投资的百分之二十五以上，并已确定施工进度和竣工交付日期；
（五）法律、法规规定的其他条件。
房地产开发企业应当持上述条件所要求的证明材料，到省辖市、县（市）住房城乡建设主管部门申领商品房预售许可证。省辖市、县（市）住房城乡建设主管部门应当对已核发商品房预售许可证的项目进展情况进行跟踪监督，发现问题时，应当责令预售人限期改正。
未取得商品房预售许可证，不得有任何预售行为，不得向预购人收取任何预订性质的费用。
分项义务 · 「房地产开发企业预售商品房，应当符合下列条件：」
-/
def check_05959a896a9e_25 := review .obligation 5
theorem rule_05959a896a9e_25 (xs : List Item) :
    check_05959a896a9e_25 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_05959a896a9e_25 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_05959a896a9e_25 (List.replicate 5 .yes) = .clear := by decide
example : check_05959a896a9e_25 (List.replicate 5 .unknown) = .pending := by decide
example : check_05959a896a9e_25 (List.replicate 4 .no) = .wrongCount := by decide

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文
第二条　本省行政区域内城镇国有土地使用权（以下简称土地使用权）的出让、转让、出租、抵押、终止，均适用本规定。
地域和事项 · 「本省行政区域内城镇国有土地使用权（以下简称土地使用权）的出让、转让、出租、抵押、终止，均适用本规定。」
-/
def domain_169e13b00238_2 : Domain := ⟨"河南省", "", "城镇国有土地使用权（以下简称土地使用权）的出让、转让、出租、抵押、终止", false⟩
def check_169e13b00238_2 := route domain_169e13b00238_2
theorem rule_169e13b00238_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_169e13b00238_2 p c fact other = .included ↔ territory domain_169e13b00238_2 p c ∧
    fact domain_169e13b00238_2.subject = .yes ∧ (domain_169e13b00238_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_169e13b00238_2 p c fact other
example : check_169e13b00238_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_169e13b00238_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_169e13b00238_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文
第十五条　向城镇排水设施排放污水的工业、建筑、餐饮、医疗等企业事业单位、个体工商户（以下称排水户），应当按照有关规定向城镇排水与污水处理主管部门申请领取污水排入排水管网许可证（以下简称排水许可证）。
有下列情形之一的，由相关单位申请领取排水许可证：
（一）通过居住区的自用排水设施向城镇排水设施排放污水的，由居住区开发企业申请领取；
（二）商业综合体、公共建筑等集中管理的建筑或者单位内有多个排水户的，可以由产权人、经营管理单位或者物业服务人统一申请领取；
（三）建设工程因施工作业需要向公共排水设施排水的，由建设单位申请领取。
市、县级人民政府城镇排水与污水处理主管部门应当按照国家有关规定向申请人核发排水许可证。
列举情形之一 · 「有下列情形之一的，由相关单位申请领取排水许可证：」
-/
def check_3cca5c803ff5_15 := review .alternative 3
theorem rule_3cca5c803ff5_15 (xs : List Item) :
    check_3cca5c803ff5_15 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_3cca5c803ff5_15 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_3cca5c803ff5_15 (List.replicate 3 .no) = .clear := by decide
example : check_3cca5c803ff5_15 (List.replicate 3 .unknown) = .pending := by decide
example : check_3cca5c803ff5_15 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文
第四十三条　任何单位和个人不得从事下列行为：
（一）将再生水与供水管网连接；
（二）擅自改动、操作公共再生水利用设施；
（三）擅自改变再生水用水性质和用途，或者擅自向其他单位或者个人转供再生水；
（四）未经再生水运营单位同意，在公共再生水管网上直接取水，或者绕过计量装置直接取水。
分项禁止 · 「任何单位和个人不得从事下列行为：」
-/
def check_3cca5c803ff5_43 := review .prohibition 4
theorem rule_3cca5c803ff5_43 (xs : List Item) :
    check_3cca5c803ff5_43 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_3cca5c803ff5_43 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_3cca5c803ff5_43 (List.replicate 4 .no) = .clear := by decide
example : check_3cca5c803ff5_43 (List.replicate 4 .unknown) = .pending := by decide
example : check_3cca5c803ff5_43 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《河南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a843579fe
原文
第三条　本条例适用于本省行政区域内基本农田保护区的划定、保护和监督管理工作。
地域和事项 · 「本条例适用于本省行政区域内基本农田保护区的划定、保护和监督管理工作。」
-/
def domain_f35c2731f1ab_3 : Domain := ⟨"河南省", "", "基本农田保护区的划定、保护和监督管理工作", false⟩
def check_f35c2731f1ab_3 := route domain_f35c2731f1ab_3
theorem rule_f35c2731f1ab_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f35c2731f1ab_3 p c fact other = .included ↔ territory domain_f35c2731f1ab_3 p c ∧
    fact domain_f35c2731f1ab_3.subject = .yes ∧ (domain_f35c2731f1ab_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_f35c2731f1ab_3 p c fact other
example : check_f35c2731f1ab_3 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_f35c2731f1ab_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f35c2731f1ab_3 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省基本医疗卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5b386f711a3
原文
第二条　本省行政区域内医疗卫生与健康促进及其监督管理活动，适用本条例。
地域和事项 · 「本省行政区域内医疗卫生与健康促进及其监督管理活动，适用本条例。」
-/
def domain_d03b0556b916_2 : Domain := ⟨"河南省", "", "医疗卫生与健康促进及其监督管理活动", false⟩
def check_d03b0556b916_2 := route domain_d03b0556b916_2
theorem rule_d03b0556b916_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d03b0556b916_2 p c fact other = .included ↔ territory domain_d03b0556b916_2 p c ∧
    fact domain_d03b0556b916_2.subject = .yes ∧ (domain_d03b0556b916_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d03b0556b916_2 p c fact other
example : check_d03b0556b916_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_d03b0556b916_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d03b0556b916_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文
第二条　本条例适用于本省行政区域内的大气污染防治及其监督管理。
地域和事项 · 「本条例适用于本省行政区域内的大气污染防治及其监督管理。」
-/
def domain_770015c23e98_2 : Domain := ⟨"河南省", "", "的大气污染防治及其监督管理", false⟩
def check_770015c23e98_2 := route domain_770015c23e98_2
theorem rule_770015c23e98_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_770015c23e98_2 p c fact other = .included ↔ territory domain_770015c23e98_2 p c ∧
    fact domain_770015c23e98_2.subject = .yes ∧ (domain_770015c23e98_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_770015c23e98_2 p c fact other
example : check_770015c23e98_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_770015c23e98_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_770015c23e98_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文
第四十七条　房屋建筑、拆迁改造、市政基础设施施工、城市规划区内水利工程施工和道路建设工程施工及园林绿化施工等可能产生扬尘污染活动的施工现场，应当采取下列措施：
（一）建设项目开工前，在施工现场周边设置硬质围挡并进行维护；暂未开工的建设用地，对裸露地面进行覆盖；超过三个月未开工的，应当采取绿化、铺装或者遮盖等防尘措施；
（二）在施工现场出入口公示施工现场负责人、环保监督员、扬尘污染控制措施、举报电话等信息；
（三）在施工现场出口处设置车辆冲洗设施并配套设置排水、泥浆沉淀设施，施工车辆不得带泥上路行驶，施工现场道路以及出口周边的道路不得存留建筑垃圾和泥土；
（四）施工现场出入口、主要道路、加工区等采取硬化处理措施，确因生态和耕种等原因不能硬化的，应当采取其他有效措施进行抑尘；
（五）对在施工工地内堆放的水泥、灰土、砂石等易产生扬尘污染的物料，以及工地堆存的建筑垃圾、工程渣土、建筑土方，应当采取遮盖、密闭或者其他抑尘措施；
（六）规模以上施工工地应当安装在线监测和视频监控，并与当地行业主管部门联网；
（七）其他应当采取的措施。
分项义务 · 「房屋建筑、拆迁改造、市政基础设施施工、城市规划区内水利工程施工和道路建设工程施工及园林绿化施工等可能产生扬尘污染活动的施工现场，应当采取下列措施：」
-/
def check_770015c23e98_47 := review .obligation 7
theorem rule_770015c23e98_47 (xs : List Item) :
    check_770015c23e98_47 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_770015c23e98_47 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_770015c23e98_47 (List.replicate 7 .yes) = .clear := by decide
example : check_770015c23e98_47 (List.replicate 7 .unknown) = .pending := by decide
example : check_770015c23e98_47 (List.replicate 6 .no) = .wrongCount := by decide

/- 《河南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944e3471db145f
原文
第二十七条　失业人员在领取失业保险金期间有下列情形之一，停止领取失业保险金，并同时停止享受其他失业保险待遇：
（一）重新就业的；
（二）应征服兵役的；
（三）移居境外的；
（四）享受基本养老保险待遇的；
（五）无正当理由，拒不接受当地人民政府指定部门或者机构介绍的适当工作或者提供的培训的。
失业人员在领取失业保险金期间被判刑收监执行的，中断领取失业保险金，其失业保险金领取期限中断计算。中断情形消除后，失业人员可以继续申领失业保险金。
列举情形之一 · 「失业人员在领取失业保险金期间有下列情形之一，停止领取失业保险金，并同时停止享受其他失业保险待遇：」
-/
def check_7cb307de9bd4_27 := review .alternative 5
theorem rule_7cb307de9bd4_27 (xs : List Item) :
    check_7cb307de9bd4_27 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_7cb307de9bd4_27 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_7cb307de9bd4_27 (List.replicate 5 .no) = .clear := by decide
example : check_7cb307de9bd4_27 (List.replicate 5 .unknown) = .pending := by decide
example : check_7cb307de9bd4_27 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《河南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944e3471db145f
原文
第二十九条　人力资源社会保障部门管理失业保险工作，履行下列职责：
（一）贯彻实施有关失业保险的法律、法规和政策；
（二）制定失业保险工作发展规划；
（三）指导失业保险经办工作；
（四）对失业保险基金的使用和管理依法进行监督检查；
（五）国家和本省规定的其他职责。
分项义务 · 「人力资源社会保障部门管理失业保险工作，履行下列职责：」
-/
def check_7cb307de9bd4_29 := review .obligation 5
theorem rule_7cb307de9bd4_29 (xs : List Item) :
    check_7cb307de9bd4_29 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_7cb307de9bd4_29 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_7cb307de9bd4_29 (List.replicate 5 .yes) = .clear := by decide
example : check_7cb307de9bd4_29 (List.replicate 5 .unknown) = .pending := by decide
example : check_7cb307de9bd4_29 (List.replicate 4 .no) = .wrongCount := by decide

/- 《河南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944e3471db145f
原文
第三十条　社会保险经办机构具体承办失业保险工作，履行下列职责：
（一）负责办理失业保险登记；
（二）按照规定负责失业保险基金的管理；
（三）按照规定核定、发放失业保险金，落实其他失业保险待遇；
（四）拨付职业培训、职业介绍补贴费用及与失业保险有关的其他费用；
（五）开展失业保险调查、统计、核查等工作；
（六）开展失业保险宣传工作，为失业人员提供免费咨询服务；
（七）国家和本省规定的其他职责。
分项义务 · 「社会保险经办机构具体承办失业保险工作，履行下列职责：」
-/
def check_7cb307de9bd4_30 := review .obligation 7
theorem rule_7cb307de9bd4_30 (xs : List Item) :
    check_7cb307de9bd4_30 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_7cb307de9bd4_30 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_7cb307de9bd4_30 (List.replicate 7 .yes) = .clear := by decide
example : check_7cb307de9bd4_30 (List.replicate 7 .unknown) = .pending := by decide
example : check_7cb307de9bd4_30 (List.replicate 6 .no) = .wrongCount := by decide

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文
第十三条　生产经营单位的主要负责人是本单位安全生产工作的第一责任人，应当履行下列职责：
（一）建立、健全并组织落实本单位全员安全生产责任制；
（二）组织制定并实施本单位安全生产规章制度和操作规程；
（三）组织开展本单位安全生产标准化建设；
（四）组织制定并实施本单位年度安全生产教育和培训计划；
（五）落实本单位安全生产条件所必需的资金投入和安全生产费用的提取使用；
（六）督促检查本单位安全生产工作，组织开展安全生产风险分级管控和事故隐患排查治理；
（七）及时、如实报告生产安全事故，配合生产安全事故调查；
（八）组织制定并实施本单位的生产安全事故应急救援预案；
（九）负责将重大隐患治理情况向负有安全生产监督管理职责的部门和企业职工代表大会报告；
（十）法律、法规规定的其他安全生产责任。
生产经营单位其他负责人对职责范围内的安全生产工作负责。
分项义务 · 「生产经营单位的主要负责人是本单位安全生产工作的第一责任人，应当履行下列职责：」
-/
def check_7112b0c8b543_13 := review .obligation 10
theorem rule_7112b0c8b543_13 (xs : List Item) :
    check_7112b0c8b543_13 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_7112b0c8b543_13 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_7112b0c8b543_13 (List.replicate 10 .yes) = .clear := by decide
example : check_7112b0c8b543_13 (List.replicate 10 .unknown) = .pending := by decide
example : check_7112b0c8b543_13 (List.replicate 9 .no) = .wrongCount := by decide

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文
第十五条　生产经营单位的安全生产管理机构及其安全生产管理人员应当履行下列职责：
（一）贯彻执行安全生产法律、法规和有关国家标准、行业标准，为本单位安全生产决策提出意见和建议；
（二）组织或者参与拟定年度安全生产工作计划；
（三）组织或者参与拟订本单位安全生产规章制度、操作规程和生产安全事故应急救援预案；
（四）检查本单位安全生产状况，开展危险源辨识、评估和安全生产风险分级管控，及时排查生产安全事故隐患，提出改进安全生产管理的建议，督促落实本单位安全生产整改措施和重大危险源的安全管理措施；
（五）组织或者参与实施本单位安全生产标准化建设；
（六）组织或者参与本单位安全生产教育和培训，如实记录安全生产教育和培训情况；
（七）组织或者参与本单位新建、改建、扩建工程项目安全设施的审查；
（八）组织或者参与本单位应急救援预案演练；
（九）协助调查和处理生产安全事故，对事故进行统计、分析，落实防范措施；
（十）具体负责安全生产考核，提出奖惩意见；
（十一）制止和纠正违章指挥、强令冒险作业、违反操作规程的行为。
分项义务 · 「生产经营单位的安全生产管理机构及其安全生产管理人员应当履行下列职责：」
-/
def check_7112b0c8b543_15 := review .obligation 11
theorem rule_7112b0c8b543_15 (xs : List Item) :
    check_7112b0c8b543_15 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_7112b0c8b543_15 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_7112b0c8b543_15 (List.replicate 11 .yes) = .clear := by decide
example : check_7112b0c8b543_15 (List.replicate 11 .unknown) = .pending := by decide
example : check_7112b0c8b543_15 (List.replicate 10 .no) = .wrongCount := by decide

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文
第二十八条　生产经营单位应当将进入本单位工作场所的相关方和外来人员纳入本单位统一协调和管理，并履行下列职责：
（一）建立健全并落实相关方和外来人员的安全生产责任制、规章制度和安全措施，组织相关方和外来人员参与应急演练；
（二）建立相关方和外来人员名录和安全生产管理档案；
（三）督促检查相关方和外来人员的安全生产工作，及时排查并消除事故隐患；
（四）审查相关方特种作业人员资格和制定的施工方案、安全措施；
（五）对外来人员进行入厂安全教育培训并保存记录。
分项义务 · 「生产经营单位应当将进入本单位工作场所的相关方和外来人员纳入本单位统一协调和管理，并履行下列职责：」
-/
def check_7112b0c8b543_28 := review .obligation 5
theorem rule_7112b0c8b543_28 (xs : List Item) :
    check_7112b0c8b543_28 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_7112b0c8b543_28 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_7112b0c8b543_28 (List.replicate 5 .yes) = .clear := by decide
example : check_7112b0c8b543_28 (List.replicate 5 .unknown) = .pending := by decide
example : check_7112b0c8b543_28 (List.replicate 4 .no) = .wrongCount := by decide

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文
第四十一条　县级以上人民政府应急管理部门履行下列职责：
（一）依法行使安全生产综合管理职权，负责指导协调、监督检查、巡查考核本级政府有关部门和下级政府安全生产工作，督促指导全员安全生产责任落实；
（二）编制安全生产规划，拟定有关政策规定，制定相关规程标准并监督实施；
（三）监督指导和组织协调安全生产行政执法工作，按照分类分级监督管理的要求，制定安全生产年度执法计划并进行监督检查，发现事故隐患，及时处理；
（四）依法组织、指导或者参与生产安全事故调查处理，监督事故查处和责任追究落实情况，综合管理安全生产统计分析工作；
（五）对职责范围内行业、领域的安全生产工作实施监督管理；
（六）法律、法规规定的其他职责。
分项义务 · 「县级以上人民政府应急管理部门履行下列职责：」
-/
def check_7112b0c8b543_41 := review .obligation 6
theorem rule_7112b0c8b543_41 (xs : List Item) :
    check_7112b0c8b543_41 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_7112b0c8b543_41 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_7112b0c8b543_41 (List.replicate 6 .yes) = .clear := by decide
example : check_7112b0c8b543_41 (List.replicate 6 .unknown) = .pending := by decide
example : check_7112b0c8b543_41 (List.replicate 5 .no) = .wrongCount := by decide

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文
第四十二条　县级以上人民政府负有安全生产监督管理职责的部门应当依法对本行业、本领域安全生产风险进行研判，对生产经营单位执行有关安全生产法律、法规和国家标准、行业标准或者地方标准的情况进行监督管理，并履行下列职责：
（一）建立安全生产监督管理责任制；
（二）对生产经营单位有关安全生产责任制、安全生产风险分级管控和事故隐患排查治理以及重大危险源辨识、评估、监控等制度的建立落实情况进行指导和监督检查；
（三）对生产经营单位的安全生产情况组织检查，对监督检查中发现的生产安全事故隐患责令整改，根据检查情况分析安全生产形势，制定并落实有针对性的监督管理措施；
（四）建立健全重大事故隐患治理督办制度，督促生产经营单位及时消除重大事故隐患；
（五）按照规定报告事故情况，依法组织或者参与由本级人民政府负责的事故调查处理，协助做好事故善后工作，落实事故处理的有关决定；
（六）法律、法规规定的其他安全生产监督管理职责。
负有安全生产监督管理职责的部门应当互通情况，在监督检查中发现事故隐患需要由其他有关部门处理的，应当及时移送其他有关部门并形成记录备查，接受移送的部门应当及时进行处理并反馈结果。
分项义务 · 「县级以上人民政府负有安全生产监督管理职责的部门应当依法对本行业、本领域安全生产风险进行研判，对生产经营单位执行有关安全生产法律、法规和国家标准、行业标准或者地方标准的情况进行监督管理，并履行下列职责：」
-/
def check_7112b0c8b543_42 := review .obligation 6
theorem rule_7112b0c8b543_42 (xs : List Item) :
    check_7112b0c8b543_42 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_7112b0c8b543_42 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_7112b0c8b543_42 (List.replicate 6 .yes) = .clear := by decide
example : check_7112b0c8b543_42 (List.replicate 6 .unknown) = .pending := by decide
example : check_7112b0c8b543_42 (List.replicate 5 .no) = .wrongCount := by decide

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文
第二条　本条例适用于本省行政区域内的宗教事务及其管理活动。
地域和事项 · 「本条例适用于本省行政区域内的宗教事务及其管理活动。」
-/
def domain_8ac7202f8442_2 : Domain := ⟨"河南省", "", "的宗教事务及其管理活动", false⟩
def check_8ac7202f8442_2 := route domain_8ac7202f8442_2
theorem rule_8ac7202f8442_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8ac7202f8442_2 p c fact other = .included ↔ territory domain_8ac7202f8442_2 p c ∧
    fact domain_8ac7202f8442_2.subject = .yes ∧ (domain_8ac7202f8442_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8ac7202f8442_2 p c fact other
example : check_8ac7202f8442_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_8ac7202f8442_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8ac7202f8442_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文
第三十六条　宗教教职人员有下列情形之一的，原认定该宗教教职人员资格的宗教团体应当到原备案部门办理注销备案手续，收回其宗教教职人员证书，并予以公告：
（一）在宗教教务活动中，违反法律、法规、规章，被取消宗教教职人员资格的；
（二）宗教团体依照本宗教的有关规定，解除宗教教职人员资格的；
（三）本人放弃或者因其他原因丧失宗教教职人员资格的。
宗教教职人员在宗教教务活动中违反法律、法规、规章，情节严重的，除依法追究其法律责任外，由人民政府宗教事务部门建议原认定该宗教教职人员的宗教团体取消其宗教教职人员资格，并办理注销备案手续。
列举情形之一 · 「宗教教职人员有下列情形之一的，原认定该宗教教职人员资格的宗教团体应当到原备案部门办理注销备案手续，收回其宗教教职人员证书，并予以公告：」
-/
def check_8ac7202f8442_36 := review .alternative 3
theorem rule_8ac7202f8442_36 (xs : List Item) :
    check_8ac7202f8442_36 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_8ac7202f8442_36 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_8ac7202f8442_36 (List.replicate 3 .no) = .clear := by decide
example : check_8ac7202f8442_36 (List.replicate 3 .unknown) = .pending := by decide
example : check_8ac7202f8442_36 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文
第四十三条　申请举行大型宗教活动，应当提交下列材料：
（一）申请书，内容包括活动的目的、内容、地点、起止时间、责任人、参加人数、参加人员的地域构成；
（二）安全工作方案，包括安全工作组织系统、安全工作人员数量和岗位职责，场所建筑、设施的消防安全措施，车辆停放、疏导措施，现场秩序维护、人员疏导措施，食品卫生安全措施，突发事件和意外事故应急措施；
（三）符合宗教教义和宗教传统习惯的说明；
（四）按照国家规定应当经有关部门事先批准的，应当提供有关部门的批准文件；
（五）拟使用宗教活动场所以外场所的，提交场所提供方同意使用的证明。
分项义务 · 「申请举行大型宗教活动，应当提交下列材料：」
-/
def check_8ac7202f8442_43 := review .obligation 5
theorem rule_8ac7202f8442_43 (xs : List Item) :
    check_8ac7202f8442_43 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_8ac7202f8442_43 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_8ac7202f8442_43 (List.replicate 5 .yes) = .clear := by decide
example : check_8ac7202f8442_43 (List.replicate 5 .unknown) = .pending := by decide
example : check_8ac7202f8442_43 (List.replicate 4 .no) = .wrongCount := by decide

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文
第五十五条　宗教团体、宗教院校、宗教活动场所申请接受境外组织和个人捐赠，应当提交下列材料：
（一）申请书，内容包括捐赠金额、捐赠目的；
（二）捐赠组织或者个人的相关信息材料；
（三）捐赠使用计划。
分项义务 · 「宗教团体、宗教院校、宗教活动场所申请接受境外组织和个人捐赠，应当提交下列材料：」
-/
def check_8ac7202f8442_55 := review .obligation 3
theorem rule_8ac7202f8442_55 (xs : List Item) :
    check_8ac7202f8442_55 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_8ac7202f8442_55 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_8ac7202f8442_55 (List.replicate 3 .yes) = .clear := by decide
example : check_8ac7202f8442_55 (List.replicate 3 .unknown) = .pending := by decide
example : check_8ac7202f8442_55 (List.replicate 2 .no) = .wrongCount := by decide

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文
第十一条　选举委员会履行下列职责：
（一）制定选举工作方案，检查、指导选举工作，培训选举工作人员；
（二）划分选举本级人民代表大会代表的选区，分配各选区应选代表的名额；
（三）进行选民登记，审查选民资格，公布选民名单，印发选民证、选票、委托书和其他有关选举资料；受理对于选民名单不同意见的申诉，并作出决定；
（四）了解核实并组织介绍代表候选人的情况，根据较多数选民的意见，确定和公布正式代表候选人名单；
（五）确定选举日期；
（六）主持投票选举；
（七）确定选举结果是否有效，公布当选代表名单；
（八）选举工作结束后，做好文书、资料的整理归档，并向不设区的市、市辖区、县人民代表大会常务委员会报告选举工作情况；
（九）法律、法规规定的其他职责。
选举委员会应当及时公布选举信息。
分项义务 · 「选举委员会履行下列职责：」
-/
def check_e172c3ca7463_11 := review .obligation 9
theorem rule_e172c3ca7463_11 (xs : List Item) :
    check_e172c3ca7463_11 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_e172c3ca7463_11 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_e172c3ca7463_11 (List.replicate 9 .yes) = .clear := by decide
example : check_e172c3ca7463_11 (List.replicate 9 .unknown) = .pending := by decide
example : check_e172c3ca7463_11 (List.replicate 8 .no) = .wrongCount := by decide

/- 《河南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e5cfc7dd8
原文
第三条　农业技术推广应当遵循下列原则：
（一）有利于农业的发展；
（二）尊重农业劳动者的意愿；
（三）因地制宜，经过试验、示范；
（四）国家、农村集体经济组织扶持；
（五）实行科研单位、有关学校、推广机构与群众性科技组织、科技人员、农业劳动者相结合；
（六）讲求农业生产的经济效益、社会效益和生态效益。
分项义务 · 「农业技术推广应当遵循下列原则：」
-/
def check_961dcc051eac_3 := review .obligation 6
theorem rule_961dcc051eac_3 (xs : List Item) :
    check_961dcc051eac_3 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_961dcc051eac_3 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_961dcc051eac_3 (List.replicate 6 .yes) = .clear := by decide
example : check_961dcc051eac_3 (List.replicate 6 .unknown) = .pending := by decide
example : check_961dcc051eac_3 (List.replicate 5 .no) = .wrongCount := by decide

/- 《河南省实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c677450740
原文
第二十七条　农产品批发市场、商场(超市)、专卖店、配送中心、仓储企业应当履行下列责任：
（一）建立农产品质量安全责任制度和经营档案，配备专职或者兼职质量安全管理人员；
（二）与经营者签订农产品质量安全协议，明确质量安全责任；
（三）查验进场销售的农产品检验、检疫合格证明和产品标识；
（四）对场地及使用器械定期消毒，保持经营场所清洁卫生；
（五）发现市场内经营不符合质量安全标准的农产品，应当停止销售，并向当地农产品质量安全监督管理部门、工商部门报告。
农贸市场应当加强对进场的农产品质量安全管理，保持经营场所环境卫生，发现市场内销售不符合农产品质量安全标准的农产品，应当及时报告有关部门。
农产品摊贩销售的农产品应当符合农产品质量安全标准，对不符合农产品质量安全标准的农产品停止销售，并进行无害化处理。
分项义务 · 「农产品批发市场、商场(超市)、专卖店、配送中心、仓储企业应当履行下列责任：」
-/
def check_b94ffa642ef2_27 := review .obligation 5
theorem rule_b94ffa642ef2_27 (xs : List Item) :
    check_b94ffa642ef2_27 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b94ffa642ef2_27 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b94ffa642ef2_27 (List.replicate 5 .yes) = .clear := by decide
example : check_b94ffa642ef2_27 (List.replicate 5 .unknown) = .pending := by decide
example : check_b94ffa642ef2_27 (List.replicate 4 .no) = .wrongCount := by decide

/- 《河南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5091be56a5d
原文
第二条　本省行政区域内开展反恐怖主义工作，适用本办法。
地域和事项 · 「本省行政区域内开展反恐怖主义工作，适用本办法。」
-/
def domain_0534e4eb8b9b_2 : Domain := ⟨"河南省", "", "开展反恐怖主义工作", false⟩
def check_0534e4eb8b9b_2 := route domain_0534e4eb8b9b_2
theorem rule_0534e4eb8b9b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0534e4eb8b9b_2 p c fact other = .included ↔ territory domain_0534e4eb8b9b_2 p c ∧
    fact domain_0534e4eb8b9b_2.subject = .yes ∧ (domain_0534e4eb8b9b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0534e4eb8b9b_2 p c fact other
example : check_0534e4eb8b9b_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_0534e4eb8b9b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0534e4eb8b9b_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5091be56a5d
原文
第十一条　公安机关履行反恐怖主义工作领导机构成员单位职责的同时，还履行下列工作职责：
（一）指导和督促有关部门做好反恐怖主义安全防范工作，会同有关部门指导和督促重点目标的管理单位落实反恐怖主义安全防范措施；
（二）开展日常巡逻防控，加强对重点目标的巡逻、检查；
（三）开展反恐怖主义情报信息的搜集、分析、研判，通报、预警恐怖事件风险；
（四）预防、制止恐怖主义违法犯罪活动，开展涉嫌恐怖活动调查、恐怖事件立案侦查；
（五）开展恐怖事件的应对处置；
（六）依法应当履行的其他职责。
分项义务 · 「公安机关履行反恐怖主义工作领导机构成员单位职责的同时，还履行下列工作职责：」
-/
def check_0534e4eb8b9b_11 := review .obligation 6
theorem rule_0534e4eb8b9b_11 (xs : List Item) :
    check_0534e4eb8b9b_11 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_0534e4eb8b9b_11 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_0534e4eb8b9b_11 (List.replicate 6 .yes) = .clear := by decide
example : check_0534e4eb8b9b_11 (List.replicate 6 .unknown) = .pending := by decide
example : check_0534e4eb8b9b_11 (List.replicate 5 .no) = .wrongCount := by decide

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文
第二条　本省行政区域内土地的保护、开发、利用和监督管理，适用本办法。
地域和事项 · 「本省行政区域内土地的保护、开发、利用和监督管理，适用本办法。」
-/
def domain_c587b7d92cc5_2 : Domain := ⟨"河南省", "", "土地的保护、开发、利用和监督管理", false⟩
def check_c587b7d92cc5_2 := route domain_c587b7d92cc5_2
theorem rule_c587b7d92cc5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c587b7d92cc5_2 p c fact other = .included ↔ territory domain_c587b7d92cc5_2 p c ∧
    fact domain_c587b7d92cc5_2.subject = .yes ∧ (domain_c587b7d92cc5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c587b7d92cc5_2 p c fact other
example : check_c587b7d92cc5_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_c587b7d92cc5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c587b7d92cc5_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文
第五十二条　有下列情形之一的，由有关人民政府自然资源主管部门报经原批准用地的人民政府或者有批准权的人民政府批准，可以收回国有土地使用权：
（一）为实施国土空间规划进行旧城区改建以及其他公共利益需要，确需使用土地的；
（二）土地出让等有偿使用合同约定的使用期限届满，土地使用者未申请续期或者申请续期未获批准的；
（三）因单位撤销、迁移等原因，停止使用原划拨的国有土地的；
（四）公路、铁路、机场、矿场等经核准报废的。
依照前款第一项规定收回国有土地使用权的，对土地使用权人应当给予适当补偿。
列举情形之一 · 「有下列情形之一的，由有关人民政府自然资源主管部门报经原批准用地的人民政府或者有批准权的人民政府批准，可以收回国有土地使用权：」
-/
def check_c587b7d92cc5_52 := review .alternative 4
theorem rule_c587b7d92cc5_52 (xs : List Item) :
    check_c587b7d92cc5_52 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_c587b7d92cc5_52 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_c587b7d92cc5_52 (List.replicate 4 .no) = .clear := by decide
example : check_c587b7d92cc5_52 (List.replicate 4 .unknown) = .pending := by decide
example : check_c587b7d92cc5_52 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文
第六十条　修改城镇体系规划、县域村镇体系规划、城市总体规划、镇总体规划，组织编制机关应当履行下列程序：
（一）组织专家对修改的必要性和可行性进行论证；
（二）在本地的主要媒体上公示或者采用其他方式征求公众意见，必要时组织听证；
（三）经同级人大常委会或者镇人民代表大会审议；
（四）依法提出修改建议并附论证、公示等相关材料，报原审批机关审查同意。
各类城乡规划经过修改后应当按照《城乡规划法》和本办法规定的程序报批，并向社会公布。
分项义务 · 「修改城镇体系规划、县域村镇体系规划、城市总体规划、镇总体规划，组织编制机关应当履行下列程序：」
-/
def check_dfa23be1148e_60 := review .obligation 4
theorem rule_dfa23be1148e_60 (xs : List Item) :
    check_dfa23be1148e_60 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_dfa23be1148e_60 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_dfa23be1148e_60 (List.replicate 4 .yes) = .clear := by decide
example : check_dfa23be1148e_60 (List.replicate 4 .unknown) = .pending := by decide
example : check_dfa23be1148e_60 (List.replicate 3 .no) = .wrongCount := by decide

/- 《河南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f236ce5633
原文
第十条　居民委员会履行下列职责：
（一）宣传宪法、法律、法规，宣传党和国家的政策，支持和推动居民履行法律规定的义务，维护居民的合法权益；
（二）支持和引导居民践行社会主义核心价值观，铸牢中华民族共同体意识，倡导良好社会风俗和文明健康、绿色环保的生活方式；
（三）办理本社区居民的公共事务和公益事业，开展便民利民的社区服务活动，关心关爱老年人、儿童、残疾人和困难居民；
（四）调解民间纠纷，促进家庭和睦、邻里和谐、社区安宁；
（五）协助维护社会治安，组织居民参与群防群治，协助处理信访事项和协调化解矛盾纠纷，协助做好社区矫正工作和刑满释放人员帮教工作，协助做好突发事件应对工作；
（六）支持和引导社会组织、社会工作者、志愿者等社会力量参与社区治理，提供社区服务；
（七）指导和协助设立业主大会和选举业主委员会，协助指导和监督业主大会和业主委员会依法履行职责，协助调解物业纠纷；
（八）协助人民政府或者街道办事处做好与居民利益有关的其他工作；
（九）向人民政府或者街道办事处反映居民的意见、要求和提出建议。
多民族居住地区的居民委员会，应当支持和引导居民增进团结、互相尊重、互相帮助。
分项义务 · 「居民委员会履行下列职责：」
-/
def check_d2dd28b37cc8_10 := review .obligation 9
theorem rule_d2dd28b37cc8_10 (xs : List Item) :
    check_d2dd28b37cc8_10 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_d2dd28b37cc8_10 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_d2dd28b37cc8_10 (List.replicate 9 .yes) = .clear := by decide
example : check_d2dd28b37cc8_10 (List.replicate 9 .unknown) = .pending := by decide
example : check_d2dd28b37cc8_10 (List.replicate 8 .no) = .wrongCount := by decide

/- 《河南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594c9aabf3323
原文
第四条　申请认定归侨、侨眷身份，应当提交下列材料：
（一）本人的书面申请；
（二）本人的身份证件及其与华侨、归侨的亲属关系证明材料；
（三）国外亲属有效的定居证明文件或者由公安机关核发的华侨回国定居证明。
确认同华侨、归侨有五年以上扶养关系的侨眷身份，须有公证机构出具的公证书。
华侨、归侨去世后，其亲属仍可以申请侨眷身份认定。
分项义务 · 「申请认定归侨、侨眷身份，应当提交下列材料：」
-/
def check_89606e9ec8ea_4 := review .obligation 3
theorem rule_89606e9ec8ea_4 (xs : List Item) :
    check_89606e9ec8ea_4 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_89606e9ec8ea_4 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_89606e9ec8ea_4 (List.replicate 3 .yes) = .clear := by decide
example : check_89606e9ec8ea_4 (List.replicate 3 .unknown) = .pending := by decide
example : check_89606e9ec8ea_4 (List.replicate 2 .no) = .wrongCount := by decide

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文
第二条　在本省行政区域内进行招标投标活动，适用本办法。
地域和事项 · 「在本省行政区域内进行招标投标活动，适用本办法。」
-/
def domain_25a91bd07b24_2 : Domain := ⟨"河南省", "", "进行招标投标活动", false⟩
def check_25a91bd07b24_2 := route domain_25a91bd07b24_2
theorem rule_25a91bd07b24_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_25a91bd07b24_2 p c fact other = .included ↔ territory domain_25a91bd07b24_2 p c ∧
    fact domain_25a91bd07b24_2.subject = .yes ∧ (domain_25a91bd07b24_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_25a91bd07b24_2 p c fact other
example : check_25a91bd07b24_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_25a91bd07b24_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_25a91bd07b24_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文
第三十八条　投标文件有下列情形之一的，招标人或其招标代理人不应接受：
（一）投标截止时间后送达的；
（二）未按招标文件要求提供担保或担保有瑕疵的；
（三）未密封或者未按招标文件要求密封的。
招标人应当记载投标文件的送达时间、密封情况是否符合招标文件的要求，并由接受人和送达人签字。
列举情形之一 · 「投标文件有下列情形之一的，招标人或其招标代理人不应接受：」
-/
def check_25a91bd07b24_38 := review .alternative 3
theorem rule_25a91bd07b24_38 (xs : List Item) :
    check_25a91bd07b24_38 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_25a91bd07b24_38 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_25a91bd07b24_38 (List.replicate 3 .no) = .clear := by decide
example : check_25a91bd07b24_38 (List.replicate 3 .unknown) = .pending := by decide
example : check_25a91bd07b24_38 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文
第十五条　村民选举委员会履行下列职责：
（一）宣传有关法律、法规和政策，解答有关选举咨询；
（二）制定选举工作方案并提请村民会议或者村民代表会议决定，确定并公布选举日期；
（三）组织选民登记，确认选民资格，公布选民名单；
（四）主持候选人提名工作，公布候选人名单；
（五）办理委托投票手续，公布委托人和受委托人名单；
（六）组织投票选举，公布选举结果；
（七）建立选举工作档案，主持新老村民委员会工作移交；
（八）办理换届选举中的其他事项。
分项义务 · 「村民选举委员会履行下列职责：」
-/
def check_d0c5150030bb_15 := review .obligation 8
theorem rule_d0c5150030bb_15 (xs : List Item) :
    check_d0c5150030bb_15 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_d0c5150030bb_15 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_d0c5150030bb_15 (List.replicate 8 .yes) = .clear := by decide
example : check_d0c5150030bb_15 (List.replicate 8 .unknown) = .pending := by decide
example : check_d0c5150030bb_15 (List.replicate 7 .no) = .wrongCount := by decide

/- 《河南省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e0f340cc3
原文
第二条　在本省行政区域内从事品种选育和种子生产、经营、使用、管理等活动，适用本办法。
地域和事项 · 「在本省行政区域内从事品种选育和种子生产、经营、使用、管理等活动，适用本办法。」
-/
def domain_58f859f8a158_2 : Domain := ⟨"河南省", "", "从事品种选育和种子生产、经营、使用、管理等活动", false⟩
def check_58f859f8a158_2 := route domain_58f859f8a158_2
theorem rule_58f859f8a158_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_58f859f8a158_2 p c fact other = .included ↔ territory domain_58f859f8a158_2 p c ∧
    fact domain_58f859f8a158_2.subject = .yes ∧ (domain_58f859f8a158_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_58f859f8a158_2 p c fact other
example : check_58f859f8a158_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_58f859f8a158_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_58f859f8a158_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文
第四十三条　开采矿产资源，应当符合下列要求：
（一）按照经批准的矿产资源开发利用方案和设计要求施工；
（二）采用合理的开采顺序、开采方法和选矿工艺；
（三）开采回采率、采矿贫化率和选矿回收率应当达到设计要求，或符合地质矿产管理部门核准的标准，不得采富弃贫，擅自丢弃矿体；
（四）对具有工业价值的共生、伴生矿产，在技术可行、经济合理的条件下，必须综合回收；对暂时不能综合回收利用的矿产，应当采取有效的保护措施。
禁止采取破坏性开采方法开采矿产资源。
分项义务 · 「开采矿产资源，应当符合下列要求：」
-/
def check_82a48a07c49f_43 := review .obligation 4
theorem rule_82a48a07c49f_43 (xs : List Item) :
    check_82a48a07c49f_43 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_82a48a07c49f_43 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_82a48a07c49f_43 (List.replicate 4 .yes) = .clear := by decide
example : check_82a48a07c49f_43 (List.replicate 4 .unknown) = .pending := by decide
example : check_82a48a07c49f_43 (List.replicate 3 .no) = .wrongCount := by decide

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文
第二条　本条例适用于本省行政区域内的工会组织及其相关活动。
地域和事项 · 「本条例适用于本省行政区域内的工会组织及其相关活动。」
-/
def domain_7ed7c9915be5_2 : Domain := ⟨"河南省", "", "的工会组织及其相关活动", false⟩
def check_7ed7c9915be5_2 := route domain_7ed7c9915be5_2
theorem rule_7ed7c9915be5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7ed7c9915be5_2 p c fact other = .included ↔ territory domain_7ed7c9915be5_2 p c ∧
    fact domain_7ed7c9915be5_2.subject = .yes ∧ (domain_7ed7c9915be5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7ed7c9915be5_2 p c fact other
example : check_7ed7c9915be5_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_7ed7c9915be5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7ed7c9915be5_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文
第十五条　职工有下列情形之一，视同工伤：
（一）在工作时间和工作岗位，突发疾病死亡或者在四十八小时之内经抢救无效死亡的；
（二）在抢险救灾等维护国家利益、公共利益活动中受到伤害的；
（三）职工原在军队服役，因战、因公负伤致残，已取得革命伤残军人证，到用人单位后旧伤复发的。
职工有前款第一项、第二项情形的，按照国务院《工伤保险条例》和本条例的有关规定享受工伤保险待遇；职工有前款第三项情形的，按照国务院《工伤保险条例》和本条例的有关规定享受除一次性伤残补助金以外的工伤保险待遇。
列举情形之一 · 「职工有下列情形之一，视同工伤：」
-/
def check_8c347c7af640_15 := review .alternative 3
theorem rule_8c347c7af640_15 (xs : List Item) :
    check_8c347c7af640_15 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_8c347c7af640_15 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_8c347c7af640_15 (List.replicate 3 .no) = .clear := by decide
example : check_8c347c7af640_15 (List.replicate 3 .unknown) = .pending := by decide
example : check_8c347c7af640_15 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文
第二条　在本省行政区域内从事广播电视活动，适用本条例。
地域和事项 · 「在本省行政区域内从事广播电视活动，适用本条例。」
-/
def domain_ea0cb3dc4372_2 : Domain := ⟨"河南省", "", "从事广播电视活动", false⟩
def check_ea0cb3dc4372_2 := route domain_ea0cb3dc4372_2
theorem rule_ea0cb3dc4372_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ea0cb3dc4372_2 p c fact other = .included ↔ territory domain_ea0cb3dc4372_2 p c ∧
    fact domain_ea0cb3dc4372_2.subject = .yes ∧ (domain_ea0cb3dc4372_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ea0cb3dc4372_2 p c fact other
example : check_ea0cb3dc4372_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_ea0cb3dc4372_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ea0cb3dc4372_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文
第二条　在本省行政区域内从事建筑市场活动，实施建筑市场监督管理，适用本条例。
本条例所称建筑市场活动，是指在建设工程新建、改建、扩建及其相关的装修、拆除、修缮等过程中，各方主体进行发包、承包、中介服务，订立并履行合同等活动。
本条例未作规定的，适用有关法律、法规的规定。
地域和事项 · 「在本省行政区域内从事建筑市场活动，实施建筑市场监督管理，适用本条例。」
-/
def domain_7e283fb819b8_2 : Domain := ⟨"河南省", "", "从事建筑市场活动，实施建筑市场监督管理", false⟩
def check_7e283fb819b8_2 := route domain_7e283fb819b8_2
theorem rule_7e283fb819b8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7e283fb819b8_2 p c fact other = .included ↔ territory domain_7e283fb819b8_2 p c ∧
    fact domain_7e283fb819b8_2.subject = .yes ∧ (domain_7e283fb819b8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7e283fb819b8_2 p c fact other
example : check_7e283fb819b8_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_7e283fb819b8_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7e283fb819b8_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283924d5789d
原文
第二十四条　勘察、设计文件应当符合下列要求：
（一）符合国家、本省有关工程勘察、设计的技术标准和合同的规定，不得任意增大或者减小可靠度；
（二）提供的工程地质、水文地质、地形地貌状况资料，数据可靠，评价准确；
（三）设计的深度符合设计阶段的技术要求，施工图配套，细部节点交代明确，标注说明清晰、完整；
（四）注明选用材料、设备、建筑构配件的规格、型号、性能、色泽等，并提出质量要求，但不得指定生产厂、供应商。
勘察、设计文件按照有关规定需经审批的，建设单位应当报批。
分项义务 · 「勘察、设计文件应当符合下列要求：」
-/
def check_904001405ac8_24 := review .obligation 4
theorem rule_904001405ac8_24 (xs : List Item) :
    check_904001405ac8_24 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_904001405ac8_24 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_904001405ac8_24 (List.replicate 4 .yes) = .clear := by decide
example : check_904001405ac8_24 (List.replicate 4 .unknown) = .pending := by decide
example : check_904001405ac8_24 (List.replicate 3 .no) = .wrongCount := by decide

/- 《河南省开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca50562ea51d0
原文
第十二条　开发区管理机构应当贯彻实施法律法规，组织实施省、设区的市、县（市、区）开发区发展规划和政策措施，具体履行下列职责：
（一）依据法律、法规和规章，制定、实施开发区各项管理制度和政策措施；
（二）组织编制、修改、实施本开发区发展规划；
（三）组织编制产业发展规划，统筹产业布局；
（四）制定招商引资政策措施，搭建招商引资平台，开展招商引资工作；
（五）建立健全创新创业制度，搭建招才引智平台，加强创新资源集聚，构建创新创业服务体系；
（六）负责开发区财政、统计工作，协助县级以上人民政府有关部门做好安全生产、生态环保等相关工作；
（七）县级以上人民政府依法赋予的其他职责。
分项义务 · 「开发区管理机构应当贯彻实施法律法规，组织实施省、设区的市、县（市、区）开发区发展规划和政策措施，具体履行下列职责：」
-/
def check_1674a4dea68b_12 := review .obligation 7
theorem rule_1674a4dea68b_12 (xs : List Item) :
    check_1674a4dea68b_12 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_1674a4dea68b_12 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_1674a4dea68b_12 (List.replicate 7 .yes) = .clear := by decide
example : check_1674a4dea68b_12 (List.replicate 7 .unknown) = .pending := by decide
example : check_1674a4dea68b_12 (List.replicate 6 .no) = .wrongCount := by decide

/- 《河南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016870396b2015db
原文
第十一条　志愿者应当履行下列义务：
（一）遵守法律、法规，遵守志愿服务组织的章程和管理制度；
（二）接受志愿服务活动组织者的指导和安排，履行志愿服务承诺，完成相应的任务；
（三）维护志愿服务组织和志愿者的形象、声誉；
（四）尊重志愿服务对象的意愿、人格尊严，不得泄露志愿服务对象的个人隐私；
（五）不得向志愿服务对象收取或者变相收取报酬；
（六）不得利用志愿者身份从事营利性或者违背社会公德的活动；
（七）法律、法规规定的其他义务。
分项义务 · 「志愿者应当履行下列义务：」
-/
def check_e57ef731a3a7_11 := review .obligation 7
theorem rule_e57ef731a3a7_11 (xs : List Item) :
    check_e57ef731a3a7_11 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_e57ef731a3a7_11 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_e57ef731a3a7_11 (List.replicate 7 .yes) = .clear := by decide
example : check_e57ef731a3a7_11 (List.replicate 7 .unknown) = .pending := by decide
example : check_e57ef731a3a7_11 (List.replicate 6 .no) = .wrongCount := by decide

/- 《河南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebf8e32baa
原文
第十四条　征收单位应当履行下列职责：
（一）向社会公布由本单位负责征收的政府非税收入项目、范围、对象、标准、时限、程序及其依据；
（二）按照规定的项目、范围、对象、标准、时限和程序征收政府非税收入；
（三）处置、租赁国有资产和国有资源，应当依法采取招投标、公开竞价等方式进行；
（四）在规定时间内向本级财政部门报送本单位政府非税收入年度预算草案和决算草案；
（五）记录、汇总、核对本单位政府非税收入收缴情况；
（六）执行政府非税收入管理的其他有关规定。
分项义务 · 「征收单位应当履行下列职责：」
-/
def check_f9862573d194_14 := review .obligation 6
theorem rule_f9862573d194_14 (xs : List Item) :
    check_f9862573d194_14 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f9862573d194_14 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f9862573d194_14 (List.replicate 6 .yes) = .clear := by decide
example : check_f9862573d194_14 (List.replicate 6 .unknown) = .pending := by decide
example : check_f9862573d194_14 (List.replicate 5 .no) = .wrongCount := by decide

/- 《河南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e324537f74
原文
第二条　本省行政区域内的文明行为促进及其相关工作，适用本条例。
地域和事项 · 「本省行政区域内的文明行为促进及其相关工作，适用本条例。」
-/
def domain_ac54bbdeaf28_2 : Domain := ⟨"河南省", "", "的文明行为促进及其相关工作", false⟩
def check_ac54bbdeaf28_2 := route domain_ac54bbdeaf28_2
theorem rule_ac54bbdeaf28_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ac54bbdeaf28_2 p c fact other = .included ↔ territory domain_ac54bbdeaf28_2 p c ∧
    fact domain_ac54bbdeaf28_2.subject = .yes ∧ (domain_ac54bbdeaf28_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ac54bbdeaf28_2 p c fact other
example : check_ac54bbdeaf28_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_ac54bbdeaf28_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ac54bbdeaf28_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e324537f74
原文
第五条　县级以上精神文明建设指导委员会负责统筹本行政区域内的文明行为促进工作。
县级以上精神文明建设指导委员会办事机构负责本行政区域内文明行为促进工作，履行下列职责：
（一）制定文明行为促进工作规划、计划；
（二）指导、协调、监督、检查文明行为促进工作；
（三）组织开展文明行为先进典型宣传、表彰等活动；
（四）督促有关单位查处不文明行为；
（五）法律、法规规定的其他职责。
分项义务 · 「县级以上精神文明建设指导委员会办事机构负责本行政区域内文明行为促进工作，履行下列职责：」
-/
def check_ac54bbdeaf28_5 := review .obligation 5
theorem rule_ac54bbdeaf28_5 (xs : List Item) :
    check_ac54bbdeaf28_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ac54bbdeaf28_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ac54bbdeaf28_5 (List.replicate 5 .yes) = .clear := by decide
example : check_ac54bbdeaf28_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_ac54bbdeaf28_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文
第二条　本省行政区域内旅游活动和旅游的规划建设、资源保护、产业发展、权益保障、经营服务、监督管理等相关活动，适用本条例。
地域和事项 · 「本省行政区域内旅游活动和旅游的规划建设、资源保护、产业发展、权益保障、经营服务、监督管理等相关活动，适用本条例。」
-/
def domain_3a12a0ee0679_2 : Domain := ⟨"河南省", "", "旅游活动和旅游的规划建设、资源保护、产业发展、权益保障、经营服务、监督管理等相关活动", false⟩
def check_3a12a0ee0679_2 := route domain_3a12a0ee0679_2
theorem rule_3a12a0ee0679_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3a12a0ee0679_2 p c fact other = .included ↔ territory domain_3a12a0ee0679_2 p c ∧
    fact domain_3a12a0ee0679_2.subject = .yes ∧ (domain_3a12a0ee0679_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3a12a0ee0679_2 p c fact other
example : check_3a12a0ee0679_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_3a12a0ee0679_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3a12a0ee0679_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文
第六十六条　旅游者在旅游活动中应当履行下列义务：
（一）遵守社会公共秩序和社会公德，遵守旅游景区景点、旅游酒店、民宿等的管理规定；
（二）遵守旅游文明行为规范，不得随地便溺、吐痰、乱丢垃圾，不得在景区等公共场所抽烟；
（三）尊重当地风俗习惯、文化传统和宗教信仰；
（四）保护旅游资源和生态环境，不得攀爬、踩踏、刻划、涂污或者破坏文物、古迹和旅游设施；
（五）对旅游经营者如实告知与旅游活动相关的个人健康信息；
（六）遵守安全警示规定，不得擅自进入未开放区域进行游览活动；
（七）遵守文明乘车规定，守时诚信，不因个人原因影响旅行社团集体活动；
（八）遇到重大突发事件时，对有关部门、机构或者旅游经营者采取的安全防范和应急处置措施，予以协助和配合；
（九）依法履行旅游合同；
（十）法律、法规规定的其他义务。
分项义务 · 「旅游者在旅游活动中应当履行下列义务：」
-/
def check_3a12a0ee0679_66 := review .obligation 10
theorem rule_3a12a0ee0679_66 (xs : List Item) :
    check_3a12a0ee0679_66 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_3a12a0ee0679_66 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_3a12a0ee0679_66 (List.replicate 10 .yes) = .clear := by decide
example : check_3a12a0ee0679_66 (List.replicate 10 .unknown) = .pending := by decide
example : check_3a12a0ee0679_66 (List.replicate 9 .no) = .wrongCount := by decide

/- 《河南省暂住人口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c64c5c1ed7
原文
第十二条　公安机关应当履行下列职责：
（一）依法保护暂住人口的合法权益和人身财产安全；
（二）宣传暂住人口管理政策、法规，对暂住人口进行遵纪守法、社会公德教育；
（三）依法进行暂住人口登记、发证、注销及证件审验等管理工作；
（四）统计暂住人口数据；
（五）指导居（村）民委员会做好暂住人口登记管理工作，检查、督促有关单位和责任人落实管理责任和措施，培训管理人员；
（六）依法查处涉及暂住人口的刑事、治安案事件和违反暂住人口管理规定以及侵犯暂住人口合法权益的行为。
分项义务 · 「公安机关应当履行下列职责：」
-/
def check_97a24fc89460_12 := review .obligation 6
theorem rule_97a24fc89460_12 (xs : List Item) :
    check_97a24fc89460_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_97a24fc89460_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_97a24fc89460_12 (List.replicate 6 .yes) = .clear := by decide
example : check_97a24fc89460_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_97a24fc89460_12 (List.replicate 5 .no) = .wrongCount := by decide

/- 《河南省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859464a6bd2a66
原文
第二条　本省行政区域内党的机关、人大机关、行政机关、政协机关、监察机关、审判机关、检察机关、民主党派机关、人民团体机关以及参照公务员法管理的事业单位运行保障工作，适用本条例。
地域和事项 · 「本省行政区域内党的机关、人大机关、行政机关、政协机关、监察机关、审判机关、检察机关、民主党派机关、人民团体机关以及参照公务员法管理的事业单位运行保障工作，适用本条例。」
-/
def domain_adac27b83a11_2 : Domain := ⟨"河南省", "", "党的机关、人大机关、行政机关、政协机关、监察机关、审判机关、检察机关、民主党派机关、人民团体机关以及参照公务员法管理的事业单位运行保障工作", false⟩
def check_adac27b83a11_2 := route domain_adac27b83a11_2
theorem rule_adac27b83a11_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_adac27b83a11_2 p c fact other = .included ↔ territory domain_adac27b83a11_2 p c ∧
    fact domain_adac27b83a11_2.subject = .yes ∧ (domain_adac27b83a11_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_adac27b83a11_2 p c fact other
example : check_adac27b83a11_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_adac27b83a11_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_adac27b83a11_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de085b468f
原文
第二条　本省行政区域内林地的保护、管理和利用，适用本条例。
地域和事项 · 「本省行政区域内林地的保护、管理和利用，适用本条例。」
-/
def domain_d27e3fa95473_2 : Domain := ⟨"河南省", "", "林地的保护、管理和利用", false⟩
def check_d27e3fa95473_2 := route domain_d27e3fa95473_2
theorem rule_d27e3fa95473_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d27e3fa95473_2 p c fact other = .included ↔ territory domain_d27e3fa95473_2 p c ∧
    fact domain_d27e3fa95473_2.subject = .yes ∧ (domain_d27e3fa95473_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d27e3fa95473_2 p c fact other
example : check_d27e3fa95473_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_d27e3fa95473_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d27e3fa95473_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fd7b617fb3
原文
第六条　省人民政府标准化行政主管部门统一管理全省标准化工作，履行下列职责：
（一）贯彻标准化法律、法规和国家发展规划，开展标准化研究，组织制定本省标准化工作规划、计划；
（二）组织制定省地方标准，负责省地方标准的立项、审查、编号、发布、备案；
（三）指导有关行政主管部门的标准化工作，对标准的制定和实施情况进行监督检查；
（四）组织实施标准化奖励；
（五）管理标准化技术委员会；
（六）推进标准化工作的信息化建设；
（七）开展标准化宣传工作，推动参与国家、国际标准化活动；
（八）法律、法规规定的其他职责。
设区的市、县（市、区）人民政府标准化行政主管部门依照法定职责统一管理本行政区域内的标准化工作。
分项义务 · 「省人民政府标准化行政主管部门统一管理全省标准化工作，履行下列职责：」
-/
def check_e1751eec006a_6 := review .obligation 8
theorem rule_e1751eec006a_6 (xs : List Item) :
    check_e1751eec006a_6 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_e1751eec006a_6 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_e1751eec006a_6 (List.replicate 8 .yes) = .clear := by decide
example : check_e1751eec006a_6 (List.replicate 8 .unknown) = .pending := by decide
example : check_e1751eec006a_6 (List.replicate 7 .no) = .wrongCount := by decide

/- 《河南省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fd7b617fb3
原文
第七条　省人民政府有关行政主管部门按照分工管理本部门、本行业标准化工作，履行下列职责：
（一）开展标准化研究，提出标准化需求，制定本部门、本行业标准化工作计划，推动标准化工作与本部门、本行业业务工作融合发展；
（二）负责本部门、本行业省地方标准的立项申请、组织起草、征求意见；
（三）指导本部门、本行业团体标准、企业标准和市地方标准等标准的制定；
（四）组织本部门、本行业标准的宣传和实施，对标准实施进行监督检查；
（五）协助标准化行政主管部门管理本部门、本行业的标准化技术委员会；
（六）法律、法规规定的其他职责。
设区的市、县（市、区）人民政府有关行政主管部门依照法定职责分工管理本行政区域内本部门、本行业的标准化工作。
分项义务 · 「省人民政府有关行政主管部门按照分工管理本部门、本行业标准化工作，履行下列职责：」
-/
def check_e1751eec006a_7 := review .obligation 6
theorem rule_e1751eec006a_7 (xs : List Item) :
    check_e1751eec006a_7 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_e1751eec006a_7 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_e1751eec006a_7 (List.replicate 6 .yes) = .clear := by decide
example : check_e1751eec006a_7 (List.replicate 6 .unknown) = .pending := by decide
example : check_e1751eec006a_7 (List.replicate 5 .no) = .wrongCount := by decide

end LocalLaw.Supplement
