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

/- 《滁州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fa8c5956fbe
原文
第二条　本条例适用于本市行政区域内乡村旅游活动以及乡村旅游的规划开发、引导扶持、发展保障、监督管理等活动。
地域和事项 · 「本条例适用于本市行政区域内乡村旅游活动以及乡村旅游的规划开发、引导扶持、发展保障、监督管理等活动。」
-/
def domain_6aea984817b4_2 : Domain := ⟨"安徽省", "滁州市", "乡村旅游活动以及乡村旅游的规划开发、引导扶持、发展保障、监督管理等活动", false⟩
def check_6aea984817b4_2 := route domain_6aea984817b4_2
theorem rule_6aea984817b4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6aea984817b4_2 p c fact other = .included ↔ territory domain_6aea984817b4_2 p c ∧
    fact domain_6aea984817b4_2.subject = .yes ∧ (domain_6aea984817b4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6aea984817b4_2 p c fact other
example : check_6aea984817b4_2 "安徽省" "滁州市" (fun _ => .yes) .no = .included := by decide
example : check_6aea984817b4_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6aea984817b4_2 "安徽省" "滁州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《滁州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842
原文
第二条　本条例适用于本市行政区域内的优化营商环境工作。
地域和事项 · 「本条例适用于本市行政区域内的优化营商环境工作。」
-/
def domain_3a4a2cfe2c46_2 : Domain := ⟨"安徽省", "滁州市", "的优化营商环境工作", false⟩
def check_3a4a2cfe2c46_2 := route domain_3a4a2cfe2c46_2
theorem rule_3a4a2cfe2c46_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3a4a2cfe2c46_2 p c fact other = .included ↔ territory domain_3a4a2cfe2c46_2 p c ∧
    fact domain_3a4a2cfe2c46_2.subject = .yes ∧ (domain_3a4a2cfe2c46_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3a4a2cfe2c46_2 p c fact other
example : check_3a4a2cfe2c46_2 "安徽省" "滁州市" (fun _ => .yes) .no = .included := by decide
example : check_3a4a2cfe2c46_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3a4a2cfe2c46_2 "安徽省" "滁州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《滁州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019081b6508934ff
原文
第二条　本条例适用于本市行政区域内的住宅小区物业管理活动及其监督管理。
地域和事项 · 「本条例适用于本市行政区域内的住宅小区物业管理活动及其监督管理。」
-/
def domain_a25b383dc692_2 : Domain := ⟨"安徽省", "滁州市", "的住宅小区物业管理活动及其监督管理", false⟩
def check_a25b383dc692_2 := route domain_a25b383dc692_2
theorem rule_a25b383dc692_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a25b383dc692_2 p c fact other = .included ↔ territory domain_a25b383dc692_2 p c ∧
    fact domain_a25b383dc692_2.subject = .yes ∧ (domain_a25b383dc692_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a25b383dc692_2 p c fact other
example : check_a25b383dc692_2 "安徽省" "滁州市" (fun _ => .yes) .no = .included := by decide
example : check_a25b383dc692_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a25b383dc692_2 "安徽省" "滁州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《滁州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019081b6508934ff
原文
第五条　市、县（市、区）人民政府物业管理行政主管部门负责本行政区域内住宅小区物业管理活动的监督管理，履行下列职责：
（一）拟定、制定和宣传物业管理相关政策措施；
（二）依照职权制定、完善物业服务质量标准和技术规范；
（三）指导街道办事处、乡镇人民政府开展物业管理相关工作；
（四）指导、监督和管理物业管理招投标活动；
（五）监督、管理建筑物及其附属设施的维修资金（以下简称专项维修资金）；
（六）指导、监督物业行业协会开展行业自律和服务工作；
（七）建立物业管理诚信档案制度；
（八）法律、法规规定的其他职责。
市人民政府物业管理行政主管部门除履行前款规定的职责外，还负责推动建立物业管理服务信息系统。
县（市、区）人民政府物业管理行政主管部门除履行第一款规定的职责外，还负责临时管理规约、物业承接查验材料、前期物业服务合同、业主大会会议的决定等材料备案；对物业服务企业进行考核；采集、记录物业服务企业信用信息；组织业主委员会委员、居（村）民委员会相关人员等开展培训。
分项义务 · 「市、县（市、区）人民政府物业管理行政主管部门负责本行政区域内住宅小区物业管理活动的监督管理，履行下列职责：」
-/
def check_a25b383dc692_5 := review .obligation 8
theorem rule_a25b383dc692_5 (xs : List Item) :
    check_a25b383dc692_5 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_a25b383dc692_5 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_a25b383dc692_5 (List.replicate 8 .yes) = .clear := by decide
example : check_a25b383dc692_5 (List.replicate 8 .unknown) = .pending := by decide
example : check_a25b383dc692_5 (List.replicate 7 .no) = .wrongCount := by decide

/- 《滁州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019081b6508934ff
原文
第十六条　业主委员会成员不得有下列行为：
（一）挪用、侵占业主共有财产；
（二）利用职务上的便利索取、非法收受建设单位、物业服务人或者其他利害关系人提供的利益或者要求物业服务人减免物业费等相关费用；
（三）泄露业主个人信息或者将业主个人信息用于与物业管理无关的活动；
（四）伪造或者指使他人伪造业主的选票、表决票、书面委托书或者业主签名，冒充业主或者指使他人冒充业主进行电子投票；
（五）不妥善保管、伪造、变造、隐匿、故意销毁会计资料或者不按照规定提供、移交会计资料；
（六）不按照规定刻制、使用、移交业主大会或者业主委员会印章；
（七）损害业主合法利益或者不正当履行职责的其他行为。
业主委员会委员有前款规定行为之一的，业主委员会可以提请业主大会终止其委员资格。
分项禁止 · 「业主委员会成员不得有下列行为：」
-/
def check_a25b383dc692_16 := review .prohibition 7
theorem rule_a25b383dc692_16 (xs : List Item) :
    check_a25b383dc692_16 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_a25b383dc692_16 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_a25b383dc692_16 (List.replicate 7 .no) = .clear := by decide
example : check_a25b383dc692_16 (List.replicate 7 .unknown) = .pending := by decide
example : check_a25b383dc692_16 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《滁州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019081b6508934ff
原文
第二十二条　物业服务人不得有下列行为：
（一）违反物业服务合同约定，降低物业服务标准或减少服务项目，擅自扩大收费范围、提高收费标准或者捆绑收费；
（二）强制业主、物业使用人通过指纹、人脸识别等生物信息方式进出物业管理区域、使用共用设施设备；
（三）未经业主大会同意处分业主共有的财产；
（四）采取中断、限时限量供电、供水、供热、供燃气，改换门禁、设置道闸限制业主及其车辆进出小区、限制使用电梯等方式催交物业费；
（五）损坏、擅自停用公共安全防护设施设备；
（六）泄露在物业服务中获取的业主、物业使用人个人信息；
（七）干扰业主大会成立、业主大会会议召开和业主委员会选举；
（八）擅自撤离物业管理区域，停止物业服务或者物业服务合同到期后，拒绝办理交接，阻挠、干扰、妨碍新选聘的物业服务人进行服务；
（九）将应当提供的全部物业服务转委托给第三方，或者将全部物业服务支解后分别转委托给第三方；
（十）侵犯业主合法权益的其他行为。
有前款规定情形之一的，业主可以向市、县（市、区）物业管理行政主管部门或者街道办事处、乡镇人民政府投诉。市、县（市、区）物业管理行政主管部门或者街道办事处、乡镇人民政府应当进行核查，依法作出处理并告知业主。
分项禁止 · 「物业服务人不得有下列行为：」
-/
def check_a25b383dc692_22 := review .prohibition 10
theorem rule_a25b383dc692_22 (xs : List Item) :
    check_a25b383dc692_22 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_a25b383dc692_22 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_a25b383dc692_22 (List.replicate 10 .no) = .clear := by decide
example : check_a25b383dc692_22 (List.replicate 10 .unknown) = .pending := by decide
example : check_a25b383dc692_22 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《滁州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019081b6508934ff
原文
第三十三条　物业管理区域内禁止下列行为：
（一）擅自变动房屋建筑主体和构造柱、承重墙等承重结构；
（二）违法搭建、改建建筑物、构筑物，违法挖掘房屋地下空间，未经批准改变房屋外观；
（三）将没有防水要求的房间、阳台改为卫生间、厨房；
（四）擅自将住宅改变为经营性用房或者擅自改变建筑物、构筑物及其附属设施用途；
（五）损坏或者停用消防设施和器材，占用、堵塞、封闭消防车通道、疏散通道、安全出口，或有其他妨碍消防车通行及安全疏散行为的；
（六）擅自设置电动汽车、电动自行车充电装置，违反用电安全要求在住宅内充电或者私拉电线和插座为电动汽车及电动自行车充电；
（七）电动自行车进入载人电梯以及在建筑物公共门厅、楼梯间、疏散通道、安全出口、消防车通道及两侧影响通行的区域、人员密集场所的室内区域停放电动自行车、为电动自行车充电；
（八）侵占、损坏物业的共有部分、共用设施设备、公共绿化及其附属设施；
（九）不按照规定停放机动车、非机动车，或者占用公共区域长期停放车辆；
（十）随意弃置垃圾、排放污水，从建筑物、构筑物中抛掷物品，涂写、刻画或者违反规定悬挂、张贴宣传品；
（十一）非法储存易燃、易爆、剧毒或者放射性物质等危险物品；
（十二）违反规定饲养、遗弃动物，污染住宅小区环境的；
（十三）不遵守应急管理规定，妨碍社区和物业服务人开展相关工作；
（十四）法律、法规规定的其他禁止行为。
违反前款规定的，物业服务人、业主委员会或者物业管理委员会应当制止；制止无效的，应当及时报告有关行政主管部门、街道办事处或者乡镇人民政府。有关行政主管部门、街道办事处或者乡镇人民政府接到报告后，应当依法处理。
分项禁止 · 「物业管理区域内禁止下列行为：」
-/
def check_a25b383dc692_33 := review .prohibition 14
theorem rule_a25b383dc692_33 (xs : List Item) :
    check_a25b383dc692_33 xs = .prohibited ↔ xs.length = 14 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 14 xs
example : check_a25b383dc692_33 (.yes :: List.replicate 13 .unknown) = .prohibited := by decide
example : check_a25b383dc692_33 (List.replicate 14 .no) = .clear := by decide
example : check_a25b383dc692_33 (List.replicate 14 .unknown) = .pending := by decide
example : check_a25b383dc692_33 (List.replicate 13 .yes) = .wrongCount := by decide

/- 《滁州市促进光伏产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0ffb0768a7
原文
第二条　本条例适用于本市行政区域内光伏产业体系建设、创新发展、推广应用、服务保障等活动。
地域和事项 · 「本条例适用于本市行政区域内光伏产业体系建设、创新发展、推广应用、服务保障等活动。」
-/
def domain_b70f48f99b83_2 : Domain := ⟨"安徽省", "滁州市", "光伏产业体系建设、创新发展、推广应用、服务保障等活动", false⟩
def check_b70f48f99b83_2 := route domain_b70f48f99b83_2
theorem rule_b70f48f99b83_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b70f48f99b83_2 p c fact other = .included ↔ territory domain_b70f48f99b83_2 p c ∧
    fact domain_b70f48f99b83_2.subject = .yes ∧ (domain_b70f48f99b83_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b70f48f99b83_2 p c fact other
example : check_b70f48f99b83_2 "安徽省" "滁州市" (fun _ => .yes) .no = .included := by decide
example : check_b70f48f99b83_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b70f48f99b83_2 "安徽省" "滁州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《滁州市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752275c352a6f
原文
第二条　本条例适用于本市行政区域内养老服务及其监督管理工作。
本条例所称养老服务，是指以家庭成员承担赡养、扶养义务为基础，由政府、社会为老年人提供的生活照料、文体活动、医疗护理、健康管理、精神慰藉、心理咨询、法律服务、紧急救援等服务。
地域和事项 · 「本条例适用于本市行政区域内养老服务及其监督管理工作。」
-/
def domain_0b0baaf00115_2 : Domain := ⟨"安徽省", "滁州市", "养老服务及其监督管理工作", false⟩
def check_0b0baaf00115_2 := route domain_0b0baaf00115_2
theorem rule_0b0baaf00115_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0b0baaf00115_2 p c fact other = .included ↔ territory domain_0b0baaf00115_2 p c ∧
    fact domain_0b0baaf00115_2.subject = .yes ∧ (domain_0b0baaf00115_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0b0baaf00115_2 p c fact other
example : check_0b0baaf00115_2 "安徽省" "滁州市" (fun _ => .yes) .no = .included := by decide
example : check_0b0baaf00115_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0b0baaf00115_2 "安徽省" "滁州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《滁州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb00ddba4eda
原文
第二条　本条例适用于本市行政区域内城市和县人民政府所在地的镇绿化的规划、建设、保护和管理。
地域和事项 · 「本条例适用于本市行政区域内城市和县人民政府所在地的镇绿化的规划、建设、保护和管理。」
-/
def domain_49cd2bc0ffd3_2 : Domain := ⟨"安徽省", "滁州市", "城市和县人民政府所在地的镇绿化的规划、建设、保护和管理", false⟩
def check_49cd2bc0ffd3_2 := route domain_49cd2bc0ffd3_2
theorem rule_49cd2bc0ffd3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_49cd2bc0ffd3_2 p c fact other = .included ↔ territory domain_49cd2bc0ffd3_2 p c ∧
    fact domain_49cd2bc0ffd3_2.subject = .yes ∧ (domain_49cd2bc0ffd3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_49cd2bc0ffd3_2 p c fact other
example : check_49cd2bc0ffd3_2 "安徽省" "滁州市" (fun _ => .yes) .no = .included := by decide
example : check_49cd2bc0ffd3_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_49cd2bc0ffd3_2 "安徽省" "滁州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《滁州市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eaf7552a81
原文
第十四条　在饮用水水源二级保护区内除禁止本条例第十三条规定的行为外，还禁止下列行为：
（一）新建、改建、扩建排放污染物的建设项目；
（二）堆放工业废渣、垃圾、粪便、渣土和其他废弃物，设置化工原料、危险化学品、矿物油类及有毒有害矿产品的堆放场所；
（三）设置畜禽养殖场、养殖小区、网箱养殖、屠宰场，从事经营性畜禽养殖；
（四）未按规定采取保护措施从事旅游、餐饮等；
（五）采石（砂），经营性取土。
已建成的排放污染物的建设项目，由市、县、区人民政府根据管理权限责令限期拆除或者关闭。
分项禁止 · 「在饮用水水源二级保护区内除禁止本条例第十三条规定的行为外，还禁止下列行为：」
-/
def check_ce9b5e1b2b82_14 := review .prohibition 5
theorem rule_ce9b5e1b2b82_14 (xs : List Item) :
    check_ce9b5e1b2b82_14 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_ce9b5e1b2b82_14 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_ce9b5e1b2b82_14 (List.replicate 5 .no) = .clear := by decide
example : check_ce9b5e1b2b82_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_ce9b5e1b2b82_14 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《滁州市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eaf7552a81
原文
第十五条　在饮用水水源一级保护区内除禁止本条例第十三条、第十四条规定的行为外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）从事畜禽等动物养殖；
（三）施用化肥、农药及新增农业种植和经济林；
（四）洗刷车辆和其他物品；
（五）筑坝拦汊、填占水库；
（六）游泳、垂钓、旅游、水上训练、露营、野炊等其他可能污染饮用水水源的活动。
水政监察、渔政监察、水文水质监测等公务船舶一律使用电动船舶，禁止其他与保护水源无关的机动船舶进入水体。
已建成的与供水设施和保护水源无关的建设项目，由市、县、区人民政府按照管理权限责令限期拆除或者关闭。
保护区内的居民由县、区人民政府逐步组织搬迁。
分项禁止 · 「在饮用水水源一级保护区内除禁止本条例第十三条、第十四条规定的行为外，还禁止下列行为：」
-/
def check_ce9b5e1b2b82_15 := review .prohibition 6
theorem rule_ce9b5e1b2b82_15 (xs : List Item) :
    check_ce9b5e1b2b82_15 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_ce9b5e1b2b82_15 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_ce9b5e1b2b82_15 (List.replicate 6 .no) = .clear := by decide
example : check_ce9b5e1b2b82_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_ce9b5e1b2b82_15 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《滁州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e316ae3c4590
原文
第二条　本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。」
-/
def domain_ad7f44e6dc70_2 : Domain := ⟨"安徽省", "滁州市", "扬尘污染防治及其监督管理活动", false⟩
def check_ad7f44e6dc70_2 := route domain_ad7f44e6dc70_2
theorem rule_ad7f44e6dc70_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ad7f44e6dc70_2 p c fact other = .included ↔ territory domain_ad7f44e6dc70_2 p c ∧
    fact domain_ad7f44e6dc70_2.subject = .yes ∧ (domain_ad7f44e6dc70_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ad7f44e6dc70_2 p c fact other
example : check_ad7f44e6dc70_2 "安徽省" "滁州市" (fun _ => .yes) .no = .included := by decide
example : check_ad7f44e6dc70_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ad7f44e6dc70_2 "安徽省" "滁州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《滁州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb1e1dc21a32
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作。
本条例所称的文明行为，是指遵守宪法和法律、法规规定，符合新时代公民道德要求，体现社会主义核心价值观，维护公序良俗，引领社会风尚，推动社会文明进步的行为。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作。」
-/
def domain_1b32cbeff3d9_2 : Domain := ⟨"安徽省", "滁州市", "的文明行为促进工作", false⟩
def check_1b32cbeff3d9_2 := route domain_1b32cbeff3d9_2
theorem rule_1b32cbeff3d9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1b32cbeff3d9_2 p c fact other = .included ↔ territory domain_1b32cbeff3d9_2 p c ∧
    fact domain_1b32cbeff3d9_2.subject = .yes ∧ (domain_1b32cbeff3d9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1b32cbeff3d9_2 p c fact other
example : check_1b32cbeff3d9_2 "安徽省" "滁州市" (fun _ => .yes) .no = .included := by decide
example : check_1b32cbeff3d9_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1b32cbeff3d9_2 "安徽省" "滁州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《滁州市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc4955c84473
原文
第二条　本条例适用于本市行政区域内燃放烟花爆竹及其相关管理活动。
地域和事项 · 「本条例适用于本市行政区域内燃放烟花爆竹及其相关管理活动。」
-/
def domain_6d8230d008d2_2 : Domain := ⟨"安徽省", "滁州市", "燃放烟花爆竹及其相关管理活动", false⟩
def check_6d8230d008d2_2 := route domain_6d8230d008d2_2
theorem rule_6d8230d008d2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6d8230d008d2_2 p c fact other = .included ↔ territory domain_6d8230d008d2_2 p c ∧
    fact domain_6d8230d008d2_2.subject = .yes ∧ (domain_6d8230d008d2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6d8230d008d2_2 p c fact other
example : check_6d8230d008d2_2 "安徽省" "滁州市" (fun _ => .yes) .no = .included := by decide
example : check_6d8230d008d2_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6d8230d008d2_2 "安徽省" "滁州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《滁州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f435060b2
原文
第二条　本条例适用于本市行政区域内非物质文化遗产的传承、传播、利用和发展等保护活动以及相关管理工作。
地域和事项 · 「本条例适用于本市行政区域内非物质文化遗产的传承、传播、利用和发展等保护活动以及相关管理工作。」
-/
def domain_a13211c19c37_2 : Domain := ⟨"安徽省", "滁州市", "非物质文化遗产的传承、传播、利用和发展等保护活动以及相关管理工作", false⟩
def check_a13211c19c37_2 := route domain_a13211c19c37_2
theorem rule_a13211c19c37_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a13211c19c37_2 p c fact other = .included ↔ territory domain_a13211c19c37_2 p c ∧
    fact domain_a13211c19c37_2.subject = .yes ∧ (domain_a13211c19c37_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a13211c19c37_2 p c fact other
example : check_a13211c19c37_2 "安徽省" "滁州市" (fun _ => .yes) .no = .included := by decide
example : check_a13211c19c37_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a13211c19c37_2 "安徽省" "滁州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《滁州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a169b8f58f4
原文
第十三条　餐厨垃圾产生者应当遵守下列规定：
（一）将餐厨垃圾交付符合条件的单位收运，并按规定投放；
（二）保持餐厨垃圾收集容器密闭、整洁，及时清理周边环境；
（三）法律、法规规定的其他要求。
分项义务 · 「餐厨垃圾产生者应当遵守下列规定：」
-/
def check_c34574dd3030_13 := review .obligation 3
theorem rule_c34574dd3030_13 (xs : List Item) :
    check_c34574dd3030_13 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_c34574dd3030_13 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_c34574dd3030_13 (List.replicate 3 .yes) = .clear := by decide
example : check_c34574dd3030_13 (List.replicate 3 .unknown) = .pending := by decide
example : check_c34574dd3030_13 (List.replicate 2 .no) = .wrongCount := by decide

/- 《滁州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a169b8f58f4
原文
第十四条　餐厨垃圾收运单位应当遵守下列规定：
（一）按规定时间频次收集餐厨垃圾并运输至规定的地点，交由符合条件的单位处置；
（二）提供餐厨垃圾收集容器，收运后对容器清空复位、清洗消毒，保持周边环境整洁；
（三）使用符合规定的运输车辆，保持装载容器完好、密闭、整洁，并喷涂标识标志；
（四）发现交付的餐厨垃圾种类、数量、产生时间等出现异常情况，及时将相关数据报送市、县（市、区）人民政府城市管理部门和生态环境部门；
（五）不得在收运过程中丢弃、遗撒垃圾，不得滴漏垃圾污水；
（六）不得擅自停业、歇业；
（七）法律、法规规定的其他要求。
分项义务 · 「餐厨垃圾收运单位应当遵守下列规定：」
-/
def check_c34574dd3030_14 := review .obligation 7
theorem rule_c34574dd3030_14 (xs : List Item) :
    check_c34574dd3030_14 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_c34574dd3030_14 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_c34574dd3030_14 (List.replicate 7 .yes) = .clear := by decide
example : check_c34574dd3030_14 (List.replicate 7 .unknown) = .pending := by decide
example : check_c34574dd3030_14 (List.replicate 6 .no) = .wrongCount := by decide

/- 《滁州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a169b8f58f4
原文
第十五条　餐厨垃圾处置单位应当遵守下列规定：
（一）配备餐厨垃圾处置设施、设备和计量系统，并保证其正常运行和使用；
（二）按照国家有关规定和技术标准，对餐厨垃圾采用资源化利用和无害化方式处理；
（三）保持餐厨垃圾处置场地和周边环境整洁；
（四）按照规定处理餐厨垃圾处置过程中产生的污水、废气、废渣、粉尘等，并实时监测，防止二次污染；
（五）定期对餐厨垃圾处理设施的性能和环保指标进行检测，及时向市、县（市、区）人民政府城市管理部门和生态环境部门报告检测结果；
（六）不得擅自停业、歇业；
（七）法律、法规规定的其他要求。
分项义务 · 「餐厨垃圾处置单位应当遵守下列规定：」
-/
def check_c34574dd3030_15 := review .obligation 7
theorem rule_c34574dd3030_15 (xs : List Item) :
    check_c34574dd3030_15 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_c34574dd3030_15 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_c34574dd3030_15 (List.replicate 7 .yes) = .clear := by decide
example : check_c34574dd3030_15 (List.replicate 7 .unknown) = .pending := by decide
example : check_c34574dd3030_15 (List.replicate 6 .no) = .wrongCount := by decide

/- 《滁州市高标准农田建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4552fa917ddc
原文
第二条　本条例适用于本市行政区域内高标准农田的规划建设、保护利用和监督管理等活动。
本条例所称高标准农田，是指田块平整、集中连片、设施完善、节水高效、农电配套、宜机作业、土壤肥沃、生态友好、抗灾能力强，与现代农业生产和经营方式相适应的旱涝保收、稳产高产的耕地。
地域和事项 · 「本条例适用于本市行政区域内高标准农田的规划建设、保护利用和监督管理等活动。」
-/
def domain_3e5cfa2a25a7_2 : Domain := ⟨"安徽省", "滁州市", "高标准农田的规划建设、保护利用和监督管理等活动", false⟩
def check_3e5cfa2a25a7_2 := route domain_3e5cfa2a25a7_2
theorem rule_3e5cfa2a25a7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3e5cfa2a25a7_2 p c fact other = .included ↔ territory domain_3e5cfa2a25a7_2 p c ∧
    fact domain_3e5cfa2a25a7_2.subject = .yes ∧ (domain_3e5cfa2a25a7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3e5cfa2a25a7_2 p c fact other
example : check_3e5cfa2a25a7_2 "安徽省" "滁州市" (fun _ => .yes) .no = .included := by decide
example : check_3e5cfa2a25a7_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3e5cfa2a25a7_2 "安徽省" "滁州市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
