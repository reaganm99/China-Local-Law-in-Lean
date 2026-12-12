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

/- 《湖北省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019614a170082641
原文
第二十二条　协商代表应当履行下列职责：
（一）收集和提供与集体协商有关的真实情况和资料，参加集体协商；
（二）征求本方人员意见，及时向本方人员公布协商情况，回答本方人员询问；
（三）代表本方参加集体协商争议的处理；
（四）监督集体合同的履行；
（五）遵守集体协商双方约定的纪律，保守协商过程中知悉的商业秘密；
（六）法律、法规规定的其他职责。
分项义务 · 「协商代表应当履行下列职责：」
-/
def check_a22c73038ed0_22 := review .obligation 6
theorem rule_a22c73038ed0_22 (xs : List Item) :
    check_a22c73038ed0_22 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_a22c73038ed0_22 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_a22c73038ed0_22 (List.replicate 6 .yes) = .clear := by decide
example : check_a22c73038ed0_22 (List.replicate 6 .unknown) = .pending := by decide
example : check_a22c73038ed0_22 (List.replicate 5 .no) = .wrongCount := by decide

/- 《湖北省雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb155d8aa63e8
原文
第二条　本省行政区域内防御雷电灾害及其相关活动，适用本条例。
本条例所称雷电灾害防御（以下简称防雷），是指对雷电灾害进行研究、监测、预警预报、防雷知识宣传教育，以及采用防雷装置，避免或者减轻雷电灾害的活动。
地域和事项 · 「本省行政区域内防御雷电灾害及其相关活动，适用本条例。」
-/
def domain_0be4e1b69f9a_2 : Domain := ⟨"湖北省", "", "防御雷电灾害及其相关活动", false⟩
def check_0be4e1b69f9a_2 := route domain_0be4e1b69f9a_2
theorem rule_0be4e1b69f9a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0be4e1b69f9a_2 p c fact other = .included ↔ territory domain_0be4e1b69f9a_2 p c ∧
    fact domain_0be4e1b69f9a_2.subject = .yes ∧ (domain_0be4e1b69f9a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0be4e1b69f9a_2 p c fact other
example : check_0be4e1b69f9a_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_0be4e1b69f9a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0be4e1b69f9a_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a4985220
原文
第二条　本省行政区域内非物质文化遗产的保护、保存工作，适用本条例。
地域和事项 · 「本省行政区域内非物质文化遗产的保护、保存工作，适用本条例。」
-/
def domain_2bdfbe7f95fd_2 : Domain := ⟨"湖北省", "", "非物质文化遗产的保护、保存工作", false⟩
def check_2bdfbe7f95fd_2 := route domain_2bdfbe7f95fd_2
theorem rule_2bdfbe7f95fd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2bdfbe7f95fd_2 p c fact other = .included ↔ territory domain_2bdfbe7f95fd_2 p c ∧
    fact domain_2bdfbe7f95fd_2.subject = .yes ∧ (domain_2bdfbe7f95fd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2bdfbe7f95fd_2 p c fact other
example : check_2bdfbe7f95fd_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_2bdfbe7f95fd_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2bdfbe7f95fd_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a4985220
原文
第三十三条　非物质文化遗产代表性项目的代表性传承人应当履行下列义务：
（一）采取收徒、培训、办学等方式传授技艺，培养新传承人；
（二）妥善整理、保存相关的实物、资料；
（三）配合有关部门进行非物质文化遗产调查；
（四）参与非物质文化遗产公益性宣传。
分项义务 · 「非物质文化遗产代表性项目的代表性传承人应当履行下列义务：」
-/
def check_2bdfbe7f95fd_33 := review .obligation 4
theorem rule_2bdfbe7f95fd_33 (xs : List Item) :
    check_2bdfbe7f95fd_33 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_2bdfbe7f95fd_33 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_2bdfbe7f95fd_33 (List.replicate 4 .yes) = .clear := by decide
example : check_2bdfbe7f95fd_33 (List.replicate 4 .unknown) = .pending := by decide
example : check_2bdfbe7f95fd_33 (List.replicate 3 .no) = .wrongCount := by decide

/- 《湖北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a4985220
原文
第三十五条　非物质文化遗产代表性项目的保护单位应当履行下列职责：
（一）全面收集该项目的实物、资料，并登记、整理、建档，妥善保存；
（二）为该项目的传承及相关活动提供必要条件；
（三）有效保护该项目相关的场所；
（四）积极开展该项目的展示活动；
（五）向当地人民政府文化主管部门报告项目保护实施情况，并接受监督。
分项义务 · 「非物质文化遗产代表性项目的保护单位应当履行下列职责：」
-/
def check_2bdfbe7f95fd_35 := review .obligation 5
theorem rule_2bdfbe7f95fd_35 (xs : List Item) :
    check_2bdfbe7f95fd_35 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2bdfbe7f95fd_35 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2bdfbe7f95fd_35 (List.replicate 5 .yes) = .clear := by decide
example : check_2bdfbe7f95fd_35 (List.replicate 5 .unknown) = .pending := by decide
example : check_2bdfbe7f95fd_35 (List.replicate 4 .no) = .wrongCount := by decide

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文
第二条　本条例适用于本省行政区域内未成年人犯罪的预防。
地域和事项 · 「本条例适用于本省行政区域内未成年人犯罪的预防。」
-/
def domain_cfc90dae5a2f_2 : Domain := ⟨"湖北省", "", "未成年人犯罪的预防", false⟩
def check_cfc90dae5a2f_2 := route domain_cfc90dae5a2f_2
theorem rule_cfc90dae5a2f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cfc90dae5a2f_2 p c fact other = .included ↔ territory domain_cfc90dae5a2f_2 p c ∧
    fact domain_cfc90dae5a2f_2.subject = .yes ∧ (domain_cfc90dae5a2f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cfc90dae5a2f_2 p c fact other
example : check_cfc90dae5a2f_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_cfc90dae5a2f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cfc90dae5a2f_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文
第五条　县级以上人民政府在预防未成年人犯罪工作方面履行下列职责：
（一）将预防未成年人犯罪工作纳入本级国民经济和社会发展规划，制定预防未成年人犯罪工作规划和年度实施计划；
（二）组织开展预防未成年人犯罪工作；
（三）为预防未成年人犯罪工作提供政策支持和保障，将相关经费纳入本级财政预算；
（四）组织开展监测评估、执法检查等；
（五）组织开展预防未成年人犯罪宣传教育；
（六）其他预防未成年人犯罪工作职责。
乡镇人民政府、街道办事处依法做好本辖区内的预防未成年人犯罪工作。
村（居）民委员会在乡镇人民政府、街道办事处指导下，依法做好预防未成年人犯罪有关工作。
分项义务 · 「县级以上人民政府在预防未成年人犯罪工作方面履行下列职责：」
-/
def check_cfc90dae5a2f_5 := review .obligation 6
theorem rule_cfc90dae5a2f_5 (xs : List Item) :
    check_cfc90dae5a2f_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_cfc90dae5a2f_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_cfc90dae5a2f_5 (List.replicate 6 .yes) = .clear := by decide
example : check_cfc90dae5a2f_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_cfc90dae5a2f_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《湖北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d117157dad
原文
第二条　本省行政区域内的风景名胜区的设立、规划、保护、管理和服务，适用本条例。
本条例所称风景名胜区，是指经依法设立，具有观赏、文化或者科学价值，自然景观、人文景观比较集中，环境优美，可供公众游览或者进行文化、科学活动的区域。
地域和事项 · 「本省行政区域内的风景名胜区的设立、规划、保护、管理和服务，适用本条例。」
-/
def domain_bb41621a16cb_2 : Domain := ⟨"湖北省", "", "的风景名胜区的设立、规划、保护、管理和服务", false⟩
def check_bb41621a16cb_2 := route domain_bb41621a16cb_2
theorem rule_bb41621a16cb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bb41621a16cb_2 p c fact other = .included ↔ territory domain_bb41621a16cb_2 p c ∧
    fact domain_bb41621a16cb_2.subject = .yes ∧ (domain_bb41621a16cb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bb41621a16cb_2 p c fact other
example : check_bb41621a16cb_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_bb41621a16cb_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bb41621a16cb_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文
第二十九条　食用农产品集中交易市场（含批发市场、零售市场）开办者应当履行下列职责：
（一）建立健全食用农产品质量安全管理制度，配备食品安全管理人员，组织食品安全知识培训，开展日常检查工作；
（二）按照食用农产品类别实行分区销售，保证销售和贮存食用农产品的环境、设施、设备等符合食品安全要求；
（三）建立食用农产品入场销售者档案，记录入场销售者基本信息，留存入场销售者的身份证明资料，档案或者证明资料保存期限不少于销售者停止销售后的六个月；
（四）查验入场销售食用农产品的产地证明、购货凭证或者采购协议等来源证明和质量合格证明文件；
（五）印制并督促入场销售者使用格式统一的销售凭证；
（六）在市场醒目位置设置信息公示栏，公示食品安全管理制度、食用农产品检验结果、不合格食用农产品处理情况、投诉举报电话等信息。
食用农产品批发市场开办者，除履行前款规定的职责外，还应当与入场销售者签订食用农产品质量安全协议，明确双方食用农产品质量安全权利义务；未签订食用农产品质量安全协议的，不得进入批发市场进行销售。
分项义务 · 「食用农产品集中交易市场（含批发市场、零售市场）开办者应当履行下列职责：」
-/
def check_73230c315ebb_29 := review .obligation 6
theorem rule_73230c315ebb_29 (xs : List Item) :
    check_73230c315ebb_29 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_73230c315ebb_29 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_73230c315ebb_29 (List.replicate 6 .yes) = .clear := by decide
example : check_73230c315ebb_29 (List.replicate 6 .unknown) = .pending := by decide
example : check_73230c315ebb_29 (List.replicate 5 .no) = .wrongCount := by decide

/- 《湖北省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855288326e261f
原文
第二条　本条例适用于本省行政区域内高速公路的规划、投资、建设、养护、经营、使用和管理。
地域和事项 · 「本条例适用于本省行政区域内高速公路的规划、投资、建设、养护、经营、使用和管理。」
-/
def domain_b3ba3e7c2f82_2 : Domain := ⟨"湖北省", "", "高速公路的规划、投资、建设、养护、经营、使用和管理", false⟩
def check_b3ba3e7c2f82_2 := route domain_b3ba3e7c2f82_2
theorem rule_b3ba3e7c2f82_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b3ba3e7c2f82_2 p c fact other = .included ↔ territory domain_b3ba3e7c2f82_2 p c ∧
    fact domain_b3ba3e7c2f82_2.subject = .yes ∧ (domain_b3ba3e7c2f82_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b3ba3e7c2f82_2 p c fact other
example : check_b3ba3e7c2f82_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_b3ba3e7c2f82_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b3ba3e7c2f82_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《神农架国家公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dc70db52a1
原文
第三十二条　在神农架国家公园各分区内开展活动，应当遵守下列规定：
（一）严格保护区内，禁止建设任何生产经营设施；
（二）生态保育区内，允许建设必要的保护和科研监测的建筑物和构筑物，禁止建设生产经营设施；
（三）游憩展示区内，经批准允许建设必要的餐饮、游憩、住宿等基础设施，开展参观、旅游等活动，禁止进行大规模开发，禁止建设污染环境、破坏资源和景观的生产经营设施，禁止开展与保护方向不一致的参观、旅游等活动；
（四）传统利用区内禁止从事对自然生态系统有影响的生产经营活动。
分项义务 · 「在神农架国家公园各分区内开展活动，应当遵守下列规定：」
-/
def check_c51764d30e3d_32 := review .obligation 4
theorem rule_c51764d30e3d_32 (xs : List Item) :
    check_c51764d30e3d_32 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_c51764d30e3d_32 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_c51764d30e3d_32 (List.replicate 4 .yes) = .clear := by decide
example : check_c51764d30e3d_32 (List.replicate 4 .unknown) = .pending := by decide
example : check_c51764d30e3d_32 (List.replicate 3 .no) = .wrongCount := by decide

end LocalLaw.Supplement
