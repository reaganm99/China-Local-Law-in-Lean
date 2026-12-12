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

/- 《贺州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a
原文
第二十七条　在公共停车场停放车辆，应当遵守下列规定：
（一）遵守停车场管理制度，服从管理人员指挥，有序停放车辆；
（二）按照规定支付停车费用；
（三）爱护停车场设施、设备；
（四）车内不得装载易燃、易爆、有毒、有害等危险物品或者其他违禁物品；
（五）法律、法规规定的其他义务。
分项义务 · 「在公共停车场停放车辆，应当遵守下列规定：」
-/
def check_ba7e7447f6be_27 := review .obligation 5
theorem rule_ba7e7447f6be_27 (xs : List Item) :
    check_ba7e7447f6be_27 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ba7e7447f6be_27 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ba7e7447f6be_27 (List.replicate 5 .yes) = .clear := by decide
example : check_ba7e7447f6be_27 (List.replicate 5 .unknown) = .pending := by decide
example : check_ba7e7447f6be_27 (List.replicate 4 .no) = .wrongCount := by decide

/- 《贺州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a
原文
第三十三条　施划道路停车泊位应当符合下列要求：
（一）不影响道路交通安全、有序和畅通；
（二）符合区域道路车辆停放总量控制要求；
（三）与区域内车辆通行条件和道路承载能力相适应；
（四）集约利用道路资源，提高道路临时停车泊位周转率。
分项义务 · 「施划道路停车泊位应当符合下列要求：」
-/
def check_ba7e7447f6be_33 := review .obligation 4
theorem rule_ba7e7447f6be_33 (xs : List Item) :
    check_ba7e7447f6be_33 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_ba7e7447f6be_33 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_ba7e7447f6be_33 (List.replicate 4 .yes) = .clear := by decide
example : check_ba7e7447f6be_33 (List.replicate 4 .unknown) = .pending := by decide
example : check_ba7e7447f6be_33 (List.replicate 3 .no) = .wrongCount := by decide

/- 《贺州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a
原文
第四十三条　非机动车道路临时停放点由市城市管理执法部门会同公安机关交通管理部门施划，施划非机动车道路临时停放点应当符合下列要求：
（一）不影响道路交通安全、有序和畅通；
（二）不占用疏散通道、消防通道、无障碍设施通道和城市绿地；
（三）标志和标线清晰醒目、规范。
分项义务 · 「非机动车道路临时停放点由市城市管理执法部门会同公安机关交通管理部门施划，施划非机动车道路临时停放点应当符合下列要求：」
-/
def check_ba7e7447f6be_43 := review .obligation 3
theorem rule_ba7e7447f6be_43 (xs : List Item) :
    check_ba7e7447f6be_43 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_ba7e7447f6be_43 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_ba7e7447f6be_43 (List.replicate 3 .yes) = .clear := by decide
example : check_ba7e7447f6be_43 (List.replicate 3 .unknown) = .pending := by decide
example : check_ba7e7447f6be_43 (List.replicate 2 .no) = .wrongCount := by decide

/- 《贺州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d20a144b3e
原文
第二条　本市行政区域内农贸市场的规划、建设、经营、监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内农贸市场的规划、建设、经营、监督管理活动，适用本条例。」
-/
def domain_70c63090629f_2 : Domain := ⟨"广西壮族自治区", "贺州市", "农贸市场的规划、建设、经营、监督管理活动", false⟩
def check_70c63090629f_2 := route domain_70c63090629f_2
theorem rule_70c63090629f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_70c63090629f_2 p c fact other = .included ↔ territory domain_70c63090629f_2 p c ∧
    fact domain_70c63090629f_2.subject = .yes ∧ (domain_70c63090629f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_70c63090629f_2 p c fact other
example : check_70c63090629f_2 "广西壮族自治区" "贺州市" (fun _ => .yes) .no = .included := by decide
example : check_70c63090629f_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_70c63090629f_2 "广西壮族自治区" "贺州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贺州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f531af52b6b8e
原文
第二十条　在历史文化街区核心保护范围内，不得进行新建、扩建活动。新建、扩建必要的基础设施和公共服务设施除外。
在历史文化街区核心保护范围内的建设活动除遵守有关法律法规外，还应当符合下列规定：
（一）新建、扩建的基础设施和公共服务设施项目，不得改变历史文化街区的空间格局和沿街建筑的立面和色彩；
（二）对道路、供水、排水、消防、供电、通讯等基础设施进行改建的，应当保持或者恢复传统格局和空间环境。
分项义务 · 「在历史文化街区核心保护范围内的建设活动除遵守有关法律法规外，还应当符合下列规定：」
-/
def check_cea88217bc4f_20 := review .obligation 2
theorem rule_cea88217bc4f_20 (xs : List Item) :
    check_cea88217bc4f_20 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_cea88217bc4f_20 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_cea88217bc4f_20 (List.replicate 2 .yes) = .clear := by decide
example : check_cea88217bc4f_20 (List.replicate 2 .unknown) = .pending := by decide
example : check_cea88217bc4f_20 (List.replicate 1 .no) = .wrongCount := by decide

/- 《贺州市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbdaabbe00ddd
原文
第十二条　申请养犬登记应当提供下列材料：
（一）个人或者单位的身份证明；
（二）养犬场所相关证明；
（三）有效的犬只狂犬病免疫证明；
（四）犬只近期照片。
分项义务 · 「申请养犬登记应当提供下列材料：」
-/
def check_70207eab974d_12 := review .obligation 4
theorem rule_70207eab974d_12 (xs : List Item) :
    check_70207eab974d_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_70207eab974d_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_70207eab974d_12 (List.replicate 4 .yes) = .clear := by decide
example : check_70207eab974d_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_70207eab974d_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《贺州市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbdaabbe00ddd
原文
第十六条　养犬人应当遵守下列规定：
（一）在本户居所或者单位内饲养，不得放任犬只自行出户；
（二）不得在住宅小区楼顶、楼道、地下车库、绿地等公共区域饲养犬只；
（三）不得干扰他人正常生活，犬只吠叫应当及时有效制止；
（四）不得放任或者驱使犬只恐吓、伤害他人；
（五）不得虐待、遗弃犬只；
（六）对死亡犬只按照动物防疫相关规定进行无害化处理，不得随意丢弃；
（七）法律、法规的其他规定。
分项义务 · 「养犬人应当遵守下列规定：」
-/
def check_70207eab974d_16 := review .obligation 7
theorem rule_70207eab974d_16 (xs : List Item) :
    check_70207eab974d_16 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_70207eab974d_16 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_70207eab974d_16 (List.replicate 7 .yes) = .clear := by decide
example : check_70207eab974d_16 (List.replicate 7 .unknown) = .pending := by decide
example : check_70207eab974d_16 (List.replicate 6 .no) = .wrongCount := by decide

/- 《贺州市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbdaabbe00ddd
原文
第十七条　携带犬只出户应当遵守下列规定：
（一）为犬只佩戴犬只标识牌；
（二）由完全民事行为能力人使用长度不超过1.5米的犬绳（链）牵领；
（三）主动避让他人，防止犬只攻击行为；
（四）在公共楼道、电梯等狭窄空间或者人员密集场所采取收紧犬绳（链）并为犬只佩戴嘴套或者将犬只装入犬笼（袋）等安全措施；
（五）乘坐出租汽车的，应当征得驾驶人、同乘人员同意；
（六）及时清理犬只排泄物；
（七）法律、法规的其他规定。
分项义务 · 「携带犬只出户应当遵守下列规定：」
-/
def check_70207eab974d_17 := review .obligation 7
theorem rule_70207eab974d_17 (xs : List Item) :
    check_70207eab974d_17 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_70207eab974d_17 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_70207eab974d_17 (List.replicate 7 .yes) = .clear := by decide
example : check_70207eab974d_17 (List.replicate 7 .unknown) = .pending := by decide
example : check_70207eab974d_17 (List.replicate 6 .no) = .wrongCount := by decide

/- 《贺州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000
原文
第二十五条　有下列情形之一的，地下管线工程建设单位不得挖掘道路敷设地下管线：
（一）按照地下管线年度建设计划，地下管线工程应当与道路工程同步建设的；
（二）道路建设单位已经预建沟槽、预埋管道，且能满足规划、建设需求的；
（三）新建、改建、扩建城市道路交付使用后未满五年，大修的城市道路竣工后未满三年的；
（四）已建设综合管廊且管线应当入廊的。
因特殊情况确需开挖城市道路的，应当报市人民政府批准并向社会公布。
列举情形之一 · 「有下列情形之一的，地下管线工程建设单位不得挖掘道路敷设地下管线：」
-/
def check_aff1c7d77bbf_25 := review .alternative 4
theorem rule_aff1c7d77bbf_25 (xs : List Item) :
    check_aff1c7d77bbf_25 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_aff1c7d77bbf_25 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_aff1c7d77bbf_25 (List.replicate 4 .no) = .clear := by decide
example : check_aff1c7d77bbf_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_aff1c7d77bbf_25 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《贺州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000
原文
第二十六条　地下管线工程建设单位应当履行下列职责：
（一）向地下管线工程设计、施工单位提供真实、准确、完整的地下管线现状资料；
（二）通知相关管线单位做好施工现场地下管线设施的监护工作；
（三）根据国家有关标准、规范设置地下管线标识、定位、警示、辅助探测等装置；
（四）与既有管线单位签订保护协议，制定并落实既有地下管线保护措施；
（五）法律、法规规定的其他职责。
分项义务 · 「地下管线工程建设单位应当履行下列职责：」
-/
def check_aff1c7d77bbf_26 := review .obligation 5
theorem rule_aff1c7d77bbf_26 (xs : List Item) :
    check_aff1c7d77bbf_26 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_aff1c7d77bbf_26 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_aff1c7d77bbf_26 (List.replicate 5 .yes) = .clear := by decide
example : check_aff1c7d77bbf_26 (List.replicate 5 .unknown) = .pending := by decide
example : check_aff1c7d77bbf_26 (List.replicate 4 .no) = .wrongCount := by decide

/- 《贺州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000
原文
第二十七条　地下管线工程施工单位应当履行下列职责：
（一）核实既有地下管线现状资料，按照经审查通过的施工图设计文件、工期以及有关技术规范和操作规程进行施工；
（二）发现不明地下管线或者现状资料与实际情况不符的，应当立即停止施工并报告地下管线工程建设单位；
（三）损坏既有地下管线的，应当立即停止施工，采取应急保护措施，及时通知有关单位抢修，并报告地下管线工程建设单位；
（四）施工可能对其他管线或者市政、绿化、人防工程、文物及其他建筑物、构筑物等造成影响的，应当事先确定保护措施；
（五）法律、法规规定的其他职责。
分项义务 · 「地下管线工程施工单位应当履行下列职责：」
-/
def check_aff1c7d77bbf_27 := review .obligation 5
theorem rule_aff1c7d77bbf_27 (xs : List Item) :
    check_aff1c7d77bbf_27 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_aff1c7d77bbf_27 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_aff1c7d77bbf_27 (List.replicate 5 .yes) = .clear := by decide
example : check_aff1c7d77bbf_27 (List.replicate 5 .unknown) = .pending := by decide
example : check_aff1c7d77bbf_27 (List.replicate 4 .no) = .wrongCount := by decide

/- 《贺州市碳酸钙产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684063e22a5b
原文
第二条　本条例适用于本市行政区域内促进碳酸钙产业发展的相关活动。
本条例所称碳酸钙产业，是指大理石、石灰石、白云石、方解石等碳酸盐岩矿石的开采和以碳酸盐岩矿石为原料的上中下游产品研发、生产加工、应用等产业。
地域和事项 · 「本条例适用于本市行政区域内促进碳酸钙产业发展的相关活动。」
-/
def domain_611785c54e3e_2 : Domain := ⟨"广西壮族自治区", "贺州市", "促进碳酸钙产业发展的相关活动", false⟩
def check_611785c54e3e_2 := route domain_611785c54e3e_2
theorem rule_611785c54e3e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_611785c54e3e_2 p c fact other = .included ↔ territory domain_611785c54e3e_2 p c ∧
    fact domain_611785c54e3e_2.subject = .yes ∧ (domain_611785c54e3e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_611785c54e3e_2 p c fact other
example : check_611785c54e3e_2 "广西壮族自治区" "贺州市" (fun _ => .yes) .no = .included := by decide
example : check_611785c54e3e_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_611785c54e3e_2 "广西壮族自治区" "贺州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贺州市秸秆露天禁烧和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c56cd0621006d
原文
第二条　本市行政区域内秸秆露天禁烧、综合利用及其监督管理，适用本条例。
本条例所称秸秆，是指水稻、玉米、豆类、薯类、甘蔗等农作物在采收后的剩余物。
本条例所称农业生产经营组织，是指农村集体经济组织、农民专业合作经济组织、农业企业和其他从事农业生产经营的组织。
地域和事项 · 「本市行政区域内秸秆露天禁烧、综合利用及其监督管理，适用本条例。」
-/
def domain_40c11a770837_2 : Domain := ⟨"广西壮族自治区", "贺州市", "秸秆露天禁烧、综合利用及其监督管理", false⟩
def check_40c11a770837_2 := route domain_40c11a770837_2
theorem rule_40c11a770837_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_40c11a770837_2 p c fact other = .included ↔ territory domain_40c11a770837_2 p c ∧
    fact domain_40c11a770837_2.subject = .yes ∧ (domain_40c11a770837_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_40c11a770837_2 p c fact other
example : check_40c11a770837_2 "广西壮族自治区" "贺州市" (fun _ => .yes) .no = .included := by decide
example : check_40c11a770837_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_40c11a770837_2 "广西壮族自治区" "贺州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贺州市销售燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd1cd15d0362
原文
第二条　本市行政区域内烟花爆竹的销售、燃放以及相关监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内烟花爆竹的销售、燃放以及相关监督管理活动，适用本条例。」
-/
def domain_e6f6df3e5137_2 : Domain := ⟨"广西壮族自治区", "贺州市", "烟花爆竹的销售、燃放以及相关监督管理活动", false⟩
def check_e6f6df3e5137_2 := route domain_e6f6df3e5137_2
theorem rule_e6f6df3e5137_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e6f6df3e5137_2 p c fact other = .included ↔ territory domain_e6f6df3e5137_2 p c ∧
    fact domain_e6f6df3e5137_2.subject = .yes ∧ (domain_e6f6df3e5137_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e6f6df3e5137_2 p c fact other
example : check_e6f6df3e5137_2 "广西壮族自治区" "贺州市" (fun _ => .yes) .no = .included := by decide
example : check_e6f6df3e5137_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e6f6df3e5137_2 "广西壮族自治区" "贺州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贺州市黄姚古镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a6402e24ac5
原文
第五条　市人民政府领导古镇保护和管理工作。市人民政府设置的黄姚古镇保护管理机构（以下简称古镇管理机构）具体负责古镇的规划、保护、管理和利用等工作。古镇管理机构主要履行下列职责：
（一）宣传、贯彻有关法律法规和政策；
（二）参与编制古镇保护详细规划，制定具体管理措施，组织实施古镇保护规划；
（三）组织古镇基础设施和公共设施建设；
（四）负责保护区内公共场所使用、公共安全事项的监督管理；
（五）筹集保护经费，严格按照规定开支；
（六）依法受委托实施行政处罚；
（七）其他有关保护和管理工作。
市、县人民政府有关职能部门应当按照各自职责，做好古镇的保护和管理工作。
黄姚镇人民政府应当根据职责，做好古镇保护的有关工作。
分项义务 · 「古镇管理机构主要履行下列职责：」
-/
def check_ce885d2d1320_5 := review .obligation 7
theorem rule_ce885d2d1320_5 (xs : List Item) :
    check_ce885d2d1320_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_ce885d2d1320_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_ce885d2d1320_5 (List.replicate 7 .yes) = .clear := by decide
example : check_ce885d2d1320_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_ce885d2d1320_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《贺州市黄姚古镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a6402e24ac5
原文
第二十二条　核心保护区内市容和建筑外观应当符合下列规定：
（一）现有地上管线逐步改为地下管线；
（二）建筑物顶部、阳台、平台外走廊及窗外不得堆放、吊挂有碍古镇风貌的物品；
（三）不得在建筑物临街面超出建筑物墙体设置安全网或者吊挂物品；
（四）不得擅自设置遮雨（阳）棚（伞）；
（五）不得擅自在街道、巷道进行露天餐饮、商品摆卖等占道经营活动。
分项义务 · 「核心保护区内市容和建筑外观应当符合下列规定：」
-/
def check_ce885d2d1320_22 := review .obligation 5
theorem rule_ce885d2d1320_22 (xs : List Item) :
    check_ce885d2d1320_22 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ce885d2d1320_22 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ce885d2d1320_22 (List.replicate 5 .yes) = .clear := by decide
example : check_ce885d2d1320_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_ce885d2d1320_22 (List.replicate 4 .no) = .wrongCount := by decide

/- 《贺州市龟石水库饮用水水源保护规定》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bfed45be7b9f
原文
第九条　在龟石水库饮用水水源保护区和准保护区内，除相关法律、法规规定的禁止行为以外，还禁止下列行为：
（一）在一级保护区内捕捞；
（二）在一级保护区内驶入、停靠与水质监测和保护、防汛、抢险救灾或者水利工程管理无关的船舶；
（三）在二级保护区、准保护区内使用灯光诱捕、拖网等捕捞方法破坏渔业资源；
（四）在水库消落区驶入车辆、烧烤、野炊、露营。
前款所称水库消落区，是指龟石水库正常蓄水位线以下，因季节性水位涨落、水库调度运用等导致库区临时性出露的陆地区域。
分项禁止 · 「在龟石水库饮用水水源保护区和准保护区内，除相关法律、法规规定的禁止行为以外，还禁止下列行为：」
-/
def check_9547c38a30c2_9 := review .prohibition 4
theorem rule_9547c38a30c2_9 (xs : List Item) :
    check_9547c38a30c2_9 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_9547c38a30c2_9 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_9547c38a30c2_9 (List.replicate 4 .no) = .clear := by decide
example : check_9547c38a30c2_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_9547c38a30c2_9 (List.replicate 3 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
