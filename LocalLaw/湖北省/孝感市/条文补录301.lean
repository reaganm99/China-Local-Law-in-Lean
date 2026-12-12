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

/- 《孝感市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681
原文
第二条　本市行政区域内的住宅小区物业管理及其监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内的住宅小区物业管理及其监督管理活动，适用本条例。」
-/
def domain_da7643d3e17b_2 : Domain := ⟨"湖北省", "孝感市", "的住宅小区物业管理及其监督管理活动", false⟩
def check_da7643d3e17b_2 := route domain_da7643d3e17b_2
theorem rule_da7643d3e17b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_da7643d3e17b_2 p c fact other = .included ↔ territory domain_da7643d3e17b_2 p c ∧
    fact domain_da7643d3e17b_2.subject = .yes ∧ (domain_da7643d3e17b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_da7643d3e17b_2 p c fact other
example : check_da7643d3e17b_2 "湖北省" "孝感市" (fun _ => .yes) .no = .included := by decide
example : check_da7643d3e17b_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_da7643d3e17b_2 "湖北省" "孝感市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《孝感市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681
原文
第三十六条　住宅小区内禁止下列行为：
（一）擅自将住宅改变为经营性用房或者以其他形式擅自改变物业规划用途；
（二）擅自改变房屋外观或者违法搭建建筑物、构筑物；
（三）损坏或者擅自改变房屋承重结构、主体结构，下挖建筑物内底层地面；
（四）将没有防水功能的房间或者阳台改为卫生间、厨房，或者将卫生间改在下层住户的客厅、厨房、卧室、书房的上方；
（五）损坏或者擅自占用、改建物业共用部位，损坏或者擅自占用、迁移共用设施设备；
（六）擅自占用、挖掘公共道路、场地，损毁树木、绿地；
（七）违反规定停放车辆、摆摊设点、占道经营；
（八）违反规定种植植物或者饲养犬只、家禽家畜等动物；
（九）随意弃置垃圾、排放污水，高空抛物或者露天焚烧杂物，制造超过规定标准的噪声、振动、光源等；
（十）违反规定出租房屋；
（十一）堆放易燃、易爆、剧毒或者放射性物质，排放有毒、有害物质；
（十二）占用、堵塞、封闭疏散通道、安全出口、消防通道；
（十三）法律、法规和管理规约禁止的其他行为。
发生前款所列行为，物业服务企业或者业主委员会应当予以劝阻、制止；劝阻、制止无效的，应当及时报告有关行政主管部门，有关行政主管部门应当及时调查核实并依法处理。
分项禁止 · 「住宅小区内禁止下列行为：」
-/
def check_da7643d3e17b_36 := review .prohibition 13
theorem rule_da7643d3e17b_36 (xs : List Item) :
    check_da7643d3e17b_36 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_da7643d3e17b_36 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_da7643d3e17b_36 (List.replicate 13 .no) = .clear := by decide
example : check_da7643d3e17b_36 (List.replicate 13 .unknown) = .pending := by decide
example : check_da7643d3e17b_36 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《孝感市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71e9cbbc04d6
原文
第二十四条　停车场经营者提供停车服务，应当遵守下列规定：
（一）在出入口设置公示牌，明示停车场（停车路段）名称、开放时间、车位数量、收费标准和监督电话；
（二）配建停车引导设施、进出车辆号牌识别系统；
（三）制定并落实车辆停放、设施维护、环境卫生、安全防范等管理制度；
（四）工作人员佩戴明显标志，负责引导车辆有序进出和停放；
（五）按规范标准建设停车场标志、标线及交通安全设施，并保持正常使用；
（六）做好场内安全防范工作，发生火险、盗抢及场内交通事故等情况时，应当采取紧急措施并及时向有关部门报告；
（七）按照规定收取停车费用，出具合法的收费票据；
（八）定期清点场内车辆，发现状况异常的车辆，应当及时向公安机关报告；
（九）法律、法规的其他规定。
分项义务 · 「停车场经营者提供停车服务，应当遵守下列规定：」
-/
def check_eda5b6702c72_24 := review .obligation 9
theorem rule_eda5b6702c72_24 (xs : List Item) :
    check_eda5b6702c72_24 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_eda5b6702c72_24 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_eda5b6702c72_24 (List.replicate 9 .yes) = .clear := by decide
example : check_eda5b6702c72_24 (List.replicate 9 .unknown) = .pending := by decide
example : check_eda5b6702c72_24 (List.replicate 8 .no) = .wrongCount := by decide

/- 《孝感市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71e9cbbc04d6
原文
第二十五条　机动车驾驶人停放车辆，应当遵守下列规定：
（一）遵守停车管理制度，服从工作人员指挥，按照停车泊位标示有序停放车辆；
（二）正确使用停车设施、设备；
（三）在收费停车场停放车辆的，按照规定支付停车费用；
（四）非残障人士驾驶或者乘坐的机动车不得占用无障碍停车泊位；
（五）车辆不得装载易燃、易爆、有毒、有害等危险物品；
（六）不得在时段性道路停车泊位超时停放；
（七）除法定节假日外，不得持续占用免费道路停车泊位超过四十八小时；
（八）法律、法规的其他规定。
分项义务 · 「机动车驾驶人停放车辆，应当遵守下列规定：」
-/
def check_eda5b6702c72_25 := review .obligation 8
theorem rule_eda5b6702c72_25 (xs : List Item) :
    check_eda5b6702c72_25 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_eda5b6702c72_25 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_eda5b6702c72_25 (List.replicate 8 .yes) = .clear := by decide
example : check_eda5b6702c72_25 (List.replicate 8 .unknown) = .pending := by decide
example : check_eda5b6702c72_25 (List.replicate 7 .no) = .wrongCount := by decide

/- 《孝感市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a216a585445d59
原文
第二条　本条例适用于本市行政区域内农村公路的养护管理。
本条例所称农村公路，包括县道、乡道和村道。
地域和事项 · 「本条例适用于本市行政区域内农村公路的养护管理。」
-/
def domain_755d4a1cd18f_2 : Domain := ⟨"湖北省", "孝感市", "农村公路的养护管理", false⟩
def check_755d4a1cd18f_2 := route domain_755d4a1cd18f_2
theorem rule_755d4a1cd18f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_755d4a1cd18f_2 p c fact other = .included ↔ territory domain_755d4a1cd18f_2 p c ∧
    fact domain_755d4a1cd18f_2.subject = .yes ∧ (domain_755d4a1cd18f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_755d4a1cd18f_2 p c fact other
example : check_755d4a1cd18f_2 "湖北省" "孝感市" (fun _ => .yes) .no = .included := by decide
example : check_755d4a1cd18f_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_755d4a1cd18f_2 "湖北省" "孝感市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文
第二条　本市行政区域内城乡规划的制定、实施、修改、监督检查以及在规划区内进行建设活动，适用本条例。
本条例所称城乡规划，包括城镇体系规划、城市规划、镇（乡）规划和村庄规划。城镇体系规划分为市域城镇体系规划和县（市）域城镇体系规划。城市规划、镇（乡）规划分为总体规划和详细规划。详细规划分为控制性详细规划和修建性详细规划。
本条例所称规划区，是指城市、镇（乡）、村庄的建成区以及因城乡建设和发展需要实行规划控制的区域。规划区的具体范围在有关城乡规划中划定。
地域和事项 · 「本市行政区域内城乡规划的制定、实施、修改、监督检查以及在规划区内进行建设活动，适用本条例。」
-/
def domain_1e8de67a4b4a_2 : Domain := ⟨"湖北省", "孝感市", "城乡规划的制定、实施、修改、监督检查以及在规划区内进行建设活动", false⟩
def check_1e8de67a4b4a_2 := route domain_1e8de67a4b4a_2
theorem rule_1e8de67a4b4a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1e8de67a4b4a_2 p c fact other = .included ↔ territory domain_1e8de67a4b4a_2 p c ∧
    fact domain_1e8de67a4b4a_2.subject = .yes ∧ (domain_1e8de67a4b4a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1e8de67a4b4a_2 p c fact other
example : check_1e8de67a4b4a_2 "湖北省" "孝感市" (fun _ => .yes) .no = .included := by decide
example : check_1e8de67a4b4a_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1e8de67a4b4a_2 "湖北省" "孝感市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文
第二十一条　修改城镇体系规划、城市总体规划、镇（乡）总体规划的，组织编制机关应当履行下列程序：
（一）组织对修改的必要性和可行性进行论证；
（二）在本地的主要媒体上公示或者采用其他方式征求公众意见，必要时应当组织听证；
（三）经本级人民代表大会常务委员会或者镇（乡）人民代表大会审议；
（四）依法提出修改建议并附论证、公示等相关材料，报原审批机关审查同意。
修改涉及强制性内容的，应当报送专题报告，经原审批机关同意后，方可编制修改方案。
分项义务 · 「修改城镇体系规划、城市总体规划、镇（乡）总体规划的，组织编制机关应当履行下列程序：」
-/
def check_1e8de67a4b4a_21 := review .obligation 4
theorem rule_1e8de67a4b4a_21 (xs : List Item) :
    check_1e8de67a4b4a_21 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_1e8de67a4b4a_21 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_1e8de67a4b4a_21 (List.replicate 4 .yes) = .clear := by decide
example : check_1e8de67a4b4a_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_1e8de67a4b4a_21 (List.replicate 3 .no) = .wrongCount := by decide

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文
第二十二条　修改控制性详细规划的，组织编制机关应当履行下列程序：
（一）组织对修改的必要性和可行性进行论证；
（二）在本地的主要媒体上公示或者采取其他形式征求规划地段内利害关系人的意见，必要时应当组织听证；
（三）提出修改建议，并向原审批机关报送专题报告，经原审批机关同意后，方可编制修改方案；
（四）修改后应当依照法定程序审查报批，报批材料中应当附规划地段内利害关系人意见及处理结果。
修改涉及总体规划的强制性内容的，应当先修改总体规划。
分项义务 · 「修改控制性详细规划的，组织编制机关应当履行下列程序：」
-/
def check_1e8de67a4b4a_22 := review .obligation 4
theorem rule_1e8de67a4b4a_22 (xs : List Item) :
    check_1e8de67a4b4a_22 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_1e8de67a4b4a_22 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_1e8de67a4b4a_22 (List.replicate 4 .yes) = .clear := by decide
example : check_1e8de67a4b4a_22 (List.replicate 4 .unknown) = .pending := by decide
example : check_1e8de67a4b4a_22 (List.replicate 3 .no) = .wrongCount := by decide

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文
第二十三条　经依法审定的修建性详细规划、建设工程设计方案不得随意修改。有下列情形之一的，方可依照法定权限和程序进行修改：
（一）因控制性详细规划修改，致使无法按照修建性详细规划、建设工程设计方案进行建设的；
（二）因文物保护、地质灾害和其他涉及公共利益等原因，致使无法按照修建性详细规划、建设工程设计方案进行建设的；
（三）建设单位或者个人提出申请修改，经论证认为合理，且符合控制性详细规划的；
（四）其他经评估确需修改的。
依照前款规定确需修改的，城乡规划主管部门应当将修建性详细规划、建设工程设计方案的修改原因、修改内容依法予以公示，并听取利害关系人的意见，必要时应当组织听证。
列举情形之一 · 「有下列情形之一的，方可依照法定权限和程序进行修改：」
-/
def check_1e8de67a4b4a_23 := review .alternative 4
theorem rule_1e8de67a4b4a_23 (xs : List Item) :
    check_1e8de67a4b4a_23 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_1e8de67a4b4a_23 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_1e8de67a4b4a_23 (List.replicate 4 .no) = .clear := by decide
example : check_1e8de67a4b4a_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_1e8de67a4b4a_23 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文
第二十五条　申请办理选址意见书，应当提交下列材料：
（一）建设项目选址申请书；
（二）批准类项目的建议书批复文件或者核准类项目的申请报告；
（三）拟选位置的现状地形图；
（四）法律、法规规定的其他相关材料。
重大项目及对区域环境影响较大的项目还应当根据需要提供生态环境影响评价等材料。
分项义务 · 「申请办理选址意见书，应当提交下列材料：」
-/
def check_1e8de67a4b4a_25 := review .obligation 4
theorem rule_1e8de67a4b4a_25 (xs : List Item) :
    check_1e8de67a4b4a_25 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_1e8de67a4b4a_25 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_1e8de67a4b4a_25 (List.replicate 4 .yes) = .clear := by decide
example : check_1e8de67a4b4a_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_1e8de67a4b4a_25 (List.replicate 3 .no) = .wrongCount := by decide

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文
第三十二条　在城市、镇（乡）规划区内进行工程建设前，建设单位或者个人应当向城乡规划主管部门申请办理建设工程规划许可证。
申请办理建设工程规划许可证，应当提交下列材料：
（一）建设工程规划许可申请书；
（二）建设项目批准、核准或者备案文件；
（三）土地使用权属相关证明文件；
（四）修建性详细规划或者建设工程设计方案；
（五）法律、法规规定的其他相关材料。
大型项目或者重要地块的建设项目应当提交两个以上不同设计单位的规划设计方案。
分项义务 · 「申请办理建设工程规划许可证，应当提交下列材料：」
-/
def check_1e8de67a4b4a_32 := review .obligation 5
theorem rule_1e8de67a4b4a_32 (xs : List Item) :
    check_1e8de67a4b4a_32 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_1e8de67a4b4a_32 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_1e8de67a4b4a_32 (List.replicate 5 .yes) = .clear := by decide
example : check_1e8de67a4b4a_32 (List.replicate 5 .unknown) = .pending := by decide
example : check_1e8de67a4b4a_32 (List.replicate 4 .no) = .wrongCount := by decide

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文
第三十七条　绿化施工和养护作业应当符合下列要求：
（一）行道树应当定期修剪、养护，不影响路灯、交通信号灯和道路指示牌等设施的使用，不妨碍道路交通和电线、建筑等安全；
（二）绿地内出现缺株、枯死树木、杂草的，应当及时进行清理、补植；
（三）绿化施工和养护作业产生的垃圾、渣土、枯枝、落叶应当及时清理，不得就地堆放、焚烧。
分项义务 · 「绿化施工和养护作业应当符合下列要求：」
-/
def check_43dd72750018_37 := review .obligation 3
theorem rule_43dd72750018_37 (xs : List Item) :
    check_43dd72750018_37 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_43dd72750018_37 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_43dd72750018_37 (List.replicate 3 .yes) = .clear := by decide
example : check_43dd72750018_37 (List.replicate 3 .unknown) = .pending := by decide
example : check_43dd72750018_37 (List.replicate 2 .no) = .wrongCount := by decide

/- 《孝感市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae28738675b7
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作及其相关活动。
本条例所称文明行为，是指遵守宪法和法律、法规，体现社会主义核心价值观，符合新时代公民道德要求，推动社会文明进步的行为。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作及其相关活动。」
-/
def domain_f8042fac423a_2 : Domain := ⟨"湖北省", "孝感市", "的文明行为促进工作及其相关活动", false⟩
def check_f8042fac423a_2 := route domain_f8042fac423a_2
theorem rule_f8042fac423a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f8042fac423a_2 p c fact other = .included ↔ territory domain_f8042fac423a_2 p c ∧
    fact domain_f8042fac423a_2.subject = .yes ∧ (domain_f8042fac423a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f8042fac423a_2 p c fact other
example : check_f8042fac423a_2 "湖北省" "孝感市" (fun _ => .yes) .no = .included := by decide
example : check_f8042fac423a_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f8042fac423a_2 "湖北省" "孝感市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《孝感市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae28738675b7
原文
第四条　市、县（市、区）精神文明建设指导委员会负责统筹推进本行政区域内的文明行为促进工作。
市、县（市、区）精神文明建设指导委员会办事机构负责文明行为促进日常工作，履行下列职责：
（一）制定文明行为促进工作规划和年度计划；
（二）指导协调、检查考核文明行为促进工作；
（三）组织开展文明行为先进人物的举荐、评选和宣传活动；
（四）受理与文明行为促进工作有关的建议、投诉；
（五）有关文明行为促进工作的其他职责。
分项义务 · 「市、县（市、区）精神文明建设指导委员会办事机构负责文明行为促进日常工作，履行下列职责：」
-/
def check_f8042fac423a_4 := review .obligation 5
theorem rule_f8042fac423a_4 (xs : List Item) :
    check_f8042fac423a_4 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_f8042fac423a_4 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_f8042fac423a_4 (List.replicate 5 .yes) = .clear := by decide
example : check_f8042fac423a_4 (List.replicate 5 .unknown) = .pending := by decide
example : check_f8042fac423a_4 (List.replicate 4 .no) = .wrongCount := by decide

/- 《孝感市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb19320145069
原文
第二条　本条例适用于本市行政区域内海绵城市的规划建设、运行维护及其监督管理活动。
本条例所称海绵城市，是指通过加强城市规划建设管理，保护和利用城市自然山体、河湖、湿地等生态空间，发挥建筑、道路、绿地、水系等对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式。
地域和事项 · 「本条例适用于本市行政区域内海绵城市的规划建设、运行维护及其监督管理活动。」
-/
def domain_f565945dc484_2 : Domain := ⟨"湖北省", "孝感市", "海绵城市的规划建设、运行维护及其监督管理活动", false⟩
def check_f565945dc484_2 := route domain_f565945dc484_2
theorem rule_f565945dc484_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f565945dc484_2 p c fact other = .included ↔ territory domain_f565945dc484_2 p c ∧
    fact domain_f565945dc484_2.subject = .yes ∧ (domain_f565945dc484_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f565945dc484_2 p c fact other
example : check_f565945dc484_2 "湖北省" "孝感市" (fun _ => .yes) .no = .included := by decide
example : check_f565945dc484_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f565945dc484_2 "湖北省" "孝感市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《孝感市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d037022c75d8e
原文
第二条　本市行政区域内电动自行车的生产、销售、登记、通行、停放、充电及相关管理活动，适用本条例。
本条例所称电动自行车，是指以车载蓄电池作为辅助能源，具有脚踏骑行能力，能实现电助动或者电驱动功能的两轮自行车。
地域和事项 · 「本市行政区域内电动自行车的生产、销售、登记、通行、停放、充电及相关管理活动，适用本条例。」
-/
def domain_7637e0731276_2 : Domain := ⟨"湖北省", "孝感市", "电动自行车的生产、销售、登记、通行、停放、充电及相关管理活动", false⟩
def check_7637e0731276_2 := route domain_7637e0731276_2
theorem rule_7637e0731276_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7637e0731276_2 p c fact other = .included ↔ territory domain_7637e0731276_2 p c ∧
    fact domain_7637e0731276_2.subject = .yes ∧ (domain_7637e0731276_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7637e0731276_2 p c fact other
example : check_7637e0731276_2 "湖北省" "孝感市" (fun _ => .yes) .no = .included := by decide
example : check_7637e0731276_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7637e0731276_2 "湖北省" "孝感市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《孝感市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d037022c75d8e
原文
第九条　任何单位和个人不得实施下列行为：
（一）拼装电动自行车；
（二）改装电动自行车的电动机和蓄电池等动力装置，或者维修更换不符合强制性国家标准的电动机和蓄电池；
（三）拆除或者改变电动自行车的限速装置，使最高时速超过强制性国家标准；
（四）在电动自行车上加装车篷、车厢、遮阳伞、座位等改变外形结构影响行驶安全的装置。
禁止驾驶具有前款所列情形之一的电动自行车上道路行驶。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_7637e0731276_9 := review .prohibition 4
theorem rule_7637e0731276_9 (xs : List Item) :
    check_7637e0731276_9 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_7637e0731276_9 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_7637e0731276_9 (List.replicate 4 .no) = .clear := by decide
example : check_7637e0731276_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_7637e0731276_9 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《孝感市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d037022c75d8e
原文
第十九条　驾驶电动自行车上道路行驶，应当遵守下列规定：
（一）按照规定佩戴安全头盔；
（二）按照交通信号灯、交通标志、交通标线或者交通警察指挥通行；
（三）在非机动车道内行驶，没有非机动车道的靠车行道右侧行驶；
（四）不得驶入高速公路、城市快速路或者其他封闭的机动车专用道；
（五）不得醉酒驾驶；
（六）不得扶身并行、互相追逐或者曲折竞驶； 
（七）不得手动操作通讯工具、电子设备或者牵引动物；
（八）法律、法规关于非机动车道路通行的其他规定。
分项义务 · 「驾驶电动自行车上道路行驶，应当遵守下列规定：」
-/
def check_7637e0731276_19 := review .obligation 8
theorem rule_7637e0731276_19 (xs : List Item) :
    check_7637e0731276_19 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_7637e0731276_19 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_7637e0731276_19 (List.replicate 8 .yes) = .clear := by decide
example : check_7637e0731276_19 (List.replicate 8 .unknown) = .pending := by decide
example : check_7637e0731276_19 (List.replicate 7 .no) = .wrongCount := by decide

/- 《孝感市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0329eb79026b9
原文
第二条　本条例适用于本市行政区域内饮用水水源保护及其监督管理活动。
本条例所称饮用水水源，是指用于或者规划用于城乡集中式供水的河流、湖泊、水库、水井等地表水水源和地下水水源。
地域和事项 · 「本条例适用于本市行政区域内饮用水水源保护及其监督管理活动。」
-/
def domain_0e4efea901d2_2 : Domain := ⟨"湖北省", "孝感市", "饮用水水源保护及其监督管理活动", false⟩
def check_0e4efea901d2_2 := route domain_0e4efea901d2_2
theorem rule_0e4efea901d2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0e4efea901d2_2 p c fact other = .included ↔ territory domain_0e4efea901d2_2 p c ∧
    fact domain_0e4efea901d2_2.subject = .yes ∧ (domain_0e4efea901d2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0e4efea901d2_2 p c fact other
example : check_0e4efea901d2_2 "湖北省" "孝感市" (fun _ => .yes) .no = .included := by decide
example : check_0e4efea901d2_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0e4efea901d2_2 "湖北省" "孝感市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《孝感市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0329eb79026b9
原文
第十七条　在饮用水水源准保护区内，禁止下列行为：
（一）新建、扩建对水体污染严重的建设项目，改建增加排污量的建设项目；
（二）向水体排放、倾倒工业固体废物、生活垃圾和其他污染物；
（三）在水体清洗装贮过油类、有毒有害物品的车辆、容器；
（四）使用剧毒、高毒、高残留农药；
（五）使用炸鱼、毒鱼、电鱼等方法捕杀鱼类；
（六）从事围栏围网（网箱）养殖和投肥（粪）养殖等污染饮用水水体的活动；
（七）破坏水土保持林、水源涵养林以及与保护水源相关的其他植被；
（八）法律、法规规定的其他禁止行为。
已建成的对水体污染严重的建设项目，由市、县（市、区）人民政府责令拆除或者关闭。
分项禁止 · 「在饮用水水源准保护区内，禁止下列行为：」
-/
def check_0e4efea901d2_17 := review .prohibition 8
theorem rule_0e4efea901d2_17 (xs : List Item) :
    check_0e4efea901d2_17 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_0e4efea901d2_17 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_0e4efea901d2_17 (List.replicate 8 .no) = .clear := by decide
example : check_0e4efea901d2_17 (List.replicate 8 .unknown) = .pending := by decide
example : check_0e4efea901d2_17 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《孝感市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0329eb79026b9
原文
第十九条　在饮用水水源一级保护区内，除本条例第十七条、第十八条禁止的行为外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）停靠与保护水源无关的船舶；
（三）从事种植、放养畜禽活动；
（四）从事旅游、游泳、垂钓或者其他可能污染饮用水水体的活动；
（五）法律、法规规定的其他禁止行为。
已建成的与供水设施和保护水源无关的建设项目，由市、县（市、区）人民政府责令拆除或者关闭。
分项禁止 · 「在饮用水水源一级保护区内，除本条例第十七条、第十八条禁止的行为外，还禁止下列行为：」
-/
def check_0e4efea901d2_19 := review .prohibition 5
theorem rule_0e4efea901d2_19 (xs : List Item) :
    check_0e4efea901d2_19 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_0e4efea901d2_19 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_0e4efea901d2_19 (List.replicate 5 .no) = .clear := by decide
example : check_0e4efea901d2_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_0e4efea901d2_19 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《孝感市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0329eb79026b9
原文
第二十条　在地下水饮用水水源保护区内，从事生产经营活动，应当遵守下列规定：
（一）禁止通过暗管、渗井、渗坑、灌注、裂隙、溶洞、篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启应急排放通道、不正常运行污染防治设施等逃避监管的方式排放污染物；
（二）禁止利用透水层孔隙、裂隙、溶洞和废弃矿坑储存油类、放射性物质、有毒有害化学物品、农药等；
（三）人工回灌补给地下水的水质、农田灌溉的水质应当符合国家规定的标准；
（四）禁止铺设输送污水、油类、有毒有害物品的管道；
（五）从事地下施工或者地下勘探、采矿等活动，应当采取防止地下水体污染的措施；
（六）法律、法规其他有关规定。
分项义务 · 「在地下水饮用水水源保护区内，从事生产经营活动，应当遵守下列规定：」
-/
def check_0e4efea901d2_20 := review .obligation 6
theorem rule_0e4efea901d2_20 (xs : List Item) :
    check_0e4efea901d2_20 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_0e4efea901d2_20 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_0e4efea901d2_20 (List.replicate 6 .yes) = .clear := by decide
example : check_0e4efea901d2_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_0e4efea901d2_20 (List.replicate 5 .no) = .wrongCount := by decide

end LocalLaw.Supplement
