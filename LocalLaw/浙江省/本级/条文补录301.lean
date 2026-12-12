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

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文
第十条　自贸试验区各片区管理机构（以下简称片区管理机构）负责自贸试验区本片区建设、管理等工作，履行下列职责：
（一）负责落实国家和省有关自贸试验区的各项政策措施，制定行政管理制度；
（二）组织实施片区各项发展规划，协调推进改革试点任务和重大投资项目建设；
（三）统筹协调片区内投资贸易、金融服务、招商引资、开发建设、人力资源、统计等有关工作，完善事中事后监管体系；
（四）协调海关、海事、边防检查、海警、金融监管、税务、邮政管理等部门在片区的相关工作；
（五）依法履行知识产权保护、生态环境保护、安全生产等有关职责；
（六）统筹发布片区各项公共信息，开展对外联络和交流；
（七）履行省、片区所在地设区的市人民政府赋予的其他职责。
片区所在地设区的市应当建立自贸试验区议事协调机制，统筹协调片区建设发展工作。
分项义务 · 「自贸试验区各片区管理机构（以下简称片区管理机构）负责自贸试验区本片区建设、管理等工作，履行下列职责：」
-/
def check_908c937e56f6_10 := review .obligation 7
theorem rule_908c937e56f6_10 (xs : List Item) :
    check_908c937e56f6_10 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_908c937e56f6_10 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_908c937e56f6_10 (List.replicate 7 .yes) = .clear := by decide
example : check_908c937e56f6_10 (List.replicate 7 .unknown) = .pending := by decide
example : check_908c937e56f6_10 (List.replicate 6 .no) = .wrongCount := by decide

/- 《浙江省“千万工程”条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f1972dfc3209
原文
第二条　本省行政区域内实施“千万工程”的相关活动，适用本条例。
本条例所称“千万工程”，即“千村示范、万村整治”工程，是指按照人与自然和谐共生、城乡融合发展的要求，以农村人居环境整治为切入点，发挥示范村的引领作用，深化推进环境提升、产业发展、服务优享、文化传承和村庄治理，持续造就万千美丽乡村、造福万千农民群众，推动实现全域共富、城乡和美的系统性、迭代性工程。
地域和事项 · 「本省行政区域内实施“千万工程”的相关活动，适用本条例。」
-/
def domain_d8a1775960fc_2 : Domain := ⟨"浙江省", "", "实施“千万工程”的相关活动", false⟩
def check_d8a1775960fc_2 := route domain_d8a1775960fc_2
theorem rule_d8a1775960fc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d8a1775960fc_2 p c fact other = .included ↔ territory domain_d8a1775960fc_2 p c ∧
    fact domain_d8a1775960fc_2.subject = .yes ∧ (domain_d8a1775960fc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d8a1775960fc_2 p c fact other
example : check_d8a1775960fc_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_d8a1775960fc_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d8a1775960fc_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f65b5736b2
原文
第二条　本省行政区域内专利的创造、运用、保护、管理和服务等活动，适用本条例。
地域和事项 · 「本省行政区域内专利的创造、运用、保护、管理和服务等活动，适用本条例。」
-/
def domain_22d3c53fcb99_2 : Domain := ⟨"浙江省", "", "专利的创造、运用、保护、管理和服务等活动", false⟩
def check_22d3c53fcb99_2 := route domain_22d3c53fcb99_2
theorem rule_22d3c53fcb99_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_22d3c53fcb99_2 p c fact other = .included ↔ territory domain_22d3c53fcb99_2 p c ∧
    fact domain_22d3c53fcb99_2.subject = .yes ∧ (domain_22d3c53fcb99_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_22d3c53fcb99_2 p c fact other
example : check_22d3c53fcb99_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_22d3c53fcb99_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_22d3c53fcb99_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f65b5736b2
原文
第二十四条　请求专利行政部门处理专利侵权纠纷，应当符合下列条件：
（一）请求人是专利权人或者利害关系人；
（二）有明确的被请求人和具体的请求事项、事实和理由；
（三）当事人之间无仲裁协议；
（四）当事人未向人民法院提起诉讼；
（五）属于专利行政部门管辖范围。
请求专利行政部门处理专利侵权纠纷，应当递交请求书、主体资格证明和联系方式、专利权有效证明等材料。
分项义务 · 「请求专利行政部门处理专利侵权纠纷，应当符合下列条件：」
-/
def check_22d3c53fcb99_24 := review .obligation 5
theorem rule_22d3c53fcb99_24 (xs : List Item) :
    check_22d3c53fcb99_24 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_22d3c53fcb99_24 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_22d3c53fcb99_24 (List.replicate 5 .yes) = .clear := by decide
example : check_22d3c53fcb99_24 (List.replicate 5 .unknown) = .pending := by decide
example : check_22d3c53fcb99_24 (List.replicate 4 .no) = .wrongCount := by decide

/- 《浙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1d191ef0574
原文
第二条　本省行政区域内的中医药事业发展及其监督管理活动，适用本条例。
地域和事项 · 「本省行政区域内的中医药事业发展及其监督管理活动，适用本条例。」
-/
def domain_baf7d672ccde_2 : Domain := ⟨"浙江省", "", "的中医药事业发展及其监督管理活动", false⟩
def check_baf7d672ccde_2 := route domain_baf7d672ccde_2
theorem rule_baf7d672ccde_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_baf7d672ccde_2 p c fact other = .included ↔ territory domain_baf7d672ccde_2 p c ∧
    fact domain_baf7d672ccde_2.subject = .yes ∧ (domain_baf7d672ccde_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_baf7d672ccde_2 p c fact other
example : check_baf7d672ccde_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_baf7d672ccde_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_baf7d672ccde_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c5f53d7867
原文
第二条　本省行政区域内义务教育的实施及其有关管理活动，适用本条例。
地域和事项 · 「本省行政区域内义务教育的实施及其有关管理活动，适用本条例。」
-/
def domain_741d521c1464_2 : Domain := ⟨"浙江省", "", "义务教育的实施及其有关管理活动", false⟩
def check_741d521c1464_2 := route domain_741d521c1464_2
theorem rule_741d521c1464_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_741d521c1464_2 p c fact other = .included ↔ territory domain_741d521c1464_2 p c ∧
    fact domain_741d521c1464_2.subject = .yes ∧ (domain_741d521c1464_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_741d521c1464_2 p c fact other
example : check_741d521c1464_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_741d521c1464_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_741d521c1464_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a025b39574101
原文
第二条　本省行政区域内乡镇人民代表大会工作和建设，适用本条例。
地域和事项 · 「本省行政区域内乡镇人民代表大会工作和建设，适用本条例。」
-/
def domain_9b4fa6d2f573_2 : Domain := ⟨"浙江省", "", "乡镇人民代表大会工作和建设", false⟩
def check_9b4fa6d2f573_2 := route domain_9b4fa6d2f573_2
theorem rule_9b4fa6d2f573_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9b4fa6d2f573_2 p c fact other = .included ↔ territory domain_9b4fa6d2f573_2 p c ∧
    fact domain_9b4fa6d2f573_2.subject = .yes ∧ (domain_9b4fa6d2f573_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9b4fa6d2f573_2 p c fact other
example : check_9b4fa6d2f573_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_9b4fa6d2f573_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9b4fa6d2f573_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a025b39574101
原文
第十条　主席团在人民代表大会闭会期间，负责处理日常工作，履行下列工作职责：
（一）安排代表听取和讨论本级人民政府的专项工作报告；
（二）组织代表检查宪法、法律、法规，上级人民代表大会及其常务委员会和本级人民代表大会决议、决定的实施情况；
（三）组织代表开展视察、调研和其他活动；
（四）听取和反映代表、群众对本级人民政府工作的建议、批评和意见；
（五）听取代表建议、批评和意见办理情况的报告并印发下一次人民代表大会会议；
（六）检查督促本级人民政府组织实施人民代表大会决定的事项和项目；
（七）对本行政区域内涉及公共利益的重大问题，向本级人民政府提出意见和建议；
（八）根据代表资格审查委员会提出的报告，确认本级人民代表大会代表的资格或者确定代表的当选无效；
（九）组织代表向原选区选民报告履职情况；
（十）受理代表、群众对本级人民政府以及基层国家工作人员的投诉，并负责转交有关机关和组织处理；
（十一）为代表履行职务提供必要的条件和服务；
（十二）协助县、乡两级选举委员会做好代表换届选举的有关工作；
（十三）主持本级人民代表大会代表的补选、辞职；
（十四）组织依法选举产生的国家工作人员进行宪法宣誓；
（十五）法律、法规规定的其他工作职责。
主席团在人民代表大会闭会期间的工作，向本级人民代表大会报告。
分项义务 · 「主席团在人民代表大会闭会期间，负责处理日常工作，履行下列工作职责：」
-/
def check_9b4fa6d2f573_10 := review .obligation 15
theorem rule_9b4fa6d2f573_10 (xs : List Item) :
    check_9b4fa6d2f573_10 xs = .unmet ↔ xs.length = 15 ∧ Item.no ∈ xs :=
  finding_iff .obligation 15 xs
example : check_9b4fa6d2f573_10 (.no :: List.replicate 14 .unknown) = .unmet := by decide
example : check_9b4fa6d2f573_10 (List.replicate 15 .yes) = .clear := by decide
example : check_9b4fa6d2f573_10 (List.replicate 15 .unknown) = .pending := by decide
example : check_9b4fa6d2f573_10 (List.replicate 14 .no) = .wrongCount := by decide

/- 《浙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a025b39574101
原文
第十二条　乡镇人民代表大会主席履行下列工作职责：
（一）召集并主持主席团会议，在人民代表大会闭会期间负责处理主席团的日常工作，组织实施人民代表大会和主席团决定的事项；
（二）组织代表宣传贯彻宪法、法律、法规；
（三）根据主席团的决定，组织代表开展执法检查、视察、调研等活动；
（四）联系本级人民代表大会代表和在本行政区域内的上级人民代表大会代表，反映代表和人民群众对本级人民政府工作的建议、批评和意见；
（五）检查、督促承办单位对人大代表提出的建议、批评和意见的办理情况；
（六）办理乡镇人民代表大会工作有关的其他事项。
乡镇人民代表大会副主席协助主席工作，或者受主席委托履行相关工作职责。
分项义务 · 「乡镇人民代表大会主席履行下列工作职责：」
-/
def check_9b4fa6d2f573_12 := review .obligation 6
theorem rule_9b4fa6d2f573_12 (xs : List Item) :
    check_9b4fa6d2f573_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_9b4fa6d2f573_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_9b4fa6d2f573_12 (List.replicate 6 .yes) = .clear := by decide
example : check_9b4fa6d2f573_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_9b4fa6d2f573_12 (List.replicate 5 .no) = .wrongCount := by decide

/- 《浙江省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5190f353e
原文
第二条　本省行政区域内发生的价格行为及其监督管理，适用本条例。
本条例所称价格，包括商品价格和服务价格。
地域和事项 · 「本省行政区域内发生的价格行为及其监督管理，适用本条例。」
-/
def domain_f86e7cb33047_2 : Domain := ⟨"浙江省", "", "发生的价格行为及其监督管理", false⟩
def check_f86e7cb33047_2 := route domain_f86e7cb33047_2
theorem rule_f86e7cb33047_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f86e7cb33047_2 p c fact other = .included ↔ territory domain_f86e7cb33047_2 p c ∧
    fact domain_f86e7cb33047_2.subject = .yes ∧ (domain_f86e7cb33047_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f86e7cb33047_2 p c fact other
example : check_f86e7cb33047_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_f86e7cb33047_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f86e7cb33047_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45ee83476
原文
第十三条　职工代表大会代表应当履行下列义务：
（一）遵守法律、法规和企业的规章制度，关心、支持企业发展，做好本职工作；
（二）代表职工利益，真实反映职工意见和要求；
（三）执行职工代表大会的决议、决定，完成职工代表大会交办的工作；
（四）法律、法规规定的其他义务。
分项义务 · 「职工代表大会代表应当履行下列义务：」
-/
def check_4bce3ffa604a_13 := review .obligation 4
theorem rule_4bce3ffa604a_13 (xs : List Item) :
    check_4bce3ffa604a_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_4bce3ffa604a_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_4bce3ffa604a_13 (List.replicate 4 .yes) = .clear := by decide
example : check_4bce3ffa604a_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_4bce3ffa604a_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文
第二条　本条例适用于本省行政区域内优化营商环境相关工作。
本条例所称营商环境，是指各类市场主体在市场经济活动中所涉及的体制机制性因素和条件。
地域和事项 · 「本条例适用于本省行政区域内优化营商环境相关工作。」
-/
def domain_fd3f4ddfd8a6_2 : Domain := ⟨"浙江省", "", "优化营商环境相关工作", false⟩
def check_fd3f4ddfd8a6_2 := route domain_fd3f4ddfd8a6_2
theorem rule_fd3f4ddfd8a6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fd3f4ddfd8a6_2 p c fact other = .included ↔ territory domain_fd3f4ddfd8a6_2 p c ∧
    fact domain_fd3f4ddfd8a6_2.subject = .yes ∧ (domain_fd3f4ddfd8a6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fd3f4ddfd8a6_2 p c fact other
example : check_fd3f4ddfd8a6_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_fd3f4ddfd8a6_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fd3f4ddfd8a6_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8a9f8281cd7
原文
第二条　本省行政区域内水泥、预拌混凝土和预拌砂浆的生产、经营、运输、使用及其监督管理，适用本条例。
地域和事项 · 「本省行政区域内水泥、预拌混凝土和预拌砂浆的生产、经营、运输、使用及其监督管理，适用本条例。」
-/
def domain_dfafabc849dc_2 : Domain := ⟨"浙江省", "", "水泥、预拌混凝土和预拌砂浆的生产、经营、运输、使用及其监督管理", false⟩
def check_dfafabc849dc_2 := route domain_dfafabc849dc_2
theorem rule_dfafabc849dc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dfafabc849dc_2 p c fact other = .included ↔ territory domain_dfafabc849dc_2 p c ∧
    fact domain_dfafabc849dc_2.subject = .yes ∧ (domain_dfafabc849dc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dfafabc849dc_2 p c fact other
example : check_dfafabc849dc_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_dfafabc849dc_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dfafabc849dc_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b477f37ab7
原文
第二条　本条例适用于本省行政区域内的科技成果转化活动。
本条例所称科技成果，是指通过科学研究与技术开发所产生的具有实用价值的成果，包括专利技术及计算机软件、集成电路布图设计、植物新品种、设计图纸、试验结果、试验记录、工艺、流程、配方、样品和数据等非专利技术和信息。
本条例所称科技成果转化，是指为提高生产力水平而对科技成果所进行的后续试验、开发、应用、推广直至形成新技术、新工艺、新材料、新产品、新服务、新标准，发展新产业等活动。
地域和事项 · 「本条例适用于本省行政区域内的科技成果转化活动。」
-/
def domain_5ba7229fe39b_2 : Domain := ⟨"浙江省", "", "的科技成果转化活动", false⟩
def check_5ba7229fe39b_2 := route domain_5ba7229fe39b_2
theorem rule_5ba7229fe39b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5ba7229fe39b_2 p c fact other = .included ↔ territory domain_5ba7229fe39b_2 p c ∧
    fact domain_5ba7229fe39b_2.subject = .yes ∧ (domain_5ba7229fe39b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5ba7229fe39b_2 p c fact other
example : check_5ba7229fe39b_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_5ba7229fe39b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5ba7229fe39b_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文
第十条　本省与上海市、江苏省共同设立示范区执行委员会（以下简称执委会）。执委会是示范区理事会执行机构和示范区开发建设管理机构，履行下列职责：
（一）负责示范区发展规划、制度创新、改革事项、支持政策的研究拟订和推进实施；
（二）负责示范区内除国家另有规定外的跨区域投资项目的审批、核准和备案管理；
（三）联合两区一县人民政府行使示范区先行启动区国土空间详细规划（村庄规划除外）的审批权；
（四）国家和省确定的其他职责。
执委会可以在职权范围内制定行政规范性文件。
执委会应当加强统筹协调，通过定期会商等机制，会同上海市、江苏省、本省有关部门和两区一县人民政府推动落实示范区建设相关政策、措施。
分项义务 · 「执委会是示范区理事会执行机构和示范区开发建设管理机构，履行下列职责：」
-/
def check_e6b96dfa6709_10 := review .obligation 4
theorem rule_e6b96dfa6709_10 (xs : List Item) :
    check_e6b96dfa6709_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e6b96dfa6709_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e6b96dfa6709_10 (List.replicate 4 .yes) = .clear := by decide
example : check_e6b96dfa6709_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_e6b96dfa6709_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《浙江省保障“最多跑一次”改革规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf
原文
第二十五条　以标准地方式出让国有建设用地使用权用于企业投资工业项目的，除依法签订国有建设用地使用权出让合同外，设区的市、县（市、区）人民政府或者其确定的部门（机构）应当与土地使用者签订统一的标准地投资建设合同。
标准地投资建设合同应当载明下列内容：
（一）固定资产投资强度、单位面积税收指标、能耗控制指标、污染物排放控制指标以及县级以上人民政府确定的其他指标；
（二）指标的复核办法；
（三）违约责任；
（四）争议的解决方式；
（五）其他需要约定的内容。
省人民政府确定的部门会同同级有关部门制定标准地投资建设合同示范文本。
标准地投资建设合同签订后，设区的市、县（市、区）人民政府或者其确定的部门（机构）应当通过在线平台对土地使用者履行合同情况进行监督管理。土地使用者未按照合同履行义务的，相关信息作为不良信息记入其信用档案。
不动产登记机构应当按照标准地投资建设合同的约定在标准地的不动产权证书、不动产登记簿上备注"标准地"字样。
分项义务 · 「标准地投资建设合同应当载明下列内容：」
-/
def check_75335300d542_25 := review .obligation 5
theorem rule_75335300d542_25 (xs : List Item) :
    check_75335300d542_25 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_75335300d542_25 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_75335300d542_25 (List.replicate 5 .yes) = .clear := by decide
example : check_75335300d542_25 (List.replicate 5 .unknown) = .pending := by decide
example : check_75335300d542_25 (List.replicate 4 .no) = .wrongCount := by decide

/- 《浙江省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a22951980
原文
第二条　本省行政区域内全民健身活动的开展和服务，全民健身设施的建设、使用及其监督管理，适用本条例。
地域和事项 · 「本省行政区域内全民健身活动的开展和服务，全民健身设施的建设、使用及其监督管理，适用本条例。」
-/
def domain_b7d210d21da6_2 : Domain := ⟨"浙江省", "", "全民健身活动的开展和服务，全民健身设施的建设、使用及其监督管理", false⟩
def check_b7d210d21da6_2 := route domain_b7d210d21da6_2
theorem rule_b7d210d21da6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b7d210d21da6_2 p c fact other = .included ↔ territory domain_b7d210d21da6_2 p c ∧
    fact domain_b7d210d21da6_2.subject = .yes ∧ (domain_b7d210d21da6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b7d210d21da6_2 p c fact other
example : check_b7d210d21da6_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_b7d210d21da6_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b7d210d21da6_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295b9f6c31
原文
第二条　本省行政区域内公共信用信息的归集、披露、使用及其管理活动，适用本条例。
本条例所称公共信用信息，是指国家机关、法律法规规章授权的具有管理公共事务职能的组织以及群团组织等（以下统称公共信用信息提供单位）在履行职能过程中产生的反映具有完全民事行为能力的自然人、法人和非法人组织（以下统称信息主体）信用状况的数据和资料。
地域和事项 · 「本省行政区域内公共信用信息的归集、披露、使用及其管理活动，适用本条例。」
-/
def domain_9254a041d75b_2 : Domain := ⟨"浙江省", "", "公共信用信息的归集、披露、使用及其管理活动", false⟩
def check_9254a041d75b_2 := route domain_9254a041d75b_2
theorem rule_9254a041d75b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9254a041d75b_2 p c fact other = .included ↔ territory domain_9254a041d75b_2 p c ∧
    fact domain_9254a041d75b_2.subject = .yes ∧ (domain_9254a041d75b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9254a041d75b_2 p c fact other
example : check_9254a041d75b_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_9254a041d75b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9254a041d75b_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省公共数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9134da5a40a3
原文
第三十九条　公共数据安全实行谁管理谁负责、谁使用谁负责的责任制。公共数据主管部门、公共管理和服务机构的主要负责人是本单位数据安全工作的第一责任人。
公共数据主管部门、公共管理和服务机构应当强化和落实数据安全主体责任，建立数据安全常态化运行管理机制，具体履行下列职责：
（一）落实网络安全等级保护制度，建立健全本单位数据安全管理制度、技术规范和操作规程；
（二）设置数据安全管理岗位，实行管理岗位责任制，配备安全管理人员和专业技术人员；
（三）定期组织相关人员进行数据安全教育、技术培训；
（四）加强数据安全日常管理和检查，对复制、导出、脱敏、销毁数据等可能影响数据安全的行为，以及可能影响个人信息保护的行为进行监督；
（五）加强平台（系统）压力测试和风险监测，发现数据安全缺陷、漏洞等风险时立即采取补救措施；
（六）制定数据安全事件应急预案，并定期进行演练；
（七）法律、法规、规章规定的其他职责。
分项义务 · 「公共数据主管部门、公共管理和服务机构应当强化和落实数据安全主体责任，建立数据安全常态化运行管理机制，具体履行下列职责：」
-/
def check_45e0a4ea979f_39 := review .obligation 7
theorem rule_45e0a4ea979f_39 (xs : List Item) :
    check_45e0a4ea979f_39 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_45e0a4ea979f_39 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_45e0a4ea979f_39 (List.replicate 7 .yes) = .clear := by decide
example : check_45e0a4ea979f_39 (List.replicate 7 .unknown) = .pending := by decide
example : check_45e0a4ea979f_39 (List.replicate 6 .no) = .wrongCount := by decide

/- 《浙江省公共数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9134da5a40a3
原文
第四十七条　公共管理和服务机构有下列情形之一的，由公共数据主管部门按照管理权限责令限期整改：
（一）未按照规定编制或者更新公共数据子目录的；
（二）违反规定新建业务专网或者新建、扩建、改建独立数据平台的；
（三）违反规定在公共数据平台外开发、升级改造应用系统的；
（四）违反规定重复收集数据的；
（五）未及时向公共数据平台归集数据或者归集的数据不符合标准要求的；
（六）未按照规定校核、封存、撤回公共数据或者关停数据应用的；
（七）未按照规定共享或者开放公共数据的；
（八）违反规定将共享获取的公共数据用于其他目的的；
（九）未依法履行公共数据安全管理职责的；
（十）违反本条例规定的其他情形。
公共管理和服务机构应当在规定期限内完成整改，并反馈整改情况；未按照要求整改的，由公共数据主管部门提请本级人民政府予以通报批评；情节严重的，由有权机关对负有责任的领导人员和直接责任人员依法给予处理。
列举情形之一 · 「公共管理和服务机构有下列情形之一的，由公共数据主管部门按照管理权限责令限期整改：」
-/
def check_45e0a4ea979f_47 := review .alternative 10
theorem rule_45e0a4ea979f_47 (xs : List Item) :
    check_45e0a4ea979f_47 xs = .matched ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 10 xs
example : check_45e0a4ea979f_47 (.yes :: List.replicate 9 .unknown) = .matched := by decide
example : check_45e0a4ea979f_47 (List.replicate 10 .no) = .clear := by decide
example : check_45e0a4ea979f_47 (List.replicate 10 .unknown) = .pending := by decide
example : check_45e0a4ea979f_47 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《浙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4b1171008a8
原文
第二条　本省行政区域内辅警的招聘、使用、权利保障和相关管理监督活动，适用本条例。
地域和事项 · 「本省行政区域内辅警的招聘、使用、权利保障和相关管理监督活动，适用本条例。」
-/
def domain_27ae4f0e088d_2 : Domain := ⟨"浙江省", "", "辅警的招聘、使用、权利保障和相关管理监督活动", false⟩
def check_27ae4f0e088d_2 := route domain_27ae4f0e088d_2
theorem rule_27ae4f0e088d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_27ae4f0e088d_2 p c fact other = .included ↔ territory domain_27ae4f0e088d_2 p c ∧
    fact domain_27ae4f0e088d_2.subject = .yes ∧ (domain_27ae4f0e088d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_27ae4f0e088d_2 p c fact other
example : check_27ae4f0e088d_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_27ae4f0e088d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_27ae4f0e088d_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省公益林和森林公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f13c2709a9
原文
第二条　本省行政区域内国家级、省级公益林和森林公园的建设、保护、利用和管理等活动，适用本条例。
本条例所称公益林，是指以发挥生态效益和社会效益为主要功能，依据国家和省的有关规定划定，经批准公布并签有公益林保护管理协议的森林、林木和林地。
本条例所称森林公园，是指具备一定规模，森林景观优美，自然景观和人文景物集中，经规定程序批准或者命名，可供开展森林旅游、养生健身、科普教育等活动的区域。
地域和事项 · 「本省行政区域内国家级、省级公益林和森林公园的建设、保护、利用和管理等活动，适用本条例。」
-/
def domain_2aee70f4b30d_2 : Domain := ⟨"浙江省", "", "国家级、省级公益林和森林公园的建设、保护、利用和管理等活动", false⟩
def check_2aee70f4b30d_2 := route domain_2aee70f4b30d_2
theorem rule_2aee70f4b30d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2aee70f4b30d_2 p c fact other = .included ↔ territory domain_2aee70f4b30d_2 p c ∧
    fact domain_2aee70f4b30d_2.subject = .yes ∧ (domain_2aee70f4b30d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2aee70f4b30d_2 p c fact other
example : check_2aee70f4b30d_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_2aee70f4b30d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2aee70f4b30d_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省公益林和森林公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f13c2709a9
原文
第十四条　公益林林木只能进行抚育和更新性质的采伐。
有下列情形之一的，林业行政主管部门经过组织专家评审后，可以批准采取相应的方式与强度采伐：
（一）因科研或者实验、林木良种选育等需要采伐公益林林木的；
（二）因防治森林病虫害需要根据依法制定的森林病虫害除治方案采伐公益林林木的；
（三）因建设护林、防火等林业生产设施和营造生物防火隔离带需要采伐公益林林木的；
（四）因遭受森林病虫害、火灾、雪灾等自然灾害需要采伐受害公益林林木的；
（五）法律、法规规定的其他情形。
采伐公益林林木的，应当依法办理林木采伐许可证。
列举情形之一 · 「有下列情形之一的，林业行政主管部门经过组织专家评审后，可以批准采取相应的方式与强度采伐：」
-/
def check_2aee70f4b30d_14 := review .alternative 5
theorem rule_2aee70f4b30d_14 (xs : List Item) :
    check_2aee70f4b30d_14 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_2aee70f4b30d_14 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_2aee70f4b30d_14 (List.replicate 5 .no) = .clear := by decide
example : check_2aee70f4b30d_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_2aee70f4b30d_14 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《浙江省公益林和森林公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f13c2709a9
原文
第十九条　设立省级森林公园，应当符合下列条件：
（一）已经编制森林公园总体规划，并且符合全省森林公园建设发展规划要求；
（二）面积不少于一百公顷，森林覆盖率在百分之七十以上，但地处城区或者有特殊保护价值的区域除外；
（三）森林风景资源质量等级达到《中国森林公园风景资源质量等级评定》二级以上标准；
（四）森林、林木、林地等权属清楚，界线明确，并征得其所有权人、使用权人同意；
（五）法律、法规规定的其他条件。
分项义务 · 「设立省级森林公园，应当符合下列条件：」
-/
def check_2aee70f4b30d_19 := review .obligation 5
theorem rule_2aee70f4b30d_19 (xs : List Item) :
    check_2aee70f4b30d_19 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2aee70f4b30d_19 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2aee70f4b30d_19 (List.replicate 5 .yes) = .clear := by decide
example : check_2aee70f4b30d_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_2aee70f4b30d_19 (List.replicate 4 .no) = .wrongCount := by decide

/- 《浙江省公益林和森林公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f13c2709a9
原文
第二十三条　森林公园内除法律、法规禁止的行为外，禁止下列行为：
（一）新建、改建坟墓；
（二）擅自围、填、堵、截自然水系；
（三）擅自建设建筑物、构筑物和工程设施。
森林公园经营单位应当通过标示牌、语音、短信等形式，将森林防火、森林风景资源、野生动植物资源和生态环境保护的注意事项告知旅游者。
分项禁止 · 「森林公园内除法律、法规禁止的行为外，禁止下列行为：」
-/
def check_2aee70f4b30d_23 := review .prohibition 3
theorem rule_2aee70f4b30d_23 (xs : List Item) :
    check_2aee70f4b30d_23 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_2aee70f4b30d_23 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_2aee70f4b30d_23 (List.replicate 3 .no) = .clear := by decide
example : check_2aee70f4b30d_23 (List.replicate 3 .unknown) = .pending := by decide
example : check_2aee70f4b30d_23 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文
第二条　本省行政区域内公路的规划、建设、养护、经营、使用、服务和管理，适用本条例。
本条例所称公路，包括国道、省道、县道、乡道、村道。其中，县道、乡道和村道统称为农村公路。
地域和事项 · 「本省行政区域内公路的规划、建设、养护、经营、使用、服务和管理，适用本条例。」
-/
def domain_d18ec3078464_2 : Domain := ⟨"浙江省", "", "公路的规划、建设、养护、经营、使用、服务和管理", false⟩
def check_d18ec3078464_2 := route domain_d18ec3078464_2
theorem rule_d18ec3078464_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d18ec3078464_2 p c fact other = .included ↔ territory domain_d18ec3078464_2 p c ∧
    fact domain_d18ec3078464_2.subject = .yes ∧ (domain_d18ec3078464_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d18ec3078464_2 p c fact other
example : check_d18ec3078464_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_d18ec3078464_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d18ec3078464_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省农产品质量安全规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce2b34be7059
原文
第二条　本省行政区域内的农产品生产经营活动，以及农产品质量安全监督管理活动，适用本规定。
本规定所称农产品，是指食用农产品，即供食用的源于农业的初级产品。
地域和事项 · 「本省行政区域内的农产品生产经营活动，以及农产品质量安全监督管理活动，适用本规定。」
-/
def domain_4523d33a27a3_2 : Domain := ⟨"浙江省", "", "的农产品生产经营活动，以及农产品质量安全监督管理活动", false⟩
def check_4523d33a27a3_2 := route domain_4523d33a27a3_2
theorem rule_4523d33a27a3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4523d33a27a3_2 p c fact other = .included ↔ territory domain_4523d33a27a3_2 p c ∧
    fact domain_4523d33a27a3_2.subject = .yes ∧ (domain_4523d33a27a3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4523d33a27a3_2 p c fact other
example : check_4523d33a27a3_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_4523d33a27a3_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4523d33a27a3_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863b09d22b6
原文
第七条　合作社应当根据本条例规定制定章程。
合作社章程应当载明下列事项：
（一）名称；
（二）住所；
（三）宗旨、原则；
（四）生产经营服务范围；
（五）入社、退社、除名的规定；
（六）社员权利、义务；
（七）注册资金、社员出资方式、出资额及退出、转让、继承的规定；
（八）盈余分配、债务承担的规定；
（九）公积金、公益金、风险金的规定；
（十）组织机构及其产生办法、职权、议事规则；
（十一）法定代表人；
（十二）终止事由、清算办法；
（十三）章程修改程序；
（十四）社员认为需要规定的其他事项。
前款所称的住所是指合作社的主要办事机构所在地。
省农业行政主管部门可以会同工商等有关部门根据本条例制定合作社示范性章程。
分项义务 · 「合作社章程应当载明下列事项：」
-/
def check_8f538e7242cf_7 := review .obligation 14
theorem rule_8f538e7242cf_7 (xs : List Item) :
    check_8f538e7242cf_7 xs = .unmet ↔ xs.length = 14 ∧ Item.no ∈ xs :=
  finding_iff .obligation 14 xs
example : check_8f538e7242cf_7 (.no :: List.replicate 13 .unknown) = .unmet := by decide
example : check_8f538e7242cf_7 (List.replicate 14 .yes) = .clear := by decide
example : check_8f538e7242cf_7 (List.replicate 14 .unknown) = .pending := by decide
example : check_8f538e7242cf_7 (List.replicate 13 .no) = .wrongCount := by decide

/- 《浙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a599bec0fd0
原文
第二条　本省行政区域内的动物防疫及其监督管理，适用本条例。
地域和事项 · 「本省行政区域内的动物防疫及其监督管理，适用本条例。」
-/
def domain_9948e00ffb02_2 : Domain := ⟨"浙江省", "", "的动物防疫及其监督管理", false⟩
def check_9948e00ffb02_2 := route domain_9948e00ffb02_2
theorem rule_9948e00ffb02_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9948e00ffb02_2 p c fact other = .included ↔ territory domain_9948e00ffb02_2 p c ∧
    fact domain_9948e00ffb02_2.subject = .yes ∧ (domain_9948e00ffb02_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9948e00ffb02_2 p c fact other
example : check_9948e00ffb02_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_9948e00ffb02_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9948e00ffb02_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e
原文
第八条　劳动人事争议调解组织应当依法履行下列职责：
（一）调解劳动人事争议；
（二）督促和解协议、调解协议的履行；
（三）宣传劳动人事法律、法规、规章和政策；
（四）协助用人单位建立劳动人事争议预防预警机制。
分项义务 · 「劳动人事争议调解组织应当依法履行下列职责：」
-/
def check_ab03911eb670_8 := review .obligation 4
theorem rule_ab03911eb670_8 (xs : List Item) :
    check_ab03911eb670_8 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_ab03911eb670_8 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_ab03911eb670_8 (List.replicate 4 .yes) = .clear := by decide
example : check_ab03911eb670_8 (List.replicate 4 .unknown) = .pending := by decide
example : check_ab03911eb670_8 (List.replicate 3 .no) = .wrongCount := by decide

/- 《浙江省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e
原文
第十三条　劳动人事争议仲裁委员会依法履行下列职责：
（一）聘任、解聘仲裁员；
（二）受理劳动人事争议案件；
（三）讨论重大或者疑难的劳动人事争议案件；
（四）研究决定仲裁工作重大事项；
（五）对仲裁活动进行监督；
（六）法律、法规规定的其他职责。
分项义务 · 「劳动人事争议仲裁委员会依法履行下列职责：」
-/
def check_ab03911eb670_13 := review .obligation 6
theorem rule_ab03911eb670_13 (xs : List Item) :
    check_ab03911eb670_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_ab03911eb670_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_ab03911eb670_13 (List.replicate 6 .yes) = .clear := by decide
example : check_ab03911eb670_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_ab03911eb670_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《浙江省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e
原文
第三十四条　仲裁庭裁决先予执行的，在移送被执行人所在地或者财产所在地基层人民法院执行时，应当提交下列材料：
（一）移送执行函；
（二）先予执行裁决书；
（三）裁决书送达证明。
在案件裁决时，仲裁庭对已经作出先予执行裁决的部分一并处理，并注明已先予执行的内容。
分项义务 · 「仲裁庭裁决先予执行的，在移送被执行人所在地或者财产所在地基层人民法院执行时，应当提交下列材料：」
-/
def check_ab03911eb670_34 := review .obligation 3
theorem rule_ab03911eb670_34 (xs : List Item) :
    check_ab03911eb670_34 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_ab03911eb670_34 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_ab03911eb670_34 (List.replicate 3 .yes) = .clear := by decide
example : check_ab03911eb670_34 (List.replicate 3 .unknown) = .pending := by decide
example : check_ab03911eb670_34 (List.replicate 2 .no) = .wrongCount := by decide

/- 《浙江省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d49faef81488
原文
第二条　本省行政区域内医疗保障体系建设、医疗保障基金筹集和存管、医疗保障待遇、医疗保障经办服务和监督管理，适用本条例。
地域和事项 · 「本省行政区域内医疗保障体系建设、医疗保障基金筹集和存管、医疗保障待遇、医疗保障经办服务和监督管理，适用本条例。」
-/
def domain_52971fd3a364_2 : Domain := ⟨"浙江省", "", "医疗保障体系建设、医疗保障基金筹集和存管、医疗保障待遇、医疗保障经办服务和监督管理", false⟩
def check_52971fd3a364_2 := route domain_52971fd3a364_2
theorem rule_52971fd3a364_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_52971fd3a364_2 p c fact other = .included ↔ territory domain_52971fd3a364_2 p c ∧
    fact domain_52971fd3a364_2.subject = .yes ∧ (domain_52971fd3a364_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_52971fd3a364_2 p c fact other
example : check_52971fd3a364_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_52971fd3a364_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_52971fd3a364_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文
第十三条　选举委员会履行下列职责：
（一）贯彻执行《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》、本细则和选举工作的有关规定，制订选举工作计划，培训选举工作人员；
（二）划分选举本级人民代表大会代表的选区，分配各选区应选代表的名额；
（三）进行选民登记，审查选民资格，公布选民名单；受理对于选民名单不同意见的申诉，并作出决定；
（四）确定选举日期；
（五）组织各选区推荐代表候选人；
（六）了解核实并组织介绍代表候选人情况；根据较多数选民的意见，确定和公布正式代表候选人名单；
（七）主持投票选举；
（八）确定选举结果是否有效，公布当选代表名单；
（九）法律规定的其他职责。
选举委员会应当及时公布选举信息。
分项义务 · 「选举委员会履行下列职责：」
-/
def check_9ec180083ac7_13 := review .obligation 9
theorem rule_9ec180083ac7_13 (xs : List Item) :
    check_9ec180083ac7_13 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_9ec180083ac7_13 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_9ec180083ac7_13 (List.replicate 9 .yes) = .clear := by decide
example : check_9ec180083ac7_13 (List.replicate 9 .unknown) = .pending := by decide
example : check_9ec180083ac7_13 (List.replicate 8 .no) = .wrongCount := by decide

/- 《浙江省反走私综合治理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd0c810ef1363
原文
第二条　本规定适用于本省行政区域内反走私综合治理工作。
地域和事项 · 「本规定适用于本省行政区域内反走私综合治理工作。」
-/
def domain_c5e39e511937_2 : Domain := ⟨"浙江省", "", "反走私综合治理工作", false⟩
def check_c5e39e511937_2 := route domain_c5e39e511937_2
theorem rule_c5e39e511937_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c5e39e511937_2 p c fact other = .included ↔ territory domain_c5e39e511937_2 p c ∧
    fact domain_c5e39e511937_2.subject = .yes ∧ (domain_c5e39e511937_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c5e39e511937_2 p c fact other
example : check_c5e39e511937_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_c5e39e511937_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c5e39e511937_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcda7c9e928fd
原文
第二条　本省行政区域内发展规划以及细化落实发展规划的专项规划、区域规划（以下统称规划）的编制、审查和批准、实施及其监督等工作，适用本条例。
本条例所称发展规划，是指国民经济和社会发展五年规划纲要，包括根据需要提出的远景目标。
地域和事项 · 「本省行政区域内发展规划以及细化落实发展规划的专项规划、区域规划（以下统称规划）的编制、审查和批准、实施及其监督等工作，适用本条例。」
-/
def domain_df5b44209454_2 : Domain := ⟨"浙江省", "", "发展规划以及细化落实发展规划的专项规划、区域规划（以下统称规划）的编制、审查和批准、实施及其监督等工作", false⟩
def check_df5b44209454_2 := route domain_df5b44209454_2
theorem rule_df5b44209454_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_df5b44209454_2 p c fact other = .included ↔ territory domain_df5b44209454_2 p c ∧
    fact domain_df5b44209454_2.subject = .yes ∧ (domain_df5b44209454_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_df5b44209454_2 p c fact other
example : check_df5b44209454_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_df5b44209454_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_df5b44209454_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcda7c9e928fd
原文
第二十四条　规划衔接应当遵守下列规定：
（一）下级发展规划的发展战略、目标指标、重点任务、工程项目等应当符合上级发展规划的要求；
（二）专项规划和区域规划的目标指标、重点任务、工程项目等应当符合同级发展规划的要求。
分项义务 · 「规划衔接应当遵守下列规定：」
-/
def check_df5b44209454_24 := review .obligation 2
theorem rule_df5b44209454_24 (xs : List Item) :
    check_df5b44209454_24 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_df5b44209454_24 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_df5b44209454_24 (List.replicate 2 .yes) = .clear := by decide
example : check_df5b44209454_24 (List.replicate 2 .unknown) = .pending := by decide
example : check_df5b44209454_24 (List.replicate 1 .no) = .wrongCount := by decide

/- 《浙江省可再生能源开发利用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8ae41e01d10
原文
第二条　在本省行政区域内从事可再生能源的开发利用及其管理等相关活动，适用本条例。
本条例所称可再生能源，是指风能、太阳能、水能、生物质能、地热能、海洋能、空气能等非化石能源。
地域和事项 · 「在本省行政区域内从事可再生能源的开发利用及其管理等相关活动，适用本条例。」
-/
def domain_b1a3141355f3_2 : Domain := ⟨"浙江省", "", "从事可再生能源的开发利用及其管理等相关活动", false⟩
def check_b1a3141355f3_2 := route domain_b1a3141355f3_2
theorem rule_b1a3141355f3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b1a3141355f3_2 p c fact other = .included ↔ territory domain_b1a3141355f3_2 p c ∧
    fact domain_b1a3141355f3_2.subject = .yes ∧ (domain_b1a3141355f3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b1a3141355f3_2 p c fact other
example : check_b1a3141355f3_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_b1a3141355f3_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b1a3141355f3_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文
第三十六条　有下列情形之一的，司法鉴定机构可以终止鉴定：
（一）发现委托鉴定事项的用途不合法或者违背社会公德的；
（二）委托人提供的鉴定材料不真实或者取得方式不合法的；
（三）因鉴定材料不完整、不充分或者因鉴定材料耗尽、损坏，委托人不能或者拒绝补充提供符合要求的鉴定材料的；
（四）委托人的鉴定要求或者完成鉴定所需的技术要求超出本机构技术条件和鉴定能力的；
（五）委托人不履行司法鉴定协议书规定的义务或者被鉴定人不予配合，致使鉴定无法继续进行的；
（六）委托人撤销鉴定委托或者主动要求终止鉴定的；
（七）委托人拒绝支付鉴定费用的；
（八）因不可抗力致使鉴定无法继续进行的；
（九）司法鉴定协议书约定的其他终止鉴定的情形。
终止鉴定的，司法鉴定机构应当书面告知委托人，说明理由，退还鉴定材料并酌情退还鉴定费用。
列举情形之一 · 「有下列情形之一的，司法鉴定机构可以终止鉴定：」
-/
def check_e4ea9ff0f7c0_36 := review .alternative 9
theorem rule_e4ea9ff0f7c0_36 (xs : List Item) :
    check_e4ea9ff0f7c0_36 xs = .matched ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 9 xs
example : check_e4ea9ff0f7c0_36 (.yes :: List.replicate 8 .unknown) = .matched := by decide
example : check_e4ea9ff0f7c0_36 (List.replicate 9 .no) = .clear := by decide
example : check_e4ea9ff0f7c0_36 (List.replicate 9 .unknown) = .pending := by decide
example : check_e4ea9ff0f7c0_36 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文
第三十七条　有下列情形之一的，司法鉴定机构可以根据委托人的请求进行补充鉴定：
（一）委托人增加新的鉴定要求的；
（二）委托人发现委托的鉴定事项有遗漏的；
（三）委托人在鉴定过程中补充提供新的鉴定材料的；
（四）其他需要补充鉴定的情形。
补充鉴定是原委托鉴定的组成部分。
列举情形之一 · 「有下列情形之一的，司法鉴定机构可以根据委托人的请求进行补充鉴定：」
-/
def check_e4ea9ff0f7c0_37 := review .alternative 4
theorem rule_e4ea9ff0f7c0_37 (xs : List Item) :
    check_e4ea9ff0f7c0_37 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_e4ea9ff0f7c0_37 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_e4ea9ff0f7c0_37 (List.replicate 4 .no) = .clear := by decide
example : check_e4ea9ff0f7c0_37 (List.replicate 4 .unknown) = .pending := by decide
example : check_e4ea9ff0f7c0_37 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《浙江省合同行为管理监督规定》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b3e95ae250763
原文
第十六条　任何单位和个人在签订、履行合同过程中，不得从事下列违法行为：
（一）以虚构的单位或者冒用他人名义签订合同的；
（二）以伪造、变造、作废的票据或者其他虚假的产权证明作担保的；
（三）没有实际履行能力，以先履行小额合同或者部分履行合同的方法，诱骗对方当事人继续签订和履行合同的；
（四）收受对方当事人给付的货物、货款、预付款或者担保财产后逃匿的；
（五）恶意串通，损害国家或者第三人利益的；
（六）其他以欺诈、胁迫手段订立合同，损害他人利益的。
分项禁止 · 「任何单位和个人在签订、履行合同过程中，不得从事下列违法行为：」
-/
def check_268cbc456468_16 := review .prohibition 6
theorem rule_268cbc456468_16 (xs : List Item) :
    check_268cbc456468_16 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_268cbc456468_16 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_268cbc456468_16 (List.replicate 6 .no) = .clear := by decide
example : check_268cbc456468_16 (List.replicate 6 .unknown) = .pending := by decide
example : check_268cbc456468_16 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《浙江省哲学社会科学工作促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018267f50afc4600
原文
第二条　本省行政区域内促进哲学社会科学工作，适用本条例。
本条例所称哲学社会科学工作，包括哲学社会科学的学科建设、学术研究、决策咨询、学术交流、宣传普及、人才队伍建设等工作。
地域和事项 · 「本省行政区域内促进哲学社会科学工作，适用本条例。」
-/
def domain_847150fa57fb_2 : Domain := ⟨"浙江省", "", "促进哲学社会科学工作", false⟩
def check_847150fa57fb_2 := route domain_847150fa57fb_2
theorem rule_847150fa57fb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_847150fa57fb_2 p c fact other = .included ↔ territory domain_847150fa57fb_2 p c ∧
    fact domain_847150fa57fb_2.subject = .yes ∧ (domain_847150fa57fb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_847150fa57fb_2 p c fact other
example : check_847150fa57fb_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_847150fa57fb_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_847150fa57fb_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文
第二条　本省行政区域内国土空间规划的制定、修改、实施以及国土空间用途分区管制和优化，适用本条例。
本条例所称国土空间规划，是对一定区域国土空间开发保护在空间和时间上作出的安排，是各类开发、保护、建设活动的基本依据。
国土空间规划包括总体规划、详细规划和专项规划。
地域和事项 · 「本省行政区域内国土空间规划的制定、修改、实施以及国土空间用途分区管制和优化，适用本条例。」
-/
def domain_60cad60d0f0b_2 : Domain := ⟨"浙江省", "", "国土空间规划的制定、修改、实施以及国土空间用途分区管制和优化", false⟩
def check_60cad60d0f0b_2 := route domain_60cad60d0f0b_2
theorem rule_60cad60d0f0b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_60cad60d0f0b_2 p c fact other = .included ↔ territory domain_60cad60d0f0b_2 p c ∧
    fact domain_60cad60d0f0b_2.subject = .yes ∧ (domain_60cad60d0f0b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_60cad60d0f0b_2 p c fact other
example : check_60cad60d0f0b_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_60cad60d0f0b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_60cad60d0f0b_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文
第十二条　编制、修改和实施国土空间规划应当遵守国家统一的技术标准与实施规范。有下列情形之一的，省自然资源主管部门可以会同有关部门制定相关技术标准与实施规范：
（一）国家尚未制定技术标准与实施规范；
（二）国家重大政策调整但尚未调整相应技术标准与实施规范；
（三）国家技术标准与实施规范需要进一步细化；
（四）法律、法规规定的其他情形。
设区的市、县（市）人民政府可以按照国家和省有关技术标准与实施规范，制定适用于本行政区域的相关实施性技术规定。
列举情形之一 · 「有下列情形之一的，省自然资源主管部门可以会同有关部门制定相关技术标准与实施规范：」
-/
def check_60cad60d0f0b_12 := review .alternative 4
theorem rule_60cad60d0f0b_12 (xs : List Item) :
    check_60cad60d0f0b_12 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_60cad60d0f0b_12 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_60cad60d0f0b_12 (List.replicate 4 .no) = .clear := by decide
example : check_60cad60d0f0b_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_60cad60d0f0b_12 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《浙江省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175abd964a46fec
原文
第二条　在本省行政区域内国有土地上，因公共利益需要实施房屋征收与补偿，适用本条例。
地域和事项 · 「在本省行政区域内国有土地上，因公共利益需要实施房屋征收与补偿，适用本条例。」
-/
def domain_384a6841e707_2 : Domain := ⟨"浙江省", "", "国有土地上，因公共利益需要实施房屋征收与补偿", false⟩
def check_384a6841e707_2 := route domain_384a6841e707_2
theorem rule_384a6841e707_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_384a6841e707_2 p c fact other = .included ↔ territory domain_384a6841e707_2 p c ∧
    fact domain_384a6841e707_2.subject = .yes ∧ (domain_384a6841e707_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_384a6841e707_2 p c fact other
example : check_384a6841e707_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_384a6841e707_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_384a6841e707_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175abd964a46fec
原文
第十条　房屋征收部门拟定征收补偿方案，报设区的市、县（市、区）人民政府。
征收补偿方案应当包括下列内容：
（一）房屋征收事由和目的；
（二）房屋征收范围和被征收房屋情况；
（三）被征收房屋价值（含房屋装饰装修价值）补偿标准；
（四）用于产权调换房屋、周转用房的基本情况和交付时间；
（五）搬迁费和临时安置费标准；
（六）停产停业损失补偿标准；
（七）补助和奖励标准；
（八）签约期限；
（九）其他事项。
前款规定的用于产权调换房屋，有条件的设区的市、县（市、区）人民政府应当安排为现房。
分项义务 · 「征收补偿方案应当包括下列内容：」
-/
def check_384a6841e707_10 := review .obligation 9
theorem rule_384a6841e707_10 (xs : List Item) :
    check_384a6841e707_10 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_384a6841e707_10 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_384a6841e707_10 (List.replicate 9 .yes) = .clear := by decide
example : check_384a6841e707_10 (List.replicate 9 .unknown) = .pending := by decide
example : check_384a6841e707_10 (List.replicate 8 .no) = .wrongCount := by decide

/- 《浙江省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb26e16e7ab6
原文
第三十五条　县级以上人民政府、国土资源等有关部门、项目组织实施单位、土地整治机构及其工作人员有下列情形之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法予以处分：
（一）未依照本条例规定的程序和要求编制、审批土地整治规划的；
（二）违反本条例规定在禁止区域内进行宜耕后备土地资源开发的；
（三）骗取、截留、私分或者挪用土地整治财政资金的；
（四）在土地整治项目实施或者监督管理过程中弄虚作假，骗取有关指标的；
（五）在土地整治项目实施或者监督管理过程中收受贿赂或者谋取其他非法利益的；
（六）有其他玩忽职守、滥用职权、徇私舞弊行为的。
有前款第四项规定情形的，有关指标予以作废;有关指标已经有偿调剂的，有偿调剂取得的收入予以返还。
列举情形之一 · 「县级以上人民政府、国土资源等有关部门、项目组织实施单位、土地整治机构及其工作人员有下列情形之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法予以处分：」
-/
def check_0c33a0f57465_35 := review .alternative 6
theorem rule_0c33a0f57465_35 (xs : List Item) :
    check_0c33a0f57465_35 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_0c33a0f57465_35 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_0c33a0f57465_35 (List.replicate 6 .no) = .clear := by decide
example : check_0c33a0f57465_35 (List.replicate 6 .unknown) = .pending := by decide
example : check_0c33a0f57465_35 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文
第十一条　国土空间总体规划应当包括下列内容：
（一）规划目标、期限和范围；
（二）国土空间格局、规划用地布局；
（三）国土空间分区和用途管制；
（四）规划实施措施；
（五）其他需要载明的事项。
设区的市、县（市）人民政府应当根据国土空间总体规划制定近期规划、年度实施计划；近期规划、年度实施计划已包含在国土空间总体规划内的，可以不再单独制定。
分项义务 · 「国土空间总体规划应当包括下列内容：」
-/
def check_e17812b3f9ad_11 := review .obligation 5
theorem rule_e17812b3f9ad_11 (xs : List Item) :
    check_e17812b3f9ad_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_e17812b3f9ad_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_e17812b3f9ad_11 (List.replicate 5 .yes) = .clear := by decide
example : check_e17812b3f9ad_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_e17812b3f9ad_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《浙江省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7bff33848
原文
第二条　本条例适用于本省行政区域内地质灾害的防治规划、预防、应急、治理和避让搬迁。
本条例所称的地质灾害，包括自然因素或者人为活动引发的危害人民生命和财产安全的山体崩塌、滑坡、泥石流、地面塌陷、地裂缝、地面沉降等与地质作用有关的灾害。
地质灾害的等级划分，按照国家规定执行。
地域和事项 · 「本条例适用于本省行政区域内地质灾害的防治规划、预防、应急、治理和避让搬迁。」
-/
def domain_ae19cd47572f_2 : Domain := ⟨"浙江省", "", "地质灾害的防治规划、预防、应急、治理和避让搬迁", false⟩
def check_ae19cd47572f_2 := route domain_ae19cd47572f_2
theorem rule_ae19cd47572f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ae19cd47572f_2 p c fact other = .included ↔ territory domain_ae19cd47572f_2 p c ∧
    fact domain_ae19cd47572f_2.subject = .yes ∧ (domain_ae19cd47572f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ae19cd47572f_2 p c fact other
example : check_ae19cd47572f_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_ae19cd47572f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ae19cd47572f_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省城镇社区更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ca53b4376247
原文
第二条　本省行政区域内的城镇社区更新活动及其监督管理，适用本条例。
本条例所称城镇社区更新，是指在城市、镇社区范围内通过新建、改建、重建等方式，完善公共服务设施、更新配套基础设施、提升居住环境和住宅品质、消除安全隐患等活动。
地域和事项 · 「本省行政区域内的城镇社区更新活动及其监督管理，适用本条例。」
-/
def domain_a369c3f6ba6e_2 : Domain := ⟨"浙江省", "", "的城镇社区更新活动及其监督管理", false⟩
def check_a369c3f6ba6e_2 := route domain_a369c3f6ba6e_2
theorem rule_a369c3f6ba6e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a369c3f6ba6e_2 p c fact other = .included ↔ territory domain_a369c3f6ba6e_2 p c ∧
    fact domain_a369c3f6ba6e_2.subject = .yes ∧ (domain_a369c3f6ba6e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a369c3f6ba6e_2 p c fact other
example : check_a369c3f6ba6e_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_a369c3f6ba6e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a369c3f6ba6e_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文
第二条　本条例适用于本省行政区域内大气污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本省行政区域内大气污染防治及其监督管理活动。」
-/
def domain_54f0da2e9810_2 : Domain := ⟨"浙江省", "", "大气污染防治及其监督管理活动", false⟩
def check_54f0da2e9810_2 := route domain_54f0da2e9810_2
theorem rule_54f0da2e9810_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_54f0da2e9810_2 p c fact other = .included ↔ territory domain_54f0da2e9810_2 p c ∧
    fact domain_54f0da2e9810_2.subject = .yes ∧ (domain_54f0da2e9810_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_54f0da2e9810_2 p c fact other
example : check_54f0da2e9810_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_54f0da2e9810_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_54f0da2e9810_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182680ce0eb55e1
原文
第三十三条　人力资源社会保障部门履行下列职责：
（一）贯彻实施有关失业保险的法律、法规和政策；
（二）拟定失业保险事业发展规划；
（三）拟定失业保险基金预算、决算草案；
（四）指导经办机构开展失业保险业务；
（五）对失业保险基金的筹集、使用和管理依法进行监督检查；
（六）对失业保险基金承受能力进行风险预测；
（七）法律、法规和省人民政府规定的其他职责。
分项义务 · 「人力资源社会保障部门履行下列职责：」
-/
def check_42b2993ab379_33 := review .obligation 7
theorem rule_42b2993ab379_33 (xs : List Item) :
    check_42b2993ab379_33 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_42b2993ab379_33 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_42b2993ab379_33 (List.replicate 7 .yes) = .clear := by decide
example : check_42b2993ab379_33 (List.replicate 7 .unknown) = .pending := by decide
example : check_42b2993ab379_33 (List.replicate 6 .no) = .wrongCount := by decide

/- 《浙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182680ce0eb55e1
原文
第三十四条　经办机构具体办理失业保险事务，履行下列职责：
（一）负责办理失业保险登记；
（二）核定用人单位和职工应缴纳的失业保险费；
（三）负责用人单位和职工个人缴费档案的建立、管理和缴费记录工作；
（四）审核参保人员享受失业保险待遇的资格，审定并支付失业保险待遇；
（五）开展对失业人员的求职指导、职业培训、职业介绍等促进再就业工作；
（六）开展失业保险调查、宣传和咨询服务工作；
（七）法律、法规和省人民政府规定的其他职责。
分项义务 · 「经办机构具体办理失业保险事务，履行下列职责：」
-/
def check_42b2993ab379_34 := review .obligation 7
theorem rule_42b2993ab379_34 (xs : List Item) :
    check_42b2993ab379_34 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_42b2993ab379_34 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_42b2993ab379_34 (List.replicate 7 .yes) = .clear := by decide
example : check_42b2993ab379_34 (List.replicate 7 .unknown) = .pending := by decide
example : check_42b2993ab379_34 (List.replicate 6 .no) = .wrongCount := by decide

/- 《浙江省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f8e4584485
原文
第五条　县级以上人民政府妇女儿童工作委员会负责妇女权益保障工作的组织、协调、指导、督促，履行下列职责：
（一）组织成员单位和有关部门开展妇女权益保障法律法规和政策的宣传，并对法律法规和政策的实施情况进行监督、检查和评估；
（二）督促成员单位和有关部门及时处理侵害妇女合法权益的投诉、检举、控告，协调有关部门为妇女提供法律援助、困难帮助等；
（三）督促成员单位和有关部门做好本单位、本部门（行业）的妇女权益保障工作并按照规定报告工作情况；
（四）对履职不力、造成不良影响的单位和部门，按照规定程序和权限提出问责建议；
（五）妇女权益保障其他工作。
人民法院、人民检察院和政府有关部门应当在各自职责范围内做好妇女权益保障工作。
分项义务 · 「县级以上人民政府妇女儿童工作委员会负责妇女权益保障工作的组织、协调、指导、督促，履行下列职责：」
-/
def check_a5c2b52a8d2a_5 := review .obligation 5
theorem rule_a5c2b52a8d2a_5 (xs : List Item) :
    check_a5c2b52a8d2a_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_a5c2b52a8d2a_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_a5c2b52a8d2a_5 (List.replicate 5 .yes) = .clear := by decide
example : check_a5c2b52a8d2a_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_a5c2b52a8d2a_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
原文
第四十条　承担安全评价、认证、检测、检验职责的机构应当具备国家规定的资质条件，依照法律、法规以及国家标准、行业标准的规定，在资质许可的业务范围内依法独立开展业务，并将法定项目的执业信息录入安全评价机构执业行为监管系统。
承担安全评价、认证、检测、检验职责的机构及其从业人员不得实施下列行为：
（一）租借资质、挂靠；
（二）出具虚假或者失实报告；
（三）冒用他人名义在安全评价、认证、检测、检验报告或者相关原始记录中签名；
（四）项目组负责人及负责现场勘验人员未到现场开展勘验等有关工作；
（五）未如实记录过程控制、现场勘验和检测、检验的情况；
（六）擅自更改、简化法律、法规以及国家标准、行业标准规定的相关程序或者内容。
生产经营单位委托前款规定机构开展安全评价、认证、检测、检验服务的，应当对其提供的原始资料、第三方证明资料以及检测检验对象的真实性、完整性和合法性负责，承担有关法律责任。
分项禁止 · 「承担安全评价、认证、检测、检验职责的机构及其从业人员不得实施下列行为：」
-/
def check_b5167ffa0dff_40 := review .prohibition 6
theorem rule_b5167ffa0dff_40 (xs : List Item) :
    check_b5167ffa0dff_40 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_b5167ffa0dff_40 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_b5167ffa0dff_40 (List.replicate 6 .no) = .clear := by decide
example : check_b5167ffa0dff_40 (List.replicate 6 .unknown) = .pending := by decide
example : check_b5167ffa0dff_40 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《浙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0ba32fa46f7
原文
第二条　本省行政区域内的宗教事务及其相关管理活动，适用本条例。
地域和事项 · 「本省行政区域内的宗教事务及其相关管理活动，适用本条例。」
-/
def domain_438661073c0e_2 : Domain := ⟨"浙江省", "", "的宗教事务及其相关管理活动", false⟩
def check_438661073c0e_2 := route domain_438661073c0e_2
theorem rule_438661073c0e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_438661073c0e_2 p c fact other = .included ↔ territory domain_438661073c0e_2 p c ∧
    fact domain_438661073c0e_2.subject = .yes ∧ (domain_438661073c0e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_438661073c0e_2 p c fact other
example : check_438661073c0e_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_438661073c0e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_438661073c0e_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0ba32fa46f7
原文
第二十三条　宗教团体、宗教院校、宗教活动场所举办非通常宗教活动，应当向宗教事务部门提出申请。宗教事务部门应当对申请人提交的申请材料进行审查，并征求活动举办地乡（镇）人民政府或者街道办事处意见，作出批准或者不予批准的决定。
举办非通常宗教活动，应当具备下列条件：
（一）符合宗教教义、教规和宗教习惯；
（二）确有举办非通常宗教活动的需要；
（三）有具体的活动方案，包括发生突发事件的应急预案等。
举办非通常宗教活动的宗教团体、宗教院校或者宗教活动场所，应当采取有效措施防止事故的发生，保证非通常宗教活动安全、有序进行。活动举办地的乡（镇）人民政府、街道办事处和有关部门应当按照各自职责实施必要的管理和指导。
本条例所称的非通常宗教活动，是指不定期、不经常举行的宗教活动，但跨省举行超过宗教活动场所容纳规模的大型宗教活动、在宗教活动场所外举行的大型宗教活动除外。
非通常宗教活动的管理办法由省宗教事务部门制定。
分项义务 · 「举办非通常宗教活动，应当具备下列条件：」
-/
def check_438661073c0e_23 := review .obligation 3
theorem rule_438661073c0e_23 (xs : List Item) :
    check_438661073c0e_23 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_438661073c0e_23 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_438661073c0e_23 (List.replicate 3 .yes) = .clear := by decide
example : check_438661073c0e_23 (List.replicate 3 .unknown) = .pending := by decide
example : check_438661073c0e_23 (List.replicate 2 .no) = .wrongCount := by decide

/- 《浙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0ba32fa46f7
原文
第二十六条　外国人在本省从事宗教活动应当遵守下列规定：
（一）不得干涉宗教团体、宗教院校、宗教活动场所、宗教临时活动地点内部事务；
（二）不得成立宗教组织、设立宗教办事机构、设立宗教活动场所或者开办宗教院校、举办宗教培训班；
（三）不得发展教徒、委任宗教教职人员、散发宗教宣传品；
（四）不得擅自在宗教团体、宗教院校、宗教活动场所、宗教临时活动地点讲经讲道；
（五）不得从事法律、法规、规章禁止的其他宗教活动。
分项义务 · 「外国人在本省从事宗教活动应当遵守下列规定：」
-/
def check_438661073c0e_26 := review .obligation 5
theorem rule_438661073c0e_26 (xs : List Item) :
    check_438661073c0e_26 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_438661073c0e_26 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_438661073c0e_26 (List.replicate 5 .yes) = .clear := by decide
example : check_438661073c0e_26 (List.replicate 5 .unknown) = .pending := by decide
example : check_438661073c0e_26 (List.replicate 4 .no) = .wrongCount := by decide

/- 《浙江省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176845009f9117a
原文
第二条　本办法适用于本省行政区域内的人民防空工作。
地域和事项 · 「本办法适用于本省行政区域内的人民防空工作。」
-/
def domain_c32c259efb03_2 : Domain := ⟨"浙江省", "", "的人民防空工作", false⟩
def check_c32c259efb03_2 := route domain_c32c259efb03_2
theorem rule_c32c259efb03_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c32c259efb03_2 p c fact other = .included ↔ territory domain_c32c259efb03_2 p c ∧
    fact domain_c32c259efb03_2.subject = .yes ∧ (domain_c32c259efb03_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c32c259efb03_2 p c fact other
example : check_c32c259efb03_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_c32c259efb03_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c32c259efb03_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文
第五条　代表应当履行下列义务：
（一）模范地遵守宪法和法律法规，保守国家秘密，在自己参加的生产、工作和社会活动中，协助宪法和法律法规的实施；
（二）按时出席本级人民代表大会会议，认真审议各项议案、报告和其他议题，发表意见，做好会议期间的各项工作；
（三）积极参加统一组织的视察、专题调研、执法检查等履职活动；
（四）加强履职学习和调查研究，不断提高执行代表职务的能力；
（五）与原选区选民或者原选举单位和人民群众保持密切联系，听取和反映他们的意见和要求，努力为人民服务；
（六）自觉遵守社会公德，廉洁自律，公道正派，勤勉尽责；
（七）法律法规规定的其他义务。
分项义务 · 「代表应当履行下列义务：」
-/
def check_476f77a6b93b_5 := review .obligation 7
theorem rule_476f77a6b93b_5 (xs : List Item) :
    check_476f77a6b93b_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_476f77a6b93b_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_476f77a6b93b_5 (List.replicate 7 .yes) = .clear := by decide
example : check_476f77a6b93b_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_476f77a6b93b_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文
第五十一条　代表有下列情形之一的，暂时停止执行代表职务，由代表资格审查委员会向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会报告：
（一）因刑事案件被羁押正在受侦查、起诉、审判的；
（二）被依法判处管制、拘役或者有期徒刑而没有附加剥夺政治权利、正在服刑的。
前款所列情形在代表任期内消失后，恢复其执行代表职务，但代表资格终止者除外。
有关机关应当及时将代表暂时停止执行代表职务情形消失的情况书面报告本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会。
列举情形之一 · 「代表有下列情形之一的，暂时停止执行代表职务，由代表资格审查委员会向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会报告：」
-/
def check_476f77a6b93b_51 := review .alternative 2
theorem rule_476f77a6b93b_51 (xs : List Item) :
    check_476f77a6b93b_51 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_476f77a6b93b_51 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_476f77a6b93b_51 (List.replicate 2 .no) = .clear := by decide
example : check_476f77a6b93b_51 (List.replicate 2 .unknown) = .pending := by decide
example : check_476f77a6b93b_51 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文
第二条　本省行政区域内农村土地承包及承包合同的管理，适用本办法。
本办法所称农村土地，是指农民集体所有和国家所有依法由农民集体使用的耕地、林地，以及其他依法用于农业的土地。
地域和事项 · 「本省行政区域内农村土地承包及承包合同的管理，适用本办法。」
-/
def domain_368ae3638870_2 : Domain := ⟨"浙江省", "", "农村土地承包及承包合同的管理", false⟩
def check_368ae3638870_2 := route domain_368ae3638870_2
theorem rule_368ae3638870_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_368ae3638870_2 p c fact other = .included ↔ territory domain_368ae3638870_2 p c ∧
    fact domain_368ae3638870_2.subject = .yes ∧ (domain_368ae3638870_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_368ae3638870_2 p c fact other
example : check_368ae3638870_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_368ae3638870_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_368ae3638870_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文
第三十三条　有下列情形之一的，应当变更土地承包合同和土地承包经营权证：
（一）依法征收、征用、占用致使承包方部分承包地丧失的；
（二）土地整理致使承包地位置、面积发生变动的；
（三）经依法批准对承包地进行调整致使承包地位置、面积发生变动的；
（四）因互换、转让方式以外的其他方式致使土地承包经营权分立、合并的；
（五）承包方自愿交回部分承包地的；
（六）其他情形致使承包地位置、面积等发生变动的。
采取互换、转让方式流转土地承包经营权的，当事人可以申请办理土地承包经营权证变更登记。
列举情形之一 · 「有下列情形之一的，应当变更土地承包合同和土地承包经营权证：」
-/
def check_368ae3638870_33 := review .alternative 6
theorem rule_368ae3638870_33 (xs : List Item) :
    check_368ae3638870_33 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_368ae3638870_33 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_368ae3638870_33 (List.replicate 6 .no) = .clear := by decide
example : check_368ae3638870_33 (List.replicate 6 .unknown) = .pending := by decide
example : check_368ae3638870_33 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文
第三十七条　有下列情形之一的，应当解除或者终止承包合同，并由发证机关依法收回土地承包经营权证：
（一）承包方提出书面申请，自愿交回全部承包地的；
（二）承包地依法被全部征收、征用、占用的；
（三）承包耕地的农户消亡的；
（四）承包期满的；
（五）发包方依法收回的；
（六）法律、法规规定的其他情形。
承包方无正当理由拒绝交回土地承包经营权证的，由原发证机关注销该证（包括编号），并予以公告。
农户承包地被征收、征用后，国土资源行政主管部门应当及时将土地征收、征用批准文件及被征土地的户名、面积和位置等资料告知同级人民政府农业或者林业行政主管部门。发证机关应当及时办理被征土地相应权证的变更、收回或者注销等手续。
列举情形之一 · 「有下列情形之一的，应当解除或者终止承包合同，并由发证机关依法收回土地承包经营权证：」
-/
def check_368ae3638870_37 := review .alternative 6
theorem rule_368ae3638870_37 (xs : List Item) :
    check_368ae3638870_37 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_368ae3638870_37 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_368ae3638870_37 (List.replicate 6 .no) = .clear := by decide
example : check_368ae3638870_37 (List.replicate 6 .unknown) = .pending := by decide
example : check_368ae3638870_37 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《浙江省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a4cc217cc0336
原文
第二条　本省行政区域内开展反恐怖主义工作，适用本办法。
地域和事项 · 「本省行政区域内开展反恐怖主义工作，适用本办法。」
-/
def domain_e6d1aa177d08_2 : Domain := ⟨"浙江省", "", "开展反恐怖主义工作", false⟩
def check_e6d1aa177d08_2 := route domain_e6d1aa177d08_2
theorem rule_e6d1aa177d08_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e6d1aa177d08_2 p c fact other = .included ↔ territory domain_e6d1aa177d08_2 p c ∧
    fact domain_e6d1aa177d08_2.subject = .yes ∧ (domain_e6d1aa177d08_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e6d1aa177d08_2 p c fact other
example : check_e6d1aa177d08_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_e6d1aa177d08_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e6d1aa177d08_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省实施《中华人民共和国反电信网络诈骗法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a14e6a3c845a1
原文
第二条　本办法适用于本省行政区域内的反电信网络诈骗工作。
地域和事项 · 「本办法适用于本省行政区域内的反电信网络诈骗工作。」
-/
def domain_45d0e196758b_2 : Domain := ⟨"浙江省", "", "的反电信网络诈骗工作", false⟩
def check_45d0e196758b_2 := route domain_45d0e196758b_2
theorem rule_45d0e196758b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_45d0e196758b_2 p c fact other = .included ↔ territory domain_45d0e196758b_2 p c ∧
    fact domain_45d0e196758b_2.subject = .yes ∧ (domain_45d0e196758b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_45d0e196758b_2 p c fact other
example : check_45d0e196758b_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_45d0e196758b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_45d0e196758b_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文
第四十七条　违反本办法有下列行为之一的，工会或者当事人有权要求企业、事业单位、社会组织及时纠正或者要求有关部门处理，属于劳动争议范围的事项，可以依法申请劳动争议仲裁，属于人民法院受案范围的，可以依法提起诉讼：
（一）侵占、挪用或者任意调拨工会财产、经费的；
（二）拒绝向同级工会提供必要的活动场所、设施的；
（三）调动工会主席、副主席、委员以及工会筹建负责人劳动（聘用）合同约定的岗位的，未征得本级工会委员会、上一级工会同意，或者擅自变更、解除工会主席、副主席、委员劳动（聘用）合同的；
（四）不按规定支付工会工作人员的劳动报酬及其他福利待遇的；
（五）阻挠工会工作人员依法履行职责或者对工会工作人员依法行使职权进行打击报复的；
（六）侵害工会及其工作人员其他合法权益的。
列举情形之一 · 「违反本办法有下列行为之一的，工会或者当事人有权要求企业、事业单位、社会组织及时纠正或者要求有关部门处理，属于劳动争议范围的事项，可以依法申请劳动争议仲裁，属于人民法院受案范围的，可以依法提起诉讼：」
-/
def check_685ed0246023_47 := review .alternative 6
theorem rule_685ed0246023_47 (xs : List Item) :
    check_685ed0246023_47 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_685ed0246023_47 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_685ed0246023_47 (List.replicate 6 .no) = .clear := by decide
example : check_685ed0246023_47 (List.replicate 6 .unknown) = .pending := by decide
example : check_685ed0246023_47 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《浙江省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648062c26217a
原文
第二条　在本省行政区域内从事慈善法第三条规定的慈善活动以及与慈善有关的活动，适用本办法。
地域和事项 · 「在本省行政区域内从事慈善法第三条规定的慈善活动以及与慈善有关的活动，适用本办法。」
-/
def domain_1d33ab4920b9_2 : Domain := ⟨"浙江省", "", "从事慈善法第三条规定的慈善活动以及与慈善有关的活动", false⟩
def check_1d33ab4920b9_2 := route domain_1d33ab4920b9_2
theorem rule_1d33ab4920b9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1d33ab4920b9_2 p c fact other = .included ↔ territory domain_1d33ab4920b9_2 p c ∧
    fact domain_1d33ab4920b9_2.subject = .yes ∧ (domain_1d33ab4920b9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1d33ab4920b9_2 p c fact other
example : check_1d33ab4920b9_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_1d33ab4920b9_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1d33ab4920b9_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d997aa5f1ea4
原文
第十条　节能主管部门应当按照规定职责，加强节能监察，履行下列职责：
（一）监督检查能源生产、经营单位和用能单位执行节能法律、法规、规章和节能标准情况；
（二）核查重点用能单位的能源利用状况，监督落实节能措施；
（三）受理能源利用违法行为的举报、投诉；
（四）依法查处能源利用违法行为；
（五）法律、法规和规章规定的其他监察工作。
分项义务 · 「节能主管部门应当按照规定职责，加强节能监察，履行下列职责：」
-/
def check_c8c53797ea94_10 := review .obligation 5
theorem rule_c8c53797ea94_10 (xs : List Item) :
    check_c8c53797ea94_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c8c53797ea94_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c8c53797ea94_10 (List.replicate 5 .yes) = .clear := by decide
example : check_c8c53797ea94_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_c8c53797ea94_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文
第四十八条　机动车在高速公路上行驶，应当遵守下列规定：
（一）驾驶人、乘车人在装有安全带的座位就座时，应当使用安全带；
（二）除交通事故、车辆故障或者高速公路管理作业等必须行驶、停车的情况外，不得在路肩上行驶或者停车；
（三）发生故障时，不得占用行驶车道检修车辆；
（四）发生故障难以移动时或者发生交通事故后，驾驶人应当在故障车或者事故车来车方向一百五十米以外设置警告标志，车上人员应当迅速转移到右侧路肩、紧急停车带或者应急车道内，并立即报警；
（五）遇交通阻塞停车时，车上人员不得在行驶车道内活动或者逗留，驾驶人在夜间还应当开启危险报警闪光灯、示廓灯和后位灯。
分项义务 · 「机动车在高速公路上行驶，应当遵守下列规定：」
-/
def check_8466f6c8c5a3_48 := review .obligation 5
theorem rule_8466f6c8c5a3_48 (xs : List Item) :
    check_8466f6c8c5a3_48 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_8466f6c8c5a3_48 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_8466f6c8c5a3_48 (List.replicate 5 .yes) = .clear := by decide
example : check_8466f6c8c5a3_48 (List.replicate 5 .unknown) = .pending := by decide
example : check_8466f6c8c5a3_48 (List.replicate 4 .no) = .wrongCount := by decide

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文
第五十一条　行人应当遵守下列规定：
（一）没有人行道的，靠近道路边行走；
（二）从人行横道横过道路时，在确保安全的情况下，应当及时通过；
（三）牵、赶、骑牲畜应当在允许通行的道路上靠近道路右边通行，不得影响其他车辆、行人的正常通行；
（四）在车行道上不得拦车、带路或者从事兜售、发送物品等妨碍交通安全的活动。
分项义务 · 「行人应当遵守下列规定：」
-/
def check_8466f6c8c5a3_51 := review .obligation 4
theorem rule_8466f6c8c5a3_51 (xs : List Item) :
    check_8466f6c8c5a3_51 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_8466f6c8c5a3_51 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_8466f6c8c5a3_51 (List.replicate 4 .yes) = .clear := by decide
example : check_8466f6c8c5a3_51 (List.replicate 4 .unknown) = .pending := by decide
example : check_8466f6c8c5a3_51 (List.replicate 3 .no) = .wrongCount := by decide

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文
第七十五条　机动车驾驶人有下列情形之一的，处一百元罚款：
（一）不按交通标志、标线指示通行的；
（二）驾驶时不按规定依次交替通行或者在人行横道、网状线区域内停车等候的；
（三）不按规定车道行驶或者变更车道的；
（四）路口遇有交通阻塞未依次等候的；
（五）违反让行规定的；
（六）违反规定载人的；
（七）在道路上发生故障妨碍交通又难以移动或者发生交通事故后，不按规定使用警示灯光或者设置警告标志的；
（八）违反本办法第三十九条至第四十二条和第四十六条规定的。
因有前款情形之一造成交通事故的，处二百元罚款。
列举情形之一 · 「机动车驾驶人有下列情形之一的，处一百元罚款：」
-/
def check_8466f6c8c5a3_75 := review .alternative 8
theorem rule_8466f6c8c5a3_75 (xs : List Item) :
    check_8466f6c8c5a3_75 xs = .matched ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 8 xs
example : check_8466f6c8c5a3_75 (.yes :: List.replicate 7 .unknown) = .matched := by decide
example : check_8466f6c8c5a3_75 (List.replicate 8 .no) = .clear := by decide
example : check_8466f6c8c5a3_75 (List.replicate 8 .unknown) = .pending := by decide
example : check_8466f6c8c5a3_75 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《浙江省审计条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee
原文
第十一条　审计机关对预算执行情况和其他财政收支情况的审计，应当包括下列内容：
（一）一般公共预算执行情况；
（二）政府性基金预算执行情况；
（三）国有资本经营预算执行情况；
（四）社会保险基金预算执行情况；
（五）地方政府债务纳入预算及其管理使用情况。
审计机关对一般公共预算执行情况的审计应当包括预备费、预算稳定调节基金、预算周转金和经批准设立的特定专用资金管理使用情况，以及预算收入的收纳、划分、留解、退付和预算支出的拨付情况等内容。
分项义务 · 「审计机关对预算执行情况和其他财政收支情况的审计，应当包括下列内容：」
-/
def check_0c47ceb99515_11 := review .obligation 5
theorem rule_0c47ceb99515_11 (xs : List Item) :
    check_0c47ceb99515_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_0c47ceb99515_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_0c47ceb99515_11 (List.replicate 5 .yes) = .clear := by decide
example : check_0c47ceb99515_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_0c47ceb99515_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《浙江省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01f72e9f0707
原文
第二条　本省行政区域内家庭教育的实施、指导、服务等活动，适用本条例。
本条例所称家庭教育，是指父母以及其他成年家庭成员对未成年人的教育和影响。
地域和事项 · 「本省行政区域内家庭教育的实施、指导、服务等活动，适用本条例。」
-/
def domain_454992841977_2 : Domain := ⟨"浙江省", "", "家庭教育的实施、指导、服务等活动", false⟩
def check_454992841977_2 := route domain_454992841977_2
theorem rule_454992841977_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_454992841977_2 p c fact other = .included ↔ territory domain_454992841977_2 p c ∧
    fact domain_454992841977_2.subject = .yes ∧ (domain_454992841977_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_454992841977_2 p c fact other
example : check_454992841977_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_454992841977_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_454992841977_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6c5adae57d09
原文
第二条　本省行政区域内从事家政服务活动及其管理、规范、促进等相关工作，适用本条例。
本条例所称家政服务，是指家政服务人员进入家庭成员住所或者在其他约定场所，为家政服务用户提供保洁烹饪类家务服务、家用设施物品维修保养、家庭人员生活照护、孕产妇婴幼儿护理等满足家庭日常生活需求的有偿服务活动。
本条例所称家政服务机构，是指依法设立，从事家政服务经营活动的法人、非法人组织和个体工商户，包括与家政服务用户直接签订家政服务合同并指派人员提供服务的家政服务机构，以及与家政服务用户签订委托合同并提供居间介绍服务的家政服务中介机构。
地域和事项 · 「本省行政区域内从事家政服务活动及其管理、规范、促进等相关工作，适用本条例。」
-/
def domain_78ffd45f68da_2 : Domain := ⟨"浙江省", "", "从事家政服务活动及其管理、规范、促进等相关工作", false⟩
def check_78ffd45f68da_2 := route domain_78ffd45f68da_2
theorem rule_78ffd45f68da_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_78ffd45f68da_2 p c fact other = .included ↔ territory domain_78ffd45f68da_2 p c ∧
    fact domain_78ffd45f68da_2.subject = .yes ∧ (domain_78ffd45f68da_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_78ffd45f68da_2 p c fact other
example : check_78ffd45f68da_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_78ffd45f68da_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_78ffd45f68da_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c31fb1b77
原文
第三十六条　自治县的上级人民政府及有关部门应当依照《中华人民共和国民族区域自治法》等法律、法规的规定履行下列职责：
（一）保障自治县的自治机关行使自治权；
（二）帮助、指导自治县研究、制定和实施国民经济和社会发展规划；
（三）优先在自治县合理安排资源保护开发项目和基础设施建设项目，扶持自治县改善农业、林业等生产条件和水利、交通、能源、通信等基础设施，对政府出资的项目不得要求地方配套资金；
（四）落实对自治县民族贸易、少数民族特需商品和传统手工业品生产企业在税收、金融等方面扶持政策，对开发资源、发展经济产业的合理要求，应当给予重点支持；
（五）重视自治县生态建设和环境保护，扶持发展高效生态农业、特色创意农业和旅游业；
（六）帮助自治县从当地公民中培养干部、专业技术人才和经营管理人才，吸引、鼓励或者调派各类人才参加自治县的工作；
（七）设立专用资金，扶助自治县发展经济和社会事业；
（八）逐步加大对自治县的财政转移支付力度；
（九）组织、支持和鼓励经济发达地区与自治县开展经济、技术协作和对口支援；
（十）加快公共服务和社会保障体系建设；
（十一）支持自治县加快城乡建设；
（十二）帮助办好少数民族经济开发园区；
（十三）支持开展畲族文化研究、发展畲族文化事业和文化产业，鼓励自治县传承少数民族语言，培养少数民族文化人才，对少数民族优秀文化遗产进行抢救保护传承发展；
（十四）其他依法应当履行的职责。
分项义务 · 「自治县的上级人民政府及有关部门应当依照《中华人民共和国民族区域自治法》等法律、法规的规定履行下列职责：」
-/
def check_adda88e9c657_36 := review .obligation 14
theorem rule_adda88e9c657_36 (xs : List Item) :
    check_adda88e9c657_36 xs = .unmet ↔ xs.length = 14 ∧ Item.no ∈ xs :=
  finding_iff .obligation 14 xs
example : check_adda88e9c657_36 (.no :: List.replicate 13 .unknown) = .unmet := by decide
example : check_adda88e9c657_36 (List.replicate 14 .yes) = .clear := by decide
example : check_adda88e9c657_36 (List.replicate 14 .unknown) = .pending := by decide
example : check_adda88e9c657_36 (List.replicate 13 .no) = .wrongCount := by decide

/- 《浙江省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da058a954d9
原文
第二条　本省行政区域内促进就业及相关服务管理活动，适用本条例。
地域和事项 · 「本省行政区域内促进就业及相关服务管理活动，适用本条例。」
-/
def domain_14fe127ce9b8_2 : Domain := ⟨"浙江省", "", "促进就业及相关服务管理活动", false⟩
def check_14fe127ce9b8_2 := route domain_14fe127ce9b8_2
theorem rule_14fe127ce9b8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_14fe127ce9b8_2 p c fact other = .included ↔ territory domain_14fe127ce9b8_2 p c ∧
    fact domain_14fe127ce9b8_2.subject = .yes ∧ (domain_14fe127ce9b8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_14fe127ce9b8_2 p c fact other
example : check_14fe127ce9b8_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_14fe127ce9b8_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_14fe127ce9b8_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f796d4381d
原文
第二条　本省行政区域内实施工会劳动法律监督，适用本条例。
本条例所称工会劳动法律监督，是指工会对用人单位遵守劳动法律法规、保障劳动者合法权益情况进行的有组织的群众性监督。
地域和事项 · 「本省行政区域内实施工会劳动法律监督，适用本条例。」
-/
def domain_27b8b8410cb3_2 : Domain := ⟨"浙江省", "", "实施工会劳动法律监督", false⟩
def check_27b8b8410cb3_2 := route domain_27b8b8410cb3_2
theorem rule_27b8b8410cb3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_27b8b8410cb3_2 p c fact other = .included ↔ territory domain_27b8b8410cb3_2 p c ∧
    fact domain_27b8b8410cb3_2.subject = .yes ∧ (domain_27b8b8410cb3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_27b8b8410cb3_2 p c fact other
example : check_27b8b8410cb3_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_27b8b8410cb3_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_27b8b8410cb3_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f796d4381d
原文
第十二条　工会劳动法律监督员应当具备下列条件：
（一）熟悉劳动法律、法规、规章和政策；
（二）热心维护劳动者合法权益；
（三）具有履行职责所需能力；
（四）清正廉洁，公正守法。
地方总工会应当对工会劳动法律监督员进行培训、考核，并颁发工会劳动法律监督员证。
分项义务 · 「工会劳动法律监督员应当具备下列条件：」
-/
def check_27b8b8410cb3_12 := review .obligation 4
theorem rule_27b8b8410cb3_12 (xs : List Item) :
    check_27b8b8410cb3_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_27b8b8410cb3_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_27b8b8410cb3_12 (List.replicate 4 .yes) = .clear := by decide
example : check_27b8b8410cb3_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_27b8b8410cb3_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《浙江省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752afaea0604d7
原文
第二条　本省行政区域内的国家机关、企业、事业单位、社会团体、民办非企业单位（包括律师事务所、会计师事务所）、基金会等组织和有雇工的个体工商户（以下统称用人单位）参加工伤保险，用人单位工作人员、职工、雇工（以下统称职工）享受工伤保险待遇，适用本条例。
地域和事项 · 「本省行政区域内的国家机关、企业、事业单位、社会团体、民办非企业单位（包括律师事务所、会计师事务所）、基金会等组织和有雇工的个体工商户（以下统称用人单位）参加工伤保险，用人单位工作人员、职工、雇工（以下统称职工）享受工伤保险待遇，适用本条例。」
-/
def domain_01e6c2befb13_2 : Domain := ⟨"浙江省", "", "的国家机关、企业、事业单位、社会团体、民办非企业单位（包括律师事务所、会计师事务所）、基金会等组织和有雇工的个体工商户（以下统称用人单位）参加工伤保险，用人单位工作人员、职工、雇工（以下统称职工）享受工伤保险待遇", false⟩
def check_01e6c2befb13_2 := route domain_01e6c2befb13_2
theorem rule_01e6c2befb13_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_01e6c2befb13_2 p c fact other = .included ↔ territory domain_01e6c2befb13_2 p c ∧
    fact domain_01e6c2befb13_2.subject = .yes ∧ (domain_01e6c2befb13_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_01e6c2befb13_2 p c fact other
example : check_01e6c2befb13_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_01e6c2befb13_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_01e6c2befb13_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647fa573e1579
原文
第二条　本省行政区域内平安建设及其监督管理活动，适用本条例。
地域和事项 · 「本省行政区域内平安建设及其监督管理活动，适用本条例。」
-/
def domain_444d655d7443_2 : Domain := ⟨"浙江省", "", "平安建设及其监督管理活动", false⟩
def check_444d655d7443_2 := route domain_444d655d7443_2
theorem rule_444d655d7443_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_444d655d7443_2 p c fact other = .included ↔ territory domain_444d655d7443_2 p c ∧
    fact domain_444d655d7443_2.subject = .yes ∧ (domain_444d655d7443_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_444d655d7443_2 p c fact other
example : check_444d655d7443_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_444d655d7443_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_444d655d7443_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647fa573e1579
原文
第七条　省、设区的市、县（市、区）平安建设组织协调机构（以下简称平安建设组织协调机构），负责组织协调、督促推进本行政区域内的平安建设工作，具体履行下列职责：
（一）组织宣传和实施平安建设相关法律、法规、政策；
（二）协调和指导有关部门、单位开展平安建设工作，督促落实平安建设责任；
（三）定期分析平安建设形势和重大问题，提出深化平安建设的政策建议；
（四）组织开展平安建设督导检查、考核评估以及奖励工作；
（五）国家和省规定的其他职责。
平安建设组织协调机构根据平安建设工作需要，确定相关单位作为平安建设成员单位。平安建设组织协调机构设立的办事机构负责日常工作。
乡镇、街道应当明确负责平安建设有关工作机构及其职责，加强平安建设力量。
分项义务 · 「省、设区的市、县（市、区）平安建设组织协调机构（以下简称平安建设组织协调机构），负责组织协调、督促推进本行政区域内的平安建设工作，具体履行下列职责：」
-/
def check_444d655d7443_7 := review .obligation 5
theorem rule_444d655d7443_7 (xs : List Item) :
    check_444d655d7443_7 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_444d655d7443_7 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_444d655d7443_7 (List.replicate 5 .yes) = .clear := by decide
example : check_444d655d7443_7 (List.replicate 5 .unknown) = .pending := by decide
example : check_444d655d7443_7 (List.replicate 4 .no) = .wrongCount := by decide

/- 《浙江省广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741f74a48a7028
原文
第二条　本省行政区域内从事广告活动和对广告活动进行监督管理，适用本条例。
本条例所称广告，是指商品经营者或者服务提供者自行或者委托他人，通过广播、电视、电影、报纸、期刊、印刷品、户外广告设施、公共交通工具、互联网以及其他媒介，以文字、图片、音频、视频、实物模具以及其他形式，直接或者间接地介绍自己所推销的商品或者服务的商业宣传。
公益广告管理按照国家有关规定执行。
地域和事项 · 「本省行政区域内从事广告活动和对广告活动进行监督管理，适用本条例。」
-/
def domain_f88a3c505d39_2 : Domain := ⟨"浙江省", "", "从事广告活动和对广告活动进行监督管理", false⟩
def check_f88a3c505d39_2 := route domain_f88a3c505d39_2
theorem rule_f88a3c505d39_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f88a3c505d39_2 p c fact other = .included ↔ territory domain_f88a3c505d39_2 p c ∧
    fact domain_f88a3c505d39_2.subject = .yes ∧ (domain_f88a3c505d39_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f88a3c505d39_2 p c fact other
example : check_f88a3c505d39_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_f88a3c505d39_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f88a3c505d39_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741f74a48a7028
原文
第八条　以虚假或者引人误解的内容欺骗、误导消费者的广告，构成虚假广告。
广告有下列情形之一，对消费者购买行为有实质性影响的，构成前款规定的以引人误解的内容欺骗、误导消费者的虚假广告：
（一）对商品或者服务作片面的宣传或者对比的；
（二）以歧义性语言对商品或者服务进行宣传的；
（三）将特定条件下形成的结论作为普遍性结论对商品或者服务进行宣传的；
（四）其他引人误解的情形。
前款所称实质性影响，是指商品的性能、功能、产地、用途、质量、规格、成分、价格、生产者、有效期限、销售状况、曾获荣誉、允诺、优惠等信息，或者服务的内容、提供者、形式、质量、价格、销售状况、曾获荣誉、允诺、优惠等信息，足以影响消费者的购买决策。
列举情形之一 · 「广告有下列情形之一，对消费者购买行为有实质性影响的，构成前款规定的以引人误解的内容欺骗、误导消费者的虚假广告：」
-/
def check_f88a3c505d39_8 := review .alternative 4
theorem rule_f88a3c505d39_8 (xs : List Item) :
    check_f88a3c505d39_8 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_f88a3c505d39_8 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_f88a3c505d39_8 (List.replicate 4 .no) = .clear := by decide
example : check_f88a3c505d39_8 (List.replicate 4 .unknown) = .pending := by decide
example : check_f88a3c505d39_8 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《浙江省广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741f74a48a7028
原文
第十八条　广播电视播出机构、报纸期刊音像出版单位、互联网信息服务提供者不得以介绍健康、养生知识等形式变相发布医疗、药品、医疗器械、保健食品广告。
有下列情形之一的，应当认定为以介绍健康、养生知识等形式变相发布医疗、药品、医疗器械、保健食品广告：
（一）广播电视播出机构、报纸期刊出版单位、互联网信息服务提供者刊播的介绍健康、养生知识等栏目（节目），介绍具体的医疗、药品、医疗器械、保健食品的；
（二）广播电视播出机构、报纸期刊出版单位、互联网信息服务提供者刊播的介绍健康、养生知识等栏目（节目），出现相关医疗、药品、医疗器械、保健食品经营者或者提供者的详细地址、电话号码、电子信箱、网址、二维码、商品条形码、互联网即时通讯工具等信息的；
（三）音像出版单位在介绍健康、养生知识等音像出版物中附加相关医疗、药品、医疗器械、保健食品广告的。
本条例所称互联网信息服务提供者，是指依法应当取得互联网信息服务增值电信业务经营许可或者履行互联网信息服务备案手续，通过互联网向社会公众提供信息服务的自然人、法人或者非法人组织。
列举情形之一 · 「有下列情形之一的，应当认定为以介绍健康、养生知识等形式变相发布医疗、药品、医疗器械、保健食品广告：」
-/
def check_f88a3c505d39_18 := review .alternative 3
theorem rule_f88a3c505d39_18 (xs : List Item) :
    check_f88a3c505d39_18 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_f88a3c505d39_18 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_f88a3c505d39_18 (List.replicate 3 .no) = .clear := by decide
example : check_f88a3c505d39_18 (List.replicate 3 .unknown) = .pending := by decide
example : check_f88a3c505d39_18 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《浙江省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01
原文
第二条　本条例适用于本省行政区域内广播电视台（站）的设立，广播电视节目的采编、制作、播放、传输以及广播电视工程与设施的建设等活动。
地域和事项 · 「本条例适用于本省行政区域内广播电视台（站）的设立，广播电视节目的采编、制作、播放、传输以及广播电视工程与设施的建设等活动。」
-/
def domain_572cf33c114c_2 : Domain := ⟨"浙江省", "", "广播电视台（站）的设立，广播电视节目的采编、制作、播放、传输以及广播电视工程与设施的建设等活动", false⟩
def check_572cf33c114c_2 := route domain_572cf33c114c_2
theorem rule_572cf33c114c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_572cf33c114c_2 p c fact other = .included ↔ territory domain_572cf33c114c_2 p c ∧
    fact domain_572cf33c114c_2.subject = .yes ∧ (domain_572cf33c114c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_572cf33c114c_2 p c fact other
example : check_572cf33c114c_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_572cf33c114c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_572cf33c114c_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
原文
第二条　本条例适用于本省行政区域内从事建筑业活动的单位和个人。
地域和事项 · 「本条例适用于本省行政区域内从事建筑业活动的单位和个人。」
-/
def domain_f1f575bc8621_2 : Domain := ⟨"浙江省", "", "从事建筑业活动的单位和个人", false⟩
def check_f1f575bc8621_2 := route domain_f1f575bc8621_2
theorem rule_f1f575bc8621_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f1f575bc8621_2 p c fact other = .included ↔ territory domain_f1f575bc8621_2 p c ∧
    fact domain_f1f575bc8621_2.subject = .yes ∧ (domain_f1f575bc8621_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f1f575bc8621_2 p c fact other
example : check_f1f575bc8621_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_f1f575bc8621_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f1f575bc8621_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369e67e62c9a
原文
第二条　本省行政区域内开发区的规划建设、产业发展、服务保障以及相关监督管理活动，适用本条例。
本条例所称开发区，是指纳入国家开发区审核公告目录的以发展制造业和生产性服务业为主的产业园区，包括经国务院批准设立的国家级经济技术开发区、高新技术产业开发区（以下统称国家级开发区）和经省人民政府批准设立的省级经济开发区、高新技术产业开发区（以下统称省级开发区）。
纳入国家开发区审核公告目录的海关特殊监管区域，可以参照本条例相关规定执行。国家和省对开发区内设立的化工园区的安全生产、生态环境保护等有特别规定的，从其规定。
地域和事项 · 「本省行政区域内开发区的规划建设、产业发展、服务保障以及相关监督管理活动，适用本条例。」
-/
def domain_5c1378a6bab0_2 : Domain := ⟨"浙江省", "", "开发区的规划建设、产业发展、服务保障以及相关监督管理活动", false⟩
def check_5c1378a6bab0_2 := route domain_5c1378a6bab0_2
theorem rule_5c1378a6bab0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5c1378a6bab0_2 p c fact other = .included ↔ territory domain_5c1378a6bab0_2 p c ∧
    fact domain_5c1378a6bab0_2.subject = .yes ∧ (domain_5c1378a6bab0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5c1378a6bab0_2 p c fact other
example : check_5c1378a6bab0_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_5c1378a6bab0_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5c1378a6bab0_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369e67e62c9a
原文
第十一条　开发区管理机构由设区的市、县（市、区）人民政府派出，在开发区范围内履行下列职责：
（一）根据需要编制开发区的建设发展规划，报本级人民政府批准后组织实施；
（二）制定和实施开发区相关管理制度；
（三）落实国家和省有关科技、产业创新政策，推动科技创新和产业创新融合发展；
（四）开展招商引资、人才引进等工作；
（五）按照职责做好区域内基础设施和公共服务设施的建设和管理；
（六）为开发区内企业和相关人员提供指导、咨询等服务，协调解决相关问题；
（七）依法落实安全生产、生态环境保护等各项要求；
（八）法律、法规、规章规定以及县级以上人民政府依法赋予的其他职责。
分项义务 · 「开发区管理机构由设区的市、县（市、区）人民政府派出，在开发区范围内履行下列职责：」
-/
def check_5c1378a6bab0_11 := review .obligation 8
theorem rule_5c1378a6bab0_11 (xs : List Item) :
    check_5c1378a6bab0_11 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_5c1378a6bab0_11 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_5c1378a6bab0_11 (List.replicate 8 .yes) = .clear := by decide
example : check_5c1378a6bab0_11 (List.replicate 8 .unknown) = .pending := by decide
example : check_5c1378a6bab0_11 (List.replicate 7 .no) = .wrongCount := by decide

/- 《浙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165562e389604b1
原文
第二条　在本省行政区域内开展志愿服务以及与志愿服务有关的活动，适用本条例。
地域和事项 · 「在本省行政区域内开展志愿服务以及与志愿服务有关的活动，适用本条例。」
-/
def domain_9333a2f21fd9_2 : Domain := ⟨"浙江省", "", "开展志愿服务以及与志愿服务有关的活动", false⟩
def check_9333a2f21fd9_2 := route domain_9333a2f21fd9_2
theorem rule_9333a2f21fd9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9333a2f21fd9_2 p c fact other = .included ↔ territory domain_9333a2f21fd9_2 p c ∧
    fact domain_9333a2f21fd9_2.subject = .yes ∧ (domain_9333a2f21fd9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9333a2f21fd9_2 p c fact other
example : check_9333a2f21fd9_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_9333a2f21fd9_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9333a2f21fd9_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165562e389604b1
原文
第十二条　志愿者应当履行下列义务：
（一）履行志愿服务承诺并完成志愿服务工作；
（二）参与志愿服务组织开展的志愿服务活动时服从志愿服务组织管理；
（三）维护志愿者、志愿服务组织的形象和声誉；
（四）保守志愿服务中接触到的国家秘密、商业秘密、个人隐私；
（五）尊重和维护志愿服务对象的人格尊严和其他合法权利；
（六）法律、法规和志愿服务组织章程规定的其他义务。
分项义务 · 「志愿者应当履行下列义务：」
-/
def check_9333a2f21fd9_12 := review .obligation 6
theorem rule_9333a2f21fd9_12 (xs : List Item) :
    check_9333a2f21fd9_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_9333a2f21fd9_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_9333a2f21fd9_12 (List.replicate 6 .yes) = .clear := by decide
example : check_9333a2f21fd9_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_9333a2f21fd9_12 (List.replicate 5 .no) = .wrongCount := by decide

/- 《浙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165562e389604b1
原文
第十五条　志愿服务组织应当履行下列职责：
（一）制定、完善志愿服务工作制度；
（二）依照章程和宗旨组织实施志愿服务活动；
（三）招募、登记、培训、管理志愿者并做好志愿者的注册、志愿服务记录等工作；
（四）建立志愿服务档案并为志愿者无偿、如实、及时出具志愿服务记录证明；
（五）筹集、使用和管理志愿服务活动资金、物资；
（六）维护志愿者的合法权益；
（七）法律、法规和志愿服务组织章程规定的其他职责。
分项义务 · 「志愿服务组织应当履行下列职责：」
-/
def check_9333a2f21fd9_15 := review .obligation 7
theorem rule_9333a2f21fd9_15 (xs : List Item) :
    check_9333a2f21fd9_15 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_9333a2f21fd9_15 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_9333a2f21fd9_15 (List.replicate 7 .yes) = .clear := by decide
example : check_9333a2f21fd9_15 (List.replicate 7 .unknown) = .pending := by decide
example : check_9333a2f21fd9_15 (List.replicate 6 .no) = .wrongCount := by decide

/- 《浙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165562e389604b1
原文
第二十一条　志愿者、志愿服务组织、志愿服务对象之间可以根据需要订立协议，明确当事人的权利和义务，约定志愿服务的内容、方式、时间、地点、工作条件和安全保障措施等。
有下列情形之一的，志愿者、志愿服务组织和志愿服务对象之间应当签订书面协议：
(一)开展可能发生人身危险的志愿服务活动的；
(二)开展涉外志愿服务活动的；
(三)志愿服务期限在一个月以上的；
(四)为大型活动提供志愿服务的；
(五)组织志愿者在本省行政区域外开展志愿服务活动的；
(六)志愿者、志愿服务组织、志愿服务对象任何一方要求签订书面协议的。
省民政部门应当会同省有关部门制定志愿服务协议示范文本。
列举情形之一 · 「有下列情形之一的，志愿者、志愿服务组织和志愿服务对象之间应当签订书面协议：」
-/
def check_9333a2f21fd9_21 := review .alternative 6
theorem rule_9333a2f21fd9_21 (xs : List Item) :
    check_9333a2f21fd9_21 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_9333a2f21fd9_21 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_9333a2f21fd9_21 (List.replicate 6 .no) = .clear := by decide
example : check_9333a2f21fd9_21 (List.replicate 6 .unknown) = .pending := by decide
example : check_9333a2f21fd9_21 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《浙江省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1d5a2f67925
原文
第十五条　快件收派人员驾驶快递专用电动三轮车，除遵守非机动车通行、车辆停放等相关法律、法规规定外，还应当遵守下列规定：
（一）按照规定使用实时定位监控装置；
（二）佩戴安全头盔；
（三）不得搭载其他人员；
（四）不得在驾驶室放置货物或者在厢体边侧加挂货物。
禁止驾驶无号牌、行驶证或者伪造、变造、冒用号牌、行驶证的快递专用电动三轮车上道路行驶；禁止驾驶改装、拼装、加装的快递专用电动三轮车上道路行驶。
分项义务 · 「快件收派人员驾驶快递专用电动三轮车，除遵守非机动车通行、车辆停放等相关法律、法规规定外，还应当遵守下列规定：」
-/
def check_8621638f3179_15 := review .obligation 4
theorem rule_8621638f3179_15 (xs : List Item) :
    check_8621638f3179_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_8621638f3179_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_8621638f3179_15 (List.replicate 4 .yes) = .clear := by decide
example : check_8621638f3179_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_8621638f3179_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《浙江省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529ce138a017f
原文
第二条　本省行政区域内合法建设并投入使用的房屋使用安全防范以及危险房屋治理与应急处置，适用本条例。
本条例所称危险房屋，是指因使用不当、不可抗力、工程质量缺陷、第三方侵权行为、超过设计使用年限等原因导致房屋结构体系中承重构件成为危险构件，局部或者整体不能满足安全使用要求的房屋。
作为宗教活动场所或者被依法认定为不可移动文物、历史建筑的房屋，有关法律、法规对其使用安全管理有特别规定的，适用其规定。
房屋消防、抗震、防雷安全和电梯、供电、供水、供气等设施设备的使用安全管理，依照有关法律、法规的规定执行。
地域和事项 · 「本省行政区域内合法建设并投入使用的房屋使用安全防范以及危险房屋治理与应急处置，适用本条例。」
-/
def domain_3386188d33d6_2 : Domain := ⟨"浙江省", "", "合法建设并投入使用的房屋使用安全防范以及危险房屋治理与应急处置", false⟩
def check_3386188d33d6_2 := route domain_3386188d33d6_2
theorem rule_3386188d33d6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3386188d33d6_2 p c fact other = .included ↔ territory domain_3386188d33d6_2 p c ∧
    fact domain_3386188d33d6_2.subject = .yes ∧ (domain_3386188d33d6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3386188d33d6_2 p c fact other
example : check_3386188d33d6_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_3386188d33d6_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3386188d33d6_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176892dce4817b7
原文
第十五条　执收单位应当履行下列职责：
（一）向社会公布由本单位负责执收的政府非税收入项目、范围、对象、标准、期限、程序及其依据；
（二）按照规定的项目、范围、对象、标准、期限和程序执收政府非税收入；
（三）记录、汇总、核对执收情况，并定期报送同级财政部门；
（四）执行政府非税收入管理的其他有关规定。
有关单位、个人应当配合执收单位依法执收，不得阻挠。
分项义务 · 「执收单位应当履行下列职责：」
-/
def check_bfbeabfd8dc9_15 := review .obligation 4
theorem rule_bfbeabfd8dc9_15 (xs : List Item) :
    check_bfbeabfd8dc9_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_bfbeabfd8dc9_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_bfbeabfd8dc9_15 (List.replicate 4 .yes) = .clear := by decide
example : check_bfbeabfd8dc9_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_bfbeabfd8dc9_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《浙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176da9f91340519
原文
第二条　本省行政区域内促进数字经济发展，以及相关的数字政府、数字社会建设，适用本条例。
本条例所称数字经济，是指以数据资源为关键生产要素，以现代信息网络为主要载体，以信息通信技术融合应用、全要素数字化转型为重要推动力，促进效率提升和经济结构优化的新经济形态。
地域和事项 · 「本省行政区域内促进数字经济发展，以及相关的数字政府、数字社会建设，适用本条例。」
-/
def domain_8874c67ea657_2 : Domain := ⟨"浙江省", "", "促进数字经济发展，以及相关的数字政府、数字社会建设", false⟩
def check_8874c67ea657_2 := route domain_8874c67ea657_2
theorem rule_8874c67ea657_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8874c67ea657_2 p c fact other = .included ↔ territory domain_8874c67ea657_2 p c ∧
    fact domain_8874c67ea657_2.subject = .yes ∧ (domain_8874c67ea657_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8874c67ea657_2 p c fact other
example : check_8874c67ea657_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_8874c67ea657_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8874c67ea657_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文
第三十八条　国有文物收藏单位有下列情形之一的，其收藏的珍贵文物，由省文物行政部门或者文物收藏单位所在的设区的市人民政府文物行政部门指定具备条件的国有文物收藏单位代管：
（一）无专门文物库房的；
（二）安全防范能力达不到规定标准的；
（三）专业人员缺乏或者与藏品保管工作不适应的；
（四）有其他危及藏品安全的情形。
非国有文物收藏单位有上述情形之一的，可以委托具备条件的文物收藏单位代管。
列举情形之一 · 「国有文物收藏单位有下列情形之一的，其收藏的珍贵文物，由省文物行政部门或者文物收藏单位所在的设区的市人民政府文物行政部门指定具备条件的国有文物收藏单位代管：」
-/
def check_50e39c7537f2_38 := review .alternative 4
theorem rule_50e39c7537f2_38 (xs : List Item) :
    check_50e39c7537f2_38 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_50e39c7537f2_38 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_50e39c7537f2_38 (List.replicate 4 .no) = .clear := by decide
example : check_50e39c7537f2_38 (List.replicate 4 .unknown) = .pending := by decide
example : check_50e39c7537f2_38 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《浙江省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e020498508ef
原文
第二条　本省行政区域内开展的游览、度假、休闲等形式的旅游活动和旅游促进、经营、监督管理等活动，适用本条例。
地域和事项 · 「本省行政区域内开展的游览、度假、休闲等形式的旅游活动和旅游促进、经营、监督管理等活动，适用本条例。」
-/
def domain_41aaf2065c3f_2 : Domain := ⟨"浙江省", "", "开展的游览、度假、休闲等形式的旅游活动和旅游促进、经营、监督管理等活动", false⟩
def check_41aaf2065c3f_2 := route domain_41aaf2065c3f_2
theorem rule_41aaf2065c3f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_41aaf2065c3f_2 p c fact other = .included ↔ territory domain_41aaf2065c3f_2 p c ∧
    fact domain_41aaf2065c3f_2.subject = .yes ∧ (domain_41aaf2065c3f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_41aaf2065c3f_2 p c fact other
example : check_41aaf2065c3f_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_41aaf2065c3f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_41aaf2065c3f_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964812d4e417c4
原文
第二条　在本省行政区域内使用无线电频率，设置、使用无线电台（站），生产、进口、销售无线电发射设备，建设和保护无线电管理技术设施，以及相关监督管理活动，适用本条例。
地域和事项 · 「在本省行政区域内使用无线电频率，设置、使用无线电台（站），生产、进口、销售无线电发射设备，建设和保护无线电管理技术设施，以及相关监督管理活动，适用本条例。」
-/
def domain_733d5bc98035_2 : Domain := ⟨"浙江省", "", "使用无线电频率，设置、使用无线电台（站），生产、进口、销售无线电发射设备，建设和保护无线电管理技术设施，以及相关监督管理活动", false⟩
def check_733d5bc98035_2 := route domain_733d5bc98035_2
theorem rule_733d5bc98035_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_733d5bc98035_2 p c fact other = .included ↔ territory domain_733d5bc98035_2 p c ∧
    fact domain_733d5bc98035_2.subject = .yes ∧ (domain_733d5bc98035_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_733d5bc98035_2 p c fact other
example : check_733d5bc98035_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_733d5bc98035_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_733d5bc98035_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
