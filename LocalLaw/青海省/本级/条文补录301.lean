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

/- 《青海省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe30df340eb1
原文
第二条　本省行政区域内专利的促进与保护及其相关活动，适用本条例。
地域和事项 · 「本省行政区域内专利的促进与保护及其相关活动，适用本条例。」
-/
def domain_aeb4c8f906f4_2 : Domain := ⟨"青海省", "", "专利的促进与保护及其相关活动", false⟩
def check_aeb4c8f906f4_2 := route domain_aeb4c8f906f4_2
theorem rule_aeb4c8f906f4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_aeb4c8f906f4_2 p c fact other = .included ↔ territory domain_aeb4c8f906f4_2 p c ∧
    fact domain_aeb4c8f906f4_2.subject = .yes ∧ (domain_aeb4c8f906f4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_aeb4c8f906f4_2 p c fact other
example : check_aeb4c8f906f4_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_aeb4c8f906f4_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_aeb4c8f906f4_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c9a63767de
原文
第三条　本省行政区域内中医药医疗、预防、康复、保健、产业、教育、科研、文化、对外交流与合作等活动及其监督管理，适用本条例。
地域和事项 · 「本省行政区域内中医药医疗、预防、康复、保健、产业、教育、科研、文化、对外交流与合作等活动及其监督管理，适用本条例。」
-/
def domain_2856aecad94c_3 : Domain := ⟨"青海省", "", "中医药医疗、预防、康复、保健、产业、教育、科研、文化、对外交流与合作等活动及其监督管理", false⟩
def check_2856aecad94c_3 := route domain_2856aecad94c_3
theorem rule_2856aecad94c_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2856aecad94c_3 p c fact other = .included ↔ territory domain_2856aecad94c_3 p c ∧
    fact domain_2856aecad94c_3.subject = .yes ∧ (domain_2856aecad94c_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_2856aecad94c_3 p c fact other
example : check_2856aecad94c_3 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_2856aecad94c_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2856aecad94c_3 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332e1f24a0f63
原文
第二十九条　乡、民族乡、镇人民代表大会主席、副主席在本级人民代表大会闭会期间履行下列职责：
（一）联系本级人民代表大会代表，受上级人民代表大会及其常务委员会委托联系在本行政区域内的上级人民代表大会代表，联系代表小组；
（二）根据主席团的安排组织代表开展视察、执法检查、调研等活动；
（三）受理、接待本级人民代表大会代表的来信、来访，反映代表和人民群众对本级人民政府工作的建议、批评和意见；
（四）协助县、乡两级选举委员会做好换届选举的有关服务和组织工作；
（五）督促乡、民族乡、镇人民政府和其他有关组织办理主席团交办的代表议案、建议、批评和意见，对重点督办建议，可以采取组织专题调研、跟踪督办、实地考察、开展满意度测评等方式加强督办；
（六）组织代表参加履职学习；
（七）处理主席团日常工作；
（八）办理上级人民代表大会常务委员会和本级人民代表大会主席团交付的其他事项。
分项义务 · 「乡、民族乡、镇人民代表大会主席、副主席在本级人民代表大会闭会期间履行下列职责：」
-/
def check_9b97a36c3f65_29 := review .obligation 8
theorem rule_9b97a36c3f65_29 (xs : List Item) :
    check_9b97a36c3f65_29 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_9b97a36c3f65_29 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_9b97a36c3f65_29 (List.replicate 8 .yes) = .clear := by decide
example : check_9b97a36c3f65_29 (List.replicate 8 .unknown) = .pending := by decide
example : check_9b97a36c3f65_29 (List.replicate 7 .no) = .wrongCount := by decide

/- 《青海省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ec2bd640847
原文
第二条　本省行政区域内全面实施乡村振兴战略，开展促进乡村产业振兴、人才振兴、文化振兴、生态振兴、组织振兴，推进城乡融合发展等活动，适用本条例。
地域和事项 · 「本省行政区域内全面实施乡村振兴战略，开展促进乡村产业振兴、人才振兴、文化振兴、生态振兴、组织振兴，推进城乡融合发展等活动，适用本条例。」
-/
def domain_442e73224606_2 : Domain := ⟨"青海省", "", "全面实施乡村振兴战略，开展促进乡村产业振兴、人才振兴、文化振兴、生态振兴、组织振兴，推进城乡融合发展等活动", false⟩
def check_442e73224606_2 := route domain_442e73224606_2
theorem rule_442e73224606_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_442e73224606_2 p c fact other = .included ↔ territory domain_442e73224606_2 p c ∧
    fact domain_442e73224606_2.subject = .yes ∧ (domain_442e73224606_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_442e73224606_2 p c fact other
example : check_442e73224606_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_442e73224606_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_442e73224606_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省人民调解工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe01143f19
原文
第五条　人民调解委员会调解民间纠纷，应当遵守下列原则：
（一）依据法律、法规、规章和政策；法律、法规、规章和政策没有明确规定的，依据公平、公正原则和社会主义道德规范；
（二）纠纷双方当事人自愿和平等；
（三）尊重当事人的诉讼权利和向人民政府及其有关部门要求行政处理的权利，不得因未经调解或者调解不成而阻止当事人向人民法院起诉或者申请人民政府及其有关部门裁决。
分项义务 · 「人民调解委员会调解民间纠纷，应当遵守下列原则：」
-/
def check_b40bb51e2733_5 := review .obligation 3
theorem rule_b40bb51e2733_5 (xs : List Item) :
    check_b40bb51e2733_5 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_b40bb51e2733_5 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_b40bb51e2733_5 (List.replicate 3 .yes) = .clear := by decide
example : check_b40bb51e2733_5 (List.replicate 3 .unknown) = .pending := by decide
example : check_b40bb51e2733_5 (List.replicate 2 .no) = .wrongCount := by decide

/- 《青海省人民调解工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe01143f19
原文
第十四条　担任人民调解员应当具备下列条件：
（一）为人公正，联系群众；
（二）在群众中有威信，热心人民调解工作；
（三）有一定法律知识、政策水平和文化水平。
乡、民族乡、镇、街道人民调解委员会委员一般应当有高中以上文化程度。
分项义务 · 「担任人民调解员应当具备下列条件：」
-/
def check_b40bb51e2733_14 := review .obligation 3
theorem rule_b40bb51e2733_14 (xs : List Item) :
    check_b40bb51e2733_14 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_b40bb51e2733_14 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_b40bb51e2733_14 (List.replicate 3 .yes) = .clear := by decide
example : check_b40bb51e2733_14 (List.replicate 3 .unknown) = .pending := by decide
example : check_b40bb51e2733_14 (List.replicate 2 .no) = .wrongCount := by decide

/- 《青海省人民调解工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe01143f19
原文
第十七条　人民调解员调解纠纷必须遵守下列规定：
（一）不得徇私舞弊；
（二）不得对当事人压制、打击报复；
（三）不得侮辱、处罚当事人；
（四）不得泄露当事人的隐私或者商业秘密。
分项义务 · 「人民调解员调解纠纷必须遵守下列规定：」
-/
def check_b40bb51e2733_17 := review .obligation 4
theorem rule_b40bb51e2733_17 (xs : List Item) :
    check_b40bb51e2733_17 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b40bb51e2733_17 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b40bb51e2733_17 (List.replicate 4 .yes) = .clear := by decide
example : check_b40bb51e2733_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_b40bb51e2733_17 (List.replicate 3 .no) = .wrongCount := by decide

/- 《青海省人民调解工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe01143f19
原文
第三十条　调解协议书应当载明下列事项：
（一）双方当事人的基本情况；
（二）纠纷简要事实、争议事项及双方责任；
（三）双方当事人的权利和义务；
（四）履行协议的方式、地点、期限；
（五）当事人签名，调解主持人签名，人民调解委员会印章。
调解协议书由纠纷当事人各执一份，人民调解委员会留存一份。
分项义务 · 「调解协议书应当载明下列事项：」
-/
def check_b40bb51e2733_30 := review .obligation 5
theorem rule_b40bb51e2733_30 (xs : List Item) :
    check_b40bb51e2733_30 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b40bb51e2733_30 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b40bb51e2733_30 (List.replicate 5 .yes) = .clear := by decide
example : check_b40bb51e2733_30 (List.replicate 5 .unknown) = .pending := by decide
example : check_b40bb51e2733_30 (List.replicate 4 .no) = .wrongCount := by decide

/- 《青海省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800cc6a4233
原文
第十三条　协商代表应当履行下列职责：
（一）参加工资集体协商；
（二）及时向本方人员通报协商意向，并征求意见、接受询问；
（三）提供与工资集体协商有关的信息和资料；
（四）代表本方参加工资集体协商争议处理；
（五）监督工资集体合同的履行；
（六）法律法规规定的其他职责。
分项义务 · 「协商代表应当履行下列职责：」
-/
def check_2e4dd505878b_13 := review .obligation 6
theorem rule_2e4dd505878b_13 (xs : List Item) :
    check_2e4dd505878b_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_2e4dd505878b_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_2e4dd505878b_13 (List.replicate 6 .yes) = .clear := by decide
example : check_2e4dd505878b_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_2e4dd505878b_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《青海省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280056e541a6
原文
第二条　本条例适用于本省行政区域内的企业。
地域和事项 · 「本条例适用于本省行政区域内的企业。」
-/
def domain_33061315807e_2 : Domain := ⟨"青海省", "", "的企业", false⟩
def check_33061315807e_2 := route domain_33061315807e_2
theorem rule_33061315807e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_33061315807e_2 p c fact other = .included ↔ territory domain_33061315807e_2 p c ∧
    fact domain_33061315807e_2.subject = .yes ∧ (domain_33061315807e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_33061315807e_2 p c fact other
example : check_33061315807e_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_33061315807e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_33061315807e_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3cb86b0222
原文
第二条　本省行政区域内的优化营商环境工作，适用本条例。
地域和事项 · 「本省行政区域内的优化营商环境工作，适用本条例。」
-/
def domain_b0874dab98fa_2 : Domain := ⟨"青海省", "", "的优化营商环境工作", false⟩
def check_b0874dab98fa_2 := route domain_b0874dab98fa_2
theorem rule_b0874dab98fa_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b0874dab98fa_2 p c fact other = .included ↔ territory domain_b0874dab98fa_2 p c ∧
    fact domain_b0874dab98fa_2.subject = .yes ∧ (domain_b0874dab98fa_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b0874dab98fa_2 p c fact other
example : check_b0874dab98fa_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_b0874dab98fa_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b0874dab98fa_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584d60d0b0fe8
原文
第二条　本省行政区域内促进中小企业发展的活动，适用本条例。
本条例所称中小企业，是指依法设立的，人员规模、经营规模相对较小的企业，包括中型企业、小型企业和微型企业。中型企业、小型企业和微型企业的划分，依据国务院批准的中小企业划分标准确定。
地域和事项 · 「本省行政区域内促进中小企业发展的活动，适用本条例。」
-/
def domain_a8c0584e3717_2 : Domain := ⟨"青海省", "", "促进中小企业发展的活动", false⟩
def check_a8c0584e3717_2 := route domain_a8c0584e3717_2
theorem rule_a8c0584e3717_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a8c0584e3717_2 p c fact other = .included ↔ territory domain_a8c0584e3717_2 p c ∧
    fact domain_a8c0584e3717_2.subject = .yes ∧ (domain_a8c0584e3717_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a8c0584e3717_2 p c fact other
example : check_a8c0584e3717_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_a8c0584e3717_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a8c0584e3717_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332d885490f46
原文
第二条　本条例适用于本省行政区域内的科技成果转化及其相关活动。
本条例所称科技成果转化，是指为提高生产力水平而对科技成果所进行的后续试验、开发、应用、推广直至形成新技术、新工艺、新材料、新产品，发展新产业等活动。
地域和事项 · 「本条例适用于本省行政区域内的科技成果转化及其相关活动。」
-/
def domain_ea0b539ec18d_2 : Domain := ⟨"青海省", "", "的科技成果转化及其相关活动", false⟩
def check_ea0b539ec18d_2 := route domain_ea0b539ec18d_2
theorem rule_ea0b539ec18d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ea0b539ec18d_2 p c fact other = .included ↔ territory domain_ea0b539ec18d_2 p c ∧
    fact domain_ea0b539ec18d_2.subject = .yes ∧ (domain_ea0b539ec18d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ea0b539ec18d_2 p c fact other
example : check_ea0b539ec18d_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_ea0b539ec18d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ea0b539ec18d_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b018f5359d8
原文
第二条　本省行政区域内全民健身活动的开展、服务和保障，全民健身设施的规划、建设、使用和管理，适用本条例。
本条例所称全民健身设施是指用于全民健身活动的建筑物、构筑物、场地和设备，包括公共体育设施、学校体育设施、村（居）民住宅区体育设施、经营性体育设施以及国家机关、企业事业单位和其他组织内部的体育设施。
地域和事项 · 「本省行政区域内全民健身活动的开展、服务和保障，全民健身设施的规划、建设、使用和管理，适用本条例。」
-/
def domain_525242599ec7_2 : Domain := ⟨"青海省", "", "全民健身活动的开展、服务和保障，全民健身设施的规划、建设、使用和管理", false⟩
def check_525242599ec7_2 := route domain_525242599ec7_2
theorem rule_525242599ec7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_525242599ec7_2 p c fact other = .included ↔ territory domain_525242599ec7_2 p c ∧
    fact domain_525242599ec7_2.subject = .yes ∧ (domain_525242599ec7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_525242599ec7_2 p c fact other
example : check_525242599ec7_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_525242599ec7_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_525242599ec7_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f397cf4f3ad7
原文
第二条　本省行政区域内公共信用信息的归集、开放、使用及其管理活动，适用本条例。
地域和事项 · 「本省行政区域内公共信用信息的归集、开放、使用及其管理活动，适用本条例。」
-/
def domain_5798ff94b3e4_2 : Domain := ⟨"青海省", "", "公共信用信息的归集、开放、使用及其管理活动", false⟩
def check_5798ff94b3e4_2 := route domain_5798ff94b3e4_2
theorem rule_5798ff94b3e4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5798ff94b3e4_2 p c fact other = .included ↔ territory domain_5798ff94b3e4_2 p c ∧
    fact domain_5798ff94b3e4_2.subject = .yes ∧ (domain_5798ff94b3e4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5798ff94b3e4_2 p c fact other
example : check_5798ff94b3e4_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_5798ff94b3e4_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5798ff94b3e4_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f397cf4f3ad7
原文
第十七条　归集、开放和使用自然人公共信用信息的，应当遵守下列规定：
（一）征得该自然人同意，但是法律、行政法规另有规定的除外；
（二）公开处理信息的规则；
（三）明示处理信息的目的、方式和范围；
（四）不违反法律、行政法规的规定和双方的约定。
分项义务 · 「归集、开放和使用自然人公共信用信息的，应当遵守下列规定：」
-/
def check_5798ff94b3e4_17 := review .obligation 4
theorem rule_5798ff94b3e4_17 (xs : List Item) :
    check_5798ff94b3e4_17 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_5798ff94b3e4_17 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_5798ff94b3e4_17 (List.replicate 4 .yes) = .clear := by decide
example : check_5798ff94b3e4_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_5798ff94b3e4_17 (List.replicate 3 .no) = .wrongCount := by decide

/- 《青海省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afe643f3dcb
原文
第二条　本省行政区域内公安机关警务辅助人员的招聘使用、职业保障和管理监督，适用本条例。
地域和事项 · 「本省行政区域内公安机关警务辅助人员的招聘使用、职业保障和管理监督，适用本条例。」
-/
def domain_8259e09b21f0_2 : Domain := ⟨"青海省", "", "公安机关警务辅助人员的招聘使用、职业保障和管理监督", false⟩
def check_8259e09b21f0_2 := route domain_8259e09b21f0_2
theorem rule_8259e09b21f0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8259e09b21f0_2 p c fact other = .included ↔ territory domain_8259e09b21f0_2 p c ∧
    fact domain_8259e09b21f0_2.subject = .yes ∧ (domain_8259e09b21f0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8259e09b21f0_2 p c fact other
example : check_8259e09b21f0_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_8259e09b21f0_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8259e09b21f0_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afe643f3dcb
原文
第二十二条　辅警应当履行下列义务：
（一）维护国家的安全、荣誉和利益；
（二）遵守法律法规、国家和本省辅警管理相关规定、公安机关规章制度；
（三）服从公安机关管理，听从人民警察指挥，文明履职，规范执勤；
（四）严守工作纪律，保守国家秘密和工作秘密；
（五）恪守职业道德，遵守社会公德，尊重民族风俗习惯；
（六）法律法规规定和劳动合同约定的其他义务。
分项义务 · 「辅警应当履行下列义务：」
-/
def check_8259e09b21f0_22 := review .obligation 6
theorem rule_8259e09b21f0_22 (xs : List Item) :
    check_8259e09b21f0_22 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_8259e09b21f0_22 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_8259e09b21f0_22 (List.replicate 6 .yes) = .clear := by decide
example : check_8259e09b21f0_22 (List.replicate 6 .unknown) = .pending := by decide
example : check_8259e09b21f0_22 (List.replicate 5 .no) = .wrongCount := by decide

/- 《青海省出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeca33070dd
原文
第二条　本省行政区域内出版物的发行及其管理活动，适用本条例。
本条例所称出版物，是指期刊、报纸、图书、音像制品、电子出版物等。
本条例所称发行，包括出版物的批发、零售、出租、展销等活动。
地域和事项 · 「本省行政区域内出版物的发行及其管理活动，适用本条例。」
-/
def domain_4a241f85d914_2 : Domain := ⟨"青海省", "", "出版物的发行及其管理活动", false⟩
def check_4a241f85d914_2 := route domain_4a241f85d914_2
theorem rule_4a241f85d914_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4a241f85d914_2 p c fact other = .included ↔ territory domain_4a241f85d914_2 p c ∧
    fact domain_4a241f85d914_2.subject = .yes ∧ (domain_4a241f85d914_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4a241f85d914_2 p c fact other
example : check_4a241f85d914_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_4a241f85d914_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4a241f85d914_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeca33070dd
原文
第六条　从事出版物批发业务的单位应当具备下列条件：
（一）已完成工商注册登记，有确定的名称和经营范围；
（二）有不少于五十平方米面积的固定经营场所；
（三）有健全的管理制度；
（四）其他依法应当具备的条件。
除出版物发行企业依法设立的从事批发业务的分公司外，批发单位应为公司制法人。
分项义务 · 「从事出版物批发业务的单位应当具备下列条件：」
-/
def check_4a241f85d914_6 := review .obligation 4
theorem rule_4a241f85d914_6 (xs : List Item) :
    check_4a241f85d914_6 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_4a241f85d914_6 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_4a241f85d914_6 (List.replicate 4 .yes) = .clear := by decide
example : check_4a241f85d914_6 (List.replicate 4 .unknown) = .pending := by decide
example : check_4a241f85d914_6 (List.replicate 3 .no) = .wrongCount := by decide

/- 《青海省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0f6a3492078
原文
第二条　本条例适用于本省行政区域内的动物防疫及其监督管理活动。
地域和事项 · 「本条例适用于本省行政区域内的动物防疫及其监督管理活动。」
-/
def domain_00325e101a4f_2 : Domain := ⟨"青海省", "", "的动物防疫及其监督管理活动", false⟩
def check_00325e101a4f_2 := route domain_00325e101a4f_2
theorem rule_00325e101a4f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_00325e101a4f_2 p c fact other = .included ↔ territory domain_00325e101a4f_2 p c ∧
    fact domain_00325e101a4f_2.subject = .yes ∧ (domain_00325e101a4f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_00325e101a4f_2 p c fact other
example : check_00325e101a4f_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_00325e101a4f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_00325e101a4f_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省包虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b09001663f6
原文
第二条　本省行政区域内包虫病的预防、控制、救治及其监督管理活动，适用本条例。
本条例所称包虫病，是指由棘球绦虫的幼虫寄生在人体引起的人畜共患寄生虫病，主要包括细粒棘球绦虫的幼虫引起的囊型包虫病和多房棘球绦虫的幼虫引起的泡型包虫病。
地域和事项 · 「本省行政区域内包虫病的预防、控制、救治及其监督管理活动，适用本条例。」
-/
def domain_98067b9f4748_2 : Domain := ⟨"青海省", "", "包虫病的预防、控制、救治及其监督管理活动", false⟩
def check_98067b9f4748_2 := route domain_98067b9f4748_2
theorem rule_98067b9f4748_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_98067b9f4748_2 p c fact other = .included ↔ territory domain_98067b9f4748_2 p c ∧
    fact domain_98067b9f4748_2.subject = .yes ∧ (domain_98067b9f4748_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_98067b9f4748_2 p c fact other
example : check_98067b9f4748_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_98067b9f4748_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_98067b9f4748_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a9d79110ae5
原文
第七条　县级以上人民政府负责妇女儿童工作的机构具体承担反家庭暴力的组织、协调、指导、督促工作，履行下列职责：
（一）推动多部门合作联动，组织建立发现报告、联防联动、关爱服务、舆情应对、督查推进等反家庭暴力工作机制；
（二）组织召开联席会议，研究解决反家庭暴力工作中的重大问题；
（三）组织开展反家庭暴力法律法规宣传、信息统计和培训工作；
（四）建立健全家庭暴力受害人心理辅导、法律服务、临时庇护、就学帮助、就业指导等综合救助服务机制；
（五）督促有关部门依法履职，开展对反家庭暴力工作的监督检查，按照有关规定表彰在反家庭暴力工作中成绩显著的单位和个人；
（六）开展反家庭暴力的其他相关工作。
公安、民政、司法行政、教育、卫生健康、新闻出版、广播电视和人民法院、人民检察院等有关单位应当按照各自职责，相互配合，共同做好反家庭暴力工作。
分项义务 · 「县级以上人民政府负责妇女儿童工作的机构具体承担反家庭暴力的组织、协调、指导、督促工作，履行下列职责：」
-/
def check_a22419e101fd_7 := review .obligation 6
theorem rule_a22419e101fd_7 (xs : List Item) :
    check_a22419e101fd_7 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_a22419e101fd_7 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_a22419e101fd_7 (List.replicate 6 .yes) = .clear := by decide
example : check_a22419e101fd_7 (List.replicate 6 .unknown) = .pending := by decide
example : check_a22419e101fd_7 (List.replicate 5 .no) = .wrongCount := by decide

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文
第二条　本省行政区域内司法鉴定机构、司法鉴定人及其司法鉴定活动的监督管理，适用本条例。
地域和事项 · 「本省行政区域内司法鉴定机构、司法鉴定人及其司法鉴定活动的监督管理，适用本条例。」
-/
def domain_10e746c3e530_2 : Domain := ⟨"青海省", "", "司法鉴定机构、司法鉴定人及其司法鉴定活动的监督管理", false⟩
def check_10e746c3e530_2 := route domain_10e746c3e530_2
theorem rule_10e746c3e530_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_10e746c3e530_2 p c fact other = .included ↔ territory domain_10e746c3e530_2 p c ∧
    fact domain_10e746c3e530_2.subject = .yes ∧ (domain_10e746c3e530_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_10e746c3e530_2 p c fact other
example : check_10e746c3e530_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_10e746c3e530_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_10e746c3e530_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文
第二十三条　司法鉴定机构应当履行下列职责：
（一）建立健全执业、收费、公示、鉴定材料、业务档案、财务、投诉处理等管理制度；
（二）在登记的业务范围内接受司法鉴定委托，指派司法鉴定人并组织实施司法鉴定，按照规定或者约定的时限完成司法鉴定；
（三）管理本机构人员，监督司法鉴定人执业活动；
（四）为司法鉴定人执业活动提供必要的条件和物质保障；
（五）组织本机构人员的业务培训；
（六）接受司法行政部门的监督检查，按要求提供有关材料；
（七）协助、配合司法行政部门和有关部门调查、处理涉及本机构的举报、投诉；
（八）法律、法规和规章规定的其他职责。
分项义务 · 「司法鉴定机构应当履行下列职责：」
-/
def check_10e746c3e530_23 := review .obligation 8
theorem rule_10e746c3e530_23 (xs : List Item) :
    check_10e746c3e530_23 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_10e746c3e530_23 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_10e746c3e530_23 (List.replicate 8 .yes) = .clear := by decide
example : check_10e746c3e530_23 (List.replicate 8 .unknown) = .pending := by decide
example : check_10e746c3e530_23 (List.replicate 7 .no) = .wrongCount := by decide

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文
第二十五条　司法鉴定人应当履行下列义务：
（一）受所在司法鉴定机构指派，按照法定或者约定时限完成司法鉴定事项，出具司法鉴定意见，并对鉴定意见负责；
（二）依法回避；
（三）妥善保管鉴定材料和有关资料；
（四）保守在执业活动中知悉的国家秘密、商业秘密和个人隐私；
（五）依法出庭作证，回答与司法鉴定有关的询问；
（六）受司法行政部门和所在机构的监督管理；
（七）按照规定承办司法鉴定援助案件；
（八）参加司法鉴定业务培训和继续教育；
（九）法律、法规规定的其他义务。
分项义务 · 「司法鉴定人应当履行下列义务：」
-/
def check_10e746c3e530_25 := review .obligation 9
theorem rule_10e746c3e530_25 (xs : List Item) :
    check_10e746c3e530_25 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_10e746c3e530_25 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_10e746c3e530_25 (List.replicate 9 .yes) = .clear := by decide
example : check_10e746c3e530_25 (List.replicate 9 .unknown) = .pending := by decide
example : check_10e746c3e530_25 (List.replicate 8 .no) = .wrongCount := by decide

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文
第三十一条　司法鉴定机构决定受理鉴定委托，应当与委托人签订司法鉴定协议书。司法鉴定协议书应当载明下列事项：
（一）委托人和司法鉴定机构基本情况；
（二）委托鉴定的事项、用途和要求；
（三）鉴定事项所涉及案件的简要情况；
（四）委托人提供的鉴定材料目录、数量和检材的损耗及处理；
（五）鉴定的时限、费用及其结算方式；
（六）双方的权利和义务；
（七）司法鉴定风险提示；
（八）争议处理；
（九）需要载明的其他事项。
分项义务 · 「司法鉴定协议书应当载明下列事项：」
-/
def check_10e746c3e530_31 := review .obligation 9
theorem rule_10e746c3e530_31 (xs : List Item) :
    check_10e746c3e530_31 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_10e746c3e530_31 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_10e746c3e530_31 (List.replicate 9 .yes) = .clear := by decide
example : check_10e746c3e530_31 (List.replicate 9 .unknown) = .pending := by decide
example : check_10e746c3e530_31 (List.replicate 8 .no) = .wrongCount := by decide

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文
第三十二条　有下列情形之一的，司法鉴定机构不得受理鉴定委托：
（一）委托鉴定事项超出本机构业务范围的；
（二）鉴定材料不真实、不完整、不充分或者取得方式不合法的；
（三）鉴定事项违背社会公德或者用途不合法的；
（四）鉴定要求不符合司法鉴定执业规则或者相关鉴定技术规范的；
（五）委托人拒绝签订司法鉴定协议书的；
（六）鉴定要求超出本机构鉴定能力的；
（七）法律、法规和规章规定不得受理的其他情形。
对不予受理的，应当向委托人说明理由，退回其提供的鉴定材料。
列举情形之一 · 「有下列情形之一的，司法鉴定机构不得受理鉴定委托：」
-/
def check_10e746c3e530_32 := review .alternative 7
theorem rule_10e746c3e530_32 (xs : List Item) :
    check_10e746c3e530_32 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_10e746c3e530_32 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_10e746c3e530_32 (List.replicate 7 .no) = .clear := by decide
example : check_10e746c3e530_32 (List.replicate 7 .unknown) = .pending := by decide
example : check_10e746c3e530_32 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文
第三十四条　司法鉴定人有下列情形之一的，应当回避：
（一）本人或者其近亲属与委托人、委托鉴定事项或者鉴定事项涉及的案件有利害关系的；
（二）曾参加过同一鉴定事项的鉴定或者为其提供过咨询意见的；
（三）法律、法规和规章规定应当回避的其他情形。
司法鉴定人自行提出回避的，由其所属的司法鉴定机构决定；委托人要求司法鉴定人回避的，应当向该司法鉴定人所属的司法鉴定机构提出，由司法鉴定机构决定。委托人对司法鉴定机构是否回避的决定有异议的，可以撤销鉴定委托。
列举情形之一 · 「司法鉴定人有下列情形之一的，应当回避：」
-/
def check_10e746c3e530_34 := review .alternative 3
theorem rule_10e746c3e530_34 (xs : List Item) :
    check_10e746c3e530_34 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_10e746c3e530_34 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_10e746c3e530_34 (List.replicate 3 .no) = .clear := by decide
example : check_10e746c3e530_34 (List.replicate 3 .unknown) = .pending := by decide
example : check_10e746c3e530_34 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文
第三十六条　司法鉴定过程中有下列情形之一的，司法鉴定机构应当终止鉴定：
（一）发现鉴定用途违背社会公德或者不合法的；
（二）鉴定材料失实或者取得方式不合法的；
（三）鉴定材料不完整、不充分或者鉴定材料耗尽、毁损，委托人不能或者拒绝补充的；
（四）委托人的鉴定要求或者完成鉴定所需要的技术要求超出本机构技术条件和鉴定能力的；
（五）委托人不履行司法鉴定协议书约定的义务或者当事人不予配合，致使鉴定无法进行的；
（六）因不可抗力致使鉴定无法进行的；
（七）委托人撤销鉴定委托或者要求终止鉴定的；
（八）委托人拒绝交纳鉴定费用的；
（九）法律、法规和规章规定以及司法鉴定协议书约定应当终止鉴定的其他情形。
终止鉴定的，司法鉴定机构应当书面通知委托人，说明理由，根据司法鉴定协议书约定退还鉴定材料,并根据终止的原因及责任酌情退还鉴定费用。
列举情形之一 · 「司法鉴定过程中有下列情形之一的，司法鉴定机构应当终止鉴定：」
-/
def check_10e746c3e530_36 := review .alternative 9
theorem rule_10e746c3e530_36 (xs : List Item) :
    check_10e746c3e530_36 xs = .matched ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 9 xs
example : check_10e746c3e530_36 (.yes :: List.replicate 8 .unknown) = .matched := by decide
example : check_10e746c3e530_36 (List.replicate 9 .no) = .clear := by decide
example : check_10e746c3e530_36 (List.replicate 9 .unknown) = .pending := by decide
example : check_10e746c3e530_36 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文
第三十八条　有下列情形之一的，办案机关可以委托司法鉴定机构重新鉴定：
（一）原鉴定机构、鉴定人不具备司法鉴定资质、资格的；
（二）原司法鉴定机构、司法鉴定人超出登记的业务范围进行鉴定的；
（三）原司法鉴定人应当回避而未回避的；
（四）原司法鉴定严重违反规定程序、技术操作规范或者适用技术标准明显不当的；
（五）当事人对原鉴定意见有异议，并能提出合法依据和合理理由的，但是鉴定意见有缺陷可以通过补充鉴定、重新质证或者补充质证等方式解决的除外；
（六）法律、法规和规章规定可以委托重新鉴定的其他情形。
重新鉴定应当委托其他司法鉴定机构进行，受托的司法鉴定机构的资质条件，应当不低于原司法鉴定机构的资质条件；当事人协商一致的，也可以委托原司法鉴定机构鉴定，由其他司法鉴定人实施。
委托司法鉴定机构重新鉴定，应当在重新鉴定的委托书中注明。
列举情形之一 · 「有下列情形之一的，办案机关可以委托司法鉴定机构重新鉴定：」
-/
def check_10e746c3e530_38 := review .alternative 6
theorem rule_10e746c3e530_38 (xs : List Item) :
    check_10e746c3e530_38 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_10e746c3e530_38 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_10e746c3e530_38 (List.replicate 6 .no) = .clear := by decide
example : check_10e746c3e530_38 (List.replicate 6 .unknown) = .pending := by decide
example : check_10e746c3e530_38 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《青海省国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c019071327f8d2570
原文
第二条　本省行政区域内国家生态文明高地建设及相关活动，适用本条例。
本条例所称国家生态文明高地建设，是指按照党中央对青海的战略定位，以建设习近平生态文明思想实践新高地为统领，建设生态安全屏障、绿色发展、国家公园示范省、生态文明制度创新、人与自然生命共同体、山水林田湖草沙冰一体化保护和系统治理、生物多样性保护新高地，推动我省生态文明建设水平走在全国前列。
地域和事项 · 「本省行政区域内国家生态文明高地建设及相关活动，适用本条例。」
-/
def domain_725980c6b219_2 : Domain := ⟨"青海省", "", "国家生态文明高地建设及相关活动", false⟩
def check_725980c6b219_2 := route domain_725980c6b219_2
theorem rule_725980c6b219_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_725980c6b219_2 p c fact other = .included ↔ territory domain_725980c6b219_2 p c ∧
    fact domain_725980c6b219_2.subject = .yes ∧ (domain_725980c6b219_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_725980c6b219_2 p c fact other
example : check_725980c6b219_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_725980c6b219_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_725980c6b219_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a3d21a92705c3
原文
第二条　本省行政区域内，为了公共利益需要对国有土地上的房屋实施征收与补偿，适用本条例。
地域和事项 · 「本省行政区域内，为了公共利益需要对国有土地上的房屋实施征收与补偿，适用本条例。」
-/
def domain_4379b9a28128_2 : Domain := ⟨"青海省", "", "，为了公共利益需要对国有土地上的房屋实施征收与补偿", false⟩
def check_4379b9a28128_2 := route domain_4379b9a28128_2
theorem rule_4379b9a28128_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4379b9a28128_2 p c fact other = .included ↔ territory domain_4379b9a28128_2 p c ∧
    fact domain_4379b9a28128_2.subject = .yes ∧ (domain_4379b9a28128_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4379b9a28128_2 p c fact other
example : check_4379b9a28128_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_4379b9a28128_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4379b9a28128_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文
第二条　本省行政区域内土地的保护、开发、利用以及相关监督管理活动，适用本条例。
地域和事项 · 「本省行政区域内土地的保护、开发、利用以及相关监督管理活动，适用本条例。」
-/
def domain_97e01ac587f5_2 : Domain := ⟨"青海省", "", "土地的保护、开发、利用以及相关监督管理活动", false⟩
def check_97e01ac587f5_2 := route domain_97e01ac587f5_2
theorem rule_97e01ac587f5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_97e01ac587f5_2 p c fact other = .included ↔ territory domain_97e01ac587f5_2 p c ∧
    fact domain_97e01ac587f5_2.subject = .yes ∧ (domain_97e01ac587f5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_97e01ac587f5_2 p c fact other
example : check_97e01ac587f5_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_97e01ac587f5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_97e01ac587f5_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174106dfc305d20
原文
第二条　本条例适用于本省行政区域内大气污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本省行政区域内大气污染防治及其监督管理活动。」
-/
def domain_938f4dc14bcd_2 : Domain := ⟨"青海省", "", "大气污染防治及其监督管理活动", false⟩
def check_938f4dc14bcd_2 := route domain_938f4dc14bcd_2
theorem rule_938f4dc14bcd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_938f4dc14bcd_2 p c fact other = .included ↔ territory domain_938f4dc14bcd_2 p c ∧
    fact domain_938f4dc14bcd_2.subject = .yes ∧ (domain_938f4dc14bcd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_938f4dc14bcd_2 p c fact other
example : check_938f4dc14bcd_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_938f4dc14bcd_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_938f4dc14bcd_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef454e16a2d51
原文
第三十五条　学校、医院、养老院、体育场（馆）等人员密集场所，各类新兴行业、领域的生产经营单位应当遵守下列规定：
（一）不得擅自改变建筑物的主体、承重结构和消防设施；
（二）容纳人数符合核定数量，并按照有关规定设置标志明显的安全出口和符合要求的疏散通道并确保畅通；
（三）按照有关规定配备应急广播、应急照明设施、消防器材，并确保完好有效；
（四）从业人员能够熟练使用消防器材，熟悉安全出口和疏散通道的位置以及本岗位的应急救援职责；
（五）定期开展安全检查，排除事故隐患；
（六）法律法规、国家标准或者行业标准规定的其他要求。
分项义务 · 「学校、医院、养老院、体育场（馆）等人员密集场所，各类新兴行业、领域的生产经营单位应当遵守下列规定：」
-/
def check_4a0c77326696_35 := review .obligation 6
theorem rule_4a0c77326696_35 (xs : List Item) :
    check_4a0c77326696_35 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_4a0c77326696_35 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_4a0c77326696_35 (List.replicate 6 .yes) = .clear := by decide
example : check_4a0c77326696_35 (List.replicate 6 .unknown) = .pending := by decide
example : check_4a0c77326696_35 (List.replicate 5 .no) = .wrongCount := by decide

/- 《青海省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef454e16a2d51
原文
第五十六条　有关人民政府和负有安全生产监督管理职责的部门接到生产安全事故报告后，应当依法履行下列职责：
（一）按照国家有关规定立即上报事故情况，不得隐瞒不报、谎报或者迟报；
（二）负责人按照生产安全事故应急救援预案要求立即赶赴事故现场，依法采取有效的应急救援措施，组织抢救遇险人员、救治受伤人员；
（三）根据事故救援的需要采取警戒、疏散等措施，防止事故扩大和次生灾害的发生，减少人员伤亡和财产损失；
（四）采取必要措施，避免或者减少对环境造成的危害；
（五）法律法规规定的其他应急救援措施。
分项义务 · 「有关人民政府和负有安全生产监督管理职责的部门接到生产安全事故报告后，应当依法履行下列职责：」
-/
def check_4a0c77326696_56 := review .obligation 5
theorem rule_4a0c77326696_56 (xs : List Item) :
    check_4a0c77326696_56 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_4a0c77326696_56 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_4a0c77326696_56 (List.replicate 5 .yes) = .clear := by decide
example : check_4a0c77326696_56 (List.replicate 5 .unknown) = .pending := by decide
example : check_4a0c77326696_56 (List.replicate 4 .no) = .wrongCount := by decide

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文
第二十二条　宗教团体、寺观教堂申请开展宗教教育培训，应当提交下列材料：
（一）申请书；
（二）授课人员的简历、学历证书；
（三）教育培训大纲、课程设置情况和所用教材、讲义等；
（四）经费主要来源说明及相关材料；
（五）教育培训场地等基础设施和设备情况说明；
（六）有关管理制度；
（七）管理组织成员和主要负责人情况。
分项义务 · 「宗教团体、寺观教堂申请开展宗教教育培训，应当提交下列材料：」
-/
def check_f3c20823b84a_22 := review .obligation 7
theorem rule_f3c20823b84a_22 (xs : List Item) :
    check_f3c20823b84a_22 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_f3c20823b84a_22 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_f3c20823b84a_22 (List.replicate 7 .yes) = .clear := by decide
example : check_f3c20823b84a_22 (List.replicate 7 .unknown) = .pending := by decide
example : check_f3c20823b84a_22 (List.replicate 6 .no) = .wrongCount := by decide

/- 《青海省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104a82a65fbf
原文
第十九条　市场监管部门或者有关部门对查封、扣押的产品必须妥善保管。有下列情形之一的，实施查封、扣押的部门可以决定先行处理：
（一）易腐烂、变质的；
（二）已经或者即将超过保质（保存）期、安全期或者失效日期的；
（三）有毒、有害、易燃、易爆、有腐蚀性、放射性污染必须及时处理的。
市场监管部门或者有关部门先行处理错误，给生产者、销售者造成损失的，应当依法予以赔偿。
列举情形之一 · 「有下列情形之一的，实施查封、扣押的部门可以决定先行处理：」
-/
def check_21f017c20b8f_19 := review .alternative 3
theorem rule_21f017c20b8f_19 (xs : List Item) :
    check_21f017c20b8f_19 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_21f017c20b8f_19 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_21f017c20b8f_19 (List.replicate 3 .no) = .clear := by decide
example : check_21f017c20b8f_19 (List.replicate 3 .unknown) = .pending := by decide
example : check_21f017c20b8f_19 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文
第八条　代表应当履行下列义务：
（一）模范地遵守宪法和法律，保守国家秘密，在自己参加的生产、工作和社会活动中，协助宪法和法律的实施；
（二）按时出席本级人民代表大会会议，认真审议各项议案、报告和其他议题，发表意见，参加选举和表决，遵守会议纪律，做好会议期间的各项工作；
（三）带头宣传贯彻本级人民代表大会会议精神；
（四）积极参加统一组织的视察、专题调研、执法检查等履职活动；
（五）加强履职学习和调查研究，不断提高履职能力；
（六）与原选区选民或者原选举单位和人民群众保持密切联系，听取和反映他们的意见和要求，努力为人民服务；
（七）带头践行社会主义核心价值观，铸牢中华民族共同体意识，自觉遵守社会公德，廉洁自律，公道正派，勤勉尽责；
（八）法律规定的其他义务。
分项义务 · 「代表应当履行下列义务：」
-/
def check_934efe060df5_8 := review .obligation 8
theorem rule_934efe060df5_8 (xs : List Item) :
    check_934efe060df5_8 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_934efe060df5_8 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_934efe060df5_8 (List.replicate 8 .yes) = .clear := by decide
example : check_934efe060df5_8 (List.replicate 8 .unknown) = .pending := by decide
example : check_934efe060df5_8 (List.replicate 7 .no) = .wrongCount := by decide

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文
第五十七条　代表有下列情形之一的，其代表资格终止：
（一）代表迁出或者调离本行政区域的；
（二）辞职或者责令辞职被接受的；
（三）未经批准两次不出席本级人民代表大会会议的；
（四）被罢免的；
（五）丧失中华人民共和国国籍的；
（六）依照法律被剥夺政治权利的；
（七）丧失行为能力的。
代表去世的，其代表资格自然终止。
列举情形之一 · 「代表有下列情形之一的，其代表资格终止：」
-/
def check_934efe060df5_57 := review .alternative 7
theorem rule_934efe060df5_57 (xs : List Item) :
    check_934efe060df5_57 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_934efe060df5_57 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_934efe060df5_57 (List.replicate 7 .no) = .clear := by decide
example : check_934efe060df5_57 (List.replicate 7 .unknown) = .pending := by decide
example : check_934efe060df5_57 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文
第二十四条　常务委员会每年审查和批准决算的同时，听取和审议本级人民政府提出的审计机关关于上一年度预算执行和其他财政收支的审计工作报告。审计工作报告应当包括下列内容：
（一）预算执行和其他财政收支的审计情况；
（二）预算执行和其他财政收支的审计评价；
（三）预算执行和其他财政收支中存在的问题以及审计机关的处理措施；
（四）审计机关提出的意见、建议。
分项义务 · 「审计工作报告应当包括下列内容：」
-/
def check_29cdf146ee94_24 := review .obligation 4
theorem rule_29cdf146ee94_24 (xs : List Item) :
    check_29cdf146ee94_24 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_29cdf146ee94_24 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_29cdf146ee94_24 (List.replicate 4 .yes) = .clear := by decide
example : check_29cdf146ee94_24 (List.replicate 4 .unknown) = .pending := by decide
example : check_29cdf146ee94_24 (List.replicate 3 .no) = .wrongCount := by decide

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文
第三十三条　执法检查结束后，执法检查组应当及时提出执法检查报告，由主任会议决定提请常务委员会审议。执法检查报告应当包括下列内容：
（一）对所检查的法律、法规实施情况进行评价，提出执法中存在的问题和改进执法工作的建议；
（二）对有关法律、法规提出修改完善的建议。
分项义务 · 「执法检查报告应当包括下列内容：」
-/
def check_29cdf146ee94_33 := review .obligation 2
theorem rule_29cdf146ee94_33 (xs : List Item) :
    check_29cdf146ee94_33 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_29cdf146ee94_33 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_29cdf146ee94_33 (List.replicate 2 .yes) = .clear := by decide
example : check_29cdf146ee94_33 (List.replicate 2 .unknown) = .pending := by decide
example : check_29cdf146ee94_33 (List.replicate 1 .no) = .wrongCount := by decide

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文
第五十一条　控制性详细规划有下列情形之一的，组织编制机关可以依法组织修改：
（一）总体规划修改后需要修改的；
（二）重大建设项目选址影响规划用地布局的；
（三）规划的主要内容在实施中发现明显不适当的；
（四）经组织编制机关论证确需修改的其他情形。
控制性详细规划修改前，组织编制机关应当组织论证，征求规划地段内利害关系人的意见，并向原审批机关提出专题报告，经原审批机关同意后，方可编制修改方案。修改后的控制性详细规划，应当依照法定程序报批。
列举情形之一 · 「控制性详细规划有下列情形之一的，组织编制机关可以依法组织修改：」
-/
def check_06da40a84176_51 := review .alternative 4
theorem rule_06da40a84176_51 (xs : List Item) :
    check_06da40a84176_51 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_06da40a84176_51 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_06da40a84176_51 (List.replicate 4 .no) = .clear := by decide
example : check_06da40a84176_51 (List.replicate 4 .unknown) = .pending := by decide
example : check_06da40a84176_51 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文
第五十二条　乡规划、村庄规划有下列情形之一的，组织编制机关可以依法组织修改：
（一）实施国家和省重大建设项目需要的；
（二）村庄布局调整和整治需要的；
（三）农业综合开发和农村土地整理需要的；
（四）经组织编制机关论证确需修改的其他情形。
修改后的乡规划、村庄规划，应当依照法定程序报批。
列举情形之一 · 「乡规划、村庄规划有下列情形之一的，组织编制机关可以依法组织修改：」
-/
def check_06da40a84176_52 := review .alternative 4
theorem rule_06da40a84176_52 (xs : List Item) :
    check_06da40a84176_52 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_06da40a84176_52 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_06da40a84176_52 (List.replicate 4 .no) = .clear := by decide
example : check_06da40a84176_52 (List.replicate 4 .unknown) = .pending := by decide
example : check_06da40a84176_52 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文
第二条　本省行政区域内文物的保护、利用和管理及其相关活动，适用本办法。
地域和事项 · 「本省行政区域内文物的保护、利用和管理及其相关活动，适用本办法。」
-/
def domain_b050fcd417b2_2 : Domain := ⟨"青海省", "", "文物的保护、利用和管理及其相关活动", false⟩
def check_b050fcd417b2_2 := route domain_b050fcd417b2_2
theorem rule_b050fcd417b2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b050fcd417b2_2 p c fact other = .included ↔ territory domain_b050fcd417b2_2 p c ∧
    fact domain_b050fcd417b2_2.subject = .yes ∧ (domain_b050fcd417b2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b050fcd417b2_2 p c fact other
example : check_b050fcd417b2_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_b050fcd417b2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b050fcd417b2_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174108d741062a7
原文
第十条　村民委员会应当履行下列职责：
（一）宣传和贯彻宪法、法律、法规和国家政策，建立健全村民开展自治活动的各项制度，维护村民合法权益，教育和带领村民自觉履行法律规定的义务；
（二）召集村民会议、村民代表会议，执行村民会议、村民代表会议的决议、决定，定期向村民会议或者村民代表会议报告财务情况；
（三）支持、组织村民依法发展各种形式的合作经济和其他经济，尊重、支持集体经济组织依法独立进行经济活动，保障集体经济组织、村民的合法财产权以及其他合法权益；
（四）依法管理属于村集体所有的土地、森林、草原以及其他资产，引导村民合理利用自然资源、保护和改善生态环境；
（五）发展文化教育，普及科学知识，引导和支持村民崇尚科学、移风易俗，抵制封建迷信和邪教活动，做好计划生育和安全生产工作，践行社会主义核心价值观；
（六）调解民间纠纷，教育、引导村民团结友爱、互帮互助，抵御民族分裂主义和宗教极端思想渗透，协助做好宗教事务管理服务工作，促进民族团结进步，维护社会和谐稳定；
（七）加强农村社会管理，教育村民尊老爱幼、扶贫帮困，促进家庭和睦，做好困难群众、军烈属和残疾人等特殊群体的服务工作；
（八）办理本村公共事务，维护公共设施，发展公益事业，动员组织村民、非本村户籍居民等参与农村社区建设，改善人居环境，提升农村居民生活质量和文明素养，支持农村社会组织依法开展活动；
（九）协助人民政府做好公共服务、公共管理、公共安全等有关工作，向人民政府反映村民的意见建议和要求，提升基本公共服务水平；
（十）法律、法规规定的其他职责。
分项义务 · 「村民委员会应当履行下列职责：」
-/
def check_655de84c6799_10 := review .obligation 10
theorem rule_655de84c6799_10 (xs : List Item) :
    check_655de84c6799_10 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_655de84c6799_10 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_655de84c6799_10 (List.replicate 10 .yes) = .clear := by decide
example : check_655de84c6799_10 (List.replicate 10 .unknown) = .pending := by decide
example : check_655de84c6799_10 (List.replicate 9 .no) = .wrongCount := by decide

/- 《青海省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174108d741062a7
原文
第二十二条　村民小组组长应当履行下列职责：
（一）负责召集和主持村民小组会议，执行村民小组会议的决定；
（二）向本村民小组村民传达村民委员会作出的决定；
（三）协助村民委员会办理本村民小组的公共事务、公益事项；
（四）收集并向村民委员会反映本村民小组村民的意见建议和要求；
（五）负责本村民小组其他有关事项。
分项义务 · 「村民小组组长应当履行下列职责：」
-/
def check_655de84c6799_22 := review .obligation 5
theorem rule_655de84c6799_22 (xs : List Item) :
    check_655de84c6799_22 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_655de84c6799_22 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_655de84c6799_22 (List.replicate 5 .yes) = .clear := by decide
example : check_655de84c6799_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_655de84c6799_22 (List.replicate 4 .no) = .wrongCount := by decide

/- 《青海省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ff7b2245b72
原文
第三十七条　有下列情形之一的，水行政管理部门可以会同有关部门对取用水户的取水量、供水量进行调整或者限制：
（一）由于自然原因导致水源供水能力降低的；
（二）由于社会总取水量增加，但是无法在近期内另辟水源的；
（三）由于地下水严重超采或者因开采地下水引起地面沉降、水质恶化的；
（四）用户的产品、产量或者工艺发生变化的；
（五）其他特殊情形。
列举情形之一 · 「有下列情形之一的，水行政管理部门可以会同有关部门对取用水户的取水量、供水量进行调整或者限制：」
-/
def check_df3cae04d503_37 := review .alternative 5
theorem rule_df3cae04d503_37 (xs : List Item) :
    check_df3cae04d503_37 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_df3cae04d503_37 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_df3cae04d503_37 (List.replicate 5 .no) = .clear := by decide
example : check_df3cae04d503_37 (List.replicate 5 .unknown) = .pending := by decide
example : check_df3cae04d503_37 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《青海省实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e53361d88
原文
第三十四条　地图编制应当符合下列规定：
（一）取得相应的资质，并在资质等级限额范围内编制；
（二）遵守国家有关地图内容表示的规定；
（三）使用依法公布的标准化地名和行政区域界线的标准画法图；
（四）保证地图内容的现势性和准确性。
分项义务 · 「地图编制应当符合下列规定：」
-/
def check_21a7bf31c675_34 := review .obligation 4
theorem rule_21a7bf31c675_34 (xs : List Item) :
    check_21a7bf31c675_34 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_21a7bf31c675_34 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_21a7bf31c675_34 (List.replicate 4 .yes) = .clear := by decide
example : check_21a7bf31c675_34 (List.replicate 4 .unknown) = .pending := by decide
example : check_21a7bf31c675_34 (List.replicate 3 .no) = .wrongCount := by decide

/- 《青海省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128574c18169c
原文
第三十条　在重要渔业水域捕捞使用的网具，必须符合下列规定：
（一）机船施网最小网目不得少于七厘米，不准在囊网中加置衬网而变相缩小网目；
（二）胶丝挂网网目不得小于九厘米。
分项义务 · 「在重要渔业水域捕捞使用的网具，必须符合下列规定：」
-/
def check_a0f29f0a6fec_30 := review .obligation 2
theorem rule_a0f29f0a6fec_30 (xs : List Item) :
    check_a0f29f0a6fec_30 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_a0f29f0a6fec_30 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_a0f29f0a6fec_30 (List.replicate 2 .yes) = .clear := by decide
example : check_a0f29f0a6fec_30 (List.replicate 2 .unknown) = .pending := by decide
example : check_a0f29f0a6fec_30 (List.replicate 1 .no) = .wrongCount := by decide

/- 《青海省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128574c18169c
原文
第三十六条　具有下列行为之一的，由渔政监督管理机构给予行政处罚：
（一）擅自捕捞国家重点保护水生动物的，没收渔具、渔获物和违法所得，并处以一千元至三千元的罚款；
（二）在禁渔期、禁渔区捕捞的，没收渔获物和违法所得，并处以渔获物现值十倍的罚款；
（三）炸鱼、毒鱼、电鱼和使用禁用的渔具、渔法进行捕捞的，没收渔获物、渔具和违法所得，并处以渔获物现值五倍的罚款；
（四）擅自捕捞的，没收渔获物、渔具和违法所得，并处以渔获物现值三倍的罚款；非法收购、购运鱼货的，没收鱼货，并处以渔获物现值二倍的罚款；
（五）违反捕捞许可证的规定捕捞的，没收渔获物和非法所得，并处以渔获物现值二倍的罚款；情节严重的，可吊销捕捞许可证；
（六）渔获物中幼鱼比例超过百分之十的，除没收渔获物、赔偿损失外，并处以渔获物总量现值一倍的罚款；
（七）翻印、变造、涂改、买卖或者以其他形式转让捕捞许可证的，没收违法所得，吊销捕捞许可证，并处以一千元至三千元的罚款；
（八）偷捕、抢夺国营、集体、个人养殖的水产品，破坏养殖水体、养殖设施的，责令赔偿损失，处以三千元至六千元的罚款。
上述行为，情节严重，构成犯罪的，由司法机关依法追究刑事责任。
列举情形之一 · 「具有下列行为之一的，由渔政监督管理机构给予行政处罚：」
-/
def check_a0f29f0a6fec_36 := review .alternative 8
theorem rule_a0f29f0a6fec_36 (xs : List Item) :
    check_a0f29f0a6fec_36 xs = .matched ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 8 xs
example : check_a0f29f0a6fec_36 (.yes :: List.replicate 7 .unknown) = .matched := by decide
example : check_a0f29f0a6fec_36 (List.replicate 8 .no) = .clear := by decide
example : check_a0f29f0a6fec_36 (List.replicate 8 .unknown) = .pending := by decide
example : check_a0f29f0a6fec_36 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《青海省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741031b0475a86
原文
第二条　本办法适用于本省行政区域内节约能源及其相关的管理活动。
地域和事项 · 「本办法适用于本省行政区域内节约能源及其相关的管理活动。」
-/
def domain_c7cf16e358ea_2 : Domain := ⟨"青海省", "", "节约能源及其相关的管理活动", false⟩
def check_c7cf16e358ea_2 := route domain_c7cf16e358ea_2
theorem rule_c7cf16e358ea_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c7cf16e358ea_2 p c fact other = .included ↔ territory domain_c7cf16e358ea_2 p c ∧
    fact domain_c7cf16e358ea_2.subject = .yes ∧ (domain_c7cf16e358ea_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c7cf16e358ea_2 p c fact other
example : check_c7cf16e358ea_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_c7cf16e358ea_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c7cf16e358ea_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文
第十三条　机关、企业事业单位、社会团体以及其他社会组织，应当遵守下列规定：
（一）制定、落实本单位机动车使用、保养、维护和安全检查等制度；
（二）教育本单位人员遵守道路交通安全法律、法规；
（三）雇用机动车驾驶人员的，应当进行驾驶资格审查，并对其驾驶证和身份证进行登记；
（四）接受公安机关交通管理等部门依法进行的监督检查。
分项义务 · 「机关、企业事业单位、社会团体以及其他社会组织，应当遵守下列规定：」
-/
def check_066e86fbdc3a_13 := review .obligation 4
theorem rule_066e86fbdc3a_13 (xs : List Item) :
    check_066e86fbdc3a_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_066e86fbdc3a_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_066e86fbdc3a_13 (List.replicate 4 .yes) = .clear := by decide
example : check_066e86fbdc3a_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_066e86fbdc3a_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文
第三十五条　车辆借道通行或者变更车道，应当遵守下列规定：
（一）让所借道路内的行人、车辆先行；
（二）按顺序依次行驶，不得频繁变更车道；
（三）不得连续变更两条以上机动车道。
分项义务 · 「车辆借道通行或者变更车道，应当遵守下列规定：」
-/
def check_066e86fbdc3a_35 := review .obligation 3
theorem rule_066e86fbdc3a_35 (xs : List Item) :
    check_066e86fbdc3a_35 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_066e86fbdc3a_35 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_066e86fbdc3a_35 (List.replicate 3 .yes) = .clear := by decide
example : check_066e86fbdc3a_35 (List.replicate 3 .unknown) = .pending := by decide
example : check_066e86fbdc3a_35 (List.replicate 2 .no) = .wrongCount := by decide

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文
第三十八条　货运机动车确需运载超限的不可解体的物品，影响交通安全的，应当遵守下列规定：
（一）向始发地公安机关交通管理部门办理超限物品运输通行证件，并随车携带；
（二）悬挂明显的超限运输标志和示高、示宽标志；
（三）夜间行驶时开启示高、示宽灯；
（四）按公安机关交通管理部门指定的时间、路线和速度行驶。
在公路上运载超限的不可解体的物品，除遵守前款规定外，并应当依据公路法的规定执行。
分项义务 · 「货运机动车确需运载超限的不可解体的物品，影响交通安全的，应当遵守下列规定：」
-/
def check_066e86fbdc3a_38 := review .obligation 4
theorem rule_066e86fbdc3a_38 (xs : List Item) :
    check_066e86fbdc3a_38 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_066e86fbdc3a_38 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_066e86fbdc3a_38 (List.replicate 4 .yes) = .clear := by decide
example : check_066e86fbdc3a_38 (List.replicate 4 .unknown) = .pending := by decide
example : check_066e86fbdc3a_38 (List.replicate 3 .no) = .wrongCount := by decide

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文
第四十二条　机动车在道路上临时停放，应当遵守下列规定：
（一）不得在禁止停车或者妨碍交通的地点停放；
（二）在划有停车泊位的路段，应当在停车泊位内停放；
（三）车身必须按顺行方向，距右侧道路边缘线不超过三十厘米；
（四）公共汽车应当靠边、按序，单排进出站，不得在站外上下乘客。
在夜间无路灯照明或者遇风、雪、雨、雾等低能见度气象条件下，机动车在道路上临时停车的，除遵守前款规定外，还应当开启危险报警闪光灯、示廓灯、后位灯。
分项义务 · 「机动车在道路上临时停放，应当遵守下列规定：」
-/
def check_066e86fbdc3a_42 := review .obligation 4
theorem rule_066e86fbdc3a_42 (xs : List Item) :
    check_066e86fbdc3a_42 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_066e86fbdc3a_42 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_066e86fbdc3a_42 (List.replicate 4 .yes) = .clear := by decide
example : check_066e86fbdc3a_42 (List.replicate 4 .unknown) = .pending := by decide
example : check_066e86fbdc3a_42 (List.replicate 3 .no) = .wrongCount := by decide

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文
第四十四条　乘车人应当遵守下列规定：
（一）车辆未停稳时不得上下车或者强行扒车；
（二）不得从车窗上下车；
（三）乘坐摩托车时按规定佩戴安全头盔并且系扣牢固；
（四）按规定使用安全带，机动车驾驶人应当督促、指导其使用安全带。
分项义务 · 「乘车人应当遵守下列规定：」
-/
def check_066e86fbdc3a_44 := review .obligation 4
theorem rule_066e86fbdc3a_44 (xs : List Item) :
    check_066e86fbdc3a_44 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_066e86fbdc3a_44 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_066e86fbdc3a_44 (List.replicate 4 .yes) = .clear := by decide
example : check_066e86fbdc3a_44 (List.replicate 4 .unknown) = .pending := by decide
example : check_066e86fbdc3a_44 (List.replicate 3 .no) = .wrongCount := by decide

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文
第四十五条　行人应当遵守下列规定：
（一）在车行道上不得进行拦车、兜售商品、发送物品、广告或者乞讨、索要财物等妨碍交通安全的活动；
（二）牵、赶、骑牲畜应当在允许通行的道路上靠道路右边通行，不得影响车辆、行人的正常通行；
（三）不得进入封闭的汽车专用道路；
（四）在城市道路上带犬行走，应当用绳索牵引。
分项义务 · 「行人应当遵守下列规定：」
-/
def check_066e86fbdc3a_45 := review .obligation 4
theorem rule_066e86fbdc3a_45 (xs : List Item) :
    check_066e86fbdc3a_45 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_066e86fbdc3a_45 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_066e86fbdc3a_45 (List.replicate 4 .yes) = .clear := by decide
example : check_066e86fbdc3a_45 (List.replicate 4 .unknown) = .pending := by decide
example : check_066e86fbdc3a_45 (List.replicate 3 .no) = .wrongCount := by decide

/- 《青海省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cbb96557807c0
原文
第二条　本省行政区域内河长制湖长制的实施，适用本条例。
地域和事项 · 「本省行政区域内河长制湖长制的实施，适用本条例。」
-/
def domain_64ca5f05315d_2 : Domain := ⟨"青海省", "", "河长制湖长制的实施", false⟩
def check_64ca5f05315d_2 := route domain_64ca5f05315d_2
theorem rule_64ca5f05315d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_64ca5f05315d_2 p c fact other = .included ↔ territory domain_64ca5f05315d_2 p c ∧
    fact domain_64ca5f05315d_2.subject = .yes ∧ (domain_64ca5f05315d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_64ca5f05315d_2 p c fact other
example : check_64ca5f05315d_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_64ca5f05315d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_64ca5f05315d_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963d657ce4360c
原文
第二条　本省行政区域内家庭教育的实施、支持、指导、服务等活动，适用本条例。
本条例所称家庭教育，是指父母或者其他监护人为了促进未成年人全面健康成长，对其实施的道德品质、身体素质、生活技能、文化修养、心理健康、行为习惯等方面的培育、引导和影响。
地域和事项 · 「本省行政区域内家庭教育的实施、支持、指导、服务等活动，适用本条例。」
-/
def domain_640598eb8fb8_2 : Domain := ⟨"青海省", "", "家庭教育的实施、支持、指导、服务等活动", false⟩
def check_640598eb8fb8_2 := route domain_640598eb8fb8_2
theorem rule_640598eb8fb8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_640598eb8fb8_2 p c fact other = .included ↔ territory domain_640598eb8fb8_2 p c ∧
    fact domain_640598eb8fb8_2.subject = .yes ∧ (domain_640598eb8fb8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_640598eb8fb8_2 p c fact other
example : check_640598eb8fb8_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_640598eb8fb8_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_640598eb8fb8_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963d657ce4360c
原文
第十四条　因父母外出务工、未成年人在寄宿制学校学习等原因，未成年人的父母或者其他监护人在一定期限内不能完全履行监护职责的，应当履行下列义务：
（一）依法委托具有照护能力的成年人代为照护，并与被委托人共同实施家庭教育；
（二）及时将委托照护情况、外出地点和联系方式等信息告知未成年人所在学校、幼儿园和居住地的居民委员会、村民委员会，加强与未成年人所在学校、幼儿园、居民委员会、村民委员会的沟通；
（三）通过多种方式与未成年人、被委托人经常交流沟通，了解未成年人的生活、学习、心理等情况，并定期与未成年人团聚，给予未成年人亲情关爱；
（四）接到被委托人、居民委员会、村民委员会、学校、幼儿园等关于未成年人心理、行为异常的通知后，应当及时采取必要的干预措施。
分项义务 · 「因父母外出务工、未成年人在寄宿制学校学习等原因，未成年人的父母或者其他监护人在一定期限内不能完全履行监护职责的，应当履行下列义务：」
-/
def check_640598eb8fb8_14 := review .obligation 4
theorem rule_640598eb8fb8_14 (xs : List Item) :
    check_640598eb8fb8_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_640598eb8fb8_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_640598eb8fb8_14 (List.replicate 4 .yes) = .clear := by decide
example : check_640598eb8fb8_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_640598eb8fb8_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《青海省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c420a2aae
原文
第二十七条　有形建筑市场的工作人员不得有下列行为：
（一）参与评标、定标等活动；
（二）向招标人推荐投标单位；
（三）泄露招标投标活动的内部信息；
（四）法律、法规禁止的其他行为。
在履行服务职责时，遇到与本人或者其直系亲属有利害关系的情形，应当回避。
分项禁止 · 「有形建筑市场的工作人员不得有下列行为：」
-/
def check_37664d9b87a1_27 := review .prohibition 4
theorem rule_37664d9b87a1_27 (xs : List Item) :
    check_37664d9b87a1_27 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_37664d9b87a1_27 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_37664d9b87a1_27 (List.replicate 4 .no) = .clear := by decide
example : check_37664d9b87a1_27 (List.replicate 4 .unknown) = .pending := by decide
example : check_37664d9b87a1_27 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《青海省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc31baa103b2
原文
第二条　本省行政区域内生产、流通和消费等过程中进行的减量化、再利用、资源化活动以及相关的管理与服务，适用本条例。
地域和事项 · 「本省行政区域内生产、流通和消费等过程中进行的减量化、再利用、资源化活动以及相关的管理与服务，适用本条例。」
-/
def domain_a8790f13aa39_2 : Domain := ⟨"青海省", "", "生产、流通和消费等过程中进行的减量化、再利用、资源化活动以及相关的管理与服务", false⟩
def check_a8790f13aa39_2 := route domain_a8790f13aa39_2
theorem rule_a8790f13aa39_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a8790f13aa39_2 p c fact other = .included ↔ territory domain_a8790f13aa39_2 p c ∧
    fact domain_a8790f13aa39_2.subject = .yes ∧ (domain_a8790f13aa39_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a8790f13aa39_2 p c fact other
example : check_a8790f13aa39_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_a8790f13aa39_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a8790f13aa39_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104506475f86
原文
第二条　本省行政区域内保护和利用旅游资源、进行旅游活动、从事旅游经营与服务、实施旅游监督管理，适用本条例。
地域和事项 · 「本省行政区域内保护和利用旅游资源、进行旅游活动、从事旅游经营与服务、实施旅游监督管理，适用本条例。」
-/
def domain_6b7d01b36648_2 : Domain := ⟨"青海省", "", "保护和利用旅游资源、进行旅游活动、从事旅游经营与服务、实施旅游监督管理", false⟩
def check_6b7d01b36648_2 := route domain_6b7d01b36648_2
theorem rule_6b7d01b36648_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6b7d01b36648_2 p c fact other = .included ↔ territory domain_6b7d01b36648_2 p c ∧
    fact domain_6b7d01b36648_2.subject = .yes ∧ (domain_6b7d01b36648_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6b7d01b36648_2 p c fact other
example : check_6b7d01b36648_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_6b7d01b36648_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6b7d01b36648_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410d02a1264ca
原文
第七条　县级人民政府和乡（镇）人民政府应当成立村民委员会选举工作指导机构，具体履行下列职责：
（一）宣传贯彻有关法律、法规和政策；
（二）指导、督促村民选举委员会拟订具体选举工作方案和选举办法；
（三）培训选举委员会成员及选举工作人员；
（四）指导、帮助村民选举委员会对候选人的具体条件进行审查；
（五）制作参选证、选票、委托投票证及各类选举文书；
（六）受理村民有关选举工作的申诉、检举，并依法调查处理；
（七）统计、汇总选举情况，建立健全选举工作档案；
（八）办理选举工作中的其他事项。
分项义务 · 「县级人民政府和乡（镇）人民政府应当成立村民委员会选举工作指导机构，具体履行下列职责：」
-/
def check_a93a589f7836_7 := review .obligation 8
theorem rule_a93a589f7836_7 (xs : List Item) :
    check_a93a589f7836_7 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_a93a589f7836_7 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_a93a589f7836_7 (List.replicate 8 .yes) = .clear := by decide
example : check_a93a589f7836_7 (List.replicate 8 .unknown) = .pending := by decide
example : check_a93a589f7836_7 (List.replicate 7 .no) = .wrongCount := by decide

/- 《青海省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410d02a1264ca
原文
第九条　村民选举委员会应当履行下列职责：
（一）宣传有关法律、法规和政策，提供选举咨询；
（二）制定本村选举工作方案和选举办法；
（三）进行选民登记，审查选民资格，公布选民名单，颁发参选证；
（四）组织选民酝酿、提名候选人，对候选人参选资格进行审查，公布正式候选人名单；
（五）确定选举日期、投票地点，并报乡（镇）人民政府村民委员会选举工作指导机构同意后公布；
（六）组织正式候选人与选民见面、交流；
（七）领取选票，办理委托投票手续；
（八）布置选举大会会场或者分会场、设立秘密写票处；
（九）主持选举会场的投票工作，确认选举是否有效，审核、公布选举结果；
（十）组织村民委员会换届后的工作移交；
（十一）法律、法规规定的其他职责。
分项义务 · 「村民选举委员会应当履行下列职责：」
-/
def check_a93a589f7836_9 := review .obligation 11
theorem rule_a93a589f7836_9 (xs : List Item) :
    check_a93a589f7836_9 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_a93a589f7836_9 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_a93a589f7836_9 (List.replicate 11 .yes) = .clear := by decide
example : check_a93a589f7836_9 (List.replicate 11 .unknown) = .pending := by decide
example : check_a93a589f7836_9 (List.replicate 10 .no) = .wrongCount := by decide

/- 《青海省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410d02a1264ca
原文
第四十七条　有下列行为之一的，村民有权向乡（镇）人民代表大会和人民政府或者县级人民代表大会常务委员会和人民政府及其有关主管部门举报，由乡（镇）人民政府或者县级人民政府负责调查并依法处理：
（一）以暴力、威胁、欺骗、诬告、诽谤、伪造选票、虚报选举票数等不正当手段，妨害村民行使选举权和被选举权，破坏村民委员会选举的；
（二）直接或者指使他人，以财物或者其他利益贿赂选民、选举工作人员或者其他有关人员的；
（三）砸毁票箱、抢夺票箱、撕毁选票，冲击选举会场、造成选举会场秩序混乱的；
（四）利用家族或者宗教影响，干扰、破坏村民委员会选举工作的；
（五）对检举村民委员会选举中的违法行为或者对提出罢免要求的村民进行打击、报复的；
（六）其他干扰、阻挠、妨碍选举工作正常进行的行为。
有前款规定行为当选村民委员会成员候选人的，由村民选举委员会或者乡（镇）人民政府取消其候选人资格；当选村民委员会成员的，由乡（镇）人民政府宣布其当选无效；违反《中华人民共和国治安管理处罚法》的，由公安机关依法给予处罚；构成犯罪的，依法追究刑事责任。
列举情形之一 · 「有下列行为之一的，村民有权向乡（镇）人民代表大会和人民政府或者县级人民代表大会常务委员会和人民政府及其有关主管部门举报，由乡（镇）人民政府或者县级人民政府负责调查并依法处理：」
-/
def check_a93a589f7836_47 := review .alternative 6
theorem rule_a93a589f7836_47 (xs : List Item) :
    check_a93a589f7836_47 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_a93a589f7836_47 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_a93a589f7836_47 (List.replicate 6 .no) = .clear := by decide
example : check_a93a589f7836_47 (List.replicate 6 .unknown) = .pending := by decide
example : check_a93a589f7836_47 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《青海省枸杞产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943aa7f4ac4b47
原文
第二条　本省行政区域内从事枸杞种植、加工、经营、监督、管理等活动，适用本条例。
地域和事项 · 「本省行政区域内从事枸杞种植、加工、经营、监督、管理等活动，适用本条例。」
-/
def domain_bc22e5c01edd_2 : Domain := ⟨"青海省", "", "从事枸杞种植、加工、经营、监督、管理等活动", false⟩
def check_bc22e5c01edd_2 := route domain_bc22e5c01edd_2
theorem rule_bc22e5c01edd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bc22e5c01edd_2 p c fact other = .included ↔ territory domain_bc22e5c01edd_2 p c ∧
    fact domain_bc22e5c01edd_2.subject = .yes ∧ (domain_bc22e5c01edd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bc22e5c01edd_2 p c fact other
example : check_bc22e5c01edd_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_bc22e5c01edd_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bc22e5c01edd_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2672ab60090e
原文
第二条　本省行政区域内从事档案收集、整理、保护、利用、信息化建设及其监督管理活动，适用本条例。
地域和事项 · 「本省行政区域内从事档案收集、整理、保护、利用、信息化建设及其监督管理活动，适用本条例。」
-/
def domain_fe9300b3a859_2 : Domain := ⟨"青海省", "", "从事档案收集、整理、保护、利用、信息化建设及其监督管理活动", false⟩
def check_fe9300b3a859_2 := route domain_fe9300b3a859_2
theorem rule_fe9300b3a859_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fe9300b3a859_2 p c fact other = .included ↔ territory domain_fe9300b3a859_2 p c ∧
    fact domain_fe9300b3a859_2.subject = .yes ∧ (domain_fe9300b3a859_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fe9300b3a859_2 p c fact other
example : check_fe9300b3a859_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_fe9300b3a859_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fe9300b3a859_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2672ab60090e
原文
第六条　县级以上档案主管部门主管本行政区域内的档案工作，履行下列职责：
（一）统筹、协调、监督、指导重大活动、突发事件档案工作；
（二）统筹、协调、监督、指导档案开放工作；
（三）组织、指导、推动档案信息化建设和资源共享工作；
（四）法律、法规、规章规定的其他职责。
分项义务 · 「县级以上档案主管部门主管本行政区域内的档案工作，履行下列职责：」
-/
def check_fe9300b3a859_6 := review .obligation 4
theorem rule_fe9300b3a859_6 (xs : List Item) :
    check_fe9300b3a859_6 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_fe9300b3a859_6 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_fe9300b3a859_6 (List.replicate 4 .yes) = .clear := by decide
example : check_fe9300b3a859_6 (List.replicate 4 .unknown) = .pending := by decide
example : check_fe9300b3a859_6 (List.replicate 3 .no) = .wrongCount := by decide

/- 《青海省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2672ab60090e
原文
第九条　县级以上国家档案馆应当依法履行下列职责：
（一）编制收集档案范围和工作方案；
（二）通过接收、接受捐献、购买、代存、交换等方式收集本馆分管范围内的档案；
（三）按照规定整理、保管档案；
（四）依法向社会开放档案，并采取各种形式研究、开发档案资源，为各方面合法利用档案资源提供服务；
（五）开展档案信息化建设，并确保档案数字资源安全；
（六）开展档案宣传教育，发挥档案历史文化教育和爱国主义教育作用；
（七）法律、法规、规章规定的其他职责。
其他各类档案馆参照前款规定依法履行相应职责。
分项义务 · 「县级以上国家档案馆应当依法履行下列职责：」
-/
def check_fe9300b3a859_9 := review .obligation 7
theorem rule_fe9300b3a859_9 (xs : List Item) :
    check_fe9300b3a859_9 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_fe9300b3a859_9 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_fe9300b3a859_9 (List.replicate 7 .yes) = .clear := by decide
example : check_fe9300b3a859_9 (List.replicate 7 .unknown) = .pending := by decide
example : check_fe9300b3a859_9 (List.replicate 6 .no) = .wrongCount := by decide

/- 《青海省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410b0c5cd5fb2
原文
第二条　本省行政区域内的气象灾害防御活动，适用本条例。
本条例所称气象灾害，是指干旱、暴雨、暴雪、寒潮、冰雹、霜冻、低温、高温、雷电、大风、沙尘暴、大雾、霾等所造成的灾害。
水旱灾害、地质灾害、森林草原火灾、农牧业和林业有害生物等因气象因素引发的衍生、次生灾害的防御工作，适用有关法律、法规的规定。
地域和事项 · 「本省行政区域内的气象灾害防御活动，适用本条例。」
-/
def domain_6da46b3c6fbf_2 : Domain := ⟨"青海省", "", "的气象灾害防御活动", false⟩
def check_6da46b3c6fbf_2 := route domain_6da46b3c6fbf_2
theorem rule_6da46b3c6fbf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6da46b3c6fbf_2 p c fact other = .included ↔ territory domain_6da46b3c6fbf_2 p c ∧
    fact domain_6da46b3c6fbf_2.subject = .yes ∧ (domain_6da46b3c6fbf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6da46b3c6fbf_2 p c fact other
example : check_6da46b3c6fbf_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_6da46b3c6fbf_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6da46b3c6fbf_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019071392f6124cc
原文
第十八条　水利工程的所有者、经营者或者管理单位应当履行下列职责：
（一）贯彻执行有关法律法规和方针政策，维修养护水利工程，确保水利工程安全和正常运行；
（二）执行工程调度运行计划和防汛抗旱、水资源调度命令；
（三）制定管理规则和操作规程，建立健全运行、维护档案；
（四）开展水利工程管理范围内的生态环境保护与修复工作；
（五）采取措施消除安全隐患并报告主管部门；
（六）法律法规规定的其他职责。
分项义务 · 「水利工程的所有者、经营者或者管理单位应当履行下列职责：」
-/
def check_a5ccae2ed23d_18 := review .obligation 6
theorem rule_a5ccae2ed23d_18 (xs : List Item) :
    check_a5ccae2ed23d_18 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_a5ccae2ed23d_18 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_a5ccae2ed23d_18 (List.replicate 6 .yes) = .clear := by decide
example : check_a5ccae2ed23d_18 (List.replicate 6 .unknown) = .pending := by decide
example : check_a5ccae2ed23d_18 (List.replicate 5 .no) = .wrongCount := by decide

/- 《青海省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d119ec3fb1458
原文
第二条　本省行政区域内治理货物运输车辆超限超载的相关活动，适用本条例。
本条例所称超限超载，是指货物运输车辆的车货外廓尺寸、轴荷、总质量超过国家规定的限值标准或者超过公路交通标志标明的限载、限高、限宽、限长标准。
地域和事项 · 「本省行政区域内治理货物运输车辆超限超载的相关活动，适用本条例。」
-/
def domain_673cae17021f_2 : Domain := ⟨"青海省", "", "治理货物运输车辆超限超载的相关活动", false⟩
def check_673cae17021f_2 := route domain_673cae17021f_2
theorem rule_673cae17021f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_673cae17021f_2 p c fact other = .included ↔ territory domain_673cae17021f_2 p c ∧
    fact domain_673cae17021f_2.subject = .yes ∧ (domain_673cae17021f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_673cae17021f_2 p c fact other
example : check_673cae17021f_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_673cae17021f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_673cae17021f_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d119ec3fb1458
原文
第十五条　煤炭、水泥、钢材、砂石、混凝土、矿产品、化工产品等货物装载、配载集散地和物流园区、货运站（场）等经营者（以下统称货运源头单位），应当遵守下列规定：
（一）明确装载、计重等有关从业人员职责，建立并落实责任追究制度；
（二）按照规定安装符合国家标准的称重设备，并依法进行周期检定；
（三）配合交通运输主管部门安装符合国家标准的技术监控设备，并保持正常运行；
（四）按照货物运输车辆装载要求装载、配载货物，如实计重、开票，出具装载、配载证明，并交由货物运输车辆驾驶人随车携带；
（五）对货物运输车辆、驾驶人和货物名称、重量、尺寸等信息进行登记保存。
县级以上人民政府应当按照有关规定公布本行政区域的货运源头单位，并定期更新。
分项义务 · 「煤炭、水泥、钢材、砂石、混凝土、矿产品、化工产品等货物装载、配载集散地和物流园区、货运站（场）等经营者（以下统称货运源头单位），应当遵守下列规定：」
-/
def check_673cae17021f_15 := review .obligation 5
theorem rule_673cae17021f_15 (xs : List Item) :
    check_673cae17021f_15 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_673cae17021f_15 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_673cae17021f_15 (List.replicate 5 .yes) = .clear := by decide
example : check_673cae17021f_15 (List.replicate 5 .unknown) = .pending := by decide
example : check_673cae17021f_15 (List.replicate 4 .no) = .wrongCount := by decide

/- 《青海省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa23013ae8
原文
第二条　本省行政区域内的国家机关、社会团体、企事业单位以及其他组织开展法制宣传教育，适用本条例。
地域和事项 · 「本省行政区域内的国家机关、社会团体、企事业单位以及其他组织开展法制宣传教育，适用本条例。」
-/
def domain_f407cb3cd8e6_2 : Domain := ⟨"青海省", "", "的国家机关、社会团体、企事业单位以及其他组织开展法制宣传教育", false⟩
def check_f407cb3cd8e6_2 := route domain_f407cb3cd8e6_2
theorem rule_f407cb3cd8e6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f407cb3cd8e6_2 p c fact other = .included ↔ territory domain_f407cb3cd8e6_2 p c ∧
    fact domain_f407cb3cd8e6_2.subject = .yes ∧ (domain_f407cb3cd8e6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f407cb3cd8e6_2 p c fact other
example : check_f407cb3cd8e6_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_f407cb3cd8e6_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f407cb3cd8e6_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa23013ae8
原文
第八条　县级以上人民政府司法行政部门负责本行政区域内的法制宣传教育，履行下列职责：
（一）贯彻执行有关法制宣传教育的法律法规和人大及其常委会的决议决定；
（二）组织实施本行政区域的法制宣传教育规划，制定并实施年度计划，确定法制宣传教育的重点和内容；
（三）组织、协调、指导和检查法制宣传教育工作；
（四）组织法制宣传教育的培训、考试和考核工作；
（五）总结推广法制宣传教育工作经验；
（六）编印、翻译法制宣传教育教材；
（七）办理法制宣传教育的其他事项。
分项义务 · 「县级以上人民政府司法行政部门负责本行政区域内的法制宣传教育，履行下列职责：」
-/
def check_f407cb3cd8e6_8 := review .obligation 7
theorem rule_f407cb3cd8e6_8 (xs : List Item) :
    check_f407cb3cd8e6_8 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_f407cb3cd8e6_8 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_f407cb3cd8e6_8 (List.replicate 7 .yes) = .clear := by decide
example : check_f407cb3cd8e6_8 (List.replicate 7 .unknown) = .pending := by decide
example : check_f407cb3cd8e6_8 (List.replicate 6 .no) = .wrongCount := by decide

/- 《青海省法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a2abba814df4
原文
第二条　本规定适用于本省行政区域内的法律援助以及相关工作。
地域和事项 · 「本规定适用于本省行政区域内的法律援助以及相关工作。」
-/
def domain_b5aace081283_2 : Domain := ⟨"青海省", "", "的法律援助以及相关工作", false⟩
def check_b5aace081283_2 := route domain_b5aace081283_2
theorem rule_b5aace081283_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b5aace081283_2 p c fact other = .included ↔ territory domain_b5aace081283_2 p c ∧
    fact domain_b5aace081283_2.subject = .yes ∧ (domain_b5aace081283_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b5aace081283_2 p c fact other
example : check_b5aace081283_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_b5aace081283_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b5aace081283_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a2abba814df4
原文
第十三条　法律援助机构组织实施法律援助工作，依法履行下列职责：
（一）通过服务窗口、电话、网络等方式提供法律咨询服务，提示当事人享有依法申请法律援助的权利，并告知申请法律援助的条件和程序；
（二）受理、审查法律援助申请，依法作出给予或者不给予法律援助的决定；
（三）指派律师、基层法律服务工作者、法律援助志愿者或者安排法律援助机构中具有律师资格或者法律职业资格的工作人员等法律援助人员提供法律援助；
（四）对法律援助案件申请、审查、指派等材料以及法律援助人员提交的结案归档材料进行整理，一案一卷，统一归档管理；
（五）对法律援助人员履行职责情况进行指导和监督，督促其提供符合标准的法律援助服务；
（六）依照国家和本省有关规定及时向法律援助人员支付法律援助补贴；
（七）开展法律援助业务培训；
（八）定期向社会公布法律援助资金使用、案件办理、质量考核结果等信息，接受社会监督；
（九）其他依法应当履行的职责。
法律援助机构应当向社会公布办公地址、联系方式等信息，在接待场所和官方网络平台公示并及时更新法律援助条件、程序、申请材料目录和申请示范文本等。
分项义务 · 「法律援助机构组织实施法律援助工作，依法履行下列职责：」
-/
def check_b5aace081283_13 := review .obligation 9
theorem rule_b5aace081283_13 (xs : List Item) :
    check_b5aace081283_13 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_b5aace081283_13 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_b5aace081283_13 (List.replicate 9 .yes) = .clear := by decide
example : check_b5aace081283_13 (List.replicate 9 .unknown) = .pending := by decide
example : check_b5aace081283_13 (List.replicate 8 .no) = .wrongCount := by decide

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文
第十三条　县级以上人民政府消防救援机构应当依法履行下列职责：
（一）宣传、执行消防法律、法规，依法监督检查机关、团体、企业、事业等单位遵守消防法律、法规的情况，查处消防安全违法行为；
（二）普及防火、灭火和逃生自救常识，组织指导消防宣传教育培训和消防演练；
（三）指导建立消防技术标准和管理规定并向社会公布；
（四）确定本行政区域内的消防安全重点单位，督促火灾隐患整改，及时报告、通报重大火灾隐患情况；
（五）组织、指挥火灾扑救，调查处理火灾事故，统计火灾损失；
（六）参加政府统一领导的应急救援工作；
（七）定期向本级人民政府报告消防安全工作；
（八）法律、行政法规规定的其他职责。
分项义务 · 「县级以上人民政府消防救援机构应当依法履行下列职责：」
-/
def check_355d2b53d59e_13 := review .obligation 8
theorem rule_355d2b53d59e_13 (xs : List Item) :
    check_355d2b53d59e_13 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_355d2b53d59e_13 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_355d2b53d59e_13 (List.replicate 8 .yes) = .clear := by decide
example : check_355d2b53d59e_13 (List.replicate 8 .unknown) = .pending := by decide
example : check_355d2b53d59e_13 (List.replicate 7 .no) = .wrongCount := by decide

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文
第十八条　村（居）民委员会应当履行下列责任：
（一）确定消防安全管理人，制定防火安全公约；
（二）开展经常性的消防安全和家庭防火知识宣传教育；
（三）定期开展防火安全检查，督促消除火灾隐患；
（四）建立志愿消防队，开展火灾自防自救工作；
（五）法律、法规规定的其他消防安全责任。
分项义务 · 「村（居）民委员会应当履行下列责任：」
-/
def check_355d2b53d59e_18 := review .obligation 5
theorem rule_355d2b53d59e_18 (xs : List Item) :
    check_355d2b53d59e_18 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_355d2b53d59e_18 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_355d2b53d59e_18 (List.replicate 5 .yes) = .clear := by decide
example : check_355d2b53d59e_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_355d2b53d59e_18 (List.replicate 4 .no) = .wrongCount := by decide

/- 《青海省涉及国家安全事项的建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ec77061089e
原文
第二条　本省行政区域内涉及国家安全事项的建设项目的行政许可以及监督管理等活动，适用本条例。
地域和事项 · 「本省行政区域内涉及国家安全事项的建设项目的行政许可以及监督管理等活动，适用本条例。」
-/
def domain_74002ef5e9ea_2 : Domain := ⟨"青海省", "", "涉及国家安全事项的建设项目的行政许可以及监督管理等活动", false⟩
def check_74002ef5e9ea_2 := route domain_74002ef5e9ea_2
theorem rule_74002ef5e9ea_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_74002ef5e9ea_2 p c fact other = .included ↔ territory domain_74002ef5e9ea_2 p c ∧
    fact domain_74002ef5e9ea_2.subject = .yes ∧ (domain_74002ef5e9ea_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_74002ef5e9ea_2 p c fact other
example : check_74002ef5e9ea_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_74002ef5e9ea_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_74002ef5e9ea_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省清洁能源产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963d5b9ddc3f8c
原文
第二条　本省行政区域内清洁能源产业发展的相关活动，适用本条例。
本条例所称清洁能源产业包括风能产业、太阳能产业、生物质能产业、水力发电产业、智能电网产业以及地热能、绿氢等其他清洁能源产业。
地域和事项 · 「本省行政区域内清洁能源产业发展的相关活动，适用本条例。」
-/
def domain_949359fca10f_2 : Domain := ⟨"青海省", "", "清洁能源产业发展的相关活动", false⟩
def check_949359fca10f_2 := route domain_949359fca10f_2
theorem rule_949359fca10f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_949359fca10f_2 p c fact other = .included ↔ territory domain_949359fca10f_2 p c ∧
    fact domain_949359fca10f_2.subject = .yes ∧ (domain_949359fca10f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_949359fca10f_2 p c fact other
example : check_949359fca10f_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_949359fca10f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_949359fca10f_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文
第三条　省人民政府住房和城乡建设行政主管部门负责全省物业管理活动的监督管理工作。
市（州）、县（市、区）人民政府房地产行政主管部门负责本行政区域内物业管理活动的监督管理工作，履行下列职责：
（一）对业主大会和业主委员会业务的指导和监督；
（二）对物业服务企业服务质量、物业服务招投标、物业服务合同签订的监督管理；
（三）物业服务企业信用评价；
（四）专项维修资金交存、使用的监督管理；
（五）物业使用和维护的监督管理；
（六）物业承接查验、退出交接活动的指导和监督；
（七）处理在物业管理活动中的投诉；
（八）其他监督管理职责。
县级以上人民政府发展和改革、城乡规划、自然资源、财政、公安、民政、卫生健康、生态环境、市场监管等有关部门，按照各自职责，负责物业管理活动的有关监督管理和服务工作。
分项义务 · 「市（州）、县（市、区）人民政府房地产行政主管部门负责本行政区域内物业管理活动的监督管理工作，履行下列职责：」
-/
def check_e5747f0801cf_3 := review .obligation 8
theorem rule_e5747f0801cf_3 (xs : List Item) :
    check_e5747f0801cf_3 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_e5747f0801cf_3 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_e5747f0801cf_3 (List.replicate 8 .yes) = .clear := by decide
example : check_e5747f0801cf_3 (List.replicate 8 .unknown) = .pending := by decide
example : check_e5747f0801cf_3 (List.replicate 7 .no) = .wrongCount := by decide

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文
第二十七条　业主大会会议分为定期会议和临时会议。
业主大会定期会议按照业主大会议事规则的规定召开。
有下列情形之一的，业主委员会应当组织召开业主大会临时会议：
（一）百分之二十以上业主提议的；
（二）业主委员会委员缺员需要补选的；
（三）业主委员会决定集体辞职，需要重新选举业主委员会的；
（四）物业服务合同期限届满前，需要重新选聘物业服务企业，或者需要对原物业服务合同主要事项进行变更的；
（五）发生重大事故或者紧急事件需要及时处理的；
（六）法律、法规、管理规约及业主大会议事规则规定的其他情形。
业主委员会应当在召开业主大会会议十五日前，将会议的时间、地点、形式、议题、议程等内容在物业管理区域内公告，并书面告知所在地社区居（村）民委员会。
列举情形之一 · 「有下列情形之一的，业主委员会应当组织召开业主大会临时会议：」
-/
def check_e5747f0801cf_27 := review .alternative 6
theorem rule_e5747f0801cf_27 (xs : List Item) :
    check_e5747f0801cf_27 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_e5747f0801cf_27 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_e5747f0801cf_27 (List.replicate 6 .no) = .clear := by decide
example : check_e5747f0801cf_27 (List.replicate 6 .unknown) = .pending := by decide
example : check_e5747f0801cf_27 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文
第三十四条　业主委员会履行下列职责：
（一）召集业主大会会议，报告物业管理实施情况；
（二）执行业主大会决定和决议，维护业主共同利益；
（三）与业主大会选聘的物业服务企业签订物业服务合同；
（四）及时了解业主、物业使用人的意见和建议，监督物业服务企业履行物业服务合同；
（五）监督管理规约的实施；
（六）督促业主交纳物业服务费及其他相关费用；
（七）组织和监督专项维修资金的筹集和使用；
（八）调解业主之间因物业使用、维护和管理产生的纠纷；
（九）法律、法规以及业主大会赋予的其他职责。
分项义务 · 「业主委员会履行下列职责：」
-/
def check_e5747f0801cf_34 := review .obligation 9
theorem rule_e5747f0801cf_34 (xs : List Item) :
    check_e5747f0801cf_34 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_e5747f0801cf_34 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_e5747f0801cf_34 (List.replicate 9 .yes) = .clear := by decide
example : check_e5747f0801cf_34 (List.replicate 9 .unknown) = .pending := by decide
example : check_e5747f0801cf_34 (List.replicate 8 .no) = .wrongCount := by decide

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文
第六十六条　物业管理区域内禁止下列行为：
（一）擅自改变按照规划建设的公共建筑和共用设施用途；
（二）擅自占用、挖掘物业管理区域内的道路、场地；
（三）损坏房屋承重结构、主体结构；
（四）违法搭建建筑物、构筑物；
（五）破坏或者擅自改变房屋外观；
（六）存放不符合安全标准的易燃、易爆、剧毒、腐蚀性、放射性等危险物品，或者存放、铺设超负荷物品；
（七）排放有毒、有害物质；
（八）随意堆放、倾倒、抛掷垃圾、杂物和露天焚烧；
（九）制造超标准的噪音、振动或者影响邻居采光、通风；
（十）侵占绿地、毁坏绿化植物和绿化设施；
（十一）占用、堵塞消防通道、安全出口，损坏消防设施、器材；
（十二）违反规定摆摊设点、占道经营、停放车辆；
（十三）违反规定饲养动物；
（十四）法律、法规以及管理规约禁止的其他行为。
违反前款规定的，业主、物业使用人有权投诉、举报，物业服务企业、业主委员会应当予以劝阻、制止；劝阻、制止无效的，应当及时报告有关行政主管部门，有关行政主管部门应当及时依法处理。业主、物业使用人对侵害自己合法权益的行为，可以依法向人民法院提起诉讼；业主委员会对侵害业主共同利益的行为，可以依法向人民法院提起诉讼。
分项禁止 · 「物业管理区域内禁止下列行为：」
-/
def check_e5747f0801cf_66 := review .prohibition 14
theorem rule_e5747f0801cf_66 (xs : List Item) :
    check_e5747f0801cf_66 xs = .prohibited ↔ xs.length = 14 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 14 xs
example : check_e5747f0801cf_66 (.yes :: List.replicate 13 .unknown) = .prohibited := by decide
example : check_e5747f0801cf_66 (List.replicate 14 .no) = .clear := by decide
example : check_e5747f0801cf_66 (List.replicate 14 .unknown) = .pending := by decide
example : check_e5747f0801cf_66 (List.replicate 13 .yes) = .wrongCount := by decide

/- 《青海省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c19d8a67b4
原文
第二条　本条例适用于本省行政区域内的生态环境保护及其监督管理活动。
地域和事项 · 「本条例适用于本省行政区域内的生态环境保护及其监督管理活动。」
-/
def domain_d11045ed66cf_2 : Domain := ⟨"青海省", "", "的生态环境保护及其监督管理活动", false⟩
def check_d11045ed66cf_2 := route domain_d11045ed66cf_2
theorem rule_d11045ed66cf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d11045ed66cf_2 p c fact other = .included ↔ territory domain_d11045ed66cf_2 p c ∧
    fact domain_d11045ed66cf_2.subject = .yes ∧ (domain_d11045ed66cf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d11045ed66cf_2 p c fact other
example : check_d11045ed66cf_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_d11045ed66cf_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d11045ed66cf_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174108071b75e78
原文
第二条　本省行政区域内电信设施的规划建设、安全保护等活动，适用本条例。
本条例所称电信设施，是指直接为社会公众提供电信服务并实现电信功能的通信设备、通信线路和配套设备。
地域和事项 · 「本省行政区域内电信设施的规划建设、安全保护等活动，适用本条例。」
-/
def domain_78c568db1442_2 : Domain := ⟨"青海省", "", "电信设施的规划建设、安全保护等活动", false⟩
def check_78c568db1442_2 := route domain_78c568db1442_2
theorem rule_78c568db1442_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_78c568db1442_2 p c fact other = .included ↔ territory domain_78c568db1442_2 p c ∧
    fact domain_78c568db1442_2.subject = .yes ∧ (domain_78c568db1442_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_78c568db1442_2 p c fact other
example : check_78c568db1442_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_78c568db1442_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_78c568db1442_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ace47eb512a
原文
第二条　本省行政区域内电梯的生产（包括设计、制造、安装、改造、修理）、经营、使用、维护保养、检验检测、监督管理等活动，适用本条例。
本条例所称电梯，包括载人（货）电梯、自动扶梯、自动人行道等，具体范围按照国务院批准的特种设备目录确定。
地域和事项 · 「本省行政区域内电梯的生产（包括设计、制造、安装、改造、修理）、经营、使用、维护保养、检验检测、监督管理等活动，适用本条例。」
-/
def domain_f59bb485620d_2 : Domain := ⟨"青海省", "", "电梯的生产（包括设计、制造、安装、改造、修理）、经营、使用、维护保养、检验检测、监督管理等活动", false⟩
def check_f59bb485620d_2 := route domain_f59bb485620d_2
theorem rule_f59bb485620d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f59bb485620d_2 p c fact other = .included ↔ territory domain_f59bb485620d_2 p c ∧
    fact domain_f59bb485620d_2.subject = .yes ∧ (domain_f59bb485620d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f59bb485620d_2 p c fact other
example : check_f59bb485620d_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_f59bb485620d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f59bb485620d_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ace47eb512a
原文
第十九条　电梯使用单位应当承担电梯安全管理责任，对电梯的使用安全负责，并履行下列职责：
（一）在电梯轿厢或者出入口显著位置张贴特种设备使用标志、安全注意事项、警示标志、应急救援和投诉电话号码等，并在消防电梯首层张贴醒目标志；
（二）保证视频监控设施正常运行，视频信息至少保存三十日；
（三）向电信运营企业申请通信网络信号覆盖，为通信网络建设提供便利条件，配合电信运营企业装设通信设施；
（四）委托取得相应许可的单位实施电梯改造、修理和维护保养，对维护保养进行现场监督和确认，并配合做好安全工作；
（五）保持应急救援通道畅通，保证紧急报警装置有效使用；
（六）电梯出现故障或者存在安全隐患，立即通知电梯维护保养单位进行处理，需要停止使用的，在显著位置进行公示，设置安全警示标志，并告知电梯停止使用的原因、恢复使用日期等；
（七）接到乘客被困电梯轿厢报告后，五分钟内通知电梯维护保养单位或者专业救援队伍实施救援，并做好被困人员的安抚工作；
（八）在电梯检验合格有效期届满前一个月向电梯检验机构提出定期检验要求，并配合电梯检验机构完成检验工作；
（九）运载易造成电梯损坏的建筑材料、建筑垃圾以及家具电器等物品时，采取有效安全防护措施或者安排人员进行现场管理；
（十）对电梯轿厢进行装修的，采用防火、环保材料，并符合安全技术规范和标准，装修后的电梯经制造单位或者维护保养单位安全性能测试合格后方可使用；
（十一）电梯轿厢、井道、机房加装设施设备时符合安全技术规范和标准，并通知电梯制造或者维护保养单位现场指导；
（十二）电梯轿厢内设置视频、图片、文字时，符合安全技术规范和标准，不得遮挡特种设备使用标志、安全注意事项、安全警示标志、应急救援和投诉电话号码等；
（十三）自行购买的电梯零部件，其质量和安全性能符合安全技术规范和标准；
（十四）法律、法规规定的其他职责。
分项义务 · 「电梯使用单位应当承担电梯安全管理责任，对电梯的使用安全负责，并履行下列职责：」
-/
def check_f59bb485620d_19 := review .obligation 14
theorem rule_f59bb485620d_19 (xs : List Item) :
    check_f59bb485620d_19 xs = .unmet ↔ xs.length = 14 ∧ Item.no ∈ xs :=
  finding_iff .obligation 14 xs
example : check_f59bb485620d_19 (.no :: List.replicate 13 .unknown) = .unmet := by decide
example : check_f59bb485620d_19 (List.replicate 14 .yes) = .clear := by decide
example : check_f59bb485620d_19 (List.replicate 14 .unknown) = .pending := by decide
example : check_f59bb485620d_19 (List.replicate 13 .no) = .wrongCount := by decide

/- 《青海省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ace47eb512a
原文
第二十二条　乘客使用电梯应当文明有序，按照安全注意事项和警示标志正确使用电梯，不得实施下列行为：
（一）采用扒撬等非正常手段开启电梯层门、轿门；
（二）在电梯内嬉戏、打闹、蹦跳，或者在运行的自动扶梯、自动人行道逆行以及在其出入口滞留；
（三）拆除、破坏电梯的特种设备使用标志、安全注意事项、警示标志、应急救援、投诉电话号码和紧急报警装置、安全部件及其他附属设施；
（四）超过额定载荷使用电梯；
（五）违反法律法规规定，携带易燃、易爆、腐蚀性强等危险物品乘坐电梯；
（六）乘用明示处于非正常状态的电梯；
（七）运送建筑材料、建筑垃圾及家具电器等易造成电梯损坏的物品时，未采取安全防护措施；
（八）其他危及电梯安全运行的行为。
精神病患者、智障者、学龄前儿童等不能控制自身行为的人乘坐电梯，应当有能够确保其乘梯安全的成年人陪护。
乘用的电梯发生故障时，乘客应当及时与电梯安全管理人员取得联系，服从电梯安全管理人员的指挥。
分项禁止 · 「乘客使用电梯应当文明有序，按照安全注意事项和警示标志正确使用电梯，不得实施下列行为：」
-/
def check_f59bb485620d_22 := review .prohibition 8
theorem rule_f59bb485620d_22 (xs : List Item) :
    check_f59bb485620d_22 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_f59bb485620d_22 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_f59bb485620d_22 (List.replicate 8 .no) = .clear := by decide
example : check_f59bb485620d_22 (List.replicate 8 .unknown) = .pending := by decide
example : check_f59bb485620d_22 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《青海省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ace47eb512a
原文
第二十八条　电梯维护保养单位发现电梯使用单位有下列情形之一的，应当及时向所在地县级以上人民政府市场监督管理部门报告：
（一）使用未办理使用登记电梯的；
（二）使用未经定期检验或者检验不合格电梯的；
（三）使用存在严重事故隐患、报停、报废电梯的；
（四）使用报废、翻新部件拼装电梯的；
（五）违法进行电梯维护保养、修理、改造的；
（六）其他危及电梯安全使用的情形。
县级以上人民政府市场监督管理部门接到电梯维护保养单位报告后，应当按照有关规定及时予以处理。
列举情形之一 · 「电梯维护保养单位发现电梯使用单位有下列情形之一的，应当及时向所在地县级以上人民政府市场监督管理部门报告：」
-/
def check_f59bb485620d_28 := review .alternative 6
theorem rule_f59bb485620d_28 (xs : List Item) :
    check_f59bb485620d_28 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_f59bb485620d_28 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_f59bb485620d_28 (List.replicate 6 .no) = .clear := by decide
example : check_f59bb485620d_28 (List.replicate 6 .unknown) = .pending := by decide
example : check_f59bb485620d_28 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《青海省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ace47eb512a
原文
第三十六条　电梯有下列情形之一的，电梯使用单位可以委托电梯检验机构、型式试验机构或者电梯制造单位进行安全评估：
（一）电梯使用超过十五年的；
（二）受到火灾、水灾、地震等灾害影响电梯安全运行的；
（三）电梯使用单位认为需要安全评估的。
电梯使用单位应当在电梯显著位置公布安全评估结果，并根据
评估结果确定电梯继续使用或者进行改造、修理、报废。
列举情形之一 · 「电梯有下列情形之一的，电梯使用单位可以委托电梯检验机构、型式试验机构或者电梯制造单位进行安全评估：」
-/
def check_f59bb485620d_36 := review .alternative 3
theorem rule_f59bb485620d_36 (xs : List Item) :
    check_f59bb485620d_36 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_f59bb485620d_36 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_f59bb485620d_36 (List.replicate 3 .no) = .clear := by decide
example : check_f59bb485620d_36 (List.replicate 3 .unknown) = .pending := by decide
example : check_f59bb485620d_36 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《青海省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175545c42492277
原文
第二条　本省行政区域内从事畜禽屠宰及其监督管理活动，适用本条例。
本条例所称畜禽，是指猪、牛、羊、鸡、鸭、鹅等家畜家禽。
本条例所称畜禽产品，是指畜禽屠宰后未经加工的肉、脂、脏器、血液、骨、头、蹄、尾、爪、翅、皮等。
地域和事项 · 「本省行政区域内从事畜禽屠宰及其监督管理活动，适用本条例。」
-/
def domain_0c10d2f0eeb1_2 : Domain := ⟨"青海省", "", "从事畜禽屠宰及其监督管理活动", false⟩
def check_0c10d2f0eeb1_2 := route domain_0c10d2f0eeb1_2
theorem rule_0c10d2f0eeb1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0c10d2f0eeb1_2 p c fact other = .included ↔ territory domain_0c10d2f0eeb1_2 p c ∧
    fact domain_0c10d2f0eeb1_2.subject = .yes ∧ (domain_0c10d2f0eeb1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0c10d2f0eeb1_2 p c fact other
example : check_0c10d2f0eeb1_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_0c10d2f0eeb1_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0c10d2f0eeb1_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省盐湖产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4900b75bf1
原文
第二条　本省行政区域内盐湖产业高质量发展的相关活动，适用本条例。
本条例所称盐湖资源，是指富含钾盐、钠盐、镁盐、锂盐、硼盐、锶盐等，以及含有铷、铯、溴、碘等元素的单一组份或者多组份共生、伴生的盐类矿产。
本条例所称盐湖产业，是指从事盐湖资源的勘查、开采、保护、开发、利用的相关产业。
本条例所称盐湖企业，是指从事盐湖资源的勘查、开采、保护、开发、利用的企业。
地域和事项 · 「本省行政区域内盐湖产业高质量发展的相关活动，适用本条例。」
-/
def domain_39a728ffefc6_2 : Domain := ⟨"青海省", "", "盐湖产业高质量发展的相关活动", false⟩
def check_39a728ffefc6_2 := route domain_39a728ffefc6_2
theorem rule_39a728ffefc6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_39a728ffefc6_2 p c fact other = .included ↔ territory domain_39a728ffefc6_2 p c ∧
    fact domain_39a728ffefc6_2.subject = .yes ∧ (domain_39a728ffefc6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_39a728ffefc6_2 p c fact other
example : check_39a728ffefc6_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_39a728ffefc6_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_39a728ffefc6_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文
第二十三条　开采矿产资源，应当符合下列要求：
（一）按照经批准的矿产资源开发利用方案和设计要求施工；
（二）采取合理的开采顺序、方法和选矿工艺；
（三）开采回采率、采矿贫化率和选矿回收率应当达到设计要求，或者符合地质矿产主管部门核定的标准，不得采富弃贫，擅自丢弃矿体；
（四）对具有工业价值的共生、伴生矿产，在技术可行、经济合理的条件下，必须综合回收；对暂时不能综合回收利用的矿产，应当采取有效的保护措施。
开采液体矿产的，采矿权人应按规定进行动态监测，并向省人民政府地质矿产主管部门报送监测资料。
禁止采取破坏性的采矿方法开采矿产资源。
分项义务 · 「开采矿产资源，应当符合下列要求：」
-/
def check_06a1ef19c08b_23 := review .obligation 4
theorem rule_06a1ef19c08b_23 (xs : List Item) :
    check_06a1ef19c08b_23 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_06a1ef19c08b_23 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_06a1ef19c08b_23 (List.replicate 4 .yes) = .clear := by decide
example : check_06a1ef19c08b_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_06a1ef19c08b_23 (List.replicate 3 .no) = .wrongCount := by decide

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文
第四十三条　转让采矿权，应当具备下列条件：
（一）矿山企业投入采矿满一年；
（二）采矿权属无争议；
（三）按照国家有关规定已经缴纳采矿使用费、采矿权价款、矿产资源补偿费和资源税；
（四）国务院地质矿产主管部门规定的其他条件。
国有矿山企业在申请转让采矿权前，应当征得矿山企业主管部门的同意。
分项义务 · 「转让采矿权，应当具备下列条件：」
-/
def check_06a1ef19c08b_43 := review .obligation 4
theorem rule_06a1ef19c08b_43 (xs : List Item) :
    check_06a1ef19c08b_43 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_06a1ef19c08b_43 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_06a1ef19c08b_43 (List.replicate 4 .yes) = .clear := by decide
example : check_06a1ef19c08b_43 (List.replicate 4 .unknown) = .pending := by decide
example : check_06a1ef19c08b_43 (List.replicate 3 .no) = .wrongCount := by decide

/- 《青海省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e2e84483
原文
第二条　本省行政区域内的社会科学普及，适用本条例。
本条例所称社会科学普及，是指采取公众易于理解、接受和参与的方式，普及社会科学知识、传播科学思想、倡导科学方法、弘扬科学精神和人文精神的活动。
地域和事项 · 「本省行政区域内的社会科学普及，适用本条例。」
-/
def domain_5d4de8d3b67a_2 : Domain := ⟨"青海省", "", "的社会科学普及", false⟩
def check_5d4de8d3b67a_2 := route domain_5d4de8d3b67a_2
theorem rule_5d4de8d3b67a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5d4de8d3b67a_2 p c fact other = .included ↔ territory domain_5d4de8d3b67a_2 p c ∧
    fact domain_5d4de8d3b67a_2.subject = .yes ∧ (domain_5d4de8d3b67a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5d4de8d3b67a_2 p c fact other
example : check_5d4de8d3b67a_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_5d4de8d3b67a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5d4de8d3b67a_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
