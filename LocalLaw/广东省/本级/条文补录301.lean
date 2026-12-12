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

/- 《广东省不设区的市和市辖区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017409eae6305139
原文
第四条　人大街道工委履行下列职责：
（一）宣传贯彻宪法、法律、法规和人民代表大会及其常务委员会的决议、决定；
（二）联系代表，定期走访代表及其所在单位，帮助代表解决执行代表职务中遇到的问题和困难，记录代表履职情况；
（三）组织街道辖区内的不设区的市、市辖区人民代表大会代表围绕经济社会发展和关系人民群众切身利益、社会普遍关注的重大问题开展视察和专题调研；定期组织街道辖区内的不设区的市、市辖区人民代表大会代表向原选区选民报告履职情况；
（四）为街道辖区内的不设区的市、市辖区人民代表大会代表出席人民代表大会会议、参加闭会期间履职活动提供服务保障，协助代表提出议案、建议、批评和意见；
（五）组织代表联系选民和人民群众；听取并反映代表和人民群众的建议、批评和意见，并督促有关单位认真办理代表和人民群众的建议、批评和意见；
（六）加强代表联络站规范化建设，充分发挥代表联络站的功能作用；
（七）依法承担的其他工作。
分项义务 · 「人大街道工委履行下列职责：」
-/
def check_7fc7232fd51f_4 := review .obligation 7
theorem rule_7fc7232fd51f_4 (xs : List Item) :
    check_7fc7232fd51f_4 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_7fc7232fd51f_4 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_7fc7232fd51f_4 (List.replicate 7 .yes) = .clear := by decide
example : check_7fc7232fd51f_4 (List.replicate 7 .unknown) = .pending := by decide
example : check_7fc7232fd51f_4 (List.replicate 6 .no) = .wrongCount := by decide

/- 《广东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284734dd064a
原文
第二条　本省行政区域内的专业技术人员继续教育活动及其监督管理，适用本条例。
本条例所称专业技术人员，是指按照国家规定取得专业技术职业资格或者初级以上专业技术职务任职资格的在职人员，以及专业技术类公务员。
本条例所称专业技术人员继续教育（以下简称继续教育），是指对专业技术人员进行以新理论、新知识、新技术、新方法等为主要内容，以完善知识结构，提高创新能力、专业水平、综合素质为目的的培训活动。
地域和事项 · 「本省行政区域内的专业技术人员继续教育活动及其监督管理，适用本条例。」
-/
def domain_b2edb1bc5388_2 : Domain := ⟨"广东省", "", "的专业技术人员继续教育活动及其监督管理", false⟩
def check_b2edb1bc5388_2 := route domain_b2edb1bc5388_2
theorem rule_b2edb1bc5388_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b2edb1bc5388_2 p c fact other = .included ↔ territory domain_b2edb1bc5388_2 p c ∧
    fact domain_b2edb1bc5388_2.subject = .yes ∧ (domain_b2edb1bc5388_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b2edb1bc5388_2 p c fact other
example : check_b2edb1bc5388_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_b2edb1bc5388_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b2edb1bc5388_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284734dd064a
原文
第十一条　专业技术人员在继续教育中应当履行下列义务：
（一）遵守继续教育的法律、法规、规章；
（二）服从所在单位统一安排，遵守学习纪律和有关制度；
（三）完成规定的继续教育学时；
（四）接受继续教育的考核、检查、监督；
（五）承担与所在单位协商确定的、应当由个人支付的继续教育费用。
分项义务 · 「专业技术人员在继续教育中应当履行下列义务：」
-/
def check_b2edb1bc5388_11 := review .obligation 5
theorem rule_b2edb1bc5388_11 (xs : List Item) :
    check_b2edb1bc5388_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b2edb1bc5388_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b2edb1bc5388_11 (List.replicate 5 .yes) = .clear := by decide
example : check_b2edb1bc5388_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_b2edb1bc5388_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《广东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284734dd064a
原文
第十二条　专业技术人员所在单位（以下简称用人单位）应当履行下列职责：
（一）执行继续教育法律、法规、规章和政策，按照继续教育规划，制定本单位继续教育计划并组织实施；
（二）保证专业技术人员参加继续教育的时间，保障其工资、福利待遇，并提供必要的条件；
（三）依照有关规定自主选择继续教育施教机构（以下简称施教机构），确定适合本单位需要的培训内容和方式；
（四）登记、考核专业技术人员接受继续教育情况，向相关行政部门报送有关统计资料；
（五）接受人力资源和社会保障主管部门和有关行政部门的指导和监督；
（六）从职工教育经费中列支继续教育经费，额度不低于本单位专业技术人员工资总额的百分之一点五。
分项义务 · 「专业技术人员所在单位（以下简称用人单位）应当履行下列职责：」
-/
def check_b2edb1bc5388_12 := review .obligation 6
theorem rule_b2edb1bc5388_12 (xs : List Item) :
    check_b2edb1bc5388_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b2edb1bc5388_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b2edb1bc5388_12 (List.replicate 6 .yes) = .clear := by decide
example : check_b2edb1bc5388_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_b2edb1bc5388_12 (List.replicate 5 .no) = .wrongCount := by decide

/- 《广东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d1390435
原文
第二条　本条例适用于本省行政区域内的专利工作及相关活动。
地域和事项 · 「本条例适用于本省行政区域内的专利工作及相关活动。」
-/
def domain_507b1c70ffe5_2 : Domain := ⟨"广东省", "", "的专利工作及相关活动", false⟩
def check_507b1c70ffe5_2 := route domain_507b1c70ffe5_2
theorem rule_507b1c70ffe5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_507b1c70ffe5_2 p c fact other = .included ↔ territory domain_507b1c70ffe5_2 p c ∧
    fact domain_507b1c70ffe5_2.subject = .yes ∧ (domain_507b1c70ffe5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_507b1c70ffe5_2 p c fact other
example : check_507b1c70ffe5_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_507b1c70ffe5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_507b1c70ffe5_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b771d4e7926d5
原文
第二条　本条例适用于本省行政区域内的中医药事业发展以及相关监督管理等活动。
地域和事项 · 「本条例适用于本省行政区域内的中医药事业发展以及相关监督管理等活动。」
-/
def domain_a5727a6fbf98_2 : Domain := ⟨"广东省", "", "的中医药事业发展以及相关监督管理等活动", false⟩
def check_a5727a6fbf98_2 := route domain_a5727a6fbf98_2
theorem rule_a5727a6fbf98_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a5727a6fbf98_2 p c fact other = .included ↔ territory domain_a5727a6fbf98_2 p c ∧
    fact domain_a5727a6fbf98_2.subject = .yes ∧ (domain_a5727a6fbf98_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a5727a6fbf98_2 p c fact other
example : check_a5727a6fbf98_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_a5727a6fbf98_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a5727a6fbf98_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d8df970d1
原文
第十八条　乡镇人民代表大会设立办公室，配备专职工作人员，具体履行下列职责：
（一）承办乡镇人民代表大会及主席团决定事项的组织实施和督促、检查等工作；
（二）负责乡镇人民代表大会及主席团工作要点、总结、报告等材料；
（三）承办乡镇人民代表大会及主席团召开的各种会议；
（四）做好代表履职学习、联系代表和代表视察、调研、执法检查等履职服务保障工作；
（五）受理代表和人民群众的来信来访；
（六）承办主席团和主席、副主席交办的工作。
分项义务 · 「乡镇人民代表大会设立办公室，配备专职工作人员，具体履行下列职责：」
-/
def check_771f7932214d_18 := review .obligation 6
theorem rule_771f7932214d_18 (xs : List Item) :
    check_771f7932214d_18 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_771f7932214d_18 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_771f7932214d_18 (List.replicate 6 .yes) = .clear := by decide
example : check_771f7932214d_18 (List.replicate 6 .unknown) = .pending := by decide
example : check_771f7932214d_18 (List.replicate 5 .no) = .wrongCount := by decide

/- 《广东省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d8df970d1
原文
第三十七条　乡镇人民代表大会代表应当履行下列义务：
（一）模范遵守宪法和法律，保守国家秘密，在自己参加的生产、工作和社会活动中，协助宪法和法律的实施；
（二）与原选区选民和人民群众保持密切联系，听取和反映他们的意见和要求；
（三）按时出席本级人民代表大会，认真审议各项议案、报告和其他议题，发表意见，做好会议期间的各项工作；
（四）积极参加统一组织的视察、专题调研、执法检查等履职活动；
（五）加强学习和调查研究，不断提高代表履职能力；
（六）自觉遵守社会公德，廉洁自律，公道正派，勤勉尽责；
（七）法律规定的其他义务。
分项义务 · 「乡镇人民代表大会代表应当履行下列义务：」
-/
def check_771f7932214d_37 := review .obligation 7
theorem rule_771f7932214d_37 (xs : List Item) :
    check_771f7932214d_37 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_771f7932214d_37 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_771f7932214d_37 (List.replicate 7 .yes) = .clear := by decide
example : check_771f7932214d_37 (List.replicate 7 .unknown) = .pending := by decide
example : check_771f7932214d_37 (List.replicate 6 .no) = .wrongCount := by decide

/- 《广东省人才发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ba2b6c41254d
原文
第二条　本条例适用于本省行政区域内的人才培养、开发、引进、流动、评价、激励、服务、保障等工作。
本条例所称人才，是指具有一定的专业知识或者专门技能，进行创造性劳动并对社会作出贡献的人，是人力资源中能力和素质较高的劳动者。
地域和事项 · 「本条例适用于本省行政区域内的人才培养、开发、引进、流动、评价、激励、服务、保障等工作。」
-/
def domain_e065a9c9c60c_2 : Domain := ⟨"广东省", "", "的人才培养、开发、引进、流动、评价、激励、服务、保障等工作", false⟩
def check_e065a9c9c60c_2 := route domain_e065a9c9c60c_2
theorem rule_e065a9c9c60c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e065a9c9c60c_2 p c fact other = .included ↔ territory domain_e065a9c9c60c_2 p c ∧
    fact domain_e065a9c9c60c_2.subject = .yes ∧ (domain_e065a9c9c60c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e065a9c9c60c_2 p c fact other
example : check_e065a9c9c60c_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_e065a9c9c60c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e065a9c9c60c_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837cf697754
原文
第二条　本省行政区域内的企业与职工方开展集体协商，签订集体合同，适用本条例。
地域和事项 · 「本省行政区域内的企业与职工方开展集体协商，签订集体合同，适用本条例。」
-/
def domain_bc12a371715c_2 : Domain := ⟨"广东省", "", "的企业与职工方开展集体协商，签订集体合同", false⟩
def check_bc12a371715c_2 := route domain_bc12a371715c_2
theorem rule_bc12a371715c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bc12a371715c_2 p c fact other = .included ↔ territory domain_bc12a371715c_2 p c ∧
    fact domain_bc12a371715c_2.subject = .yes ∧ (domain_bc12a371715c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bc12a371715c_2 p c fact other
example : check_bc12a371715c_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_bc12a371715c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bc12a371715c_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837cf697754
原文
第三十条　有下列情形之一的，可以变更或者解除集体合同：
（一）双方协商一致；
（二）因不可抗力致使集体合同部分不能履行或者全部不能履行；
（三）企业破产、停产、解散，致使集体合同无法履行；
（四）法律、法规规定的其他情形。
变更或者解除集体合同适用本条例规定的集体协商和签订集体合同程序。
列举情形之一 · 「有下列情形之一的，可以变更或者解除集体合同：」
-/
def check_bc12a371715c_30 := review .alternative 4
theorem rule_bc12a371715c_30 (xs : List Item) :
    check_bc12a371715c_30 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_bc12a371715c_30 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_bc12a371715c_30 (List.replicate 4 .no) = .clear := by decide
example : check_bc12a371715c_30 (List.replicate 4 .unknown) = .pending := by decide
example : check_bc12a371715c_30 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《广东省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e825371e5
原文
第二条　本条例适用于本省行政区域内的供电设施建设与保护、电力供应与使用以及相关监督管理活动。
本条例所称供电设施、受电设施，是指已建或者在建的变电设施、电力线路设施、电力通信设施及其有关辅助设施。其中，产权分界点电源侧为供电设施，负荷侧为受电设施。
本条例所称重要电力用户，是指在国家或者本省的社会、经济、政治中占有重要地位，中断供电可能造成人身伤亡、较大环境污染、较大政治影响、较大经济损失、社会公共秩序严重混乱的本省电网供电范围内的电力用户。
地域和事项 · 「本条例适用于本省行政区域内的供电设施建设与保护、电力供应与使用以及相关监督管理活动。」
-/
def domain_ee428110763c_2 : Domain := ⟨"广东省", "", "的供电设施建设与保护、电力供应与使用以及相关监督管理活动", false⟩
def check_ee428110763c_2 := route domain_ee428110763c_2
theorem rule_ee428110763c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ee428110763c_2 p c fact other = .included ↔ territory domain_ee428110763c_2 p c ∧
    fact domain_ee428110763c_2.subject = .yes ∧ (domain_ee428110763c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ee428110763c_2 p c fact other
example : check_ee428110763c_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_ee428110763c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ee428110763c_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e825371e5
原文
第二十六条　用户应当依法加强用电安全管理，使用符合标准的用电设备，并对用电设备进行检查、检修，及时消除安全隐患。
重要电力用户和受电装置电压等级为十千伏及以上非居民用户还应当履行下列义务：
（一）建立用电安全管理制度、受电工程档案和设备技术档案，落实用电安全责任制；
（二）制定用电安全事故应急预案，协助用电安全事故的调查处理；
（三）依法配备取得相应资质的电工；
（四）法律、法规规定的其他义务。
分项义务 · 「重要电力用户和受电装置电压等级为十千伏及以上非居民用户还应当履行下列义务：」
-/
def check_ee428110763c_26 := review .obligation 4
theorem rule_ee428110763c_26 (xs : List Item) :
    check_ee428110763c_26 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_ee428110763c_26 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_ee428110763c_26 (List.replicate 4 .yes) = .clear := by decide
example : check_ee428110763c_26 (List.replicate 4 .unknown) = .pending := by decide
example : check_ee428110763c_26 (List.replicate 3 .no) = .wrongCount := by decide

/- 《广东省促进产业有序转移条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019483174fe54f8f
原文
第二条　本条例适用于本省行政区域内促进产业有序转移的相关活动。
本条例所称产业有序转移，是指按照政府推动、企业主体、市场运作、合作共赢的原则，引导产业承接地承接产业转出地转出的产业，促进优化全省产业空间布局、形成合理产业分工体系的相关活动。
地域和事项 · 「本条例适用于本省行政区域内促进产业有序转移的相关活动。」
-/
def domain_267877168b3a_2 : Domain := ⟨"广东省", "", "促进产业有序转移的相关活动", false⟩
def check_267877168b3a_2 := route domain_267877168b3a_2
theorem rule_267877168b3a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_267877168b3a_2 p c fact other = .included ↔ territory domain_267877168b3a_2 p c ∧
    fact domain_267877168b3a_2.subject = .yes ∧ (domain_267877168b3a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_267877168b3a_2 p c fact other
example : check_267877168b3a_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_267877168b3a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_267877168b3a_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省促进民族地区发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b696677be3d06
原文
第二条　本省行政区域内促进民族地区发展的相关活动，适用本条例。
本条例所称民族地区，是指连南瑶族自治县、连山壮族瑶族自治县、乳源瑶族自治县，始兴县深渡水瑶族乡、东源县漳溪畲族乡、龙门县蓝田瑶族乡、怀集县下帅壮族瑶族乡、连州市瑶安瑶族乡和三水瑶族乡、阳山县秤架瑶族乡。
地域和事项 · 「本省行政区域内促进民族地区发展的相关活动，适用本条例。」
-/
def domain_f9501bf9e19b_2 : Domain := ⟨"广东省", "", "促进民族地区发展的相关活动", false⟩
def check_f9501bf9e19b_2 := route domain_f9501bf9e19b_2
theorem rule_f9501bf9e19b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f9501bf9e19b_2 p c fact other = .included ↔ territory domain_f9501bf9e19b_2 p c ∧
    fact domain_f9501bf9e19b_2.subject = .yes ∧ (domain_f9501bf9e19b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f9501bf9e19b_2 p c fact other
example : check_f9501bf9e19b_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_f9501bf9e19b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f9501bf9e19b_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文
第二条　 本条例适用于本省行政区域内的科技成果转化活动。
本条例所称科技成果转化，是指为提高生产力水平而对科技成果所进行的后续试验、开发、应用、推广直至形成新技术、新工艺、新材料、新产品、新服务，发展新产业等活动。
地域和事项 · 「本条例适用于本省行政区域内的科技成果转化活动。」
-/
def domain_2f3252d08cc9_2 : Domain := ⟨"广东省", "", "的科技成果转化活动", false⟩
def check_2f3252d08cc9_2 := route domain_2f3252d08cc9_2
theorem rule_2f3252d08cc9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2f3252d08cc9_2 p c fact other = .included ↔ territory domain_2f3252d08cc9_2 p c ∧
    fact domain_2f3252d08cc9_2.subject = .yes ∧ (domain_2f3252d08cc9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2f3252d08cc9_2 p c fact other
example : check_2f3252d08cc9_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_2f3252d08cc9_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2f3252d08cc9_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2126b84617ef
原文
第二条　本省行政区域内促进革命老区发展的相关活动，适用本条例。
本条例所称革命老区，是指土地革命战争、抗日战争和解放战争时期在中国共产党领导下建立和发展起来的革命根据地，其中土地革命战争时期建立的中央革命根据地为原中央苏区。
本条例所称重点老区，是指本省原中央苏区和海陆丰革命老区困难县（市、区）。
本省革命老区及重点老区名录，由省人民政府确定并公布。
地域和事项 · 「本省行政区域内促进革命老区发展的相关活动，适用本条例。」
-/
def domain_559d4d0ca74f_2 : Domain := ⟨"广东省", "", "促进革命老区发展的相关活动", false⟩
def check_559d4d0ca74f_2 := route domain_559d4d0ca74f_2
theorem rule_559d4d0ca74f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_559d4d0ca74f_2 p c fact other = .included ↔ territory domain_559d4d0ca74f_2 p c ∧
    fact domain_559d4d0ca74f_2.subject = .yes ∧ (domain_559d4d0ca74f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_559d4d0ca74f_2 p c fact other
example : check_559d4d0ca74f_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_559d4d0ca74f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_559d4d0ca74f_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b456e5a8c1df8
原文
第二条　本省行政区域内全民健身活动的开展、服务和保障，全民健身设施的规划、建设、使用和管理，适用本条例。
地域和事项 · 「本省行政区域内全民健身活动的开展、服务和保障，全民健身设施的规划、建设、使用和管理，适用本条例。」
-/
def domain_38b348623363_2 : Domain := ⟨"广东省", "", "全民健身活动的开展、服务和保障，全民健身设施的规划、建设、使用和管理", false⟩
def check_38b348623363_2 := route domain_38b348623363_2
theorem rule_38b348623363_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_38b348623363_2 p c fact other = .included ↔ territory domain_38b348623363_2 p c ∧
    fact domain_38b348623363_2.subject = .yes ∧ (domain_38b348623363_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_38b348623363_2 p c fact other
example : check_38b348623363_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_38b348623363_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_38b348623363_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b456e5a8c1df8
原文
第五条　县级以上人民政府体育主管部门负责本行政区域内的全民健身工作，履行下列职责：
（一）会同有关部门组织实施全民健身实施计划，并对全民健身实施计划进行专项评估；
（二）指导、监督公共体育设施的建设、运营和管理；
（三）加强基本公共体育服务标准化建设；
（四）发布科学健身指引，引导群众科学健身；
（五）管理、培训社会体育指导员；
（六）指导体育社会组织发展，支持社会力量开展全民健身活动；
（七）法律法规规定的其他职责。
县级以上人民政府其他有关部门以及工会、共产主义青年团、妇女联合会、残疾人联合会等社会团体应当按照各自职责，做好全民健身工作。
分项义务 · 「县级以上人民政府体育主管部门负责本行政区域内的全民健身工作，履行下列职责：」
-/
def check_38b348623363_5 := review .obligation 7
theorem rule_38b348623363_5 (xs : List Item) :
    check_38b348623363_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_38b348623363_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_38b348623363_5 (List.replicate 7 .yes) = .clear := by decide
example : check_38b348623363_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_38b348623363_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《广东省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0a7c04a07049
原文
第二条　本条例适用于本省行政区域内的全民阅读服务、促进和保障等活动。
地域和事项 · 「本条例适用于本省行政区域内的全民阅读服务、促进和保障等活动。」
-/
def domain_ef7378746420_2 : Domain := ⟨"广东省", "", "的全民阅读服务、促进和保障等活动", false⟩
def check_ef7378746420_2 := route domain_ef7378746420_2
theorem rule_ef7378746420_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ef7378746420_2 p c fact other = .included ↔ territory domain_ef7378746420_2 p c ∧
    fact domain_ef7378746420_2.subject = .yes ∧ (domain_ef7378746420_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ef7378746420_2 p c fact other
example : check_ef7378746420_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_ef7378746420_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ef7378746420_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb33e523466
原文
第二条　本条例适用于本省行政区域内公共文化服务的提供、管理、激励和保障等活动。
地域和事项 · 「本条例适用于本省行政区域内公共文化服务的提供、管理、激励和保障等活动。」
-/
def domain_984b277318d8_2 : Domain := ⟨"广东省", "", "公共文化服务的提供、管理、激励和保障等活动", false⟩
def check_984b277318d8_2 := route domain_984b277318d8_2
theorem rule_984b277318d8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_984b277318d8_2 p c fact other = .included ↔ territory domain_984b277318d8_2 p c ∧
    fact domain_984b277318d8_2.subject = .yes ∧ (domain_984b277318d8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_984b277318d8_2 p c fact other
example : check_984b277318d8_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_984b277318d8_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_984b277318d8_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文
第二条　本省行政区域内公路（包括公路桥梁、公路隧道和公路渡口）的规划、建设、养护、经营、使用和管理，适用本条例。
地域和事项 · 「本省行政区域内公路（包括公路桥梁、公路隧道和公路渡口）的规划、建设、养护、经营、使用和管理，适用本条例。」
-/
def domain_98c9515980b5_2 : Domain := ⟨"广东省", "", "公路（包括公路桥梁、公路隧道和公路渡口）的规划、建设、养护、经营、使用和管理", false⟩
def check_98c9515980b5_2 := route domain_98c9515980b5_2
theorem rule_98c9515980b5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_98c9515980b5_2 p c fact other = .included ↔ territory domain_98c9515980b5_2 p c ∧
    fact domain_98c9515980b5_2.subject = .yes ∧ (domain_98c9515980b5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_98c9515980b5_2 p c fact other
example : check_98c9515980b5_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_98c9515980b5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_98c9515980b5_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文
第二条　本条例适用于本省行政区域内养老服务及其监督管理工作。
本条例所称养老服务，是指在家庭成员承担赡养、扶养义务的基础上，由政府和社会为老年人提供的生活照料、家政服务、医疗保健、康复护理、精神慰藉、文体娱乐、紧急救援、临终关怀等服务。
地域和事项 · 「本条例适用于本省行政区域内养老服务及其监督管理工作。」
-/
def domain_5097f06455cc_2 : Domain := ⟨"广东省", "", "养老服务及其监督管理工作", false⟩
def check_5097f06455cc_2 := route domain_5097f06455cc_2
theorem rule_5097f06455cc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5097f06455cc_2 p c fact other = .included ↔ territory domain_5097f06455cc_2 p c ∧
    fact domain_5097f06455cc_2.subject = .yes ∧ (domain_5097f06455cc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5097f06455cc_2 p c fact other
example : check_5097f06455cc_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_5097f06455cc_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5097f06455cc_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a4905d0c1738f
原文
第三条　在本省行政区域内从事农业机械生产、销售、维修、使用和管理活动，适用本条例。
地域和事项 · 「在本省行政区域内从事农业机械生产、销售、维修、使用和管理活动，适用本条例。」
-/
def domain_4180d4cc159d_3 : Domain := ⟨"广东省", "", "从事农业机械生产、销售、维修、使用和管理活动", false⟩
def check_4180d4cc159d_3 := route domain_4180d4cc159d_3
theorem rule_4180d4cc159d_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4180d4cc159d_3 p c fact other = .included ↔ territory domain_4180d4cc159d_3 p c ∧
    fact domain_4180d4cc159d_3.subject = .yes ∧ (domain_4180d4cc159d_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_4180d4cc159d_3 p c fact other
example : check_4180d4cc159d_3 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_4180d4cc159d_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4180d4cc159d_3 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457286df1db2
原文
第二条　本条例适用于本省行政区域内农村公路的规划、建设、养护、管理和运营及其相关工作。
地域和事项 · 「本条例适用于本省行政区域内农村公路的规划、建设、养护、管理和运营及其相关工作。」
-/
def domain_03304b9e1c24_2 : Domain := ⟨"广东省", "", "农村公路的规划、建设、养护、管理和运营及其相关工作", false⟩
def check_03304b9e1c24_2 := route domain_03304b9e1c24_2
theorem rule_03304b9e1c24_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_03304b9e1c24_2 p c fact other = .included ↔ territory domain_03304b9e1c24_2 p c ∧
    fact domain_03304b9e1c24_2.subject = .yes ∧ (domain_03304b9e1c24_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_03304b9e1c24_2 p c fact other
example : check_03304b9e1c24_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_03304b9e1c24_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_03304b9e1c24_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285733a81686
原文
第二条　本条例适用于本省行政区域内农村集体资产的管理活动。
本条例所称农村集体资产，是指属于农村集体经济组织成员集体所有的资产。
乡镇人民政府改为街道办事处或者村民委员会改为居民委员会后，属于农村集体所有的资产的管理，依照本条例执行。
地域和事项 · 「本条例适用于本省行政区域内农村集体资产的管理活动。」
-/
def domain_4726bd58a5b3_2 : Domain := ⟨"广东省", "", "农村集体资产的管理活动", false⟩
def check_4726bd58a5b3_2 := route domain_4726bd58a5b3_2
theorem rule_4726bd58a5b3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4726bd58a5b3_2 p c fact other = .included ↔ territory domain_4726bd58a5b3_2 p c ∧
    fact domain_4726bd58a5b3_2.subject = .yes ∧ (domain_4726bd58a5b3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4726bd58a5b3_2 p c fact other
example : check_4726bd58a5b3_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_4726bd58a5b3_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4726bd58a5b3_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省制造业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d73181204133c
原文
第二条　本条例适用于本省行政区域内制造业产业发展与平台建设、投资促进与企业发展、要素配置、服务保障等与制造业高质量发展相关的活动。
地域和事项 · 「本条例适用于本省行政区域内制造业产业发展与平台建设、投资促进与企业发展、要素配置、服务保障等与制造业高质量发展相关的活动。」
-/
def domain_6c2d48c4bdde_2 : Domain := ⟨"广东省", "", "制造业产业发展与平台建设、投资促进与企业发展、要素配置、服务保障等与制造业高质量发展相关的活动", false⟩
def check_6c2d48c4bdde_2 := route domain_6c2d48c4bdde_2
theorem rule_6c2d48c4bdde_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6c2d48c4bdde_2 p c fact other = .included ↔ territory domain_6c2d48c4bdde_2 p c ∧
    fact domain_6c2d48c4bdde_2.subject = .yes ∧ (domain_6c2d48c4bdde_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6c2d48c4bdde_2 p c fact other
example : check_6c2d48c4bdde_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_6c2d48c4bdde_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6c2d48c4bdde_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd070e3c1eeb
原文
第二条　本条例适用于本省行政区域内动物防疫及其监督管理活动。
本条例所称动物防疫，是指动物疫病的预防、控制、诊疗、净化、消灭和动物、动物产品的检疫，以及病死动物、病害动物产品的无害化处理。
进出境动物、动物产品的检疫，按照《中华人民共和国进出境动植物检疫法》的规定执行。
地域和事项 · 「本条例适用于本省行政区域内动物防疫及其监督管理活动。」
-/
def domain_6697d04bee62_2 : Domain := ⟨"广东省", "", "动物防疫及其监督管理活动", false⟩
def check_6697d04bee62_2 := route domain_6697d04bee62_2
theorem rule_6697d04bee62_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6697d04bee62_2 p c fact other = .included ↔ territory domain_6697d04bee62_2 p c ∧
    fact domain_6697d04bee62_2.subject = .yes ∧ (domain_6697d04bee62_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6697d04bee62_2 p c fact other
example : check_6697d04bee62_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_6697d04bee62_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6697d04bee62_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文
第九条　人力资源社会保障行政部门实施劳动保障监察，履行下列职责：
（一）宣传劳动保障法律、法规和规章，引导、督促用人单位贯彻执行；
（二）检查用人单位遵守劳动保障法律、法规和规章的情况；
（三）受理对违反劳动保障法律、法规或者规章的行为的举报、投诉；
（四）依法纠正和查处违反劳动保障法律、法规或者规章的行为。
县级以上人力资源社会保障行政部门设立的劳动保障监察机构和人力资源社会保障行政部门依法委托实施劳动保障监察的组织（以下统称劳动保障监察机构）具体负责劳动保障监察工作。
分项义务 · 「人力资源社会保障行政部门实施劳动保障监察，履行下列职责：」
-/
def check_65bb8addd3c0_9 := review .obligation 4
theorem rule_65bb8addd3c0_9 (xs : List Item) :
    check_65bb8addd3c0_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_65bb8addd3c0_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_65bb8addd3c0_9 (List.replicate 4 .yes) = .clear := by decide
example : check_65bb8addd3c0_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_65bb8addd3c0_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文
第三十七条　投诉文书应当载明下列事项：
（一）投诉人的姓名、身份证件号码、法律文书指定送达地址和联系电话；
（二）被投诉用人单位的名称、住所、联系电话；
（三）劳动保障合法权益受到侵害的事实和明确、具体的投诉请求。
投诉文书还可以载明证据和证据来源、证人姓名和联系方式等。
分项义务 · 「投诉文书应当载明下列事项：」
-/
def check_65bb8addd3c0_37 := review .obligation 3
theorem rule_65bb8addd3c0_37 (xs : List Item) :
    check_65bb8addd3c0_37 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_65bb8addd3c0_37 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_65bb8addd3c0_37 (List.replicate 3 .yes) = .clear := by decide
example : check_65bb8addd3c0_37 (List.replicate 3 .unknown) = .pending := by decide
example : check_65bb8addd3c0_37 (List.replicate 2 .no) = .wrongCount := by decide

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文
第四十三条　有下列情形之一的，人力资源社会保障行政部门应当终止调解：
（一）一方当事人拒绝继续调解的；
（二）经调解无法达成一致意见的；
（三）人力资源社会保障行政部门认为应当终止调解的其他情形。
调解终止后，人力资源社会保障行政部门应当继续按照劳动保障监察程序进行处理。
列举情形之一 · 「有下列情形之一的，人力资源社会保障行政部门应当终止调解：」
-/
def check_65bb8addd3c0_43 := review .alternative 3
theorem rule_65bb8addd3c0_43 (xs : List Item) :
    check_65bb8addd3c0_43 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_65bb8addd3c0_43 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_65bb8addd3c0_43 (List.replicate 3 .no) = .clear := by decide
example : check_65bb8addd3c0_43 (List.replicate 3 .unknown) = .pending := by decide
example : check_65bb8addd3c0_43 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文
第四十六条　经立案调查后发现有下列情形之一的，人力资源社会保障行政部门可以撤销立案：
（一）违法事实不成立的；
（二）违法行为已经改正，依法可以不予处罚的；
（三）投诉不符合规定的受理条件但已经立案的；
（四）投诉案件投诉人撤回投诉的；
（五）经人力资源社会保障行政部门调解达成一致意见，已当场全部履行或者置换劳动争议仲裁调解书的；
（六）法律、法规和规章规定的其他情形。
投诉案件撤销立案的，应当告知投诉人。
列举情形之一 · 「经立案调查后发现有下列情形之一的，人力资源社会保障行政部门可以撤销立案：」
-/
def check_65bb8addd3c0_46 := review .alternative 6
theorem rule_65bb8addd3c0_46 (xs : List Item) :
    check_65bb8addd3c0_46 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_65bb8addd3c0_46 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_65bb8addd3c0_46 (List.replicate 6 .no) = .clear := by decide
example : check_65bb8addd3c0_46 (List.replicate 6 .unknown) = .pending := by decide
example : check_65bb8addd3c0_46 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《广东省医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceddc30eca
原文
第三条　本省行政区域内医疗废物的收集、运送、贮存、处置以及监督管理等活动，适用本条例。
地域和事项 · 「本省行政区域内医疗废物的收集、运送、贮存、处置以及监督管理等活动，适用本条例。」
-/
def domain_2ea226a6781a_3 : Domain := ⟨"广东省", "", "医疗废物的收集、运送、贮存、处置以及监督管理等活动", false⟩
def check_2ea226a6781a_3 := route domain_2ea226a6781a_3
theorem rule_2ea226a6781a_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2ea226a6781a_3 p c fact other = .included ↔ territory domain_2ea226a6781a_3 p c ∧
    fact domain_2ea226a6781a_3.subject = .yes ∧ (domain_2ea226a6781a_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_2ea226a6781a_3 p c fact other
example : check_2ea226a6781a_3 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_2ea226a6781a_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2ea226a6781a_3 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b6960b9f43ccc
原文
第二条　本条例适用于本省行政区域内华侨合法权益保护活动。
本条例所称华侨，是指定居在国外的中国公民。
地域和事项 · 「本条例适用于本省行政区域内华侨合法权益保护活动。」
-/
def domain_09e86461a432_2 : Domain := ⟨"广东省", "", "华侨合法权益保护活动", false⟩
def check_09e86461a432_2 := route domain_09e86461a432_2
theorem rule_09e86461a432_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_09e86461a432_2 p c fact other = .included ↔ territory domain_09e86461a432_2 p c ∧
    fact domain_09e86461a432_2.subject = .yes ∧ (domain_09e86461a432_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_09e86461a432_2 p c fact other
example : check_09e86461a432_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_09e86461a432_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_09e86461a432_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8c061280b
原文
第三条　本条例适用于本省行政区域内的国有、集体企业及其控股企业厂务公开的活动。
地域和事项 · 「本条例适用于本省行政区域内的国有、集体企业及其控股企业厂务公开的活动。」
-/
def domain_49e727816ee5_3 : Domain := ⟨"广东省", "", "的国有、集体企业及其控股企业厂务公开的活动", false⟩
def check_49e727816ee5_3 := route domain_49e727816ee5_3
theorem rule_49e727816ee5_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_49e727816ee5_3 p c fact other = .included ↔ territory domain_49e727816ee5_3 p c ∧
    fact domain_49e727816ee5_3.subject = .yes ∧ (domain_49e727816ee5_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_49e727816ee5_3 p c fact other
example : check_49e727816ee5_3 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_49e727816ee5_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_49e727816ee5_3 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac543303ff9
原文
第二条　本条例适用于本省行政区域内历史文化名城、名镇、名村的保护与管理。
地域和事项 · 「本条例适用于本省行政区域内历史文化名城、名镇、名村的保护与管理。」
-/
def domain_4d2c208bd80d_2 : Domain := ⟨"广东省", "", "历史文化名城、名镇、名村的保护与管理", false⟩
def check_4d2c208bd80d_2 := route domain_4d2c208bd80d_2
theorem rule_4d2c208bd80d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4d2c208bd80d_2 p c fact other = .included ↔ territory domain_4d2c208bd80d_2 p c ∧
    fact domain_4d2c208bd80d_2.subject = .yes ∧ (domain_4d2c208bd80d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4d2c208bd80d_2 p c fact other
example : check_4d2c208bd80d_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_4d2c208bd80d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4d2c208bd80d_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac543303ff9
原文
第十九条　经依法批准的保护规划不得擅自修改。有下列情形之一，确需修改保护规划的，组织编制机关应当向原审批机关提出专题报告，经同意后，方可进行修改：
（一）新发现重要历史文化遗存，或者历史文化遗存与环境发生重大变化，经评估确需修改保护规划的；
（二）因行政区划调整确需修改保护规划的；
（三）涉及公共利益的重大工程建设确需修改保护规划的；
（四）因生态环境保护、消防安全管理确需修改保护规划的；
（五）依法应当修改保护规划的其他情形。
修改后的保护规划，应当依照原审批程序执行，并按照规定公布和备案。
列举情形之一 · 「有下列情形之一，确需修改保护规划的，组织编制机关应当向原审批机关提出专题报告，经同意后，方可进行修改：」
-/
def check_4d2c208bd80d_19 := review .alternative 5
theorem rule_4d2c208bd80d_19 (xs : List Item) :
    check_4d2c208bd80d_19 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_4d2c208bd80d_19 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_4d2c208bd80d_19 (List.replicate 5 .no) = .clear := by decide
example : check_4d2c208bd80d_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_4d2c208bd80d_19 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《广东省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7db4e7e0ffe
原文
第四条　县级以上反走私综合治理工作机构负责反走私综合治理的组织协调、指导监督、检查评估等工作，具体履行下列职责：
（一）拟订并组织实施反走私综合治理工作规划，研究部署反走私综合治理工作，协调解决有关问题；
（二）组织开展反走私综合治理专项行动和重点整治，协调、督促相关部门查处跨地区、跨部门走私案件；
（三）建立健全资源共享、通报会商、联合检查、执法协作、应急处置等机制；
（四）组织开展反走私综合治理区域合作；
（五）组织开展反走私综合治理信息化和基础设施建设等工作；
（六）组织开展反走私综合治理宣传教育工作；
（七）承办本级人民政府和上级反走私综合治理工作机构交办的其他事项。
分项义务 · 「县级以上反走私综合治理工作机构负责反走私综合治理的组织协调、指导监督、检查评估等工作，具体履行下列职责：」
-/
def check_88046a98248f_4 := review .obligation 7
theorem rule_88046a98248f_4 (xs : List Item) :
    check_88046a98248f_4 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_88046a98248f_4 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_88046a98248f_4 (List.replicate 7 .yes) = .clear := by decide
example : check_88046a98248f_4 (List.replicate 7 .unknown) = .pending := by decide
example : check_88046a98248f_4 (List.replicate 6 .no) = .wrongCount := by decide

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文
第二条　本条例适用于本省行政区域内司法鉴定机构、司法鉴定人开展鉴定执业活动以及对其监督管理。
本条例所称司法鉴定机构、司法鉴定人是指经省人民政府司法行政部门依法登记，从事鉴定业务的机构和人员。
地域和事项 · 「本条例适用于本省行政区域内司法鉴定机构、司法鉴定人开展鉴定执业活动以及对其监督管理。」
-/
def domain_30a0141263f9_2 : Domain := ⟨"广东省", "", "司法鉴定机构、司法鉴定人开展鉴定执业活动以及对其监督管理", false⟩
def check_30a0141263f9_2 := route domain_30a0141263f9_2
theorem rule_30a0141263f9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_30a0141263f9_2 p c fact other = .included ↔ territory domain_30a0141263f9_2 p c ∧
    fact domain_30a0141263f9_2.subject = .yes ∧ (domain_30a0141263f9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_30a0141263f9_2 p c fact other
example : check_30a0141263f9_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_30a0141263f9_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_30a0141263f9_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文
第十四条　司法鉴定机构应当履行下列职责：
（一）依法接受鉴定委托，按照登记的业务范围指派本机构相应的司法鉴定人实施鉴定并按时完成；
（二）加强对司法鉴定人和其他工作人员依法依规实施鉴定相关活动的监督管理；
（三）加强司法鉴定人员队伍建设，建立完善教育培训和业务考评制度；
（四）建立并落实鉴定委托受理、鉴定材料管理、组织实施鉴定、复核监督、档案管理、设备管理、财务管理、投诉处理、责任追究等管理制度；
（五）接受司法行政部门和司法鉴定协会的监督管理，配合调查、处理涉及本机构的举报、投诉、信访、舆情，如实提供有关情况和材料，并对本机构人员提供材料的真实性进行审核；
（六）发现有违法违规事项或者线索的，及时向司法行政部门、公安机关等单位报告；
（七）法律、法规规定的其他职责。
分项义务 · 「司法鉴定机构应当履行下列职责：」
-/
def check_30a0141263f9_14 := review .obligation 7
theorem rule_30a0141263f9_14 (xs : List Item) :
    check_30a0141263f9_14 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_30a0141263f9_14 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_30a0141263f9_14 (List.replicate 7 .yes) = .clear := by decide
example : check_30a0141263f9_14 (List.replicate 7 .unknown) = .pending := by decide
example : check_30a0141263f9_14 (List.replicate 6 .no) = .wrongCount := by decide

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文
第二十一条　司法鉴定机构有下列情形之一，应当依法办理注销登记手续：
（一）宣告解散或者无正当理由停止执业超过一年的；
（二）司法鉴定许可证有效期届满未申请延续或者未通过延续审核的；
（三）交由设立组织以外的机构或者个人控制的；
（四）设立组织依法终止且没有法人或者其他组织承继其权利义务的；
（五）法律、法规规定的其他情形。
司法鉴定机构登记事项发生变化不再符合登记条件的，应当在六个月内补足；逾期未补足的，应当依法办理注销登记手续。未补足之前不得开展执业活动。
列举情形之一 · 「司法鉴定机构有下列情形之一，应当依法办理注销登记手续：」
-/
def check_30a0141263f9_21 := review .alternative 5
theorem rule_30a0141263f9_21 (xs : List Item) :
    check_30a0141263f9_21 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_30a0141263f9_21 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_30a0141263f9_21 (List.replicate 5 .no) = .clear := by decide
example : check_30a0141263f9_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_30a0141263f9_21 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文
第二十二条　司法鉴定人有下列情形之一，应当依法办理注销登记手续：
（一）无正当理由停止执业超过一年的；
（二）出现本条例第十七条第一项、第二项、第五项情形的；
（三）司法鉴定人执业证有效期届满未申请延续或者未通过延续审核的；
（四）所在单位不同意其兼职从事鉴定业务的；
（五）死亡或者丧失鉴定能力的；
（六）法律、法规规定的其他情形。
司法鉴定人登记事项、行业规定等发生变化或者相关行业执业资格被注销，不再符合登记条件的，应当在六个月内补足；逾期未补足的，应当依法办理注销登记手续。未补足之前不得开展执业活动。
司法鉴定人执业的司法鉴定机构被注销登记的，不得开展执业活动；无正当理由六个月内未转入其他司法鉴定机构的，应当依法办理注销登记手续。
列举情形之一 · 「司法鉴定人有下列情形之一，应当依法办理注销登记手续：」
-/
def check_30a0141263f9_22 := review .alternative 6
theorem rule_30a0141263f9_22 (xs : List Item) :
    check_30a0141263f9_22 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_30a0141263f9_22 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_30a0141263f9_22 (List.replicate 6 .no) = .clear := by decide
example : check_30a0141263f9_22 (List.replicate 6 .unknown) = .pending := by decide
example : check_30a0141263f9_22 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文
第三十条　司法鉴定机构与委托人签订的鉴定委托书应当载明下列事项：
（一）委托人、司法鉴定机构的基本信息；
（二）委托鉴定的事项、用途、要求、时限和是否重新鉴定，鉴定事项应当与司法鉴定执业分类规定相符；
（三）鉴定事项涉及的基本情况；
（四）鉴定材料目录和数量，以及鉴定完成后鉴定材料的处理和保管期限等；
（五）鉴定的收费项目、收费标准、收费方式、收费金额，终止鉴定的退费计算方法，出庭作证费用标准以及收取方式；
（六）鉴定风险；
（七）回避事项；
（八）鉴定意见书送达方式；
（九）双方的权利义务等其他需要载明的事项。
办案机关以出具司法鉴定委托函的形式委托的，司法鉴定机构出具司法鉴定接受委托函，视为已签订委托书。司法鉴定委托函和接受委托函标准文书格式，由省人民政府司法行政部门会同省高级人民法院、省人民检察院、省公安厅制定。
鉴定过程中，委托事项需要确认或者变更的，双方应当以书面形式予以明确。
分项义务 · 「司法鉴定机构与委托人签订的鉴定委托书应当载明下列事项：」
-/
def check_30a0141263f9_30 := review .obligation 9
theorem rule_30a0141263f9_30 (xs : List Item) :
    check_30a0141263f9_30 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_30a0141263f9_30 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_30a0141263f9_30 (List.replicate 9 .yes) = .clear := by decide
example : check_30a0141263f9_30 (List.replicate 9 .unknown) = .pending := by decide
example : check_30a0141263f9_30 (List.replicate 8 .no) = .wrongCount := by decide

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文
第三十二条　司法鉴定机构具有下列情形之一，应当回避：
（一）本机构或者设立组织是当事人的；
（二）本机构或者设立组织与当事人、鉴定事项涉及的案件有利害关系的；
（三）本机构负责人依法应当回避的；
（四）法律、法规规定的其他情形。
司法鉴定机构回避的，应当向委托人书面说明理由并退还鉴定材料和鉴定费用。
列举情形之一 · 「司法鉴定机构具有下列情形之一，应当回避：」
-/
def check_30a0141263f9_32 := review .alternative 4
theorem rule_30a0141263f9_32 (xs : List Item) :
    check_30a0141263f9_32 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_30a0141263f9_32 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_30a0141263f9_32 (List.replicate 4 .no) = .clear := by decide
example : check_30a0141263f9_32 (List.replicate 4 .unknown) = .pending := by decide
example : check_30a0141263f9_32 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文
第三十三条　司法鉴定人具有下列情形之一，应当回避：
（一）本人是当事人或者是当事人、诉讼代理人的近亲属的；
（二）本人或者其近亲属与当事人、诉讼代理人、鉴定事项涉及的案件有利害关系的；
（三）担任过本案陪审员、辩护人、诉讼代理人、证人、翻译人员的；
（四）对同一鉴定事项提供过书面咨询意见、参加过同一鉴定事项的鉴定或者质证的；
（五）法律、法规规定的其他情形。
司法鉴定机构可以根据司法鉴定人的申请或者委托人、相关利害关系人的建议，决定司法鉴定人的回避。
委托人对回避决定有异议的，可以撤销鉴定委托。
列举情形之一 · 「司法鉴定人具有下列情形之一，应当回避：」
-/
def check_30a0141263f9_33 := review .alternative 5
theorem rule_30a0141263f9_33 (xs : List Item) :
    check_30a0141263f9_33 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_30a0141263f9_33 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_30a0141263f9_33 (List.replicate 5 .no) = .clear := by decide
example : check_30a0141263f9_33 (List.replicate 5 .unknown) = .pending := by decide
example : check_30a0141263f9_33 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文
第四十二条　有下列情形之一，司法鉴定机构可以根据委托人的要求进行补充鉴定：
（一）原委托鉴定事项有遗漏的；
（二）委托人就原委托鉴定事项提供新的鉴定材料的；
（三）其他需要补充鉴定的情形。
补充鉴定是原委托鉴定的组成部分，应当由原司法鉴定人进行。原司法鉴定人被注销登记或者变更执业机构、无法取得联系的，由司法鉴定机构书面说明情况，并另行指定符合条件的其他司法鉴定人进行。
列举情形之一 · 「有下列情形之一，司法鉴定机构可以根据委托人的要求进行补充鉴定：」
-/
def check_30a0141263f9_42 := review .alternative 3
theorem rule_30a0141263f9_42 (xs : List Item) :
    check_30a0141263f9_42 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_30a0141263f9_42 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_30a0141263f9_42 (List.replicate 3 .no) = .clear := by decide
example : check_30a0141263f9_42 (List.replicate 3 .unknown) = .pending := by decide
example : check_30a0141263f9_42 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文
第五十九条　投诉事项有下列情形之一，司法行政部门不予受理：
（一）投诉事项已经司法行政部门处理，且没有新的事实和证据的；
（二）投诉事项或者其处理结果进入行政复议、诉讼程序的；
（三）投诉事项的处理结果经行政复议、行政诉讼结案，且没有新的事实和证据的；
（四）对办案机关是否采信鉴定意见有异议的；
（五）仅对鉴定意见有异议的；
（六）对司法鉴定程序规则以及司法鉴定标准、技术操作规范的规定有异议的；
（七）投诉事项不属于违反司法鉴定管理规定的；
（八）法律、法规规定的其他情形。
受理或者不予受理决定、投诉处理答复应当在规定期限内书面告知投诉人。
列举情形之一 · 「投诉事项有下列情形之一，司法行政部门不予受理：」
-/
def check_30a0141263f9_59 := review .alternative 8
theorem rule_30a0141263f9_59 (xs : List Item) :
    check_30a0141263f9_59 xs = .matched ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 8 xs
example : check_30a0141263f9_59 (.yes :: List.replicate 7 .unknown) = .matched := by decide
example : check_30a0141263f9_59 (List.replicate 8 .no) = .clear := by decide
example : check_30a0141263f9_59 (List.replicate 8 .unknown) = .pending := by decide
example : check_30a0141263f9_59 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《广东省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c9938da466568
原文
第九条　市场开业应当符合下列要求：
（一）市场开业前，市场建筑应当经竣工验收合格；依法需经消防设计审查、消防验收或者备案的，应当经住房城乡建设主管部门消防设计审查合格、验收合格或者报备案；依法需经消防安全检查才能投入使用、营业的，还应当经消防救援机构许可；
（二）农产品批发市场应当按照规定设立或者委托检测机构，对进场销售的农产品质量安全状况进行抽查检测；
（三）经营活禽的市场，应当按照《中华人民共和国动物防疫法》等法律法规执行；
（四）法律法规规定的其他条件。
分项义务 · 「市场开业应当符合下列要求：」
-/
def check_a240eddbb710_9 := review .obligation 4
theorem rule_a240eddbb710_9 (xs : List Item) :
    check_a240eddbb710_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_a240eddbb710_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_a240eddbb710_9 (List.replicate 4 .yes) = .clear := by decide
example : check_a240eddbb710_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_a240eddbb710_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《广东省商品房预售管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284216cf0198
原文
第六条　预售商品房时，应当取得商品房预售许可证。取得商品房预售许可
证应当具备下列条件：
（一）预售人已取得房地产开发资质证书、营业执照；
（二）按照土地管理部门有关规定交付土地使用权出让金，已取得土地使用权证书；
（三）持有建设工程规划许可证和建设工程施工许可证，并已办理建设工程质量和安全监督手续；
（四）已确定施工进度和竣工交付使用时间；
（五）三层以下的商品房项目已完成基础和结构工程；四层以上的商品房项目，有地下室工程的，已完成基础和首层结构工程，无地下室工程的，已完成基础和四层结构工程；
（六）已在项目所在地商业银行开设商品房预售款专用账户；
（七）预售商品房项目及其土地使用权未设定他项权；
（八）法律、法规规定的其他条件。
省建设行政主管部门可根据市场供求状况，在不低于前款第五项规定的条件下，对商品房预售项目工程形象进度进行调整，报省人民政府批准后实施。
分项义务 · 「取得商品房预售许可证应当具备下列条件：」
-/
def check_104061040fa4_6 := review .obligation 8
theorem rule_104061040fa4_6 (xs : List Item) :
    check_104061040fa4_6 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_104061040fa4_6 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_104061040fa4_6 (List.replicate 8 .yes) = .clear := by decide
example : check_104061040fa4_6 (List.replicate 8 .unknown) = .pending := by decide
example : check_104061040fa4_6 (List.replicate 7 .no) = .wrongCount := by decide

/- 《广东省国防教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c016532b8253701d3
原文
第二条　本条例适用于本省行政区域内的国防教育。
地域和事项 · 「本条例适用于本省行政区域内的国防教育。」
-/
def domain_39cdaeadabad_2 : Domain := ⟨"广东省", "", "的国防教育", false⟩
def check_39cdaeadabad_2 := route domain_39cdaeadabad_2
theorem rule_39cdaeadabad_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_39cdaeadabad_2 p c fact other = .included ↔ territory domain_39cdaeadabad_2 p c ∧
    fact domain_39cdaeadabad_2.subject = .yes ∧ (domain_39cdaeadabad_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_39cdaeadabad_2 p c fact other
example : check_39cdaeadabad_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_39cdaeadabad_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_39cdaeadabad_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6ed142614
原文
第二条　本条例适用于本省行政区域内地名的管理。
地域和事项 · 「本条例适用于本省行政区域内地名的管理。」
-/
def domain_de589094c9ee_2 : Domain := ⟨"广东省", "", "地名的管理", false⟩
def check_de589094c9ee_2 := route domain_de589094c9ee_2
theorem rule_de589094c9ee_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_de589094c9ee_2 p c fact other = .included ↔ territory domain_de589094c9ee_2 p c ∧
    fact domain_de589094c9ee_2.subject = .yes ∧ (domain_de589094c9ee_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_de589094c9ee_2 p c fact other
example : check_de589094c9ee_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_de589094c9ee_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_de589094c9ee_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6ed142614
原文
第八条　地名的命名应当遵循下列原则：
（一）不得损害国家主权、领土完整、民族尊严和破坏社会和谐；
（二）符合城乡规划要求，反映当地历史、地理、文化和地方特色；
（三）尊重群众意愿，与有关各方协商一致。
分项义务 · 「地名的命名应当遵循下列原则：」
-/
def check_de589094c9ee_8 := review .obligation 3
theorem rule_de589094c9ee_8 (xs : List Item) :
    check_de589094c9ee_8 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_de589094c9ee_8 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_de589094c9ee_8 (List.replicate 3 .yes) = .clear := by decide
example : check_de589094c9ee_8 (List.replicate 3 .unknown) = .pending := by decide
example : check_de589094c9ee_8 (List.replicate 2 .no) = .wrongCount := by decide

/- 《广东省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6ed142614
原文
第九条　地名的命名应当符合下列要求：
（一）省内重要的自然地理实体名称，同一县（市、区）内的乡、镇、街道办事处名称，同一乡、镇内自然村名称，同一城镇内的路、街、巷、建筑物、住宅区名称，不应重名、同音；
（二）不得以著名的山脉、河流等自然地理实体名称作行政区划名称；自然地理实体的范围超出本行政区域的，不得以其名称作本行政区域名称；
（三）乡、镇名称应当与其政府驻地名称一致，街道办事处名称应当与所在街巷名称一致；
（四）道路、街巷、住宅区应当按照层次化、序列化、规范化的要求予以命名；
（五）以地名命名的台、站、港口、码头、机场、水库、矿山、大中型企业等名称应当与所在地的名称一致；
（六）一般不以人名作地名，禁止使用国家领导人的名字、外国人名、外国地名作地名。
分项义务 · 「地名的命名应当符合下列要求：」
-/
def check_de589094c9ee_9 := review .obligation 6
theorem rule_de589094c9ee_9 (xs : List Item) :
    check_de589094c9ee_9 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_de589094c9ee_9 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_de589094c9ee_9 (List.replicate 6 .yes) = .clear := by decide
example : check_de589094c9ee_9 (List.replicate 6 .unknown) = .pending := by decide
example : check_de589094c9ee_9 (List.replicate 5 .no) = .wrongCount := by decide

/- 《广东省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6ed142614
原文
第十条　地名的命名应当符合下列规范：
（一）使用规范的汉字，避免使用生僻或易产生歧义的字；
（二）地名应当由专名和通名两部分组成，通名用字应当能真实地反映其实体的属性(类别)；
（三）不得使用单纯序数作地名；
（四）禁止使用重叠通名。
分项义务 · 「地名的命名应当符合下列规范：」
-/
def check_de589094c9ee_10 := review .obligation 4
theorem rule_de589094c9ee_10 (xs : List Item) :
    check_de589094c9ee_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_de589094c9ee_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_de589094c9ee_10 (List.replicate 4 .yes) = .clear := by decide
example : check_de589094c9ee_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_de589094c9ee_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《广东省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6ed142614
原文
第二十八条　地名类图（册）上应当准确使用标准地名。
公开出版有广东省行政区域范围内各类地名的地名图、地名图册、地名图集（包括电子版本）等专题图（册），属于全省性的，出版单位应当在出版前报省地名主管部门审核；属于地区性的，报所在地地名主管部门审核。
办理地名类图（册）审核手续，应当提交下列材料：
（一）地名类图（册）核准申请书；
（二）试制样图（册）；
（三）编制地名类图（册）所使用的资料说明。
地名主管部门应当自受理申请之日起一个月内作出是否准予许可的决定。
分项义务 · 「办理地名类图（册）审核手续，应当提交下列材料：」
-/
def check_de589094c9ee_28 := review .obligation 3
theorem rule_de589094c9ee_28 (xs : List Item) :
    check_de589094c9ee_28 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_de589094c9ee_28 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_de589094c9ee_28 (List.replicate 3 .yes) = .clear := by decide
example : check_de589094c9ee_28 (List.replicate 3 .unknown) = .pending := by decide
example : check_de589094c9ee_28 (List.replicate 2 .no) = .wrongCount := by decide

/- 《广东省地理标志条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533b37dcb7c49
原文
第二条　本条例适用于本省行政区域内地理标志的运用、保护、管理和服务等活动。
本条例所称地理标志，是指标示产品来源于某一特定地区，该产品的特定质量、信誉或者其他特征，主要由该地区的自然因素或者历史人文因素所决定的标志。
地理标志的申请、登记或者注册、变更、撤销，以及地理标志专用标志使用的申请按照国家有关规定执行。
地域和事项 · 「本条例适用于本省行政区域内地理标志的运用、保护、管理和服务等活动。」
-/
def domain_10d10634e36c_2 : Domain := ⟨"广东省", "", "地理标志的运用、保护、管理和服务等活动", false⟩
def check_10d10634e36c_2 := route domain_10d10634e36c_2
theorem rule_10d10634e36c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_10d10634e36c_2 p c fact other = .included ↔ territory domain_10d10634e36c_2 p c ∧
    fact domain_10d10634e36c_2.subject = .yes ∧ (domain_10d10634e36c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_10d10634e36c_2 p c fact other
example : check_10d10634e36c_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_10d10634e36c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_10d10634e36c_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文
第二条　本条例适用于本省行政区域内城乡生活垃圾的源头减量、投放、清扫、收集、运输、处理及相关管理等活动。
本条例所称生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物。
地域和事项 · 「本条例适用于本省行政区域内城乡生活垃圾的源头减量、投放、清扫、收集、运输、处理及相关管理等活动。」
-/
def domain_f58a6e422c0b_2 : Domain := ⟨"广东省", "", "城乡生活垃圾的源头减量、投放、清扫、收集、运输、处理及相关管理等活动", false⟩
def check_f58a6e422c0b_2 := route domain_f58a6e422c0b_2
theorem rule_f58a6e422c0b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f58a6e422c0b_2 p c fact other = .included ↔ territory domain_f58a6e422c0b_2 p c ∧
    fact domain_f58a6e422c0b_2.subject = .yes ∧ (domain_f58a6e422c0b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f58a6e422c0b_2 p c fact other
example : check_f58a6e422c0b_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_f58a6e422c0b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f58a6e422c0b_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文
第二十八条　收集、运输生活垃圾的单位应当遵守下列规定：
（一）按时分类收集生活垃圾；
（二）将生活垃圾分类运输至符合规定的转运或者处理设施、站点；
（三）配备使用符合标准的运输车辆密闭化运输生活垃圾，在运输过程中不得擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧生活垃圾或者滴漏污水；
（四）生活垃圾运输线路应当避开饮用水水源一级保护区；
（五）不得混合收集、运输已分类的生活垃圾，不得将危险废物、医疗废物、工业固体废物、建筑垃圾、农业固体废物等混入生活垃圾；
（六）不得擅自跨省、跨地级以上市转移生活垃圾。
生活垃圾收集、运输单位发现交运的生活垃圾不符合分类标准的，可以告知生活垃圾分类投放管理责任人改正；拒不改正的，应当报告环境卫生主管部门。
分项义务 · 「收集、运输生活垃圾的单位应当遵守下列规定：」
-/
def check_f58a6e422c0b_28 := review .obligation 6
theorem rule_f58a6e422c0b_28 (xs : List Item) :
    check_f58a6e422c0b_28 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f58a6e422c0b_28 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f58a6e422c0b_28 (List.replicate 6 .yes) = .clear := by decide
example : check_f58a6e422c0b_28 (List.replicate 6 .unknown) = .pending := by decide
example : check_f58a6e422c0b_28 (List.replicate 5 .no) = .wrongCount := by decide

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文
第三十条　生活垃圾处理单位应当遵守下列规定：
（一）按照规定的分类标准接收、处理生活垃圾；
（二）保持生活垃圾处理设施、设备正常运行，严格按照工程技术规范、操作规程、污染控制标准处理生活垃圾以及处理过程中产生的废水、废气、废渣等；
（三）建立处理台账，记录每日生活垃圾的运输单位、种类、数量，并定期向所在地的县级人民政府环境卫生主管部门报送数据；
（四）按照国家有关规定，安装使用监测设备，实时监测污染物的排放情况，将污染排放数据实时公开，监测设备应当与所在地生态环境主管部门的监控设备联网；
（五）制定应对设施故障、事故等突发事件的应急预案；
（六）国家和省有关生活垃圾处理的其他规定。
分项义务 · 「生活垃圾处理单位应当遵守下列规定：」
-/
def check_f58a6e422c0b_30 := review .obligation 6
theorem rule_f58a6e422c0b_30 (xs : List Item) :
    check_f58a6e422c0b_30 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f58a6e422c0b_30 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f58a6e422c0b_30 (List.replicate 6 .yes) = .clear := by decide
example : check_f58a6e422c0b_30 (List.replicate 6 .unknown) = .pending := by decide
example : check_f58a6e422c0b_30 (List.replicate 5 .no) = .wrongCount := by decide

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文
第二条　本条例适用于本省行政区域内城乡规划的制定、修改*、*实施，在规划区内的建设，以及对历史文化和自然风貌的保护等活动。
本条例所称城乡规划，是指对一定时期内城乡土地利用和空间布局以及各项建设的综合部署。城乡规划包括城镇体系规划、城市规划、镇规划、乡规划、村庄规划和特定地区规划。城镇体系规划分为省域城镇体系规划和城镇群协调发展规划。城市规划、镇规划、特定地区规划分为总体规划和详细规划。详细规划分为控制性详细规划和修建性详细规划。
本条例所称特定地区，是指经国家或者省人民政府批准设置的开发区、产业园区以及其他成片开发地区。
地域和事项 · 「本条例适用于本省行政区域内城乡规划的制定、修改*、*实施，在规划区内的建设，以及对历史文化和自然风貌的保护等活动。」
-/
def domain_af315c3996bd_2 : Domain := ⟨"广东省", "", "城乡规划的制定、修改*、*实施，在规划区内的建设，以及对历史文化和自然风貌的保护等活动", false⟩
def check_af315c3996bd_2 := route domain_af315c3996bd_2
theorem rule_af315c3996bd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_af315c3996bd_2 p c fact other = .included ↔ territory domain_af315c3996bd_2 p c ∧
    fact domain_af315c3996bd_2.subject = .yes ∧ (domain_af315c3996bd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_af315c3996bd_2 p c fact other
example : check_af315c3996bd_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_af315c3996bd_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_af315c3996bd_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文
第三十八条　以出让方式提供国有土地使用权的住宅、商业、办公类建设项目，应当严格执行规划条件，不得改变用地性质，不得提高容积率，不得降低绿地率，不得减少基础设施和公共服务配套。
具有下列情形之一的，不受前款规定限制，建设单位或者个人可以依法申请调整规划条件：
（一）因城乡规划修改导致地块开发条件变化的；
（二）因国家和省重大项目建设需要的；
（三）因城乡基础设施、公共服务设施和公共安全设施建设需要的；
（四）法律、法规规定的其他情形。
调整出让用地的规划条件，应当先行按照规划编制和审批的程序修改其依据的控制性详细规划。
列举情形之一 · 「具有下列情形之一的，不受前款规定限制，建设单位或者个人可以依法申请调整规划条件：」
-/
def check_af315c3996bd_38 := review .alternative 4
theorem rule_af315c3996bd_38 (xs : List Item) :
    check_af315c3996bd_38 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_af315c3996bd_38 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_af315c3996bd_38 (List.replicate 4 .no) = .clear := by decide
example : check_af315c3996bd_38 (List.replicate 4 .unknown) = .pending := by decide
example : check_af315c3996bd_38 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文
第五十六条　对纳入保护名录的历史文化保护区，城市、县人民政府应当组织编制专项保护规划，并参照历史文化名镇、名村、街区的有关规定报送审批。专项保护规划经批准后，报上一级人民政府和本级人民代表大会常务委员会备案。
历史文化保护区的专项保护规划应当包括下列内容：
（一）历史风貌保护的原则和总体要求；
（二）核心保护范围和建设控制地带；
（三）土地使用的规划控制和调整，建筑空间环境和景观的保护要求；
（四）与历史风貌保护要求不协调建筑的整改要求；
（五）规划管理的其它要求和措施。
分项义务 · 「历史文化保护区的专项保护规划应当包括下列内容：」
-/
def check_af315c3996bd_56 := review .obligation 5
theorem rule_af315c3996bd_56 (xs : List Item) :
    check_af315c3996bd_56 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_af315c3996bd_56 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_af315c3996bd_56 (List.replicate 5 .yes) = .clear := by decide
example : check_af315c3996bd_56 (List.replicate 5 .unknown) = .pending := by decide
example : check_af315c3996bd_56 (List.replicate 4 .no) = .wrongCount := by decide

/- 《广东省城市控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284dfb370cb1
原文
第二条　本省行政区域内设市城市和省人民政府指定编制城市控制性详细规划的镇，其城市控制性详细规划的编制、审批和实施，适用本条例。
本条例所称城市控制性详细规划（以下简称控制性详细规划），是指以经批准的城市总体规划和分区规划为依据，对建设地区的土地使用性质、使用强度、道路、工程管线和配套设施以及空间环境等控制要求作出的规划。
地域和事项 · 「本省行政区域内设市城市和省人民政府指定编制城市控制性详细规划的镇，其城市控制性详细规划的编制、审批和实施，适用本条例。」
-/
def domain_dca7ece526e2_2 : Domain := ⟨"广东省", "", "设市城市和省人民政府指定编制城市控制性详细规划的镇，其城市控制性详细规划的编制、审批和实施", false⟩
def check_dca7ece526e2_2 := route domain_dca7ece526e2_2
theorem rule_dca7ece526e2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dca7ece526e2_2 p c fact other = .included ↔ territory domain_dca7ece526e2_2 p c ∧
    fact domain_dca7ece526e2_2.subject = .yes ∧ (domain_dca7ece526e2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dca7ece526e2_2 p c fact other
example : check_dca7ece526e2_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_dca7ece526e2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dca7ece526e2_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省城市控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284dfb370cb1
原文
第二十一条　有下列情形之一，需要对控制性详细规划作出调整的，由原组织编制控制性详细规划的城市规划行政主管部门或镇人民政府提出建议，并经县（市）城市规划委员会审议通过报原批准的人民政府同意后，按照本条例第二章、第三章规定的编制、审批程序进行：
（一）城市总体规划或者分区规划发生重大变更，对控制性详细规划控制区域的功能与布局产生重大影响的；
（二）设立重大建设项目，对控制性详细规划控制地块的功能与布局产生重大影响的；
（三）在实施城市建设中发现控制性详细规划有明显缺陷的；
（四）对控制性详细规划确定的建设用地性质、建设用地使用强度和公共配套设施的规划要求进行调整的。
列举情形之一 · 「有下列情形之一，需要对控制性详细规划作出调整的，由原组织编制控制性详细规划的城市规划行政主管部门或镇人民政府提出建议，并经县（市）城市规划委员会审议通过报原批准的人民政府同意后，按照本条例第二章、第三章规定的编制、审批程序进行：」
-/
def check_dca7ece526e2_21 := review .alternative 4
theorem rule_dca7ece526e2_21 (xs : List Item) :
    check_dca7ece526e2_21 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_dca7ece526e2_21 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_dca7ece526e2_21 (List.replicate 4 .no) = .clear := by decide
example : check_dca7ece526e2_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_dca7ece526e2_21 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《广东省城镇房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5e27fa7094b
原文
第八条　有下列情形之一的，可以变更或者解除租赁合同：
（一）符合合同约定可变更或者解除合同条件的；
（二）因不可抗力致使租赁合同全部不能履行的；
（三）当事人协商一致的。
因为变更或者解除租赁合同使一方当事人遭受损失的，除依法可以免除责任的以外，应当由责任方负责赔偿。
列举情形之一 · 「有下列情形之一的，可以变更或者解除租赁合同：」
-/
def check_82befb60cb79_8 := review .alternative 3
theorem rule_82befb60cb79_8 (xs : List Item) :
    check_82befb60cb79_8 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_82befb60cb79_8 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_82befb60cb79_8 (List.replicate 3 .no) = .clear := by decide
example : check_82befb60cb79_8 (List.replicate 3 .unknown) = .pending := by decide
example : check_82befb60cb79_8 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文
第二条　本条例适用于本省行政区域内大气污染防治及其监督管理。
地域和事项 · 「本条例适用于本省行政区域内大气污染防治及其监督管理。」
-/
def domain_2365ca7868c5_2 : Domain := ⟨"广东省", "", "大气污染防治及其监督管理", false⟩
def check_2365ca7868c5_2 := route domain_2365ca7868c5_2
theorem rule_2365ca7868c5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2365ca7868c5_2 p c fact other = .included ↔ territory domain_2365ca7868c5_2 p c ∧
    fact domain_2365ca7868c5_2.subject = .yes ∧ (domain_2365ca7868c5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2365ca7868c5_2 p c fact other
example : check_2365ca7868c5_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_2365ca7868c5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2365ca7868c5_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文
第三十五条　机动车排放检验机构应当遵守下列规定：
（一）配备符合国家规定要求的检测技术人员；
（二）依法获得计量认证证书；
（三）机动车排放检验使用的仪器、设备经依法检定合格；
（四）依据法定的检测方法、检测标准实施机动车排放检验；
（五）出具真实、准确、完整的机动车排放检验结果；
（六）根据国家和省机动车环保信息联网规范要求向所在地地级以上市人民政府生态环境主管部门传输检验数据；
（七）建立机动车排放检验档案；
（八）不得以任何方式经营或者参与经营机动车维修业务；
（九）符合国家和省有关技术规范的其他要求。
机动车排放检验机构应当将机动车排放检验结果上传到公安机关交通管理部门的检验监管系统。未上传排放检验结果或者上传的排放检验结果不合格的机动车，公安机关交通管理部门不得核发安全技术检验合格标志。
机动车定期排放检验应当与机动车安全技术检验同步进行。
分项义务 · 「机动车排放检验机构应当遵守下列规定：」
-/
def check_2365ca7868c5_35 := review .obligation 9
theorem rule_2365ca7868c5_35 (xs : List Item) :
    check_2365ca7868c5_35 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_2365ca7868c5_35 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_2365ca7868c5_35 (List.replicate 9 .yes) = .clear := by decide
example : check_2365ca7868c5_35 (List.replicate 9 .unknown) = .pending := by decide
example : check_2365ca7868c5_35 (List.replicate 8 .no) = .wrongCount := by decide

/- 《广东省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194831e24d97a56
原文
第二十四条　失业人员在领取失业保险金期间有下列情形之一的，停止领取失业保险金，并同时停止享受其他失业保险待遇：
（一）重新就业的；
（二）应征服兵役的；
（三）移居境外的；
（四）按月享受基本养老保险待遇的；
（五）无正当理由，累计三次拒不接受当地人民政府指定部门或者机构介绍的适当工作或者提供的培训的。
失业人员在领取失业保险金期间被判刑收监执行或者被强制隔离戒毒的，中断领取失业保险金，其失业保险金领取期限中断计算。中断原因消除后，失业人员可以继续申领失业保险金。
列举情形之一 · 「失业人员在领取失业保险金期间有下列情形之一的，停止领取失业保险金，并同时停止享受其他失业保险待遇：」
-/
def check_9a248f14b8e5_24 := review .alternative 5
theorem rule_9a248f14b8e5_24 (xs : List Item) :
    check_9a248f14b8e5_24 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_9a248f14b8e5_24 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_9a248f14b8e5_24 (List.replicate 5 .no) = .clear := by decide
example : check_9a248f14b8e5_24 (List.replicate 5 .unknown) = .pending := by decide
example : check_9a248f14b8e5_24 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文
第二条　本条例适用于本省行政区域内学校安全的管理、保障、教育、培训、应急处置和事故处理等工作。
地域和事项 · 「本条例适用于本省行政区域内学校安全的管理、保障、教育、培训、应急处置和事故处理等工作。」
-/
def domain_1f6be3fb7d81_2 : Domain := ⟨"广东省", "", "学校安全的管理、保障、教育、培训、应急处置和事故处理等工作", false⟩
def check_1f6be3fb7d81_2 := route domain_1f6be3fb7d81_2
theorem rule_1f6be3fb7d81_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1f6be3fb7d81_2 p c fact other = .included ↔ territory domain_1f6be3fb7d81_2 p c ∧
    fact domain_1f6be3fb7d81_2.subject = .yes ∧ (domain_1f6be3fb7d81_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1f6be3fb7d81_2 p c fact other
example : check_1f6be3fb7d81_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_1f6be3fb7d81_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1f6be3fb7d81_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128928ec4492d
原文
第十四条　生产经营单位的安全生产管理机构应当履行下列职责：
（一）参与制定本条例第十条规定的安全生产制度并具体组织实施；
（二）组织安全生产岗位检查、日常安全检查和专业性安全检查，并每月至少组织一次安全生产全面检查；
（三）制止和纠正违章指挥、违规操作等违反安全生产规定的行为，具体落实事故防范及重大危险源监控、隐患排查整改和职业病危害防治措施；
（四）组织开展安全生产宣传、教育和培训；
（五）督促各部门、安全生产管理人员履行安全生产职责，组织安全生产考核，提出奖惩意见；
（六）法律、法规规定的其他安全生产职责。
分项义务 · 「生产经营单位的安全生产管理机构应当履行下列职责：」
-/
def check_030df7071791_14 := review .obligation 6
theorem rule_030df7071791_14 (xs : List Item) :
    check_030df7071791_14 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_030df7071791_14 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_030df7071791_14 (List.replicate 6 .yes) = .clear := by decide
example : check_030df7071791_14 (List.replicate 6 .unknown) = .pending := by decide
example : check_030df7071791_14 (List.replicate 5 .no) = .wrongCount := by decide

/- 《广东省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128928ec4492d
原文
第三十三条　县级以上人民政府安全生产监督管理部门和其他监管部门依法对生产经营单位执行有关安全生产法律、法规和国家标准、行业标准或者地方标准的情况进行监督管理，并履行下列职责：
（一）建立安全生产监督管理和行政执法责任制，并指导、监督、检查生产经营单位建立、健全和落实安全生产责任制，事故防范、隐患排查和整改，重大危险源辨识、评估、监控等制度；
（二）对生产经营单位的安全生产情况组织检查，并根据检查情况分析安全生产形势，制定有针对性的监督管理方案；
（三）对监督检查中发现的事故隐患，应当责令立即排除，重大事故隐患排除前或者排除过程中无法保证安全的，应当责令从危险区域内撤出作业人员，责令暂时停产停业或者停止使用；
（四）按照规定报告事故情况，参加上级主管部门组织的事故调查，依法组织或者参与由本级人民政府负责的事故调查处理，指导、协调有关应急救援工作，协助做好事故善后工作，督促落实事故处理的有关决定；
（五）法律、法规规定的其他安全生产监督管理职责。
县级以上人民政府安全生产监督管理部门履行前款职责的同时，应当指导协调、监督检查同级人民政府其他监管部门和下级人民政府履行安全生产监督管理职责，依法对生产经营单位的安全生产工作实施监督管理。
分项义务 · 「县级以上人民政府安全生产监督管理部门和其他监管部门依法对生产经营单位执行有关安全生产法律、法规和国家标准、行业标准或者地方标准的情况进行监督管理，并履行下列职责：」
-/
def check_030df7071791_33 := review .obligation 5
theorem rule_030df7071791_33 (xs : List Item) :
    check_030df7071791_33 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_030df7071791_33 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_030df7071791_33 (List.replicate 5 .yes) = .clear := by decide
example : check_030df7071791_33 (List.replicate 5 .unknown) = .pending := by decide
example : check_030df7071791_33 (List.replicate 4 .no) = .wrongCount := by decide

/- 《广东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696903bf3a22
原文
第二条　本条例适用于本省行政区域内的宗教事务。
地域和事项 · 「本条例适用于本省行政区域内的宗教事务。」
-/
def domain_64a6d65d61f0_2 : Domain := ⟨"广东省", "", "的宗教事务", false⟩
def check_64a6d65d61f0_2 := route domain_64a6d65d61f0_2
theorem rule_64a6d65d61f0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_64a6d65d61f0_2 p c fact other = .included ↔ territory domain_64a6d65d61f0_2 p c ∧
    fact domain_64a6d65d61f0_2.subject = .yes ∧ (domain_64a6d65d61f0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_64a6d65d61f0_2 p c fact other
example : check_64a6d65d61f0_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_64a6d65d61f0_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_64a6d65d61f0_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文
第二条　本办法适用于本省行政区域内的人民调解活动。
地域和事项 · 「本办法适用于本省行政区域内的人民调解活动。」
-/
def domain_7bba3c8420ee_2 : Domain := ⟨"广东省", "", "的人民调解活动", false⟩
def check_7bba3c8420ee_2 := route domain_7bba3c8420ee_2
theorem rule_7bba3c8420ee_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7bba3c8420ee_2 p c fact other = .included ↔ territory domain_7bba3c8420ee_2 p c ∧
    fact domain_7bba3c8420ee_2.subject = .yes ∧ (domain_7bba3c8420ee_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7bba3c8420ee_2 p c fact other
example : check_7bba3c8420ee_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_7bba3c8420ee_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7bba3c8420ee_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文
第四十四条　县级以上人民政府司法行政部门是本行政区域内人民调解工作的指导部门，履行下列职责：
（一）贯彻实施人民调解工作的法律、法规和政策；
（二）制定并指导实施人民调解工作的规划、规范和标准等；
（三）指导人民调解委员会、人民调解协会设立筹备和开展工作；
（四）组织人民调解工作培训；
（五）研究处理对人民调解工作的意见、建议、咨询和投诉；
（六）其他人民调解工作指导职责。
基层司法所对本行政区域内的人民调解委员会进行日常指导。
分项义务 · 「县级以上人民政府司法行政部门是本行政区域内人民调解工作的指导部门，履行下列职责：」
-/
def check_7bba3c8420ee_44 := review .obligation 6
theorem rule_7bba3c8420ee_44 (xs : List Item) :
    check_7bba3c8420ee_44 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_7bba3c8420ee_44 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_7bba3c8420ee_44 (List.replicate 6 .yes) = .clear := by decide
example : check_7bba3c8420ee_44 (List.replicate 6 .unknown) = .pending := by decide
example : check_7bba3c8420ee_44 (List.replicate 5 .no) = .wrongCount := by decide

/- 《广东省实施《中华人民共和国价格法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d06a042d
原文
第二条　本办法适用于本省行政区域内发生的价格行为。
地域和事项 · 「本办法适用于本省行政区域内发生的价格行为。」
-/
def domain_a286ee24b324_2 : Domain := ⟨"广东省", "", "发生的价格行为", false⟩
def check_a286ee24b324_2 := route domain_a286ee24b324_2
theorem rule_a286ee24b324_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a286ee24b324_2 p c fact other = .included ↔ territory domain_a286ee24b324_2 p c ∧
    fact domain_a286ee24b324_2.subject = .yes ∧ (domain_a286ee24b324_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a286ee24b324_2 p c fact other
example : check_a286ee24b324_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_a286ee24b324_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a286ee24b324_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省实施《中华人民共和国价格法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d06a042d
原文
第四十二条　有下列情形之一的，政府价格主管部门可以对相关经营者、行业协会，采取公告、会议、书面、约谈等方式给予提醒告诫：
（一）重要商品和服务价格显著上涨或者有可能显著上涨时；
（二）市场价格总水平出现剧烈波动等异常状态时；
（三）出现社会集中反映强烈的价格、收费问题时；
（四）节假日或者重大活动期间。
对经提醒告诫仍未规范价格行为，并违反价格法律法规的，价格主管部门可以依法查处，从重处罚。
列举情形之一 · 「有下列情形之一的，政府价格主管部门可以对相关经营者、行业协会，采取公告、会议、书面、约谈等方式给予提醒告诫：」
-/
def check_a286ee24b324_42 := review .alternative 4
theorem rule_a286ee24b324_42 (xs : List Item) :
    check_a286ee24b324_42 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_a286ee24b324_42 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_a286ee24b324_42 (List.replicate 4 .no) = .clear := by decide
example : check_a286ee24b324_42 (List.replicate 4 .unknown) = .pending := by decide
example : check_a286ee24b324_42 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《广东省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128572f491681
原文
第十四条　公用企业、事业单位或者其他依法具有独占地位的经营者，不得采取下列行为：
（一）限定用户、消费者购买或者接受其附带提供的相关商品或者有偿服务；
（二）限定用户、消费者购买或者接受其指定的经营者的商品或者有偿服务；
（三）强制用户、消费者购买或者接受其提供的商品或者有偿服务；
（四）阻碍用户、消费者购买或者接受其他经营者提供的符合技术标准要求的商品或者符合要求的有偿服务；
（五）对不接受其不合理条件的用户、消费者，实行不提供或者中断、削减提供相关商品、服务，或者滥收费用；
（六）法律、法规规定的其他不正当竞争行为。
分项禁止 · 「公用企业、事业单位或者其他依法具有独占地位的经营者，不得采取下列行为：」
-/
def check_1cd413525f61_14 := review .prohibition 6
theorem rule_1cd413525f61_14 (xs : List Item) :
    check_1cd413525f61_14 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_1cd413525f61_14 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_1cd413525f61_14 (List.replicate 6 .no) = .clear := by decide
example : check_1cd413525f61_14 (List.replicate 6 .unknown) = .pending := by decide
example : check_1cd413525f61_14 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《广东省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e098d450d8
原文
第二条　本办法适用于本省行政区域内对家庭暴力的预防、处置、家庭暴力受害人的救助及相关工作。
本办法所称家庭暴力，是指家庭成员之间实施的身体、精神等侵害行为，主要包括：
（一）殴打、残害、捆绑、冻饿等伤害行为；
（二）禁闭等限制人身自由行为；
（三）恐吓或者以其他方法威胁人身安全的行为；
（四）跟踪、骚扰、经常性谩骂、诽谤、散布隐私等精神侵害行为；
（五）法律法规规定的其他家庭暴力行为。
通过网络等手段实施前款第三至五项侵害行为的，属于家庭暴力。
地域和事项 · 「本办法适用于本省行政区域内对家庭暴力的预防、处置、家庭暴力受害人的救助及相关工作。」
-/
def domain_ba712d508c39_2 : Domain := ⟨"广东省", "", "对家庭暴力的预防、处置、家庭暴力受害人的救助及相关工作", false⟩
def check_ba712d508c39_2 := route domain_ba712d508c39_2
theorem rule_ba712d508c39_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ba712d508c39_2 p c fact other = .included ↔ territory domain_ba712d508c39_2 p c ∧
    fact domain_ba712d508c39_2.subject = .yes ∧ (domain_ba712d508c39_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ba712d508c39_2 p c fact other
example : check_ba712d508c39_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_ba712d508c39_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ba712d508c39_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文
第二条　本办法适用于本省行政区域内的律师执业活动和律师管理工作。
地域和事项 · 「本办法适用于本省行政区域内的律师执业活动和律师管理工作。」
-/
def domain_3f7309f9e04f_2 : Domain := ⟨"广东省", "", "的律师执业活动和律师管理工作", false⟩
def check_3f7309f9e04f_2 := route domain_3f7309f9e04f_2
theorem rule_3f7309f9e04f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3f7309f9e04f_2 p c fact other = .included ↔ territory domain_3f7309f9e04f_2 p c ∧
    fact domain_3f7309f9e04f_2.subject = .yes ∧ (domain_3f7309f9e04f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3f7309f9e04f_2 p c fact other
example : check_3f7309f9e04f_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_3f7309f9e04f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3f7309f9e04f_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f90f274268e4
原文
第二条　在本省行政区域内进行招标投标活动，适用本办法。
地域和事项 · 「在本省行政区域内进行招标投标活动，适用本办法。」
-/
def domain_5a53884468f0_2 : Domain := ⟨"广东省", "", "进行招标投标活动", false⟩
def check_5a53884468f0_2 := route domain_5a53884468f0_2
theorem rule_5a53884468f0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5a53884468f0_2 p c fact other = .included ↔ territory domain_5a53884468f0_2 p c ∧
    fact domain_5a53884468f0_2.subject = .yes ∧ (domain_5a53884468f0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5a53884468f0_2 p c fact other
example : check_5a53884468f0_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_5a53884468f0_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5a53884468f0_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f90f274268e4
原文
第十一条　依法必须进行招标的工程建设项目进行招标，应当具备下列条件：
（一）招标人已经依法成立；
（二）按照国家有关规定需要履行招标事项审批、核准手续的，已经取得招标事项审批、核准文件；
（三）有相应资金或者资金来源已经落实。
依法必须进行招标的工程建设项目进行施工招标，还应当有招标所需的设计图纸、技术文件等必要资料。
依法必须进行招标的工程建设项目进行土建施工和设备购置、安装招标，需要履行初步设计及概算的审批或者调整手续的，还应当取得批准。
分项义务 · 「依法必须进行招标的工程建设项目进行招标，应当具备下列条件：」
-/
def check_5a53884468f0_11 := review .obligation 3
theorem rule_5a53884468f0_11 (xs : List Item) :
    check_5a53884468f0_11 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_5a53884468f0_11 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_5a53884468f0_11 (List.replicate 3 .yes) = .clear := by decide
example : check_5a53884468f0_11 (List.replicate 3 .unknown) = .pending := by decide
example : check_5a53884468f0_11 (List.replicate 2 .no) = .wrongCount := by decide

/- 《广东省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224ef41a03fe
原文
第二条　本办法适用于本省行政区域内文物的保护、利用和管理。
地域和事项 · 「本办法适用于本省行政区域内文物的保护、利用和管理。」
-/
def domain_796684305ebc_2 : Domain := ⟨"广东省", "", "文物的保护、利用和管理", false⟩
def check_796684305ebc_2 := route domain_796684305ebc_2
theorem rule_796684305ebc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_796684305ebc_2 p c fact other = .included ↔ territory domain_796684305ebc_2 p c ∧
    fact domain_796684305ebc_2.subject = .yes ∧ (domain_796684305ebc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_796684305ebc_2 p c fact other
example : check_796684305ebc_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_796684305ebc_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_796684305ebc_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128401a4d7f99
原文
第三十六条　村务监督委员会会议每季度至少召开一次，采取少数服从多数的原则议定事项。
村务监督委员会履行下列职责：
（一）监督村级事务民主决策；
（二）监督村民委员会成员行使职权；
（三）对村民委员会在村务公开方面的事项、内容、时间、程序、形式进行民主监督；
（四）参与审查本村集体的财务计划和各项财务管理制度，对本村集体财务活动进行民主监督；
（五）审核财务、账目；
（六）受村民委托，对村民质疑的本村集体的财务账目进行查阅、审核，并要求有关当事人对财务问题作出解释；
（七）向村民会议、村民代表会议报告村务公开和民主理财情况；
（八）收集、听取村民对村务公开和民主理财的意见和建议。
分项义务 · 「村务监督委员会履行下列职责：」
-/
def check_232e4e643036_36 := review .obligation 8
theorem rule_232e4e643036_36 (xs : List Item) :
    check_232e4e643036_36 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_232e4e643036_36 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_232e4e643036_36 (List.replicate 8 .yes) = .clear := by decide
example : check_232e4e643036_36 (List.replicate 8 .unknown) = .pending := by decide
example : check_232e4e643036_36 (List.replicate 7 .no) = .wrongCount := by decide

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
原文
第二条　本办法适用于本省行政区域内水资源管理和水害防治等活动。
本办法所称水资源，包括地表水、地下水。
地域和事项 · 「本办法适用于本省行政区域内水资源管理和水害防治等活动。」
-/
def domain_f60d1610963a_2 : Domain := ⟨"广东省", "", "水资源管理和水害防治等活动", false⟩
def check_f60d1610963a_2 := route domain_f60d1610963a_2
theorem rule_f60d1610963a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f60d1610963a_2 p c fact other = .included ↔ territory domain_f60d1610963a_2 p c ∧
    fact domain_f60d1610963a_2.subject = .yes ∧ (domain_f60d1610963a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f60d1610963a_2 p c fact other
example : check_f60d1610963a_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_f60d1610963a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f60d1610963a_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915518dbd50834
原文
第二条　本办法适用于本省行政区域内的消费者和经营者。
本办法所称消费者，是指为生活消费需要购买、使用商品或者接受服务的个人和单位。
本办法所称经营者，是指为消费者提供商品或者服务的生产者、销售者和服务者。
地域和事项 · 「本办法适用于本省行政区域内的消费者和经营者。」
-/
def domain_4b7ae1f89117_2 : Domain := ⟨"广东省", "", "的消费者和经营者", false⟩
def check_4b7ae1f89117_2 := route domain_4b7ae1f89117_2
theorem rule_4b7ae1f89117_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4b7ae1f89117_2 p c fact other = .included ↔ territory domain_4b7ae1f89117_2 p c ∧
    fact domain_4b7ae1f89117_2.subject = .yes ∧ (domain_4b7ae1f89117_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4b7ae1f89117_2 p c fact other
example : check_4b7ae1f89117_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_4b7ae1f89117_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4b7ae1f89117_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
原文
第二条　本办法适用于本省行政区域内的消防工作和相关应急救援工作。
地域和事项 · 「本办法适用于本省行政区域内的消防工作和相关应急救援工作。」
-/
def domain_376e2d9f083a_2 : Domain := ⟨"广东省", "", "的消防工作和相关应急救援工作", false⟩
def check_376e2d9f083a_2 := route domain_376e2d9f083a_2
theorem rule_376e2d9f083a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_376e2d9f083a_2 p c fact other = .included ↔ territory domain_376e2d9f083a_2 p c ∧
    fact domain_376e2d9f083a_2.subject = .yes ∧ (domain_376e2d9f083a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_376e2d9f083a_2 p c fact other
example : check_376e2d9f083a_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_376e2d9f083a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_376e2d9f083a_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省实施珠江三角洲地区改革发展规划纲要保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f319f23300
原文
第二条　本条例适用于本省行政区域内实施规划纲要的保障工作。
地域和事项 · 「本条例适用于本省行政区域内实施规划纲要的保障工作。」
-/
def domain_7ac62ae1d96d_2 : Domain := ⟨"广东省", "", "实施规划纲要的保障工作", false⟩
def check_7ac62ae1d96d_2 := route domain_7ac62ae1d96d_2
theorem rule_7ac62ae1d96d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7ac62ae1d96d_2 p c fact other = .included ↔ territory domain_7ac62ae1d96d_2 p c ∧
    fact domain_7ac62ae1d96d_2.subject = .yes ∧ (domain_7ac62ae1d96d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7ac62ae1d96d_2 p c fact other
example : check_7ac62ae1d96d_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_7ac62ae1d96d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7ac62ae1d96d_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文
第二条　本条例适用于本省行政区域内生产、使用实验动物及其监督管理活动。
地域和事项 · 「本条例适用于本省行政区域内生产、使用实验动物及其监督管理活动。」
-/
def domain_ffc39548f648_2 : Domain := ⟨"广东省", "", "生产、使用实验动物及其监督管理活动", false⟩
def check_ffc39548f648_2 := route domain_ffc39548f648_2
theorem rule_ffc39548f648_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ffc39548f648_2 p c fact other = .included ↔ territory domain_ffc39548f648_2 p c ∧
    fact domain_ffc39548f648_2.subject = .yes ∧ (domain_ffc39548f648_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ffc39548f648_2 p c fact other
example : check_ffc39548f648_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_ffc39548f648_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ffc39548f648_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac2954b3fcd
原文
第二条　本条例适用于本省行政区域内家庭教育的实施、指导、支持、服务等活动。
本条例所称家庭教育，是指父母或者其他监护人为促进未成年人全面健康成长，对其实施的道德品质、身体素质、心理健康、生活技能、文化修养、行为习惯等方面的培育、引导和影响。
地域和事项 · 「本条例适用于本省行政区域内家庭教育的实施、指导、支持、服务等活动。」
-/
def domain_b7f049e921a7_2 : Domain := ⟨"广东省", "", "家庭教育的实施、指导、支持、服务等活动", false⟩
def check_b7f049e921a7_2 := route domain_b7f049e921a7_2
theorem rule_b7f049e921a7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b7f049e921a7_2 p c fact other = .included ↔ territory domain_b7f049e921a7_2 p c ∧
    fact domain_b7f049e921a7_2.subject = .yes ∧ (domain_b7f049e921a7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b7f049e921a7_2 p c fact other
example : check_b7f049e921a7_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_b7f049e921a7_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b7f049e921a7_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac2954b3fcd
原文
第三条　家庭教育以立德树人为根本任务，培育和践行社会主义核心价值观，弘扬中华民族优秀传统文化、革命文化、社会主义先进文化，促进未成年人身心健康成长。
家庭教育应当符合下列要求：
（一）尊重未成年人身心发展规律和个体差异；
（二）尊重未成年人人格尊严，保护未成年人隐私权和个人信息，保障未成年人合法权益；
（三）遵循家庭教育特点，注重言传身教，贯彻科学的家庭教育理念和方法；
（四）家庭教育、学校教育、社会教育紧密结合、协调一致；
（五）结合实际情况采取灵活多样的措施。
分项义务 · 「家庭教育应当符合下列要求：」
-/
def check_b7f049e921a7_3 := review .obligation 5
theorem rule_b7f049e921a7_3 (xs : List Item) :
    check_b7f049e921a7_3 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b7f049e921a7_3 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b7f049e921a7_3 (List.replicate 5 .yes) = .clear := by decide
example : check_b7f049e921a7_3 (List.replicate 5 .unknown) = .pending := by decide
example : check_b7f049e921a7_3 (List.replicate 4 .no) = .wrongCount := by decide

/- 《广东省封山育林条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2239fc9702aa
原文
第二条　本条例适用于本省行政区域内封山育林及其相关活动。
地域和事项 · 「本条例适用于本省行政区域内封山育林及其相关活动。」
-/
def domain_5507fd7bc510_2 : Domain := ⟨"广东省", "", "封山育林及其相关活动", false⟩
def check_5507fd7bc510_2 := route domain_5507fd7bc510_2
theorem rule_5507fd7bc510_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5507fd7bc510_2 p c fact other = .included ↔ territory domain_5507fd7bc510_2 p c ∧
    fact domain_5507fd7bc510_2.subject = .yes ∧ (domain_5507fd7bc510_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5507fd7bc510_2 p c fact other
example : check_5507fd7bc510_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_5507fd7bc510_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5507fd7bc510_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f406eb3412
原文
第二条　本省行政区域内的工会进行劳动法律监督，适用本条例。
地域和事项 · 「本省行政区域内的工会进行劳动法律监督，适用本条例。」
-/
def domain_b96782351f07_2 : Domain := ⟨"广东省", "", "的工会进行劳动法律监督", false⟩
def check_b96782351f07_2 := route domain_b96782351f07_2
theorem rule_b96782351f07_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b96782351f07_2 p c fact other = .included ↔ territory domain_b96782351f07_2 p c ∧
    fact domain_b96782351f07_2.subject = .yes ∧ (domain_b96782351f07_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b96782351f07_2 p c fact other
example : check_b96782351f07_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_b96782351f07_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b96782351f07_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文
第十条　职工有下列情形之一的，视同工伤：
（一）在工作时间和工作岗位，突发疾病死亡或者在四十八小时之内经抢救无效死亡的；
（二）在抢险救灾等维护国家利益、公共利益活动中受到伤害的；
（三）因工作环境存在有毒有害物质或者在用人单位食堂就餐造成急性中毒而住院抢救治疗，并经县级以上卫生防疫部门验证的；
（四）由用人单位指派前往依法宣布为疫区的地方工作而感染疫病的；
（五）职工原在军队服役，因战、因公负伤致残，已取得残疾军人证，到用人单位后旧伤复发的。
职工有前款第一、二、三、四项情形的，按照本条例的有关规定享受工伤保险待遇；职工有前款第五项情形的，按照本条例的有关规定享受除一次性伤残补助金以外的工伤保险待遇。
列举情形之一 · 「职工有下列情形之一的，视同工伤：」
-/
def check_bc79c915c2e6_10 := review .alternative 5
theorem rule_bc79c915c2e6_10 (xs : List Item) :
    check_bc79c915c2e6_10 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_bc79c915c2e6_10 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_bc79c915c2e6_10 (List.replicate 5 .no) = .clear := by decide
example : check_bc79c915c2e6_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_bc79c915c2e6_10 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文
第十三条　提出工伤认定申请应当提交下列材料：
（一）工伤认定申请表；
（二）用人单位与劳动者存在劳动关系（包括事实劳动关系）的证明材料；
（三）医疗诊断证明或者职业病诊断证明书（或者职业病诊断鉴定书）。
工伤认定申请表应当包括事故发生的时间、地点、原因以及职工伤害程度等基本情况。
工伤认定申请人提供材料不完整的，社会保险行政部门应当一次性书面告知工伤认定申请人需要补正的全部材料。申请人按照书面告知要求补正材料后，社会保险行政部门应当受理。
分项义务 · 「提出工伤认定申请应当提交下列材料：」
-/
def check_bc79c915c2e6_13 := review .obligation 3
theorem rule_bc79c915c2e6_13 (xs : List Item) :
    check_bc79c915c2e6_13 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_bc79c915c2e6_13 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_bc79c915c2e6_13 (List.replicate 3 .yes) = .clear := by decide
example : check_bc79c915c2e6_13 (List.replicate 3 .unknown) = .pending := by decide
example : check_bc79c915c2e6_13 (List.replicate 2 .no) = .wrongCount := by decide

/- 《广东省工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179effc9ce5780e
原文
第二条　本条例适用于本省行政区域内工艺美术认定、保护、人才培养、产业发展以及相关管理活动。
地域和事项 · 「本条例适用于本省行政区域内工艺美术认定、保护、人才培养、产业发展以及相关管理活动。」
-/
def domain_b2616f76cfd7_2 : Domain := ⟨"广东省", "", "工艺美术认定、保护、人才培养、产业发展以及相关管理活动", false⟩
def check_b2616f76cfd7_2 := route domain_b2616f76cfd7_2
theorem rule_b2616f76cfd7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b2616f76cfd7_2 p c fact other = .included ↔ territory domain_b2616f76cfd7_2 p c ∧
    fact domain_b2616f76cfd7_2.subject = .yes ∧ (domain_b2616f76cfd7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b2616f76cfd7_2 p c fact other
example : check_b2616f76cfd7_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_b2616f76cfd7_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b2616f76cfd7_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179effc9ce5780e
原文
第十四条　在省传统工艺美术品种和技艺、省工艺美术珍品认定中采取弄虚作假等不正当手段的，应当移出名录、收回证书。
有下列情形之一的，撤销省工艺美术大师称号、收回证书：
（一）以剽窃、伪造他人作品或者提供虚假材料等不正当手段取得称号的；
（二）受到刑事处罚或者严重违背社会公德，造成重大不良社会影响的；
（三）严重丧失职业道德的；
（四）无正当理由长期脱离工艺美术设计制作的；
5.  无正当理由不履行本条例规定工艺美术大师义务的。
对被移出名录、收回证书或者撤销省工艺美术大师称号的，应当在行业内予以通报并向社会公告。
列举情形之一 · 「有下列情形之一的，撤销省工艺美术大师称号、收回证书：」
-/
def check_b2616f76cfd7_14 := review .alternative 4
theorem rule_b2616f76cfd7_14 (xs : List Item) :
    check_b2616f76cfd7_14 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_b2616f76cfd7_14 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_b2616f76cfd7_14 (List.replicate 4 .no) = .clear := by decide
example : check_b2616f76cfd7_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_b2616f76cfd7_14 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《广东省工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179effc9ce5780e
原文
第十九条　省工艺美术大师应当履行下列义务：
（一）传授工艺美术技艺，培养后继人才；
（二）收集、整理和保存与工艺美术品种和技艺相关的实物、资料；
（三）参加工艺美术有关公益活动。
分项义务 · 「省工艺美术大师应当履行下列义务：」
-/
def check_b2616f76cfd7_19 := review .obligation 3
theorem rule_b2616f76cfd7_19 (xs : List Item) :
    check_b2616f76cfd7_19 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_b2616f76cfd7_19 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_b2616f76cfd7_19 (List.replicate 3 .yes) = .clear := by decide
example : check_b2616f76cfd7_19 (List.replicate 3 .unknown) = .pending := by decide
example : check_b2616f76cfd7_19 (List.replicate 2 .no) = .wrongCount := by decide

/- 《广东省市场监管条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5d4e60c08c6
原文
第二条　本条例适用于本省行政区域内各级人民政府及其负有市场监管职责的部门（以下简称监管部门）对市场主体及其生产经营行为实施监督管理的活动。
本条例所称市场主体，是指以营利为目的从事经营活动的自然人、法人和非法人组织。
地域和事项 · 「本条例适用于本省行政区域内各级人民政府及其负有市场监管职责的部门（以下简称监管部门）对市场主体及其生产经营行为实施监督管理的活动。」
-/
def domain_4dc9ee201108_2 : Domain := ⟨"广东省", "", "各级人民政府及其负有市场监管职责的部门（以下简称监管部门）对市场主体及其生产经营行为实施监督管理的活动", false⟩
def check_4dc9ee201108_2 := route domain_4dc9ee201108_2
theorem rule_4dc9ee201108_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4dc9ee201108_2 p c fact other = .included ↔ territory domain_4dc9ee201108_2 p c ∧
    fact domain_4dc9ee201108_2.subject = .yes ∧ (domain_4dc9ee201108_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4dc9ee201108_2 p c fact other
example : check_4dc9ee201108_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_4dc9ee201108_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4dc9ee201108_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c077f11bb7
原文
第二条　本条例适用于本省行政区域内建筑垃圾的产生、收集、贮存、运输、利用、处置及相关监督管理等活动。
地域和事项 · 「本条例适用于本省行政区域内建筑垃圾的产生、收集、贮存、运输、利用、处置及相关监督管理等活动。」
-/
def domain_c9fd52e585b6_2 : Domain := ⟨"广东省", "", "建筑垃圾的产生、收集、贮存、运输、利用、处置及相关监督管理等活动", false⟩
def check_c9fd52e585b6_2 := route domain_c9fd52e585b6_2
theorem rule_c9fd52e585b6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c9fd52e585b6_2 p c fact other = .included ↔ territory domain_c9fd52e585b6_2 p c ∧
    fact domain_c9fd52e585b6_2.subject = .yes ∧ (domain_c9fd52e585b6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c9fd52e585b6_2 p c fact other
example : check_c9fd52e585b6_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_c9fd52e585b6_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c9fd52e585b6_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c077f11bb7
原文
第十一条　运输建筑垃圾应当遵守下列规定：
（一）建立建筑垃圾运输管理台账；
（二）不得将工程渣土、工程泥浆与其他建筑垃圾混合运输；
（三）保持运输车辆、船舶等运输工具的行驶记录、卫星定位等电子装置正常使用；
（四）运输过程中保持运输工具整洁，采取密闭或者其他有效措施防止遗撒建筑垃圾，不得擅自倾倒、抛撒建筑垃圾；
（五）按照建筑垃圾处理方案确定的时间、路线、方式、场所进行运输。
建筑垃圾运输车辆、船舶应当符合相应的载运技术条件。建筑垃圾处置场所为陆域的，不得采用开底式船舶运输建筑垃圾。
分项义务 · 「运输建筑垃圾应当遵守下列规定：」
-/
def check_c9fd52e585b6_11 := review .obligation 5
theorem rule_c9fd52e585b6_11 (xs : List Item) :
    check_c9fd52e585b6_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c9fd52e585b6_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c9fd52e585b6_11 (List.replicate 5 .yes) = .clear := by decide
example : check_c9fd52e585b6_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_c9fd52e585b6_11 (List.replicate 4 .no) = .wrongCount := by decide

end LocalLaw.Supplement
