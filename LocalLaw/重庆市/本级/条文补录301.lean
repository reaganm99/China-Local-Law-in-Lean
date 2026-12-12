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

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文
第七条　中国（重庆）自由贸易试验区工作领导小组（以下简称领导小组）负责组织领导自贸试验区全面建设，统筹协调自贸试验区重大事项。
市商务主管部门承担领导小组日常工作，履行下列职责：
（一）组织实施总体方案，拟定自贸试验区发展规划，推动制定相关政策措施，并指导自贸试验区各片区贯彻执行；
（二）协调研究和解决自贸试验区改革创新中的难点和问题；
（三）发布自贸试验区相关公共信息，开展对外宣传、联络和交流；
（四）通过运行评估、督促检查、目标考核等方式，统筹推进自贸试验区改革试点任务的实施、改革创新经验和成果的复制推广；
（五）完成领导小组交办的其他事务。
分项义务 · 「市商务主管部门承担领导小组日常工作，履行下列职责：」
-/
def check_13bb0ee18277_7 := review .obligation 5
theorem rule_13bb0ee18277_7 (xs : List Item) :
    check_13bb0ee18277_7 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_13bb0ee18277_7 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_13bb0ee18277_7 (List.replicate 5 .yes) = .clear := by decide
example : check_13bb0ee18277_7 (List.replicate 5 .unknown) = .pending := by decide
example : check_13bb0ee18277_7 (List.replicate 4 .no) = .wrongCount := by decide

/- 《重庆市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d986877e5f66
原文
第二条　本市行政区域内专利的促进、保护、管理和服务等活动，适用本条例。
地域和事项 · 「本市行政区域内专利的促进、保护、管理和服务等活动，适用本条例。」
-/
def domain_c490ba76abd3_2 : Domain := ⟨"重庆市", "", "专利的促进、保护、管理和服务等活动", false⟩
def check_c490ba76abd3_2 := route domain_c490ba76abd3_2
theorem rule_c490ba76abd3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c490ba76abd3_2 p c fact other = .included ↔ territory domain_c490ba76abd3_2 p c ∧
    fact domain_c490ba76abd3_2.subject = .yes ∧ (domain_c490ba76abd3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c490ba76abd3_2 p c fact other
example : check_c490ba76abd3_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_c490ba76abd3_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c490ba76abd3_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文
第二条　本市行政区域内从事中医药医疗、预防、保健、康复、教育、科研、产业、文化、对外交流以及相关监督管理等活动，适用本条例。
地域和事项 · 「本市行政区域内从事中医药医疗、预防、保健、康复、教育、科研、产业、文化、对外交流以及相关监督管理等活动，适用本条例。」
-/
def domain_d630eb2dfddc_2 : Domain := ⟨"重庆市", "", "从事中医药医疗、预防、保健、康复、教育、科研、产业、文化、对外交流以及相关监督管理等活动", false⟩
def check_d630eb2dfddc_2 := route domain_d630eb2dfddc_2
theorem rule_d630eb2dfddc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d630eb2dfddc_2 p c fact other = .included ↔ territory domain_d630eb2dfddc_2 p c ∧
    fact domain_d630eb2dfddc_2.subject = .yes ∧ (domain_d630eb2dfddc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d630eb2dfddc_2 p c fact other
example : check_d630eb2dfddc_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_d630eb2dfddc_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d630eb2dfddc_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文
第十条　生产者应当对其生产的产品质量负责。
产品质量应当符合下列要求：
（一）不存在危及人身、财产安全的不合理的危险，有保障人体健康和人身、财产安全的国家标准、行业标准或者地方标准的，应当符合该标准；
（二）具备产品应当具备的使用性能，但是，对产品存在使用性能的瑕疵明示的除外；
（三）符合在产品或者其包装上注明采用的产品标准，符合以产品说明、实物样品等方式表明的质量状况。
生产者、销售者和服务业经营者提供的赠品、奖品，应当符合前款规定。
分项义务 · 「产品质量应当符合下列要求：」
-/
def check_0dd2d8b7571c_10 := review .obligation 3
theorem rule_0dd2d8b7571c_10 (xs : List Item) :
    check_0dd2d8b7571c_10 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_0dd2d8b7571c_10 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_0dd2d8b7571c_10 (List.replicate 3 .yes) = .clear := by decide
example : check_0dd2d8b7571c_10 (List.replicate 3 .unknown) = .pending := by decide
example : check_0dd2d8b7571c_10 (List.replicate 2 .no) = .wrongCount := by decide

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文
第三十二条　产品质量检验机构开展产品质量检验，应当遵循独立公正、科学客观、诚实守信的原则，并对其出具的检验结果负责。
产品质量检验机构及其抽样人员、检验人员开展产品质量检验应当遵守下列规定：
（一）不得超资质范围开展检验工作；
（二）不得出具虚假检验结果；
（三）不得转包检验项目；
（四）不得违反规定或者约定，擅自处理或者不及时退还抽取的样品；
（五）不得收受被检查人的请客、送礼或者其他利益。
分项义务 · 「产品质量检验机构及其抽样人员、检验人员开展产品质量检验应当遵守下列规定：」
-/
def check_0dd2d8b7571c_32 := review .obligation 5
theorem rule_0dd2d8b7571c_32 (xs : List Item) :
    check_0dd2d8b7571c_32 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_0dd2d8b7571c_32 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_0dd2d8b7571c_32 (List.replicate 5 .yes) = .clear := by decide
example : check_0dd2d8b7571c_32 (List.replicate 5 .unknown) = .pending := by decide
example : check_0dd2d8b7571c_32 (List.replicate 4 .no) = .wrongCount := by decide

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文
第三十七条　按照规定查封、扣押的产品在查封、扣押期内有下列情形之一的，实施查封、扣押的部门可以先行处理：
（一）易腐烂、变质的；
（二）已经或者即将超过保质（保存）期和安全使用期，或者失效日期的；
（三）有毒、有害、易燃、易爆或者可能危害公共安全的。
查封、扣押期满后无人认领的，查封、扣押部门应当按照相关规定处理。
列举情形之一 · 「按照规定查封、扣押的产品在查封、扣押期内有下列情形之一的，实施查封、扣押的部门可以先行处理：」
-/
def check_0dd2d8b7571c_37 := review .alternative 3
theorem rule_0dd2d8b7571c_37 (xs : List Item) :
    check_0dd2d8b7571c_37 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_0dd2d8b7571c_37 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_0dd2d8b7571c_37 (List.replicate 3 .no) = .clear := by decide
example : check_0dd2d8b7571c_37 (List.replicate 3 .unknown) = .pending := by decide
example : check_0dd2d8b7571c_37 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《重庆市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de10e7acd2b0a
原文
第二条　本条例适用于本市行政区域内的国家机关、社会团体、企业事业单位和其他组织（以下简称单位）以及户籍地或者居住地在本市的公民。
地域和事项 · 「本条例适用于本市行政区域内的国家机关、社会团体、企业事业单位和其他组织（以下简称单位）以及户籍地或者居住地在本市的公民。」
-/
def domain_300e74380f35_2 : Domain := ⟨"重庆市", "", "的国家机关、社会团体、企业事业单位和其他组织（以下简称单位）以及户籍地或者居住地在本市的公民", false⟩
def check_300e74380f35_2 := route domain_300e74380f35_2
theorem rule_300e74380f35_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_300e74380f35_2 p c fact other = .included ↔ territory domain_300e74380f35_2 p c ∧
    fact domain_300e74380f35_2.subject = .yes ∧ (domain_300e74380f35_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_300e74380f35_2 p c fact other
example : check_300e74380f35_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_300e74380f35_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_300e74380f35_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280115c24284
原文
第十六条　人民调解员调解纠纷，应当尊重事实，尊重当事人意愿，办事公道，作风正派，不得有下列行为：
（一）徇私舞弊，收取和索要当事人财物；
（二）偏袒一方，压制、打击、报复当事人；
（三）侮辱、处罚纠纷当事人；
（四）泄露当事人隐私或者商业秘密；
（五）其他违反调解职责的行为。
人民调解员在人民调解工作中违反前款规定的，由原选举单位撤换或由原聘任单位解聘。构成犯罪的，依法追究刑事责任。
分项禁止 · 「人民调解员调解纠纷，应当尊重事实，尊重当事人意愿，办事公道，作风正派，不得有下列行为：」
-/
def check_d7c2c61d3d90_16 := review .prohibition 5
theorem rule_d7c2c61d3d90_16 (xs : List Item) :
    check_d7c2c61d3d90_16 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_d7c2c61d3d90_16 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_d7c2c61d3d90_16 (List.replicate 5 .no) = .clear := by decide
example : check_d7c2c61d3d90_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_d7c2c61d3d90_16 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文
第二十八条　商业银行等金融机构应当按照国家规定规范收费行为，向社会公开开设企业账户的服务标准、资费标准和办理时限，不得向市场主体违规收取服务费用，不得转嫁依法依规应当由金融机构承担的费用。
商业银行等金融机构应当按照向社会公开的服务标准、资费标准和办理时限开展融资服务，并接受社会监督，不得实施下列行为：
（一）在授信中对民营企业、中小企业、科技型企业设置歧视性规定；
（二）在授信中强制搭售保险、理财等产品；
（三）强制约定将企业的部分贷款转为存款；
（四）以存款作为审批和发放贷款的前提条件；
（五）设置其他不合理的限制条件。
分项禁止 · 「商业银行等金融机构应当按照向社会公开的服务标准、资费标准和办理时限开展融资服务，并接受社会监督，不得实施下列行为：」
-/
def check_f5a18c8da102_28 := review .prohibition 5
theorem rule_f5a18c8da102_28 (xs : List Item) :
    check_f5a18c8da102_28 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_f5a18c8da102_28 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_f5a18c8da102_28 (List.replicate 5 .no) = .clear := by decide
example : check_f5a18c8da102_28 (List.replicate 5 .unknown) = .pending := by decide
example : check_f5a18c8da102_28 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文
第十二条　任何单位或个人不得实施下列危害电力建设的行为：
（一）非法侵占电力建设用地或已纳入电网专项规划用地；
（二）涂改、移动、拆除、毁损电力建设测量标桩或其他标识；
（三）破坏、封堵电力建设施工道路或进出工作场所道路，截断施工水源、电源或通讯网络等；
（四）破坏在建电力设施；
（五）其他非法阻碍电力建设的行为。
分项禁止 · 「任何单位或个人不得实施下列危害电力建设的行为：」
-/
def check_9b38fdc929af_12 := review .prohibition 5
theorem rule_9b38fdc929af_12 (xs : List Item) :
    check_9b38fdc929af_12 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_9b38fdc929af_12 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_9b38fdc929af_12 (List.replicate 5 .no) = .clear := by decide
example : check_9b38fdc929af_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_9b38fdc929af_12 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《重庆市供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019399a4f2d92736
原文
第二条　本市行政区域内的供销合作社所从事的经营与管理等活动，适用本条例。
本条例所称供销合作社，是指为农业、农村和农民提供服务的综合性合作经济组织，包括市、区县（自治县）供销合作社和基层供销合作社。
地域和事项 · 「本市行政区域内的供销合作社所从事的经营与管理等活动，适用本条例。」
-/
def domain_b6d4c568f101_2 : Domain := ⟨"重庆市", "", "的供销合作社所从事的经营与管理等活动", false⟩
def check_b6d4c568f101_2 := route domain_b6d4c568f101_2
theorem rule_b6d4c568f101_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b6d4c568f101_2 p c fact other = .included ↔ territory domain_b6d4c568f101_2 p c ∧
    fact domain_b6d4c568f101_2.subject = .yes ∧ (domain_b6d4c568f101_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b6d4c568f101_2 p c fact other
example : check_b6d4c568f101_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_b6d4c568f101_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b6d4c568f101_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市促进开放条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee
原文
第二条　本市行政区域内促进开放的活动，适用本条例。
地域和事项 · 「本市行政区域内促进开放的活动，适用本条例。」
-/
def domain_6021afe05ab6_2 : Domain := ⟨"重庆市", "", "促进开放的活动", false⟩
def check_6021afe05ab6_2 := route domain_6021afe05ab6_2
theorem rule_6021afe05ab6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6021afe05ab6_2 p c fact other = .included ↔ territory domain_6021afe05ab6_2 p c ∧
    fact domain_6021afe05ab6_2.subject = .yes ∧ (domain_6021afe05ab6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6021afe05ab6_2 p c fact other
example : check_6021afe05ab6_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_6021afe05ab6_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6021afe05ab6_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280858f74a4d
原文
第二条　在本市行政区域内实施和管理科技成果转化的单位和个人，适用本条例。
地域和事项 · 「在本市行政区域内实施和管理科技成果转化的单位和个人，适用本条例。」
-/
def domain_a891e7501187_2 : Domain := ⟨"重庆市", "", "实施和管理科技成果转化的单位和个人", false⟩
def check_a891e7501187_2 := route domain_a891e7501187_2
theorem rule_a891e7501187_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a891e7501187_2 p c fact other = .included ↔ territory domain_a891e7501187_2 p c ∧
    fact domain_a891e7501187_2.subject = .yes ∧ (domain_a891e7501187_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a891e7501187_2 p c fact other
example : check_a891e7501187_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_a891e7501187_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a891e7501187_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文
第十六条　信访人应当履行下列义务：
（一）遵守法律、法规、社会公共秩序和信访秩序，尊重社会公德，诚实守信，不得损害国家、社会、集体利益和其他公民的合法权利；
（二）提出的信访事项客观真实，对其所提供材料内容的真实性负责，不得歪曲捏造事实，不得诬告陷害他人；
（三）依照法律、法规规定的程序和方式向有权处理机关提出信访事项；
（四）配合国家机关依法进行调查、核实和处理；
（五）服从国家机关依照法律、法规、规章和政策对信访事项作出的终结处理决定；
（六）法律、法规规定的其他义务。
分项义务 · 「信访人应当履行下列义务：」
-/
def check_1c2cf33144fc_16 := review .obligation 6
theorem rule_1c2cf33144fc_16 (xs : List Item) :
    check_1c2cf33144fc_16 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_1c2cf33144fc_16 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_1c2cf33144fc_16 (List.replicate 6 .yes) = .clear := by decide
example : check_1c2cf33144fc_16 (List.replicate 6 .unknown) = .pending := by decide
example : check_1c2cf33144fc_16 (List.replicate 5 .no) = .wrongCount := by decide

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文
第十八条　信访工作机构履行下列职责：
（一）受理、交办、转送信访人提出的信访事项；
（二）承办上级和本级国家机关交办的信访事项；
（三）提供与信访人提出的信访事项有关的咨询服务；
（四）指导、督促、检查本级和下级国家机关信访工作，总结交流信访工作经验；
（五）督查、督办信访事项办理意见的落实，提出改进工作或者责任追究的建议；
（六）定期研究分析信访情况，组织开展调查研究，提出完善地方性法规、规章、政策或者工作制度的建议；
（七）协调处理跨地区、跨部门的疑难复杂信访事项，协调处置重大集体上访；
（八）指导开展社会稳定风险评估；
（九）指导村（居）民委员会、社会组织化解信访矛盾；
（十）宣传有关法律、法规、规章、政策，引导、教育信访人依法信访；
（十一）其他依法应当履行的职责。
分项义务 · 「信访工作机构履行下列职责：」
-/
def check_1c2cf33144fc_18 := review .obligation 11
theorem rule_1c2cf33144fc_18 (xs : List Item) :
    check_1c2cf33144fc_18 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_1c2cf33144fc_18 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_1c2cf33144fc_18 (List.replicate 11 .yes) = .clear := by decide
example : check_1c2cf33144fc_18 (List.replicate 11 .unknown) = .pending := by decide
example : check_1c2cf33144fc_18 (List.replicate 10 .no) = .wrongCount := by decide

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文
第三十三条　行政机关对投诉请求出具的信访事项处理意见，应当包括下列内容：
（一）信访人的基本情况；
（二）提出的信访事项；
（三）对基本事实的认定；
（四）依据的法律、法规、规章及其他有关政策；
（五）对信访事项的处理意见；
（六）不服处理意见的救济途径和时限等。
分项义务 · 「行政机关对投诉请求出具的信访事项处理意见，应当包括下列内容：」
-/
def check_1c2cf33144fc_33 := review .obligation 6
theorem rule_1c2cf33144fc_33 (xs : List Item) :
    check_1c2cf33144fc_33 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_1c2cf33144fc_33 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_1c2cf33144fc_33 (List.replicate 6 .yes) = .clear := by decide
example : check_1c2cf33144fc_33 (List.replicate 6 .unknown) = .pending := by decide
example : check_1c2cf33144fc_33 (List.replicate 5 .no) = .wrongCount := by decide

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文
第十二条　新建、改建、扩建公共停车场、专用停车场应当遵守下列规定：
（一）按照规范设置停车场标志牌、交通标志、弯道安全照视镜、车轮定位器等交通安全管理设施，划定交通标线、泊位标线，并对泊位实施编号管理；
（二）停车场出入口直接与市政道路连接的，未经批准不得在道路红线内设置道闸；
（三）进行地面硬化和防滑处理，保持地面坚实、平整；
（四）设置视频监控、出入口控制、车牌识别等安全技术防范系统，并保障其正常运行；
（五）按照相关标准配置必要的通风、照明、排水、通讯、防尘降噪等设施，并保障其正常运行；
（六）按照有关规定和安全技术标准配建、加装电动汽车充电和接入设施，预留建设安装条件；
（七）符合建设工程消防技术标准要求，按照规定配置消防设施、设备；
（八）按照无障碍设施工程建设标准，设置无障碍停车位；
（九）符合法律、法规和相关技术标准、规范规定的其他条件。
本条例施行前建设完成的停车场不符合前款规定，存在安全隐患的，应当及时整改。
分项义务 · 「新建、改建、扩建公共停车场、专用停车场应当遵守下列规定：」
-/
def check_6771ebc2688f_12 := review .obligation 9
theorem rule_6771ebc2688f_12 (xs : List Item) :
    check_6771ebc2688f_12 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_6771ebc2688f_12 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_6771ebc2688f_12 (List.replicate 9 .yes) = .clear := by decide
example : check_6771ebc2688f_12 (List.replicate 9 .unknown) = .pending := by decide
example : check_6771ebc2688f_12 (List.replicate 8 .no) = .wrongCount := by decide

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文
第十八条　临时停车场向社会提供经营服务的，应当遵守下列规定：
（一）设置停车场标志牌、交通标志，划定交通标线、泊位标线；
（二）停车场出入口直接与市政道路连接的，未经批准不得在道路红线内设置道闸；
（三）进行地面硬化和防滑处理，保持地面坚实、平整；
（四）设置视频监控、出入口控制、车牌识别等安全技术防范系统，并保障其正常运行；
（五）需经人行道驶入停车的，按照规定标准对人行道实施硬化；
（六）符合法律、法规和相关技术标准规定的其他要求。
分项义务 · 「临时停车场向社会提供经营服务的，应当遵守下列规定：」
-/
def check_6771ebc2688f_18 := review .obligation 6
theorem rule_6771ebc2688f_18 (xs : List Item) :
    check_6771ebc2688f_18 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_6771ebc2688f_18 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_6771ebc2688f_18 (List.replicate 6 .yes) = .clear := by decide
example : check_6771ebc2688f_18 (List.replicate 6 .unknown) = .pending := by decide
example : check_6771ebc2688f_18 (List.replicate 5 .no) = .wrongCount := by decide

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文
第二十八条　停车人停车应当遵守下列规定：
（一）接受停车场工作人员的指挥调度，按照场内交通标志、标线以及车型有序停放机动车；
（二）不得损毁停车场设施、设备；
（三）不得非法占用无障碍停车泊位；
（四）不得超过规定时段在限时路内停车泊位停放机动车；
（五）不得占用、封闭、堵塞消防通道，不得在停车场出入口停放；
（六）不得擅自在人行道上停放和行驶机动车辆；
（七）法律、法规规定的其他情形。
分项义务 · 「停车人停车应当遵守下列规定：」
-/
def check_6771ebc2688f_28 := review .obligation 7
theorem rule_6771ebc2688f_28 (xs : List Item) :
    check_6771ebc2688f_28 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_6771ebc2688f_28 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_6771ebc2688f_28 (List.replicate 7 .yes) = .clear := by decide
example : check_6771ebc2688f_28 (List.replicate 7 .unknown) = .pending := by decide
example : check_6771ebc2688f_28 (List.replicate 6 .no) = .wrongCount := by decide

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文
第三十三条　公共停车场管理者应当遵守下列规定：
（一）制定并落实经营服务、车辆停放、安全保卫、环境卫生、消防、防汛等管理制度和突发事件应急预案；
（二）在停车场入口显著位置明示停车场名称、收费标准、泊位数量、运营时间、监督投诉电话和实时余位数量等信息；
（三）按照收费标准收取停车费，并根据停车人的要求出具税务发票或者财政票据；
（四）停车场安装使用的电子停车计时收费装置、贸易结算充电桩（机）应当依法检定合格；
（五）在按照标准设置的车位数量范围内接受车辆停放；
（六）按照规定妥善保管视频监控记录；
（七）加强充电设施日常检查，配备有充电设备的停车泊位应当设置标志、划定标线；
（八）法律、法规规定的其他事项。
分项义务 · 「公共停车场管理者应当遵守下列规定：」
-/
def check_6771ebc2688f_33 := review .obligation 8
theorem rule_6771ebc2688f_33 (xs : List Item) :
    check_6771ebc2688f_33 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_6771ebc2688f_33 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_6771ebc2688f_33 (List.replicate 8 .yes) = .clear := by decide
example : check_6771ebc2688f_33 (List.replicate 8 .unknown) = .pending := by decide
example : check_6771ebc2688f_33 (List.replicate 7 .no) = .wrongCount := by decide

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文
第四十一条　路内停车泊位管理者应当履行下列职责：
（一）设置路内停车泊位标志牌，公布管理单位信息、收费标准、泊位数量、停放时段、停放方向、停放车辆类型和监督投诉电话；
（二）制定路内停车泊位停车秩序巡查和监管制度，并加强巡检巡查；
（三）保持路内停车泊位设施正常运行，并妥善保管车辆出入登记、视频或者图片等记录；
（四）负责规划、调整以及撤销路内停车泊位标线的设置、清除以及维护工作。
分项义务 · 「路内停车泊位管理者应当履行下列职责：」
-/
def check_6771ebc2688f_41 := review .obligation 4
theorem rule_6771ebc2688f_41 (xs : List Item) :
    check_6771ebc2688f_41 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_6771ebc2688f_41 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_6771ebc2688f_41 (List.replicate 4 .yes) = .clear := by decide
example : check_6771ebc2688f_41 (List.replicate 4 .unknown) = .pending := by decide
example : check_6771ebc2688f_41 (List.replicate 3 .no) = .wrongCount := by decide

/- 《重庆市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c990bc963472
原文
第二条　本市行政区域内的全民健身活动、全民健身设施、全民健身保障及其相关的管理和服务，适用本条例。
地域和事项 · 「本市行政区域内的全民健身活动、全民健身设施、全民健身保障及其相关的管理和服务，适用本条例。」
-/
def domain_324ff434fc20_2 : Domain := ⟨"重庆市", "", "的全民健身活动、全民健身设施、全民健身保障及其相关的管理和服务", false⟩
def check_324ff434fc20_2 := route domain_324ff434fc20_2
theorem rule_324ff434fc20_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_324ff434fc20_2 p c fact other = .included ↔ territory domain_324ff434fc20_2 p c ∧
    fact domain_324ff434fc20_2.subject = .yes ∧ (domain_324ff434fc20_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_324ff434fc20_2 p c fact other
example : check_324ff434fc20_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_324ff434fc20_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_324ff434fc20_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c990bc963472
原文
第十五条　举办或者参加全民健身活动应当遵守法律法规的规定，遵守社会公德、公共秩序和全民健身设施管理责任单位的规章制度，不得有下列行为：
（一）损毁、破坏全民健身设施；
（二）从事封建迷信、色情、暴力、赌博等活动；
（三）违反噪声污染防治、道路交通安全等法律法规的规定，影响其他公民正常工作、学习、生活；
（四）法律法规禁止的其他行为。
举办或者参加全民健身活动不遵守全民健身设施管理责任单位规章制度的，管理责任单位可以拒绝其继续或者再次使用全民健身设施。
分项禁止 · 「举办或者参加全民健身活动应当遵守法律法规的规定，遵守社会公德、公共秩序和全民健身设施管理责任单位的规章制度，不得有下列行为：」
-/
def check_324ff434fc20_15 := review .prohibition 4
theorem rule_324ff434fc20_15 (xs : List Item) :
    check_324ff434fc20_15 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_324ff434fc20_15 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_324ff434fc20_15 (List.replicate 4 .no) = .clear := by decide
example : check_324ff434fc20_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_324ff434fc20_15 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《重庆市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c990bc963472
原文
第二十八条　全民健身设施向公众开放的，管理责任单位应当履行下列职责：
（一）建立完善的服务制度和安全管理制度；
（二）按照国家和本市相关规定公示服务项目、开放时间和收费标准等事项；
（三）在醒目位置标明体育设施的使用方法、注意事项及警示标志；
（四）使用符合国家标准的体育设施，定期检查、维护体育设施，保证设施完好安全；
（五）向未成年人开放的体育设施，根据其生理和心理特点采取安全防护措施；
（六）其他依法应当履行的职责。
鼓励全民健身设施管理责任主体引入环卫、安保、工程、绿化等专业服务机构，提升管理和服务的专业化水平。
分项义务 · 「全民健身设施向公众开放的，管理责任单位应当履行下列职责：」
-/
def check_324ff434fc20_28 := review .obligation 6
theorem rule_324ff434fc20_28 (xs : List Item) :
    check_324ff434fc20_28 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_324ff434fc20_28 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_324ff434fc20_28 (List.replicate 6 .yes) = .clear := by decide
example : check_324ff434fc20_28 (List.replicate 6 .unknown) = .pending := by decide
example : check_324ff434fc20_28 (List.replicate 5 .no) = .wrongCount := by decide

/- 《重庆市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175549c5e5021f4
原文
第十二条　公共场所的经营者、管理者应当履行下列义务：
（一）在禁止吸烟区域内不得提供吸烟有关器具和附有烟草广告的物品；
（二）在禁止吸烟区域内醒目位置设置禁烟标识、举报电话；
（三）劝阻违反本条例规定的吸烟者，对不听劝阻的，向相关监管部门举报。
经营者、管理者可以依法利用技术手段监控吸烟行为，加强对禁止吸烟公共场所的管理。
分项义务 · 「公共场所的经营者、管理者应当履行下列义务：」
-/
def check_7f803890da3c_12 := review .obligation 3
theorem rule_7f803890da3c_12 (xs : List Item) :
    check_7f803890da3c_12 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_7f803890da3c_12 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_7f803890da3c_12 (List.replicate 3 .yes) = .clear := by decide
example : check_7f803890da3c_12 (List.replicate 3 .unknown) = .pending := by decide
example : check_7f803890da3c_12 (List.replicate 2 .no) = .wrongCount := by decide

/- 《重庆市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175549c5e5021f4
原文
第十四条　本市行政区域内，禁止下列行为：
（一）在大众传播媒介或者公共场所、公共交通工具、户外发布烟草广告；
（二）向未成年人发送任何形式的烟草广告；
（三）利用其他商品或者服务的广告、公益广告，宣传烟草制品名称、商标、包装、装潢以及类似内容；
（四）以慈善、公益、环保事业的名义，或者以"品牌延伸""品牌共享"等其他方式进行烟草促销；
（五）以烟草企业名称、烟草制品名称开展冠名活动。
鼓励本市影剧院、楼宇广告播放公共场所控制吸烟公益广告。
分项禁止 · 「本市行政区域内，禁止下列行为：」
-/
def check_7f803890da3c_14 := review .prohibition 5
theorem rule_7f803890da3c_14 (xs : List Item) :
    check_7f803890da3c_14 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_7f803890da3c_14 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_7f803890da3c_14 (List.replicate 5 .no) = .clear := by decide
example : check_7f803890da3c_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_7f803890da3c_14 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文
第二条　本市行政区域内公共汽车客运的规划建设、运营管理、运营服务、运营安全及其相关监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内公共汽车客运的规划建设、运营管理、运营服务、运营安全及其相关监督管理活动，适用本条例。」
-/
def domain_e8bbcef12b25_2 : Domain := ⟨"重庆市", "", "公共汽车客运的规划建设、运营管理、运营服务、运营安全及其相关监督管理活动", false⟩
def check_e8bbcef12b25_2 := route domain_e8bbcef12b25_2
theorem rule_e8bbcef12b25_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e8bbcef12b25_2 p c fact other = .included ↔ territory domain_e8bbcef12b25_2 p c ∧
    fact domain_e8bbcef12b25_2.subject = .yes ∧ (domain_e8bbcef12b25_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e8bbcef12b25_2 p c fact other
example : check_e8bbcef12b25_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_e8bbcef12b25_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e8bbcef12b25_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文
第三十六条　客运驾驶员等从业人员在运营服务时应当遵守下列规定：
（一）遵守国家和本市规定的公共汽车客运服务规范；
（二）维护公共汽车客运站（场）和车厢内的正常运营秩序，播报线路走向和站点名称，提示安全注意事项；
（三）不得随意上下客、滞站揽客、中途甩客、拒载和倒客；
（四）发生突发事件时应当及时处置，保护乘客安全，不得先于乘客弃车逃离；
（五）在运营途中发生故障不能继续运营时，按照乘客意愿安排乘客免费乘坐同线路同方向的公共汽车客运车辆或者按照票价退还车费；
（六）为老、弱、病、残、孕和携带婴幼儿的乘客提供必要的帮助。
客运驾驶员应当随车携带车辆道路运输证、驾驶员从业资格证等道路运输管理机构核发的有效证件。
分项义务 · 「客运驾驶员等从业人员在运营服务时应当遵守下列规定：」
-/
def check_e8bbcef12b25_36 := review .obligation 6
theorem rule_e8bbcef12b25_36 (xs : List Item) :
    check_e8bbcef12b25_36 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_e8bbcef12b25_36 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_e8bbcef12b25_36 (List.replicate 6 .yes) = .clear := by decide
example : check_e8bbcef12b25_36 (List.replicate 6 .unknown) = .pending := by decide
example : check_e8bbcef12b25_36 (List.replicate 5 .no) = .wrongCount := by decide

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文
第二十三条　有下列情形之一的，应当按照国家规定办理路政许可：
（一）因修建铁路、机场、供电、水利、通信建设等工程需要占用、挖掘公路、公路用地或者使公路改线的；
（二）跨越、穿越公路修建桥梁、渡槽或者架设、埋设管道、电缆等设施的；
（三）在公路用地范围内架设、埋设管道、电缆等设施的；
（四）利用公路桥梁、公路隧道、涵洞铺设电缆等设施的；
（五）在公路用地范围内设置公路标志以外的其他标志的；
（六）利用跨越公路的设施悬挂非公路标志的；
（七）在公路建筑控制区内埋设管道、电缆等设施的；
（八）在公路上增设或者改造平面交叉道口的；
（九）更新采伐公路、公路用地上的护路林的；
（十）因抢险、防汛需要在中型以上的公路桥梁和渡口周围两百米范围内修筑堤坝、压缩或者拓宽河床的。
前款第一项至第九项活动涉及高速公路的，应当向市公路管理机构提出申请；涉及国道、省道、县道的，应当向区县（自治县）公路管理机构提出申请。涉及乡道、村道的，应当向乡（镇）人民政府、街道办事处提出申请。第十项活动涉及高速公路的，应当向市交通运输主管部门提出申请；涉及国道、省道、县道、乡道、村道的，应当向区县（自治县）交通运输主管部门提出申请。
本条第一款所列活动涉及村道的，应当事先征求村（居）民委员会的意见；影响交通安全的，应当征求公安机关交通管理部门意见。
列举情形之一 · 「有下列情形之一的，应当按照国家规定办理路政许可：」
-/
def check_bd6e978d743a_23 := review .alternative 10
theorem rule_bd6e978d743a_23 (xs : List Item) :
    check_bd6e978d743a_23 xs = .matched ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 10 xs
example : check_bd6e978d743a_23 (.yes :: List.replicate 9 .unknown) = .matched := by decide
example : check_bd6e978d743a_23 (List.replicate 10 .no) = .clear := by decide
example : check_bd6e978d743a_23 (List.replicate 10 .unknown) = .pending := by decide
example : check_bd6e978d743a_23 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文
第三十七条　申请公路超限运输许可，应当提供下列材料：
（一）超限运输车辆行驶申请书；
（二）货物名称、重量、外廓尺寸以及必要的总体轮廓图；
（三）运输车辆的厂牌型号、自载质量、轴载质量、轴距、轮数、轮胎单位压力、载货时总的外廓尺寸等有关资料；
（四）货物运输的起讫点、拟经过的路线和运输时间；
（五）车辆行驶证原件及复印件。
分项义务 · 「申请公路超限运输许可，应当提供下列材料：」
-/
def check_bd6e978d743a_37 := review .obligation 5
theorem rule_bd6e978d743a_37 (xs : List Item) :
    check_bd6e978d743a_37 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_bd6e978d743a_37 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_bd6e978d743a_37 (List.replicate 5 .yes) = .clear := by decide
example : check_bd6e978d743a_37 (List.replicate 5 .unknown) = .pending := by decide
example : check_bd6e978d743a_37 (List.replicate 4 .no) = .wrongCount := by decide

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
原文
第二十五条　养犬人和管理人应当遵守下列规定：
（一）不得虐待犬只；
（二）防止和制止犬只造成他人人身、财产损害，防止犬吠影响他人正常生活；
（三）携犬乘坐电梯的，应当避开高峰时段并主动避让他人；
（四）携犬进行户外活动时，携带的犬只应与本人控制能力相适应，并应当使犬只与行人尤其是老年人、残疾人、孕妇和儿童保持安全距离。
分项义务 · 「养犬人和管理人应当遵守下列规定：」
-/
def check_94ba3c592b64_25 := review .obligation 4
theorem rule_94ba3c592b64_25 (xs : List Item) :
    check_94ba3c592b64_25 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_94ba3c592b64_25 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_94ba3c592b64_25 (List.replicate 4 .yes) = .clear := by decide
example : check_94ba3c592b64_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_94ba3c592b64_25 (List.replicate 3 .no) = .wrongCount := by decide

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文
第二条　本市行政区域内的养老服务及其扶持保障、监督管理等活动，适用本条例。
本条例所称养老服务，是指在老年人子女以及其他赡养人、扶养人履行赡养、扶养义务的基础上，由政府和社会为老年人提供的生活照料、康复护理、健康管理、精神慰藉、紧急救援、安宁疗护等服务。
地域和事项 · 「本市行政区域内的养老服务及其扶持保障、监督管理等活动，适用本条例。」
-/
def domain_d1e863f783fb_2 : Domain := ⟨"重庆市", "", "的养老服务及其扶持保障、监督管理等活动", false⟩
def check_d1e863f783fb_2 := route domain_d1e863f783fb_2
theorem rule_d1e863f783fb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d1e863f783fb_2 p c fact other = .included ↔ territory domain_d1e863f783fb_2 p c ∧
    fact domain_d1e863f783fb_2.subject = .yes ∧ (domain_d1e863f783fb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d1e863f783fb_2 p c fact other
example : check_d1e863f783fb_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_d1e863f783fb_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d1e863f783fb_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef1e8ef850f43
原文
第二条　本市行政区域内军事设施的保护以及相关活动，适用本条例。
地域和事项 · 「本市行政区域内军事设施的保护以及相关活动，适用本条例。」
-/
def domain_4f5cb70ea65d_2 : Domain := ⟨"重庆市", "", "军事设施的保护以及相关活动", false⟩
def check_4f5cb70ea65d_2 := route domain_4f5cb70ea65d_2
theorem rule_4f5cb70ea65d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4f5cb70ea65d_2 p c fact other = .included ↔ territory domain_4f5cb70ea65d_2 p c ∧
    fact domain_4f5cb70ea65d_2.subject = .yes ∧ (domain_4f5cb70ea65d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4f5cb70ea65d_2 p c fact other
example : check_4f5cb70ea65d_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_4f5cb70ea65d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4f5cb70ea65d_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1380a4fe0148
原文
第二条　本市行政区域内农业机械化科研开发与推广、质量保障、社会化服务、扶持等活动，适用本条例。
地域和事项 · 「本市行政区域内农业机械化科研开发与推广、质量保障、社会化服务、扶持等活动，适用本条例。」
-/
def domain_546193f402a3_2 : Domain := ⟨"重庆市", "", "农业机械化科研开发与推广、质量保障、社会化服务、扶持等活动", false⟩
def check_546193f402a3_2 := route domain_546193f402a3_2
theorem rule_546193f402a3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_546193f402a3_2 p c fact other = .included ↔ territory domain_546193f402a3_2 p c ∧
    fact domain_546193f402a3_2.subject = .yes ∧ (domain_546193f402a3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_546193f402a3_2 p c fact other
example : check_546193f402a3_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_546193f402a3_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_546193f402a3_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751a5f4d5a60
原文
第二条　本市行政区域内农村集体资产的经营管理和监督，适用本条例。
地域和事项 · 「本市行政区域内农村集体资产的经营管理和监督，适用本条例。」
-/
def domain_10fd189dace9_2 : Domain := ⟨"重庆市", "", "农村集体资产的经营管理和监督", false⟩
def check_10fd189dace9_2 := route domain_10fd189dace9_2
theorem rule_10fd189dace9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_10fd189dace9_2 p c fact other = .included ↔ territory domain_10fd189dace9_2 p c ∧
    fact domain_10fd189dace9_2.subject = .yes ∧ (domain_10fd189dace9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_10fd189dace9_2 p c fact other
example : check_10fd189dace9_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_10fd189dace9_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_10fd189dace9_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d
原文
第二十三条　  投诉文书应当载明下列事项：
（一）投诉人的姓名、身份证件号码或者其他合法身份证件信息、文书指定送达地址和联系电话；
（二）被投诉单位的名称、住所和联系电话；
（三）劳动保障合法权益受到侵害的事实和明确具体的投诉请求。
投诉文书还可以载明证据、证据来源、证明目的、证人姓名及其联系方式等。
分项义务 · 「投诉文书应当载明下列事项：」
-/
def check_4a656ddb1a62_23 := review .obligation 3
theorem rule_4a656ddb1a62_23 (xs : List Item) :
    check_4a656ddb1a62_23 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_4a656ddb1a62_23 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_4a656ddb1a62_23 (List.replicate 3 .yes) = .clear := by decide
example : check_4a656ddb1a62_23 (List.replicate 3 .unknown) = .pending := by decide
example : check_4a656ddb1a62_23 (List.replicate 2 .no) = .wrongCount := by decide

/- 《重庆市区县（自治县）人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc846d3d82
原文
第三条　人大街道工委履行下列职责：
（一）宣传宪法、法律、法规和人民代表大会及其常务委员会的决议、决定，协助区县（自治县）人民代表大会常务委员会保证宪法、法律、法规和人民代表大会及其常务委员会的决议、决定在本辖区内的遵守和执行；
（二）联系本辖区的代表，组织本辖区的区县（自治县）人民代表大会代表开展联系选民、向原选区选民报告履职情况等活动，建立代表履职档案，建设代表履职平台，为代表执行职务提供服务；
（三）组织本辖区的区县（自治县）人民代表大会代表围绕经济社会发展、基层民主法治建设和关系人民群众切身利益以及社会普遍关注的重大问题，开展视察、调研等活动；
（四）听取和反映本辖区的代表对人大街道工委、街道办事处和区县（自治县）国家机关派驻街道工作机构及其国家工作人员的建议、批评和意见；
（五）协助本辖区的区县（自治县）人民代表大会代表提出议案与建议、批评和意见，协调和督促办理相关工作；
（六）根据区县（自治县）人民代表大会常务委员会的安排，组织本辖区的区县（自治县）人民代表大会代表听取街道办事处和区县（自治县）国家机关派驻街道工作机构的专项工作报告，听取街道办事处预算执行情况的报告；
（七）办理区县（自治县）人民代表大会常务委员会交办的执法检查、专项工作评议、本辖区的区县（自治县）人民代表大会代表的选举以及其他工作；
（八）指导本辖区的居（村）民委员会依法开展自治活动。
分项义务 · 「人大街道工委履行下列职责：」
-/
def check_678f18e02841_3 := review .obligation 8
theorem rule_678f18e02841_3 (xs : List Item) :
    check_678f18e02841_3 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_678f18e02841_3 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_678f18e02841_3 (List.replicate 8 .yes) = .clear := by decide
example : check_678f18e02841_3 (List.replicate 8 .unknown) = .pending := by decide
example : check_678f18e02841_3 (List.replicate 7 .no) = .wrongCount := by decide

/- 《重庆市区县（自治县）人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc846d3d82
原文
第五条　人大街道工委主任履行下列职责：
（一）召集并主持人大街道工委会议；
（二）组织实施人大街道工委会议议定的有关事项；
（三）根据人大街道工委的工作计划组织本辖区的区县（自治县）人民代表大会代表开展活动，为其依法履行职责提供服务；
（四）联系本辖区的代表和人民群众，听取和反映他们的意见和要求；
（五）处理人大街道工委的日常工作。
人大街道工委副主任协助主任工作。
分项义务 · 「人大街道工委主任履行下列职责：」
-/
def check_678f18e02841_5 := review .obligation 5
theorem rule_678f18e02841_5 (xs : List Item) :
    check_678f18e02841_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_678f18e02841_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_678f18e02841_5 (List.replicate 5 .yes) = .clear := by decide
example : check_678f18e02841_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_678f18e02841_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文
第二十一条　有下列情形之一的，不得申请设置医疗机构：
（一）不能独立承担民事责任的单位；
（二）不具有完全民事行为能力的个人；
（三）发生二级以上医疗事故未满五年的医务人员；
（四）因违反有关法律、法规，被吊销执业证书的医务人员；
（五）被吊销《医疗机构执业许可证》的医疗机构法定代表人或者主要负责人。
有前款第二项至第五项所列情形之一者，不得担任医疗机构的法定代表人或者主要负责人。
列举情形之一 · 「有下列情形之一的，不得申请设置医疗机构：」
-/
def check_7f757487f8e1_21 := review .alternative 5
theorem rule_7f757487f8e1_21 (xs : List Item) :
    check_7f757487f8e1_21 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_7f757487f8e1_21 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_7f757487f8e1_21 (List.replicate 5 .no) = .clear := by decide
example : check_7f757487f8e1_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_7f757487f8e1_21 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文
第二十三条　医疗机构申请执业许可应当提交下列材料：
（一）执业许可申请书；
（二）《设置医疗机构批准书》；
（三）医疗机构用房产权证明或者使用证明；
（四）医疗机构建筑设计平面图；
（五）验资证明、资产评估报告；
（六）医疗机构法定代表人或者主要负责人以及各科室负责人名录；
（七）与开展业务相适应的专业卫生技术人员有关资格证书、执业证书和聘用合同的原件及复印件；
（八）与开展业务相适应并符合规定的设施、设备名录清单；
（九）消毒供应设施配置和医疗废弃物、污水处理的处置方案；
（十）医疗机构规章制度；
（十一）法律法规规定的其他材料。
分项义务 · 「医疗机构申请执业许可应当提交下列材料：」
-/
def check_7f757487f8e1_23 := review .obligation 11
theorem rule_7f757487f8e1_23 (xs : List Item) :
    check_7f757487f8e1_23 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_7f757487f8e1_23 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_7f757487f8e1_23 (List.replicate 11 .yes) = .clear := by decide
example : check_7f757487f8e1_23 (List.replicate 11 .unknown) = .pending := by decide
example : check_7f757487f8e1_23 (List.replicate 10 .no) = .wrongCount := by decide

/- 《重庆市厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875f33133d4
原文
第二条　本条例适用于本市行政区域内的企业事业单位和民办非企业单位。
地域和事项 · 「本条例适用于本市行政区域内的企业事业单位和民办非企业单位。」
-/
def domain_1a19c28aa345_2 : Domain := ⟨"重庆市", "", "的企业事业单位和民办非企业单位", false⟩
def check_1a19c28aa345_2 := route domain_1a19c28aa345_2
theorem rule_1a19c28aa345_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1a19c28aa345_2 p c fact other = .included ↔ territory domain_1a19c28aa345_2 p c ∧
    fact domain_1a19c28aa345_2.subject = .yes ∧ (domain_1a19c28aa345_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1a19c28aa345_2 p c fact other
example : check_1a19c28aa345_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_1a19c28aa345_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1a19c28aa345_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875f33133d4
原文
第十条　需经职工（代表）大会公开的事项，应当遵守下列规定：
（一）开会五日前公布会议议程和相关事项；
（二）组织职工对职工（代表）大会公开的事项的真实性、合法性进行民主评议；
（三）根据职工的评议意见，制定整改方案，采取整改措施，并对职工提出的重要问题给予答复或者说明。
分项义务 · 「需经职工（代表）大会公开的事项，应当遵守下列规定：」
-/
def check_1a19c28aa345_10 := review .obligation 3
theorem rule_1a19c28aa345_10 (xs : List Item) :
    check_1a19c28aa345_10 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_1a19c28aa345_10 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_1a19c28aa345_10 (List.replicate 3 .yes) = .clear := by decide
example : check_1a19c28aa345_10 (List.replicate 3 .unknown) = .pending := by decide
example : check_1a19c28aa345_10 (List.replicate 2 .no) = .wrongCount := by decide

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文
第二条　本市行政区域内历史文化名城、名镇、名村，以及历史文化街区，传统风貌区，历史建筑和传统风貌建筑的规划、保护、利用和管理，适用本条例。
地域和事项 · 「本市行政区域内历史文化名城、名镇、名村，以及历史文化街区，传统风貌区，历史建筑和传统风貌建筑的规划、保护、利用和管理，适用本条例。」
-/
def domain_ddf2fb5a196c_2 : Domain := ⟨"重庆市", "", "历史文化名城、名镇、名村，以及历史文化街区，传统风貌区，历史建筑和传统风貌建筑的规划、保护、利用和管理", false⟩
def check_ddf2fb5a196c_2 := route domain_ddf2fb5a196c_2
theorem rule_ddf2fb5a196c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ddf2fb5a196c_2 p c fact other = .included ↔ territory domain_ddf2fb5a196c_2 p c ∧
    fact domain_ddf2fb5a196c_2.subject = .yes ∧ (domain_ddf2fb5a196c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ddf2fb5a196c_2 p c fact other
example : check_ddf2fb5a196c_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_ddf2fb5a196c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ddf2fb5a196c_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文
第二十八条　经依法批准的保护规划，不得擅自修改。
有下列情形之一，确需修改保护规划强制性内容的，组织编制机关可以申请修改保护规划：
（一）新发现重要历史文化资源或者历史文化资源与环境发生重大变化的；
（二）行政区划调整的；
（三）国务院批准重大建设工程确需修改保护规划的；
（四）依法应当修改的其他情形。
修改保护规划强制性内容的，组织编制机关经必要性论证后，向原审批机关提出申请，经同意后，方可编制修改方案。修改后的保护规划，应当按照原审批程序报送审批。必要时，组织编制机关可将必要性论证意见和保护规划修改方案一并报送审批。
修改国家级历史文化名城、名镇、名村保护规划强制性内容的，还应当报告国务院建设主管部门。
修改保护规划一般技术性内容，主城区的报市城乡规划主管部门审定，其他区县（自治县）的报所在地城乡规划主管部门审定。
列举情形之一 · 「有下列情形之一，确需修改保护规划强制性内容的，组织编制机关可以申请修改保护规划：」
-/
def check_ddf2fb5a196c_28 := review .alternative 4
theorem rule_ddf2fb5a196c_28 (xs : List Item) :
    check_ddf2fb5a196c_28 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_ddf2fb5a196c_28 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_ddf2fb5a196c_28 (List.replicate 4 .no) = .clear := by decide
example : check_ddf2fb5a196c_28 (List.replicate 4 .unknown) = .pending := by decide
example : check_ddf2fb5a196c_28 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《重庆市反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d98dafb25fb8
原文
第二条　本市行政区域内的反间谍工作，适用本条例。
地域和事项 · 「本市行政区域内的反间谍工作，适用本条例。」
-/
def domain_60242b3cbdaf_2 : Domain := ⟨"重庆市", "", "的反间谍工作", false⟩
def check_60242b3cbdaf_2 := route domain_60242b3cbdaf_2
theorem rule_60242b3cbdaf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_60242b3cbdaf_2 p c fact other = .included ↔ territory domain_60242b3cbdaf_2 p c ∧
    fact domain_60242b3cbdaf_2.subject = .yes ∧ (domain_60242b3cbdaf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_60242b3cbdaf_2 p c fact other
example : check_60242b3cbdaf_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_60242b3cbdaf_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_60242b3cbdaf_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市台湾同胞投资促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ba2703867f11
原文
第二条　本市行政区域内台湾同胞投资以及相关促进工作，适用本条例。
地域和事项 · 「本市行政区域内台湾同胞投资以及相关促进工作，适用本条例。」
-/
def domain_da46986c004a_2 : Domain := ⟨"重庆市", "", "台湾同胞投资以及相关促进工作", false⟩
def check_da46986c004a_2 := route domain_da46986c004a_2
theorem rule_da46986c004a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_da46986c004a_2 p c fact other = .included ↔ territory domain_da46986c004a_2 p c ∧
    fact domain_da46986c004a_2.subject = .yes ∧ (domain_da46986c004a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_da46986c004a_2 p c fact other
example : check_da46986c004a_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_da46986c004a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_da46986c004a_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文
第二条　本市行政区域内司法鉴定机构、司法鉴定人开展司法鉴定活动及其监督管理，适用本条例。
本条例所称司法鉴定是指在诉讼活动中鉴定人运用科学技术或者专门知识对诉讼涉及的专门性问题进行鉴别和判断并提供鉴定意见的活动，包括法医类鉴定、物证类鉴定、声像资料鉴定，以及环境损害鉴定等国务院司法行政部门商最高人民法院、最高人民检察院确定的其他鉴定事项。
本条例所称司法鉴定机构、司法鉴定人是指依法经市司法行政部门登记，从事前款规定的司法鉴定业务的组织、人员。
地域和事项 · 「本市行政区域内司法鉴定机构、司法鉴定人开展司法鉴定活动及其监督管理，适用本条例。」
-/
def domain_7ec003e486ca_2 : Domain := ⟨"重庆市", "", "司法鉴定机构、司法鉴定人开展司法鉴定活动及其监督管理", false⟩
def check_7ec003e486ca_2 := route domain_7ec003e486ca_2
theorem rule_7ec003e486ca_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7ec003e486ca_2 p c fact other = .included ↔ territory domain_7ec003e486ca_2 p c ∧
    fact domain_7ec003e486ca_2.subject = .yes ∧ (domain_7ec003e486ca_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7ec003e486ca_2 p c fact other
example : check_7ec003e486ca_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_7ec003e486ca_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7ec003e486ca_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文
第十七条　司法鉴定机构从事司法鉴定业务，应当遵守下列规定：
（一）依法接受司法鉴定委托，按照规定或者约定的时限完成鉴定；
（二）为本机构司法鉴定人执业活动提供必要的条件和物质保障；
（三）负责本机构司法鉴定人的培训和日常管理；
（四）接受司法行政部门的监督、检查，如实提供有关材料；
（五）协助、配合司法行政部门调查、处理举报或者投诉；
（六）按照国家和本市有关规定建立重大事项报告、鉴定质量控制、收费、档案和投诉处理等内部管理制度；
（七）按照规定办理司法鉴定法律援助；
（八）按照规定在执业场所的显著位置公示有关信息；
（九）法律法规的其他规定。
分项义务 · 「司法鉴定机构从事司法鉴定业务，应当遵守下列规定：」
-/
def check_7ec003e486ca_17 := review .obligation 9
theorem rule_7ec003e486ca_17 (xs : List Item) :
    check_7ec003e486ca_17 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_7ec003e486ca_17 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_7ec003e486ca_17 (List.replicate 9 .yes) = .clear := by decide
example : check_7ec003e486ca_17 (List.replicate 9 .unknown) = .pending := by decide
example : check_7ec003e486ca_17 (List.replicate 8 .no) = .wrongCount := by decide

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文
第十九条　司法鉴定人应当履行下列义务：
（一）受所在司法鉴定机构指派，按照规定或者约定时限独立完成鉴定，并出具司法鉴定意见；
（二）对鉴定意见负责；
（三）依法回避；
（四）妥善保管鉴定材料、样本和资料；
（五）保守在执业活动中知悉的国家秘密、商业秘密和个人隐私；
（六）依法出庭作证，回答与鉴定有关的询问；
（七）接受司法行政部门和所在司法鉴定机构的管理和监督、检查，如实提供有关材料；
（八）参加岗位培训和继续教育；
（九）按照规定办理司法鉴定法律援助；
（十）法律法规规定的其他义务。
分项义务 · 「司法鉴定人应当履行下列义务：」
-/
def check_7ec003e486ca_19 := review .obligation 10
theorem rule_7ec003e486ca_19 (xs : List Item) :
    check_7ec003e486ca_19 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_7ec003e486ca_19 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_7ec003e486ca_19 (List.replicate 10 .yes) = .clear := by decide
example : check_7ec003e486ca_19 (List.replicate 10 .unknown) = .pending := by decide
example : check_7ec003e486ca_19 (List.replicate 9 .no) = .wrongCount := by decide

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文
第二十八条　司法鉴定机构、司法鉴定人进行鉴定活动应当符合下列要求：
（一）遵循技术标准、技术规范和技术方法；
（二）按照技术规范保管和使用鉴定材料；
（三）依照司法鉴定相关程序规范开展现场勘验、身体检查等；
（四）鉴定需损耗鉴定材料或者损坏原物的，应当经委托人书面同意，并保留证明原物状态的记录；
（五）鉴定项目需要检验检测的，应当采用符合国家规定的仪器、设备；
（六）实时记录鉴定过程并签名，记录的形式和内容应当符合相关程序规范，记录的文本资料、音像资料等存入鉴定档案；
（七）法律法规规定的其他要求。
分项义务 · 「司法鉴定机构、司法鉴定人进行鉴定活动应当符合下列要求：」
-/
def check_7ec003e486ca_28 := review .obligation 7
theorem rule_7ec003e486ca_28 (xs : List Item) :
    check_7ec003e486ca_28 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_7ec003e486ca_28 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_7ec003e486ca_28 (List.replicate 7 .yes) = .clear := by decide
example : check_7ec003e486ca_28 (List.replicate 7 .unknown) = .pending := by decide
example : check_7ec003e486ca_28 (List.replicate 6 .no) = .wrongCount := by decide

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文
第三十条　有下列情形之一的，司法鉴定机构可以中止鉴定，并书面通知委托人：
（一）需要补充或者重新提取鉴定材料；
（二）需要当事人到场配合鉴定或者接受检验、检查，当事人未到场，导致鉴定工作延误；
（三）因不可抗力暂时无法开展鉴定；
（四）其他需要中止鉴定的情形。
前款规定情形消失后，司法鉴定机构应当恢复鉴定，并书面通知委托人。中止鉴定的时间不计入鉴定时限。
列举情形之一 · 「有下列情形之一的，司法鉴定机构可以中止鉴定，并书面通知委托人：」
-/
def check_7ec003e486ca_30 := review .alternative 4
theorem rule_7ec003e486ca_30 (xs : List Item) :
    check_7ec003e486ca_30 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_7ec003e486ca_30 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_7ec003e486ca_30 (List.replicate 4 .no) = .clear := by decide
example : check_7ec003e486ca_30 (List.replicate 4 .unknown) = .pending := by decide
example : check_7ec003e486ca_30 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文
第三十一条　有下列情形之一的，司法鉴定机构可以终止鉴定：
（一）鉴定材料发生耗损，委托人不能补充提供，致使鉴定无法继续进行；
（二）委托人拒不履行委托协议约定的义务、被鉴定人拒不配合、鉴定活动受到严重干扰，致使鉴定无法继续进行；
（三）委托人主动撤销鉴定委托；
（四）因不可抗力致使鉴定无法继续进行；
（五）其他需要终止鉴定的情形。
发现有本条例第二十六条第一款规定情形之一的，司法鉴定机构应当终止鉴定。
终止鉴定的，司法鉴定机构应当书面通知委托人，说明理由并退回鉴定材料，并根据终止的原因及责任，与委托人协商鉴定费用等事宜。
列举情形之一 · 「有下列情形之一的，司法鉴定机构可以终止鉴定：」
-/
def check_7ec003e486ca_31 := review .alternative 5
theorem rule_7ec003e486ca_31 (xs : List Item) :
    check_7ec003e486ca_31 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_7ec003e486ca_31 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_7ec003e486ca_31 (List.replicate 5 .no) = .clear := by decide
example : check_7ec003e486ca_31 (List.replicate 5 .unknown) = .pending := by decide
example : check_7ec003e486ca_31 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文
第三十二条　有下列情形之一的，司法鉴定机构可以根据委托人的要求进行补充鉴定：
（一）原委托鉴定事项有遗漏；
（二）委托人就原委托鉴定事项提供新的鉴定材料；
（三）其他需要补充鉴定的情形。
补充鉴定是原委托鉴定的组成部分，应当由原司法鉴定人进行；因原司法鉴定人被注销登记、变更执业机构等特殊原因，无法由原司法鉴定人进行的，由司法鉴定机构书面通知委托人，并另行指派符合条件的其他司法鉴定人进行。补充鉴定时间不计入鉴定时限。
列举情形之一 · 「有下列情形之一的，司法鉴定机构可以根据委托人的要求进行补充鉴定：」
-/
def check_7ec003e486ca_32 := review .alternative 3
theorem rule_7ec003e486ca_32 (xs : List Item) :
    check_7ec003e486ca_32 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_7ec003e486ca_32 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_7ec003e486ca_32 (List.replicate 3 .no) = .clear := by decide
example : check_7ec003e486ca_32 (List.replicate 3 .unknown) = .pending := by decide
example : check_7ec003e486ca_32 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文
第三十三条　有下列情形之一的，司法鉴定机构可以接受办案机关委托进行重新鉴定：
（一）原司法鉴定人不具有从事委托鉴定事项执业资格；
（二）原司法鉴定机构超出登记的业务范围组织鉴定；
（三）原司法鉴定人应当回避没有回避；
（四）办案机关认为需要重新鉴定；
（五）法律规定的其他情形。
重新鉴定应当委托原司法鉴定机构以外的其他司法鉴定机构进行；因特殊原因，委托人也可以委托原司法鉴定机构进行，但原司法鉴定机构应当指派原司法鉴定人以外的其他符合条件的司法鉴定人进行。
接受重新鉴定委托的司法鉴定机构资质条件应当不低于原司法鉴定机构，进行重新鉴定的司法鉴定人中应当至少有一名具有相关专业高级职称。
列举情形之一 · 「有下列情形之一的，司法鉴定机构可以接受办案机关委托进行重新鉴定：」
-/
def check_7ec003e486ca_33 := review .alternative 5
theorem rule_7ec003e486ca_33 (xs : List Item) :
    check_7ec003e486ca_33 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_7ec003e486ca_33 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_7ec003e486ca_33 (List.replicate 5 .no) = .clear := by decide
example : check_7ec003e486ca_33 (List.replicate 5 .unknown) = .pending := by decide
example : check_7ec003e486ca_33 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文
第四十六条　投诉事项有下列情形之一的，司法行政部门不予受理：
（一）投诉事项已经司法行政部门处理，或者经行政复议、行政诉讼结案，且没有新的事实和证据；
（二）投诉事项或者其处理结果进入行政复议、诉讼程序；
（三）对办案机关是否采信鉴定意见有异议；
（四）仅对鉴定意见有异议；
（五）对司法鉴定程序规则以及司法鉴定标准、技术操作规范的规定有异议；
（六）投诉事项不属于违反司法鉴定管理规定；
（七）法律法规规定的其他情形。
受理或者不予受理决定、投诉处理答复应当在规定期限内书面告知投诉人。
列举情形之一 · 「投诉事项有下列情形之一的，司法行政部门不予受理：」
-/
def check_7ec003e486ca_46 := review .alternative 7
theorem rule_7ec003e486ca_46 (xs : List Item) :
    check_7ec003e486ca_46 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_7ec003e486ca_46 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_7ec003e486ca_46 (List.replicate 7 .no) = .clear := by decide
example : check_7ec003e486ca_46 (List.replicate 7 .unknown) = .pending := by decide
example : check_7ec003e486ca_46 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《重庆市哲学社会科学发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197436207ed163f
原文
第二条　本市行政区域内哲学社会科学发展促进工作及相关活动，适用本条例。
地域和事项 · 「本市行政区域内哲学社会科学发展促进工作及相关活动，适用本条例。」
-/
def domain_c7dc6621b01a_2 : Domain := ⟨"重庆市", "", "哲学社会科学发展促进工作及相关活动", false⟩
def check_c7dc6621b01a_2 := route domain_c7dc6621b01a_2
theorem rule_c7dc6621b01a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c7dc6621b01a_2 p c fact other = .included ↔ territory domain_c7dc6621b01a_2 p c ∧
    fact domain_c7dc6621b01a_2.subject = .yes ∧ (domain_c7dc6621b01a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c7dc6621b01a_2 p c fact other
example : check_c7dc6621b01a_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_c7dc6621b01a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c7dc6621b01a_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市哲学社会科学发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197436207ed163f
原文
第六条　市社会科学界联合会在哲学社会科学发展促进工作中，履行下列职责：
（一）组织和推动哲学社会科学理论研究与学术交流，推动学术平台建设；
（二）具体负责本市哲学社会科学规划项目的申报立项、项目管理等日常工作，开展本市社会科学优秀成果的评选、发布；
（三）拟订社会科学普及工作规划，组织开展哲学社会科学普及；
（四）开展新型智库的日常管理服务；
（五）指导、监督所属社科类社会组织；
（六）国家和本市规定的其他哲学社会科学发展促进工作。
分项义务 · 「市社会科学界联合会在哲学社会科学发展促进工作中，履行下列职责：」
-/
def check_c7dc6621b01a_6 := review .obligation 6
theorem rule_c7dc6621b01a_6 (xs : List Item) :
    check_c7dc6621b01a_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c7dc6621b01a_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c7dc6621b01a_6 (List.replicate 6 .yes) = .clear := by decide
example : check_c7dc6621b01a_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_c7dc6621b01a_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《重庆市国家教育考试条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd2018da5022
原文
第十条　考生应当履行下列义务：
（一）遵守考试行为规范、考试纪律和考试保密规定；
（二）服从考场工作人员的指令；
（三）配合有关部门对考试违法违规行为进行调查；
（四）按照国家规定缴纳考试费用；
（五）法律、法规规定的其他义务。
分项义务 · 「考生应当履行下列义务：」
-/
def check_dcc49163d979_10 := review .obligation 5
theorem rule_dcc49163d979_10 (xs : List Item) :
    check_dcc49163d979_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_dcc49163d979_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_dcc49163d979_10 (List.replicate 5 .yes) = .clear := by decide
example : check_dcc49163d979_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_dcc49163d979_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《重庆市国家教育考试条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd2018da5022
原文
第十八条　市和区县（自治县）教育考试机构或者学校（单位）应当在考试前六十日公告有关情况，公告内容应当包括下列事项：
（一）考试法规、政策、程序及业务规范规定；
（二）考试的种类；
（三）报考对象及条件，报名时间、地点、方式和相关手续；
（四）考试的科目及考试时间安排；
（五）考试收费依据、标准及方式；
（六）其他应当告知考生的事项。
分项义务 · 「市和区县（自治县）教育考试机构或者学校（单位）应当在考试前六十日公告有关情况，公告内容应当包括下列事项：」
-/
def check_dcc49163d979_18 := review .obligation 6
theorem rule_dcc49163d979_18 (xs : List Item) :
    check_dcc49163d979_18 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_dcc49163d979_18 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_dcc49163d979_18 (List.replicate 6 .yes) = .clear := by decide
example : check_dcc49163d979_18 (List.replicate 6 .unknown) = .pending := by decide
example : check_dcc49163d979_18 (List.replicate 5 .no) = .wrongCount := by decide

/- 《重庆市国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5731f35a7
原文
第二条　 本市行政区域内国防动员的准备、实施以及相关活动，适用本条例。
地域和事项 · 「本市行政区域内国防动员的准备、实施以及相关活动，适用本条例。」
-/
def domain_b2f111a027c4_2 : Domain := ⟨"重庆市", "", "国防动员的准备、实施以及相关活动", false⟩
def check_b2f111a027c4_2 := route domain_b2f111a027c4_2
theorem rule_b2f111a027c4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b2f111a027c4_2 p c fact other = .included ↔ territory domain_b2f111a027c4_2 p c ∧
    fact domain_b2f111a027c4_2.subject = .yes ∧ (domain_b2f111a027c4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b2f111a027c4_2 p c fact other
example : check_b2f111a027c4_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_b2f111a027c4_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b2f111a027c4_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5731f35a7
原文
第七条　 市、区县（自治县）国防动员委员会负责组织、指导、协调本行政区域内国防动员工作，履行下列职责：
（一）贯彻执行国防动员工作的方针、政策和法律、法规，建立健全国防动员工作相关制度；
（二）编制并组织实施国防动员计划和实施预案；
（三）检查评估国防动员计划和实施预案的执行情况；
（四）组织协调国防动员潜力统计调查工作；
（五）组织、指导、协调人民武装动员、国民经济动员、人民防空动员、交通战备动员、政治动员、信息动员、装备动员等工作；
（六）履行法律、法规和上级国防动员委员会赋予的其他职责。
分项义务 · 「市、区县（自治县）国防动员委员会负责组织、指导、协调本行政区域内国防动员工作，履行下列职责：」
-/
def check_b2f111a027c4_7 := review .obligation 6
theorem rule_b2f111a027c4_7 (xs : List Item) :
    check_b2f111a027c4_7 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b2f111a027c4_7 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b2f111a027c4_7 (List.replicate 6 .yes) = .clear := by decide
example : check_b2f111a027c4_7 (List.replicate 6 .unknown) = .pending := by decide
example : check_b2f111a027c4_7 (List.replicate 5 .no) = .wrongCount := by decide

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文
第二条　本市行政区域内土地房屋权属登记及其管理，适用本条例。
地域和事项 · 「本市行政区域内土地房屋权属登记及其管理，适用本条例。」
-/
def domain_093e81c0475a_2 : Domain := ⟨"重庆市", "", "土地房屋权属登记及其管理", false⟩
def check_093e81c0475a_2 := route domain_093e81c0475a_2
theorem rule_093e81c0475a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_093e81c0475a_2 p c fact other = .included ↔ territory domain_093e81c0475a_2 p c ∧
    fact domain_093e81c0475a_2.subject = .yes ∧ (domain_093e81c0475a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_093e81c0475a_2 p c fact other
example : check_093e81c0475a_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_093e81c0475a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_093e81c0475a_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文
第二条　本市行政区域内土地的保护、开发、利用以及相关监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内土地的保护、开发、利用以及相关监督管理活动，适用本条例。」
-/
def domain_22e4e7aa1373_2 : Domain := ⟨"重庆市", "", "土地的保护、开发、利用以及相关监督管理活动", false⟩
def check_22e4e7aa1373_2 := route domain_22e4e7aa1373_2
theorem rule_22e4e7aa1373_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_22e4e7aa1373_2 p c fact other = .included ↔ territory domain_22e4e7aa1373_2 p c ∧
    fact domain_22e4e7aa1373_2.subject = .yes ∧ (domain_22e4e7aa1373_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_22e4e7aa1373_2 p c fact other
example : check_22e4e7aa1373_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_22e4e7aa1373_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_22e4e7aa1373_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018281be31cd2b57
原文
第二条　本市行政区域内地名的命名、更名、废名、使用、标志设置、文化保护及其相关管理活动，适用本条例。
地域和事项 · 「本市行政区域内地名的命名、更名、废名、使用、标志设置、文化保护及其相关管理活动，适用本条例。」
-/
def domain_57ba35863e8a_2 : Domain := ⟨"重庆市", "", "地名的命名、更名、废名、使用、标志设置、文化保护及其相关管理活动", false⟩
def check_57ba35863e8a_2 := route domain_57ba35863e8a_2
theorem rule_57ba35863e8a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_57ba35863e8a_2 p c fact other = .included ↔ territory domain_57ba35863e8a_2 p c ∧
    fact domain_57ba35863e8a_2.subject = .yes ∧ (domain_57ba35863e8a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_57ba35863e8a_2 p c fact other
example : check_57ba35863e8a_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_57ba35863e8a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_57ba35863e8a_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e50181d84
原文
第二十五条　最低生活保障对象应当遵守下列规定：
（一）居住在城镇的居民，在法定劳动年龄内，有劳动能力但处于无业状态的，应当到居住地的公共就业人才服务机构进行失业登记，参加所在地居民委员会组织的公益性社区服务劳动和职业技能培训，无正当理由不得拒绝公共就业服务机构或者乡（镇）人民政府、街道办事处、社区介绍的与其健康状况、劳动能力相适应的工作；
（二）居住在农村地区的居民，有劳动能力的，应当从事生产劳动；
（三）接受并配合区县（自治县）民政部门和乡（镇）人民政府、街道办事处核查；
（四）家庭人口、收入、财产和消费支出状况发生变化的，应当及时告知乡（镇）人民政府、街道办事处；
（五）不得放弃法定赡养费、扶养费、抚养费和其他合法收入。
分项义务 · 「最低生活保障对象应当遵守下列规定：」
-/
def check_5d91112b9b8a_25 := review .obligation 5
theorem rule_5d91112b9b8a_25 (xs : List Item) :
    check_5d91112b9b8a_25 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_5d91112b9b8a_25 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_5d91112b9b8a_25 (List.replicate 5 .yes) = .clear := by decide
example : check_5d91112b9b8a_25 (List.replicate 5 .unknown) = .pending := by decide
example : check_5d91112b9b8a_25 (List.replicate 4 .no) = .wrongCount := by decide

/- 《重庆市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e50181d84
原文
第二十九条　最低生活保障对象有下列行为之一的，区县（自治县）民政部门可以决定减发或者停发其最低生活保障金，但是，应当书面说明理由：
（一）无正当理由不参加公益性社区服务劳动的；
（二）无正当理由，连续三次拒绝接受与其健康状况、劳动能力相适应的工作的；
（三）不配合最低生活保障工作人员对其家庭的人口、收入、财产、消费支出等情况进行核查的；
（四）主动放弃法定赡养费、扶养费、抚养费和其他合法收入的。
列举情形之一 · 「最低生活保障对象有下列行为之一的，区县（自治县）民政部门可以决定减发或者停发其最低生活保障金，但是，应当书面说明理由：」
-/
def check_5d91112b9b8a_29 := review .alternative 4
theorem rule_5d91112b9b8a_29 (xs : List Item) :
    check_5d91112b9b8a_29 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_5d91112b9b8a_29 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_5d91112b9b8a_29 (List.replicate 4 .no) = .clear := by decide
example : check_5d91112b9b8a_29 (List.replicate 4 .unknown) = .pending := by decide
example : check_5d91112b9b8a_29 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文
第二条　在本市行政区域内制定和实施城乡规划，进行建设活动，适用本条例。
地域和事项 · 「在本市行政区域内制定和实施城乡规划，进行建设活动，适用本条例。」
-/
def domain_be7bfb6ca5d0_2 : Domain := ⟨"重庆市", "", "制定和实施城乡规划，进行建设活动", false⟩
def check_be7bfb6ca5d0_2 := route domain_be7bfb6ca5d0_2
theorem rule_be7bfb6ca5d0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_be7bfb6ca5d0_2 p c fact other = .included ↔ territory domain_be7bfb6ca5d0_2 p c ∧
    fact domain_be7bfb6ca5d0_2.subject = .yes ∧ (domain_be7bfb6ca5d0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_be7bfb6ca5d0_2 p c fact other
example : check_be7bfb6ca5d0_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_be7bfb6ca5d0_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_be7bfb6ca5d0_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff80818182a9c7af0182b029ea5c21fb
原文
第二条　本市行政区域内的城市供水用水节水及相关监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内的城市供水用水节水及相关监督管理活动，适用本条例。」
-/
def domain_53c41b5a7915_2 : Domain := ⟨"重庆市", "", "的城市供水用水节水及相关监督管理活动", false⟩
def check_53c41b5a7915_2 := route domain_53c41b5a7915_2
theorem rule_53c41b5a7915_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_53c41b5a7915_2 p c fact other = .included ↔ territory domain_53c41b5a7915_2 p c ∧
    fact domain_53c41b5a7915_2.subject = .yes ∧ (domain_53c41b5a7915_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_53c41b5a7915_2 p c fact other
example : check_53c41b5a7915_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_53c41b5a7915_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_53c41b5a7915_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff80818182a9c7af0182b029ea5c21fb
原文
第十三条　城市供水企业应当履行下列义务：
（一）保障安全、稳定、不间断供水；
（二）供水水质符合国家生活饮用水卫生标准；
（三）按照规定设置供水管网测压点，确保供水水压符合规定的标准；
（四）安装的结算水表符合国家计量规定，并定期检定、维修和更换；
（五）建立经营服务信息公开制度，公开水价政策、收费标准等相关信息；
（六）建立查询专线和投诉处理机制，及时答复、处理用水人反映的供水问题；
（七）法律法规规定的其他义务。
分项义务 · 「城市供水企业应当履行下列义务：」
-/
def check_53c41b5a7915_13 := review .obligation 7
theorem rule_53c41b5a7915_13 (xs : List Item) :
    check_53c41b5a7915_13 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_53c41b5a7915_13 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_53c41b5a7915_13 (List.replicate 7 .yes) = .clear := by decide
example : check_53c41b5a7915_13 (List.replicate 7 .unknown) = .pending := by decide
example : check_53c41b5a7915_13 (List.replicate 6 .no) = .wrongCount := by decide

/- 《重庆市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab639165af4
原文
第二十三条　房地产住宅项目的交付使用应当符合下列条件：
（一）已取得建设工程竣工联合验收意见书；
（二）住宅生活用水已纳入城市自来水管网；
（三）住宅用电已按照电力部门的供电方案纳入城市供电网络，不使用临时施工用电；
（四）住宅小区附近有燃气管网的，完成住宅室内室外燃气管道的敷设并与燃气管网镶接；
（五）住宅小区内电话通信线、有线电视线和宽带数据传输信息端口敷设到户；
（六）住宅的雨水、污水排放已纳入永久性城乡雨水、污水排放系统，确因客观条件所限需要采取临时性排放措施的，应当经水务、环保部门审核同意，并确定临时排放的期限；
（七）住宅小区与城市道路或者公路之间有道路相连接，已完成小区内的道路建设；
（八）住宅小区内的绿化建设已经按照园林管理部门审核通过的方案完成，确因季节原因不能完成的，应当确定绿化建设完成期限并在小区内公示；
（九）已完成销售现场公示的房地产开发项目配套设施建设承诺书确定的配套设施建设；
（十）住宅项目分期建设的，建成的住宅周边场地清洁、道路平整，与施工工地有明显有效的隔离措施；
（十一）实行物业服务企业管理的项目，已依法选聘前期物业服务企业，并签订了书面物业服务合同。
不符合前款规定条件的房地产住宅项目，不得交付使用。
分项义务 · 「房地产住宅项目的交付使用应当符合下列条件：」
-/
def check_3f74a22250d8_23 := review .obligation 11
theorem rule_3f74a22250d8_23 (xs : List Item) :
    check_3f74a22250d8_23 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_3f74a22250d8_23 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_3f74a22250d8_23 (List.replicate 11 .yes) = .clear := by decide
example : check_3f74a22250d8_23 (List.replicate 11 .unknown) = .pending := by decide
example : check_3f74a22250d8_23 (List.replicate 10 .no) = .wrongCount := by decide

/- 《重庆市城市管线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254
原文
第十六条　管线建设单位应当履行下列职责：
（一）按照城市管线年度建设计划组织安排项目建设；
（二）配合城市道路建设单位、养护维修单位同步实施管线建设工程，做好施工区域内既有管线的保护工作；
（三）根据国家有关规定，设置地下管线标识、定位、示踪等装置；
（四）法律、法规规定的其他职责。
分项义务 · 「管线建设单位应当履行下列职责：」
-/
def check_7b5d1b11c9b6_16 := review .obligation 4
theorem rule_7b5d1b11c9b6_16 (xs : List Item) :
    check_7b5d1b11c9b6_16 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_7b5d1b11c9b6_16 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_7b5d1b11c9b6_16 (List.replicate 4 .yes) = .clear := by decide
example : check_7b5d1b11c9b6_16 (List.replicate 4 .unknown) = .pending := by decide
example : check_7b5d1b11c9b6_16 (List.replicate 3 .no) = .wrongCount := by decide

/- 《重庆市城市管线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254
原文
第二十四条　管线权属、管理或者使用单位应当对其所有或者管理管线的安全运行负责，及时消除安全隐患，并履行下列职责：
（一）建立管线巡查维护制度，开展日常巡查和定期维护，设置管线安全警示标志，保证管线完好、安全运行；
（二）按照有关规定和标准设置安全技术防范设施，定期进行运行状态评估；
（三）定期普查，及时更新管线信息；
（四）发生管线事故后，按照应急预案组织抢修并依法报告；
（五）对管线安全风险较大的区段和场所进行重点监控；
（六）法律、法规规定的其他职责。
分项义务 · 「管线权属、管理或者使用单位应当对其所有或者管理管线的安全运行负责，及时消除安全隐患，并履行下列职责：」
-/
def check_7b5d1b11c9b6_24 := review .obligation 6
theorem rule_7b5d1b11c9b6_24 (xs : List Item) :
    check_7b5d1b11c9b6_24 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_7b5d1b11c9b6_24 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_7b5d1b11c9b6_24 (List.replicate 6 .yes) = .clear := by decide
example : check_7b5d1b11c9b6_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_7b5d1b11c9b6_24 (List.replicate 5 .no) = .wrongCount := by decide

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文
第十四条　商品房预售实行许可制度。取得商品房预售许可，应当具备下列条件：
（一）持有营业执照和房地产开发资质证书；
（二）签订土地使用权出让合同或者取得土地使用权批准文件，并取得土地使用权证书；
（三）取得建设工程规划许可证和建设工程施工许可证；
（四）拟预售的房屋为八层以下的，完成主体建筑封顶；九层以上的，已建房屋建筑面积达到规划批准的拟建房屋面积的二分之一以上；
（五）与预售资金监管银行、工程监理机构签订商品房预售资金监管协议；
（六）制定临时管理规约、签订前期物业服务合同并在项目所在地住房城乡建设主管部门备案；
（七）制定商品房预售方案，预售方案应当说明预售商品房的位置、面积、竣工交付日期、质量责任承担主体及方式、拟售价格等内容；
（八）合作开发房地产各方申请共同取得预售许可的，应当共同取得土地使用权，并签订房地产合作开发合同；
（九）法律、行政法规规定的其他条件。
未取得商品房预售许可，不得进行商品房预售或者以任何形式向潜在预购人收取费用。
分项义务 · 「取得商品房预售许可，应当具备下列条件：」
-/
def check_5ac1555f3637_14 := review .obligation 9
theorem rule_5ac1555f3637_14 (xs : List Item) :
    check_5ac1555f3637_14 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_5ac1555f3637_14 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_5ac1555f3637_14 (List.replicate 9 .yes) = .clear := by decide
example : check_5ac1555f3637_14 (List.replicate 9 .unknown) = .pending := by decide
example : check_5ac1555f3637_14 (List.replicate 8 .no) = .wrongCount := by decide

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文
第三十四条　出租人应当履行下列义务：
（一）不得向未提供有效身份证件的个人出租房屋；
（二）对出租房屋进行安全检查，及时发现和排除安全隐患；
（三）在规定期限内依法如实申报、缴纳房屋租赁相应税费；
（四）出租已抵押房地产，应当书面告知承租人；
（五）向承租人出示依法办理的房屋权属证明；
（六）法律、法规规定的其他义务。
分项义务 · 「出租人应当履行下列义务：」
-/
def check_5ac1555f3637_34 := review .obligation 6
theorem rule_5ac1555f3637_34 (xs : List Item) :
    check_5ac1555f3637_34 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5ac1555f3637_34 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5ac1555f3637_34 (List.replicate 6 .yes) = .clear := by decide
example : check_5ac1555f3637_34 (List.replicate 6 .unknown) = .pending := by decide
example : check_5ac1555f3637_34 (List.replicate 5 .no) = .wrongCount := by decide

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
原文
第二条　本市行政区域内的基层法律服务，适用本条例。
地域和事项 · 「本市行政区域内的基层法律服务，适用本条例。」
-/
def domain_6ddbca4bca15_2 : Domain := ⟨"重庆市", "", "的基层法律服务", false⟩
def check_6ddbca4bca15_2 := route domain_6ddbca4bca15_2
theorem rule_6ddbca4bca15_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6ddbca4bca15_2 p c fact other = .included ↔ territory domain_6ddbca4bca15_2 p c ∧
    fact domain_6ddbca4bca15_2.subject = .yes ∧ (domain_6ddbca4bca15_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6ddbca4bca15_2 p c fact other
example : check_6ddbca4bca15_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_6ddbca4bca15_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6ddbca4bca15_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文
第二条　本条例适用于本市行政区域内的大气污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内的大气污染防治及其监督管理活动。」
-/
def domain_01c5111672d9_2 : Domain := ⟨"重庆市", "", "的大气污染防治及其监督管理活动", false⟩
def check_01c5111672d9_2 := route domain_01c5111672d9_2
theorem rule_01c5111672d9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_01c5111672d9_2 p c fact other = .included ↔ territory domain_01c5111672d9_2 p c ∧
    fact domain_01c5111672d9_2.subject = .yes ∧ (domain_01c5111672d9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_01c5111672d9_2 p c fact other
example : check_01c5111672d9_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_01c5111672d9_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_01c5111672d9_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市大综合一体化行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193999e47e526e1
原文
第二条　本市行政区域内推进大综合一体化行政执法及其相关工作，适用本条例。
本条例所称大综合一体化行政执法，是指通过精简执法队伍、调整执法事项、创新执法监管、强化执法监督、统一执法平台等方式，按照整体政府和数字政府理念构建的行政执法体制机制。
地域和事项 · 「本市行政区域内推进大综合一体化行政执法及其相关工作，适用本条例。」
-/
def domain_e4b13ef22c8d_2 : Domain := ⟨"重庆市", "", "推进大综合一体化行政执法及其相关工作", false⟩
def check_e4b13ef22c8d_2 := route domain_e4b13ef22c8d_2
theorem rule_e4b13ef22c8d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e4b13ef22c8d_2 p c fact other = .included ↔ territory domain_e4b13ef22c8d_2 p c ∧
    fact domain_e4b13ef22c8d_2.subject = .yes ∧ (domain_e4b13ef22c8d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e4b13ef22c8d_2 p c fact other
example : check_e4b13ef22c8d_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_e4b13ef22c8d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e4b13ef22c8d_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市大足石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c3a374ae132a
原文
第十九条　大足石刻保护范围内，除本条例第十八条规定的禁止性行为以外，还禁止下列行为：
（一）刻划、涂污、张贴、攀爬，或者以其他形式损坏文物；
（二）燃放烟花爆竹；
（三）在非指定地点燃烧香蜡纸烛；
（四）打井、修渠；
（五）在无吸烟标志区域内吸烟；
（六）在禁止闪光标志区域内闪光拍摄。
提倡和引导使用电子香烛。
分项禁止 · 「大足石刻保护范围内，除本条例第十八条规定的禁止性行为以外，还禁止下列行为：」
-/
def check_b84bd87824c1_19 := review .prohibition 6
theorem rule_b84bd87824c1_19 (xs : List Item) :
    check_b84bd87824c1_19 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_b84bd87824c1_19 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_b84bd87824c1_19 (List.replicate 6 .no) = .clear := by decide
example : check_b84bd87824c1_19 (List.replicate 6 .unknown) = .pending := by decide
example : check_b84bd87824c1_19 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文
第三十八条　天然气用户应当遵守下列规定：
（一）按照安全用气规则使用天然气和天然气燃烧器具；
（二）使用质量合格的天然气燃烧器具，实行强制性产品认证制度的天然气燃烧器具应当符合强制性产品认证管理要求；
（三）及时更换国家明令淘汰或者使用年限已届满的天然气燃烧器具、连接管等；
（四）委托符合条件的人员安装、维修天然气燃烧器具；
（五）及时整改户内安全隐患；
（六）按照供用气合同约定支付天然气气费。
天然气单位用户应当建立健全安全管理制度，定期对操作维护人员进行天然气安全知识和操作技能培训，对本单位使用的天然气燃烧器具进行安全检查。
分项义务 · 「天然气用户应当遵守下列规定：」
-/
def check_bb459f0b56b4_38 := review .obligation 6
theorem rule_bb459f0b56b4_38 (xs : List Item) :
    check_bb459f0b56b4_38 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_bb459f0b56b4_38 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_bb459f0b56b4_38 (List.replicate 6 .yes) = .clear := by decide
example : check_bb459f0b56b4_38 (List.replicate 6 .unknown) = .pending := by decide
example : check_bb459f0b56b4_38 (List.replicate 5 .no) = .wrongCount := by decide

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文
第四十九条　任何单位和个人不得有下列危害天然气设施的行为：
（一）侵占，毁损，擅自拆除、移动或者改动天然气设施；
（二）盗窃、哄抢天然气设施；
（三）向天然气设施倾倒、排放腐蚀性物质；
（四）在天然气管道穿越河流的标志区域内抛锚或者进行危及天然气管道安全的作业；
（五）移动、覆盖、涂改、拆除、损坏天然气设施的保护装置；
（六）毁损、覆盖、涂改、擅自拆除或者移动天然气设施安全警示标志；
（七）其他危害天然气设施的行为。
分项禁止 · 「任何单位和个人不得有下列危害天然气设施的行为：」
-/
def check_bb459f0b56b4_49 := review .prohibition 7
theorem rule_bb459f0b56b4_49 (xs : List Item) :
    check_bb459f0b56b4_49 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_bb459f0b56b4_49 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_bb459f0b56b4_49 (List.replicate 7 .no) = .clear := by decide
example : check_bb459f0b56b4_49 (List.replicate 7 .unknown) = .pending := by decide
example : check_bb459f0b56b4_49 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文
第十九条　生产经营单位的安全生产管理机构以及安全生产管理人员应当履行下列职责：
（一）组织或者参与拟订本单位安全生产规章制度、操作规程和生产安全事故应急救援预案；
（二）组织或者参与本单位安全生产教育和培训，如实记录安全生产教育和培训情况；
（三）组织开展危险源辨识和评估，督促落实本单位重大危险源的安全管理措施；
（四）组织或者参与本单位应急救援演练；
（五）检查本单位的安全生产状况，及时排查生产安全事故隐患，提出改进安全生产管理的建议；
（六）制止和纠正违章指挥、强令冒险作业、违反操作规程的行为；
（七）督促落实本单位安全生产整改措施；
（八）法律、法规规定的其他安全生产职责。
分项义务 · 「生产经营单位的安全生产管理机构以及安全生产管理人员应当履行下列职责：」
-/
def check_a76a38920ba6_19 := review .obligation 8
theorem rule_a76a38920ba6_19 (xs : List Item) :
    check_a76a38920ba6_19 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_a76a38920ba6_19 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_a76a38920ba6_19 (List.replicate 8 .yes) = .clear := by decide
example : check_a76a38920ba6_19 (List.replicate 8 .unknown) = .pending := by decide
example : check_a76a38920ba6_19 (List.replicate 7 .no) = .wrongCount := by decide

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文
第二十条　生产经营单位设置技术机构或者配备技术人员的，其技术机构以及技术人员应当履行下列职责：
（一）参与制定并实施本单位安全技术操作规程、作业规范、技术标准；
（二）组织制定并实施重大危险源的管理方案和危险作业技术措施、应急救援技术措施；
（三）发现生产经营中可能出现的安全技术问题并及时处理，对不能现场解决的，采取必要的安全防护措施；
（四）法律、法规规定的其他安全生产职责。
分项义务 · 「生产经营单位设置技术机构或者配备技术人员的，其技术机构以及技术人员应当履行下列职责：」
-/
def check_a76a38920ba6_20 := review .obligation 4
theorem rule_a76a38920ba6_20 (xs : List Item) :
    check_a76a38920ba6_20 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_a76a38920ba6_20 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_a76a38920ba6_20 (List.replicate 4 .yes) = .clear := by decide
example : check_a76a38920ba6_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_a76a38920ba6_20 (List.replicate 3 .no) = .wrongCount := by decide

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文
第二十六条　车站、码头、机场、歌舞厅、影剧院、体育场（馆）、宾馆、饭店、商场、集贸市场、旅游景区、游乐场所、网吧、酒吧等公众聚集的经营场所，以及地下经营场所和室内体验、竞技类新业态，其生产经营单位应当遵守下列规定：
（一）按照有关规定设置安全出口和疏散通道并确保畅通；
（二）按照有关规定设置安全警示标志，配备应急广播、应急照明设施、安全监控系统等并确保完好有效，地下经营场所的生产经营单位还应当配备机械通风系统或者空气调节装置；
（三）制定生产安全事故应急救援预案，配备应急救援人员，组织应急救援演练；
（四）有关责任人掌握应急救援预案，知晓安全出口和疏散通道的位置以及本岗位的应急救援职责，熟练使用应急器材；
（五）经营场所实际容纳的人员不得超过规定的容纳人数。
分项义务 · 「车站、码头、机场、歌舞厅、影剧院、体育场（馆）、宾馆、饭店、商场、集贸市场、旅游景区、游乐场所、网吧、酒吧等公众聚集的经营场所，以及地下经营场所和室内体验、竞技类新业态，其生产经营单位应当遵守下列规定：」
-/
def check_a76a38920ba6_26 := review .obligation 5
theorem rule_a76a38920ba6_26 (xs : List Item) :
    check_a76a38920ba6_26 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_a76a38920ba6_26 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_a76a38920ba6_26 (List.replicate 5 .yes) = .clear := by decide
example : check_a76a38920ba6_26 (List.replicate 5 .unknown) = .pending := by decide
example : check_a76a38920ba6_26 (List.replicate 4 .no) = .wrongCount := by decide

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文
第三十九条　生产经营单位的从业人员应当履行下列义务：
（一）严格落实岗位安全责任，遵守本单位的安全生产规章制度和操作规程，服从管理，正确佩戴和使用劳动防护用品；
（二）接受安全生产教育和培训，参加应急救援演练，掌握工作所需的安全生产知识，提高安全生产技能，增强事故预防和应急处理能力；
（三）发现事故隐患或者其他不安全因素，应当立即向现场管理人员或者本单位负责人报告；
（四）发生生产安全事故时，应当及时报告并按相关规定处置，紧急撤离时服从现场统一指挥；
（五）配合安全生产监督检查、生产安全事故调查，如实提供有关情况；
（六）法律、法规规定的其他义务。
分项义务 · 「生产经营单位的从业人员应当履行下列义务：」
-/
def check_a76a38920ba6_39 := review .obligation 6
theorem rule_a76a38920ba6_39 (xs : List Item) :
    check_a76a38920ba6_39 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_a76a38920ba6_39 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_a76a38920ba6_39 (List.replicate 6 .yes) = .clear := by decide
example : check_a76a38920ba6_39 (List.replicate 6 .unknown) = .pending := by decide
example : check_a76a38920ba6_39 (List.replicate 5 .no) = .wrongCount := by decide

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文
第八条　代表应当履行下列义务：
（一）模范地遵守宪法、法律和法规，保守国家秘密，在自己参加的生产、工作和社会活动中，协助宪法、法律和法规的实施；
（二）按时出席本级人民代表大会会议，认真审议各项议案、报告和其他议题，发表意见，参加选举和表决，遵守会议纪律，做好会议期间的各项工作；
（三）带头宣传贯彻本级人民代表大会会议精神；
（四）积极参加统一组织的视察、专题调研、执法检查等履职活动；
（五）加强履职学习和调查研究，不断提高履职能力；
（六）与原选区选民或者原选举单位和人民群众保持密切联系，听取和反映他们的意见和要求，努力为人民服务；
（七）带头践行社会主义核心价值观，铸牢中华民族共同体意识，自觉遵守社会公德，廉洁自律，公道正派，勤勉尽责；
（八）法律、法规规定的其他义务。
分项义务 · 「代表应当履行下列义务：」
-/
def check_a75e051f3c19_8 := review .obligation 8
theorem rule_a75e051f3c19_8 (xs : List Item) :
    check_a75e051f3c19_8 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_a75e051f3c19_8 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_a75e051f3c19_8 (List.replicate 8 .yes) = .clear := by decide
example : check_a75e051f3c19_8 (List.replicate 8 .unknown) = .pending := by decide
example : check_a75e051f3c19_8 (List.replicate 7 .no) = .wrongCount := by decide

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文
第七十三条　代表有下列情形之一的，暂时停止执行代表职务，由代表资格审查委员会向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团报告：
（一）因刑事案件被羁押正在受侦查、起诉、审判的；
（二）被依法判处管制、拘役或者有期徒刑而没有附加剥夺政治权利，正在服刑的。
对属于前款第一项情形的代表，由市、区县（自治县）人民代表大会主席团或者常务委员会作出许可，乡、民族乡、镇的人民代表大会或者闭会期间的乡、民族乡、镇的人民代表大会主席团接到有关机关的报告，其代表职务暂时停止执行。
第一款所列情形消失后，有关机关应当立即报告本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团。
第一款所列情形在代表任期内消失后，恢复其执行代表职务，但代表资格终止者除外。
代表被依法暂时停止执行代表职务或者在任期内恢复其执行代表职务，由本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团通知代表本人，并通知原选区或者原选举单位。
列举情形之一 · 「代表有下列情形之一的，暂时停止执行代表职务，由代表资格审查委员会向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团报告：」
-/
def check_a75e051f3c19_73 := review .alternative 2
theorem rule_a75e051f3c19_73 (xs : List Item) :
    check_a75e051f3c19_73 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_a75e051f3c19_73 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_a75e051f3c19_73 (List.replicate 2 .no) = .clear := by decide
example : check_a75e051f3c19_73 (List.replicate 2 .unknown) = .pending := by decide
example : check_a75e051f3c19_73 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文
第七十五条　代表有下列情形之一的，其代表资格终止：
（一）迁出或者调离本行政区域的；
（二）辞职或者责令辞职被接受的；
（三）未经批准两次不出席本级人民代表大会会议的；
（四）被罢免的；
（五）丧失中华人民共和国国籍的；
（六）依照法律被剥夺政治权利的；
（七）丧失行为能力的。
代表去世的，其代表资格自然终止。
市、区县（自治县）人民代表大会代表资格的终止，由代表资格审查委员会报本级人民代表大会常务委员会公告。
乡、民族乡、镇的人民代表大会代表资格的终止，由代表资格审查委员会报本级人民代表大会公告。
列举情形之一 · 「代表有下列情形之一的，其代表资格终止：」
-/
def check_a75e051f3c19_75 := review .alternative 7
theorem rule_a75e051f3c19_75 (xs : List Item) :
    check_a75e051f3c19_75 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_a75e051f3c19_75 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_a75e051f3c19_75 (List.replicate 7 .no) = .clear := by decide
example : check_a75e051f3c19_75 (List.replicate 7 .unknown) = .pending := by decide
example : check_a75e051f3c19_75 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《重庆市实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b60315840008
原文
第二条　本办法适用于本市行政区域内的公共文化服务及其保障活动。
地域和事项 · 「本办法适用于本市行政区域内的公共文化服务及其保障活动。」
-/
def domain_e5e70d0fa486_2 : Domain := ⟨"重庆市", "", "的公共文化服务及其保障活动", false⟩
def check_e5e70d0fa486_2 := route domain_e5e70d0fa486_2
theorem rule_e5e70d0fa486_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e5e70d0fa486_2 p c fact other = .included ↔ territory domain_e5e70d0fa486_2 p c ∧
    fact domain_e5e70d0fa486_2.subject = .yes ∧ (domain_e5e70d0fa486_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e5e70d0fa486_2 p c fact other
example : check_e5e70d0fa486_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_e5e70d0fa486_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e5e70d0fa486_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b60315840008
原文
第二十二条　公众使用公共文化设施，参加公共文化活动，应当遵守法律法规的规定，遵守公共秩序和公共文化设施管理单位的管理制度，不得有下列行为：
（一）损毁、破坏公共文化设施设备和物品；
（二）从事违背公序良俗的活动；
（三）违反环境保护、治安管理等法律法规的规定，实施影响他人正常工作、学习、生活的行为；
（四）法律、法规禁止的其他行为。
对破坏公共文化设施或者扰乱公共文化服务秩序的，公共文化设施管理单位工作人员有权予以劝阻、制止；经劝阻、制止无效的，可以停止为其提供服务。
分项禁止 · 「公众使用公共文化设施，参加公共文化活动，应当遵守法律法规的规定，遵守公共秩序和公共文化设施管理单位的管理制度，不得有下列行为：」
-/
def check_e5e70d0fa486_22 := review .prohibition 4
theorem rule_e5e70d0fa486_22 (xs : List Item) :
    check_e5e70d0fa486_22 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_e5e70d0fa486_22 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_e5e70d0fa486_22 (List.replicate 4 .no) = .clear := by decide
example : check_e5e70d0fa486_22 (List.replicate 4 .unknown) = .pending := by decide
example : check_e5e70d0fa486_22 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《重庆市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdae5fb2bab
原文
第四条　农业技术推广应当遵循下列原则：
（一）有利于农业和农村经济的发展；
（二）尊重生产经营组织和农业劳动者的意愿；
（三）因地制宜，经过试验、示范；
（四）国家、农村集体经济组织扶持；
（五）实行农业技术推广机构、科研单位、有关院校与群众性科技组织、科技人员、农业劳动者相结合；
（六）讲求农业生产的经济效益、社会效益和生态效益。
分项义务 · 「农业技术推广应当遵循下列原则：」
-/
def check_103868b70616_4 := review .obligation 6
theorem rule_103868b70616_4 (xs : List Item) :
    check_103868b70616_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_103868b70616_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_103868b70616_4 (List.replicate 6 .yes) = .clear := by decide
example : check_103868b70616_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_103868b70616_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《重庆市实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca23d366a07e5
原文
第二十六条　土地经营权受让方应当依法保护和合理利用土地。土地经营权受让方不得实施下列行为：
（一）未经依法批准改变土地的原农业用途；
（二）占用永久基本农田发展林果业和挖塘养鱼；
（三）闲置、抛荒耕地；
（四）占用耕地建窑、建坟或者擅自在耕地上建房、挖砂、采石、采矿、取土等；
（五）法律、行政法规禁止的其他行为。
分项禁止 · 「土地经营权受让方不得实施下列行为：」
-/
def check_209bd84f4ce5_26 := review .prohibition 5
theorem rule_209bd84f4ce5_26 (xs : List Item) :
    check_209bd84f4ce5_26 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_209bd84f4ce5_26 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_209bd84f4ce5_26 (List.replicate 5 .no) = .clear := by decide
example : check_209bd84f4ce5_26 (List.replicate 5 .unknown) = .pending := by decide
example : check_209bd84f4ce5_26 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《重庆市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ba5826b5657d
原文
第二条　本市行政区域内农民专业合作社的设立、运行、终止以及有关指导、扶持和服务等活动，适用本办法。
地域和事项 · 「本市行政区域内农民专业合作社的设立、运行、终止以及有关指导、扶持和服务等活动，适用本办法。」
-/
def domain_e7d876fb22de_2 : Domain := ⟨"重庆市", "", "农民专业合作社的设立、运行、终止以及有关指导、扶持和服务等活动", false⟩
def check_e7d876fb22de_2 := route domain_e7d876fb22de_2
theorem rule_e7d876fb22de_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e7d876fb22de_2 p c fact other = .included ↔ territory domain_e7d876fb22de_2 p c ∧
    fact domain_e7d876fb22de_2.subject = .yes ∧ (domain_e7d876fb22de_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e7d876fb22de_2 p c fact other
example : check_e7d876fb22de_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_e7d876fb22de_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e7d876fb22de_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019172d314cb6ba0
原文
第二条　本办法适用于本市行政区域内家庭暴力的预防、处置以及受害人救助等相关活动。
本办法所称家庭暴力，是指家庭成员之间实施的身体、精神等侵害行为，主要包括：
（一）殴打、残害、冻饿等人身伤害行为；
（二）禁闭、捆绑、限制正常社会交往等限制人身自由行为；
（三）经常性谩骂、侮辱、诽谤、恐吓、威胁、跟踪、骚扰、散布隐私、人格贬损等精神侵害行为；
（四）强迫发生性行为等性侵害行为；
（五）实施非正常经济控制、剥夺财物等经济侵害行为；
（六）法律法规规定的其他家庭暴力行为。
通过网络等手段实施前款第三项、第五项、第六项等侵害行为的，属于家庭暴力。
地域和事项 · 「本办法适用于本市行政区域内家庭暴力的预防、处置以及受害人救助等相关活动。」
-/
def domain_dc0456dfb0b0_2 : Domain := ⟨"重庆市", "", "家庭暴力的预防、处置以及受害人救助等相关活动", false⟩
def check_dc0456dfb0b0_2 := route domain_dc0456dfb0b0_2
theorem rule_dc0456dfb0b0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dc0456dfb0b0_2 p c fact other = .included ↔ territory domain_dc0456dfb0b0_2 p c ∧
    fact domain_dc0456dfb0b0_2.subject = .yes ∧ (domain_dc0456dfb0b0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dc0456dfb0b0_2 p c fact other
example : check_dc0456dfb0b0_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_dc0456dfb0b0_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dc0456dfb0b0_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019172d314cb6ba0
原文
第七条　市、区县（自治县）人民政府负责妇女儿童工作的机构，负责组织、协调、指导、督促有关部门开展反家庭暴力工作，履行下列职责：
（一）组织开展反家庭暴力法律法规的宣传和实施工作；
（二）建立反家庭暴力工作联席会议制度，推动多部门研究解决反家庭暴力工作中的重大事项、重大问题；
（三）对未依法履行反家庭暴力职责的相关部门提出督促处理意见，必要时提请同级人民政府开展督查；
（四）组织开展反家庭暴力信息采集、统计监测等工作，建立健全反家庭暴力信息共享制度；
（五）推动建立健全反家庭暴力维权服务机制；
（六）按照有关规定表彰、奖励在反家庭暴力工作中成绩显著的单位和个人；
（七）组织开展反家庭暴力的其他相关工作。
分项义务 · 「市、区县（自治县）人民政府负责妇女儿童工作的机构，负责组织、协调、指导、督促有关部门开展反家庭暴力工作，履行下列职责：」
-/
def check_dc0456dfb0b0_7 := review .obligation 7
theorem rule_dc0456dfb0b0_7 (xs : List Item) :
    check_dc0456dfb0b0_7 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_dc0456dfb0b0_7 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_dc0456dfb0b0_7 (List.replicate 7 .yes) = .clear := by decide
example : check_dc0456dfb0b0_7 (List.replicate 7 .unknown) = .pending := by decide
example : check_dc0456dfb0b0_7 (List.replicate 6 .no) = .wrongCount := by decide

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文
第三十五条　执法检查组应当提出执法检查报告，经主任会议决定，提请人大常委会会议审议。
执法检查报告应当包括下列内容：
（一）对所检查的法律、法规或者相关法律制度实施情况进行评价，提出执法中存在的问题和改进执法工作的建议；
（二）对有关法律、法规或者相关法律制度修改完善的建议等。
分项义务 · 「执法检查报告应当包括下列内容：」
-/
def check_5da8a2c44507_35 := review .obligation 2
theorem rule_5da8a2c44507_35 (xs : List Item) :
    check_5da8a2c44507_35 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_5da8a2c44507_35 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_5da8a2c44507_35 (List.replicate 2 .yes) = .clear := by decide
example : check_5da8a2c44507_35 (List.replicate 2 .unknown) = .pending := by decide
example : check_5da8a2c44507_35 (List.replicate 1 .no) = .wrongCount := by decide

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文
第四十七条　有下列情形之一，属于致人精神损害造成严重后果：
（一）受害人死亡、伤残或者产生严重疾病不能治愈的；
（二）受害人被羁押一年以上或者被判处一年以上刑罚的，但是，缓刑除外；
（三）受害人名誉权、荣誉权受到严重损害给其家庭、生活或者工作造成严重不利后果的；
（四）其他导致受害人产生严重生理痛苦和心理痛苦的情形。
列举情形之一 · 「有下列情形之一，属于致人精神损害造成严重后果：」
-/
def check_c9128369c006_47 := review .alternative 4
theorem rule_c9128369c006_47 (xs : List Item) :
    check_c9128369c006_47 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_c9128369c006_47 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_c9128369c006_47 (List.replicate 4 .no) = .clear := by decide
example : check_c9128369c006_47 (List.replicate 4 .unknown) = .pending := by decide
example : check_c9128369c006_47 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《重庆市实施《中华人民共和国国旗法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673c7f4180798
原文
第二条　本市行政区域内国旗的制作、销售、升挂、使用、收回及其管理，适用本办法。
地域和事项 · 「本市行政区域内国旗的制作、销售、升挂、使用、收回及其管理，适用本办法。」
-/
def domain_493407d72339_2 : Domain := ⟨"重庆市", "", "国旗的制作、销售、升挂、使用、收回及其管理", false⟩
def check_493407d72339_2 := route domain_493407d72339_2
theorem rule_493407d72339_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_493407d72339_2 p c fact other = .included ↔ territory domain_493407d72339_2 p c ∧
    fact domain_493407d72339_2.subject = .yes ∧ (domain_493407d72339_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_493407d72339_2 p c fact other
example : check_493407d72339_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_493407d72339_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_493407d72339_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819dea05ac9
原文
第二十一条　教师有下列情形之一的，由所在学校、有关办学单位或者教育行政部门给予行政处分或者解聘：
（一）工作敷衍塞责，无正当理由不完成教育教学任务，给教育教学工作造成损失的；
（二）体罚学生，经教育不改的；
（三）品行不良、侮辱学生，影响恶劣的；
（四）在国家教育考试中，玩忽职守，徇私舞弊的。
教师有前款第二项至第四项所列情形之一，情节严重，涉嫌犯罪的，由司法机关依法处理。
列举情形之一 · 「教师有下列情形之一的，由所在学校、有关办学单位或者教育行政部门给予行政处分或者解聘：」
-/
def check_24fccb016346_21 := review .alternative 4
theorem rule_24fccb016346_21 (xs : List Item) :
    check_24fccb016346_21 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_24fccb016346_21 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_24fccb016346_21 (List.replicate 4 .no) = .clear := by decide
example : check_24fccb016346_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_24fccb016346_21 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《重庆市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4c26a20384
原文
第二条　在本市行政区域内从事水土保持活动，适用本办法。
本办法所称水土保持，是指对自然因素和人为活动造成水土流失所采取的预防和治理措施。
地域和事项 · 「在本市行政区域内从事水土保持活动，适用本办法。」
-/
def domain_8216a44c56b8_2 : Domain := ⟨"重庆市", "", "从事水土保持活动", false⟩
def check_8216a44c56b8_2 := route domain_8216a44c56b8_2
theorem rule_8216a44c56b8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8216a44c56b8_2 p c fact other = .included ↔ territory domain_8216a44c56b8_2 p c ∧
    fact domain_8216a44c56b8_2.subject = .yes ∧ (domain_8216a44c56b8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8216a44c56b8_2 p c fact other
example : check_8216a44c56b8_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_8216a44c56b8_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8216a44c56b8_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b072096c64140
原文
第二条　本市行政区域内职业学校教育、职业培训及其相关管理与服务活动，适用本办法。
地域和事项 · 「本市行政区域内职业学校教育、职业培训及其相关管理与服务活动，适用本办法。」
-/
def domain_7886f47ea6fe_2 : Domain := ⟨"重庆市", "", "职业学校教育、职业培训及其相关管理与服务活动", false⟩
def check_7886f47ea6fe_2 := route domain_7886f47ea6fe_2
theorem rule_7886f47ea6fe_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7886f47ea6fe_2 p c fact other = .included ↔ territory domain_7886f47ea6fe_2 p c ∧
    fact domain_7886f47ea6fe_2.subject = .yes ∧ (domain_7886f47ea6fe_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7886f47ea6fe_2 p c fact other
example : check_7886f47ea6fe_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_7886f47ea6fe_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7886f47ea6fe_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
