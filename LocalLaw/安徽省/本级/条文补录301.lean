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

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文
第十二条　片区管理机构负责推进片区改革试点工作和承担片区的建设、管理与服务等具体事务，履行下列职责：
（一）组织实施片区相关政策措施；
（二）开展片区各项试验试点工作；
（三）探索实践改革创新的制度举措；
（四）发布片区公共数据信息；
（五）为市场主体提供指导、咨询等服务；
（六）省、片区所在地的市人民政府赋予的其他职责。
片区的社会管理、公共服务等事务实行属地管理。
分项义务 · 「片区管理机构负责推进片区改革试点工作和承担片区的建设、管理与服务等具体事务，履行下列职责：」
-/
def check_9698b9dfea35_12 := review .obligation 6
theorem rule_9698b9dfea35_12 (xs : List Item) :
    check_9698b9dfea35_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_9698b9dfea35_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_9698b9dfea35_12 (List.replicate 6 .yes) = .clear := by decide
example : check_9698b9dfea35_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_9698b9dfea35_12 (List.replicate 5 .no) = .wrongCount := by decide

/- 《安徽创新型省份建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa27bec2d25a9
原文
第二条　本条例适用于本省行政区域内开展的原始创新、技术创新、产业创新、区域创新、人才支撑、体制机制创新、创新环境等创新型省份建设活动。
地域和事项 · 「本条例适用于本省行政区域内开展的原始创新、技术创新、产业创新、区域创新、人才支撑、体制机制创新、创新环境等创新型省份建设活动。」
-/
def domain_409956503a72_2 : Domain := ⟨"安徽省", "", "开展的原始创新、技术创新、产业创新、区域创新、人才支撑、体制机制创新、创新环境等创新型省份建设活动", false⟩
def check_409956503a72_2 := route domain_409956503a72_2
theorem rule_409956503a72_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_409956503a72_2 p c fact other = .included ↔ territory domain_409956503a72_2 p c ∧
    fact domain_409956503a72_2.subject = .yes ∧ (domain_409956503a72_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_409956503a72_2 p c fact other
example : check_409956503a72_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_409956503a72_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_409956503a72_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de6ba41d31
原文
第二条　本条例适用于本省行政区域内的专利创造、运用、保护、管理和服务活动。
地域和事项 · 「本条例适用于本省行政区域内的专利创造、运用、保护、管理和服务活动。」
-/
def domain_f5980266d9bc_2 : Domain := ⟨"安徽省", "", "的专利创造、运用、保护、管理和服务活动", false⟩
def check_f5980266d9bc_2 := route domain_f5980266d9bc_2
theorem rule_f5980266d9bc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f5980266d9bc_2 p c fact other = .included ↔ territory domain_f5980266d9bc_2 p c ∧
    fact domain_f5980266d9bc_2.subject = .yes ∧ (domain_f5980266d9bc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f5980266d9bc_2 p c fact other
example : check_f5980266d9bc_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_f5980266d9bc_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f5980266d9bc_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e4bdb76126
原文
第二条　本条例适用于本省行政区域内的中医药医疗、保健、科研、教育、产业、文化以及监督管理等活动。
地域和事项 · 「本条例适用于本省行政区域内的中医药医疗、保健、科研、教育、产业、文化以及监督管理等活动。」
-/
def domain_bf5cddcf6d71_2 : Domain := ⟨"安徽省", "", "的中医药医疗、保健、科研、教育、产业、文化以及监督管理等活动", false⟩
def check_bf5cddcf6d71_2 := route domain_bf5cddcf6d71_2
theorem rule_bf5cddcf6d71_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bf5cddcf6d71_2 p c fact other = .included ↔ territory domain_bf5cddcf6d71_2 p c ∧
    fact domain_bf5cddcf6d71_2.subject = .yes ∧ (domain_bf5cddcf6d71_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bf5cddcf6d71_2 p c fact other
example : check_bf5cddcf6d71_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_bf5cddcf6d71_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bf5cddcf6d71_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff705157c09
原文
第二条　本条例适用于本省行政区域内人力资源市场的培育、服务、规范和监督管理等活动。
地域和事项 · 「本条例适用于本省行政区域内人力资源市场的培育、服务、规范和监督管理等活动。」
-/
def domain_9979e6132a52_2 : Domain := ⟨"安徽省", "", "人力资源市场的培育、服务、规范和监督管理等活动", false⟩
def check_9979e6132a52_2 := route domain_9979e6132a52_2
theorem rule_9979e6132a52_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9979e6132a52_2 p c fact other = .included ↔ territory domain_9979e6132a52_2 p c ∧
    fact domain_9979e6132a52_2.subject = .yes ∧ (domain_9979e6132a52_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9979e6132a52_2 p c fact other
example : check_9979e6132a52_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_9979e6132a52_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9979e6132a52_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece74ff1903b0
原文
第五条　经省人民代表大会批准的预算，非经法定程序不得调整。前条第三项中有下列情形之一，并需要立即实施的，应当就该事项单独编制预算调整方案，由省人大常委会讨论、决定：
（一）在预算执行中，省本级财政新增安排重大建设项目或者重大政府采购项目支出的；
（二）在预算执行中，省人民政府认为必须制定新的增加财政收入、支出，或者减少财政收入的政策和措施，需要进行预算调整的。
在预算执行中，由于发生严重自然灾害等突发事件，必须及时增加预算支出的，应当先动支预备费；预备费不足支出的，省人民政府可以先安排支出，属于预算调整的，列入预算调整方案。
法律、法规另有规定的，从其规定。
列举情形之一 · 「前条第三项中有下列情形之一，并需要立即实施的，应当就该事项单独编制预算调整方案，由省人大常委会讨论、决定：」
-/
def check_5e3c62c7c5ba_5 := review .alternative 2
theorem rule_5e3c62c7c5ba_5 (xs : List Item) :
    check_5e3c62c7c5ba_5 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_5e3c62c7c5ba_5 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_5e3c62c7c5ba_5 (List.replicate 2 .no) = .clear := by decide
example : check_5e3c62c7c5ba_5 (List.replicate 2 .unknown) = .pending := by decide
example : check_5e3c62c7c5ba_5 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《安徽省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c51b6a05ee
原文
第二条　本条例适用于本省行政区域内的人民调解活动及相关的指导管理工作。
地域和事项 · 「本条例适用于本省行政区域内的人民调解活动及相关的指导管理工作。」
-/
def domain_d4b4f63cb8ab_2 : Domain := ⟨"安徽省", "", "的人民调解活动及相关的指导管理工作", false⟩
def check_d4b4f63cb8ab_2 := route domain_d4b4f63cb8ab_2
theorem rule_d4b4f63cb8ab_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d4b4f63cb8ab_2 p c fact other = .included ↔ territory domain_d4b4f63cb8ab_2 p c ∧
    fact domain_d4b4f63cb8ab_2.subject = .yes ∧ (domain_d4b4f63cb8ab_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d4b4f63cb8ab_2 p c fact other
example : check_d4b4f63cb8ab_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_d4b4f63cb8ab_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d4b4f63cb8ab_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c51b6a05ee
原文
第三十一条　调解协议书应当载明下列事项：
（一）纠纷当事人的基本情况；
（二）有委托代理人的，应当写明委托代理人的基本情况以及代理权限；
（三）纠纷简要事实、争议事项及各方责任；
（四）纠纷当事人的权利和义务；
（五）履行调解协议的方式、地点、期限等其他事项。
调解协议书由参加调解的纠纷当事人、委托代理人、人民调解员签名或者盖章，加盖人民调解委员会印章并送达纠纷当事人。
分项义务 · 「调解协议书应当载明下列事项：」
-/
def check_d4b4f63cb8ab_31 := review .obligation 5
theorem rule_d4b4f63cb8ab_31 (xs : List Item) :
    check_d4b4f63cb8ab_31 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d4b4f63cb8ab_31 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d4b4f63cb8ab_31 (List.replicate 5 .yes) = .clear := by decide
example : check_d4b4f63cb8ab_31 (List.replicate 5 .unknown) = .pending := by decide
example : check_d4b4f63cb8ab_31 (List.replicate 4 .no) = .wrongCount := by decide

/- 《安徽省价格条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afdb9f67646
原文
第二条　本条例适用于本省行政区域内发生的价格行为。
地域和事项 · 「本条例适用于本省行政区域内发生的价格行为。」
-/
def domain_a3d6ad48f021_2 : Domain := ⟨"安徽省", "", "发生的价格行为", false⟩
def check_a3d6ad48f021_2 := route domain_a3d6ad48f021_2
theorem rule_a3d6ad48f021_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a3d6ad48f021_2 p c fact other = .included ↔ territory domain_a3d6ad48f021_2 p c ∧
    fact domain_a3d6ad48f021_2.subject = .yes ∧ (domain_a3d6ad48f021_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a3d6ad48f021_2 p c fact other
example : check_a3d6ad48f021_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_a3d6ad48f021_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a3d6ad48f021_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省价格条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afdb9f67646
原文
第七条　经营者进行价格活动，依法享有自主定价的权利，同时，应当遵守下列规定：
（一）执行政府指导价、政府定价；
（二）执行政府价格干预措施和紧急措施；
（三）配合价格主管部门依法开展的价格调查、成本调查、成本监审、价格监测以及价格监督检查活动，提供有关账簿、单据、凭证、文件以及其他资料，并保证资料真实、客观和完整；
（四）建立、健全内部价格管理制度，准确记录与核定商品和服务的生产经营成本。
分项义务 · 「经营者进行价格活动，依法享有自主定价的权利，同时，应当遵守下列规定：」
-/
def check_a3d6ad48f021_7 := review .obligation 4
theorem rule_a3d6ad48f021_7 (xs : List Item) :
    check_a3d6ad48f021_7 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_a3d6ad48f021_7 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_a3d6ad48f021_7 (List.replicate 4 .yes) = .clear := by decide
example : check_a3d6ad48f021_7 (List.replicate 4 .unknown) = .pending := by decide
example : check_a3d6ad48f021_7 (List.replicate 3 .no) = .wrongCount := by decide

/- 《安徽省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187efef432c0670
原文
第二十七条　有下列情形之一的，县级以上人民政府市场监督管理部门可以对当事人应当履行的价格义务以及可能承担的法律责任依法进行提醒告诫：
（一）重要商品和服务价格显著上涨或者有可能显著上涨时；
（二）市场价格总水平出现剧烈波动等异常状态时；
（三）价格举报问题集中或者呈上升趋势时；
（四）出现社会反映集中或者反映强烈的价格、收费问题时；
（五）价格、收费政策出台或者变动时；
（六）季节性、周期性价格或者收费行为发生时；
（七）节假日或者重大活动期间；
（八）市场监督管理部门认为有必要提醒告诫的其他情形。
对经提醒告诫仍未规范价格、收费行为，并违反价格法律、法规规定的，市场监督管理部门可以依法从严查处。
列举情形之一 · 「有下列情形之一的，县级以上人民政府市场监督管理部门可以对当事人应当履行的价格义务以及可能承担的法律责任依法进行提醒告诫：」
-/
def check_5ab207dc2548_27 := review .alternative 8
theorem rule_5ab207dc2548_27 (xs : List Item) :
    check_5ab207dc2548_27 xs = .matched ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 8 xs
example : check_5ab207dc2548_27 (.yes :: List.replicate 7 .unknown) = .matched := by decide
example : check_5ab207dc2548_27 (List.replicate 8 .no) = .clear := by decide
example : check_5ab207dc2548_27 (List.replicate 8 .unknown) = .pending := by decide
example : check_5ab207dc2548_27 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《安徽省企业技术改造促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d4cd6700045
原文
第二条　本条例适用于本省行政区域内企业技术改造促进活动。
本条例所称企业技术改造，是指企业采用新技术、新工艺、新设备、新材料、新模式，对现有设施设备、技术工艺、生产服务等进行改造提升，淘汰落后产能，实现内涵式发展的活动。
地域和事项 · 「本条例适用于本省行政区域内企业技术改造促进活动。」
-/
def domain_df579f29d354_2 : Domain := ⟨"安徽省", "", "企业技术改造促进活动", false⟩
def check_df579f29d354_2 := route domain_df579f29d354_2
theorem rule_df579f29d354_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_df579f29d354_2 p c fact other = .included ↔ territory domain_df579f29d354_2 p c ∧
    fact domain_df579f29d354_2.subject = .yes ∧ (domain_df579f29d354_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_df579f29d354_2 p c fact other
example : check_df579f29d354_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_df579f29d354_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_df579f29d354_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文
第二条　本条例适用于本省行政区域内的企业。
本条例所称企业民主管理，是指企业依照有关法律法规的规定，通过职工代表大会、职工大会或者其他民主形式，组织职工参与企业管理和监督的活动。
地域和事项 · 「本条例适用于本省行政区域内的企业。」
-/
def domain_a57eea822575_2 : Domain := ⟨"安徽省", "", "的企业", false⟩
def check_a57eea822575_2 := route domain_a57eea822575_2
theorem rule_a57eea822575_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a57eea822575_2 p c fact other = .included ↔ territory domain_a57eea822575_2 p c ∧
    fact domain_a57eea822575_2.subject = .yes ∧ (domain_a57eea822575_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a57eea822575_2 p c fact other
example : check_a57eea822575_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_a57eea822575_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a57eea822575_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文
第三十条　职工代表应当履行下列义务：
（一）遵守法律法规，遵守企业规章制度，完成本职工作，关心支持企业发展，积极参与企业民主管理；
（二）听取职工对企业生产经营管理等方面的合理化建议、涉及职工切身利益的意见和要求，并客观真实地向企业反映；
（三）参加企业职工代表大会组织的活动，执行职工代表大会通过的决议，完成职工代表大会交办的事项；
（四）向本选举单位的职工报告参加职工代表大会活动和履行职责情况，接受职工的评议和监督；
（五）不得泄露企业的商业秘密和与知识产权相关的保密事项；
（六）法律法规规定的其他义务。
分项义务 · 「职工代表应当履行下列义务：」
-/
def check_a57eea822575_30 := review .obligation 6
theorem rule_a57eea822575_30 (xs : List Item) :
    check_a57eea822575_30 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_a57eea822575_30 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_a57eea822575_30 (List.replicate 6 .yes) = .clear := by decide
example : check_a57eea822575_30 (List.replicate 6 .unknown) = .pending := by decide
example : check_a57eea822575_30 (List.replicate 5 .no) = .wrongCount := by decide

/- 《安徽省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afee0d77653
原文
第二条　本条例适用于本省行政区域内优化营商环境工作。
地域和事项 · 「本条例适用于本省行政区域内优化营商环境工作。」
-/
def domain_7582db11e014_2 : Domain := ⟨"安徽省", "", "优化营商环境工作", false⟩
def check_7582db11e014_2 := route domain_7582db11e014_2
theorem rule_7582db11e014_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7582db11e014_2 p c fact other = .included ↔ territory domain_7582db11e014_2 p c ∧
    fact domain_7582db11e014_2.subject = .yes ∧ (domain_7582db11e014_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7582db11e014_2 p c fact other
example : check_7582db11e014_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_7582db11e014_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7582db11e014_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afee0d77653
原文
第三十一条　行业协会商会应当完善自律性管理约束机制，规范会员行为，收集并反映会员合理诉求，维护市场秩序。
行业协会商会及其工作人员不得有下列行为：
（一）组织本行业的市场主体达成垄断协议排除、限制竞争；
（二）出具虚假证明或者报告，谋取不正当利益；
（三）对已取消的资格资质变相进行认定；
（四）没有法律、法规依据，强制或者变相强制市场主体参加评比、达标、表彰、培训、考核、考试等活动；
（五）违法违规向市场主体收费，强制要求市场主体捐赠、赞助等变相收费，或者强制企业到特定机构检测、认证、培训等并获取利益分成；
（六）其他干扰市场主体正常生产经营活动或者扰乱市场秩序的行为。
除法律、法规另有规定外，市场主体有权自主决定加入或者退出行业协会商会等社会组织，任何单位和个人不得干预。
分项禁止 · 「行业协会商会及其工作人员不得有下列行为：」
-/
def check_7582db11e014_31 := review .prohibition 6
theorem rule_7582db11e014_31 (xs : List Item) :
    check_7582db11e014_31 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_7582db11e014_31 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_7582db11e014_31 (List.replicate 6 .no) = .clear := by decide
example : check_7582db11e014_31 (List.replicate 6 .unknown) = .pending := by decide
example : check_7582db11e014_31 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《安徽省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966169c98d1985
原文
第二十条　传统村落保护规划应当包括下列内容：
（一）保护原则、保护内容和保护范围；
（二）保护措施和建设控制要求；
（三）保护规划分期实施方案以及近期保护项目；
（四）传统格局、不可移动文物、历史建筑、传统建筑、历史环境要素的分类保护要求以及措施；
（五）基础设施、公共服务设施、防灾防火措施；
（六）非物质文化遗产保护和传承；
（七）发展定位以及发展途径。
分项义务 · 「传统村落保护规划应当包括下列内容：」
-/
def check_83b51928d353_20 := review .obligation 7
theorem rule_83b51928d353_20 (xs : List Item) :
    check_83b51928d353_20 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_83b51928d353_20 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_83b51928d353_20 (List.replicate 7 .yes) = .clear := by decide
example : check_83b51928d353_20 (List.replicate 7 .unknown) = .pending := by decide
example : check_83b51928d353_20 (List.replicate 6 .no) = .wrongCount := by decide

/- 《安徽省促进战略性新兴产业集聚发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b4dab6e48
原文
第二条　本条例适用于本省行政区域内战略性新兴产业集聚发展及其相关活动。
本条例所称战略性新兴产业，是指以重大技术突破、先进技术利用和巨大市场需求为基础，对经济社会发展全局和长远发展具有重大引领带动作用，知识技术密集度高、物质资源消耗少、环境影响小、成长潜力大、综合效益好的产业。
本条例所称集聚发展，是指依托国家自主创新示范区、国家级和省级开发园区等，瞄准主导产业，持续聚焦突破，优化产业布局，创新扶持政策，发挥龙头企业作用，延伸产业链条，扩大产业集群，形成集聚效应。
地域和事项 · 「本条例适用于本省行政区域内战略性新兴产业集聚发展及其相关活动。」
-/
def domain_7e7f5cd456b2_2 : Domain := ⟨"安徽省", "", "战略性新兴产业集聚发展及其相关活动", false⟩
def check_7e7f5cd456b2_2 := route domain_7e7f5cd456b2_2
theorem rule_7e7f5cd456b2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7e7f5cd456b2_2 p c fact other = .included ↔ territory domain_7e7f5cd456b2_2 p c ∧
    fact domain_7e7f5cd456b2_2.subject = .yes ∧ (domain_7e7f5cd456b2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7e7f5cd456b2_2 p c fact other
example : check_7e7f5cd456b2_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_7e7f5cd456b2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7e7f5cd456b2_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c382dd0461
原文
第二条　本条例适用于本省行政区域内水泥、预拌混凝土和预拌砂浆的生产、销售、运输、使用及其管理等活动。
地域和事项 · 「本条例适用于本省行政区域内水泥、预拌混凝土和预拌砂浆的生产、销售、运输、使用及其管理等活动。」
-/
def domain_ac211aa3058c_2 : Domain := ⟨"安徽省", "", "水泥、预拌混凝土和预拌砂浆的生产、销售、运输、使用及其管理等活动", false⟩
def check_ac211aa3058c_2 := route domain_ac211aa3058c_2
theorem rule_ac211aa3058c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ac211aa3058c_2 p c fact other = .included ↔ territory domain_ac211aa3058c_2 p c ∧
    fact domain_ac211aa3058c_2.subject = .yes ∧ (domain_ac211aa3058c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ac211aa3058c_2 p c fact other
example : check_ac211aa3058c_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_ac211aa3058c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ac211aa3058c_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166f0bc7ab7124d
原文
第二条　本条例适用于本省行政区域内的科技成果转化及相关活动。
本条例所称科技成果转化，是指为提高生产力水平而对科技成果所进行的后续试验、开发、应用、推广直至形成新技术、新工艺、新材料、新标准、新产品，发展新产业等活动。
地域和事项 · 「本条例适用于本省行政区域内的科技成果转化及相关活动。」
-/
def domain_b856d81d772a_2 : Domain := ⟨"安徽省", "", "的科技成果转化及相关活动", false⟩
def check_b856d81d772a_2 := route domain_b856d81d772a_2
theorem rule_b856d81d772a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b856d81d772a_2 p c fact other = .included ↔ territory domain_b856d81d772a_2 p c ∧
    fact domain_b856d81d772a_2.subject = .yes ∧ (domain_b856d81d772a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b856d81d772a_2 p c fact other
example : check_b856d81d772a_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_b856d81d772a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b856d81d772a_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf4579ca10f1
原文
第二条　本条例适用于本省行政区域内从事茶树种植，茶叶加工与销售，茶产业培育与壮大，茶品牌建设与提升，茶科技与人才支撑，茶文化传承与弘扬等活动。
地域和事项 · 「本条例适用于本省行政区域内从事茶树种植，茶叶加工与销售，茶产业培育与壮大，茶品牌建设与提升，茶科技与人才支撑，茶文化传承与弘扬等活动。」
-/
def domain_0bfba7b0e29b_2 : Domain := ⟨"安徽省", "", "从事茶树种植，茶叶加工与销售，茶产业培育与壮大，茶品牌建设与提升，茶科技与人才支撑，茶文化传承与弘扬等活动", false⟩
def check_0bfba7b0e29b_2 := route domain_0bfba7b0e29b_2
theorem rule_0bfba7b0e29b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0bfba7b0e29b_2 p c fact other = .included ↔ territory domain_0bfba7b0e29b_2 p c ∧
    fact domain_0bfba7b0e29b_2.subject = .yes ∧ (domain_0bfba7b0e29b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0bfba7b0e29b_2 p c fact other
example : check_0bfba7b0e29b_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_0bfba7b0e29b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0bfba7b0e29b_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163aebf45fd6690
原文
第三十二条　国家机关及其工作人员有下列情形之一的，由上级行政机关或者有关部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）违反法律程序，征收台湾同胞投资者的投资，或者不依照协议及时足额进行征收补偿的；
（二）非法干涉台湾同胞投资者自主生产经营的；
（三）向台湾同胞投资者摊派或者非法收费，非法检查、罚款的；
（四）强制或者变相强制台湾同胞投资者参加各类培训、评比、鉴定、考核的；
（五）其他损害台湾同胞投资者合法权益的。
国家机关工作人员玩忽职守、徇私舞弊、滥用职权，侵害台湾同胞投资者合法权益，构成犯罪的，应当依法追究刑事责任。对台湾同胞投资者遭受的损失，应当依法予以赔偿。
列举情形之一 · 「国家机关及其工作人员有下列情形之一的，由上级行政机关或者有关部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_e4eaec802e44_32 := review .alternative 5
theorem rule_e4eaec802e44_32 (xs : List Item) :
    check_e4eaec802e44_32 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_e4eaec802e44_32 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_e4eaec802e44_32 (List.replicate 5 .no) = .clear := by decide
example : check_e4eaec802e44_32 (List.replicate 5 .unknown) = .pending := by decide
example : check_e4eaec802e44_32 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《安徽省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf473f0f2b
原文
第二条　本条例适用于本省行政区域内信息化规划与建设、信息产业发展、信息资源开发利用、信息技术应用与服务、信息安全保障以及相关活动。
地域和事项 · 「本条例适用于本省行政区域内信息化规划与建设、信息产业发展、信息资源开发利用、信息技术应用与服务、信息安全保障以及相关活动。」
-/
def domain_37bd207a107a_2 : Domain := ⟨"安徽省", "", "信息化规划与建设、信息产业发展、信息资源开发利用、信息技术应用与服务、信息安全保障以及相关活动", false⟩
def check_37bd207a107a_2 := route domain_37bd207a107a_2
theorem rule_37bd207a107a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_37bd207a107a_2 p c fact other = .included ↔ territory domain_37bd207a107a_2 p c ∧
    fact domain_37bd207a107a_2.subject = .yes ∧ (domain_37bd207a107a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_37bd207a107a_2 p c fact other
example : check_37bd207a107a_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_37bd207a107a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_37bd207a107a_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174438b12f501e8
原文
第二条　本条例适用于本省行政区域内公共文化服务及其保障活动。
本条例所称公共文化服务，是指由政府主导、社会力量参与，以满足人民群众基本文化需求为主要目的而提供的公共文化设施、文化产品、文化活动以及其他相关服务。
地域和事项 · 「本条例适用于本省行政区域内公共文化服务及其保障活动。」
-/
def domain_295adec6670b_2 : Domain := ⟨"安徽省", "", "公共文化服务及其保障活动", false⟩
def check_295adec6670b_2 := route domain_295adec6670b_2
theorem rule_295adec6670b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_295adec6670b_2 p c fact other = .included ↔ territory domain_295adec6670b_2 p c ∧
    fact domain_295adec6670b_2.subject = .yes ∧ (domain_295adec6670b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_295adec6670b_2 p c fact other
example : check_295adec6670b_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_295adec6670b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_295adec6670b_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d750afe5d91
原文
第二条　本条例适用于本省行政区域内公安机关警务辅助人员的职责界定、招聘、使用、保障、监督管理等活动。
本条例所称警务辅助人员（以下简称辅警），是指根据社会治安形势发展和公安工作实际需要，面向社会招聘，为公安机关日常运转和警务活动提供辅助支持的非人民警察身份人员，包括文职辅警和勤务辅警。
治安联防、治安志愿者、护村队、护校队等社会群防群治力量，以及在公安机关从事保卫、保洁、膳食等后勤服务工作人员，不属于辅警。
地域和事项 · 「本条例适用于本省行政区域内公安机关警务辅助人员的职责界定、招聘、使用、保障、监督管理等活动。」
-/
def domain_ef64308d471f_2 : Domain := ⟨"安徽省", "", "公安机关警务辅助人员的职责界定、招聘、使用、保障、监督管理等活动", false⟩
def check_ef64308d471f_2 := route domain_ef64308d471f_2
theorem rule_ef64308d471f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ef64308d471f_2 p c fact other = .included ↔ territory domain_ef64308d471f_2 p c ∧
    fact domain_ef64308d471f_2.subject = .yes ∧ (domain_ef64308d471f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ef64308d471f_2 p c fact other
example : check_ef64308d471f_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_ef64308d471f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ef64308d471f_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165121c2f380032
原文
第二条　本条例适用于本省行政区域内公证以及与公证有关的活动。
地域和事项 · 「本条例适用于本省行政区域内公证以及与公证有关的活动。」
-/
def domain_76c26e2caae5_2 : Domain := ⟨"安徽省", "", "公证以及与公证有关的活动", false⟩
def check_76c26e2caae5_2 := route domain_76c26e2caae5_2
theorem rule_76c26e2caae5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_76c26e2caae5_2 p c fact other = .included ↔ territory domain_76c26e2caae5_2 p c ∧
    fact domain_76c26e2caae5_2.subject = .yes ∧ (domain_76c26e2caae5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_76c26e2caae5_2 p c fact other
example : check_76c26e2caae5_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_76c26e2caae5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_76c26e2caae5_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省公路安全保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301651226c0260037
原文
第二条　本条例适用于本省行政区域内的公路安全保护活动。
本条例所称公路，按其在公路路网中的地位分为国道、省道、县道、乡道和村道，按技术等级分为高速公路、一级公路、二级公路、三级公路和四级公路。公路包括公路桥梁、公路隧道和公路渡口。
村道的安全保护活动，适用《安徽省农村公路条例》和本条例的有关专门规定。
地域和事项 · 「本条例适用于本省行政区域内的公路安全保护活动。」
-/
def domain_1546c9175fe3_2 : Domain := ⟨"安徽省", "", "的公路安全保护活动", false⟩
def check_1546c9175fe3_2 := route domain_1546c9175fe3_2
theorem rule_1546c9175fe3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1546c9175fe3_2 p c fact other = .included ↔ territory domain_1546c9175fe3_2 p c ∧
    fact domain_1546c9175fe3_2.subject = .yes ∧ (domain_1546c9175fe3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1546c9175fe3_2 p c fact other
example : check_1546c9175fe3_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_1546c9175fe3_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1546c9175fe3_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843da824212ea5
原文
第二条　本条例适用于本省行政区域内的养老服务以及相关扶持保障、监督管理等活动。
本条例所称养老服务，是指以家庭成员承担赡养、扶养义务为基础，由政府和社会为老年人提供的生活照料、文体活动、康复护理、健康管理、精神慰藉、心理咨询、紧急救援等服务。
地域和事项 · 「本条例适用于本省行政区域内的养老服务以及相关扶持保障、监督管理等活动。」
-/
def domain_11ce53b2c413_2 : Domain := ⟨"安徽省", "", "的养老服务以及相关扶持保障、监督管理等活动", false⟩
def check_11ce53b2c413_2 := route domain_11ce53b2c413_2
theorem rule_11ce53b2c413_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_11ce53b2c413_2 p c fact other = .included ↔ territory domain_11ce53b2c413_2 p c ∧
    fact domain_11ce53b2c413_2.subject = .yes ∧ (domain_11ce53b2c413_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_11ce53b2c413_2 p c fact other
example : check_11ce53b2c413_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_11ce53b2c413_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_11ce53b2c413_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c1470a96
原文
第十一条　内部审计机构和内部审计人员应当按照本单位主要负责人或者权力机构的要求，依法履行下列职责：
（一）对本单位及所属单位的财政收支、财务收支及有关经济活动进行审计；
（二）对本单位及所属单位的基本建设项目、技术改造项目以及重大投资活动进行审计；
（三）对本单位内设机构及所属单位主要负责人任期经济责任履行情况进行审计；
（四）对本单位及所属单位经济管理和效益情况进行审计；
（五）对本单位及所属单位内部控制制度的健全性、有效性以及风险管理情况进行评审；
（六）对本单位及所属单位与财政收支、财务收支有关的经济活动开展专项审计调查；
（七）办理审计机关委托的有关审计或者审计调查事项；
（八）法律、法规规定和本单位主要负责人或者权力机构要求办理的其他审计事项。
分项义务 · 「内部审计机构和内部审计人员应当按照本单位主要负责人或者权力机构的要求，依法履行下列职责：」
-/
def check_403083af73ea_11 := review .obligation 8
theorem rule_403083af73ea_11 (xs : List Item) :
    check_403083af73ea_11 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_403083af73ea_11 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_403083af73ea_11 (List.replicate 8 .yes) = .clear := by decide
example : check_403083af73ea_11 (List.replicate 8 .unknown) = .pending := by decide
example : check_403083af73ea_11 (List.replicate 7 .no) = .wrongCount := by decide

/- 《安徽省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176075111622e2c
原文
第十六条　农产品生产者应当依照农产品质量安全标准和有关规定使用农药、肥料、兽药、饲料和饲料添加剂等农业投入品。
在农产品生产中不得有下列行为：
（一）使用国家禁止使用、淘汰的农业投入品；
（二）超范围、超标准使用国家限制使用的农业投入品；
（三）将人用药品用于动物；
（四）使用药物捕捞、捕猎；
（五）收获、捕捞、屠宰未达到国家规定的农业投入品使用安全间隔期或者休药期的农产品；
（六）使用危害人体健康的物品对农产品进行清洗、整理、加工、保鲜、包装、贮存等；
（七）法律、法规禁止的其他行为。
县级以上人民政府农业农村主管部门应当将国家规定禁止、淘汰、限制使用的农业投入品目录等信息向社会公布。
分项禁止 · 「在农产品生产中不得有下列行为：」
-/
def check_a962fe5dc407_16 := review .prohibition 7
theorem rule_a962fe5dc407_16 (xs : List Item) :
    check_a962fe5dc407_16 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_a962fe5dc407_16 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_a962fe5dc407_16 (List.replicate 7 .no) = .clear := by decide
example : check_a962fe5dc407_16 (List.replicate 7 .unknown) = .pending := by decide
example : check_a962fe5dc407_16 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《安徽省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176075111622e2c
原文
第二十六条　农产品批发市场、商场（超市）、专卖店、仓储、配送中心的开办者，应当遵守下列规定：
（一）与进场的农产品销售者签订农产品质量安全协议，明确质量安全责任；
（二）查验进场销售的农产品检验、检疫合格证明和产品标识；
（三）保证经营场所清洁卫生，对场地及使用的设施设备定期消毒；
（四）发现市场内销售不符合质量安全标准的食用农产品，应当要求销售者立即停止销售，并报告所在地市场监督管理部门、农业农村主管部门。
农贸市场的开办者应当加强对进场的农产品质量安全管理，保证经营场所清洁卫生并定期消毒，发现市场内销售不符合农产品质量安全标准的农产品，应当及时报告有关部门。
分项义务 · 「农产品批发市场、商场（超市）、专卖店、仓储、配送中心的开办者，应当遵守下列规定：」
-/
def check_a962fe5dc407_26 := review .obligation 4
theorem rule_a962fe5dc407_26 (xs : List Item) :
    check_a962fe5dc407_26 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_a962fe5dc407_26 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_a962fe5dc407_26 (List.replicate 4 .yes) = .clear := by decide
example : check_a962fe5dc407_26 (List.replicate 4 .unknown) = .pending := by decide
example : check_a962fe5dc407_26 (List.replicate 3 .no) = .wrongCount := by decide

/- 《安徽省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176075111622e2c
原文
第二十八条　农产品销售者应当遵守下列规定：
（一）进入农产品批发市场、商场（超市）、专卖店、配送中心销售农产品的，应当在固定摊位或者专柜显著位置悬挂标示牌，如实标明销售的农产品品名、产地以及检验、检疫合格证明等内容；
（二）清洗、整理、加工、保鲜、包装、贮存农产品应当符合农产品质量安全的要求；
（三）发现销售的食用农产品可能对人体健康和生命安全造成损害的，应当立即停止销售，报告所在地市场监督管理部门，通知相关生产经营者和消费者，并记录停止销售和通知情况。
农产品销售企业、个体工商户对其销售的农产品，应当建立健全进货检查验收制度，查验销售的农产品质量合格证明和检疫合格标志、检疫合格证明，并建立产品进货记录，如实记载产品名称、产地、数量、供货商及其联系方式、进货时间等内容。
分项义务 · 「农产品销售者应当遵守下列规定：」
-/
def check_a962fe5dc407_28 := review .obligation 3
theorem rule_a962fe5dc407_28 (xs : List Item) :
    check_a962fe5dc407_28 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_a962fe5dc407_28 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_a962fe5dc407_28 (List.replicate 3 .yes) = .clear := by decide
example : check_a962fe5dc407_28 (List.replicate 3 .unknown) = .pending := by decide
example : check_a962fe5dc407_28 (List.replicate 2 .no) = .wrongCount := by decide

/- 《安徽省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06e7ce77ccf
原文
第三条　本条例适用于本省行政区域内种子的选育、生产、经营和管理。
地域和事项 · 「本条例适用于本省行政区域内种子的选育、生产、经营和管理。」
-/
def domain_13d312b14424_3 : Domain := ⟨"安徽省", "", "种子的选育、生产、经营和管理", false⟩
def check_13d312b14424_3 := route domain_13d312b14424_3
theorem rule_13d312b14424_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_13d312b14424_3 p c fact other = .included ↔ territory domain_13d312b14424_3 p c ∧
    fact domain_13d312b14424_3.subject = .yes ∧ (domain_13d312b14424_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_13d312b14424_3 p c fact other
example : check_13d312b14424_3 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_13d312b14424_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_13d312b14424_3 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecec82c190887
原文
第二条　本条例适用于本省行政区域内农村公路的规划、建设、养护、使用和管理。
本条例所称农村公路，是指纳入农村公路规划，并按照国家和省公路工程技术标准修建的县道、乡道和村道，包括农村公路的桥梁、隧道和渡口。
地域和事项 · 「本条例适用于本省行政区域内农村公路的规划、建设、养护、使用和管理。」
-/
def domain_77511b143c63_2 : Domain := ⟨"安徽省", "", "农村公路的规划、建设、养护、使用和管理", false⟩
def check_77511b143c63_2 := route domain_77511b143c63_2
theorem rule_77511b143c63_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_77511b143c63_2 p c fact other = .included ↔ territory domain_77511b143c63_2 p c ∧
    fact domain_77511b143c63_2.subject = .yes ∧ (domain_77511b143c63_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_77511b143c63_2 p c fact other
example : check_77511b143c63_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_77511b143c63_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_77511b143c63_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd80dda2d51c5
原文
第二条　本条例适用于本省行政区域内劳动人事争议的预防、协商、调解和仲裁等活动。
地域和事项 · 「本条例适用于本省行政区域内劳动人事争议的预防、协商、调解和仲裁等活动。」
-/
def domain_5546a2343297_2 : Domain := ⟨"安徽省", "", "劳动人事争议的预防、协商、调解和仲裁等活动", false⟩
def check_5546a2343297_2 := route domain_5546a2343297_2
theorem rule_5546a2343297_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5546a2343297_2 p c fact other = .included ↔ territory domain_5546a2343297_2 p c ∧
    fact domain_5546a2343297_2.subject = .yes ∧ (domain_5546a2343297_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5546a2343297_2 p c fact other
example : check_5546a2343297_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_5546a2343297_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5546a2343297_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd80dda2d51c5
原文
第十六条　专业性劳动人事争议调解组织依法履行下列职责：
（一）调解劳动人事争议，督促调解协议的履行；
（二）宣传劳动人事法律、法规和政策；
（三）法律、法规规定的其他职责。
分项义务 · 「专业性劳动人事争议调解组织依法履行下列职责：」
-/
def check_5546a2343297_16 := review .obligation 3
theorem rule_5546a2343297_16 (xs : List Item) :
    check_5546a2343297_16 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_5546a2343297_16 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_5546a2343297_16 (List.replicate 3 .yes) = .clear := by decide
example : check_5546a2343297_16 (List.replicate 3 .unknown) = .pending := by decide
example : check_5546a2343297_16 (List.replicate 2 .no) = .wrongCount := by decide

/- 《安徽省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd80dda2d51c5
原文
第十九条　有下列情形之一的，专业性劳动人事争议调解组织终止调解：
（一）当事人自行和解；
（二）一方或者双方当事人拒绝或者退出调解；
（三）调解期限内未达成调解协议；
（四）存在无法继续调解的其他情形。
调解组织终止调解，应当通知双方当事人并予以记录，除前款第一项规定的情形外，还应当同时告知当事人可以依法通过其他途径维护合法权益，并为当事人提供指引和协助。
列举情形之一 · 「有下列情形之一的，专业性劳动人事争议调解组织终止调解：」
-/
def check_5546a2343297_19 := review .alternative 4
theorem rule_5546a2343297_19 (xs : List Item) :
    check_5546a2343297_19 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_5546a2343297_19 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_5546a2343297_19 (List.replicate 4 .no) = .clear := by decide
example : check_5546a2343297_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_5546a2343297_19 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《安徽省劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d6d9c7ce9
原文
第十九条　新建、改建、扩建和技术改造工程的劳动安全卫生设施，必须与主体工程同时设计、同时施工、同时投入生产和使用。负责工程项目可行性论证、设计、施工等单位应当遵守下列规定：
（一）工程项目可行性论证文件，应当有劳动安全卫生的内容；
（二）设计单位编制的初步设计文件，应当符合国家劳动安全卫生规程和技术标准，编制劳动安全卫生专篇，并对劳动安全卫生设施的设计负责；
（三）建设单位在项目初步设计会审前，应当向劳动、卫生部门和工会组织报送建设项目劳动安全卫生预评价报告和初步设计文件、资料；
（四）施工单位应当按照审查批准的设计文件进行施工，并对劳动安全卫生设施的施工质量负责。
工程项目的劳动安全卫生设施的设计审查和竣工验收，必须有劳动、卫生等行政部门和工会参加。设计审查不合格的，不得施工；竣工验收不合格的，不得投产使用。
分项义务 · 「负责工程项目可行性论证、设计、施工等单位应当遵守下列规定：」
-/
def check_4c8391f57392_19 := review .obligation 4
theorem rule_4c8391f57392_19 (xs : List Item) :
    check_4c8391f57392_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_4c8391f57392_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_4c8391f57392_19 (List.replicate 4 .yes) = .clear := by decide
example : check_4c8391f57392_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_4c8391f57392_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《安徽省发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101724fe51386674f
原文
第二条　本条例适用于本省行政区域内从事新型墙体材料的研究、开发、生产、销售、使用及其监督管理等活动。
本条例所称新型墙体材料，是指符合国家产业政策和省产业导向，以非粘土为主要原料生产的，有利于节约土地、能源和资源综合利用，有利于生态环境保护和改善建筑功能的，用于建筑物墙体的建材产品。
新型墙体材料的范围，按照国家和省公布的新型墙体材料目录确定。
粘土砖的监督管理，按照法律、行政法规和本条例有关规定执行。
地域和事项 · 「本条例适用于本省行政区域内从事新型墙体材料的研究、开发、生产、销售、使用及其监督管理等活动。」
-/
def domain_f331111242ed_2 : Domain := ⟨"安徽省", "", "从事新型墙体材料的研究、开发、生产、销售、使用及其监督管理等活动", false⟩
def check_f331111242ed_2 := route domain_f331111242ed_2
theorem rule_f331111242ed_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f331111242ed_2 p c fact other = .included ↔ territory domain_f331111242ed_2 p c ∧
    fact domain_f331111242ed_2.subject = .yes ∧ (domain_f331111242ed_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f331111242ed_2 p c fact other
example : check_f331111242ed_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_f331111242ed_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f331111242ed_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c91f0b09f8
原文
第二十条　有下列情形之一的，可以对古树名木采取移植保护措施：
（一）原生长环境不适宜古树名木继续生长，可能导致古树名木死亡的；
（二）建设项目无法避让的；
（三）科学研究等特殊需要的。
古树名木的生长状况，可能对公众生命、财产安全造成危害的，县级以上人民政府林业、城市绿化行政主管部门应当采取相应的防护措施。采取防护措施后，仍无法消除危害的，报经批准后予以移植。
列举情形之一 · 「有下列情形之一的，可以对古树名木采取移植保护措施：」
-/
def check_9b05e902156a_20 := review .alternative 3
theorem rule_9b05e902156a_20 (xs : List Item) :
    check_9b05e902156a_20 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_9b05e902156a_20 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_9b05e902156a_20 (List.replicate 3 .no) = .clear := by decide
example : check_9b05e902156a_20 (List.replicate 3 .unknown) = .pending := by decide
example : check_9b05e902156a_20 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文
第十四条　司法鉴定机构应当履行下列职责：
（一）建立健全执业、收费、公示、鉴定材料、业务档案、财务、投诉处理等管理制度；
（二）在登记的业务范围内接受司法鉴定委托，指派司法鉴定人并组织实施司法鉴定；
（三）管理本机构人员，监督司法鉴定人执业活动；
（四）接受司法行政部门的监督检查，按照要求提供有关材料；
（五）协助、配合司法行政部门和有关部门调查、处理涉及本机构的举报、投诉；
（六）组织开展司法鉴定援助；
（七）按规定统一收取鉴定费用，出具合法票据；
（八）法律、法规规定的其他职责。
分项义务 · 「司法鉴定机构应当履行下列职责：」
-/
def check_f750bbe7913a_14 := review .obligation 8
theorem rule_f750bbe7913a_14 (xs : List Item) :
    check_f750bbe7913a_14 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_f750bbe7913a_14 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_f750bbe7913a_14 (List.replicate 8 .yes) = .clear := by decide
example : check_f750bbe7913a_14 (List.replicate 8 .unknown) = .pending := by decide
example : check_f750bbe7913a_14 (List.replicate 7 .no) = .wrongCount := by decide

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文
第二十三条　司法鉴定人应当履行下列义务：
（一）受所在司法鉴定机构指派按照规定时限独立完成鉴定工作，并出具鉴定意见；
（二）对鉴定意见负责；
（三）依法回避；
（四）妥善保管送鉴的鉴材、样本和资料；
（五）保守在执业活动中知悉的国家秘密、商业秘密和个人隐私；
（六）依法出庭作证，回答与鉴定有关的询问；
（七）自觉接受司法行政部门管理和监督、检查；
（八）参加司法鉴定岗前培训和继续教育；
（九）法律、法规规定的其他义务。
分项义务 · 「司法鉴定人应当履行下列义务：」
-/
def check_f750bbe7913a_23 := review .obligation 9
theorem rule_f750bbe7913a_23 (xs : List Item) :
    check_f750bbe7913a_23 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_f750bbe7913a_23 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_f750bbe7913a_23 (List.replicate 9 .yes) = .clear := by decide
example : check_f750bbe7913a_23 (List.replicate 9 .unknown) = .pending := by decide
example : check_f750bbe7913a_23 (List.replicate 8 .no) = .wrongCount := by decide

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文
第二十九条　有下列情形之一的，司法鉴定机构不得受理：
（一）委托鉴定事项超出本机构司法鉴定业务范围的；
（二）发现鉴定材料不真实、不完整、不充分或者取得方式不合法的；
（三）鉴定用途不合法或者违背社会公德的；
（四）鉴定要求不符合司法鉴定执业规则或者相关鉴定技术规范的；
（五）鉴定要求超出本机构技术条件或者鉴定能力的；
（六）委托人就同一鉴定事项同时委托其他司法鉴定机构鉴定的；
（七）法律、法规规定的不得受理的其他情形。
对不予受理的，应当向委托人书面说明理由，退还鉴定材料。
列举情形之一 · 「有下列情形之一的，司法鉴定机构不得受理：」
-/
def check_f750bbe7913a_29 := review .alternative 7
theorem rule_f750bbe7913a_29 (xs : List Item) :
    check_f750bbe7913a_29 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_f750bbe7913a_29 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_f750bbe7913a_29 (List.replicate 7 .no) = .clear := by decide
example : check_f750bbe7913a_29 (List.replicate 7 .unknown) = .pending := by decide
example : check_f750bbe7913a_29 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文
第三十一条　有下列情形之一的，司法鉴定人应当回避：
（一）本人或者其近亲属是诉讼当事人的；
（二）本人或者其近亲属与诉讼当事人、鉴定事项涉及的案件有利害关系的；
（三）曾经参加过同一鉴定事项鉴定的；
（四）曾经作为专家对同一鉴定事项提供咨询意见的；
（五）曾经被聘请为有专门知识的人参与过同一鉴定事项法庭质证的；
（六）可能影响鉴定公正性的其他情形。
司法鉴定人的回避，由其所在司法鉴定机构决定。司法鉴定机构法定代表人或者负责人有前款规定情形之一的，应当书面告知委托人另行选择司法鉴定机构。
委托人对司法鉴定机构作出的司法鉴定人是否回避决定有异议的，可以撤销委托。
列举情形之一 · 「有下列情形之一的，司法鉴定人应当回避：」
-/
def check_f750bbe7913a_31 := review .alternative 6
theorem rule_f750bbe7913a_31 (xs : List Item) :
    check_f750bbe7913a_31 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_f750bbe7913a_31 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_f750bbe7913a_31 (List.replicate 6 .no) = .clear := by decide
example : check_f750bbe7913a_31 (List.replicate 6 .unknown) = .pending := by decide
example : check_f750bbe7913a_31 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文
第三十三条　在鉴定过程中有下列情形之一的，司法鉴定机构终止鉴定：
（一）发现有本条例第二十九条规定情形的；
（二）鉴定材料发生耗损，委托人不能补充材料的；
（三）鉴定活动受到干扰，致使鉴定无法继续进行的；
（四）委托人主动撤销委托的；
（五）委托人拒绝支付鉴定费用的；
（六）因不可抗力致使鉴定无法继续进行的；
（七）法律、法规规定需要终止鉴定的其他情形。
终止鉴定的，司法鉴定机构应当书面通知委托人，说明理由并退回鉴定材料。
列举情形之一 · 「在鉴定过程中有下列情形之一的，司法鉴定机构终止鉴定：」
-/
def check_f750bbe7913a_33 := review .alternative 7
theorem rule_f750bbe7913a_33 (xs : List Item) :
    check_f750bbe7913a_33 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_f750bbe7913a_33 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_f750bbe7913a_33 (List.replicate 7 .no) = .clear := by decide
example : check_f750bbe7913a_33 (List.replicate 7 .unknown) = .pending := by decide
example : check_f750bbe7913a_33 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文
第三十四条　有下列情形之一的，司法鉴定机构可以根据委托人的要求进行补充鉴定：
（一）委托鉴定事项有遗漏的；
（二）委托人提供新的鉴定材料的；
（三）法律、法规规定需要补充鉴定的其他情形。
补充鉴定是原委托鉴定的组成部分，应当由原司法鉴定人进行。
列举情形之一 · 「有下列情形之一的，司法鉴定机构可以根据委托人的要求进行补充鉴定：」
-/
def check_f750bbe7913a_34 := review .alternative 3
theorem rule_f750bbe7913a_34 (xs : List Item) :
    check_f750bbe7913a_34 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_f750bbe7913a_34 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_f750bbe7913a_34 (List.replicate 3 .no) = .clear := by decide
example : check_f750bbe7913a_34 (List.replicate 3 .unknown) = .pending := by decide
example : check_f750bbe7913a_34 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《安徽省商会条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdad744254e60
原文
第二条　本条例适用于本省行政区域内商会的登记、运行、管理和服务。
本条例所称商会是指从事工商业活动的企业、个体工商户和其他经济组织自愿组成，实行自律管理，依法登记的非营利性的经济性社会团体，含乡镇商会、街道商会、园区商会、异地商会等。
地域和事项 · 「本条例适用于本省行政区域内商会的登记、运行、管理和服务。」
-/
def domain_9a2f85d84462_2 : Domain := ⟨"安徽省", "", "商会的登记、运行、管理和服务", false⟩
def check_9a2f85d84462_2 := route domain_9a2f85d84462_2
theorem rule_9a2f85d84462_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9a2f85d84462_2 p c fact other = .included ↔ territory domain_9a2f85d84462_2 p c ∧
    fact domain_9a2f85d84462_2.subject = .yes ∧ (domain_9a2f85d84462_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9a2f85d84462_2 p c fact other
example : check_9a2f85d84462_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_9a2f85d84462_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9a2f85d84462_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省土地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a503a19dd12e0
原文
第二条　本条例适用于本省行政区域内的土地所有权和使用权争议的处理。
地域和事项 · 「本条例适用于本省行政区域内的土地所有权和使用权争议的处理。」
-/
def domain_a790cf29f769_2 : Domain := ⟨"安徽省", "", "的土地所有权和使用权争议的处理", false⟩
def check_a790cf29f769_2 := route domain_a790cf29f769_2
theorem rule_a790cf29f769_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a790cf29f769_2 p c fact other = .included ↔ territory domain_a790cf29f769_2 p c ∧
    fact domain_a790cf29f769_2.subject = .yes ∧ (domain_a790cf29f769_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a790cf29f769_2 p c fact other
example : check_a790cf29f769_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_a790cf29f769_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a790cf29f769_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省土地监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a13ca7f66bc
原文
第二条　本条例适用于本省行政区域内土地监督检查活动。
地域和事项 · 「本条例适用于本省行政区域内土地监督检查活动。」
-/
def domain_6cdff15f2dab_2 : Domain := ⟨"安徽省", "", "土地监督检查活动", false⟩
def check_6cdff15f2dab_2 := route domain_6cdff15f2dab_2
theorem rule_6cdff15f2dab_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6cdff15f2dab_2 p c fact other = .included ↔ territory domain_6cdff15f2dab_2 p c ∧
    fact domain_6cdff15f2dab_2.subject = .yes ∧ (domain_6cdff15f2dab_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6cdff15f2dab_2 p c fact other
example : check_6cdff15f2dab_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_6cdff15f2dab_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6cdff15f2dab_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省土地监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a13ca7f66bc
原文
第二十三条　设区的市、县级人民政府有下列情形之一的，对负有责任的主管人员和其他直接责任人员依法给予处分：
（一）土地管理秩序混乱，致使年度内本行政区域违法占用耕地面积占新增建设用地占用耕地总面积达到国家规定比例以上，或者虽然未达到国家规定比例，但是造成恶劣影响或者严重后果的；
（二）未按照督察意见书及时组织整改，造成严重后果的；
（三）拒绝、阻碍土地督察工作的；
（四）法律、法规规定的其他应当追究责任的情形。
列举情形之一 · 「设区的市、县级人民政府有下列情形之一的，对负有责任的主管人员和其他直接责任人员依法给予处分：」
-/
def check_6cdff15f2dab_23 := review .alternative 4
theorem rule_6cdff15f2dab_23 (xs : List Item) :
    check_6cdff15f2dab_23 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_6cdff15f2dab_23 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_6cdff15f2dab_23 (List.replicate 4 .no) = .clear := by decide
example : check_6cdff15f2dab_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_6cdff15f2dab_23 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《安徽省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0d970d725b0
原文
第二条　本条例适用于本省行政区域内地下水调查与规划、节约与保护、超采治理、污染防治、监督管理等活动。
地域和事项 · 「本条例适用于本省行政区域内地下水调查与规划、节约与保护、超采治理、污染防治、监督管理等活动。」
-/
def domain_49950c55d872_2 : Domain := ⟨"安徽省", "", "地下水调查与规划、节约与保护、超采治理、污染防治、监督管理等活动", false⟩
def check_49950c55d872_2 := route domain_49950c55d872_2
theorem rule_49950c55d872_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_49950c55d872_2 p c fact other = .included ↔ territory domain_49950c55d872_2 p c ∧
    fact domain_49950c55d872_2.subject = .yes ∧ (domain_49950c55d872_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_49950c55d872_2 p c fact other
example : check_49950c55d872_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_49950c55d872_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_49950c55d872_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0d970d725b0
原文
第十三条　直接从地下取用水资源的单位和个人应当依法取得取水许可；法律、行政法规规定不需要办理取水许可的除外。
有下列情形之一的，对取用地下水的取水许可申请不予批准：
（一）不符合地下水取水总量控制、地下水水位控制要求；
（二）不符合限制开采区取用水规定；
（三）不符合行业用水定额和节水规定；
（四）不符合强制性国家标准；
（五）水资源紧缺或者生态脆弱地区新建、改建、扩建高耗水项目；
（六）违反法律、法规的规定开垦种植而取用地下水。
列举情形之一 · 「有下列情形之一的，对取用地下水的取水许可申请不予批准：」
-/
def check_49950c55d872_13 := review .alternative 6
theorem rule_49950c55d872_13 (xs : List Item) :
    check_49950c55d872_13 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_49950c55d872_13 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_49950c55d872_13 (List.replicate 6 .no) = .clear := by decide
example : check_49950c55d872_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_49950c55d872_13 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《安徽省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9b6980a91
原文
第二条　本条例适用于本省行政区域内制定和实施城乡规划，在规划区内进行建设活动及其监督管理。
本条例所称城乡规划，包括城镇体系规划、城市规划、镇规划、乡规划和村庄规划。城镇体系规划分为省域城镇体系规划、区域性城镇体系规划。城市规划、镇规划分为总体规划和详细规划。详细规划分为控制性详细规划和修建性详细规划。
本条例所称规划区，是指城市、镇和村庄的建成区及因城乡建设和发展需要，必须实行规划控制的区域。城市规划区范围内的镇、乡和村庄，镇、乡规划区范围内的村庄，不单独划定规划区。
地域和事项 · 「本条例适用于本省行政区域内制定和实施城乡规划，在规划区内进行建设活动及其监督管理。」
-/
def domain_c6e0413dde15_2 : Domain := ⟨"安徽省", "", "制定和实施城乡规划，在规划区内进行建设活动及其监督管理", false⟩
def check_c6e0413dde15_2 := route domain_c6e0413dde15_2
theorem rule_c6e0413dde15_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c6e0413dde15_2 p c fact other = .included ↔ territory domain_c6e0413dde15_2 p c ∧
    fact domain_c6e0413dde15_2.subject = .yes ∧ (domain_c6e0413dde15_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c6e0413dde15_2 p c fact other
example : check_c6e0413dde15_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_c6e0413dde15_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c6e0413dde15_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9b6980a91
原文
第四十一条　乡规划、村庄规划有下列情形之一的，组织编制机关可以依法组织修改：
（一）上级人民政府制定的城乡规划发生变更，提出修改规划要求的；
（二）行政区划调整确需修改规划的；
（三）规划内容在实施中发现明显不适当的。
乡规划、村庄规划的修改，组织编制机关应当组织论证，按照原审批程序报批。村庄规划在报送审批前，应当经村民会议或者村民代表会议讨论同意。
列举情形之一 · 「乡规划、村庄规划有下列情形之一的，组织编制机关可以依法组织修改：」
-/
def check_c6e0413dde15_41 := review .alternative 3
theorem rule_c6e0413dde15_41 (xs : List Item) :
    check_c6e0413dde15_41 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_c6e0413dde15_41 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_c6e0413dde15_41 (List.replicate 3 .no) = .clear := by decide
example : check_c6e0413dde15_41 (List.replicate 3 .unknown) = .pending := by decide
example : check_c6e0413dde15_41 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《安徽省城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc46081b14
原文
第二条　本条例适用于本省行政区域内城市公共汽车客运的规划、建设、运营以及监督管理等活动。
本条例所称的城市公共汽车客运，是指在设区的市、县（市）人民政府确定的区域内，利用公共汽车和客运服务设施，按照核定的线路、站点、时间、价格运营，为社会公众提供出行服务的活动。
地域和事项 · 「本条例适用于本省行政区域内城市公共汽车客运的规划、建设、运营以及监督管理等活动。」
-/
def domain_6a7ae0dcc4db_2 : Domain := ⟨"安徽省", "", "城市公共汽车客运的规划、建设、运营以及监督管理等活动", false⟩
def check_6a7ae0dcc4db_2 := route domain_6a7ae0dcc4db_2
theorem rule_6a7ae0dcc4db_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6a7ae0dcc4db_2 p c fact other = .included ↔ territory domain_6a7ae0dcc4db_2 p c ∧
    fact domain_6a7ae0dcc4db_2.subject = .yes ∧ (domain_6a7ae0dcc4db_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6a7ae0dcc4db_2 p c fact other
example : check_6a7ae0dcc4db_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_6a7ae0dcc4db_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6a7ae0dcc4db_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc46081b14
原文
第二十二条　城市公共汽车客运经营企业应当遵守下列规定：
（一）执行城市公共汽车客运服务标准，向乘客提供安全、便利、稳定的服务，维护乘客的合法权益；
（二）公示并执行价格行政主管部门规定的收费标准，落实减免票政策；
（三）在车厢内显著位置公布服务监督电话，张贴线路走向示意图，设置老、弱、病、残、孕专用座位和禁烟标志；
（四）加强对运营车辆的维护和检测，保持车辆技术、安全性能符合有关标准；
（五）运营车辆因故障不能正常行驶的，及时组织乘客免费转乘同线路的其他车辆或者调派车辆，后续车辆驾驶员和乘务员不得拒载；
（六）加强对从业人员职业道德、业务技能、安全生产的教育培训，组织从业人员定期进行健康检查，不得强迫从业人员违反安全生产制度作业；
（七）不得擅自停业、歇业或者终止运营；
（八）建立投诉举报制度，及时处理乘客投诉。
分项义务 · 「城市公共汽车客运经营企业应当遵守下列规定：」
-/
def check_6a7ae0dcc4db_22 := review .obligation 8
theorem rule_6a7ae0dcc4db_22 (xs : List Item) :
    check_6a7ae0dcc4db_22 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_6a7ae0dcc4db_22 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_6a7ae0dcc4db_22 (List.replicate 8 .yes) = .clear := by decide
example : check_6a7ae0dcc4db_22 (List.replicate 8 .unknown) = .pending := by decide
example : check_6a7ae0dcc4db_22 (List.replicate 7 .no) = .wrongCount := by decide

/- 《安徽省城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc46081b14
原文
第二十六条　公共汽车驾驶员、乘务员以及其他从业人员应当遵守下列规定：
（一）文明驾驶，安全驾驶；
（二）按规定携带、佩戴相关证件；
（三）按照核定的运营线路、车次、时间发车和运营，依次进站停靠，不得到站不停、滞站揽客、中途甩客，不得在站点外随意停车上下乘客；
（四）按照核准的收费标准收费，执行有关优惠或者免费乘车的规定；
（五）及时准确报清线路名称、行驶方向和停靠站点名称，提示安全注意事项，为老、幼、病、残、孕乘客提供帮助；
（六）及时采取措施，处置突发情况；
（七）国家和省制定的城市公共汽车客运其他服务规范。
分项义务 · 「公共汽车驾驶员、乘务员以及其他从业人员应当遵守下列规定：」
-/
def check_6a7ae0dcc4db_26 := review .obligation 7
theorem rule_6a7ae0dcc4db_26 (xs : List Item) :
    check_6a7ae0dcc4db_26 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_6a7ae0dcc4db_26 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_6a7ae0dcc4db_26 (List.replicate 7 .yes) = .clear := by decide
example : check_6a7ae0dcc4db_26 (List.replicate 7 .unknown) = .pending := by decide
example : check_6a7ae0dcc4db_26 (List.replicate 6 .no) = .wrongCount := by decide

/- 《安徽省城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc46081b14
原文
第二十七条　乘客应当遵守下列规定：
（一）按秩序乘车；
（二）上车主动购票、投币、刷卡或者出示有效乘车凭证；
（三）学龄前儿童乘车应当有父母或者其他有监护能力的成年人监护；
（四）不得携带易燃、易爆、有毒等危险品或者有放射性等有碍他人安全、健康的物品乘车；
（五）不得携带犬、猫等动物乘车，但导盲犬除外；
（六）不得在车厢内吸烟、随地吐痰，不得向车外抛扔废弃物；
（七）听从驾驶员、乘务员的管理；
（八）不得实施可能影响车辆正常运营、行驶安全、乘客安全的行为。
分项义务 · 「乘客应当遵守下列规定：」
-/
def check_6a7ae0dcc4db_27 := review .obligation 8
theorem rule_6a7ae0dcc4db_27 (xs : List Item) :
    check_6a7ae0dcc4db_27 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_6a7ae0dcc4db_27 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_6a7ae0dcc4db_27 (List.replicate 8 .yes) = .clear := by decide
example : check_6a7ae0dcc4db_27 (List.replicate 8 .unknown) = .pending := by decide
example : check_6a7ae0dcc4db_27 (List.replicate 7 .no) = .wrongCount := by decide

/- 《安徽省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a50308b5d1269
原文
第十八条　城市的工程施工现场应当符合下列规定：
（一）在批准的占地范围内封闭作业；
（二）渣土及时清运，保持整洁；
（三）驶离工地的车辆保持清洁；
（四）施工用水按照规定排放，不得外泄污染路面；
（五）临街工地周围设置安全护栏和围蔽设施；
（六）停工场地及时整理并作必要的覆盖；
（七）工程竣工后，及时清理和平整场地；
（八）工地的厨房、厕所符合卫生要求。
分项义务 · 「城市的工程施工现场应当符合下列规定：」
-/
def check_1c86b9f9bc44_18 := review .obligation 8
theorem rule_1c86b9f9bc44_18 (xs : List Item) :
    check_1c86b9f9bc44_18 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_1c86b9f9bc44_18 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_1c86b9f9bc44_18 (List.replicate 8 .yes) = .clear := by decide
example : check_1c86b9f9bc44_18 (List.replicate 8 .unknown) = .pending := by decide
example : check_1c86b9f9bc44_18 (List.replicate 7 .no) = .wrongCount := by decide

/- 《安徽省城市建设监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceb8109e0743
原文
第二条　本条例适用于本省行政区域内按行政建制设立的市、镇。
地域和事项 · 「本条例适用于本省行政区域内按行政建制设立的市、镇。」
-/
def domain_3ba6a20c9171_2 : Domain := ⟨"安徽省", "", "按行政建制设立的市、镇", false⟩
def check_3ba6a20c9171_2 := route domain_3ba6a20c9171_2
theorem rule_3ba6a20c9171_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3ba6a20c9171_2 p c fact other = .included ↔ territory domain_3ba6a20c9171_2 p c ∧
    fact domain_3ba6a20c9171_2.subject = .yes ∧ (domain_3ba6a20c9171_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3ba6a20c9171_2 p c fact other
example : check_3ba6a20c9171_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_3ba6a20c9171_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3ba6a20c9171_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省城市建设监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceb8109e0743
原文
第九条　建设监察人员应当具备下列条件：
（一）国家机关或者事业组织中从事公务的人员；
（二）熟悉有关法律、法规，具备相应的文化和专业知识；
（三）经过省人民政府住房和城乡建设行政主管部门培训、考核，取得建设监察资格和行政执法证件；
（四）法律、法规规定的其他条件。
受过刑事处罚的，不得从事建设监察工作。
分项义务 · 「建设监察人员应当具备下列条件：」
-/
def check_3ba6a20c9171_9 := review .obligation 4
theorem rule_3ba6a20c9171_9 (xs : List Item) :
    check_3ba6a20c9171_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_3ba6a20c9171_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_3ba6a20c9171_9 (List.replicate 4 .yes) = .clear := by decide
example : check_3ba6a20c9171_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_3ba6a20c9171_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《安徽省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d132d510d9
原文
第二十三条　办理房地产抵押登记，应当提交下列文件：
（一）抵押当事人的身份证明或法人资格证明；
（二）抵押登记申请书；
（三）抵押合同；
（四）房地产权属证书，未竣工或未交付使用的房地产除外；
（五）以预购商品房贷款抵押的，须提交生效的商品房预购合同；
（六）以在建工程抵押的，须提交国有土地使用权证、建设用地规划许可证和建设工程规划许可证；
（七）可以证明抵押人有权设定抵押权的文件与证明材料；
（八）可以证明抵押房地产价值的资料；
（九）登记机关认为必要的其他文件。
分项义务 · 「办理房地产抵押登记，应当提交下列文件：」
-/
def check_3134aba95732_23 := review .obligation 9
theorem rule_3134aba95732_23 (xs : List Item) :
    check_3134aba95732_23 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_3134aba95732_23 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_3134aba95732_23 (List.replicate 9 .yes) = .clear := by decide
example : check_3134aba95732_23 (List.replicate 9 .unknown) = .pending := by decide
example : check_3134aba95732_23 (List.replicate 8 .no) = .wrongCount := by decide

/- 《安徽省城镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbe37b0c2e
原文
第二条　本条例适用于本省行政区域内城镇供水用水及其监督管理活动。
地域和事项 · 「本条例适用于本省行政区域内城镇供水用水及其监督管理活动。」
-/
def domain_d8df6690cc69_2 : Domain := ⟨"安徽省", "", "城镇供水用水及其监督管理活动", false⟩
def check_d8df6690cc69_2 := route domain_d8df6690cc69_2
theorem rule_d8df6690cc69_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d8df6690cc69_2 p c fact other = .included ↔ territory domain_d8df6690cc69_2 p c ∧
    fact domain_d8df6690cc69_2.subject = .yes ∧ (domain_d8df6690cc69_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d8df6690cc69_2 p c fact other
example : check_d8df6690cc69_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_d8df6690cc69_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d8df6690cc69_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f52045e21b6
原文
第十四条　县级以上地方人民政府应当与下一级人民政府签订基本农田保护责任书，乡镇人民政府应当与农村集体经济组织或者村民委员会签订基本农田保护责任书。
基本农田保护责任书应当包括下列内容：
（一）基本农田的范围、面积、地块；
（二）基本农田的等级；
（三）保护措施；
（四）当事人的权利与义务；
（五）奖励与处罚。
农业承包合同应当载明承包农户对基本农田的保护责任。
分项义务 · 「基本农田保护责任书应当包括下列内容：」
-/
def check_65c0a827f5db_14 := review .obligation 5
theorem rule_65c0a827f5db_14 (xs : List Item) :
    check_65c0a827f5db_14 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_65c0a827f5db_14 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_65c0a827f5db_14 (List.replicate 5 .yes) = .clear := by decide
example : check_65c0a827f5db_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_65c0a827f5db_14 (List.replicate 4 .no) = .wrongCount := by decide

/- 《安徽省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f5128ea21a7
原文
第二条　本条例适用于本省行政区域内多元化解纠纷工作和有关活动。
地域和事项 · 「本条例适用于本省行政区域内多元化解纠纷工作和有关活动。」
-/
def domain_45e59abc919f_2 : Domain := ⟨"安徽省", "", "多元化解纠纷工作和有关活动", false⟩
def check_45e59abc919f_2 := route domain_45e59abc919f_2
theorem rule_45e59abc919f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_45e59abc919f_2 p c fact other = .included ↔ territory domain_45e59abc919f_2 p c ∧
    fact domain_45e59abc919f_2.subject = .yes ∧ (domain_45e59abc919f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_45e59abc919f_2 p c fact other
example : check_45e59abc919f_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_45e59abc919f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_45e59abc919f_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179ca51dfbe0f35
原文
第二条　本条例适用于本省行政区域内大数据发展及其相关活动。
本条例所称大数据，是指以容量大、类型多、存取速度快、应用价值高为主要特征的数据集合，是对数量巨大、来源分散、格式多样的数据进行采集、存储和关联分析，发现新知识、创造新价值、提升新能力的新一代信息技术和服务业态。
地域和事项 · 「本条例适用于本省行政区域内大数据发展及其相关活动。」
-/
def domain_c9e07fee6bf6_2 : Domain := ⟨"安徽省", "", "大数据发展及其相关活动", false⟩
def check_c9e07fee6bf6_2 := route domain_c9e07fee6bf6_2
theorem rule_c9e07fee6bf6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c9e07fee6bf6_2 p c fact other = .included ↔ territory domain_c9e07fee6bf6_2 p c ∧
    fact domain_c9e07fee6bf6_2.subject = .yes ∧ (domain_c9e07fee6bf6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c9e07fee6bf6_2 p c fact other
example : check_c9e07fee6bf6_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_c9e07fee6bf6_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c9e07fee6bf6_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文
第十一条　设立幼儿园，由县级人民政府教育行政部门审批。
幼儿园的设立应当具备下列条件：
（一）符合规定标准的保育和教育场所及设施、设备；
（二）符合规定的组织机构、章程和规范的名称；
（三）符合规定的教师及其他工作人员；
（四）必备的办园资金和稳定的经费来源。
幼儿园的保育和教育场所应当符合交通、安全、消防、环保、日照等选址要求，建设规划面积、建筑设计、功能要求、设施设备按照《城市居住区规划设计规范》等国家有关规定执行。
分项义务 · 「幼儿园的设立应当具备下列条件：」
-/
def check_4a2203e96636_11 := review .obligation 4
theorem rule_4a2203e96636_11 (xs : List Item) :
    check_4a2203e96636_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_4a2203e96636_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_4a2203e96636_11 (List.replicate 4 .yes) = .clear := by decide
example : check_4a2203e96636_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_4a2203e96636_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《安徽省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560913b947dcc
原文
第二条　本条例适用于本省行政区域内学校安全风险防控、安全管理、事故处理等活动。
本条例所称学校，包括幼儿园、普通中小学校、职业院校、普通高等学校、成人高等学校和特殊教育学校。
本条例所称学校安全，包括学生（含幼儿园幼儿）和教职工人身财产安全、校舍和其他设施安全以及学校正常教育教学秩序等。
地域和事项 · 「本条例适用于本省行政区域内学校安全风险防控、安全管理、事故处理等活动。」
-/
def domain_1e50f183f091_2 : Domain := ⟨"安徽省", "", "学校安全风险防控、安全管理、事故处理等活动", false⟩
def check_1e50f183f091_2 := route domain_1e50f183f091_2
theorem rule_1e50f183f091_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1e50f183f091_2 p c fact other = .included ↔ territory domain_1e50f183f091_2 p c ∧
    fact domain_1e50f183f091_2.subject = .yes ∧ (domain_1e50f183f091_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1e50f183f091_2 p c fact other
example : check_1e50f183f091_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_1e50f183f091_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1e50f183f091_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190818aa4d01d3a
原文
第十六条　生产经营单位的安全生产管理机构和安全生产管理人员除应当履行《中华人民共和国安全生产法》规定的安全生产职责外，还应当履行下列职责：
（一）组织安全生产日常检查、岗位检查和专业性检查，并每季度至少组织一次安全生产全面检查；
（二）督促各机构、各岗位履行安全生产职责，并组织或者参与考核、提出奖惩意见；
（三）对在本单位区域内作业的承包、承租单位的安全生产资质、条件进行检查；
（四）监督劳动防护用品的采购、发放、使用和管理。
生产经营单位应当为安全生产管理机构和安全生产管理人员履行职责提供必要保障。
分项义务 · 「生产经营单位的安全生产管理机构和安全生产管理人员除应当履行《中华人民共和国安全生产法》规定的安全生产职责外，还应当履行下列职责：」
-/
def check_685a58746ce8_16 := review .obligation 4
theorem rule_685a58746ce8_16 (xs : List Item) :
    check_685a58746ce8_16 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_685a58746ce8_16 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_685a58746ce8_16 (List.replicate 4 .yes) = .clear := by decide
example : check_685a58746ce8_16 (List.replicate 4 .unknown) = .pending := by decide
example : check_685a58746ce8_16 (List.replicate 3 .no) = .wrongCount := by decide

/- 《安徽省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190818aa4d01d3a
原文
第三十二条　宾馆、饭店、医院、图书馆、书店、商场、集贸市场、客运车站、客运码头、民用机场、体育场馆、会展场馆、旅游景区、公共娱乐场所等公众聚集的场所，电动车集中充电场所，以及密室逃脱、剧本杀、室内冰雪等室内体验、竞技类新业态经营场所，其生产经营单位应当遵守下列规定：
（一）不得改变场所建筑的主体和承重结构；
（二）设置标志明显的安全出口和疏散通道，并保持畅通；
（三）配备符合国家标准的消防、通讯、广播、照明等应急设施和器材，并保持完好、有效；
（四）配备应急救援人员，组织生产安全事故应急救援演练；
（五）有关责任人能够熟练使用安全设施，了解安全通道的位置以及本岗位的应急救援职责；
（六）场所实际容纳的人员不得超过核定的容纳人数；
（七）法律、法规有关安全生产的其他规定。
同一建筑物内有多个经营场所的，应当按照有关标准和技术规范设置安全出口和疏散通道，并保持畅通。
分项义务 · 「宾馆、饭店、医院、图书馆、书店、商场、集贸市场、客运车站、客运码头、民用机场、体育场馆、会展场馆、旅游景区、公共娱乐场所等公众聚集的场所，电动车集中充电场所，以及密室逃脱、剧本杀、室内冰雪等室内体验、竞技类新业态经营场所，其生产经营单位应当遵守下列规定：」
-/
def check_685a58746ce8_32 := review .obligation 7
theorem rule_685a58746ce8_32 (xs : List Item) :
    check_685a58746ce8_32 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_685a58746ce8_32 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_685a58746ce8_32 (List.replicate 7 .yes) = .clear := by decide
example : check_685a58746ce8_32 (List.replicate 7 .unknown) = .pending := by decide
example : check_685a58746ce8_32 (List.replicate 6 .no) = .wrongCount := by decide

/- 《安徽省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190818aa4d01d3a
原文
第五十条　县级以上人民政府制定的生产安全事故应急救援预案应当包括下列内容：
（一）应急救援的指挥和协调机构；
（二）有关部门和组织在应急救援中的职责分工；
（三）危险目标的确定和潜在危险性评估；
（四）应急救援组织及其人员、器材、设备；
（五）应急救援演练计划；
（六）应急救援物资储备和经费保障；
（七）紧急处置、人员疏散、工程抢险、医疗急救等措施方案；
（八）社会支持救助方案。
分项义务 · 「县级以上人民政府制定的生产安全事故应急救援预案应当包括下列内容：」
-/
def check_685a58746ce8_50 := review .obligation 8
theorem rule_685a58746ce8_50 (xs : List Item) :
    check_685a58746ce8_50 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_685a58746ce8_50 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_685a58746ce8_50 (List.replicate 8 .yes) = .clear := by decide
example : check_685a58746ce8_50 (List.replicate 8 .unknown) = .pending := by decide
example : check_685a58746ce8_50 (List.replicate 7 .no) = .wrongCount := by decide

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文
第二条　本条例适用于本省行政区域内的宗教事务及其管理活动。
地域和事项 · 「本条例适用于本省行政区域内的宗教事务及其管理活动。」
-/
def domain_761811f510b9_2 : Domain := ⟨"安徽省", "", "的宗教事务及其管理活动", false⟩
def check_761811f510b9_2 := route domain_761811f510b9_2
theorem rule_761811f510b9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_761811f510b9_2 p c fact other = .included ↔ territory domain_761811f510b9_2 p c ∧
    fact domain_761811f510b9_2.subject = .yes ∧ (domain_761811f510b9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_761811f510b9_2 p c fact other
example : check_761811f510b9_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_761811f510b9_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_761811f510b9_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文
第二十二条　宗教活动场所管理组织履行下列职责：
（一）建立健全本场所人员、财务、资产、会计、档案、治安、消防、文物保护、卫生防疫等制度，依法接受有关部门的指导、监督、检查；
（二）安排、处理本场所的宗教活动和日常事务；
（三）执行国家有关财务、会计制度，健全账目，定期公布财务收支情况，并向登记管理机关报告；
（四）保护和维护本场所的建筑、文物、园林等，做好安全、消防、卫生等工作，维护正常秩序；
（五）团结和引导信教公民遵守宪法、法律、法规和规章，维护国家安全、民族团结、宗教和睦，抵制非法传教；
（六）防范和处理突发事件。
宗教活动场所内发生重大事故或者发生违犯宗教禁忌等伤害信教公民宗教感情、破坏民族团结、影响社会稳定的事件时，宗教活动场所应当立即报告所在地的县级宗教事务主管部门。
分项义务 · 「宗教活动场所管理组织履行下列职责：」
-/
def check_761811f510b9_22 := review .obligation 6
theorem rule_761811f510b9_22 (xs : List Item) :
    check_761811f510b9_22 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_761811f510b9_22 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_761811f510b9_22 (List.replicate 6 .yes) = .clear := by decide
example : check_761811f510b9_22 (List.replicate 6 .unknown) = .pending := by decide
example : check_761811f510b9_22 (List.replicate 5 .no) = .wrongCount := by decide

/- 《安徽省实施《中华人民共和国乡村振兴促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843db34a065650
原文
第二条　本办法适用于本省行政区域内全面实施乡村振兴战略，促进乡村产业振兴、人才振兴、文化振兴、生态振兴、组织振兴和城乡融合发展等活动。
地域和事项 · 「本办法适用于本省行政区域内全面实施乡村振兴战略，促进乡村产业振兴、人才振兴、文化振兴、生态振兴、组织振兴和城乡融合发展等活动。」
-/
def domain_2a24444358fe_2 : Domain := ⟨"安徽省", "", "全面实施乡村振兴战略，促进乡村产业振兴、人才振兴、文化振兴、生态振兴、组织振兴和城乡融合发展等活动", false⟩
def check_2a24444358fe_2 := route domain_2a24444358fe_2
theorem rule_2a24444358fe_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2a24444358fe_2 p c fact other = .included ↔ territory domain_2a24444358fe_2 p c ∧
    fact domain_2a24444358fe_2.subject = .yes ∧ (domain_2a24444358fe_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2a24444358fe_2 p c fact other
example : check_2a24444358fe_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_2a24444358fe_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2a24444358fe_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cfe918f4821
原文
第二条　本办法适用于本省行政区域内人民防空活动。
地域和事项 · 「本办法适用于本省行政区域内人民防空活动。」
-/
def domain_13a30ea78c84_2 : Domain := ⟨"安徽省", "", "人民防空活动", false⟩
def check_13a30ea78c84_2 := route domain_13a30ea78c84_2
theorem rule_13a30ea78c84_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_13a30ea78c84_2 p c fact other = .included ↔ territory domain_13a30ea78c84_2 p c ∧
    fact domain_13a30ea78c84_2.subject = .yes ∧ (domain_13a30ea78c84_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_13a30ea78c84_2 p c fact other
example : check_13a30ea78c84_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_13a30ea78c84_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_13a30ea78c84_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省实施《中华人民共和国公共图书馆法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180742c5c0f0bfa
原文
第二条　本办法适用于本省行政区域内公共图书馆的设立、运行、服务等活动。
地域和事项 · 「本办法适用于本省行政区域内公共图书馆的设立、运行、服务等活动。」
-/
def domain_497408186716_2 : Domain := ⟨"安徽省", "", "公共图书馆的设立、运行、服务等活动", false⟩
def check_497408186716_2 := route domain_497408186716_2
theorem rule_497408186716_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_497408186716_2 p c fact other = .included ↔ territory domain_497408186716_2 p c ∧
    fact domain_497408186716_2.subject = .yes ∧ (domain_497408186716_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_497408186716_2 p c fact other
example : check_497408186716_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_497408186716_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_497408186716_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f0ccecb412ef
原文
第二条　本办法适用于本省行政区域内从事农业技术推广应用的活动。
地域和事项 · 「本办法适用于本省行政区域内从事农业技术推广应用的活动。」
-/
def domain_071f394fdd6b_2 : Domain := ⟨"安徽省", "", "从事农业技术推广应用的活动", false⟩
def check_071f394fdd6b_2 := route domain_071f394fdd6b_2
theorem rule_071f394fdd6b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_071f394fdd6b_2 p c fact other = .included ↔ territory domain_071f394fdd6b_2 p c ∧
    fact domain_071f394fdd6b_2.subject = .yes ∧ (domain_071f394fdd6b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_071f394fdd6b_2 p c fact other
example : check_071f394fdd6b_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_071f394fdd6b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_071f394fdd6b_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843db811d82ee2
原文
第二条　本办法适用于本省行政区域内农民专业合作社的设立、运行、指导、服务以及扶持等活动。
地域和事项 · 「本办法适用于本省行政区域内农民专业合作社的设立、运行、指导、服务以及扶持等活动。」
-/
def domain_df2309c455d7_2 : Domain := ⟨"安徽省", "", "农民专业合作社的设立、运行、指导、服务以及扶持等活动", false⟩
def check_df2309c455d7_2 := route domain_df2309c455d7_2
theorem rule_df2309c455d7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_df2309c455d7_2 p c fact other = .included ↔ territory domain_df2309c455d7_2 p c ∧
    fact domain_df2309c455d7_2.subject = .yes ∧ (domain_df2309c455d7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_df2309c455d7_2 p c fact other
example : check_df2309c455d7_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_df2309c455d7_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_df2309c455d7_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27e5d76e03fa
原文
第二条　本办法适用于本省行政区域内的动物防疫及其监督管理活动。
地域和事项 · 「本办法适用于本省行政区域内的动物防疫及其监督管理活动。」
-/
def domain_5c36008aaeb7_2 : Domain := ⟨"安徽省", "", "的动物防疫及其监督管理活动", false⟩
def check_5c36008aaeb7_2 := route domain_5c36008aaeb7_2
theorem rule_5c36008aaeb7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5c36008aaeb7_2 p c fact other = .included ↔ territory domain_5c36008aaeb7_2 p c ∧
    fact domain_5c36008aaeb7_2.subject = .yes ∧ (domain_5c36008aaeb7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5c36008aaeb7_2 p c fact other
example : check_5c36008aaeb7_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_5c36008aaeb7_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5c36008aaeb7_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831be8c3376d6f
原文
第二条　本办法适用于本省行政区域内预防、处置家庭暴力及其相关活动。
地域和事项 · 「本办法适用于本省行政区域内预防、处置家庭暴力及其相关活动。」
-/
def domain_d3fa09ece13e_2 : Domain := ⟨"安徽省", "", "预防、处置家庭暴力及其相关活动", false⟩
def check_d3fa09ece13e_2 := route domain_d3fa09ece13e_2
theorem rule_d3fa09ece13e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d3fa09ece13e_2 p c fact other = .included ↔ territory domain_d3fa09ece13e_2 p c ∧
    fact domain_d3fa09ece13e_2.subject = .yes ∧ (domain_d3fa09ece13e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d3fa09ece13e_2 p c fact other
example : check_d3fa09ece13e_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_d3fa09ece13e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d3fa09ece13e_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831be8c3376d6f
原文
第二十条　家庭暴力情节较轻，依法不给予治安管理处罚的，由公安机关对加害人给予批评教育或者出具告诫书。具有下列情形之一的，应当出具告诫书：
（一）未能取得受害人谅解的；
（二）对未成年人、老年人、残疾人、孕期和哺乳期的妇女、重病患者实施家庭暴力的；
（三）因实施家庭暴力曾被公安机关给予批评教育的；
（四）其他依法应当出具告诫书的情形。
公安机关应当在受理报案后七十二小时内出具告诫书；事实清楚且加害人拒不接受批评教育的，应当当场出具。
列举情形之一 · 「具有下列情形之一的，应当出具告诫书：」
-/
def check_d3fa09ece13e_20 := review .alternative 4
theorem rule_d3fa09ece13e_20 (xs : List Item) :
    check_d3fa09ece13e_20 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_d3fa09ece13e_20 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_d3fa09ece13e_20 (List.replicate 4 .no) = .clear := by decide
example : check_d3fa09ece13e_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_d3fa09ece13e_20 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《安徽省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831be8c3376d6f
原文
第二十四条　临时庇护场所应当符合下列条件：
（一）有固定场所和必要的设施、经费、人员，能够稳定持续运营；
（二）有安全保障，能够防止加害人继续实施加害行为；
（三）与公安机关以及接受家庭暴力投诉的其他组织有畅通的合作与转介机制。
临时庇护场所的地址、联系方式等信息应当向社会公布。
分项义务 · 「临时庇护场所应当符合下列条件：」
-/
def check_d3fa09ece13e_24 := review .obligation 3
theorem rule_d3fa09ece13e_24 (xs : List Item) :
    check_d3fa09ece13e_24 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_d3fa09ece13e_24 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_d3fa09ece13e_24 (List.replicate 3 .yes) = .clear := by decide
example : check_d3fa09ece13e_24 (List.replicate 3 .unknown) = .pending := by decide
example : check_d3fa09ece13e_24 (List.replicate 2 .no) = .wrongCount := by decide

/- 《安徽省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831be8c3376d6f
原文
第二十五条　受害人有下列情形之一的，工会、共青团、妇联、残联、村民委员会、居民委员会等应当对其进行心理辅导：
（一）因家庭暴力造成严重侵害后果的；
（二）长期、多次遭受家庭暴力的；
（三）受害人为未成年人、老年人、残疾人、孕期和哺乳期妇女、重病患者的。
对实施家庭暴力的加害人，应当进行家庭美德和法治教育，必要时进行心理辅导。
未直接遭受家庭暴力的未成年人、老年人、残疾人、孕期和哺乳期妇女、重病患者，因目睹家庭暴力造成精神伤害的，也应当对其进行心理辅导。
列举情形之一 · 「受害人有下列情形之一的，工会、共青团、妇联、残联、村民委员会、居民委员会等应当对其进行心理辅导：」
-/
def check_d3fa09ece13e_25 := review .alternative 3
theorem rule_d3fa09ece13e_25 (xs : List Item) :
    check_d3fa09ece13e_25 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_d3fa09ece13e_25 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_d3fa09ece13e_25 (List.replicate 3 .no) = .clear := by decide
example : check_d3fa09ece13e_25 (List.replicate 3 .unknown) = .pending := by decide
example : check_d3fa09ece13e_25 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文
第二条　本办法适用于本省行政区域内土地的保护、开发、利用及其监督管理活动。
地域和事项 · 「本办法适用于本省行政区域内土地的保护、开发、利用及其监督管理活动。」
-/
def domain_9f8569187095_2 : Domain := ⟨"安徽省", "", "土地的保护、开发、利用及其监督管理活动", false⟩
def check_9f8569187095_2 := route domain_9f8569187095_2
theorem rule_9f8569187095_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9f8569187095_2 p c fact other = .included ↔ territory domain_9f8569187095_2 p c ∧
    fact domain_9f8569187095_2.subject = .yes ∧ (domain_9f8569187095_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9f8569187095_2 p c fact other
example : check_9f8569187095_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_9f8569187095_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9f8569187095_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fdc30f622b
原文
第二条　本办法适用于本省行政区域内的土壤污染防治以及相关活动。
地域和事项 · 「本办法适用于本省行政区域内的土壤污染防治以及相关活动。」
-/
def domain_f81f171ae96c_2 : Domain := ⟨"安徽省", "", "的土壤污染防治以及相关活动", false⟩
def check_f81f171ae96c_2 := route domain_f81f171ae96c_2
theorem rule_f81f171ae96c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f81f171ae96c_2 p c fact other = .included ↔ territory domain_f81f171ae96c_2 p c ∧
    fact domain_f81f171ae96c_2.subject = .yes ∧ (domain_f81f171ae96c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f81f171ae96c_2 p c fact other
example : check_f81f171ae96c_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_f81f171ae96c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f81f171ae96c_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fdc30f622b
原文
第十五条　土壤污染重点监管单位应当履行下列义务：
（一）严格控制有毒有害物质排放，并按年度向设区的市人民政府生态环境主管部门报告排放情况；
（二）建立土壤污染隐患排查制度，保证持续有效防止有毒有害物质渗漏、流失、扬散；
（三）按照监测规范要求，制定、实施自行监测方案，并将监测数据报设区的市人民政府生态环境主管部门。
前款规定的义务应当在排污许可证中载明。
土壤污染重点监管单位对监测数据的真实性、完整性、准确性负责。生态环境主管部门发现土壤污染重点监管单位监测数据异常的，应当及时进行调查。省、设区的市人民政府生态环境主管部门应当定期对土壤污染重点监管单位周边土壤和地下水进行监测。
分项义务 · 「土壤污染重点监管单位应当履行下列义务：」
-/
def check_f81f171ae96c_15 := review .obligation 3
theorem rule_f81f171ae96c_15 (xs : List Item) :
    check_f81f171ae96c_15 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_f81f171ae96c_15 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_f81f171ae96c_15 (List.replicate 3 .yes) = .clear := by decide
example : check_f81f171ae96c_15 (List.replicate 3 .unknown) = .pending := by decide
example : check_f81f171ae96c_15 (List.replicate 2 .no) = .wrongCount := by decide

/- 《安徽省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fdc30f622b
原文
第三十一条　对安全利用类农用地地块，应当制定并实施安全利用方案，方案应当包括下列内容：
（一）农艺调控、替代种植、轮作、间作；
（二）按照规定开展土壤和农产品协同监测与评价；
（三）调整优化相关农业投入品的使用；
（四）阻断或者减少相关污染物和其他有毒有害物质进入农作物可食部分；
（五）加强对农业生产者、经营者的技术指导和培训；
（六）其他风险管控措施。
分项义务 · 「对安全利用类农用地地块，应当制定并实施安全利用方案，方案应当包括下列内容：」
-/
def check_f81f171ae96c_31 := review .obligation 6
theorem rule_f81f171ae96c_31 (xs : List Item) :
    check_f81f171ae96c_31 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f81f171ae96c_31 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f81f171ae96c_31 (List.replicate 6 .yes) = .clear := by decide
example : check_f81f171ae96c_31 (List.replicate 6 .unknown) = .pending := by decide
example : check_f81f171ae96c_31 (List.replicate 5 .no) = .wrongCount := by decide

/- 《安徽省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fdc30f622b
原文
第三十六条　建设用地有下列情形之一的，土地使用权人应当按照规定开展土壤污染状况调查：
（一）土壤污染状况普查、详查、监测和现场检查表明有土壤污染风险；
（二）用途拟变更为住宅或者学校、养老、医疗等公共管理与公共服务用地；
（三）土壤污染重点监管单位生产经营用地的用途变更或者其土地使用权拟收回、转让。
建设用地涉及拆除活动的，土壤污染状况调查原则上应在拆除活动之后进行；确需保留设施和设备、建筑物和构筑物的，土地使用权人应当向设区的市人民政府生态环境主管部门报告。
土壤污染状况调查报告应当报设区的市人民政府生态环境主管部门，由设区的市人民政府生态环境主管部门会同自然资源部门组织评审。
列举情形之一 · 「建设用地有下列情形之一的，土地使用权人应当按照规定开展土壤污染状况调查：」
-/
def check_f81f171ae96c_36 := review .alternative 3
theorem rule_f81f171ae96c_36 (xs : List Item) :
    check_f81f171ae96c_36 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_f81f171ae96c_36 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_f81f171ae96c_36 (List.replicate 3 .no) = .clear := by decide
example : check_f81f171ae96c_36 (List.replicate 3 .unknown) = .pending := by decide
example : check_f81f171ae96c_36 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《安徽省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fdc30f622b
原文
第四十二条　有下列情形之一的，省人民政府以及有关部门应当按照规定约谈下一级人民政府以及有关部门主要负责人，要求其采取措施限期整改：
（一）土壤及地下水环境质量恶化；
（二）存在违法开发建设，造成严重社会影响和经济损失；
（三）未按照法定程序开展土壤污染状况调查、风险评估、风险管控、修复、效果评估、后期管理等活动，造成不良影响；
（四）其他土壤污染问题突出、防治工作不力、公众反映强烈，依法应当约谈的情形。
约谈整改情况应当向社会公开。
列举情形之一 · 「有下列情形之一的，省人民政府以及有关部门应当按照规定约谈下一级人民政府以及有关部门主要负责人，要求其采取措施限期整改：」
-/
def check_f81f171ae96c_42 := review .alternative 4
theorem rule_f81f171ae96c_42 (xs : List Item) :
    check_f81f171ae96c_42 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_f81f171ae96c_42 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_f81f171ae96c_42 (List.replicate 4 .no) = .clear := by decide
example : check_f81f171ae96c_42 (List.replicate 4 .unknown) = .pending := by decide
example : check_f81f171ae96c_42 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《安徽省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127caf9c00b59
原文
第二条　本办法适用于本省行政区域内促进就业的服务、管理和相关活动。
地域和事项 · 「本办法适用于本省行政区域内促进就业的服务、管理和相关活动。」
-/
def domain_f70dffa541a2_2 : Domain := ⟨"安徽省", "", "促进就业的服务、管理和相关活动", false⟩
def check_f70dffa541a2_2 := route domain_f70dffa541a2_2
theorem rule_f70dffa541a2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f70dffa541a2_2 p c fact other = .included ↔ territory domain_f70dffa541a2_2 p c ∧
    fact domain_f70dffa541a2_2.subject = .yes ∧ (domain_f70dffa541a2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f70dffa541a2_2 p c fact other
example : check_f70dffa541a2_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_f70dffa541a2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f70dffa541a2_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bab75060289
原文
第九条　慈善组织开展公开募捐，应当遵守下列规定：
（一）制定募捐方案，并在开展募捐活动十日前报慈善组织登记的民政部门备案；
（二）按照章程载明的宗旨和业务范围，确定募捐目的和募得款物使用计划；
（三）履行必要的决策程序；
（四）使用本组织账户；
（五）建立公开募捐信息档案，妥善保管、方便查阅；
（六）法律、法规的其他相关规定。
分项义务 · 「慈善组织开展公开募捐，应当遵守下列规定：」
-/
def check_60c3ae8f77e9_9 := review .obligation 6
theorem rule_60c3ae8f77e9_9 (xs : List Item) :
    check_60c3ae8f77e9_9 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_60c3ae8f77e9_9 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_60c3ae8f77e9_9 (List.replicate 6 .yes) = .clear := by decide
example : check_60c3ae8f77e9_9 (List.replicate 6 .unknown) = .pending := by decide
example : check_60c3ae8f77e9_9 (List.replicate 5 .no) = .wrongCount := by decide

/- 《安徽省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4d0f205a7
原文
第二条　在本省行政区域内进行招标投标活动，适用本办法。
地域和事项 · 「在本省行政区域内进行招标投标活动，适用本办法。」
-/
def domain_a387c888d0f2_2 : Domain := ⟨"安徽省", "", "进行招标投标活动", false⟩
def check_a387c888d0f2_2 := route domain_a387c888d0f2_2
theorem rule_a387c888d0f2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a387c888d0f2_2 p c fact other = .included ↔ territory domain_a387c888d0f2_2 p c ∧
    fact domain_a387c888d0f2_2.subject = .yes ∧ (domain_a387c888d0f2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a387c888d0f2_2 p c fact other
example : check_a387c888d0f2_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_a387c888d0f2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a387c888d0f2_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284319cb0292
原文
第三十条　教师具有下列情形之一的，由所在学校、其他教育机构或者教育行政部门分别给予批评教育、行政处分、解聘或辞退：
（一）工作敷衍塞责，不完成教育教学任务，给教育教学工作造成损失的；
（二）体罚、侮辱学生，剥夺学生学习权利的；
（三）违反社会公德、职业道德，有损教师形象的；
（四）在国家教育考试工作中，玩忽职守、徇私舞弊的；
（五）年度考核连续两年不称职的；
（六）连续旷工影响正常教育教学工作的；
（七）其它不履行法定的教师义务的。
教师有前款第二项所列情形，造成损害的，责令其赔偿损失；教师有前款第二项、第四项所列情形之一，情节严重，构成犯罪的，依法追究刑事责任。
列举情形之一 · 「教师具有下列情形之一的，由所在学校、其他教育机构或者教育行政部门分别给予批评教育、行政处分、解聘或辞退：」
-/
def check_1c27c6e89571_30 := review .alternative 7
theorem rule_1c27c6e89571_30 (xs : List Item) :
    check_1c27c6e89571_30 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_1c27c6e89571_30 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_1c27c6e89571_30 (List.replicate 7 .no) = .clear := by decide
example : check_1c27c6e89571_30 (List.replicate 7 .unknown) = .pending := by decide
example : check_1c27c6e89571_30 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《安徽省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0d55cf81ef5
原文
第二条　本办法适用于本省行政区域内从事档案收集、整理、保护、利用、信息化建设及其监督管理活动。
地域和事项 · 「本办法适用于本省行政区域内从事档案收集、整理、保护、利用、信息化建设及其监督管理活动。」
-/
def domain_2e0a6486a30a_2 : Domain := ⟨"安徽省", "", "从事档案收集、整理、保护、利用、信息化建设及其监督管理活动", false⟩
def check_2e0a6486a30a_2 := route domain_2e0a6486a30a_2
theorem rule_2e0a6486a30a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2e0a6486a30a_2 p c fact other = .included ↔ territory domain_2e0a6486a30a_2 p c ∧
    fact domain_2e0a6486a30a_2.subject = .yes ∧ (domain_2e0a6486a30a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2e0a6486a30a_2 p c fact other
example : check_2e0a6486a30a_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_2e0a6486a30a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2e0a6486a30a_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcebfb4a326b
原文
第二十二条　县级以上人民政府卫生健康主管部门履行下列职责：
（一）制定并组织实施本行政区域母婴保健工作发展规划和计划；
（二）对《母婴保健法》和本办法的执行情况进行监督检查；
（三）对提供母婴保健技术服务的医疗保健机构和人员进行监督管理；
（四）组织开展母婴保健的科学研究，推广科技成果，宣传普及婚前医学检查、产前诊断等母婴保健科学知识；
（五）法律法规规定的其他职责。
分项义务 · 「县级以上人民政府卫生健康主管部门履行下列职责：」
-/
def check_69b69d4a2061_22 := review .obligation 5
theorem rule_69b69d4a2061_22 (xs : List Item) :
    check_69b69d4a2061_22 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_69b69d4a2061_22 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_69b69d4a2061_22 (List.replicate 5 .yes) = .clear := by decide
example : check_69b69d4a2061_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_69b69d4a2061_22 (List.replicate 4 .no) = .wrongCount := by decide

/- 《安徽省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fadfdf732a
原文
第二条　本办法适用于本省行政区域内的水土保持活动。
本办法所称水土保持，是指对自然因素和人为活动造成水土流失所采取的预防和治理措施。
地域和事项 · 「本办法适用于本省行政区域内的水土保持活动。」
-/
def domain_7613982e552a_2 : Domain := ⟨"安徽省", "", "的水土保持活动", false⟩
def check_7613982e552a_2 := route domain_7613982e552a_2
theorem rule_7613982e552a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7613982e552a_2 p c fact other = .included ↔ territory domain_7613982e552a_2 p c ∧
    fact domain_7613982e552a_2.subject = .yes ∧ (domain_7613982e552a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7613982e552a_2 p c fact other
example : check_7613982e552a_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_7613982e552a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7613982e552a_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec050cd807735
原文
第二条　本办法适用于本省行政区域内烟草种植和烟草专卖品的生产、运输、储存、销售、进出口等烟草专卖活动。
地域和事项 · 「本办法适用于本省行政区域内烟草种植和烟草专卖品的生产、运输、储存、销售、进出口等烟草专卖活动。」
-/
def domain_88171c16cdfe_2 : Domain := ⟨"安徽省", "", "烟草种植和烟草专卖品的生产、运输、储存、销售、进出口等烟草专卖活动", false⟩
def check_88171c16cdfe_2 := route domain_88171c16cdfe_2
theorem rule_88171c16cdfe_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_88171c16cdfe_2 p c fact other = .included ↔ territory domain_88171c16cdfe_2 p c ∧
    fact domain_88171c16cdfe_2.subject = .yes ∧ (domain_88171c16cdfe_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_88171c16cdfe_2 p c fact other
example : check_88171c16cdfe_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_88171c16cdfe_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_88171c16cdfe_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省实施《中华人民共和国环境影响评价法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b17bd22f1a1b
原文
第二条　本办法适用于本省行政区域内规划和建设项目环境影响评价及其监督管理活动。
地域和事项 · 「本办法适用于本省行政区域内规划和建设项目环境影响评价及其监督管理活动。」
-/
def domain_ae52862f7280_2 : Domain := ⟨"安徽省", "", "规划和建设项目环境影响评价及其监督管理活动", false⟩
def check_ae52862f7280_2 := route domain_ae52862f7280_2
theorem rule_ae52862f7280_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ae52862f7280_2 p c fact other = .included ↔ territory domain_ae52862f7280_2 p c ∧
    fact domain_ae52862f7280_2.subject = .yes ∧ (domain_ae52862f7280_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ae52862f7280_2 p c fact other
example : check_ae52862f7280_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_ae52862f7280_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ae52862f7280_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文
第二条　本办法适用于本省行政区域内电力规划与建设、生产与运行、供应与使用以及相关监督管理活动。
地域和事项 · 「本办法适用于本省行政区域内电力规划与建设、生产与运行、供应与使用以及相关监督管理活动。」
-/
def domain_b06286f3bb1d_2 : Domain := ⟨"安徽省", "", "电力规划与建设、生产与运行、供应与使用以及相关监督管理活动", false⟩
def check_b06286f3bb1d_2 := route domain_b06286f3bb1d_2
theorem rule_b06286f3bb1d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b06286f3bb1d_2 p c fact other = .included ↔ territory domain_b06286f3bb1d_2 p c ∧
    fact domain_b06286f3bb1d_2.subject = .yes ∧ (domain_b06286f3bb1d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b06286f3bb1d_2 p c fact other
example : check_b06286f3bb1d_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_b06286f3bb1d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b06286f3bb1d_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文
第四十五条　供电企业不得实施下列行为：
（一）没有法律、行政法规依据，拒绝向用户供电；
（二）没有法律、行政法规依据，在发电、供电系统正常的情况下中断向用户供电；
（三）未按照国家规定的电能质量标准和约定安全供电；
（四）未按照国家和省核准电价、用电计量装置的记录计收电费；
（五）对用户受电工程指定设计单位、施工单位和设备材料供应单位；
（六）对用户投诉、业务咨询不及时处理。
供用电合同另有约定的，从其约定。
分项禁止 · 「供电企业不得实施下列行为：」
-/
def check_b06286f3bb1d_45 := review .prohibition 6
theorem rule_b06286f3bb1d_45 (xs : List Item) :
    check_b06286f3bb1d_45 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_b06286f3bb1d_45 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_b06286f3bb1d_45 (List.replicate 6 .no) = .clear := by decide
example : check_b06286f3bb1d_45 (List.replicate 6 .unknown) = .pending := by decide
example : check_b06286f3bb1d_45 (List.replicate 5 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
