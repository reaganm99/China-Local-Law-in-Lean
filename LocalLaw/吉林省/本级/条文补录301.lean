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

/- 《吉林省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a64f6370
原文
第二条　本条例适用于本省行政区域内专利促进、保护、管理与服务以及相关活动。
地域和事项 · 「本条例适用于本省行政区域内专利促进、保护、管理与服务以及相关活动。」
-/
def domain_8ba98cc32898_2 : Domain := ⟨"吉林省", "", "专利促进、保护、管理与服务以及相关活动", false⟩
def check_8ba98cc32898_2 := route domain_8ba98cc32898_2
theorem rule_8ba98cc32898_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8ba98cc32898_2 p c fact other = .included ↔ territory domain_8ba98cc32898_2 p c ∧
    fact domain_8ba98cc32898_2.subject = .yes ∧ (domain_8ba98cc32898_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8ba98cc32898_2 p c fact other
example : check_8ba98cc32898_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_8ba98cc32898_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8ba98cc32898_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a64f6370
原文
第二十六条　有下列情形之一的，专利权人、利害关系人应当提供专利登记簿副本等专利权有效证明，利害关系人还应当提供专利实施许可合同：
（一）以专利产品或者技术为项目主要内容，申请政府财政资金支持或者政府奖励的；
（二）组织标注专利标记的商品进入商场、超市等市场流通领域销售的；
（三）委托有关单位或者个人设计、制作、发布广告，内容标注专利标记的；
（四）其他需要确认专利权权属和专利权法律状态的。
不能提供专利权有效证明的，有关部门和单位不得给予其资金支持或者为其提供相关服务。
任何单位或者个人不得以专利产品或者技术为项目主要内容，弄虚作假，骗取政府专利资助、奖励。
列举情形之一 · 「有下列情形之一的，专利权人、利害关系人应当提供专利登记簿副本等专利权有效证明，利害关系人还应当提供专利实施许可合同：」
-/
def check_8ba98cc32898_26 := review .alternative 4
theorem rule_8ba98cc32898_26 (xs : List Item) :
    check_8ba98cc32898_26 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_8ba98cc32898_26 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_8ba98cc32898_26 (List.replicate 4 .no) = .clear := by decide
example : check_8ba98cc32898_26 (List.replicate 4 .unknown) = .pending := by decide
example : check_8ba98cc32898_26 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《吉林省中医药发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738c2ca3258b1
原文
第二条　本条例适用于本省行政区域内的中医药医疗、预防、保健、科研、教育、产业、文化、对外交流与合作等活动及其监督管理。
地域和事项 · 「本条例适用于本省行政区域内的中医药医疗、预防、保健、科研、教育、产业、文化、对外交流与合作等活动及其监督管理。」
-/
def domain_e13ee705a9d1_2 : Domain := ⟨"吉林省", "", "的中医药医疗、预防、保健、科研、教育、产业、文化、对外交流与合作等活动及其监督管理", false⟩
def check_e13ee705a9d1_2 := route domain_e13ee705a9d1_2
theorem rule_e13ee705a9d1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e13ee705a9d1_2 p c fact other = .included ↔ territory domain_e13ee705a9d1_2 p c ∧
    fact domain_e13ee705a9d1_2.subject = .yes ∧ (domain_e13ee705a9d1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e13ee705a9d1_2 p c fact other
example : check_e13ee705a9d1_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_e13ee705a9d1_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e13ee705a9d1_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa0189a0cbfbd20fac
原文
第二十三条　乡镇人民代表大会主席团在本级人民代表大会会议期间履行下列职责：
（一）决定会议日程；
（二）向会议提出议案和各项决议草案；
（三）组织会议审议有关报告和列入会议议程的议案；
（四）提出选举办法草案，主持选举；
（五）依法提名和确定乡镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长的候选人；
（六）根据预算审查委员会的审查意见，通过本级预算、决算的审查结果报告；
（七）根据议案审查委员会的审查意见，通过议案处理意见的报告；
（八）决定议案、罢免案、质询案的审议程序和处理意见；
（九）决定代表提出议案的截止时间；
（十）发布大会公告；
（十一）组织本级人民代表大会选举产生的国家工作人员进行宪法宣誓；
（十二）其他需由主席团讨论决定的与会议有关的事项。
分项义务 · 「乡镇人民代表大会主席团在本级人民代表大会会议期间履行下列职责：」
-/
def check_337714c0de42_23 := review .obligation 12
theorem rule_337714c0de42_23 (xs : List Item) :
    check_337714c0de42_23 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_337714c0de42_23 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_337714c0de42_23 (List.replicate 12 .yes) = .clear := by decide
example : check_337714c0de42_23 (List.replicate 12 .unknown) = .pending := by decide
example : check_337714c0de42_23 (List.replicate 11 .no) = .wrongCount := by decide

/- 《吉林省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa0189a0cbfbd20fac
原文
第二十五条　乡镇人民代表大会主席团在本级人民代表大会闭会期间履行下列职责：
（一）每年选择若干关系本地区群众切身利益和社会普遍关注的问题，有计划地组织安排代表听取和讨论乡镇人民政府的专项工作报告，对宪法、法律、法规以及上级人民代表大会及其常务委员会和本级人民代表大会的决议、决定的实施情况进行检查；听取和反映代表和群众对本级人民政府工作的建议、批评和意见；
（二）安排代表对本级人民政府和有关单位的工作进行视察，安排代表围绕本行政区域经济社会发展和关系人民群众切身利益、社会普遍关注的重大问题，开展专题调研；向有关机关、组织转交代表参加视察、专题调研活动形成的报告；根据代表要求，可以安排约见本级有关国家机关负责人；根据代表要求，联系安排本级或者上级人民代表大会代表持代表证就地进行视察；
（三）向有关机关和组织转交乡镇人民代表大会代表向本级人民代表大会提出的对各方面工作的建议、批评和意见，由有关机关和组织研究办理并负责答复；
（四）听取和讨论关于代表建议、批评和意见办理情况的报告，印发下一次人民代表大会会议；代表建议、批评和意见办理情况的报告，应当予以公开；
（五）根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单；依法做好代表选举、罢免和补选的具体工作；
（六）定期组织本级人民代表大会代表向原选区选民报告履职情况；建立代表履职档案，记录代表履职情况，并逐步向社会公开；组织代表参加履职学习培训；
（七）办理上级人民代表大会常务委员会和本级人民代表大会交办的工作。
乡镇人民代表大会主席团在闭会期间的工作，向本级人民代表大会报告。
分项义务 · 「乡镇人民代表大会主席团在本级人民代表大会闭会期间履行下列职责：」
-/
def check_337714c0de42_25 := review .obligation 7
theorem rule_337714c0de42_25 (xs : List Item) :
    check_337714c0de42_25 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_337714c0de42_25 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_337714c0de42_25 (List.replicate 7 .yes) = .clear := by decide
example : check_337714c0de42_25 (List.replicate 7 .unknown) = .pending := by decide
example : check_337714c0de42_25 (List.replicate 6 .no) = .wrongCount := by decide

/- 《吉林省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa0189a0cbfbd20fac
原文
第二十九条　乡镇人民代表大会闭会期间，乡镇人民代表大会主席、副主席履行下列职责：
（一）联系本级和在本行政区域的上级人民代表大会代表，根据主席团的安排组织代表开展活动；
（二）召集主席团会议，负责处理乡镇人民代表大会主席团的日常工作；受主席团委托向本级人民代表大会作工作报告；
（三）协助本级人民代表大会代表组成代表小组，建立代表活动制度，制定代表活动计划，组织代表总结交流代表活动经验；
（四）组织代表评议本级人民政府及所属各部门的工作；根据上一级人民代表大会常务委员会的安排，评议本行政区域内上一级人民政府派出的有关单位的工作；
（五）接待和办理代表及人民群众的来信来访；
（六）组织本级人民代表大会代表向原选区选民述职，指导选区依法补选或罢免本级人民代表大会代表工作；
（七）乡镇人民代表大会举行会议审查预算草案前，采用多种形式，组织本级人民代表大会代表，听取选民和社会各界的意见；
（八）处理人民代表大会决定的或者主席团交办的其他事项。
分项义务 · 「乡镇人民代表大会闭会期间，乡镇人民代表大会主席、副主席履行下列职责：」
-/
def check_337714c0de42_29 := review .obligation 8
theorem rule_337714c0de42_29 (xs : List Item) :
    check_337714c0de42_29 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_337714c0de42_29 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_337714c0de42_29 (List.replicate 8 .yes) = .clear := by decide
example : check_337714c0de42_29 (List.replicate 8 .unknown) = .pending := by decide
example : check_337714c0de42_29 (List.replicate 7 .no) = .wrongCount := by decide

/- 《吉林省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7536aac77706
原文
第二条　本条例适用于本省行政区域内乡村振兴促进工作。
地域和事项 · 「本条例适用于本省行政区域内乡村振兴促进工作。」
-/
def domain_445e192f3103_2 : Domain := ⟨"吉林省", "", "乡村振兴促进工作", false⟩
def check_445e192f3103_2 := route domain_445e192f3103_2
theorem rule_445e192f3103_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_445e192f3103_2 p c fact other = .included ↔ territory domain_445e192f3103_2 p c ∧
    fact domain_445e192f3103_2.subject = .yes ∧ (domain_445e192f3103_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_445e192f3103_2 p c fact other
example : check_445e192f3103_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_445e192f3103_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_445e192f3103_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省乡镇和街道综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81feafe11a0a
原文
第二条　本条例适用于本省行政区域内乡镇和街道综合行政执法及其监督管理活动。
本条例所称乡镇和街道综合行政执法，是指乡镇人民政府和街道办事处依法行使法定行政执法权；相对集中行使县级人民政府部门的行政处罚权，并实施与其相关的行政检查、行政强制措施，依法开展行政执法活动的行为。
地域和事项 · 「本条例适用于本省行政区域内乡镇和街道综合行政执法及其监督管理活动。」
-/
def domain_d04c90d55be5_2 : Domain := ⟨"吉林省", "", "乡镇和街道综合行政执法及其监督管理活动", false⟩
def check_d04c90d55be5_2 := route domain_d04c90d55be5_2
theorem rule_d04c90d55be5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d04c90d55be5_2 p c fact other = .included ↔ territory domain_d04c90d55be5_2 p c ∧
    fact domain_d04c90d55be5_2.subject = .yes ∧ (domain_d04c90d55be5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d04c90d55be5_2 p c fact other
example : check_d04c90d55be5_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_d04c90d55be5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d04c90d55be5_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省人才发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a27048e0663
原文
第二条　本条例适用于本省行政区域内人才培养、引进、合作交流、评价激励、服务保障等工作。
本条例所称人才，是指具有一定的专业知识或者专门技能，进行创造性劳动并对社会作出贡献的劳动者。
地域和事项 · 「本条例适用于本省行政区域内人才培养、引进、合作交流、评价激励、服务保障等工作。」
-/
def domain_50c38a60dc92_2 : Domain := ⟨"吉林省", "", "人才培养、引进、合作交流、评价激励、服务保障等工作", false⟩
def check_50c38a60dc92_2 := route domain_50c38a60dc92_2
theorem rule_50c38a60dc92_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_50c38a60dc92_2 p c fact other = .included ↔ territory domain_50c38a60dc92_2 p c ∧
    fact domain_50c38a60dc92_2.subject = .yes ∧ (domain_50c38a60dc92_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_50c38a60dc92_2 p c fact other
example : check_50c38a60dc92_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_50c38a60dc92_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_50c38a60dc92_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文
第二条　本省行政区域内的企业开展工资集体协商，签订和履行工资专项集体合同，适用本条例。
地域和事项 · 「本省行政区域内的企业开展工资集体协商，签订和履行工资专项集体合同，适用本条例。」
-/
def domain_044effc70ce4_2 : Domain := ⟨"吉林省", "", "的企业开展工资集体协商，签订和履行工资专项集体合同", false⟩
def check_044effc70ce4_2 := route domain_044effc70ce4_2
theorem rule_044effc70ce4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_044effc70ce4_2 p c fact other = .included ↔ territory domain_044effc70ce4_2 p c ∧
    fact domain_044effc70ce4_2.subject = .yes ∧ (domain_044effc70ce4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_044effc70ce4_2 p c fact other
example : check_044effc70ce4_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_044effc70ce4_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_044effc70ce4_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文
第十二条　协商代表应当真实反映和代表本方的意愿，履行下列职责：
（一）收集、提供工资集体协商有关的信息资料；
（二）参加工资集体协商，提出协商意见；
（三）及时向本方通报工资集体协商情况并接受本方人员的询问；
（四）参加工资集体协商争议的处理；
（五）监督工资集体合同的履行；
（六）法律、法规规定的其他职责。
分项义务 · 「协商代表应当真实反映和代表本方的意愿，履行下列职责：」
-/
def check_044effc70ce4_12 := review .obligation 6
theorem rule_044effc70ce4_12 (xs : List Item) :
    check_044effc70ce4_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_044effc70ce4_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_044effc70ce4_12 (List.replicate 6 .yes) = .clear := by decide
example : check_044effc70ce4_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_044effc70ce4_12 (List.replicate 5 .no) = .wrongCount := by decide

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文
第二条　本省行政区域内优化营商环境相关工作，适用本条例。
本条例所称营商环境，是指各类经营主体在市场经济活动中所涉及的体制机制性因素和条件。
地域和事项 · 「本省行政区域内优化营商环境相关工作，适用本条例。」
-/
def domain_f3f86511181f_2 : Domain := ⟨"吉林省", "", "优化营商环境相关工作", false⟩
def check_f3f86511181f_2 := route domain_f3f86511181f_2
theorem rule_f3f86511181f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f3f86511181f_2 p c fact other = .included ↔ territory domain_f3f86511181f_2 p c ∧
    fact domain_f3f86511181f_2.subject = .yes ∧ (domain_f3f86511181f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f3f86511181f_2 p c fact other
example : check_f3f86511181f_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_f3f86511181f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f3f86511181f_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文
第二条　本条例适用于本省行政区域内的科技成果转化及相关活动。
地域和事项 · 「本条例适用于本省行政区域内的科技成果转化及相关活动。」
-/
def domain_4624ad00a18e_2 : Domain := ⟨"吉林省", "", "的科技成果转化及相关活动", false⟩
def check_4624ad00a18e_2 := route domain_4624ad00a18e_2
theorem rule_4624ad00a18e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4624ad00a18e_2 p c fact other = .included ↔ territory domain_4624ad00a18e_2 p c ∧
    fact domain_4624ad00a18e_2.subject = .yes ∧ (domain_4624ad00a18e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4624ad00a18e_2 p c fact other
example : check_4624ad00a18e_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_4624ad00a18e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4624ad00a18e_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabb81cf40f2
原文
第二条　本条例适用于本省行政区域内保健用品的生产、销售及其监督管理活动。
地域和事项 · 「本条例适用于本省行政区域内保健用品的生产、销售及其监督管理活动。」
-/
def domain_ab354f853351_2 : Domain := ⟨"吉林省", "", "保健用品的生产、销售及其监督管理活动", false⟩
def check_ab354f853351_2 := route domain_ab354f853351_2
theorem rule_ab354f853351_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ab354f853351_2 p c fact other = .included ↔ territory domain_ab354f853351_2 p c ∧
    fact domain_ab354f853351_2.subject = .yes ∧ (domain_ab354f853351_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ab354f853351_2 p c fact other
example : check_ab354f853351_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_ab354f853351_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ab354f853351_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500d3a7a0bf6
原文
第二条　本省行政区域内全民健身活动的开展和服务，全民健身设施的建设、使用及其监督管理，适用本条例。
地域和事项 · 「本省行政区域内全民健身活动的开展和服务，全民健身设施的建设、使用及其监督管理，适用本条例。」
-/
def domain_1924b68527be_2 : Domain := ⟨"吉林省", "", "全民健身活动的开展和服务，全民健身设施的建设、使用及其监督管理", false⟩
def check_1924b68527be_2 := route domain_1924b68527be_2
theorem rule_1924b68527be_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1924b68527be_2 p c fact other = .included ↔ territory domain_1924b68527be_2 p c ∧
    fact domain_1924b68527be_2.subject = .yes ∧ (domain_1924b68527be_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1924b68527be_2 p c fact other
example : check_1924b68527be_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_1924b68527be_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1924b68527be_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a1d7636c
原文
第二条　本条例适用于本省行政区域内的全民阅读促进工作。
地域和事项 · 「本条例适用于本省行政区域内的全民阅读促进工作。」
-/
def domain_e2c4a707c4fe_2 : Domain := ⟨"吉林省", "", "的全民阅读促进工作", false⟩
def check_e2c4a707c4fe_2 := route domain_e2c4a707c4fe_2
theorem rule_e2c4a707c4fe_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e2c4a707c4fe_2 p c fact other = .included ↔ territory domain_e2c4a707c4fe_2 p c ∧
    fact domain_e2c4a707c4fe_2.subject = .yes ∧ (domain_e2c4a707c4fe_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e2c4a707c4fe_2 p c fact other
example : check_e2c4a707c4fe_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_e2c4a707c4fe_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e2c4a707c4fe_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a215543401142
原文
第二条　本条例适用于本省行政区域内公共文化设施建设与管理、公共文化服务的提供、公共文化服务的激励和保障等活动。
本条例所称公共文化服务，是指由政府主导、社会力量参与，以满足全省人民群众基本文化需求为主要目的而提供的公共文化设施、文化产品、文化活动以及其他相关服务。
地域和事项 · 「本条例适用于本省行政区域内公共文化设施建设与管理、公共文化服务的提供、公共文化服务的激励和保障等活动。」
-/
def domain_46c110c3a547_2 : Domain := ⟨"吉林省", "", "公共文化设施建设与管理、公共文化服务的提供、公共文化服务的激励和保障等活动", false⟩
def check_46c110c3a547_2 := route domain_46c110c3a547_2
theorem rule_46c110c3a547_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_46c110c3a547_2 p c fact other = .included ↔ territory domain_46c110c3a547_2 p c ∧
    fact domain_46c110c3a547_2.subject = .yes ∧ (domain_46c110c3a547_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_46c110c3a547_2 p c fact other
example : check_46c110c3a547_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_46c110c3a547_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_46c110c3a547_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c14d116d0584
原文
第二条　本条例适用于本省行政区域内公证以及与公证有关的活动。
地域和事项 · 「本条例适用于本省行政区域内公证以及与公证有关的活动。」
-/
def domain_250f28f7f8c9_2 : Domain := ⟨"吉林省", "", "公证以及与公证有关的活动", false⟩
def check_250f28f7f8c9_2 := route domain_250f28f7f8c9_2
theorem rule_250f28f7f8c9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_250f28f7f8c9_2 p c fact other = .included ↔ territory domain_250f28f7f8c9_2 p c ∧
    fact domain_250f28f7f8c9_2.subject = .yes ∧ (domain_250f28f7f8c9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_250f28f7f8c9_2 p c fact other
example : check_250f28f7f8c9_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_250f28f7f8c9_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_250f28f7f8c9_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c14d116d0584
原文
第四十三条　公证协会履行下列职责：
（一）保障公证机构和公证员依法执业，维护其合法权益；
（二）制定行业规范；
（三）组织对公证员业务培训和职业道德、执业纪律教育，对公证机构和公证员的执业活动监督考核；
（四）受理对公证机构和公证员的投诉或者举报；
（五）总结、交流公证工作经验；
（六）法律、法规以及公证协会章程规定的其他职责。
分项义务 · 「公证协会履行下列职责：」
-/
def check_250f28f7f8c9_43 := review .obligation 6
theorem rule_250f28f7f8c9_43 (xs : List Item) :
    check_250f28f7f8c9_43 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_250f28f7f8c9_43 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_250f28f7f8c9_43 (List.replicate 6 .yes) = .clear := by decide
example : check_250f28f7f8c9_43 (List.replicate 6 .unknown) = .pending := by decide
example : check_250f28f7f8c9_43 (List.replicate 5 .no) = .wrongCount := by decide

/- 《吉林省公路水运工程质量和安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018f7abe3eaa
原文
第二条　在本省行政区域内从事公路水运工程建设活动，以及实施公路水运工程质量和安全生产的监督管理，适用本条例。
本条例所称公路水运工程，是指新建、改建、扩建、大修的公路、水运工程及其附属工程。
地域和事项 · 「在本省行政区域内从事公路水运工程建设活动，以及实施公路水运工程质量和安全生产的监督管理，适用本条例。」
-/
def domain_67bb7440d11e_2 : Domain := ⟨"吉林省", "", "从事公路水运工程建设活动，以及实施公路水运工程质量和安全生产的监督管理", false⟩
def check_67bb7440d11e_2 := route domain_67bb7440d11e_2
theorem rule_67bb7440d11e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_67bb7440d11e_2 p c fact other = .included ↔ territory domain_67bb7440d11e_2 p c ∧
    fact domain_67bb7440d11e_2.subject = .yes ∧ (domain_67bb7440d11e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_67bb7440d11e_2 p c fact other
example : check_67bb7440d11e_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_67bb7440d11e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_67bb7440d11e_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f051e9425ed0
原文
第二条　本省行政区域内的养老服务以及相关扶持保障、监督管理等活动，适用本条例。
本条例所称养老服务，是指在家庭成员承担赡养、扶养义务的基础上，由政府和社会为老年人提供的生活照料、医疗保健、康复护理、文化娱乐、精神慰藉、紧急救援、安宁疗护等服务。
地域和事项 · 「本省行政区域内的养老服务以及相关扶持保障、监督管理等活动，适用本条例。」
-/
def domain_7b8e5a0b6768_2 : Domain := ⟨"吉林省", "", "的养老服务以及相关扶持保障、监督管理等活动", false⟩
def check_7b8e5a0b6768_2 := route domain_7b8e5a0b6768_2
theorem rule_7b8e5a0b6768_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7b8e5a0b6768_2 p c fact other = .included ↔ territory domain_7b8e5a0b6768_2 p c ∧
    fact domain_7b8e5a0b6768_2.subject = .yes ∧ (domain_7b8e5a0b6768_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7b8e5a0b6768_2 p c fact other
example : check_7b8e5a0b6768_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_7b8e5a0b6768_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7b8e5a0b6768_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文
第三条　本条例适用于本省行政区域内从事与农业机械有关活动的单位和个人。
地域和事项 · 「本条例适用于本省行政区域内从事与农业机械有关活动的单位和个人。」
-/
def domain_5659c0141131_3 : Domain := ⟨"吉林省", "", "从事与农业机械有关活动的单位和个人", false⟩
def check_5659c0141131_3 := route domain_5659c0141131_3
theorem rule_5659c0141131_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5659c0141131_3 p c fact other = .included ↔ territory domain_5659c0141131_3 p c ∧
    fact domain_5659c0141131_3.subject = .yes ∧ (domain_5659c0141131_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_5659c0141131_3 p c fact other
example : check_5659c0141131_3 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_5659c0141131_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5659c0141131_3 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文
第三十二条　使用农业机械应当符合下列规定：
（一）保持机件完好，安全设施齐全，技术状态良好；     （二）固定作业时，场所选择、机具安装、电源装配符合技术规范，安全保护设施和消防器材齐全有效；
（三）拖拉机牵引、悬挂的配套机具、挂车符合农业机械运行安全技术条件，上道路行驶的拖拉机挂车应当按照国家规定的标准安装灯光显示装置、安全制动装置；
（四）不得擅自对农业动力行走机械作出影响安全技术性能的改装、改制。
分项义务 · 「使用农业机械应当符合下列规定：」
-/
def check_5659c0141131_32 := review .obligation 4
theorem rule_5659c0141131_32 (xs : List Item) :
    check_5659c0141131_32 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_5659c0141131_32 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_5659c0141131_32 (List.replicate 4 .yes) = .clear := by decide
example : check_5659c0141131_32 (List.replicate 4 .unknown) = .pending := by decide
example : check_5659c0141131_32 (List.replicate 3 .no) = .wrongCount := by decide

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文
第三十五条　拖拉机、联合收割机驾驶员应当遵守下列规定：
（一）随车携带行驶证、驾驶证；
（二）饮酒后不得驾驶拖拉机、联合收割机；
（三）不得驾驶与本人证件准驾机型不符的拖拉机、联合收割机；
（四）不得驾驶报废、拼装的拖拉机、联合收割机；
（五）不得将拖拉机、联合收割机交给无驾驶证或者驾驶证被暂扣的人员驾驶；
（六）不得违反规定载人。
分项义务 · 「拖拉机、联合收割机驾驶员应当遵守下列规定：」
-/
def check_5659c0141131_35 := review .obligation 6
theorem rule_5659c0141131_35 (xs : List Item) :
    check_5659c0141131_35 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5659c0141131_35 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5659c0141131_35 (List.replicate 6 .yes) = .clear := by decide
example : check_5659c0141131_35 (List.replicate 6 .unknown) = .pending := by decide
example : check_5659c0141131_35 (List.replicate 5 .no) = .wrongCount := by decide

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文
第五十三条　拖拉机、联合收割机驾驶员有下列行为之一的，由县级以上农业机械安全监理机构给予警告，责令改正，并处五十元罚款：
（一）驾驶无号牌、行驶证的拖拉机、联合收割机的；     （二）驾驶证未经审验，驾驶未经检验或者检验不合格的拖拉机、联合收割机的；
（三）违反安全操作规程的；
（四）上道路行驶的拖拉机挂车未喷涂放大牌号或者未安装灯光显示装置、安全制动装置的；
（五）使用转借的拖拉机、联合收割机登记证书、号牌、行驶证、驾驶证的。
对驾驶无号牌、行驶证的拖拉机、联合收割机的，县级以上农业机械安全监理机构可以就地暂扣拖拉机、联合收割机，待查验证件后准予放行。
列举情形之一 · 「拖拉机、联合收割机驾驶员有下列行为之一的，由县级以上农业机械安全监理机构给予警告，责令改正，并处五十元罚款：」
-/
def check_5659c0141131_53 := review .alternative 5
theorem rule_5659c0141131_53 (xs : List Item) :
    check_5659c0141131_53 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_5659c0141131_53 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_5659c0141131_53 (List.replicate 5 .no) = .clear := by decide
example : check_5659c0141131_53 (List.replicate 5 .unknown) = .pending := by decide
example : check_5659c0141131_53 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文
第二条　在本省行政区域内从事农作物种质资源保护与利用、品种选育、种子生产经营和管理等活动，适用本条例。
本条例所称农作物种子（以下简称种子），是指农作物的种植材料或者繁殖材料，包括籽粒、果实、根、茎、苗、芽、叶、花等。
地域和事项 · 「在本省行政区域内从事农作物种质资源保护与利用、品种选育、种子生产经营和管理等活动，适用本条例。」
-/
def domain_77ac511e913e_2 : Domain := ⟨"吉林省", "", "从事农作物种质资源保护与利用、品种选育、种子生产经营和管理等活动", false⟩
def check_77ac511e913e_2 := route domain_77ac511e913e_2
theorem rule_77ac511e913e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_77ac511e913e_2 p c fact other = .included ↔ territory domain_77ac511e913e_2 p c ∧
    fact domain_77ac511e913e_2.subject = .yes ∧ (domain_77ac511e913e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_77ac511e913e_2 p c fact other
example : check_77ac511e913e_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_77ac511e913e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_77ac511e913e_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文
第六十九条　农业农村主管部门有下列行为之一，由本级人民政府或者上级人民政府有关部门责令改正，对负有责任的主管人员和其他直接责任人员依法给予处分：
（一）不依法作出行政许可决定的；
（二）发现违法行为或者接到对违法行为的举报不予查处的；
（三）其他未依照本条例规定履行职责的行为的。
违反本条例第五十二条规定，农业农村主管部门工作人员从事种子生产经营活动的，依法给予处分。
列举情形之一 · 「农业农村主管部门有下列行为之一，由本级人民政府或者上级人民政府有关部门责令改正，对负有责任的主管人员和其他直接责任人员依法给予处分：」
-/
def check_77ac511e913e_69 := review .alternative 3
theorem rule_77ac511e913e_69 (xs : List Item) :
    check_77ac511e913e_69 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_77ac511e913e_69 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_77ac511e913e_69 (List.replicate 3 .no) = .clear := by decide
example : check_77ac511e913e_69 (List.replicate 3 .unknown) = .pending := by decide
example : check_77ac511e913e_69 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《吉林省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f22cfa20a90
原文
第二十三条　供水单位应当健全和完善农村供水管水员制度，农村供水管水员应当履行下列义务：
（一）按照有关规定收取水费；
（二）负责水源、管道、设施设备巡查工作；
（三）负责设施设备日常管护及简易维修；
（四）按照有关规定做好供水突发事件处理，并及时上报供水单位或者主管部门。
分项义务 · 「供水单位应当健全和完善农村供水管水员制度，农村供水管水员应当履行下列义务：」
-/
def check_14a4fb4679e8_23 := review .obligation 4
theorem rule_14a4fb4679e8_23 (xs : List Item) :
    check_14a4fb4679e8_23 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_14a4fb4679e8_23 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_14a4fb4679e8_23 (List.replicate 4 .yes) = .clear := by decide
example : check_14a4fb4679e8_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_14a4fb4679e8_23 (List.replicate 3 .no) = .wrongCount := by decide

/- 《吉林省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f22cfa20a90
原文
第三十一条　用水户应当履行下列义务：
（一）按时足额缴纳水费；
（二）不得擅自改变用水性质；
（三）不得擅自改装、迁移、拆除结算水表之前的供水设施设备；
（四）不得盗用或者擅自向其他单位和个人转供水；
（五）变更或者终止用水的，应当到供水单位办理相关手续；
（六）保证计量设施的正常使用，负责户内供水设施设备管护工作，防止漏水、冻管、爆管等情况发生；
（七）承担新增集中供水工程的入户管网部分所需费用；
（八）法律、法规规定的其他义务。
分项义务 · 「用水户应当履行下列义务：」
-/
def check_14a4fb4679e8_31 := review .obligation 8
theorem rule_14a4fb4679e8_31 (xs : List Item) :
    check_14a4fb4679e8_31 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_14a4fb4679e8_31 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_14a4fb4679e8_31 (List.replicate 8 .yes) = .clear := by decide
example : check_14a4fb4679e8_31 (List.replicate 8 .unknown) = .pending := by decide
example : check_14a4fb4679e8_31 (List.replicate 7 .no) = .wrongCount := by decide

/- 《吉林省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0186019114101b31
原文
第二条　本省行政区域内农村公路的规划、建设、使用、养护、管理以及其他与农村公路有关的活动，适用本条例。
本条例所称农村公路，是指包括县道、乡道和纳入农村公路规划的村道及其附属设施。
地域和事项 · 「本省行政区域内农村公路的规划、建设、使用、养护、管理以及其他与农村公路有关的活动，适用本条例。」
-/
def domain_2bc483dbde76_2 : Domain := ⟨"吉林省", "", "农村公路的规划、建设、使用、养护、管理以及其他与农村公路有关的活动", false⟩
def check_2bc483dbde76_2 := route domain_2bc483dbde76_2
theorem rule_2bc483dbde76_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2bc483dbde76_2 p c fact other = .included ↔ territory domain_2bc483dbde76_2 p c ∧
    fact domain_2bc483dbde76_2.subject = .yes ∧ (domain_2bc483dbde76_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2bc483dbde76_2 p c fact other
example : check_2bc483dbde76_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_2bc483dbde76_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2bc483dbde76_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文
第四条　订立承包合同，必须遵守下列原则：
（一）遵守法律、法规以及国家的指令性计划和政策；
（二）兼顾国家、集体和个人的利益；
（三）符合集体经济组织的章程和决议；
（四）民主公开、协商一致、公平合理、诚实信用；
（五）保护自然资源和生态环境。
分项义务 · 「订立承包合同，必须遵守下列原则：」
-/
def check_4d9ebb1a4ac5_4 := review .obligation 5
theorem rule_4d9ebb1a4ac5_4 (xs : List Item) :
    check_4d9ebb1a4ac5_4 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_4d9ebb1a4ac5_4 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_4d9ebb1a4ac5_4 (List.replicate 5 .yes) = .clear := by decide
example : check_4d9ebb1a4ac5_4 (List.replicate 5 .unknown) = .pending := by decide
example : check_4d9ebb1a4ac5_4 (List.replicate 4 .no) = .wrongCount := by decide

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文
第三十三条　承包合同有下列情形之一的，为无效承包合同：
（一）违反法律、法规以及国家指令性计划和政策的；
（二）恶意串通，损害国家、集体或者第三人利益的；
（三）违反集体经济组织的章程或者决议的；
（四）采取欺诈、胁迫、仗权垄断或者其他不正当手段签订的；
（五）发包方无权发包的。
无效承包合同的确认权，属于承包合同管理机关和人民法院。
列举情形之一 · 「承包合同有下列情形之一的，为无效承包合同：」
-/
def check_4d9ebb1a4ac5_33 := review .alternative 5
theorem rule_4d9ebb1a4ac5_33 (xs : List Item) :
    check_4d9ebb1a4ac5_33 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_4d9ebb1a4ac5_33 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_4d9ebb1a4ac5_33 (List.replicate 5 .no) = .clear := by decide
example : check_4d9ebb1a4ac5_33 (List.replicate 5 .unknown) = .pending := by decide
example : check_4d9ebb1a4ac5_33 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《吉林省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6de416dc1d3b
原文
第三条　本省行政区域内农民专业合作社的设立、运行以及指导、扶持、服务等活动，适用本条例。
地域和事项 · 「本省行政区域内农民专业合作社的设立、运行以及指导、扶持、服务等活动，适用本条例。」
-/
def domain_9b3e29d2d188_3 : Domain := ⟨"吉林省", "", "农民专业合作社的设立、运行以及指导、扶持、服务等活动", false⟩
def check_9b3e29d2d188_3 := route domain_9b3e29d2d188_3
theorem rule_9b3e29d2d188_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9b3e29d2d188_3 p c fact other = .included ↔ territory domain_9b3e29d2d188_3 p c ∧
    fact domain_9b3e29d2d188_3.subject = .yes ∧ (domain_9b3e29d2d188_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_9b3e29d2d188_3 p c fact other
example : check_9b3e29d2d188_3 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_9b3e29d2d188_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9b3e29d2d188_3 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f61ffdc6fde
原文
第十一条　劳动保障监察人员在履行监督检查职责时，应当遵守下列规定：
（一）不得妨碍被检查单位正常的生产、经营活动；
（二）不得利用职务之便谋取私利；
（三）不得泄露案情和被检查单位的商业秘密；
（四）不得参与被检查单位安排的任何有碍公正执法的活动；
（五）为举报人保密。
分项义务 · 「劳动保障监察人员在履行监督检查职责时，应当遵守下列规定：」
-/
def check_83574a9fca6b_11 := review .obligation 5
theorem rule_83574a9fca6b_11 (xs : List Item) :
    check_83574a9fca6b_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_83574a9fca6b_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_83574a9fca6b_11 (List.replicate 5 .yes) = .clear := by decide
example : check_83574a9fca6b_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_83574a9fca6b_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文
第十七条　用人单位与劳动者协商一致可以订立无固定期限劳动合同。有下列情形之一的，劳动者提出申请或者同意续订、订立劳动合同的，除劳动者提出订立固定期限劳动合同外，用人单位应当与其订立无固定期限劳动合同：
（一）在同一用人单位连续工作满十年以上的；
（二）用人单位初次实行劳动合同制度或者国有企业改制重新订立劳动合同时，劳动者在该用人单位连续工作满十年且距法定退休年龄不足十年的；
（三）连续订立二次固定期限劳动合同，且劳动者没有《中华人民共和国劳动合同法》第三十九条和第四十条第一项、第二项规定的情形，续订劳动合同的。
用人单位自用工之日起满一年不与劳动者订立书面劳动合同的，视为用人单位与劳动者已订立无固定期限劳动合同。
列举情形之一 · 「有下列情形之一的，劳动者提出申请或者同意续订、订立劳动合同的，除劳动者提出订立固定期限劳动合同外，用人单位应当与其订立无固定期限劳动合同：」
-/
def check_3d8c3a79e706_17 := review .alternative 3
theorem rule_3d8c3a79e706_17 (xs : List Item) :
    check_3d8c3a79e706_17 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_3d8c3a79e706_17 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_3d8c3a79e706_17 (List.replicate 3 .no) = .clear := by decide
example : check_3d8c3a79e706_17 (List.replicate 3 .unknown) = .pending := by decide
example : check_3d8c3a79e706_17 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文
第二条　本省行政区域内从事博物馆规划、建设、管理、服务、保障等相关活动，适用本条例。
地域和事项 · 「本省行政区域内从事博物馆规划、建设、管理、服务、保障等相关活动，适用本条例。」
-/
def domain_c585ace03d55_2 : Domain := ⟨"吉林省", "", "从事博物馆规划、建设、管理、服务、保障等相关活动", false⟩
def check_c585ace03d55_2 := route domain_c585ace03d55_2
theorem rule_c585ace03d55_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c585ace03d55_2 p c fact other = .included ↔ territory domain_c585ace03d55_2 p c ∧
    fact domain_c585ace03d55_2.subject = .yes ∧ (domain_c585ace03d55_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c585ace03d55_2 p c fact other
example : check_c585ace03d55_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_c585ace03d55_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c585ace03d55_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文
第二十九条　博物馆举办陈列展览，应当遵守下列规定：
（一）主题和内容应当符合宪法所确定的基本原则和维护国家安全与民族团结、弘扬爱国主义、倡导科学精神、普及科学知识、传播优秀文化、培养良好风尚、促进社会和谐、推动社会文明进步的要求；
（二）与办馆宗旨相适应，突出藏品特色；
（三）运用适当的技术、材料、工艺和表现手法，达到形式与内容的和谐统一；
（四）展品以原物、真迹为主，使用复制品、仿制品和替代品应当予以注明；
（五）采用多种形式提供科学、准确、生动的文字说明和讲解服务；
（六）法律、行政法规的其他有关规定。
陈列展览的主题和内容不适宜未成年人的，博物馆不得接纳未成年人。
分项义务 · 「博物馆举办陈列展览，应当遵守下列规定：」
-/
def check_c585ace03d55_29 := review .obligation 6
theorem rule_c585ace03d55_29 (xs : List Item) :
    check_c585ace03d55_29 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c585ace03d55_29 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c585ace03d55_29 (List.replicate 6 .yes) = .clear := by decide
example : check_c585ace03d55_29 (List.replicate 6 .unknown) = .pending := by decide
example : check_c585ace03d55_29 (List.replicate 5 .no) = .wrongCount := by decide

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文
第四十一条　博物馆参观人员应当遵守下列规定：
（一）爱护博物馆的展品、设备、设施及环境，不得损毁博物馆的展品、设备、设施；
（二）服从博物馆的管理，遵守公共秩序，不得在博物馆内追逐打闹、高声喧哗；
（三）遵守博物馆明示的其他规章制度。
博物馆参观人员违反前款规定的，博物馆工作人员应当予以劝阻、制止。
分项义务 · 「博物馆参观人员应当遵守下列规定：」
-/
def check_c585ace03d55_41 := review .obligation 3
theorem rule_c585ace03d55_41 (xs : List Item) :
    check_c585ace03d55_41 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_c585ace03d55_41 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_c585ace03d55_41 (List.replicate 3 .yes) = .clear := by decide
example : check_c585ace03d55_41 (List.replicate 3 .unknown) = .pending := by decide
example : check_c585ace03d55_41 (List.replicate 2 .no) = .wrongCount := by decide

/- 《吉林省危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc71cb38b018f
原文
第二条　本条例适用于本省行政区域内危险废物的产生、收集、贮存、运输、利用、处置等污染环境防治和监督管理活动。
本条例所称危险废物，是指列入国家危险废物名录或者根据国家规定的危险废物鉴别标准和鉴别方法认定的具有危险特性的固体废物。
地域和事项 · 「本条例适用于本省行政区域内危险废物的产生、收集、贮存、运输、利用、处置等污染环境防治和监督管理活动。」
-/
def domain_d09ea93f6dae_2 : Domain := ⟨"吉林省", "", "危险废物的产生、收集、贮存、运输、利用、处置等污染环境防治和监督管理活动", false⟩
def check_d09ea93f6dae_2 := route domain_d09ea93f6dae_2
theorem rule_d09ea93f6dae_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d09ea93f6dae_2 p c fact other = .included ↔ territory domain_d09ea93f6dae_2 p c ∧
    fact domain_d09ea93f6dae_2.subject = .yes ∧ (domain_d09ea93f6dae_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d09ea93f6dae_2 p c fact other
example : check_d09ea93f6dae_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_d09ea93f6dae_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d09ea93f6dae_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文
第二条　本省行政区域内历史文化名城、名镇、名村的保护与管理，适用本条例。
地域和事项 · 「本省行政区域内历史文化名城、名镇、名村的保护与管理，适用本条例。」
-/
def domain_cb72b751a051_2 : Domain := ⟨"吉林省", "", "历史文化名城、名镇、名村的保护与管理", false⟩
def check_cb72b751a051_2 := route domain_cb72b751a051_2
theorem rule_cb72b751a051_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cb72b751a051_2 p c fact other = .included ↔ territory domain_cb72b751a051_2 p c ∧
    fact domain_cb72b751a051_2.subject = .yes ∧ (domain_cb72b751a051_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cb72b751a051_2 p c fact other
example : check_cb72b751a051_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_cb72b751a051_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cb72b751a051_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文
第十九条　保护规划应当包括下列内容：
（一）保护原则、保护内容和保护范围；
（二）保护措施、开发强度和建设控制要求；
（三）传统格局和历史风貌保护要求；
（四）历史文化名镇、名村以及历史文化街区、历史地段的核心保护范围和建设控制地带；
（五）保护规划分期实施方案。
分项义务 · 「保护规划应当包括下列内容：」
-/
def check_cb72b751a051_19 := review .obligation 5
theorem rule_cb72b751a051_19 (xs : List Item) :
    check_cb72b751a051_19 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_cb72b751a051_19 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_cb72b751a051_19 (List.replicate 5 .yes) = .clear := by decide
example : check_cb72b751a051_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_cb72b751a051_19 (List.replicate 4 .no) = .wrongCount := by decide

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文
第二十三条　经依法批准的保护规划不得擅自修改。有下列情形之一，确需修改保护规划的，保护规划的组织编制机关应当向原审批机关提出专题报告，经同意后，方可编制修改方案：
（一）新发现重要历史文化遗存，或者历史文化遗存与环境发生重大变化，经评估确需修改保护规划的；
（二）因行政区划调整确需修改保护规划的；
（三）涉及公共利益的重大工程建设确需修改保护规划的；
（四）因生态环境保护、消防安全管理确需修改保护规划的；
（五）依法应当修改保护规划的其他情形。
修改后的保护规划，应当按照原审批程序报送审批、公布和备案。
列举情形之一 · 「有下列情形之一，确需修改保护规划的，保护规划的组织编制机关应当向原审批机关提出专题报告，经同意后，方可编制修改方案：」
-/
def check_cb72b751a051_23 := review .alternative 5
theorem rule_cb72b751a051_23 (xs : List Item) :
    check_cb72b751a051_23 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_cb72b751a051_23 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_cb72b751a051_23 (List.replicate 5 .no) = .clear := by decide
example : check_cb72b751a051_23 (List.replicate 5 .unknown) = .pending := by decide
example : check_cb72b751a051_23 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《吉林省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452590e600d71
原文
第二条　本条例适用于本省行政区域内预防和处置家庭暴力及相关工作。
地域和事项 · 「本条例适用于本省行政区域内预防和处置家庭暴力及相关工作。」
-/
def domain_11c9488d5318_2 : Domain := ⟨"吉林省", "", "预防和处置家庭暴力及相关工作", false⟩
def check_11c9488d5318_2 := route domain_11c9488d5318_2
theorem rule_11c9488d5318_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_11c9488d5318_2 p c fact other = .included ↔ territory domain_11c9488d5318_2 p c ∧
    fact domain_11c9488d5318_2.subject = .yes ∧ (domain_11c9488d5318_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_11c9488d5318_2 p c fact other
example : check_11c9488d5318_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_11c9488d5318_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_11c9488d5318_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f26ff2c4f26
原文
第二条　本省行政区域内开展哲学社会科学普及活动，适用本条例。
本条例所称哲学社会科学普及，是指采取公众易于理解、接受、参与的方式，普及哲学社会科学知识和成果、传播科学思想、弘扬科学精神和人文精神的活动。
地域和事项 · 「本省行政区域内开展哲学社会科学普及活动，适用本条例。」
-/
def domain_1496b6826732_2 : Domain := ⟨"吉林省", "", "开展哲学社会科学普及活动", false⟩
def check_1496b6826732_2 := route domain_1496b6826732_2
theorem rule_1496b6826732_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1496b6826732_2 p c fact other = .included ↔ territory domain_1496b6826732_2 p c ∧
    fact domain_1496b6826732_2.subject = .yes ∧ (domain_1496b6826732_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1496b6826732_2 p c fact other
example : check_1496b6826732_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_1496b6826732_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1496b6826732_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f26ff2c4f26
原文
第十条　各级社会科学界联合会在哲学社会科学普及工作中，履行下列职责：
（一）协助制定哲学社会科学普及工作计划；
（二）设立和管理哲学社会科学普及基地，加强对哲学社会科学普及基地的业务指导；
（三）组织和推动哲学社会科学类社会组织、学术交流基地、哲学社会科学普及基地开展哲学社会科学普及活动；
（四）协助建设哲学社会科学普及人才队伍；
（五）组织实施哲学社会科学普及活动项目；
（六）组织开展哲学社会科学普及交流合作；
（七）结合实际，按照有关规定协助建立哲学社会科学普及工作激励机制，健全哲学社会科学普及成果评价机制，组织实施哲学社会科学普及优秀成果的展示、转化、推荐和奖励；
（八）指导和支持下级社会科学界联合会开展哲学社会科学普及工作；
（九）承担哲学社会科学普及的其他工作。
分项义务 · 「各级社会科学界联合会在哲学社会科学普及工作中，履行下列职责：」
-/
def check_1496b6826732_10 := review .obligation 9
theorem rule_1496b6826732_10 (xs : List Item) :
    check_1496b6826732_10 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_1496b6826732_10 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_1496b6826732_10 (List.replicate 9 .yes) = .clear := by decide
example : check_1496b6826732_10 (List.replicate 9 .unknown) = .pending := by decide
example : check_1496b6826732_10 (List.replicate 8 .no) = .wrongCount := by decide

/- 《吉林省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd5983e1e15e8
原文
第三条　本条例适用于本省行政区域内的一切组织和个人。
地域和事项 · 「本条例适用于本省行政区域内的一切组织和个人。」
-/
def domain_df63dd0f45c9_3 : Domain := ⟨"吉林省", "", "的一切组织和个人", false⟩
def check_df63dd0f45c9_3 := route domain_df63dd0f45c9_3
theorem rule_df63dd0f45c9_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_df63dd0f45c9_3 p c fact other = .included ↔ territory domain_df63dd0f45c9_3 p c ∧
    fact domain_df63dd0f45c9_3.subject = .yes ∧ (domain_df63dd0f45c9_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_df63dd0f45c9_3 p c fact other
example : check_df63dd0f45c9_3 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_df63dd0f45c9_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_df63dd0f45c9_3 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b74610a48
原文
第三条　本省行政区域内的土地监察工作，适用本条例。
地域和事项 · 「本省行政区域内的土地监察工作，适用本条例。」
-/
def domain_f912aa76fab2_3 : Domain := ⟨"吉林省", "", "的土地监察工作", false⟩
def check_f912aa76fab2_3 := route domain_f912aa76fab2_3
theorem rule_f912aa76fab2_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f912aa76fab2_3 p c fact other = .included ↔ territory domain_f912aa76fab2_3 p c ∧
    fact domain_f912aa76fab2_3.subject = .yes ∧ (domain_f912aa76fab2_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_f912aa76fab2_3 p c fact other
example : check_f912aa76fab2_3 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_f912aa76fab2_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f912aa76fab2_3 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文
第二条　本省行政区域内土地的保护、开发、利用和监督管理，适用本条例。
地域和事项 · 「本省行政区域内土地的保护、开发、利用和监督管理，适用本条例。」
-/
def domain_818527fe48c0_2 : Domain := ⟨"吉林省", "", "土地的保护、开发、利用和监督管理", false⟩
def check_818527fe48c0_2 := route domain_818527fe48c0_2
theorem rule_818527fe48c0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_818527fe48c0_2 p c fact other = .included ↔ territory domain_818527fe48c0_2 p c ∧
    fact domain_818527fe48c0_2.subject = .yes ∧ (domain_818527fe48c0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_818527fe48c0_2 p c fact other
example : check_818527fe48c0_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_818527fe48c0_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_818527fe48c0_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6a5d42113900
原文
第四条　县级以上人民政府负责地方志工作的机构主管本行政区域的地方志工作，组织本条例的实施，履行下列职责：
（一）制定地方志工作规划、规范和编纂方案；
（二）组织、指导、监督和检查地方志工作；
（三）统一组织编纂、出版以行政区域名称冠名的地方志书和综合年鉴；
（四）对本行政区域内地方志书、综合年鉴的开发利用实行统一管理；
（五）培训地方志专业人员；
（六）征集、保存地方志文献和资料，整理旧志；
（七）开展地方志理论研究；
（八）完成本级人民政府和上级地方志工作机构交办的其他任务。
分项义务 · 「县级以上人民政府负责地方志工作的机构主管本行政区域的地方志工作，组织本条例的实施，履行下列职责：」
-/
def check_c89f8631037f_4 := review .obligation 8
theorem rule_c89f8631037f_4 (xs : List Item) :
    check_c89f8631037f_4 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_c89f8631037f_4 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_c89f8631037f_4 (List.replicate 8 .yes) = .clear := by decide
example : check_c89f8631037f_4 (List.replicate 8 .unknown) = .pending := by decide
example : check_c89f8631037f_4 (List.replicate 7 .no) = .wrongCount := by decide

/- 《吉林省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285188621143
原文
第二条　本条例适用于本省行政区域内的地质灾害防治。
地域和事项 · 「本条例适用于本省行政区域内的地质灾害防治。」
-/
def domain_2d8205710ad5_2 : Domain := ⟨"吉林省", "", "的地质灾害防治", false⟩
def check_2d8205710ad5_2 := route domain_2d8205710ad5_2
theorem rule_2d8205710ad5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2d8205710ad5_2 p c fact other = .included ↔ territory domain_2d8205710ad5_2 p c ∧
    fact domain_2d8205710ad5_2.subject = .yes ∧ (domain_2d8205710ad5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2d8205710ad5_2 p c fact other
example : check_2d8205710ad5_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_2d8205710ad5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2d8205710ad5_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文
第二条　在本省行政区域内制定和实施城乡规划，在规划区内进行各项建设活动，适用本条例。
本条例所称城乡规划，包括城镇体系规划、城市规划、镇规划、乡规划和村庄规划。城市规划、镇规划分为总体规划和详细规划。详细规划分为控制性详细规划和修建性详细规划。
本条例所称规划区，是指城市、镇、乡和村庄的建成区以及因城乡建设和发展需要，必须实行规划控制的区域。规划区的具体范围由有关人民政府在组织编制的城乡规划中，根据城乡经济社会发展水平和统筹城乡发展的需要划定。
地域和事项 · 「在本省行政区域内制定和实施城乡规划，在规划区内进行各项建设活动，适用本条例。」
-/
def domain_65f2c8c814b3_2 : Domain := ⟨"吉林省", "", "制定和实施城乡规划，在规划区内进行各项建设活动", false⟩
def check_65f2c8c814b3_2 := route domain_65f2c8c814b3_2
theorem rule_65f2c8c814b3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_65f2c8c814b3_2 p c fact other = .included ↔ territory domain_65f2c8c814b3_2 p c ∧
    fact domain_65f2c8c814b3_2.subject = .yes ∧ (domain_65f2c8c814b3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_65f2c8c814b3_2 p c fact other
example : check_65f2c8c814b3_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_65f2c8c814b3_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_65f2c8c814b3_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc725930b01fc
原文
第六条　县级以上人民政府城市供热主管部门应当履行下列职责：
（一）审核、发放《经营许可证》；
（二）监督热经营企业履行法定义务和约定义务；
（三）对热经营企业的产品和服务质量以及安全生产情况进行监督；
（四）受理投诉、协调处理供热纠纷；
（五）在发生危及或者可能危及公共利益、公共安全等紧急情况时，组织符合条件的热经营企业临时接管供热经营项目；
（六）建立健全供热服务规范与考核体系，对热经营企业的服务质量、履行义务等情况定期进行考核，并于每年度供热期结束后向社会公布考核结果。
分项义务 · 「县级以上人民政府城市供热主管部门应当履行下列职责：」
-/
def check_1e8b5130c80e_6 := review .obligation 6
theorem rule_1e8b5130c80e_6 (xs : List Item) :
    check_1e8b5130c80e_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_1e8b5130c80e_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_1e8b5130c80e_6 (List.replicate 6 .yes) = .clear := by decide
example : check_1e8b5130c80e_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_1e8b5130c80e_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文
第二条　本条例适用于本省行政区域内城市公共客运规划、建设、经营、乘坐、管理活动。
地域和事项 · 「本条例适用于本省行政区域内城市公共客运规划、建设、经营、乘坐、管理活动。」
-/
def domain_4f7b9d5e80c3_2 : Domain := ⟨"吉林省", "", "城市公共客运规划、建设、经营、乘坐、管理活动", false⟩
def check_4f7b9d5e80c3_2 := route domain_4f7b9d5e80c3_2
theorem rule_4f7b9d5e80c3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4f7b9d5e80c3_2 p c fact other = .included ↔ territory domain_4f7b9d5e80c3_2 p c ∧
    fact domain_4f7b9d5e80c3_2.subject = .yes ∧ (domain_4f7b9d5e80c3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4f7b9d5e80c3_2 p c fact other
example : check_4f7b9d5e80c3_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_4f7b9d5e80c3_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4f7b9d5e80c3_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文
第二十九条　城市公共汽电车客运经营者应当遵守下列规定：
（一）按照核定的线路、站点、车次和时间运营；
（二）按时向城市交通运输主管部门报送统计报表；
（三）执行价格管理部门规定的收费标准；
（四）为车辆配备线路走向示意图、价格表、乘客须知、禁烟标志、特殊乘客专用座位、投诉电话等服务设施和标志；
（五）制定从业人员的安全操作规程，对驾驶员、调度员、售票员进行安全和服务的教育培训；
（六）遇有抢险救灾和突发事件等特殊情况，服从当地人民政府的指挥调度；
（七）不得安排不符合规定条件的人员从事运营；
（八）按照运营协议的约定运营。
分项义务 · 「城市公共汽电车客运经营者应当遵守下列规定：」
-/
def check_4f7b9d5e80c3_29 := review .obligation 8
theorem rule_4f7b9d5e80c3_29 (xs : List Item) :
    check_4f7b9d5e80c3_29 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_4f7b9d5e80c3_29 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_4f7b9d5e80c3_29 (List.replicate 8 .yes) = .clear := by decide
example : check_4f7b9d5e80c3_29 (List.replicate 8 .unknown) = .pending := by decide
example : check_4f7b9d5e80c3_29 (List.replicate 7 .no) = .wrongCount := by decide

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文
第三十条　城市公共汽电车驾驶员和售票员应当遵守下列规定：
（一）按照核定的线路、站点、车次和时间运营；
（二）执行价格管理部门规定的收费标准；
（三）运营车辆因故障不能正常行驶时，及时向乘客说明原因，并安排乘客免费换乘同线路同方向车辆，后续车辆驾驶员和售票员不得拒载；
（四）不得拒绝按规定使用优惠凭证的乘客乘车；
（五）按照规定驾驶车辆，提供安全服务；
（六）不得拒载、甩客、敲诈乘客、站外上下客、滞站揽客。
分项义务 · 「城市公共汽电车驾驶员和售票员应当遵守下列规定：」
-/
def check_4f7b9d5e80c3_30 := review .obligation 6
theorem rule_4f7b9d5e80c3_30 (xs : List Item) :
    check_4f7b9d5e80c3_30 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_4f7b9d5e80c3_30 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_4f7b9d5e80c3_30 (List.replicate 6 .yes) = .clear := by decide
example : check_4f7b9d5e80c3_30 (List.replicate 6 .unknown) = .pending := by decide
example : check_4f7b9d5e80c3_30 (List.replicate 5 .no) = .wrongCount := by decide

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文
第三十一条　乘坐城市公共汽电车应当遵守下列规定：
（一）按顺序排队等候乘车，先下后上；
（二）上车主动购票、投币或者出示有效乘车凭证；
（三）儿童集体乘车的，应当按照人数购买车票；1名成人乘客可以免费携带1名身高1.2米（含1.2米）以下的儿童；
（四）醉酒者、精神病患者、行为不能自理者和学龄前儿童应当有看护陪同方可乘车；
（五）不得在车厢内吸烟、吐痰、乱扔杂物；
（六）不得携带易燃、易爆、剧毒等危险品或者易污染、损伤他人的物品；
（七）不得违反有关规定携带动物乘车；
（八）遵守其他有关乘车规定。
分项义务 · 「乘坐城市公共汽电车应当遵守下列规定：」
-/
def check_4f7b9d5e80c3_31 := review .obligation 8
theorem rule_4f7b9d5e80c3_31 (xs : List Item) :
    check_4f7b9d5e80c3_31 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_4f7b9d5e80c3_31 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_4f7b9d5e80c3_31 (List.replicate 8 .yes) = .clear := by decide
example : check_4f7b9d5e80c3_31 (List.replicate 8 .unknown) = .pending := by decide
example : check_4f7b9d5e80c3_31 (List.replicate 7 .no) = .wrongCount := by decide

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文
第三十三条　有下列情形之一的，城市人民政府应当对城市公共汽电车客运经营者给予相应的补贴或者补偿：
（一）执行政府规定的限制价格造成的政策性亏损；
（二）执行优惠乘车政策减少的收入；
（三）完成政府指令性任务增加的支出。
补贴和补偿应当及时拨付，不得拖欠或者挪用。补贴和补偿办法由城市人民政府制定。
列举情形之一 · 「有下列情形之一的，城市人民政府应当对城市公共汽电车客运经营者给予相应的补贴或者补偿：」
-/
def check_4f7b9d5e80c3_33 := review .alternative 3
theorem rule_4f7b9d5e80c3_33 (xs : List Item) :
    check_4f7b9d5e80c3_33 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_4f7b9d5e80c3_33 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_4f7b9d5e80c3_33 (List.replicate 3 .no) = .clear := by decide
example : check_4f7b9d5e80c3_33 (List.replicate 3 .unknown) = .pending := by decide
example : check_4f7b9d5e80c3_33 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文
第四十六条　出租汽车客运经营者应当遵守下列规定：
（一）按时向城市交通运输主管部门报送统计报表；
（二）确定车辆驾驶员并到城市交通运输主管部门备案，办理服务监督卡；
（三）执行价格管理部门规定的收费标准，公示收费项目和收费标准，向出租汽车驾驶员发放客运出租汽车专用票据；
（四）与聘用的驾驶员依法签订劳动合同，不得损害驾驶员的合法权益；
（五）公布服务监督电话，及时处理投诉；
（六）对驾驶员进行安全和服务的教育培训；
（七）不得私自安装、改动、维修计价器和拆卸计价器铅封；
（八）不得安排未取得驾驶员从业资格证和服务监督卡的人员运营。
分项义务 · 「出租汽车客运经营者应当遵守下列规定：」
-/
def check_4f7b9d5e80c3_46 := review .obligation 8
theorem rule_4f7b9d5e80c3_46 (xs : List Item) :
    check_4f7b9d5e80c3_46 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_4f7b9d5e80c3_46 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_4f7b9d5e80c3_46 (List.replicate 8 .yes) = .clear := by decide
example : check_4f7b9d5e80c3_46 (List.replicate 8 .unknown) = .pending := by decide
example : check_4f7b9d5e80c3_46 (List.replicate 7 .no) = .wrongCount := by decide

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文
第二条　本条例适用于本省行政区域内的城市建成区以及由县级以上人民政府确定的实行城市化管理的其他地区。
地域和事项 · 「本条例适用于本省行政区域内的城市建成区以及由县级以上人民政府确定的实行城市化管理的其他地区。」
-/
def domain_fc175734a1ee_2 : Domain := ⟨"吉林省", "", "的城市建成区以及由县级以上人民政府确定的实行城市化管理的其他地区", false⟩
def check_fc175734a1ee_2 := route domain_fc175734a1ee_2
theorem rule_fc175734a1ee_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fc175734a1ee_2 p c fact other = .included ↔ territory domain_fc175734a1ee_2 p c ∧
    fact domain_fc175734a1ee_2.subject = .yes ∧ (domain_fc175734a1ee_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fc175734a1ee_2 p c fact other
example : check_fc175734a1ee_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_fc175734a1ee_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fc175734a1ee_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文
第二条　本条例适用于本省行政区域内与促进多元化解纠纷有关的工作和活动。
地域和事项 · 「本条例适用于本省行政区域内与促进多元化解纠纷有关的工作和活动。」
-/
def domain_7e9aa5386f95_2 : Domain := ⟨"吉林省", "", "与促进多元化解纠纷有关的工作和活动", false⟩
def check_7e9aa5386f95_2 := route domain_7e9aa5386f95_2
theorem rule_7e9aa5386f95_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7e9aa5386f95_2 p c fact other = .included ↔ territory domain_7e9aa5386f95_2 p c ∧
    fact domain_7e9aa5386f95_2.subject = .yes ∧ (domain_7e9aa5386f95_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7e9aa5386f95_2 p c fact other
example : check_7e9aa5386f95_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_7e9aa5386f95_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7e9aa5386f95_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文
第二条　本省行政区域内大数据建设管理、发展应用、生态培育、安全保障以及相关活动，适用本条例。
本条例所称大数据，是指以容量大、类型多、存取速度快、应用价值高为主要特征的数据集合，以及对数据集合开发利用形成的新技术、新业态。
地域和事项 · 「本省行政区域内大数据建设管理、发展应用、生态培育、安全保障以及相关活动，适用本条例。」
-/
def domain_d64efb7df639_2 : Domain := ⟨"吉林省", "", "大数据建设管理、发展应用、生态培育、安全保障以及相关活动", false⟩
def check_d64efb7df639_2 := route domain_d64efb7df639_2
theorem rule_d64efb7df639_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d64efb7df639_2 p c fact other = .included ↔ territory domain_d64efb7df639_2 p c ∧
    fact domain_d64efb7df639_2.subject = .yes ∧ (domain_d64efb7df639_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d64efb7df639_2 p c fact other
example : check_d64efb7df639_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_d64efb7df639_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d64efb7df639_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7
原文
第二条　本条例适用于本省行政区域内的大气污染防治。
地域和事项 · 「本条例适用于本省行政区域内的大气污染防治。」
-/
def domain_0ca52f429a69_2 : Domain := ⟨"吉林省", "", "的大气污染防治", false⟩
def check_0ca52f429a69_2 := route domain_0ca52f429a69_2
theorem rule_0ca52f429a69_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0ca52f429a69_2 p c fact other = .included ↔ territory domain_0ca52f429a69_2 p c ∧
    fact domain_0ca52f429a69_2.subject = .yes ∧ (domain_0ca52f429a69_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0ca52f429a69_2 p c fact other
example : check_0ca52f429a69_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_0ca52f429a69_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0ca52f429a69_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7
原文
第二十五条　禁止在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目。
餐饮服务业经营者应当遵守下列规定：
（一）按照规范设置餐饮业专用烟道；
（二）设置油烟净化装置，定期进行清洗维护，并保证其正常运行，实现达标排放；
（三）油烟不得排入地下管网；
（四）不得在当地人民政府禁止的时段和区域内露天烧烤。
分项义务 · 「餐饮服务业经营者应当遵守下列规定：」
-/
def check_0ca52f429a69_25 := review .obligation 4
theorem rule_0ca52f429a69_25 (xs : List Item) :
    check_0ca52f429a69_25 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_0ca52f429a69_25 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_0ca52f429a69_25 (List.replicate 4 .yes) = .clear := by decide
example : check_0ca52f429a69_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_0ca52f429a69_25 (List.replicate 3 .no) = .wrongCount := by decide

/- 《吉林省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f27d903254
原文
第二条　本省行政区域内学前教育的实施和管理，适用本条例。
地域和事项 · 「本省行政区域内学前教育的实施和管理，适用本条例。」
-/
def domain_fa9cb7ce2361_2 : Domain := ⟨"吉林省", "", "学前教育的实施和管理", false⟩
def check_fa9cb7ce2361_2 := route domain_fa9cb7ce2361_2
theorem rule_fa9cb7ce2361_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fa9cb7ce2361_2 p c fact other = .included ↔ territory domain_fa9cb7ce2361_2 p c ∧
    fact domain_fa9cb7ce2361_2.subject = .yes ∧ (domain_fa9cb7ce2361_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fa9cb7ce2361_2 p c fact other
example : check_fa9cb7ce2361_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_fa9cb7ce2361_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fa9cb7ce2361_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017738cd39d242fb
原文
第二条　本条例适用于本省行政区域内的宗教事务及其相关管理活动。
地域和事项 · 「本条例适用于本省行政区域内的宗教事务及其相关管理活动。」
-/
def domain_60fdad97aa85_2 : Domain := ⟨"吉林省", "", "的宗教事务及其相关管理活动", false⟩
def check_60fdad97aa85_2 := route domain_60fdad97aa85_2
theorem rule_60fdad97aa85_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_60fdad97aa85_2 p c fact other = .included ↔ territory domain_60fdad97aa85_2 p c ∧
    fact domain_60fdad97aa85_2.subject = .yes ∧ (domain_60fdad97aa85_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_60fdad97aa85_2 p c fact other
example : check_60fdad97aa85_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_60fdad97aa85_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_60fdad97aa85_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017738cd39d242fb
原文
第三十六条　外国人在本省从事宗教活动应当遵守下列规定：
（一）不得干涉宗教团体、宗教院校、宗教活动场所、宗教临时活动地点内部事务；
（二）不得成立宗教组织、设立宗教办事机构、设立宗教活动场所或者开办宗教院校、举办宗教培训班；
（三）不得在中国公民中发展教徒、委任宗教教职人员；
（四）不得擅自在宗教团体、宗教院校、宗教活动场所、宗教临时活动地点讲经、讲道；
（五）不得散发宗教宣传品；
（六）不得从事法律、法规、规章禁止的其他宗教活动。
分项义务 · 「外国人在本省从事宗教活动应当遵守下列规定：」
-/
def check_60fdad97aa85_36 := review .obligation 6
theorem rule_60fdad97aa85_36 (xs : List Item) :
    check_60fdad97aa85_36 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_60fdad97aa85_36 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_60fdad97aa85_36 (List.replicate 6 .yes) = .clear := by decide
example : check_60fdad97aa85_36 (List.replicate 6 .unknown) = .pending := by decide
example : check_60fdad97aa85_36 (List.replicate 5 .no) = .wrongCount := by decide

/- 《吉林省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c95604306
原文
第三条　本办法适用于本省行政区域内的农业技术推广活动。
地域和事项 · 「本办法适用于本省行政区域内的农业技术推广活动。」
-/
def domain_d713a09afa9a_3 : Domain := ⟨"吉林省", "", "的农业技术推广活动", false⟩
def check_d713a09afa9a_3 := route domain_d713a09afa9a_3
theorem rule_d713a09afa9a_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d713a09afa9a_3 p c fact other = .included ↔ territory domain_d713a09afa9a_3 p c ∧
    fact domain_d713a09afa9a_3.subject = .yes ∧ (domain_d713a09afa9a_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_d713a09afa9a_3 p c fact other
example : check_d713a09afa9a_3 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_d713a09afa9a_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d713a09afa9a_3 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c95604306
原文
第四条　农业技术推广应当遵循下列原则：
（一）有利于农业的发展；
（二）尊重农业劳动者意愿；
（三）因地制宜，经过试验、示范；
（四）国家、农村集体经济组织扶持；
（五）实行农业技术推广机构、科研单位、有关学校与群众性科技组织、科技人员、农业劳动者相结合；
（六）讲求农业生产的经济效益、社会效益和生态效益。
分项义务 · 「农业技术推广应当遵循下列原则：」
-/
def check_d713a09afa9a_4 := review .obligation 6
theorem rule_d713a09afa9a_4 (xs : List Item) :
    check_d713a09afa9a_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_d713a09afa9a_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_d713a09afa9a_4 (List.replicate 6 .yes) = .clear := by decide
example : check_d713a09afa9a_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_d713a09afa9a_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《吉林省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef3f841a727ef
原文
第三条　县级以上人民政府依法设立反恐怖主义工作领导机构，在上级反恐怖主义工作领导机构的领导和指挥下，负责本地区反恐怖主义工作。
反恐怖主义工作领导机构应当履行下列工作职责：
（一）贯彻落实上级反恐怖主义工作领导机构工作部署安排，制定和实施本地区反恐怖主义工作规划、计划；
（二）建立和落实反恐怖主义工作责任制，明确反恐怖主义工作领导机构成员单位、工作联系单位及其职责；
（三）领导和指挥本地区反恐怖主义专项行动和恐怖主义事件的处置工作；
（四）协调督促落实反恐怖主义情况侦查调查、安全防范、应对处置、宣传教育工作；
（五）开展反恐怖主义工作监督检查、考核评价，发现问题的，责令改正，视情况予以约谈、通报，并可以向有关机关提出对相关责任人员的处理建议；
（六）国家和本省规定的其他职责。
反恐怖主义工作领导机构应当建立和完善常态化工作机制，其办事机构设在同级公安机关，并承担日常工作。
分项义务 · 「反恐怖主义工作领导机构应当履行下列工作职责：」
-/
def check_78b7ebe0ec96_3 := review .obligation 6
theorem rule_78b7ebe0ec96_3 (xs : List Item) :
    check_78b7ebe0ec96_3 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_78b7ebe0ec96_3 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_78b7ebe0ec96_3 (List.replicate 6 .yes) = .clear := by decide
example : check_78b7ebe0ec96_3 (List.replicate 6 .unknown) = .pending := by decide
example : check_78b7ebe0ec96_3 (List.replicate 5 .no) = .wrongCount := by decide

/- 《吉林省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef3f841a727ef
原文
第七条　依法确定为防范恐怖袭击重点目标的管理单位应当履行下列职责：
（一）制定防范和应对处置恐怖活动预案以及出入登记、值班、巡逻、守卫检查等防范措施，每年定期组织反恐怖主义培训和演练，根据情况启动应急响应机制，提升安全防范等级；
（二）建立反恐怖主义工作专项经费制度，配备、更新防范和处置设备、设施，并保障设备、设施的正常运行；
（三）指定相关机构或者责任人员负责反恐怖主义工作，明确岗位职责；
（四）实行风险评估，实时监测安全威胁，建立公共安全视频图像信息系统值班监看、信息保存使用、运行维护等管理制度，并建立工作档案，完善内部安全管理；
（五）定期向公安机关和有关部门报告防范措施落实和责任人员、机构设立变更以及重大基础设施改造等情况；
（六）法律、法规规定的其他职责。
分项义务 · 「依法确定为防范恐怖袭击重点目标的管理单位应当履行下列职责：」
-/
def check_78b7ebe0ec96_7 := review .obligation 6
theorem rule_78b7ebe0ec96_7 (xs : List Item) :
    check_78b7ebe0ec96_7 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_78b7ebe0ec96_7 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_78b7ebe0ec96_7 (List.replicate 6 .yes) = .clear := by decide
example : check_78b7ebe0ec96_7 (List.replicate 6 .unknown) = .pending := by decide
example : check_78b7ebe0ec96_7 (List.replicate 5 .no) = .wrongCount := by decide

/- 《吉林省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394634e34395
原文
第二条　本办法适用于本省行政区域内的城市居民委员会和乡、民族乡、镇人民政府所在地设立的居民委员会。
地域和事项 · 「本办法适用于本省行政区域内的城市居民委员会和乡、民族乡、镇人民政府所在地设立的居民委员会。」
-/
def domain_7c539404dc9a_2 : Domain := ⟨"吉林省", "", "的城市居民委员会和乡、民族乡、镇人民政府所在地设立的居民委员会", false⟩
def check_7c539404dc9a_2 := route domain_7c539404dc9a_2
theorem rule_7c539404dc9a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7c539404dc9a_2 p c fact other = .included ↔ territory domain_7c539404dc9a_2 p c ∧
    fact domain_7c539404dc9a_2.subject = .yes ∧ (domain_7c539404dc9a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7c539404dc9a_2 p c fact other
example : check_7c539404dc9a_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_7c539404dc9a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7c539404dc9a_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d45eac86da2
原文
第二条　本办法适用于本省行政区域内从事档案收集、整理、保护、利用、信息化建设及其监督管理等活动。
地域和事项 · 「本办法适用于本省行政区域内从事档案收集、整理、保护、利用、信息化建设及其监督管理等活动。」
-/
def domain_beb67fa0e75a_2 : Domain := ⟨"吉林省", "", "从事档案收集、整理、保护、利用、信息化建设及其监督管理等活动", false⟩
def check_beb67fa0e75a_2 := route domain_beb67fa0e75a_2
theorem rule_beb67fa0e75a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_beb67fa0e75a_2 p c fact other = .included ↔ territory domain_beb67fa0e75a_2 p c ∧
    fact domain_beb67fa0e75a_2.subject = .yes ∧ (domain_beb67fa0e75a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_beb67fa0e75a_2 p c fact other
example : check_beb67fa0e75a_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_beb67fa0e75a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_beb67fa0e75a_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69c10fed381f
原文
第二条　在本省行政区域内开发、利用、节约、保护、管理水资源，防治水害，适用本办法。
地域和事项 · 「在本省行政区域内开发、利用、节约、保护、管理水资源，防治水害，适用本办法。」
-/
def domain_417957edae3a_2 : Domain := ⟨"吉林省", "", "开发、利用、节约、保护、管理水资源，防治水害", false⟩
def check_417957edae3a_2 := route domain_417957edae3a_2
theorem rule_417957edae3a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_417957edae3a_2 p c fact other = .included ↔ territory domain_417957edae3a_2 p c ∧
    fact domain_417957edae3a_2.subject = .yes ∧ (domain_417957edae3a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_417957edae3a_2 p c fact other
example : check_417957edae3a_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_417957edae3a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_417957edae3a_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文
第二条　本办法适用于本省行政区域内的矿山企业和个体采矿者以及从事与矿山安全有关活动的单位和个人。
地域和事项 · 「本办法适用于本省行政区域内的矿山企业和个体采矿者以及从事与矿山安全有关活动的单位和个人。」
-/
def domain_6661b50fcd3a_2 : Domain := ⟨"吉林省", "", "的矿山企业和个体采矿者以及从事与矿山安全有关活动的单位和个人", false⟩
def check_6661b50fcd3a_2 := route domain_6661b50fcd3a_2
theorem rule_6661b50fcd3a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6661b50fcd3a_2 p c fact other = .included ↔ territory domain_6661b50fcd3a_2 p c ∧
    fact domain_6661b50fcd3a_2.subject = .yes ∧ (domain_6661b50fcd3a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6661b50fcd3a_2 p c fact other
example : check_6661b50fcd3a_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_6661b50fcd3a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6661b50fcd3a_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666823e2d77bf
原文
第二条　本省行政区域内家庭教育的实施、指导、支持、服务等活动，适用本条例。
本条例所称家庭教育，是指父母或者其他监护人为促进未成年人全面健康成长，对其实施的道德品质、心理健康、身体素质、生活技能、文化修养、行为习惯等方面的培育、引导和影响。
地域和事项 · 「本省行政区域内家庭教育的实施、指导、支持、服务等活动，适用本条例。」
-/
def domain_2c2c9f7ed72f_2 : Domain := ⟨"吉林省", "", "家庭教育的实施、指导、支持、服务等活动", false⟩
def check_2c2c9f7ed72f_2 := route domain_2c2c9f7ed72f_2
theorem rule_2c2c9f7ed72f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2c2c9f7ed72f_2 p c fact other = .included ↔ territory domain_2c2c9f7ed72f_2 p c ∧
    fact domain_2c2c9f7ed72f_2.subject = .yes ∧ (domain_2c2c9f7ed72f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2c2c9f7ed72f_2 p c fact other
example : check_2c2c9f7ed72f_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_2c2c9f7ed72f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2c2c9f7ed72f_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174526a0485103e
原文
第二条　本条例适用于本省行政区域内依法设立的广播电视台（站）、发射台、转播台、微波站、卫星地面站、监测台以及广播电视传输网的广播电视设施的保护。
地域和事项 · 「本条例适用于本省行政区域内依法设立的广播电视台（站）、发射台、转播台、微波站、卫星地面站、监测台以及广播电视传输网的广播电视设施的保护。」
-/
def domain_68763c07e918_2 : Domain := ⟨"吉林省", "", "依法设立的广播电视台（站）、发射台、转播台、微波站、卫星地面站、监测台以及广播电视传输网的广播电视设施的保护", false⟩
def check_68763c07e918_2 := route domain_68763c07e918_2
theorem rule_68763c07e918_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_68763c07e918_2 p c fact other = .included ↔ territory domain_68763c07e918_2 p c ∧
    fact domain_68763c07e918_2.subject = .yes ∧ (domain_68763c07e918_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_68763c07e918_2 p c fact other
example : check_68763c07e918_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_68763c07e918_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_68763c07e918_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009aea2a4d7d
原文
第二条　在本省行政区域内新建、扩建和改建房屋建筑工程和市政基础设施工程（以下统称房屋市政工程）相关建筑市场活动及其监督管理，适用本条例。
本条例所称房屋建筑工程，是指各类房屋建筑及其附属设施和与其配套的线路、管道、设备安装工程以及建筑装饰装修工程。
本条例所称市政基础设施工程，是指城市道路、桥梁、轨道交通、供水、排水、供气、供暖、环卫、污水处理、垃圾处理、防涝、地下公共设施及其附属设施的土建、管道、设备安装工程。
地域和事项 · 「在本省行政区域内新建、扩建和改建房屋建筑工程和市政基础设施工程（以下统称房屋市政工程）相关建筑市场活动及其监督管理，适用本条例。」
-/
def domain_251b2e9bf458_2 : Domain := ⟨"吉林省", "", "新建、扩建和改建房屋建筑工程和市政基础设施工程（以下统称房屋市政工程）相关建筑市场活动及其监督管理", false⟩
def check_251b2e9bf458_2 := route domain_251b2e9bf458_2
theorem rule_251b2e9bf458_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_251b2e9bf458_2 p c fact other = .included ↔ territory domain_251b2e9bf458_2 p c ∧
    fact domain_251b2e9bf458_2.subject = .yes ∧ (domain_251b2e9bf458_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_251b2e9bf458_2 p c fact other
example : check_251b2e9bf458_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_251b2e9bf458_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_251b2e9bf458_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文
第十七条　勘察设计文件应当符合下列要求：
（一）满足勘察设计合同的要求；
（二）符合勘察设计标准、规范、规程及有关规定；
（三）计算准确，文字说明清楚，图纸清晰；
（四）设计文件应当以审查合格的勘察文件为依据；
（五）有勘察设计单位法定代表人、技术负责人及有关勘察设计人员逐级审核签字；
（六）加盖单位公章、出图专用章、单位资质证号章、注册执业人员专用章；
（七）法律法规规定的其他要求。
分项义务 · 「勘察设计文件应当符合下列要求：」
-/
def check_35b941641280_17 := review .obligation 7
theorem rule_35b941641280_17 (xs : List Item) :
    check_35b941641280_17 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_35b941641280_17 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_35b941641280_17 (List.replicate 7 .yes) = .clear := by decide
example : check_35b941641280_17 (List.replicate 7 .unknown) = .pending := by decide
example : check_35b941641280_17 (List.replicate 6 .no) = .wrongCount := by decide

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文
第四十四条　勘察设计单位不得有下列行为：
（一）未按照工程建设强制性标准进行勘察设计，或者弄虚作假、提供虚假成果资料；
（二）涂改、倒卖、出租、出借或者以其他非法形式转让资质证书及图章，以及以其他单位名义承包业务或者允许其他单位、个人以本单位名义承包业务；
（三）将承包的业务转包或者违法分包；
（四）采用国家和省明令淘汰、禁止使用的建筑材料或者指定建筑材料、建筑构配件的生产厂、供应商（有特殊要求的建筑材料、专用设备和工艺生产线除外）；
（五）扣押注册执业人员的注册证书、执业印章等法定执业凭证。
分项禁止 · 「勘察设计单位不得有下列行为：」
-/
def check_35b941641280_44 := review .prohibition 5
theorem rule_35b941641280_44 (xs : List Item) :
    check_35b941641280_44 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_35b941641280_44 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_35b941641280_44 (List.replicate 5 .no) = .clear := by decide
example : check_35b941641280_44 (List.replicate 5 .unknown) = .pending := by decide
example : check_35b941641280_44 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《吉林省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f63dd936ff4
原文
第三条　本条例适用于本省行政区域内的单位和个人。
地域和事项 · 「本条例适用于本省行政区域内的单位和个人。」
-/
def domain_510bd08061f5_3 : Domain := ⟨"吉林省", "", "的单位和个人", false⟩
def check_510bd08061f5_3 := route domain_510bd08061f5_3
theorem rule_510bd08061f5_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_510bd08061f5_3 p c fact other = .included ↔ territory domain_510bd08061f5_3 p c ∧
    fact domain_510bd08061f5_3.subject = .yes ∧ (domain_510bd08061f5_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_510bd08061f5_3 p c fact other
example : check_510bd08061f5_3 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_510bd08061f5_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_510bd08061f5_3 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文
第二条　本省行政区域内的旅游活动及其监督管理，适用本条例。
地域和事项 · 「本省行政区域内的旅游活动及其监督管理，适用本条例。」
-/
def domain_919056f00d1e_2 : Domain := ⟨"吉林省", "", "的旅游活动及其监督管理", false⟩
def check_919056f00d1e_2 := route domain_919056f00d1e_2
theorem rule_919056f00d1e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_919056f00d1e_2 p c fact other = .included ↔ territory domain_919056f00d1e_2 p c ∧
    fact domain_919056f00d1e_2.subject = .yes ∧ (domain_919056f00d1e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_919056f00d1e_2 p c fact other
example : check_919056f00d1e_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_919056f00d1e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_919056f00d1e_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文
第五十六条　旅游者应当履行下列义务：
（一）遵守国家法律、法规和相关的规章制度；
（二）信守旅游合同；
（三）爱护旅游资源，保护环境和旅游设施；
（四）尊重旅游地的民族风俗习惯和宗教信仰；
（五）遵守社会公德，尊重服务者，抵制不良风气，摒弃不文明行为；
（六）遵守公共秩序和安全规定，服从导游和领队的安全告知和警示；
（七）不得损害当地居民的合法权益，不得干扰他人的旅游活动，不得损害旅游经营者和旅游从业人员的合法权益。
未履行上述义务，造成人身伤害或者财产损失以及社会不良影响的，依法承担相应的责任。
分项义务 · 「旅游者应当履行下列义务：」
-/
def check_919056f00d1e_56 := review .obligation 7
theorem rule_919056f00d1e_56 (xs : List Item) :
    check_919056f00d1e_56 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_919056f00d1e_56 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_919056f00d1e_56 (List.replicate 7 .yes) = .clear := by decide
example : check_919056f00d1e_56 (List.replicate 7 .unknown) = .pending := by decide
example : check_919056f00d1e_56 (List.replicate 6 .no) = .wrongCount := by decide

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文
第六十二条　从事边境旅游领队业务，应当取得边境旅游领队证。申请取得边境旅游领队证，应当符合下列条件：
（一）已取得导游证；
（二）具有大专以上学历；
（三）取得相关语言水平测试等级证书或者经省、市（州）旅游主管部门组织的相关语言水平测试合格；
（四）具有两年以上旅行社经理、计划调度员或者导游等相关从业经历；
（五）与经营边境旅游业务的旅行社订立劳动合同。
被吊销边境旅游领队证之日起未逾三年的，不得重新申请取得边境旅游领队证。
分项义务 · 「申请取得边境旅游领队证，应当符合下列条件：」
-/
def check_919056f00d1e_62 := review .obligation 5
theorem rule_919056f00d1e_62 (xs : List Item) :
    check_919056f00d1e_62 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_919056f00d1e_62 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_919056f00d1e_62 (List.replicate 5 .yes) = .clear := by decide
example : check_919056f00d1e_62 (List.replicate 5 .unknown) = .pending := by decide
example : check_919056f00d1e_62 (List.replicate 4 .no) = .wrongCount := by decide

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文
第二条　在本省行政区域内使用无线电频谱资源，设置、使用无线电台（站），研制、生产、进口、销售无线电发射设备，使用辐射无线电波的非无线电设备以及从事无线电管理活动，适用本条例。国家另有规定的，从其规定。
地域及另有规定 · 「在本省行政区域内使用无线电频谱资源，设置、使用无线电台（站），研制、生产、进口、销售无线电发射设备，使用辐射无线电波的非无线电设备以及从事无线电管理活动，适用本条例。国家另有规定的，从其规定。」
-/
def domain_f7d5f7ad694b_2 : Domain := ⟨"吉林省", "", "使用无线电频谱资源，设置、使用无线电台（站），研制、生产、进口、销售无线电发射设备，使用辐射无线电波的非无线电设备以及从事无线电管理活动", true⟩
def check_f7d5f7ad694b_2 := route domain_f7d5f7ad694b_2
theorem rule_f7d5f7ad694b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f7d5f7ad694b_2 p c fact other = .included ↔ territory domain_f7d5f7ad694b_2 p c ∧
    fact domain_f7d5f7ad694b_2.subject = .yes ∧ (domain_f7d5f7ad694b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f7d5f7ad694b_2 p c fact other
example : check_f7d5f7ad694b_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_f7d5f7ad694b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f7d5f7ad694b_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide
example : check_f7d5f7ad694b_2 "吉林省" "" (fun _ => .yes) .yes = .refer := by decide
example : check_f7d5f7ad694b_2 "吉林省" "" (fun _ => .yes) .unknown = .unconfirmed := by decide

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文
第十二条　有下列情形之一的，原指配机构可以调整或者收回指配频率：
（一）国家修改无线电频率划分规定的；
（二）使用单位和个人无正当理由两年不使用指配频率或者其使用的设备未达到国家规范要求的；
（三）未按照国家规定缴纳无线电频率资源占用费的；
（四）法律、法规规定的其他情形。
因国家修改频率划分需要调整频率时，无线电管理机构应当提前发布有关调整或者提前收回频率的公告，协调频率使用者在规定的时间内进行调整。因调整频率给使用者造成财产损失的，应当依法给予补偿。
列举情形之一 · 「有下列情形之一的，原指配机构可以调整或者收回指配频率：」
-/
def check_f7d5f7ad694b_12 := review .alternative 4
theorem rule_f7d5f7ad694b_12 (xs : List Item) :
    check_f7d5f7ad694b_12 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_f7d5f7ad694b_12 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_f7d5f7ad694b_12 (List.replicate 4 .no) = .clear := by decide
example : check_f7d5f7ad694b_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_f7d5f7ad694b_12 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文
第二条　在本省行政区域内从事动物饲养、屠宰、经营、隔离、无害化处理、运输，动物产品生产、加工、经营、运输、贮藏以及参与无规定动物疫病区建设管理相关活动的单位或者个人，适用本条例。
地域和事项 · 「在本省行政区域内从事动物饲养、屠宰、经营、隔离、无害化处理、运输，动物产品生产、加工、经营、运输、贮藏以及参与无规定动物疫病区建设管理相关活动的单位或者个人，适用本条例。」
-/
def domain_788e56ce49a4_2 : Domain := ⟨"吉林省", "", "从事动物饲养、屠宰、经营、隔离、无害化处理、运输，动物产品生产、加工、经营、运输、贮藏以及参与无规定动物疫病区建设管理相关活动的单位或者个人", false⟩
def check_788e56ce49a4_2 := route domain_788e56ce49a4_2
theorem rule_788e56ce49a4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_788e56ce49a4_2 p c fact other = .included ↔ territory domain_788e56ce49a4_2 p c ∧
    fact domain_788e56ce49a4_2.subject = .yes ∧ (domain_788e56ce49a4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_788e56ce49a4_2 p c fact other
example : check_788e56ce49a4_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_788e56ce49a4_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_788e56ce49a4_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d898fb1da0fed
原文
第四条　县级以上人民政府负责妇女儿童工作的机构，负责未成年人保护工作的组织、协调、指导、督促，履行下列职责：
（一）贯彻实施未成年人保护的相关法律法规，组织开展法律法规贯彻实施情况的监督、检查；
（二）组织制定未成年人保护年度工作计划，推动贯彻落实；
（三）组织开展未成年人保护工作情况调研，研究未成年人保护的重要工作、重大事项、重点问题；
（四）督促有关部门在各自职责范围内做好相关工作，协调推动解决未成年人保护的突出问题；
（五）组织开展未成年人保护宣传教育、培训，总结、推广工作经验；
（六）依法做好未成年人保护的其他工作。
分项义务 · 「县级以上人民政府负责妇女儿童工作的机构，负责未成年人保护工作的组织、协调、指导、督促，履行下列职责：」
-/
def check_b606c4ec4455_4 := review .obligation 6
theorem rule_b606c4ec4455_4 (xs : List Item) :
    check_b606c4ec4455_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b606c4ec4455_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b606c4ec4455_4 (List.replicate 6 .yes) = .clear := by decide
example : check_b606c4ec4455_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_b606c4ec4455_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《吉林省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301841886bc7c3bfa
原文
第二十二条　机动车排放检验机构应当遵守下列规定：
（一）按照国家和省规定的排放检验方法、技术规范进行检验；
（二）依法通过计量认证，使用经依法检定合格的机动车排放检验设备；
（三）与生态环境主管部门联网，并实时传送检验数据和视频影像等信息，实现检验数据实时共享；
（四）建立机动车排放检验档案，并按国家规定保存检验信息和有关技术资料；
（五）法律、法规和技术规范规定的其他事项。
机动车排放检验机构及其负责人对检验数据真实性和准确性负责，不得伪造排放检验结果或者出具虚假排放检验报告。
分项义务 · 「机动车排放检验机构应当遵守下列规定：」
-/
def check_d42be48565b9_22 := review .obligation 5
theorem rule_d42be48565b9_22 (xs : List Item) :
    check_d42be48565b9_22 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d42be48565b9_22 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d42be48565b9_22 (List.replicate 5 .yes) = .clear := by decide
example : check_d42be48565b9_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_d42be48565b9_22 (List.replicate 4 .no) = .wrongCount := by decide

/- 《吉林省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301841886bc7c3bfa
原文
第二十四条　机动车维修单位应当遵守下列规定：
（一）按照防治大气污染的要求和国家有关技术规范进行维修，使维修后的机动车达到规定的排放标准，并提供相应的维修服务质量保证；
（二）不得提供临时更换机动车污染控制装置等弄虚作假服务使机动车通过排放检验；
（三）法律、法规和国家规定的其他事项。
分项义务 · 「机动车维修单位应当遵守下列规定：」
-/
def check_d42be48565b9_24 := review .obligation 3
theorem rule_d42be48565b9_24 (xs : List Item) :
    check_d42be48565b9_24 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_d42be48565b9_24 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_d42be48565b9_24 (List.replicate 3 .yes) = .clear := by decide
example : check_d42be48565b9_24 (List.replicate 3 .unknown) = .pending := by decide
example : check_d42be48565b9_24 (List.replicate 2 .no) = .wrongCount := by decide

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
原文
第二条　本办法适用于本省行政区域内村民委员会的选举工作。
地域和事项 · 「本办法适用于本省行政区域内村民委员会的选举工作。」
-/
def domain_7844bf58a150_2 : Domain := ⟨"吉林省", "", "村民委员会的选举工作", false⟩
def check_7844bf58a150_2 := route domain_7844bf58a150_2
theorem rule_7844bf58a150_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7844bf58a150_2 p c fact other = .included ↔ territory domain_7844bf58a150_2 p c ∧
    fact domain_7844bf58a150_2.subject = .yes ∧ (domain_7844bf58a150_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7844bf58a150_2 p c fact other
example : check_7844bf58a150_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_7844bf58a150_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7844bf58a150_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
原文
第十条　村镇规划的编制，应当遵循下列原则：
（一）根据国民经济和社会发展计划，结合当地经济发展的现状和要求，以及自然环境、资源条件和历史情况等，统筹兼顾，综合部署村镇的各项建设；
（二）处理好近期建设与远景发展、改造与新建的关系，使村镇的性质和建设的规模、速度和标准，同经济发展和农民生活水平相适应；
（三）合理用地，节约用地，各项建设应当相对集中，充分利用原有建设用地，严格控制占用耕地和林地；
（四）有利生产、方便生活，合理安排住宅、乡（镇）村企业、乡（镇）村公共设施和公益事业等的建设布局，促进农村各项事业协调发展，并适当留有发展余地；
（五）保护和改善生态环境，防治污染和其他公害，加强绿化和村容镇貌、环境卫生建设。
分项义务 · 「村镇规划的编制，应当遵循下列原则：」
-/
def check_19385eb33238_10 := review .obligation 5
theorem rule_19385eb33238_10 (xs : List Item) :
    check_19385eb33238_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_19385eb33238_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_19385eb33238_10 (List.replicate 5 .yes) = .clear := by decide
example : check_19385eb33238_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_19385eb33238_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文
第二条　在本省行政区域内从事林业有害生物监测预报、检疫检验、预防除治及监督管理等活动，适用本条例。
地域和事项 · 「在本省行政区域内从事林业有害生物监测预报、检疫检验、预防除治及监督管理等活动，适用本条例。」
-/
def domain_49e360636412_2 : Domain := ⟨"吉林省", "", "从事林业有害生物监测预报、检疫检验、预防除治及监督管理等活动", false⟩
def check_49e360636412_2 := route domain_49e360636412_2
theorem rule_49e360636412_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_49e360636412_2 p c fact other = .included ↔ territory domain_49e360636412_2 p c ∧
    fact domain_49e360636412_2.subject = .yes ∧ (domain_49e360636412_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_49e360636412_2 p c fact other
example : check_49e360636412_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_49e360636412_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_49e360636412_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省林地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69dcf4ab38b8
原文
第二十五条　建设工程需要临时占用林地的，必须遵守下列规定：
（一）临时占用重点林区的林地，非重点林区的防护林或者特种用途林地，其他林地面积10公顷以上的，由省人民政府林业和草原主管部门审批；
（二）临时占用非重点林区的除防护林和特种用途林以外的其他林地面积5公顷以上10公顷以下的，由设区的市和自治州人民政府林业主管部门审批；
（三）临时占用非重点林区的除防护林和特种用途林以外的其他林地面积5公顷以下的，由县级人民政府林业主管部门审批。
分项义务 · 「建设工程需要临时占用林地的，必须遵守下列规定：」
-/
def check_ab302f4a14e9_25 := review .obligation 3
theorem rule_ab302f4a14e9_25 (xs : List Item) :
    check_ab302f4a14e9_25 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_ab302f4a14e9_25 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_ab302f4a14e9_25 (List.replicate 3 .yes) = .clear := by decide
example : check_ab302f4a14e9_25 (List.replicate 3 .unknown) = .pending := by decide
example : check_ab302f4a14e9_25 (List.replicate 2 .no) = .wrongCount := by decide

/- 《吉林省林地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69dcf4ab38b8
原文
第二十六条　森林经营单位在所经营的范围内修建直接为林业生产服务的工程设施需要占用林地的，应当遵守下列规定：
（一）重点国有林区森林经营单位需要占用林地的，非重点林区国有森林经营单位需要占用林地的，由省人民政府林业和草原主管部门批准；
（二）其他森林经营单位或者个人需要占用林地的，由县级人民政府林业和草原主管部门批准。
前款所称直接为林业生产服务的工程设施是指《中华人民共和国森林法实施条例》规定的工程设施。
分项义务 · 「森林经营单位在所经营的范围内修建直接为林业生产服务的工程设施需要占用林地的，应当遵守下列规定：」
-/
def check_ab302f4a14e9_26 := review .obligation 2
theorem rule_ab302f4a14e9_26 (xs : List Item) :
    check_ab302f4a14e9_26 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_ab302f4a14e9_26 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_ab302f4a14e9_26 (List.replicate 2 .yes) = .clear := by decide
example : check_ab302f4a14e9_26 (List.replicate 2 .unknown) = .pending := by decide
example : check_ab302f4a14e9_26 (List.replicate 1 .no) = .wrongCount := by decide

/- 《吉林省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de626061c03
原文
第二条　在本省行政区域内从事林木种质资源保护和利用、林木品种选育以及林木种子生产经营、服务和管理等活动，适用本条例。
地域和事项 · 「在本省行政区域内从事林木种质资源保护和利用、林木品种选育以及林木种子生产经营、服务和管理等活动，适用本条例。」
-/
def domain_5ef15016643f_2 : Domain := ⟨"吉林省", "", "从事林木种质资源保护和利用、林木品种选育以及林木种子生产经营、服务和管理等活动", false⟩
def check_5ef15016643f_2 := route domain_5ef15016643f_2
theorem rule_5ef15016643f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5ef15016643f_2 p c fact other = .included ↔ territory domain_5ef15016643f_2 p c ∧
    fact domain_5ef15016643f_2.subject = .yes ∧ (domain_5ef15016643f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5ef15016643f_2 p c fact other
example : check_5ef15016643f_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_5ef15016643f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5ef15016643f_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de626061c03
原文
第三条　县级以上人民政府林业和草原主管部门负责本行政区域内林木种子管理工作，履行下列职责：
（一）执行有关林木种子的法律、法规；
（二）组织实施林木种业发展规划、林木种子工程建设；
（三）保护和管理林木种质资源和新品种；
（四）指导林木品种的选育、引进、试验和林木良种繁育、推广；
（五）监督管理林木种子生产经营活动、林木种子质量；
（六）法律、法规规定的其他职责。
县级以上人民政府其他有关部门按照各自的职责做好林木种子工作。
分项义务 · 「县级以上人民政府林业和草原主管部门负责本行政区域内林木种子管理工作，履行下列职责：」
-/
def check_5ef15016643f_3 := review .obligation 6
theorem rule_5ef15016643f_3 (xs : List Item) :
    check_5ef15016643f_3 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5ef15016643f_3 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5ef15016643f_3 (List.replicate 6 .yes) = .clear := by decide
example : check_5ef15016643f_3 (List.replicate 6 .unknown) = .pending := by decide
example : check_5ef15016643f_3 (List.replicate 5 .no) = .wrongCount := by decide

/- 《吉林省民用建筑节能与发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a52442c6d52
原文
第三十二条　在禁止使用粘土砖的区域内，相关单位应当遵守下列规定：
（一）建设单位不得要求设计单位、施工单位使用粘土砖；
（二）设计单位应当根据国家和省禁止使用粘土砖的规定进行设计；
（三）施工图设计文件审查机构不得通过违反规定采用粘土砖的施工图设计文件；
（四）施工单位应当采用经审查通过的施工图设计文件中要求的墙体材料进行施工；
（五）工程监理单位应当按照国家和省禁止使用粘土砖的有关规定实施监理。
分项义务 · 「在禁止使用粘土砖的区域内，相关单位应当遵守下列规定：」
-/
def check_c31abd5f85ef_32 := review .obligation 5
theorem rule_c31abd5f85ef_32 (xs : List Item) :
    check_c31abd5f85ef_32 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c31abd5f85ef_32 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c31abd5f85ef_32 (List.replicate 5 .yes) = .clear := by decide
example : check_c31abd5f85ef_32 (List.replicate 5 .unknown) = .pending := by decide
example : check_c31abd5f85ef_32 (List.replicate 4 .no) = .wrongCount := by decide

/- 《吉林省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f284da325d
原文
第二条　本条例适用于本省行政区域内民用机场（以下简称机场）的规划、建设、使用、管理及其相关活动。
地域和事项 · 「本条例适用于本省行政区域内民用机场（以下简称机场）的规划、建设、使用、管理及其相关活动。」
-/
def domain_91b31d7a41ce_2 : Domain := ⟨"吉林省", "", "民用机场（以下简称机场）的规划、建设、使用、管理及其相关活动", false⟩
def check_91b31d7a41ce_2 := route domain_91b31d7a41ce_2
theorem rule_91b31d7a41ce_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_91b31d7a41ce_2 p c fact other = .included ↔ territory domain_91b31d7a41ce_2 p c ∧
    fact domain_91b31d7a41ce_2.subject = .yes ∧ (domain_91b31d7a41ce_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_91b31d7a41ce_2 p c fact other
example : check_91b31d7a41ce_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_91b31d7a41ce_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_91b31d7a41ce_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省气象信息服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef3ef81812745
原文
第二条　在本省行政区域内从事气象信息服务及监督管理活动，适用本条例。
地域和事项 · 「在本省行政区域内从事气象信息服务及监督管理活动，适用本条例。」
-/
def domain_948b9a0cbd3d_2 : Domain := ⟨"吉林省", "", "从事气象信息服务及监督管理活动", false⟩
def check_948b9a0cbd3d_2 := route domain_948b9a0cbd3d_2
theorem rule_948b9a0cbd3d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_948b9a0cbd3d_2 p c fact other = .included ↔ territory domain_948b9a0cbd3d_2 p c ∧
    fact domain_948b9a0cbd3d_2.subject = .yes ∧ (domain_948b9a0cbd3d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_948b9a0cbd3d_2 p c fact other
example : check_948b9a0cbd3d_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_948b9a0cbd3d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_948b9a0cbd3d_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892bef4495c
原文
第二条　本条例适用于本省行政区域内气象设施和气象探测环境的保护。
本条例所称气象设施，是指气象探测设施、气象信息专用传输设施和大型气象专用技术装备等。
本条例所称气象探测环境，是指为避开各种干扰，保证气象探测设施准确获得气象探测信息所必需的最小距离构成的环境空间。
地域和事项 · 「本条例适用于本省行政区域内气象设施和气象探测环境的保护。」
-/
def domain_0821c50c221d_2 : Domain := ⟨"吉林省", "", "气象设施和气象探测环境的保护", false⟩
def check_0821c50c221d_2 := route domain_0821c50c221d_2
theorem rule_0821c50c221d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0821c50c221d_2 p c fact other = .included ↔ territory domain_0821c50c221d_2 p c ∧
    fact domain_0821c50c221d_2.subject = .yes ∧ (domain_0821c50c221d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0821c50c221d_2 p c fact other
example : check_0821c50c221d_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_0821c50c221d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0821c50c221d_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
