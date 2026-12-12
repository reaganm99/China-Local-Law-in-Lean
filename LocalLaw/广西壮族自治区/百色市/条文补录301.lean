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

/- 《百色市万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a4209e941b5
原文
第六条　市和隆林各族自治县、西林县人民政府有关部门在万峰湖保护工作中履行下列职责：
（一）生态环境主管部门负责水污染防治和水生态保护的统一监督管理工作；
（二）水行政主管部门负责水域岸线管理、水资源保护等监督管理工作；
（三）农业农村主管部门负责种植业、畜牧业、渔业等监督管理工作；
（四）林业主管部门负责森林资源管理、森林生态保护修复、造林绿化等监督管理工作。
市和隆林各族自治县、西林县人民政府发展和改革、工业和信息化、公安、财政、自然资源、住房和城乡建设、交通运输、文化广电体育和旅游、卫生健康、审计、市场监督管理等部门以及海事管理机构在各自职责范围内，做好万峰湖保护工作。
分项义务 · 「市和隆林各族自治县、西林县人民政府有关部门在万峰湖保护工作中履行下列职责：」
-/
def check_ab2bef1e2114_6 := review .obligation 4
theorem rule_ab2bef1e2114_6 (xs : List Item) :
    check_ab2bef1e2114_6 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_ab2bef1e2114_6 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_ab2bef1e2114_6 (List.replicate 4 .yes) = .clear := by decide
example : check_ab2bef1e2114_6 (List.replicate 4 .unknown) = .pending := by decide
example : check_ab2bef1e2114_6 (List.replicate 3 .no) = .wrongCount := by decide

/- 《百色市万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a4209e941b5
原文
第七条　万峰湖保护范围内乡镇人民政府在上级人民政府及其有关部门的指导下，履行下列职责：
（一）协助开展万峰湖保护行政执法工作，配合查处有关违法行为；
（二）组织或者协助开展辖区内入湖河道、沟渠的管护和清理工作；
（三）组织或者协助处理辖区污水、垃圾和其他废弃物；
（四）法律法规规定的其他职责。
分项义务 · 「万峰湖保护范围内乡镇人民政府在上级人民政府及其有关部门的指导下，履行下列职责：」
-/
def check_ab2bef1e2114_7 := review .obligation 4
theorem rule_ab2bef1e2114_7 (xs : List Item) :
    check_ab2bef1e2114_7 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_ab2bef1e2114_7 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_ab2bef1e2114_7 (List.replicate 4 .yes) = .clear := by decide
example : check_ab2bef1e2114_7 (List.replicate 4 .unknown) = .pending := by decide
example : check_ab2bef1e2114_7 (List.replicate 3 .no) = .wrongCount := by decide

/- 《百色市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ce225cb1c1d83
原文
第二十五条　在公共停车场和专用停车场停放车辆时，驾驶人应当遵守下列规定：
（一）接受停车场管理人员的指挥调度，按照停车场内交通标志、标线有序停放车辆；
（二）正确使用停车场内设备，不得损坏停车场相关设施、设备；
（三）除另有约定外，按照标准支付车辆停放服务费；
（四）不得停放装有易燃、易爆、有毒、有害等危险物品或者其他违禁物品的车辆；
（五）法律、法规规定的其他事项。
分项义务 · 「在公共停车场和专用停车场停放车辆时，驾驶人应当遵守下列规定：」
-/
def check_d8bfaac483b1_25 := review .obligation 5
theorem rule_d8bfaac483b1_25 (xs : List Item) :
    check_d8bfaac483b1_25 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d8bfaac483b1_25 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d8bfaac483b1_25 (List.replicate 5 .yes) = .clear := by decide
example : check_d8bfaac483b1_25 (List.replicate 5 .unknown) = .pending := by decide
example : check_d8bfaac483b1_25 (List.replicate 4 .no) = .wrongCount := by decide

/- 《百色市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ce225cb1c1d83
原文
第二十八条　有下列情形之一的，公安机关交通管理部门应当及时调整或者撤除道路停车泊位：
（一）道路停车泊位不符合设置技术标准或者条件的；
（二）道路交通状况发生变化，道路停车泊位影响车辆、行人通行的；
（三）道路需要改建、扩建及维修、养护的；
（四）按照法律、法规规定需要调整或者撤除的。
调整或者撤除道路停车泊位的，应当采取现场公示等方式向社会公告；道路停车泊位撤除的，公安机关交通管理部门应当撤除相应的标志、标线。
列举情形之一 · 「有下列情形之一的，公安机关交通管理部门应当及时调整或者撤除道路停车泊位：」
-/
def check_d8bfaac483b1_28 := review .alternative 4
theorem rule_d8bfaac483b1_28 (xs : List Item) :
    check_d8bfaac483b1_28 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_d8bfaac483b1_28 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_d8bfaac483b1_28 (List.replicate 4 .no) = .clear := by decide
example : check_d8bfaac483b1_28 (List.replicate 4 .unknown) = .pending := by decide
example : check_d8bfaac483b1_28 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《百色市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68fbbce133d9
原文
第二条　本市行政区域内农贸市场的规划、建设、开办、经营和监督管理，适用本条例。
地域和事项 · 「本市行政区域内农贸市场的规划、建设、开办、经营和监督管理，适用本条例。」
-/
def domain_a218b639cc4c_2 : Domain := ⟨"广西壮族自治区", "百色市", "农贸市场的规划、建设、开办、经营和监督管理", false⟩
def check_a218b639cc4c_2 := route domain_a218b639cc4c_2
theorem rule_a218b639cc4c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a218b639cc4c_2 p c fact other = .included ↔ territory domain_a218b639cc4c_2 p c ∧
    fact domain_a218b639cc4c_2.subject = .yes ∧ (domain_a218b639cc4c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a218b639cc4c_2 p c fact other
example : check_a218b639cc4c_2 "广西壮族自治区" "百色市" (fun _ => .yes) .no = .included := by decide
example : check_a218b639cc4c_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a218b639cc4c_2 "广西壮族自治区" "百色市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《百色市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68fbbce133d9
原文
第十七条　开办农贸市场，应当具备下列条件：
（一）符合农贸市场专项规划；
（二）有市场服务管理机构和专职管理人员；
（三）有符合农贸市场建设规范的场所、设施和资金；
（四）法律、法规规定的其他条件。
农贸市场开办者、经营管理者应当依法申请办理登记，取得营业执照后方可进行市场摊位和店铺的招商等活动。
分项义务 · 「开办农贸市场，应当具备下列条件：」
-/
def check_a218b639cc4c_17 := review .obligation 4
theorem rule_a218b639cc4c_17 (xs : List Item) :
    check_a218b639cc4c_17 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_a218b639cc4c_17 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_a218b639cc4c_17 (List.replicate 4 .yes) = .clear := by decide
example : check_a218b639cc4c_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_a218b639cc4c_17 (List.replicate 3 .no) = .wrongCount := by decide

/- 《百色市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018552d5dbc3525a
原文
第二十一条　城市绿化养护管理责任人应当履行下列职责：
（一）按照绿化养护技术规范和标准做好树木花草养护和绿化设施维护工作；
（二）树木花草受损、缺株、死亡或者绿化设施损坏的，及时补植、修复或者采取其他补救措施；
（三）建立绿化及其设施的安全检查制度，及时采取措施消除安全隐患；
（四）对损坏绿化及其设施的行为及时劝阻；劝阻无效的，向城市绿化行政主管部门报告；
（五）法律、法规规定的其他绿化养护管理职责。
分项义务 · 「城市绿化养护管理责任人应当履行下列职责：」
-/
def check_b254d3e25eaa_21 := review .obligation 5
theorem rule_b254d3e25eaa_21 (xs : List Item) :
    check_b254d3e25eaa_21 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b254d3e25eaa_21 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b254d3e25eaa_21 (List.replicate 5 .yes) = .clear := by decide
example : check_b254d3e25eaa_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_b254d3e25eaa_21 (List.replicate 4 .no) = .wrongCount := by decide

/- 《百色市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b690039a3343c
原文
第二条　本条例适用于本市行政区域内城市建成区以及市、县（市、区）人民政府划定和公布的其他实行城市化管理的区域。
地域和事项 · 「本条例适用于本市行政区域内城市建成区以及市、县（市、区）人民政府划定和公布的其他实行城市化管理的区域。」
-/
def domain_5e148edcf900_2 : Domain := ⟨"广西壮族自治区", "百色市", "城市建成区以及市、县（市、区）人民政府划定和公布的其他实行城市化管理的区域", false⟩
def check_5e148edcf900_2 := route domain_5e148edcf900_2
theorem rule_5e148edcf900_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5e148edcf900_2 p c fact other = .included ↔ territory domain_5e148edcf900_2 p c ∧
    fact domain_5e148edcf900_2.subject = .yes ∧ (domain_5e148edcf900_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5e148edcf900_2 p c fact other
example : check_5e148edcf900_2 "广西壮族自治区" "百色市" (fun _ => .yes) .no = .included := by decide
example : check_5e148edcf900_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5e148edcf900_2 "广西壮族自治区" "百色市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《百色市德保矮马遗传资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdc0f6000c81
原文
第二条　在本市行政区域内从事德保矮马遗传资源保护与利用及其相关监督管理活动，适用本条例。
本条例所称德保矮马，是指列入《国家级畜禽遗传资源保护名录》，主产于德保县，分布于该县境内及周边县（市、区）的石山地区，具有体形矮短粗壮、结构匀称、性情温驯等特性，并符合相关标准的矮马品种。
地域和事项 · 「在本市行政区域内从事德保矮马遗传资源保护与利用及其相关监督管理活动，适用本条例。」
-/
def domain_08596994b7e2_2 : Domain := ⟨"广西壮族自治区", "百色市", "从事德保矮马遗传资源保护与利用及其相关监督管理活动", false⟩
def check_08596994b7e2_2 := route domain_08596994b7e2_2
theorem rule_08596994b7e2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_08596994b7e2_2 p c fact other = .included ↔ territory domain_08596994b7e2_2 p c ∧
    fact domain_08596994b7e2_2.subject = .yes ∧ (domain_08596994b7e2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_08596994b7e2_2 p c fact other
example : check_08596994b7e2_2 "广西壮族自治区" "百色市" (fun _ => .yes) .no = .included := by decide
example : check_08596994b7e2_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_08596994b7e2_2 "广西壮族自治区" "百色市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《百色市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814814db923c57
原文
第二条　本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。
本条例所称扬尘污染，是指因建设工程施工、建（构）筑物拆除、道路保洁、园林绿化、物料运输和堆放、开矿采石等活动以及因土地裸露产生的悬浮颗粒物对大气环境造成的污染。
地域和事项 · 「本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。」
-/
def domain_dda2eaa1bdba_2 : Domain := ⟨"广西壮族自治区", "百色市", "扬尘污染防治及其监督管理活动", false⟩
def check_dda2eaa1bdba_2 := route domain_dda2eaa1bdba_2
theorem rule_dda2eaa1bdba_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dda2eaa1bdba_2 p c fact other = .included ↔ territory domain_dda2eaa1bdba_2 p c ∧
    fact domain_dda2eaa1bdba_2.subject = .yes ∧ (domain_dda2eaa1bdba_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dda2eaa1bdba_2 p c fact other
example : check_dda2eaa1bdba_2 "广西壮族自治区" "百色市" (fun _ => .yes) .no = .included := by decide
example : check_dda2eaa1bdba_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dda2eaa1bdba_2 "广西壮族自治区" "百色市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《百色市澄碧河水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68486c282aa0
原文
第八条　水库管理机构负责水库的日常管理工作，履行下列职责：
（一）宣传贯彻水库水质保护有关法律法规；
（二）参与水库水质保护范围内建设项目的审核工作；
（三）对其管理范围内的水库进行日常巡查管理；
（四）负责清理库床淤积物，打捞和处置垃圾、废旧板材、水浮莲、树枝、杂草等漂浮物；
（五）负责水库渔业资源增殖工作；
（六）协调有关部门、县级人民政府依法保护水质。
分项义务 · 「水库管理机构负责水库的日常管理工作，履行下列职责：」
-/
def check_1f6e60c8bd0c_8 := review .obligation 6
theorem rule_1f6e60c8bd0c_8 (xs : List Item) :
    check_1f6e60c8bd0c_8 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_1f6e60c8bd0c_8 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_1f6e60c8bd0c_8 (List.replicate 6 .yes) = .clear := by decide
example : check_1f6e60c8bd0c_8 (List.replicate 6 .unknown) = .pending := by decide
example : check_1f6e60c8bd0c_8 (List.replicate 5 .no) = .wrongCount := by decide

/- 《百色市芒果产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce76d0941ad
原文
第二条　本条例适用于本市行政区域内芒果种植管理、流通与加工、标准化建设、品牌建设与保护、产业扶持与服务等活动。
地域和事项 · 「本条例适用于本市行政区域内芒果种植管理、流通与加工、标准化建设、品牌建设与保护、产业扶持与服务等活动。」
-/
def domain_ce0ed6dd129c_2 : Domain := ⟨"广西壮族自治区", "百色市", "芒果种植管理、流通与加工、标准化建设、品牌建设与保护、产业扶持与服务等活动", false⟩
def check_ce0ed6dd129c_2 := route domain_ce0ed6dd129c_2
theorem rule_ce0ed6dd129c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ce0ed6dd129c_2 p c fact other = .included ↔ territory domain_ce0ed6dd129c_2 p c ∧
    fact domain_ce0ed6dd129c_2.subject = .yes ∧ (domain_ce0ed6dd129c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ce0ed6dd129c_2 p c fact other
example : check_ce0ed6dd129c_2 "广西壮族自治区" "百色市" (fun _ => .yes) .no = .included := by decide
example : check_ce0ed6dd129c_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ce0ed6dd129c_2 "广西壮族自治区" "百色市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《百色市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32bba1631779
原文
第二条　本市行政区域内非物质文化遗产的保护、传承、利用等工作，适用本条例。
地域和事项 · 「本市行政区域内非物质文化遗产的保护、传承、利用等工作，适用本条例。」
-/
def domain_7c6bd195432b_2 : Domain := ⟨"广西壮族自治区", "百色市", "非物质文化遗产的保护、传承、利用等工作", false⟩
def check_7c6bd195432b_2 := route domain_7c6bd195432b_2
theorem rule_7c6bd195432b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7c6bd195432b_2 p c fact other = .included ↔ territory domain_7c6bd195432b_2 p c ∧
    fact domain_7c6bd195432b_2.subject = .yes ∧ (domain_7c6bd195432b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7c6bd195432b_2 p c fact other
example : check_7c6bd195432b_2 "广西壮族自治区" "百色市" (fun _ => .yes) .no = .included := by decide
example : check_7c6bd195432b_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7c6bd195432b_2 "广西壮族自治区" "百色市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
