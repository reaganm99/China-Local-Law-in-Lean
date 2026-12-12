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

/- 《承德避暑山庄及周围寺庙保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e72c94264e4
原文
第十九条　承德避暑山庄及周围寺庙的保护工程应当遵守下列规定：
（一）文物保护工程必须遵守不改变文物原状的原则；
（二）承担文物保护工程的勘察、设计、施工、监理的单位，应当同时取得文物行政部门和住房和城乡建设主管部门发给的相应等级的资质证书；
（三）文物保护工程的勘察设计方案，应当报国家文物行政部门批准；
（四）文物保护工程应当按工序分阶段验收。重大工程告一段落时，由项目审批部门组织或者委托有关单位进行阶段验收；工程竣工后，经原申报部门初验合格后报项目审批部门验收。
分项义务 · 「承德避暑山庄及周围寺庙的保护工程应当遵守下列规定：」
-/
def check_110a8015eabd_19 := review .obligation 4
theorem rule_110a8015eabd_19 (xs : List Item) :
    check_110a8015eabd_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_110a8015eabd_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_110a8015eabd_19 (List.replicate 4 .yes) = .clear := by decide
example : check_110a8015eabd_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_110a8015eabd_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《河北省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0490b0847087
原文
第二条　本省行政区域内的专利工作及其相关活动，适用本条例。
地域和事项 · 「本省行政区域内的专利工作及其相关活动，适用本条例。」
-/
def domain_d0d27f7af7c3_2 : Domain := ⟨"河北省", "", "的专利工作及其相关活动", false⟩
def check_d0d27f7af7c3_2 := route domain_d0d27f7af7c3_2
theorem rule_d0d27f7af7c3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d0d27f7af7c3_2 p c fact other = .included ↔ territory domain_d0d27f7af7c3_2 p c ∧
    fact domain_d0d27f7af7c3_2.subject = .yes ∧ (domain_d0d27f7af7c3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d0d27f7af7c3_2 p c fact other
example : check_d0d27f7af7c3_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_d0d27f7af7c3_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d0d27f7af7c3_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2536f903d06
原文
第二条　本条例适用于本省行政区域内的中医药医疗、预防、保健、科研、教育、产业、文化、对外交流与合作以及监督管理等活动。
地域和事项 · 「本条例适用于本省行政区域内的中医药医疗、预防、保健、科研、教育、产业、文化、对外交流与合作以及监督管理等活动。」
-/
def domain_d4b8ae194634_2 : Domain := ⟨"河北省", "", "的中医药医疗、预防、保健、科研、教育、产业、文化、对外交流与合作以及监督管理等活动", false⟩
def check_d4b8ae194634_2 := route domain_d4b8ae194634_2
theorem rule_d4b8ae194634_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d4b8ae194634_2 p c fact other = .included ↔ territory domain_d4b8ae194634_2 p c ∧
    fact domain_d4b8ae194634_2.subject = .yes ∧ (domain_d4b8ae194634_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d4b8ae194634_2 p c fact other
example : check_d4b8ae194634_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_d4b8ae194634_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d4b8ae194634_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407fa1c9b754f
原文
第二条　在本省行政区域内通过人力资源市场求职、招聘和开展人力资源服务，适用本条例。
本条例所称人力资源市场，是指人力资源的供给方与需求方通过市场机制实现人力资源交流配置，以及人力资源服务机构为供需双方提供相关服务行为的总称。
地域和事项 · 「在本省行政区域内通过人力资源市场求职、招聘和开展人力资源服务，适用本条例。」
-/
def domain_5e84e09d7002_2 : Domain := ⟨"河北省", "", "通过人力资源市场求职、招聘和开展人力资源服务", false⟩
def check_5e84e09d7002_2 := route domain_5e84e09d7002_2
theorem rule_5e84e09d7002_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5e84e09d7002_2 p c fact other = .included ↔ territory domain_5e84e09d7002_2 p c ∧
    fact domain_5e84e09d7002_2.subject = .yes ∧ (domain_5e84e09d7002_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5e84e09d7002_2 p c fact other
example : check_5e84e09d7002_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_5e84e09d7002_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5e84e09d7002_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省人民代表大会常务委员会关于加强扬尘污染防治的决定》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a754f2ad08de
原文
第四条　各级人民政府对本行政区域内的大气环境质量负责，统一领导本行政区域内的扬尘污染防治工作。
县级以上人民政府应当履行下列职责：
（一）根据大气污染防治规划，制定扬尘污染防治专项规划和总体防治方案，组织划定扬尘污染控制区域，明确扬尘污染防治的目标和措施；
（二）建立扬尘污染防治统筹协调、长效管理和资金投入保障机制；
（三）建立健全扬尘污染防治监督检查、绩效考核、责任追究、社会公众满意度评价等制度以及应对重污染天气扬尘污染防治应急机制。
乡（镇）人民政府、街道办事处在县（市、区）人民政府的指导下，根据本地区的实际，组织开展扬尘污染防治工作。
各级经济开发区、工业园区按照同级人民政府赋予的管理权限对辖区内的扬尘污染防治实施监督管理。
居（村）民委员会对本区域内违反扬尘污染防治规定的行为，应当予以劝阻，或者向有关部门报告并协助主管部门依法处理。
分项义务 · 「县级以上人民政府应当履行下列职责：」
-/
def check_0f9c5f9df0f8_4 := review .obligation 3
theorem rule_0f9c5f9df0f8_4 (xs : List Item) :
    check_0f9c5f9df0f8_4 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_0f9c5f9df0f8_4 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_0f9c5f9df0f8_4 (List.replicate 3 .yes) = .clear := by decide
example : check_0f9c5f9df0f8_4 (List.replicate 3 .unknown) = .pending := by decide
example : check_0f9c5f9df0f8_4 (List.replicate 2 .no) = .wrongCount := by decide

/- 《河北省人民代表大会常务委员会关于厉行节约、反对餐饮浪费的规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e24879d3f88
原文
第二条　本规定适用于本省行政区域内厉行节约、反对餐饮浪费及其监督管理活动。
地域和事项 · 「本规定适用于本省行政区域内厉行节约、反对餐饮浪费及其监督管理活动。」
-/
def domain_18b160e79133_2 : Domain := ⟨"河北省", "", "厉行节约、反对餐饮浪费及其监督管理活动", false⟩
def check_18b160e79133_2 := route domain_18b160e79133_2
theorem rule_18b160e79133_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_18b160e79133_2 p c fact other = .included ↔ territory domain_18b160e79133_2 p c ∧
    fact domain_18b160e79133_2.subject = .yes ∧ (domain_18b160e79133_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_18b160e79133_2 p c fact other
example : check_18b160e79133_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_18b160e79133_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_18b160e79133_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省人民防空工程维护与使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5d3053611
原文
第三条　本省行政区域内人民防空工程维护与使用的管理，适用本条例。
地域和事项 · 「本省行政区域内人民防空工程维护与使用的管理，适用本条例。」
-/
def domain_a0f76a8a81c4_3 : Domain := ⟨"河北省", "", "人民防空工程维护与使用的管理", false⟩
def check_a0f76a8a81c4_3 := route domain_a0f76a8a81c4_3
theorem rule_a0f76a8a81c4_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a0f76a8a81c4_3 p c fact other = .included ↔ territory domain_a0f76a8a81c4_3 p c ∧
    fact domain_a0f76a8a81c4_3.subject = .yes ∧ (domain_a0f76a8a81c4_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_a0f76a8a81c4_3 p c fact other
example : check_a0f76a8a81c4_3 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_a0f76a8a81c4_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a0f76a8a81c4_3 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874e80132d0
原文
第二条　本条例适用于本省行政区域内对商品价格、服务价格和行政事业性收费的监督检查。
地域和事项 · 「本条例适用于本省行政区域内对商品价格、服务价格和行政事业性收费的监督检查。」
-/
def domain_5c978e7381f0_2 : Domain := ⟨"河北省", "", "对商品价格、服务价格和行政事业性收费的监督检查", false⟩
def check_5c978e7381f0_2 := route domain_5c978e7381f0_2
theorem rule_5c978e7381f0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5c978e7381f0_2 p c fact other = .included ↔ territory domain_5c978e7381f0_2 p c ∧
    fact domain_5c978e7381f0_2.subject = .yes ∧ (domain_5c978e7381f0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5c978e7381f0_2 p c fact other
example : check_5c978e7381f0_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_5c978e7381f0_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5c978e7381f0_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7
原文
第二十条　职工董事、职工监事除履行与其他董事、监事相同的职责外，还应当履行下列职责：
（一）代表职工参与决策，履行监督职责；
（二）在董事会、监事会会议上如实反映职工代表大会的决议、决定；
（三）定期听取职工意见、建议，向董事会如实反映职工代表大会对涉及职工切身利益的重大事项的意见；
（四）向职工代表大会负责，定期报告工作。
分项义务 · 「职工董事、职工监事除履行与其他董事、监事相同的职责外，还应当履行下列职责：」
-/
def check_0137303619b7_20 := review .obligation 4
theorem rule_0137303619b7_20 (xs : List Item) :
    check_0137303619b7_20 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_0137303619b7_20 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_0137303619b7_20 (List.replicate 4 .yes) = .clear := by decide
example : check_0137303619b7_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_0137303619b7_20 (List.replicate 3 .no) = .wrongCount := by decide

/- 《河北省企业集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833
原文
第二条　本省行政区域内的企业与职工方开展集体协商，签订、履行集体合同，适用本条例。
地域和事项 · 「本省行政区域内的企业与职工方开展集体协商，签订、履行集体合同，适用本条例。」
-/
def domain_2e375e61cdda_2 : Domain := ⟨"河北省", "", "的企业与职工方开展集体协商，签订、履行集体合同", false⟩
def check_2e375e61cdda_2 := route domain_2e375e61cdda_2
theorem rule_2e375e61cdda_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2e375e61cdda_2 p c fact other = .included ↔ territory domain_2e375e61cdda_2 p c ∧
    fact domain_2e375e61cdda_2.subject = .yes ∧ (domain_2e375e61cdda_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2e375e61cdda_2 p c fact other
example : check_2e375e61cdda_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_2e375e61cdda_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2e375e61cdda_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省企业集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833
原文
第十三条　集体协商代表应当履行下列职责：
（一）参加集体协商；
（二）收集、整理并如实提供与集体协商有关的情况和资料；
（三）听取和收集本方人员意见，接受询问，及时通报协商情况；
（四）参加集体协商争议的处理；
（五）监督集体合同或者专项集体合同的履行；
（六）其他法定职责。
分项义务 · 「集体协商代表应当履行下列职责：」
-/
def check_2e375e61cdda_13 := review .obligation 6
theorem rule_2e375e61cdda_13 (xs : List Item) :
    check_2e375e61cdda_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_2e375e61cdda_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_2e375e61cdda_13 (List.replicate 6 .yes) = .clear := by decide
example : check_2e375e61cdda_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_2e375e61cdda_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《河北省企业集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833
原文
第三十二条　有下列情形之一的，可以变更或者解除集体合同、专项集体合同：
（一）双方协商一致的；
（二）订立集体合同所依据的法律、法规、规章及地方政府规定的劳动标准和条件已经修改或者废止的；
（三）因不可抗力致使集体合同部分不能履行或者全部不能履行的；
（四）企业停产、解散、破产，致使集体合同无法履行的；
（五）法律、法规规定的其他情形。
集体合同有效期内，企业变更名称、法定代表人、主要负责人以及职工方首席协商代表变动等事项，不影响集体合同效力。
列举情形之一 · 「有下列情形之一的，可以变更或者解除集体合同、专项集体合同：」
-/
def check_2e375e61cdda_32 := review .alternative 5
theorem rule_2e375e61cdda_32 (xs : List Item) :
    check_2e375e61cdda_32 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_2e375e61cdda_32 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_2e375e61cdda_32 (List.replicate 5 .no) = .clear := by decide
example : check_2e375e61cdda_32 (List.replicate 5 .unknown) = .pending := by decide
example : check_2e375e61cdda_32 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《河北省企业集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833
原文
第三十三条　开展集体协商，职工方与企业应当采用平和、理性的方式，维护本企业正常的生产、工作秩序，不得采取下列行为：
（一）限制协商代表人身自由，或者对其进行侮辱、威胁、恐吓、暴力伤害；
（二）拒绝或者阻碍职工进入劳动场所，拒绝提供生产工具或者其他劳动条件，拒绝提供与集体协商议题相关的资料或者提供虚假资料；
（三）违反劳动合同约定，不完成劳动任务，或者以各种方式迫使企业其他员工离开工作岗位；
（四）破坏企业设备、工具等扰乱企业正常生产、工作秩序和社会公共秩序的行为；
（五）干扰、阻碍集体协商的其他行为。
分项禁止 · 「开展集体协商，职工方与企业应当采用平和、理性的方式，维护本企业正常的生产、工作秩序，不得采取下列行为：」
-/
def check_2e375e61cdda_33 := review .prohibition 5
theorem rule_2e375e61cdda_33 (xs : List Item) :
    check_2e375e61cdda_33 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_2e375e61cdda_33 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_2e375e61cdda_33 (List.replicate 5 .no) = .clear := by decide
example : check_2e375e61cdda_33 (List.replicate 5 .unknown) = .pending := by decide
example : check_2e375e61cdda_33 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《河北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2542cd13bf5
原文
第二条　本条例适用于本省行政区域内优化营商环境的相关工作。
本条例所称营商环境，是指企业、个体工商户等经营主体在市场经济活动中所涉及的体制机制性因素和条件。
地域和事项 · 「本条例适用于本省行政区域内优化营商环境的相关工作。」
-/
def domain_3fa898fd068d_2 : Domain := ⟨"河北省", "", "优化营商环境的相关工作", false⟩
def check_3fa898fd068d_2 := route domain_3fa898fd068d_2
theorem rule_3fa898fd068d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3fa898fd068d_2 p c fact other = .included ↔ territory domain_3fa898fd068d_2 p c ∧
    fact domain_3fa898fd068d_2.subject = .yes ∧ (domain_3fa898fd068d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3fa898fd068d_2 p c fact other
example : check_3fa898fd068d_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_3fa898fd068d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3fa898fd068d_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2542cd13bf5
原文
第三十九条　商业银行等金融机构应当按照国家有关规定规范收费行为，向社会公开设立企业账户的服务标准、资费标准和办理时限，接受社会监督，不得实施下列行为：
（一）未按照规定披露服务价格信息；
（二）向经营主体违规收取服务费用；
（三）转嫁依法依规应当由金融机构承担的费用；
（四）在融资服务中不落实对中小微企业收费优惠政策；
（五）在授信中对中小微企业设置歧视性规定；
（六）在信贷审批时，强制企业购买保险、理财、基金或者其他资产管理产品等；
（七）强制设定或者协商约定企业将部分信贷资金转为存款；
（八）除存单质押贷款、保证金类业务外，将存款作为审批和发放贷款的前提条件；
（九）设置其他不合理的限制条件。
分项禁止 · 「商业银行等金融机构应当按照国家有关规定规范收费行为，向社会公开设立企业账户的服务标准、资费标准和办理时限，接受社会监督，不得实施下列行为：」
-/
def check_3fa898fd068d_39 := review .prohibition 9
theorem rule_3fa898fd068d_39 (xs : List Item) :
    check_3fa898fd068d_39 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_3fa898fd068d_39 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_3fa898fd068d_39 (List.replicate 9 .no) = .clear := by decide
example : check_3fa898fd068d_39 (List.replicate 9 .unknown) = .pending := by decide
example : check_3fa898fd068d_39 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文
第二条　本省行政区域内促进行政审批标准化、规范化、便利化及其相关监督管理，适用本条例。
地域和事项 · 「本省行政区域内促进行政审批标准化、规范化、便利化及其相关监督管理，适用本条例。」
-/
def domain_cf896130120c_2 : Domain := ⟨"河北省", "", "促进行政审批标准化、规范化、便利化及其相关监督管理", false⟩
def check_cf896130120c_2 := route domain_cf896130120c_2
theorem rule_cf896130120c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cf896130120c_2 p c fact other = .included ↔ territory domain_cf896130120c_2 p c ∧
    fact domain_cf896130120c_2.subject = .yes ∧ (domain_cf896130120c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cf896130120c_2 p c fact other
example : check_cf896130120c_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_cf896130120c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cf896130120c_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省体育设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875d36933b6
原文
第十五条　任何单位和个人不得改变公共体育设施的使用性质或者减少其使用面积。
因城市规划确需拆迁公共体育设施的，应当经县级以上人民政府体育行政主管部门、建设行政主管部门和土地行政主管部门同意，报同级人民政府批准。
按照前款规定拆迁公共体育设施的，应当符合下列要求：
（一）按照原有的性质，高于原有的标准、规模重新建设；
（二）重建公共体育设施的选址应当与城市规划相一致；
（三）具备重建公共体育设施的资金；
（四）重建先于拆迁。
分项义务 · 「按照前款规定拆迁公共体育设施的，应当符合下列要求：」
-/
def check_d0ae82183e88_15 := review .obligation 4
theorem rule_d0ae82183e88_15 (xs : List Item) :
    check_d0ae82183e88_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d0ae82183e88_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d0ae82183e88_15 (List.replicate 4 .yes) = .clear := by decide
example : check_d0ae82183e88_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_d0ae82183e88_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《河北省供热用热管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f33d977529
原文
第二条　在本省行政区域内从事供热规划、建设、经营、监督管理和用热等活动，适用本规定。
本规定所称供热，是指由供热企业利用热电联产、区域锅炉、工业余热、地热等方式所产生的热水、蒸汽等热源，通过管网及其他设施向热用户有偿提供生产和生活用热的行为。
地域和事项 · 「在本省行政区域内从事供热规划、建设、经营、监督管理和用热等活动，适用本规定。」
-/
def domain_cd7fc4f3f073_2 : Domain := ⟨"河北省", "", "从事供热规划、建设、经营、监督管理和用热等活动", false⟩
def check_cd7fc4f3f073_2 := route domain_cd7fc4f3f073_2
theorem rule_cd7fc4f3f073_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cd7fc4f3f073_2 p c fact other = .included ↔ territory domain_cd7fc4f3f073_2 p c ∧
    fact domain_cd7fc4f3f073_2.subject = .yes ∧ (domain_cd7fc4f3f073_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cd7fc4f3f073_2 p c fact other
example : check_cd7fc4f3f073_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_cd7fc4f3f073_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cd7fc4f3f073_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省促进企业技术创新条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688303f28b1887
原文
第二条　本省行政区域内企业的技术创新及相关活动，适用本条例。
本条例所称企业技术创新，是指企业通过研究开发、成果转化，或者将已有的技术进行应用创新，提供新技术、新工艺、新材料、新产品、新装备、新服务等，并实现其市场价值的活动。
地域和事项 · 「本省行政区域内企业的技术创新及相关活动，适用本条例。」
-/
def domain_7f143edc13b5_2 : Domain := ⟨"河北省", "", "企业的技术创新及相关活动", false⟩
def check_7f143edc13b5_2 := route domain_7f143edc13b5_2
theorem rule_7f143edc13b5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7f143edc13b5_2 p c fact other = .included ↔ territory domain_7f143edc13b5_2 p c ∧
    fact domain_7f143edc13b5_2.subject = .yes ∧ (domain_7f143edc13b5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7f143edc13b5_2 p c fact other
example : check_7f143edc13b5_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_7f143edc13b5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7f143edc13b5_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff33ce4071
原文
第二条　本省行政区域内水泥、预拌混凝土和预拌砂浆的生产、经营、运输、使用及其监督管理，适用本条例。
地域和事项 · 「本省行政区域内水泥、预拌混凝土和预拌砂浆的生产、经营、运输、使用及其监督管理，适用本条例。」
-/
def domain_9a942f8bab6c_2 : Domain := ⟨"河北省", "", "水泥、预拌混凝土和预拌砂浆的生产、经营、运输、使用及其监督管理", false⟩
def check_9a942f8bab6c_2 := route domain_9a942f8bab6c_2
theorem rule_9a942f8bab6c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9a942f8bab6c_2 p c fact other = .included ↔ territory domain_9a942f8bab6c_2 p c ∧
    fact domain_9a942f8bab6c_2.subject = .yes ∧ (domain_9a942f8bab6c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9a942f8bab6c_2 p c fact other
example : check_9a942f8bab6c_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_9a942f8bab6c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9a942f8bab6c_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded
原文
第二条　在本省行政区域内进行科技成果转化及相关活动，适用本条例。
地域和事项 · 「在本省行政区域内进行科技成果转化及相关活动，适用本条例。」
-/
def domain_71bf86719977_2 : Domain := ⟨"河北省", "", "进行科技成果转化及相关活动", false⟩
def check_71bf86719977_2 := route domain_71bf86719977_2
theorem rule_71bf86719977_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_71bf86719977_2 p c fact other = .included ↔ territory domain_71bf86719977_2 p c ∧
    fact domain_71bf86719977_2.subject = .yes ∧ (domain_71bf86719977_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_71bf86719977_2 p c fact other
example : check_71bf86719977_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_71bf86719977_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_71bf86719977_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省促进绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b79aba60bb6
原文
第二条　本省行政区域内从事绿色建筑规划、设计、建设、改造、运营、拆除等活动及其监督管理，适用本条例。
本条例所称绿色建筑，是指在全寿命期内，节约资源、保护环境、减少污染，为人们提供安全、健康、适用、宜居和高效的使用空间，最大限度地实现人与自然和谐共生的高质量建筑。
地域和事项 · 「本省行政区域内从事绿色建筑规划、设计、建设、改造、运营、拆除等活动及其监督管理，适用本条例。」
-/
def domain_a3771ea957b4_2 : Domain := ⟨"河北省", "", "从事绿色建筑规划、设计、建设、改造、运营、拆除等活动及其监督管理", false⟩
def check_a3771ea957b4_2 := route domain_a3771ea957b4_2
theorem rule_a3771ea957b4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a3771ea957b4_2 p c fact other = .included ↔ territory domain_a3771ea957b4_2 p c ∧
    fact domain_a3771ea957b4_2.subject = .yes ∧ (domain_a3771ea957b4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a3771ea957b4_2 p c fact other
example : check_a3771ea957b4_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_a3771ea957b4_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a3771ea957b4_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省促进绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b79aba60bb6
原文
第十九条　绿色建筑的运营应当符合下列要求：
（一）制定节能、节水、绿化、垃圾处理、维护维修等管理制度；
（二）保障节能、节水设施以及建筑用能分项计量、数据采集传输装置等自动监控设备正常运行；
（三）维护维修外墙、外窗等建筑围护结构以及有关设施设备；
（四）国家和本省规定的其他要求。
分项义务 · 「绿色建筑的运营应当符合下列要求：」
-/
def check_a3771ea957b4_19 := review .obligation 4
theorem rule_a3771ea957b4_19 (xs : List Item) :
    check_a3771ea957b4_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_a3771ea957b4_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_a3771ea957b4_19 (List.replicate 4 .yes) = .clear := by decide
example : check_a3771ea957b4_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_a3771ea957b4_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《河北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23
原文
第二条　本省行政区域内的信息化规划与建设、信息产业发展、信息资源开发利用、信息技术推广应用、网络安全监督与保障以及相关管理和服务活动，适用本条例。
法律、行政法规另有规定的，从其规定。
地域及另有规定 · 「本省行政区域内的信息化规划与建设、信息产业发展、信息资源开发利用、信息技术推广应用、网络安全监督与保障以及相关管理和服务活动，适用本条例。法律、行政法规另有规定的，从其规定。」
-/
def domain_c9b994ca9f88_2 : Domain := ⟨"河北省", "", "的信息化规划与建设、信息产业发展、信息资源开发利用、信息技术推广应用、网络安全监督与保障以及相关管理和服务活动", true⟩
def check_c9b994ca9f88_2 := route domain_c9b994ca9f88_2
theorem rule_c9b994ca9f88_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c9b994ca9f88_2 p c fact other = .included ↔ territory domain_c9b994ca9f88_2 p c ∧
    fact domain_c9b994ca9f88_2.subject = .yes ∧ (domain_c9b994ca9f88_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c9b994ca9f88_2 p c fact other
example : check_c9b994ca9f88_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_c9b994ca9f88_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c9b994ca9f88_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide
example : check_c9b994ca9f88_2 "河北省" "" (fun _ => .yes) .yes = .refer := by decide
example : check_c9b994ca9f88_2 "河北省" "" (fun _ => .yes) .unknown = .unconfirmed := by decide

/- 《河北省先进制造业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d904dfc906737
原文
第二条　本省行政区域内促进先进制造业发展及其相关活动，适用本条例。
本条例所称先进制造业，是指围绕传统产业转型升级、新兴产业发展壮大、未来产业超前布局等，应用先进的技术、工艺、材料、装备和数据等新型生产要素，采用先进的生产组织方式和制造模式，以新质生产力为显著特征的制造业。
地域和事项 · 「本省行政区域内促进先进制造业发展及其相关活动，适用本条例。」
-/
def domain_094226f769fc_2 : Domain := ⟨"河北省", "", "促进先进制造业发展及其相关活动", false⟩
def check_094226f769fc_2 := route domain_094226f769fc_2
theorem rule_094226f769fc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_094226f769fc_2 p c fact other = .included ↔ territory domain_094226f769fc_2 p c ∧
    fact domain_094226f769fc_2.subject = .yes ∧ (domain_094226f769fc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_094226f769fc_2 p c fact other
example : check_094226f769fc_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_094226f769fc_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_094226f769fc_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6004bab12666
原文
第二条　本条例适用于本省行政区域内养老服务、相关扶持保障及其监督管理活动。
本条例所称的养老服务，是指在家庭成员承担赡养、扶养义务的基础上，由政府和社会为老年人提供的生活照料、医疗保健、康复护理、精神慰藉、学习教育、文体娱乐、紧急救援、安宁疗护、健康管理等服务，主要包括居家社区养老服务和机构养老服务。
本条例所称的养老服务机构，是指养老机构、居家社区养老服务机构，以及经营范围和组织章程中包含养老服务内容的其他企业事业单位和社会组织。
地域和事项 · 「本条例适用于本省行政区域内养老服务、相关扶持保障及其监督管理活动。」
-/
def domain_12d8829bab6e_2 : Domain := ⟨"河北省", "", "养老服务、相关扶持保障及其监督管理活动", false⟩
def check_12d8829bab6e_2 := route domain_12d8829bab6e_2
theorem rule_12d8829bab6e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_12d8829bab6e_2 p c fact other = .included ↔ territory domain_12d8829bab6e_2 p c ∧
    fact domain_12d8829bab6e_2.subject = .yes ∧ (domain_12d8829bab6e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_12d8829bab6e_2 p c fact other
example : check_12d8829bab6e_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_12d8829bab6e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_12d8829bab6e_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb152a794ff4
原文
第三条　在本省行政区域内从事农业机械科研开发、推广、销售、使用、维修及管理，适用本条例。
地域和事项 · 「在本省行政区域内从事农业机械科研开发、推广、销售、使用、维修及管理，适用本条例。」
-/
def domain_f7dd40b06231_3 : Domain := ⟨"河北省", "", "从事农业机械科研开发、推广、销售、使用、维修及管理", false⟩
def check_f7dd40b06231_3 := route domain_f7dd40b06231_3
theorem rule_f7dd40b06231_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f7dd40b06231_3 p c fact other = .included ↔ territory domain_f7dd40b06231_3 p c ∧
    fact domain_f7dd40b06231_3.subject = .yes ∧ (domain_f7dd40b06231_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_f7dd40b06231_3 p c fact other
example : check_f7dd40b06231_3 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_f7dd40b06231_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f7dd40b06231_3 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省农村土地承包条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91
原文
第二条　本省行政区域内从事农村土地承包、承包合同管理和农村土地承包经营纠纷调解仲裁及其相关活动，适用本条例。
地域和事项 · 「本省行政区域内从事农村土地承包、承包合同管理和农村土地承包经营纠纷调解仲裁及其相关活动，适用本条例。」
-/
def domain_178af47c225c_2 : Domain := ⟨"河北省", "", "从事农村土地承包、承包合同管理和农村土地承包经营纠纷调解仲裁及其相关活动", false⟩
def check_178af47c225c_2 := route domain_178af47c225c_2
theorem rule_178af47c225c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_178af47c225c_2 p c fact other = .included ↔ territory domain_178af47c225c_2 p c ∧
    fact domain_178af47c225c_2.subject = .yes ∧ (domain_178af47c225c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_178af47c225c_2 p c fact other
example : check_178af47c225c_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_178af47c225c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_178af47c225c_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省农村土地承包条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91
原文
第三十七条　有下列情形之一的，土地承包合同或者土地承包经营权流转合同无效：
（一）以欺诈、胁迫的手段订立合同，损害国家、集体或者第三人利益的；
（二）发包方无权发包、未按照法定程序发包，以及未按照依法讨论通过的土地承包方案发包的；
（三）强迫承包方进行土地承包经营权流转的；
（四）承包方违反法律、行政法规规定转让承包地的；
（五）土地承包经营权以转包、出租、入股等方式流转后，受让方未经转出方同意再行流转且转出方不予认可的；
（六）不属于同一集体经济组织的承包方互换土地承包经营权的；
（七）以其他方式承包的土地，未经发包方同意，以及未依法登记取得土地承包经营权证或者林权证等证书，进行土地承包经营权流转的；
（八）改变土地农业用途的；
（九）其他违反法律、行政法规规定的。
土地承包合同或者土地承包经营权流转合同的无效，由当事人或者有利害关系的第三人提出确认申请，由农村土地承包仲裁委员会或者人民法院依法确认。
列举情形之一 · 「有下列情形之一的，土地承包合同或者土地承包经营权流转合同无效：」
-/
def check_178af47c225c_37 := review .alternative 9
theorem rule_178af47c225c_37 (xs : List Item) :
    check_178af47c225c_37 xs = .matched ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 9 xs
example : check_178af47c225c_37 (.yes :: List.replicate 8 .unknown) = .matched := by decide
example : check_178af47c225c_37 (List.replicate 9 .no) = .clear := by decide
example : check_178af47c225c_37 (List.replicate 9 .unknown) = .pending := by decide
example : check_178af47c225c_37 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《河北省农村土地承包条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91
原文
第四十一条　村民委员会、乡、镇人民政府以及有关调解组织调解农村土地承包经营纠纷，应当遵循下列原则：
（一）在当事人自愿、平等的基础上进行调解；
（二）不违背法律、行政法规和国家政策；
（三）尊重当事人的权利，不得因调解而阻止当事人依法通过仲裁、行政、司法等途径维护自己的权利；
（四）不得收取任何费用。
分项义务 · 「村民委员会、乡、镇人民政府以及有关调解组织调解农村土地承包经营纠纷，应当遵循下列原则：」
-/
def check_178af47c225c_41 := review .obligation 4
theorem rule_178af47c225c_41 (xs : List Item) :
    check_178af47c225c_41 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_178af47c225c_41 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_178af47c225c_41 (List.replicate 4 .yes) = .clear := by decide
example : check_178af47c225c_41 (List.replicate 4 .unknown) = .pending := by decide
example : check_178af47c225c_41 (List.replicate 3 .no) = .wrongCount := by decide

/- 《河北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a565283b
原文
第三条　本条例适用于本省行政区域内乡（镇）、村集体经济组织的集体资产管理。
地域和事项 · 「本条例适用于本省行政区域内乡（镇）、村集体经济组织的集体资产管理。」
-/
def domain_42084d06dd79_3 : Domain := ⟨"河北省", "", "乡（镇）、村集体经济组织的集体资产管理", false⟩
def check_42084d06dd79_3 := route domain_42084d06dd79_3
theorem rule_42084d06dd79_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_42084d06dd79_3 p c fact other = .included ↔ territory domain_42084d06dd79_3 p c ∧
    fact domain_42084d06dd79_3.subject = .yes ∧ (domain_42084d06dd79_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_42084d06dd79_3 p c fact other
example : check_42084d06dd79_3 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_42084d06dd79_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_42084d06dd79_3 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a565283b
原文
第二十二条　农村集体资产有下列情形之一的，农村集体经济组织应当委托依法设立的资产评估机构进行资产评估：
（一）实行承包、租赁、参股、联营、合资和合作经营的；
（二）进行资产拍卖、转让和产权交易等产权变更的；
（三）所属企业出现兼并、分立和破产清算的；
（四）进行资产抵押以及其他担保的；
（五）其他需要进行资产评估的。
农村集体资产经评估后，其评估结果应当经本集体经济组织成员会议或者其代表会议确认，并经县级人民政府农业行政主管部门鉴证。
列举情形之一 · 「农村集体资产有下列情形之一的，农村集体经济组织应当委托依法设立的资产评估机构进行资产评估：」
-/
def check_42084d06dd79_22 := review .alternative 5
theorem rule_42084d06dd79_22 (xs : List Item) :
    check_42084d06dd79_22 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_42084d06dd79_22 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_42084d06dd79_22 (List.replicate 5 .no) = .clear := by decide
example : check_42084d06dd79_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_42084d06dd79_22 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《河北省农民合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128193a2b5a0d
原文
第二条　本省行政区域内农民合作社设立、运行以及对农民合作社指导、扶持、服务等相关活动，适用本条例。
地域和事项 · 「本省行政区域内农民合作社设立、运行以及对农民合作社指导、扶持、服务等相关活动，适用本条例。」
-/
def domain_93c79d4d222c_2 : Domain := ⟨"河北省", "", "农民合作社设立、运行以及对农民合作社指导、扶持、服务等相关活动", false⟩
def check_93c79d4d222c_2 := route domain_93c79d4d222c_2
theorem rule_93c79d4d222c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_93c79d4d222c_2 p c fact other = .included ↔ territory domain_93c79d4d222c_2 p c ∧
    fact domain_93c79d4d222c_2.subject = .yes ∧ (domain_93c79d4d222c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_93c79d4d222c_2 p c fact other
example : check_93c79d4d222c_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_93c79d4d222c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_93c79d4d222c_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b
原文
第二条　本条例适用于本省行政区域内的动物防疫及其监督管理活动。
本条例所称动物，是指家畜家禽和人工饲养、捕获的其他动物。
本条例所称动物产品，是指动物的肉、生皮、原毛、绒、脏器、脂、血液、精液、卵、胚胎、骨、蹄、头、角、筋以及可能传播动物疫病的奶、蛋等。
本条例所称动物疫病，是指动物传染病，包括寄生虫病。
本条例所称动物防疫，是指动物疫病的预防、控制、诊疗、净化、消灭和动物、动物产品的检疫，以及病死动物、病害动物产品的无害化处理。
进出境动物、动物产品的检疫，适用《中华人民共和国进出境动植物检疫法》等相关法律、行政法规的规定。
地域和事项 · 「本条例适用于本省行政区域内的动物防疫及其监督管理活动。」
-/
def domain_91cccdceef71_2 : Domain := ⟨"河北省", "", "的动物防疫及其监督管理活动", false⟩
def check_91cccdceef71_2 := route domain_91cccdceef71_2
theorem rule_91cccdceef71_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_91cccdceef71_2 p c fact other = .included ↔ territory domain_91cccdceef71_2 p c ∧
    fact domain_91cccdceef71_2.subject = .yes ∧ (domain_91cccdceef71_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_91cccdceef71_2 p c fact other
example : check_91cccdceef71_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_91cccdceef71_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_91cccdceef71_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287697f93483
原文
第二条　本条例适用于本省行政区域内的劳动和社会保障监察。
地域和事项 · 「本条例适用于本省行政区域内的劳动和社会保障监察。」
-/
def domain_d625ad9909b8_2 : Domain := ⟨"河北省", "", "的劳动和社会保障监察", false⟩
def check_d625ad9909b8_2 := route domain_d625ad9909b8_2
theorem rule_d625ad9909b8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d625ad9909b8_2 p c fact other = .included ↔ territory domain_d625ad9909b8_2 p c ∧
    fact domain_d625ad9909b8_2.subject = .yes ∧ (domain_d625ad9909b8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d625ad9909b8_2 p c fact other
example : check_d625ad9909b8_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_d625ad9909b8_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d625ad9909b8_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287697f93483
原文
第十条　劳动和社会保障行政部门依法履行下列职责：
（一）宣传劳动和社会保障法律、法规，督促用人单位、就业服务机构和劳动者贯彻执行；
（二）对用人单位、就业服务机构和劳动者遵守劳动和社会保障法律、法规的情况进行监督检查，对违反劳动和社会保障法律、法规的行为依法制止、纠正和处罚；
（三）受理对违反劳动和社会保障法律、法规行为的投诉、举报；
（四）对下级劳动和社会保障监察机构的工作进行监督和指导；
（五）对劳动和社会保障监察人员进行培训、任命、考核、监督和管理；
（六）法律、法规对劳动和社会保障监察规定的其他职责。
分项义务 · 「劳动和社会保障行政部门依法履行下列职责：」
-/
def check_d625ad9909b8_10 := review .obligation 6
theorem rule_d625ad9909b8_10 (xs : List Item) :
    check_d625ad9909b8_10 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_d625ad9909b8_10 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_d625ad9909b8_10 (List.replicate 6 .yes) = .clear := by decide
example : check_d625ad9909b8_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_d625ad9909b8_10 (List.replicate 5 .no) = .wrongCount := by decide

/- 《河北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287697f93483
原文
第十二条　劳动和社会保障监察人员执行公务时，应当遵守下列规定：
（一）不得妨碍被检查单位正常的生产、经营秩序；
（二）不得利用职务之便谋取私利；
（三）不得泄露被检查单位的商业秘密；
（四）不得参与被检查单位安排的任何有碍公正执法的活动；
（五）与被检查单位或者当事人有直接利害关系的应当回避。
分项义务 · 「劳动和社会保障监察人员执行公务时，应当遵守下列规定：」
-/
def check_d625ad9909b8_12 := review .obligation 5
theorem rule_d625ad9909b8_12 (xs : List Item) :
    check_d625ad9909b8_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d625ad9909b8_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d625ad9909b8_12 (List.replicate 5 .yes) = .clear := by decide
example : check_d625ad9909b8_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_d625ad9909b8_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文
第二条　本省行政区域内医疗纠纷的预防和处理，适用本条例。
本条例所称医疗纠纷，是指医患双方因诊疗活动引发的争议。
地域和事项 · 「本省行政区域内医疗纠纷的预防和处理，适用本条例。」
-/
def domain_fe38963de0b1_2 : Domain := ⟨"河北省", "", "医疗纠纷的预防和处理", false⟩
def check_fe38963de0b1_2 := route domain_fe38963de0b1_2
theorem rule_fe38963de0b1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fe38963de0b1_2 p c fact other = .included ↔ territory domain_fe38963de0b1_2 p c ∧
    fact domain_fe38963de0b1_2.subject = .yes ∧ (domain_fe38963de0b1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fe38963de0b1_2 p c fact other
example : check_fe38963de0b1_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_fe38963de0b1_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fe38963de0b1_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文
第十八条　患者及其近亲属应当遵守下列规定：
（一）遵守医疗机构诊疗制度和医疗秩序，尊重医务人员；
（二）如实向医务人员陈述病情病史，配合医务人员进行诊断、治疗和护理；
（三）遵从医疗机构按照有关诊疗规定作出的要求患者转诊或者出院的安排；
（四）按照规定支付医疗费用；
（五）对医疗行为有异议的，通过合法途径表达意见和诉求；
（六）在突发公共卫生事件中需要接受隔离治疗、医学观察等措施的，应当予以配合。
患者及其近亲属不得要求医疗机构及其医务人员作出超出其救治能力和执业范围的医疗行为。
分项义务 · 「患者及其近亲属应当遵守下列规定：」
-/
def check_fe38963de0b1_18 := review .obligation 6
theorem rule_fe38963de0b1_18 (xs : List Item) :
    check_fe38963de0b1_18 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_fe38963de0b1_18 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_fe38963de0b1_18 (List.replicate 6 .yes) = .clear := by decide
example : check_fe38963de0b1_18 (List.replicate 6 .unknown) = .pending := by decide
example : check_fe38963de0b1_18 (List.replicate 5 .no) = .wrongCount := by decide

/- 《河北省南水北调配套工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196f5bb13d84
原文
第二条　本省行政区域内南水北调配套工程的管理保护、水量调度和供水管理、水质保障等，适用本条例。
本条例所称南水北调配套工程（以下简称配套工程），是指南水北调中线总干渠分水口门以下、地表水厂或者直供用水户以上的管道、暗涵、明渠等输水工程及其附属设施。
地域和事项 · 「本省行政区域内南水北调配套工程的管理保护、水量调度和供水管理、水质保障等，适用本条例。」
-/
def domain_2d3df403292f_2 : Domain := ⟨"河北省", "", "南水北调配套工程的管理保护、水量调度和供水管理、水质保障等", false⟩
def check_2d3df403292f_2 := route domain_2d3df403292f_2
theorem rule_2d3df403292f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2d3df403292f_2 p c fact other = .included ↔ territory domain_2d3df403292f_2 p c ∧
    fact domain_2d3df403292f_2.subject = .yes ∧ (domain_2d3df403292f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2d3df403292f_2 p c fact other
example : check_2d3df403292f_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_2d3df403292f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2d3df403292f_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857622869d1410
原文
第二条　本条例适用于本省行政区域内家庭暴力的预防、处置、受害人救助等相关活动。
本条例所称家庭暴力，是指家庭成员之间以殴打、捆绑、残害、限制人身自由以及经常性谩骂、恐吓等方式实施的身体、精神等侵害行为。
地域和事项 · 「本条例适用于本省行政区域内家庭暴力的预防、处置、受害人救助等相关活动。」
-/
def domain_5afa12e380ba_2 : Domain := ⟨"河北省", "", "家庭暴力的预防、处置、受害人救助等相关活动", false⟩
def check_5afa12e380ba_2 := route domain_5afa12e380ba_2
theorem rule_5afa12e380ba_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5afa12e380ba_2 p c fact other = .included ↔ territory domain_5afa12e380ba_2 p c ∧
    fact domain_5afa12e380ba_2.subject = .yes ∧ (domain_5afa12e380ba_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5afa12e380ba_2 p c fact other
example : check_5afa12e380ba_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_5afa12e380ba_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5afa12e380ba_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857622869d1410
原文
第五条　县级以上人民政府负责妇女儿童工作的机构，负责组织、协调、指导、督促有关部门做好反家庭暴力工作，履行下列职责：
（一）推动反家庭暴力多部门合作联动，研究解决反家庭暴力工作中的重大问题；
（二）督促有关部门依法履职，落实反家庭暴力责任；
（三）督促和指导有关部门开展反家庭暴力宣传、培训和统计工作；
（四）开展与反家庭暴力相关的其他工作。
分项义务 · 「县级以上人民政府负责妇女儿童工作的机构，负责组织、协调、指导、督促有关部门做好反家庭暴力工作，履行下列职责：」
-/
def check_5afa12e380ba_5 := review .obligation 4
theorem rule_5afa12e380ba_5 (xs : List Item) :
    check_5afa12e380ba_5 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_5afa12e380ba_5 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_5afa12e380ba_5 (List.replicate 4 .yes) = .clear := by decide
example : check_5afa12e380ba_5 (List.replicate 4 .unknown) = .pending := by decide
example : check_5afa12e380ba_5 (List.replicate 3 .no) = .wrongCount := by decide

/- 《河北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857622869d1410
原文
第二十四条　家庭暴力情节较轻，依法不给予治安管理处罚的，由公安机关对加害人给予批评教育或者出具告诫书。
具有下列情形之一的，应当出具告诫书：
（一）因实施家庭暴力被公安机关批评教育，再次实施家庭暴力的；
（二）家庭暴力受害人要求出具告诫书，公安机关认为有必要的；
（三）对未成年人、老年人、残疾人、孕期和哺乳期的妇女、重病患者实施家庭暴力的；
（四）在公共场合实施家庭暴力的；
（五）持械威胁、恐吓家庭暴力受害人的；
（六）其他依法应当出具告诫书的情形。
对予以告诫的家庭暴力案件，接受家庭暴力报案的公安机关应当自受理报案时起七十二小时内出具告诫书；对未成年人、老年人、残疾人、孕期和哺乳期妇女、重病患者实施家暴的，公安机关应当自受理报案时起二十四小时内出具告诫书。家庭暴力事实清楚，加害人拒不接受批评教育的，公安机关应当当场出具告诫书。
告诫书应当包括加害人的身份信息、家庭暴力的事实陈述、禁止加害人实施家庭暴力等内容，具体样式由省人民政府公安机关统一规定。
列举情形之一 · 「具有下列情形之一的，应当出具告诫书：」
-/
def check_5afa12e380ba_24 := review .alternative 6
theorem rule_5afa12e380ba_24 (xs : List Item) :
    check_5afa12e380ba_24 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_5afa12e380ba_24 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_5afa12e380ba_24 (List.replicate 6 .no) = .clear := by decide
example : check_5afa12e380ba_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_5afa12e380ba_24 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《河北省发展循环经济条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536146163842
原文
第二条　本省行政区域内，在生产、流通、消费和废弃物处置等过程中从事与发展循环经济相关的活动及其管理与服务，适用本条例。
地域和事项 · 「本省行政区域内，在生产、流通、消费和废弃物处置等过程中从事与发展循环经济相关的活动及其管理与服务，适用本条例。」
-/
def domain_7403c2f65118_2 : Domain := ⟨"河北省", "", "，在生产、流通、消费和废弃物处置等过程中从事与发展循环经济相关的活动及其管理与服务", false⟩
def check_7403c2f65118_2 := route domain_7403c2f65118_2
theorem rule_7403c2f65118_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7403c2f65118_2 p c fact other = .included ↔ territory domain_7403c2f65118_2 p c ∧
    fact domain_7403c2f65118_2.subject = .yes ∧ (domain_7403c2f65118_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7403c2f65118_2 p c fact other
example : check_7403c2f65118_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_7403c2f65118_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7403c2f65118_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1521feb24267d
原文
第二条　本省行政区域内哲学社会科学学科建设、学术研究、决策咨询、宣传普及、保障激励、监督管理等工作，适用本条例。
地域和事项 · 「本省行政区域内哲学社会科学学科建设、学术研究、决策咨询、宣传普及、保障激励、监督管理等工作，适用本条例。」
-/
def domain_c6ceb3512dff_2 : Domain := ⟨"河北省", "", "哲学社会科学学科建设、学术研究、决策咨询、宣传普及、保障激励、监督管理等工作", false⟩
def check_c6ceb3512dff_2 := route domain_c6ceb3512dff_2
theorem rule_c6ceb3512dff_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c6ceb3512dff_2 p c fact other = .included ↔ territory domain_c6ceb3512dff_2 p c ∧
    fact domain_c6ceb3512dff_2.subject = .yes ∧ (domain_c6ceb3512dff_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c6ceb3512dff_2 p c fact other
example : check_c6ceb3512dff_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_c6ceb3512dff_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c6ceb3512dff_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省商品条码管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24fd04a1dbb
原文
第四条　省人民政府技术监督部门是商品条码管理工作的主管部门，负责统一组织、协调、管理和监督本省行政区域内的商品条码工作，履行下列职责：
（一）组织实施有关商品条码的法律、法规和规章；
（二）宣传贯彻商品条码的国家标准，并对标准的实施进行监督；
（三）受理商品条码注册及续展的申请；
（四）对商品条码的使用、印制进行监督；
（五）对商品条码的技术服务工作进行指导和监督；
（六）省人民政府规定的其他职责。
分项义务 · 「省人民政府技术监督部门是商品条码管理工作的主管部门，负责统一组织、协调、管理和监督本省行政区域内的商品条码工作，履行下列职责：」
-/
def check_a64179e8574b_4 := review .obligation 6
theorem rule_a64179e8574b_4 (xs : List Item) :
    check_a64179e8574b_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_a64179e8574b_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_a64179e8574b_4 (List.replicate 6 .yes) = .clear := by decide
example : check_a64179e8574b_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_a64179e8574b_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《河北省商品条码管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24fd04a1dbb
原文
第十一条　系统成员使用商品条码应当遵守下列规定：
（一）对生产的不同种类的商品以及同一种类但不同规格或者不同包装的商品，应当编制不同的商品项目代码并报省人民政府技术监督部门备案；
（二）不得将注册的商品条码转让、租赁或者以其他方式供他人使用；
（三）符合国家有关商品条码方面的技术标准和技术规范。
分项义务 · 「系统成员使用商品条码应当遵守下列规定：」
-/
def check_a64179e8574b_11 := review .obligation 3
theorem rule_a64179e8574b_11 (xs : List Item) :
    check_a64179e8574b_11 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_a64179e8574b_11 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_a64179e8574b_11 (List.replicate 3 .yes) = .clear := by decide
example : check_a64179e8574b_11 (List.replicate 3 .unknown) = .pending := by decide
example : check_a64179e8574b_11 (List.replicate 2 .no) = .wrongCount := by decide

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文
第十四条　有下列情形之一，生态环境主管部门和其他负有固体废物污染环境防治监督管理职责的部门，可以对违法收集、贮存、运输、利用、处置的固体废物及设施、设备、场所、船舶、工具、物品予以查封、扣押：
（一）可能造成证据灭失、被隐匿或者非法转移的；
（二）造成或者可能造成严重污染环境、破坏生态等后果的。
决定实施查封、扣押的，应当依法履行相关程序，制作并当场交付查封、扣押决定书和清单。查封、扣押的期限不得超过三十日；情况复杂的，经行政机关负责人批准，可以延长，但是延长期限不得超过三十日。法律、行政法规另有规定的除外。
列举情形之一 · 「有下列情形之一，生态环境主管部门和其他负有固体废物污染环境防治监督管理职责的部门，可以对违法收集、贮存、运输、利用、处置的固体废物及设施、设备、场所、船舶、工具、物品予以查封、扣押：」
-/
def check_9283ed4b6456_14 := review .alternative 2
theorem rule_9283ed4b6456_14 (xs : List Item) :
    check_9283ed4b6456_14 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_9283ed4b6456_14 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_9283ed4b6456_14 (List.replicate 2 .no) = .clear := by decide
example : check_9283ed4b6456_14 (List.replicate 2 .unknown) = .pending := by decide
example : check_9283ed4b6456_14 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《河北省国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a152199a9f255c
原文
第二十四条　省人民代表大会财政经济委员会或者计划预算审查委员会向省人民代表大会主席团提出的计划审查结果报告，应当包括下列内容：
（一）对上一年度计划或者上一个规划期发展规划执行情况的总体评价，需要关注的主要问题；
（二）对本年度计划草案或者本期发展规划草案是否可行的评价；
（三）对省人民代表大会会议批准上一年度计划执行情况报告和本年度计划草案、本期发展规划草案的建议；
（四）对实施本年度计划或者本期发展规划的意见建议。
分项义务 · 「省人民代表大会财政经济委员会或者计划预算审查委员会向省人民代表大会主席团提出的计划审查结果报告，应当包括下列内容：」
-/
def check_d0deee9a156b_24 := review .obligation 4
theorem rule_d0deee9a156b_24 (xs : List Item) :
    check_d0deee9a156b_24 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d0deee9a156b_24 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d0deee9a156b_24 (List.replicate 4 .yes) = .clear := by decide
example : check_d0deee9a156b_24 (List.replicate 4 .unknown) = .pending := by decide
example : check_d0deee9a156b_24 (List.replicate 3 .no) = .wrongCount := by decide

/- 《河北省国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a152199a9f255c
原文
第四十七条　省人民代表大会常务委员会召开会议审议调整方案的议案时，省人民代表大会财政经济委员会应当向省人民代表大会常务委员会会议提出关于计划调整方案的审查结果报告。审查结果报告应当包括下列内容：
（一）计划调整的基本情况；
（二）对计划调整方案是否符合法律法规规定，是否科学合理、符合实际的评价；
（三）对省人民代表大会常务委员会批准计划调整方案的建议；
（四）对调整后计划执行的意见建议。
分项义务 · 「审查结果报告应当包括下列内容：」
-/
def check_d0deee9a156b_47 := review .obligation 4
theorem rule_d0deee9a156b_47 (xs : List Item) :
    check_d0deee9a156b_47 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d0deee9a156b_47 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d0deee9a156b_47 (List.replicate 4 .yes) = .clear := by decide
example : check_d0deee9a156b_47 (List.replicate 4 .unknown) = .pending := by decide
example : check_d0deee9a156b_47 (List.replicate 3 .no) = .wrongCount := by decide

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文
第二条　本省行政区域内土地的保护、开发、利用和监督管理，适用本条例。
地域和事项 · 「本省行政区域内土地的保护、开发、利用和监督管理，适用本条例。」
-/
def domain_ee9f3207d4c1_2 : Domain := ⟨"河北省", "", "土地的保护、开发、利用和监督管理", false⟩
def check_ee9f3207d4c1_2 := route domain_ee9f3207d4c1_2
theorem rule_ee9f3207d4c1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ee9f3207d4c1_2 p c fact other = .included ↔ territory domain_ee9f3207d4c1_2 p c ∧
    fact domain_ee9f3207d4c1_2.subject = .yes ∧ (domain_ee9f3207d4c1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ee9f3207d4c1_2 p c fact other
example : check_ee9f3207d4c1_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_ee9f3207d4c1_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ee9f3207d4c1_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文
第二条　本条例适用于本省行政区域内的土壤污染防治及其相关活动。
本条例所称土壤污染，是指因人为因素导致某种物质进入陆地表层土壤，引起土壤化学、物理、生物等方面特性的改变，影响土壤功能和有效利用，危害公众健康或者破坏生态环境的现象。
地域和事项 · 「本条例适用于本省行政区域内的土壤污染防治及其相关活动。」
-/
def domain_81c1a6dd6b79_2 : Domain := ⟨"河北省", "", "的土壤污染防治及其相关活动", false⟩
def check_81c1a6dd6b79_2 := route domain_81c1a6dd6b79_2
theorem rule_81c1a6dd6b79_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_81c1a6dd6b79_2 p c fact other = .included ↔ territory domain_81c1a6dd6b79_2 p c ∧
    fact domain_81c1a6dd6b79_2.subject = .yes ∧ (domain_81c1a6dd6b79_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_81c1a6dd6b79_2 p c fact other
example : check_81c1a6dd6b79_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_81c1a6dd6b79_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_81c1a6dd6b79_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文
第二十一条　土壤污染重点监管单位应当履行下列义务：
（一）严格控制有毒有害物质排放，并按年度向所在地生态环境主管部门报告排放情况；
（二）建立土壤、地下水污染隐患排查整治制度，及时开展隐患排查，发现土壤、地下水污染隐患并采取措施消除或者降低污染隐患，保证持续有效防止有毒有害物质渗漏、流失、扬散；
（三）制定、实施自行监测方案，按照相关技术规范要求开展土壤、地下水环境监测，并将监测数据报所在地生态环境主管部门；
（四）将贮存有毒有害物质的地下储罐信息报送所在地生态环境主管部门。
前款规定的义务应当在排污许可证中载明，并纳入排污许可证年度执行报告。
土壤污染重点监管单位应当对监测数据的真实性和准确性负责。生态环境主管部门发现土壤污染重点监管单位监测数据异常，应当及时进行调查。
分项义务 · 「土壤污染重点监管单位应当履行下列义务：」
-/
def check_81c1a6dd6b79_21 := review .obligation 4
theorem rule_81c1a6dd6b79_21 (xs : List Item) :
    check_81c1a6dd6b79_21 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_81c1a6dd6b79_21 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_81c1a6dd6b79_21 (List.replicate 4 .yes) = .clear := by decide
example : check_81c1a6dd6b79_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_81c1a6dd6b79_21 (List.replicate 3 .no) = .wrongCount := by decide

/- 《河北省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15360dec634b6
原文
第二条　在本省行政区域内从事地下水开发、利用、保护、节约和管理及其相关活动，适用本条例。
本条例所称地下水，是指赋存于地表以下的水体（含地热水、矿泉水）。
地域和事项 · 「在本省行政区域内从事地下水开发、利用、保护、节约和管理及其相关活动，适用本条例。」
-/
def domain_128de23a49b2_2 : Domain := ⟨"河北省", "", "从事地下水开发、利用、保护、节约和管理及其相关活动", false⟩
def check_128de23a49b2_2 := route domain_128de23a49b2_2
theorem rule_128de23a49b2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_128de23a49b2_2 p c fact other = .included ↔ territory domain_128de23a49b2_2 p c ∧
    fact domain_128de23a49b2_2.subject = .yes ∧ (domain_128de23a49b2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_128de23a49b2_2 p c fact other
example : check_128de23a49b2_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_128de23a49b2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_128de23a49b2_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文
第三条　本省立法应当遵循下列原则：
（一）坚持中国共产党的领导，以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，贯彻党的路线方针政策，保障在法治轨道上加快建设经济强省、美丽河北，谱写中国式现代化建设河北篇章；
（二）符合宪法的规定、原则和精神，依照法定的权限和程序，从国家整体利益出发，维护社会主义法制的统一、尊严、权威，不得与宪法、法律、行政法规相抵触，防止地方保护主义和部门利益倾向；
（三）坚持和发展全过程人民民主，尊重和保障人权，保障和促进社会公平正义，体现人民意志，发扬社会主义民主，坚持立法公开，保障人民通过多种途径参与立法活动；
（四）从本省实际出发，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任；
（五）倡导和弘扬社会主义核心价值观，坚持法治和德治相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设；
（六）适应改革需要，坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在国家治理体系和治理能力现代化中的重要作用。
分项义务 · 「本省立法应当遵循下列原则：」
-/
def check_acb76ce5812d_3 := review .obligation 6
theorem rule_acb76ce5812d_3 (xs : List Item) :
    check_acb76ce5812d_3 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_acb76ce5812d_3 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_acb76ce5812d_3 (List.replicate 6 .yes) = .clear := by decide
example : check_acb76ce5812d_3 (List.replicate 6 .unknown) = .pending := by decide
example : check_acb76ce5812d_3 (List.replicate 5 .no) = .wrongCount := by decide

/- 《河北省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161881c53770190
原文
第十三条　地方金融组织开展业务应当遵守下列规定：
（一）按照批准的经营范围合理确定经营的金融产品；
（二）建立资产流动风险准备、风险集中、关联交易等金融风险防范制度；
（三）与客户签订合法规范的交易合同；
（四）如实向投资者和客户提示投资风险，披露可能影响其决策的信息；
（五）不得进行内幕交易、操纵市场等违法活动。
分项义务 · 「地方金融组织开展业务应当遵守下列规定：」
-/
def check_62e00ae2e86d_13 := review .obligation 5
theorem rule_62e00ae2e86d_13 (xs : List Item) :
    check_62e00ae2e86d_13 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_62e00ae2e86d_13 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_62e00ae2e86d_13 (List.replicate 5 .yes) = .clear := by decide
example : check_62e00ae2e86d_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_62e00ae2e86d_13 (List.replicate 4 .no) = .wrongCount := by decide

/- 《河北省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cde65178b
原文
第九条　地震安全性评价单位应当遵守下列规定：
（一）依照国家有关技术规范的规定组织实施地震安全性评价工作，保证评价工作的质量；
（二）按照确定的工作级别进行地震安全性评价；
（三）地震安全性评价报告采用的资料和有关数据应当真实、准确、全面；
（四）按国家规定的标准收取评价费用，不得扩大收费范围或者提高收费标准；
（五）为建设单位保守商业秘密。
分项义务 · 「地震安全性评价单位应当遵守下列规定：」
-/
def check_55fbc00c655a_9 := review .obligation 5
theorem rule_55fbc00c655a_9 (xs : List Item) :
    check_55fbc00c655a_9 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_55fbc00c655a_9 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_55fbc00c655a_9 (List.replicate 5 .yes) = .clear := by decide
example : check_55fbc00c655a_9 (List.replicate 5 .unknown) = .pending := by decide
example : check_55fbc00c655a_9 (List.replicate 4 .no) = .wrongCount := by decide

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文
第二十九条　生活垃圾分类投放管理责任人应当履行下列职责：
（一）建立生活垃圾分类投放日常管理制度，并公告不同类别生活垃圾的投放时间、地点、方式等；
（二）开展生活垃圾分类知识宣传，普及分类投放知识；
（三）按照分类标准和实际需要设置生活垃圾分类收集点位，配备分类收集容器、设施，并保持分类收集容器、设施完好、整洁、美观，出现破旧、污损或者数量不足的，及时维修、更换、清洗或者补设；
（四）引导、监督单位和个人分类投放生活垃圾，纠正不按分类标准投放的行为，制止混合已分类的生活垃圾的行为；
（五）将分类投放的生活垃圾交由具备条件的单位分类收集、运输。
分项义务 · 「生活垃圾分类投放管理责任人应当履行下列职责：」
-/
def check_8b9a2175b1ed_29 := review .obligation 5
theorem rule_8b9a2175b1ed_29 (xs : List Item) :
    check_8b9a2175b1ed_29 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_8b9a2175b1ed_29 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_8b9a2175b1ed_29 (List.replicate 5 .yes) = .clear := by decide
example : check_8b9a2175b1ed_29 (List.replicate 5 .unknown) = .pending := by decide
example : check_8b9a2175b1ed_29 (List.replicate 4 .no) = .wrongCount := by decide

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文
第三十四条　生活垃圾收集、运输单位应当遵守下列规定：
（一）配备专用车辆和人员，车辆应当密闭、整洁、完好、有明显的生活垃圾类别标识，并按照国家和本省规定加装智能化监控系统；
（二）按时分类收集生活垃圾并分类运输至规定的转运站或者处理场所；
（三）清理作业场地，保持生活垃圾收集设施和周边环境干净整洁；
（四）运输过程中不得随意倾倒、丢弃、遗撒生活垃圾；
（五）不得将已分类的生活垃圾混装混运；
（六）建立台账记录生活垃圾的来源、种类、数量、去向等信息，并定期向所在地的县（市、区）生活垃圾管理部门备案；
（七）法律法规的其他规定。
分项义务 · 「生活垃圾收集、运输单位应当遵守下列规定：」
-/
def check_8b9a2175b1ed_34 := review .obligation 7
theorem rule_8b9a2175b1ed_34 (xs : List Item) :
    check_8b9a2175b1ed_34 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_8b9a2175b1ed_34 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_8b9a2175b1ed_34 (List.replicate 7 .yes) = .clear := by decide
example : check_8b9a2175b1ed_34 (List.replicate 7 .unknown) = .pending := by decide
example : check_8b9a2175b1ed_34 (List.replicate 6 .no) = .wrongCount := by decide

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文
第三十七条　生活垃圾处理单位应当遵守下列规定：
（一）按照规定的分类标准接收生活垃圾，不得将已分类的生活垃圾混合处理；
（二）保持生活垃圾处理设施正常运行；
（三）按照技术规范、操作规程和污染控制标准处理生活垃圾；
（四）按照规定及时治理生活垃圾处理过程中产生的污水、废气、废渣、噪声、粉尘等，防止次生污染；
（五）按照国家有关规定，安装使用监测设备，并与所在地生态环境主管部门的监控设备联网，实时监测污染物的排放情况，将污染排放数据实时公开；
（六）建立台账记录所处理生活垃圾的运输单位、种类、时间、数量等信息，并定期向所在地的县（市、区）生活垃圾管理部门备案；
（七）法律法规的其他规定。
分项义务 · 「生活垃圾处理单位应当遵守下列规定：」
-/
def check_8b9a2175b1ed_37 := review .obligation 7
theorem rule_8b9a2175b1ed_37 (xs : List Item) :
    check_8b9a2175b1ed_37 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_8b9a2175b1ed_37 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_8b9a2175b1ed_37 (List.replicate 7 .yes) = .clear := by decide
example : check_8b9a2175b1ed_37 (List.replicate 7 .unknown) = .pending := by decide
example : check_8b9a2175b1ed_37 (List.replicate 6 .no) = .wrongCount := by decide

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文
第二十二条　城市道路与地下管线同步建设时，道路建设单位应当履行下列职责：
（一）统筹协调道路工程和地下管线工程的施工，合理安排地下管线的建设工期；
（二）向城市道路建设的设计、施工单位提供完整的城市地下管线现状资料；
（三）事先通知相关城市地下管线权属单位做好施工过程中现场管线的监护工作；
（四）督促和检查城市地下管线建设单位在管线覆土前完成测量工作；
（五）负责本单位实施的城市地下管线工程竣工档案资料的收集和归档工作。
分项义务 · 「城市道路与地下管线同步建设时，道路建设单位应当履行下列职责：」
-/
def check_18369956bb4f_22 := review .obligation 5
theorem rule_18369956bb4f_22 (xs : List Item) :
    check_18369956bb4f_22 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_18369956bb4f_22 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_18369956bb4f_22 (List.replicate 5 .yes) = .clear := by decide
example : check_18369956bb4f_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_18369956bb4f_22 (List.replicate 4 .no) = .wrongCount := by decide

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文
第二十三条　城市地下管线建设单位应当履行下列职责：
（一）向城市地下管线的设计、施工单位提供完整的城市地下管线设施现状资料；
（二）城市地下管线与城市道路同步施工时，服从道路建设单位安排的合理工期；
（三）城市地下管线单独施工时，事先通知相关城市地下管线权属单位做好施工现场城市地下管线设施的监护工作；
（四）委托并督促工程测量单位在城市地下管线覆土前完成测量工作；
（五）负责本单位实施的城市地下管线工程资料的收集和归档工作。
分项义务 · 「城市地下管线建设单位应当履行下列职责：」
-/
def check_18369956bb4f_23 := review .obligation 5
theorem rule_18369956bb4f_23 (xs : List Item) :
    check_18369956bb4f_23 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_18369956bb4f_23 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_18369956bb4f_23 (List.replicate 5 .yes) = .clear := by decide
example : check_18369956bb4f_23 (List.replicate 5 .unknown) = .pending := by decide
example : check_18369956bb4f_23 (List.replicate 4 .no) = .wrongCount := by decide

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文
第二十四条　城市地下管线工程施工单位应当履行下列职责：
（一）核实建设单位提供的城市地下管线现状资料；
（二）按照经审查通过的施工图以及有关技术规范和操作规程进行施工，公示城市地下管线工程项目信息，设置城市地下管线警示标志；
（三）需要占用或者挖掘城市道路施工的，应当在规定时间内完工，减少对城市道路交通的影响，需要占用人行通道的，合理设置临时通道，保证行人安全通行；
（四）在施工中发现原有城市地下管线位置不准确或者不明管线时，及时向地下管线建设单位报告；
（五）在施工中对其他地下管线或者市政、绿化、人民防空、文物及其他建筑物、构筑物等可能造成影响的，及时通知有关单位，并采取相应的保护措施；
（六）因施工损坏有关设施的，施工单位应当立即停工，并及时通知有关单位抢修，不得擅自掩埋或者进行临时处理后回填，发生的费用由责任单位承担；
（七）负责本单位实施的城市地下管线工程竣工档案资料的收集和整理工作，并向地下管线建设单位提供。
分项义务 · 「城市地下管线工程施工单位应当履行下列职责：」
-/
def check_18369956bb4f_24 := review .obligation 7
theorem rule_18369956bb4f_24 (xs : List Item) :
    check_18369956bb4f_24 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_18369956bb4f_24 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_18369956bb4f_24 (List.replicate 7 .yes) = .clear := by decide
example : check_18369956bb4f_24 (List.replicate 7 .unknown) = .pending := by decide
example : check_18369956bb4f_24 (List.replicate 6 .no) = .wrongCount := by decide

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文
第三十九条　城市地下管线权属单位对所属城市地下管线的安全运行负责，具体履行下列职责：
（一）建立安全生产责任制，按照有关安全技术规程设置安全技术防范设施及警示标志，定期进行运行状态评估；
（二）建立日常巡查和维护制度，依法制止危害地下管线安全的违法行为，对城市地下管线或者附属设施损坏、缺失进行及时修复更新；
（三）对输送有毒有害、易燃易爆等物质以及可能存在其他安全隐患的地下管线进行重点监测，保证其安全运行；
（四）建立监督举报制度，及时核实和处理举报；
（五）定期开展应急演练；
（六）根据应急处置预案组织地下管线事故抢修；
（七）建立健全城市地下管线信息档案制度。
分项义务 · 「城市地下管线权属单位对所属城市地下管线的安全运行负责，具体履行下列职责：」
-/
def check_18369956bb4f_39 := review .obligation 7
theorem rule_18369956bb4f_39 (xs : List Item) :
    check_18369956bb4f_39 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_18369956bb4f_39 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_18369956bb4f_39 (List.replicate 7 .yes) = .clear := by decide
example : check_18369956bb4f_39 (List.replicate 7 .unknown) = .pending := by decide
example : check_18369956bb4f_39 (List.replicate 6 .no) = .wrongCount := by decide

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文
第二条　本条例适用于本省行政区域内的大气污染防治。
地域和事项 · 「本条例适用于本省行政区域内的大气污染防治。」
-/
def domain_72943cdb3206_2 : Domain := ⟨"河北省", "", "的大气污染防治", false⟩
def check_72943cdb3206_2 := route domain_72943cdb3206_2
theorem rule_72943cdb3206_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_72943cdb3206_2 p c fact other = .included ↔ territory domain_72943cdb3206_2 p c ∧
    fact domain_72943cdb3206_2.subject = .yes ∧ (domain_72943cdb3206_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_72943cdb3206_2 p c fact other
example : check_72943cdb3206_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_72943cdb3206_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_72943cdb3206_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省奖励和保护见义勇为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128189a3a5954
原文
第三条　本条例适用于本省行政区域内见义勇为行为人的确认、奖励和保护。
地域和事项 · 「本条例适用于本省行政区域内见义勇为行为人的确认、奖励和保护。」
-/
def domain_98777e5c8912_3 : Domain := ⟨"河北省", "", "见义勇为行为人的确认、奖励和保护", false⟩
def check_98777e5c8912_3 := route domain_98777e5c8912_3
theorem rule_98777e5c8912_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_98777e5c8912_3 p c fact other = .included ↔ territory domain_98777e5c8912_3 p c ∧
    fact domain_98777e5c8912_3.subject = .yes ∧ (domain_98777e5c8912_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_98777e5c8912_3 p c fact other
example : check_98777e5c8912_3 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_98777e5c8912_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_98777e5c8912_3 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128300b617394
原文
第二条　本省行政区域内妇女的政治、经济、文化教育、社会、人身、婚姻家庭等权益保障，适用本条例。
地域和事项 · 「本省行政区域内妇女的政治、经济、文化教育、社会、人身、婚姻家庭等权益保障，适用本条例。」
-/
def domain_efb3addc320f_2 : Domain := ⟨"河北省", "", "妇女的政治、经济、文化教育、社会、人身、婚姻家庭等权益保障", false⟩
def check_efb3addc320f_2 := route domain_efb3addc320f_2
theorem rule_efb3addc320f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_efb3addc320f_2 p c fact other = .included ↔ territory domain_efb3addc320f_2 p c ∧
    fact domain_efb3addc320f_2.subject = .yes ∧ (domain_efb3addc320f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_efb3addc320f_2 p c fact other
example : check_efb3addc320f_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_efb3addc320f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_efb3addc320f_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文
第二条　本省行政区域内学校的安全管理、校内及学校周边安全、安全事故处置等工作，适用本条例。
本条例所称学校，包括幼儿园、普通中小学校、中等职业学校、高等学校和特殊教育学校。
本条例所称学校安全，包括学生（含入园幼儿，下同）、教职工的人身安全、学校房屋、设施设备安全以及学校正常教育教学秩序。
地域和事项 · 「本省行政区域内学校的安全管理、校内及学校周边安全、安全事故处置等工作，适用本条例。」
-/
def domain_e731cc5329d4_2 : Domain := ⟨"河北省", "", "学校的安全管理、校内及学校周边安全、安全事故处置等工作", false⟩
def check_e731cc5329d4_2 := route domain_e731cc5329d4_2
theorem rule_e731cc5329d4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e731cc5329d4_2 p c fact other = .included ↔ territory domain_e731cc5329d4_2 p c ∧
    fact domain_e731cc5329d4_2.subject = .yes ∧ (domain_e731cc5329d4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e731cc5329d4_2 p c fact other
example : check_e731cc5329d4_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_e731cc5329d4_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e731cc5329d4_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文
第五十条　车站、地铁站、码头、机场、歌舞厅、影剧院、体育场（馆）、会展中心、宾馆、饭店、商（市）场、旅游景区、动物园、公园、游乐场所、网吧、酒吧等人员密集的经营场所应当符合下列要求：
（一）不得擅自改变场所建筑的主体和承重结构；
（二）实际容纳的人员不得超过规定的容纳人数，设置标志明显的安全出口和符合疏散要求的疏散通道；
（三）按照规定配备应急广播和指挥系统、应急照明设施、消防器材，安装安全监控系统，并确保完好、有效；
（四）制定生产安全事故应急救援预案，配备应急救援人员和必要的紧急避险救生设施，组织应急救援演练；
（五）按照国家规定定期对电梯、锅炉、客运索道、大型游乐设施、配电等重要设施设备进行检测、检验；
（六）同一经营场所或者其他建筑物由两个以上单位管理和使用的，应当签订安全生产管理协议明确各方的安全责任。同一建筑物内的多个生产经营单位可以共同委托物业服务企业或者其他管理人进行管理，由物业服务企业或者其他管理人依照法律法规规定和委托协议承担其管理范围内的安全生产管理职责。
在上述场所举行大型集会或者活动，经营者或者场所管理者应当依法履行相关审批手续，制定安全工作方案，落实各项安全措施。遇有自然灾害等危及安全的紧急情况，应当按照有关规定组织引导相关人员撤离至安全区域。
分项义务 · 「车站、地铁站、码头、机场、歌舞厅、影剧院、体育场（馆）、会展中心、宾馆、饭店、商（市）场、旅游景区、动物园、公园、游乐场所、网吧、酒吧等人员密集的经营场所应当符合下列要求：」
-/
def check_16c5d607e5bb_50 := review .obligation 6
theorem rule_16c5d607e5bb_50 (xs : List Item) :
    check_16c5d607e5bb_50 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_16c5d607e5bb_50 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_16c5d607e5bb_50 (List.replicate 6 .yes) = .clear := by decide
example : check_16c5d607e5bb_50 (List.replicate 6 .unknown) = .pending := by decide
example : check_16c5d607e5bb_50 (List.replicate 5 .no) = .wrongCount := by decide

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文
第五十六条　生产经营单位的从业人员应当履行下列义务：
（一）严格落实岗位安全责任，遵守本单位的安全生产规章制度和操作规程，服从管理；
（二）正确佩戴和使用劳动防护用品，上岗前进行岗位安全检查；
（三）接受安全生产教育和培训，掌握本职工作所需的安全生产知识，提高安全生产技能，增强事故预防和应急处理能力；
（四）发现事故隐患或者其他不安全因素时，立即向现场安全生产管理人员或者本单位负责人报告；
（五）发生生产安全事故紧急撤离时，服从现场统一指挥；
（六）生产安全事故发生后，配合事故调查，如实提供有关情况。
分项义务 · 「生产经营单位的从业人员应当履行下列义务：」
-/
def check_16c5d607e5bb_56 := review .obligation 6
theorem rule_16c5d607e5bb_56 (xs : List Item) :
    check_16c5d607e5bb_56 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_16c5d607e5bb_56 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_16c5d607e5bb_56 (List.replicate 6 .yes) = .clear := by decide
example : check_16c5d607e5bb_56 (List.replicate 6 .unknown) = .pending := by decide
example : check_16c5d607e5bb_56 (List.replicate 5 .no) = .wrongCount := by decide

/- 《河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963c9b93ad2d14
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
def check_ba99343dfed8_8 := review .obligation 8
theorem rule_ba99343dfed8_8 (xs : List Item) :
    check_ba99343dfed8_8 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_ba99343dfed8_8 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_ba99343dfed8_8 (List.replicate 8 .yes) = .clear := by decide
example : check_ba99343dfed8_8 (List.replicate 8 .unknown) = .pending := by decide
example : check_ba99343dfed8_8 (List.replicate 7 .no) = .wrongCount := by decide

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文
第二十条　常务委员会审查和批准决算前，应当听取和审议本级人民政府提出的审计机关关于上一年度预算执行和其他财政收支的审计工作报告。
审计工作报告应当包括下列内容：
（一）预算执行及其他财政收支审计情况；
（二）预算执行及其他财政收支审计评价；
（三）重点专项资金的审计情况；
（四）预算执行及其他财政收支审计中发现的问题、成因分析和审计机关的处理情况；
（五）对改进预算管理的建议。
分项义务 · 「审计工作报告应当包括下列内容：」
-/
def check_8d5e0ad5b425_20 := review .obligation 5
theorem rule_8d5e0ad5b425_20 (xs : List Item) :
    check_8d5e0ad5b425_20 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_8d5e0ad5b425_20 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_8d5e0ad5b425_20 (List.replicate 5 .yes) = .clear := by decide
example : check_8d5e0ad5b425_20 (List.replicate 5 .unknown) = .pending := by decide
example : check_8d5e0ad5b425_20 (List.replicate 4 .no) = .wrongCount := by decide

/- 《河北省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281850555902
原文
第二条　本省行政区域内国家通用语言文字的使用、管理和监督，适用本办法。
本办法所称的国家通用语言文字是普通话和规范汉字。
地域和事项 · 「本省行政区域内国家通用语言文字的使用、管理和监督，适用本办法。」
-/
def domain_e8c2bda906c2_2 : Domain := ⟨"河北省", "", "国家通用语言文字的使用、管理和监督", false⟩
def check_e8c2bda906c2_2 := route domain_e8c2bda906c2_2
theorem rule_e8c2bda906c2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e8c2bda906c2_2 p c fact other = .included ↔ territory domain_e8c2bda906c2_2 p c ∧
    fact domain_e8c2bda906c2_2.subject = .yes ∧ (domain_e8c2bda906c2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e8c2bda906c2_2 p c fact other
example : check_e8c2bda906c2_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_e8c2bda906c2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e8c2bda906c2_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128093f6b4b28
原文
第二条　本办法适用于本省行政区域内促进劳动者就业及其相关管理活动。
地域和事项 · 「本办法适用于本省行政区域内促进劳动者就业及其相关管理活动。」
-/
def domain_72cbf271705b_2 : Domain := ⟨"河北省", "", "促进劳动者就业及其相关管理活动", false⟩
def check_72cbf271705b_2 := route domain_72cbf271705b_2
theorem rule_72cbf271705b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_72cbf271705b_2 p c fact other = .included ↔ territory domain_72cbf271705b_2 p c ∧
    fact domain_72cbf271705b_2.subject = .yes ∧ (domain_72cbf271705b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_72cbf271705b_2 p c fact other
example : check_72cbf271705b_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_72cbf271705b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_72cbf271705b_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd
原文
第二条　本办法适用于本省行政区域内的企业、事业单位、机关、社会组织（以下统称用人单位）。
地域和事项 · 「本办法适用于本省行政区域内的企业、事业单位、机关、社会组织（以下统称用人单位）。」
-/
def domain_a3679e52960b_2 : Domain := ⟨"河北省", "", "的企业、事业单位、机关、社会组织（以下统称用人单位）", false⟩
def check_a3679e52960b_2 := route domain_a3679e52960b_2
theorem rule_a3679e52960b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a3679e52960b_2 p c fact other = .included ↔ territory domain_a3679e52960b_2 p c ∧
    fact domain_a3679e52960b_2.subject = .yes ∧ (domain_a3679e52960b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a3679e52960b_2 p c fact other
example : check_a3679e52960b_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_a3679e52960b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a3679e52960b_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文
第二条　在本省行政区域内进行招标投标活动，适用本办法。
地域和事项 · 「在本省行政区域内进行招标投标活动，适用本办法。」
-/
def domain_8362e02d1fea_2 : Domain := ⟨"河北省", "", "进行招标投标活动", false⟩
def check_8362e02d1fea_2 := route domain_8362e02d1fea_2
theorem rule_8362e02d1fea_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8362e02d1fea_2 p c fact other = .included ↔ territory domain_8362e02d1fea_2 p c ∧
    fact domain_8362e02d1fea_2.subject = .yes ∧ (domain_8362e02d1fea_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8362e02d1fea_2 p c fact other
example : check_8362e02d1fea_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_8362e02d1fea_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8362e02d1fea_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文
第二十七条　有下列情形之一的，不得担任评标委员会成员：
（一）投标人或者投标人主要负责人的近亲属；
（二）项目主管部门或者行政监督部门的人员；
（三）与投标人有经济利益关系，可能影响对投标公正评审的；
（四）曾因在招标、评标以及其他与招标投标有关活动中从事违法行为而受过行政处罚或者刑事处罚的。
评标委员会成员有前款规定情形之一的，应当主动提出回避。
列举情形之一 · 「有下列情形之一的，不得担任评标委员会成员：」
-/
def check_8362e02d1fea_27 := review .alternative 4
theorem rule_8362e02d1fea_27 (xs : List Item) :
    check_8362e02d1fea_27 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_8362e02d1fea_27 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_8362e02d1fea_27 (List.replicate 4 .no) = .clear := by decide
example : check_8362e02d1fea_27 (List.replicate 4 .unknown) = .pending := by decide
example : check_8362e02d1fea_27 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文
第三十七条　投标人拟将中标项目分包的，招标人和投标人必须遵守下列规定：
（一）招标人不得为投标人指定分包单位；
（二）分包应当在投标文件中载明；
（三）分包的内容为中标项目的部分非主体、非关键性工作；
（四）接受分包的人应当具备相应的资质条件，并不得再次分包。
分项义务 · 「投标人拟将中标项目分包的，招标人和投标人必须遵守下列规定：」
-/
def check_8362e02d1fea_37 := review .obligation 4
theorem rule_8362e02d1fea_37 (xs : List Item) :
    check_8362e02d1fea_37 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_8362e02d1fea_37 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_8362e02d1fea_37 (List.replicate 4 .yes) = .clear := by decide
example : check_8362e02d1fea_37 (List.replicate 4 .unknown) = .pending := by decide
example : check_8362e02d1fea_37 (List.replicate 3 .no) = .wrongCount := by decide

/- 《河北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535faa3a34a2
原文
第二条　在本省行政区域内开发、利用、节约、保护和管理水资源，防治水害，适用本办法。
本办法所称水资源，包括地表水和地下水。
地域和事项 · 「在本省行政区域内开发、利用、节约、保护和管理水资源，防治水害，适用本办法。」
-/
def domain_68cbbe0d7045_2 : Domain := ⟨"河北省", "", "开发、利用、节约、保护和管理水资源，防治水害", false⟩
def check_68cbbe0d7045_2 := route domain_68cbbe0d7045_2
theorem rule_68cbbe0d7045_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_68cbbe0d7045_2 p c fact other = .included ↔ territory domain_68cbbe0d7045_2 p c ∧
    fact domain_68cbbe0d7045_2.subject = .yes ∧ (domain_68cbbe0d7045_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_68cbbe0d7045_2 p c fact other
example : check_68cbbe0d7045_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_68cbbe0d7045_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_68cbbe0d7045_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文
第二条　本办法适用于本省行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人。
地域和事项 · 「本办法适用于本省行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人。」
-/
def domain_50416c5d08e1_2 : Domain := ⟨"河北省", "", "的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人", false⟩
def check_50416c5d08e1_2 := route domain_50416c5d08e1_2
theorem rule_50416c5d08e1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_50416c5d08e1_2 p c fact other = .included ↔ territory domain_50416c5d08e1_2 p c ∧
    fact domain_50416c5d08e1_2.subject = .yes ∧ (domain_50416c5d08e1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_50416c5d08e1_2 p c fact other
example : check_50416c5d08e1_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_50416c5d08e1_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_50416c5d08e1_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文
第六条　驾驶机动车上道路行驶，除遵守道路交通安全法律、行政法规有关规定外，还应当遵守下列规定：
（一）不得悬挂法定机动车号牌以外的其他号牌；
（二）接送中小学校学生和幼儿园幼儿的校车在车身两侧喷涂统一的标识；
（三）大型、中型客运机动车和货运机动车驾驶室的两侧，喷涂车辆所有人及其居住地的名称以及准乘人数或者核定载质量，车身后部喷涂放大的机动车号牌号码；
（四）机动车喷涂、粘贴标识或者车身广告，不得影响安全驾驶；
（五）客运出租车安装出租车标志，并在驾驶室的两侧喷涂经营人名称；
（六）随车配备灭火器具、故障车警示标志；
（七）不得安装、使用影响道路交通安全的光电设备、高音喇叭、大功率音响等装置。
分项义务 · 「驾驶机动车上道路行驶，除遵守道路交通安全法律、行政法规有关规定外，还应当遵守下列规定：」
-/
def check_50416c5d08e1_6 := review .obligation 7
theorem rule_50416c5d08e1_6 (xs : List Item) :
    check_50416c5d08e1_6 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_50416c5d08e1_6 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_50416c5d08e1_6 (List.replicate 7 .yes) = .clear := by decide
example : check_50416c5d08e1_6 (List.replicate 7 .unknown) = .pending := by decide
example : check_50416c5d08e1_6 (List.replicate 6 .no) = .wrongCount := by decide

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文
第三十三条　机动车牵引故障机动车上道路行驶应当遵守下列规定：
（一）牵引车和被牵引车的驾驶人取得机动车驾驶证的时间在一年以上；
（二）夜间使用软连接方式牵引时，在牵引装置上设置反光标识；
（三）道路的同方向划设两条以上机动车道的，在慢速车道行驶；
（四）行驶的道路设有辅路的，在辅路行驶；
（五）全挂拖斗车、运载危险物品的机动车不得牵引故障机动车。
分项义务 · 「机动车牵引故障机动车上道路行驶应当遵守下列规定：」
-/
def check_50416c5d08e1_33 := review .obligation 5
theorem rule_50416c5d08e1_33 (xs : List Item) :
    check_50416c5d08e1_33 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_50416c5d08e1_33 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_50416c5d08e1_33 (List.replicate 5 .yes) = .clear := by decide
example : check_50416c5d08e1_33 (List.replicate 5 .unknown) = .pending := by decide
example : check_50416c5d08e1_33 (List.replicate 4 .no) = .wrongCount := by decide

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文
第三十四条　机动车在道路上停放、临时停车应当遵守下列规定：
（一）没有停车场或者交通标志、标线规定的道路停车泊位的，在不妨碍交通的地点停放；
（二）按顺行方向停车，车身紧靠道路右侧边缘线，不超过三十厘米；
（三）在夜间没有路灯照明或者遇有雾、雨、雪、沙尘等低能见度气象条件时，开启危险报警闪光灯、示廓灯和后位灯；
（四）公共汽车靠近路边、按序、单排进出停车站点，不得在站点外停车上下乘客。
分项义务 · 「机动车在道路上停放、临时停车应当遵守下列规定：」
-/
def check_50416c5d08e1_34 := review .obligation 4
theorem rule_50416c5d08e1_34 (xs : List Item) :
    check_50416c5d08e1_34 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_50416c5d08e1_34 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_50416c5d08e1_34 (List.replicate 4 .yes) = .clear := by decide
example : check_50416c5d08e1_34 (List.replicate 4 .unknown) = .pending := by decide
example : check_50416c5d08e1_34 (List.replicate 3 .no) = .wrongCount := by decide

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文
第三十五条　驾驶试验车上道路行驶应当遵守下列规定：
（一）驾驶人取得机动车驾驶证的时间在一年以上；
（二）按公安机关交通管理部门指定的时间、路线行驶；
（三）不得搭乘与试车无关的人员；
（四）不得进行制动测试。
分项义务 · 「驾驶试验车上道路行驶应当遵守下列规定：」
-/
def check_50416c5d08e1_35 := review .obligation 4
theorem rule_50416c5d08e1_35 (xs : List Item) :
    check_50416c5d08e1_35 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_50416c5d08e1_35 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_50416c5d08e1_35 (List.replicate 4 .yes) = .clear := by decide
example : check_50416c5d08e1_35 (List.replicate 4 .unknown) = .pending := by decide
example : check_50416c5d08e1_35 (List.replicate 3 .no) = .wrongCount := by decide

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文
第四十条　行人在道路上不得有下列行为：
（一）在车行道上坐卧、停留、嬉闹，出售、发送物品、广告或者乞讨、索要财物；
（二）穿越、跨越、倚坐道路隔离设施；
（三）在大中城市中心城区内的道路和机动车专用道路上赶放牲畜。
行人在人行道行走遇有障碍无法通行的，可以借用相邻车行道通行，过往车辆应当避让。
分项禁止 · 「行人在道路上不得有下列行为：」
-/
def check_50416c5d08e1_40 := review .prohibition 3
theorem rule_50416c5d08e1_40 (xs : List Item) :
    check_50416c5d08e1_40 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_50416c5d08e1_40 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_50416c5d08e1_40 (List.replicate 3 .no) = .clear := by decide
example : check_50416c5d08e1_40 (List.replicate 3 .unknown) = .pending := by decide
example : check_50416c5d08e1_40 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文
第四十一条　乘坐机动车应当遵守下列规定：
（一）在机动车未停稳时不得上车下车；
（二）不得扒车、从车窗上车下车或者在禁止机动车停车的地点拦乘机动车；
（三）明知机动车驾驶人饮酒，不得乘坐机动车；
（四）乘坐两轮摩托车应在驾驶人的后座正向骑坐。
分项义务 · 「乘坐机动车应当遵守下列规定：」
-/
def check_50416c5d08e1_41 := review .obligation 4
theorem rule_50416c5d08e1_41 (xs : List Item) :
    check_50416c5d08e1_41 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_50416c5d08e1_41 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_50416c5d08e1_41 (List.replicate 4 .yes) = .clear := by decide
example : check_50416c5d08e1_41 (List.replicate 4 .unknown) = .pending := by decide
example : check_50416c5d08e1_41 (List.replicate 3 .no) = .wrongCount := by decide

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文
第七十五条　机动车驾驶人有下列行为之一的，处以警告或者五十元罚款：
（一）驾驶机动车上道路行驶时未按规定放置机动车检验合格标志、保险标志，或者未随车携带机动车行驶证、未随身携带机动车驾驶证的；
（二）在道路上学习机动车驾驶技能未按指定的路线、时间进行的；
（三）在实习期内驾驶机动车未按规定粘贴或者悬挂实习标志的；
（四）在同车道行驶时未与前车保持安全距离的；
（五）变道行驶时影响相关车道车辆正常行驶的；
（六）行经人行横道未减速行驶，遇行人正在通过人行横道时未停车让行，或者行经没有交通信号的道路遇行人横过道路未避让的；
（七）未按规定使用安全带的；
（八）在车门、车厢未关好时行车的；
（九）在机动车驾驶室的前后窗范围内悬挂、放置妨碍驾驶人视线的物品的；
（十）驾驶机动车拨打接听手持电话或者观看电视的；
（十一）下陡坡时熄火或者空挡滑行的；
（十二）向道路上抛撒物品的；
（十三）在禁止鸣喇叭的区域或者路段鸣喇叭的；
（十四）在限制通行的区域或者路段确需通行并取得通行证件的机动车，未按规定的时间、区域、路线通行的；
（十五）驾驶摩托车未按规定戴安全头盔，违反规定载人，或者手离车把、在车把上悬挂物品的；
（十六）将拖拉机用于载人或者驾驶拖拉机在禁止拖拉机通行的道路行驶的。
列举情形之一 · 「机动车驾驶人有下列行为之一的，处以警告或者五十元罚款：」
-/
def check_50416c5d08e1_75 := review .alternative 16
theorem rule_50416c5d08e1_75 (xs : List Item) :
    check_50416c5d08e1_75 xs = .matched ↔ xs.length = 16 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 16 xs
example : check_50416c5d08e1_75 (.yes :: List.replicate 15 .unknown) = .matched := by decide
example : check_50416c5d08e1_75 (List.replicate 16 .no) = .clear := by decide
example : check_50416c5d08e1_75 (List.replicate 16 .unknown) = .pending := by decide
example : check_50416c5d08e1_75 (List.replicate 15 .yes) = .wrongCount := by decide

/- 《河北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca90ab26f0360
原文
第八条　编制防洪规划应当遵守下列规定：
（一）永定河、大清河、漳卫南运河、北运河、潮白河、蓟运河等跨省，直辖市河系的防洪规划，依照防洪法第十条的规定编制、批准；
（二）滦河、子牙河、黑龙港河等河系和防潮海堤的防洪规划，由省人民政府水行政主管部门会同有关部门、设区市人民政府编制，报省人民政府批准，向国务院水行政主管部门备案；
（三）跨设区市的河流和省管理的河道、淀泊的防洪规划，由河系管理机构组织有关设区市人民政府水行政主管部门编制，经有关设区市人民政府审查，报省人民政府水行政主管部门批准；
（四）跨县（市、区）河流的防洪规划，由设区市人民政府水行政主管部门会同有关部门和县（市、区）人民政府编制，经有关县（市、区）人民政府审查，报设区市人民政府批准，向省人民政府水行政主管部门备案；
（五）城市防洪规划，由城市人民政府组织水行政主管部门、建设行政主管部门和其他有关部门编制，经上一级人民政府水行政主管部门会同建设行政主管部门审核后，由城市人民政府批准，并纳入城市总体规划。
分项义务 · 「编制防洪规划应当遵守下列规定：」
-/
def check_b1dc87ef592f_8 := review .obligation 5
theorem rule_b1dc87ef592f_8 (xs : List Item) :
    check_b1dc87ef592f_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b1dc87ef592f_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b1dc87ef592f_8 (List.replicate 5 .yes) = .clear := by decide
example : check_b1dc87ef592f_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_b1dc87ef592f_8 (List.replicate 4 .no) = .wrongCount := by decide

/- 《河北省居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280578ce471b
原文
第二条　本条例适用于本省行政区域内的居家养老服务及其相关活动。
地域和事项 · 「本条例适用于本省行政区域内的居家养老服务及其相关活动。」
-/
def domain_4a5cec0e75f6_2 : Domain := ⟨"河北省", "", "的居家养老服务及其相关活动", false⟩
def check_4a5cec0e75f6_2 := route domain_4a5cec0e75f6_2
theorem rule_4a5cec0e75f6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4a5cec0e75f6_2 p c fact other = .included ↔ territory domain_4a5cec0e75f6_2 p c ∧
    fact domain_4a5cec0e75f6_2.subject = .yes ∧ (domain_4a5cec0e75f6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4a5cec0e75f6_2 p c fact other
example : check_4a5cec0e75f6_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_4a5cec0e75f6_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4a5cec0e75f6_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280578ce471b
原文
第七条　县级以上人民政府在居家养老服务中应当履行下列职责：
（一）将居家养老服务工作纳入国民经济和社会发展规划及年度计划；
（二）建立与老年人口增长和经济社会发展水平相适应的财政保障机制，将居家养老服务经费列入财政预算；
（三）完善与居家养老服务相关的社会保障制度；
（四）将居家养老服务设施建设用地纳入城乡土地利用总体规划，统筹规划、按标准设置社区养老服务设施；
（五）制定对从事居家养老服务的企业、社会组织和个人给予补贴的政策；
（六）制定居家养老服务规范、标准，加强养老服务市场监管和养老服务信息化、智能化建设；
（七）加强对居家养老服务工作的统筹协调，明确各部门的职责，完善工作机制，加强监督检查；
（八）建立养老服务评估制度，对老年人的家庭经济情况、身体状况、养老服务需求进行评估，对符合条件的高龄、失能、失独、残独等特殊困难老年人给予补贴。
分项义务 · 「县级以上人民政府在居家养老服务中应当履行下列职责：」
-/
def check_4a5cec0e75f6_7 := review .obligation 8
theorem rule_4a5cec0e75f6_7 (xs : List Item) :
    check_4a5cec0e75f6_7 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_4a5cec0e75f6_7 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_4a5cec0e75f6_7 (List.replicate 8 .yes) = .clear := by decide
example : check_4a5cec0e75f6_7 (List.replicate 8 .unknown) = .pending := by decide
example : check_4a5cec0e75f6_7 (List.replicate 7 .no) = .wrongCount := by decide

/- 《河北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401688344f182191d
原文
第二条　本省行政区域内实施工会劳动法律监督活动，适用本条例。
本条例所称工会劳动法律监督，是指各级工会依法对用人单位遵守劳动法律法规、保障职工合法权益情况进行的有组织的群众监督。
本条例所称用人单位，是指企业、个体经济组织、民办非企业单位、依法成立的合伙组织和基金会等组织，以及与职工建立劳动关系的国家机关、事业单位和社会团体。
地域和事项 · 「本省行政区域内实施工会劳动法律监督活动，适用本条例。」
-/
def domain_2d720dfe8d41_2 : Domain := ⟨"河北省", "", "实施工会劳动法律监督活动", false⟩
def check_2d720dfe8d41_2 := route domain_2d720dfe8d41_2
theorem rule_2d720dfe8d41_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2d720dfe8d41_2 p c fact other = .included ↔ territory domain_2d720dfe8d41_2 p c ∧
    fact domain_2d720dfe8d41_2.subject = .yes ∧ (domain_2d720dfe8d41_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2d720dfe8d41_2 p c fact other
example : check_2d720dfe8d41_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_2d720dfe8d41_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2d720dfe8d41_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401688344f182191d
原文
第十一条　县级以上地方总工会、产业（行业）工会、区域性基层工会联合会的劳动法律监督委员会履行下列职责：
（一）组织开展劳动法律法规宣传，指导和支持下级工会劳动法律监督工作；
（二）受理、交办用人单位违反劳动法律法规的投诉举报，接受下级工会劳动法律监督委员会有关用人单位违反劳动法律法规的报告，接受在未建立工会的用人单位聘请的工会劳动法律监督员的报告，并根据情况及时组织调查处理；
（三）向同级工会和上一级工会劳动法律监督委员会报告监督工作情况，办理上级工会劳动法律监督委员会交办的事项。
分项义务 · 「县级以上地方总工会、产业（行业）工会、区域性基层工会联合会的劳动法律监督委员会履行下列职责：」
-/
def check_2d720dfe8d41_11 := review .obligation 3
theorem rule_2d720dfe8d41_11 (xs : List Item) :
    check_2d720dfe8d41_11 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_2d720dfe8d41_11 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_2d720dfe8d41_11 (List.replicate 3 .yes) = .clear := by decide
example : check_2d720dfe8d41_11 (List.replicate 3 .unknown) = .pending := by decide
example : check_2d720dfe8d41_11 (List.replicate 2 .no) = .wrongCount := by decide

/- 《河北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401688344f182191d
原文
第十二条　基层工会劳动法律监督委员会履行下列职责：
（一）开展劳动法律法规宣传，对所在单位遵守劳动法律法规的情况进行监督；
(二)受理对所在单位违反劳动法律法规、侵害职工合法权益行为的投诉举报，接受工会劳动法律监督员的报告，组织调查，向同级工会提出处理建议；
（三）将未能解决的有关事项，向同级工会和上级工会劳动法律监督委员会报告；
（四）办理上级工会劳动法律监督委员会交办的事项。
分项义务 · 「基层工会劳动法律监督委员会履行下列职责：」
-/
def check_2d720dfe8d41_12 := review .obligation 4
theorem rule_2d720dfe8d41_12 (xs : List Item) :
    check_2d720dfe8d41_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_2d720dfe8d41_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_2d720dfe8d41_12 (List.replicate 4 .yes) = .clear := by decide
example : check_2d720dfe8d41_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_2d720dfe8d41_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《河北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401688344f182191d
原文
第十三条　工会劳动法律监督员在工会劳动法律监督委员会的领导下履行下列职责：
（一）发现用人单位违反劳动法律法规、侵害职工合法权益的行为，并向工会劳动法律监督委员会报告；
（二）参与劳动争议调解；
（三）办理工会劳动法律监督委员会交办的其他事项。
分项义务 · 「工会劳动法律监督员在工会劳动法律监督委员会的领导下履行下列职责：」
-/
def check_2d720dfe8d41_13 := review .obligation 3
theorem rule_2d720dfe8d41_13 (xs : List Item) :
    check_2d720dfe8d41_13 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_2d720dfe8d41_13 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_2d720dfe8d41_13 (List.replicate 3 .yes) = .clear := by decide
example : check_2d720dfe8d41_13 (List.replicate 3 .unknown) = .pending := by decide
example : check_2d720dfe8d41_13 (List.replicate 2 .no) = .wrongCount := by decide

/- 《河北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3073b7e186e
原文
第十条　平安建设主管机关负责组织协调、指导监督辖区内平安建设工作，履行下列职责：
（一）贯彻落实党中央、国务院关于平安建设的决策部署；
（二）组织宣传和实施平安建设相关法律、法规；
（三）分析平安建设形势，总结和推广平安建设经验；
（四）研究拟定有关平安建设的政策、措施；
（五）协调解决有关平安建设的重大事项和问题；
（六）组织开展督导考核、表彰奖励等工作；
（七）协调处理平安建设其他工作。
分项义务 · 「平安建设主管机关负责组织协调、指导监督辖区内平安建设工作，履行下列职责：」
-/
def check_64f30e7d3c81_10 := review .obligation 7
theorem rule_64f30e7d3c81_10 (xs : List Item) :
    check_64f30e7d3c81_10 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_64f30e7d3c81_10 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_64f30e7d3c81_10 (List.replicate 7 .yes) = .clear := by decide
example : check_64f30e7d3c81_10 (List.replicate 7 .unknown) = .pending := by decide
example : check_64f30e7d3c81_10 (List.replicate 6 .no) = .wrongCount := by decide

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文
第五十一条　县级以上人民政府建设行政主管部门及其工作人员在实施监督检查时，应当遵守下列规定：
（一）依照法定程序和内容进行监督检查；
（二）与被监督检查单位或者有关个人有直接利害关系的应当回避；
（三）不得参与被监督检查单位或者个人安排的有碍公正执法的活动；
（四）不得利用职权谋取私利。
分项义务 · 「县级以上人民政府建设行政主管部门及其工作人员在实施监督检查时，应当遵守下列规定：」
-/
def check_71241f330ea1_51 := review .obligation 4
theorem rule_71241f330ea1_51 (xs : List Item) :
    check_71241f330ea1_51 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_71241f330ea1_51 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_71241f330ea1_51 (List.replicate 4 .yes) = .clear := by decide
example : check_71241f330ea1_51 (List.replicate 4 .unknown) = .pending := by decide
example : check_71241f330ea1_51 (List.replicate 3 .no) = .wrongCount := by decide

/- 《河北省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb0541834ea7
原文
第四条　县级以上人民政府科学技术行政部门负责本行政区域内技术市场的管理工作，履行下列职责：
（一）贯彻实施和宣传普及有关技术市场的法律、法规、规章，并对落实情况进行监督检查；
（二）组织、协调重大技术交易活动；
（三）负责技术合同的认定登记和技术市场统计；
（四）负责技术市场管理、经营和服务人员的业务培训；
（五）对在技术交易和技术交易服务中作出突出贡献的组织和个人进行表彰和奖励；会同有关部门依法查处技术交易和技术交易服务中的违法行为；
（六）法律、法规规定的其他职责。
县级以上人民政府其他有关部门应当在各自的职责范围内，做好技术市场相关工作。
分项义务 · 「县级以上人民政府科学技术行政部门负责本行政区域内技术市场的管理工作，履行下列职责：」
-/
def check_e3ca36c8df5f_4 := review .obligation 6
theorem rule_e3ca36c8df5f_4 (xs : List Item) :
    check_e3ca36c8df5f_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_e3ca36c8df5f_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_e3ca36c8df5f_4 (List.replicate 6 .yes) = .clear := by decide
example : check_e3ca36c8df5f_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_e3ca36c8df5f_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《河北省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc0f3c8ae2d54
原文
第二条　本条例适用于本省行政区域内的文明行为促进及其相关工作。
本条例所称文明行为，是指遵守宪法、法律法规规定，体现社会主义核心价值观，符合社会主义道德要求，维护公序良俗、弘扬时代新风、推动社会进步的行为。
地域和事项 · 「本条例适用于本省行政区域内的文明行为促进及其相关工作。」
-/
def domain_011995cd4a72_2 : Domain := ⟨"河北省", "", "的文明行为促进及其相关工作", false⟩
def check_011995cd4a72_2 := route domain_011995cd4a72_2
theorem rule_011995cd4a72_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_011995cd4a72_2 p c fact other = .included ↔ territory domain_011995cd4a72_2 p c ∧
    fact domain_011995cd4a72_2.subject = .yes ∧ (domain_011995cd4a72_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_011995cd4a72_2 p c fact other
example : check_011995cd4a72_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_011995cd4a72_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_011995cd4a72_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45e287c171db
原文
第二条　本省行政区域内从事新能源的调查、规划、开发、建设、利用、储存及其管理等活动，适用本条例。
本条例所称新能源是指风能、太阳能、生物质能、地热能、氢能、核能等能源。
地域和事项 · 「本省行政区域内从事新能源的调查、规划、开发、建设、利用、储存及其管理等活动，适用本条例。」
-/
def domain_d5f07b27a876_2 : Domain := ⟨"河北省", "", "从事新能源的调查、规划、开发、建设、利用、储存及其管理等活动", false⟩
def check_d5f07b27a876_2 := route domain_d5f07b27a876_2
theorem rule_d5f07b27a876_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d5f07b27a876_2 p c fact other = .included ↔ territory domain_d5f07b27a876_2 p c ∧
    fact domain_d5f07b27a876_2.subject = .yes ∧ (domain_d5f07b27a876_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d5f07b27a876_2 p c fact other
example : check_d5f07b27a876_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_d5f07b27a876_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d5f07b27a876_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省新闻工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754da53334
原文
第十八条　新闻记者应当具备下列条件：
（一）坚持四项基本原则；
（二）系新闻单位在职工作人员；
（三）具有新闻专业技术职务；
（四）胜任新闻采集、编辑、播发工作；
（五）国家规定的其他条件。
新闻单位可以根据国家有关规定，聘请特约记者。
分项义务 · 「新闻记者应当具备下列条件：」
-/
def check_8a75f6250797_18 := review .obligation 5
theorem rule_8a75f6250797_18 (xs : List Item) :
    check_8a75f6250797_18 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_8a75f6250797_18 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_8a75f6250797_18 (List.replicate 5 .yes) = .clear := by decide
example : check_8a75f6250797_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_8a75f6250797_18 (List.replicate 4 .no) = .wrongCount := by decide

end LocalLaw.Supplement
