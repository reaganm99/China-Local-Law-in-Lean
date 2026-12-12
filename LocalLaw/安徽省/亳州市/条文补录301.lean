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

/- 《亳州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf6685620ff0
原文
第二条　本条例适用于本市行政区域内住宅小区物业管理活动及其监督管理。
本条例所称住宅小区物业管理，是指业主通过选聘物业服务企业，按照物业服务合同约定，对住宅小区内建筑物、构筑物及配套的设施设备和相关场地进行维修、养护和管理，维护环境卫生和相关秩序的活动。
地域和事项 · 「本条例适用于本市行政区域内住宅小区物业管理活动及其监督管理。」
-/
def domain_fc821af5943a_2 : Domain := ⟨"安徽省", "亳州市", "住宅小区物业管理活动及其监督管理", false⟩
def check_fc821af5943a_2 := route domain_fc821af5943a_2
theorem rule_fc821af5943a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fc821af5943a_2 p c fact other = .included ↔ territory domain_fc821af5943a_2 p c ∧
    fact domain_fc821af5943a_2.subject = .yes ∧ (domain_fc821af5943a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fc821af5943a_2 p c fact other
example : check_fc821af5943a_2 "安徽省" "亳州市" (fun _ => .yes) .no = .included := by decide
example : check_fc821af5943a_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fc821af5943a_2 "安徽省" "亳州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《亳州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf6685620ff0
原文
第五条　市、县（区）住房和城乡建设部门是物业管理主管部门，负责本行政区域内住宅小区物业管理活动的监督管理工作，履行下列职责：
（一）制定和宣传物业管理相关政策措施并组织实施，依照职权制定、完善物业服务质量标准和技术规范；
（二）指导街道办事处（乡镇人民政府）依法开展物业管理相关工作；
（三）指导、监督物业管理招投标、物业承接查验活动及物业专项维修资金（以下简称专项维修资金）的管理和使用；
（四）组织开展对居（村）民委员会、业主委员会、物业服务企业相关人员的培训；
（五）负责物业服务质量考核，建立物业服务企业及其从业人员信用管理制度；
（六）指导、监督物业服务行业协会工作；
（七）处理物业服务投诉和纠纷；
（八）法律、法规规定的其他职责。
市物业管理主管部门除履行前款规定的职责外，还负责建立并推广使用全市统一的智慧物业管理公共服务平台。
县（区）物业管理主管部门除履行第一款规定的职责外，还负责临时管理规约、物业承接查验材料、物业服务合同、业主大会会议决定等材料备案。
分项义务 · 「市、县（区）住房和城乡建设部门是物业管理主管部门，负责本行政区域内住宅小区物业管理活动的监督管理工作，履行下列职责：」
-/
def check_fc821af5943a_5 := review .obligation 8
theorem rule_fc821af5943a_5 (xs : List Item) :
    check_fc821af5943a_5 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_fc821af5943a_5 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_fc821af5943a_5 (List.replicate 8 .yes) = .clear := by decide
example : check_fc821af5943a_5 (List.replicate 8 .unknown) = .pending := by decide
example : check_fc821af5943a_5 (List.replicate 7 .no) = .wrongCount := by decide

/- 《亳州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf6685620ff0
原文
第十条　业主委员会是业主大会的执行机构，接受业主大会和业主的监督，履行下列职责：
（一）召集业主大会会议，适时向业主大会报告住宅小区物业管理实施情况、业主委员会履职情况；
（二）拟定物业服务企业选聘、续聘、解聘方案并提请业主大会决定，根据业主大会的决定，代表业主与物业服务企业订立、解除物业服务合同；
（三）拟定公共收益的使用、管理方案，提请业主大会决定，依照业主大会决定组织实施或者监督物业服务企业实施物业共有部分的经营活动及其收益的使用、管理；
（四）及时收集业主、物业使用人的意见和建议，监督和协助物业服务企业履行物业服务合同；
（五）督促业主、物业使用人遵守管理规约；
（六）督促业主按时交纳物业费，组织和监督专项维修资金的筹集和使用；
（七）调解物业服务以及物业使用、维护和管理等方面的纠纷；
（八）法律、法规规定和业主大会赋予的其他职责。
分项义务 · 「业主委员会是业主大会的执行机构，接受业主大会和业主的监督，履行下列职责：」
-/
def check_fc821af5943a_10 := review .obligation 8
theorem rule_fc821af5943a_10 (xs : List Item) :
    check_fc821af5943a_10 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_fc821af5943a_10 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_fc821af5943a_10 (List.replicate 8 .yes) = .clear := by decide
example : check_fc821af5943a_10 (List.replicate 8 .unknown) = .pending := by decide
example : check_fc821af5943a_10 (List.replicate 7 .no) = .wrongCount := by decide

/- 《亳州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf6685620ff0
原文
第十二条　业主大会、业主委员会应当依照法律、法规以及管理规约、业主大会议事规则规定正确履行职责，不得作出与物业管理无关的决定，不得从事与物业管理无关的活动。
业主委员会及其成员不得有下列行为：
（一）阻挠、妨碍业主大会行使职权或者不执行业主大会决定；
（二）违反规定使用业主大会或者业主委员会印章；
（三）违反业主大会议事规则或者未经业主大会授权与物业服务企业签订、变更、解除物业服务合同；
（四）利用职务之便减免物业费、停车费等费用或者煽动业主不支付物业费、停车费等费用；
（五）索取或者违法收受建设单位、物业服务企业、维修保养等单位或者利害关系人提供的财物或者其他利益；
（六）将业主共有财产借给他人或者设定担保等损害业主共有财产；
（七）违反法律法规规定或者侵害业主合法权益的其他行为。
业主委员会成员有第二款规定行为的，业主委员会可以提请业主大会终止其成员资格；业主、利害关系人有权向有关部门举报，有关部门应当依法处理。
分项禁止 · 「业主委员会及其成员不得有下列行为：」
-/
def check_fc821af5943a_12 := review .prohibition 7
theorem rule_fc821af5943a_12 (xs : List Item) :
    check_fc821af5943a_12 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_fc821af5943a_12 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_fc821af5943a_12 (List.replicate 7 .no) = .clear := by decide
example : check_fc821af5943a_12 (List.replicate 7 .unknown) = .pending := by decide
example : check_fc821af5943a_12 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《亳州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf6685620ff0
原文
第二十六条　物业管理区域内禁止下列行为：
（一）擅自改变房屋建筑主体、承重结构和外观；
（二）侵占、损坏物业的共用部位、共用设施设备；
（三）违法搭建建筑物、构筑物，挖掘地下空间；
（四）违反规定将住宅、车位（库）、储藏间等改变为经营性用房；
（五）在建筑物、构筑物上涂写、刻画或者违反规定悬挂、张贴宣传品；
（六）违反规定倾倒垃圾、杂物，侵占和毁坏公共绿化及其附属设施；
（七）在公共门厅、楼梯间、疏散通道、安全出口停放车辆或者为电动车辆充电，违反用电安全要求在住宅内充电或者私拉电线和插座为电动车辆充电；
（八）占用、堵塞、封闭消防车通道、疏散通道、安全出口，圈占、遮挡消火栓，损坏消防设施及器材；
（九）存放易燃、易爆、剧毒物品，排放有毒有害气体和废弃物或者制造超过规定标准的噪音、振动；
（十）违反规定饲养动物；
（十一）擅自摆摊设点、占道经营，违反规定停放车辆；
（十二）从建筑物中抛掷物品；
（十三）法律、法规和管理规约禁止的其他行为。
违反前款规定的，物业服务企业、业主委员会或者物业管理委员会应当采取合理措施制止。制止无效的，应当及时报告街道办事处（乡镇人民政府）或有关行政管理部门。街道办事处（乡镇人民政府）或有关行政管理部门在接到报告后，应当予以制止或者依法处理。
分项禁止 · 「物业管理区域内禁止下列行为：」
-/
def check_fc821af5943a_26 := review .prohibition 13
theorem rule_fc821af5943a_26 (xs : List Item) :
    check_fc821af5943a_26 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_fc821af5943a_26 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_fc821af5943a_26 (List.replicate 13 .no) = .clear := by decide
example : check_fc821af5943a_26 (List.replicate 13 .unknown) = .pending := by decide
example : check_fc821af5943a_26 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《亳州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4a2d452e75
原文
第二条　本条例适用于本市行政区域内住宅电梯的选型配置、安装、改造、修理、使用、维护保养、检验检测、安全评估、应急处置和监督管理活动。
本条例所称住宅电梯，是指居民住宅楼（含商住楼内的住宅）安装使用的公用电梯。
地域和事项 · 「本条例适用于本市行政区域内住宅电梯的选型配置、安装、改造、修理、使用、维护保养、检验检测、安全评估、应急处置和监督管理活动。」
-/
def domain_d66c86b18850_2 : Domain := ⟨"安徽省", "亳州市", "住宅电梯的选型配置、安装、改造、修理、使用、维护保养、检验检测、安全评估、应急处置和监督管理活动", false⟩
def check_d66c86b18850_2 := route domain_d66c86b18850_2
theorem rule_d66c86b18850_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d66c86b18850_2 p c fact other = .included ↔ territory domain_d66c86b18850_2 p c ∧
    fact domain_d66c86b18850_2.subject = .yes ∧ (domain_d66c86b18850_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d66c86b18850_2 p c fact other
example : check_d66c86b18850_2 "安徽省" "亳州市" (fun _ => .yes) .no = .included := by decide
example : check_d66c86b18850_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d66c86b18850_2 "安徽省" "亳州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《亳州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4a2d452e75
原文
第五条　新安装住宅电梯，建设单位应当履行下列职责：
（一）住宅电梯机房、井道、底坑等工程应当符合建筑工程质量要求，机房、井道、底坑不得渗水漏水；
（二）按照国家、省有关电梯选型配置规定和设计单位设计要求，购置与建筑结构、使用需求相适应，满足消防、急救、民用建筑隔声等要求的住宅电梯；
（三）四层以上住宅每单元应当至少设置一台电梯，十二层以上住宅每单元应当至少设置二台电梯，并有一台可容纳医用担架的电梯；
（四）住宅电梯在交付使用前完成电梯机房、井道、轿厢内移动通信网络信号有效覆盖，配置应急电源或者安装断电自动平层装置，电梯机房内配置满足电梯安全运行需要的空气调节装置，电梯轿厢内配置应急照明装置；
（五）安装符合规定的电梯运行监测、视频监控设施，并接入住宅电梯智慧监管平台，视频监控信息内容的使用、管理执行国家有关规定；
（六）法律、法规和安全技术规范规定的其他职责。
住宅电梯安装应当采取减少振动、降低噪声的措施，符合民用建筑隔声设计相关标准要求。
已投入使用的住宅电梯，没有配置空气调节器、应急电源或者断电自动平层、运行监测、视频监控等设施、设备的，在重大修理、改造、更新时，电梯使用单位应当按照本条第一款规定配置。
分项义务 · 「新安装住宅电梯，建设单位应当履行下列职责：」
-/
def check_d66c86b18850_5 := review .obligation 6
theorem rule_d66c86b18850_5 (xs : List Item) :
    check_d66c86b18850_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_d66c86b18850_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_d66c86b18850_5 (List.replicate 6 .yes) = .clear := by decide
example : check_d66c86b18850_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_d66c86b18850_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《亳州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4a2d452e75
原文
第七条　住宅电梯使用单位应当保障电梯处于安全和适宜运行的状态，依法履行下列职责：
（一）依法办理住宅电梯使用登记和按照规定定期提出住宅电梯检验申请、开展电梯自行检测，在电梯轿厢内显著位置张贴安全使用说明、安全注意事项、警示标志、有效的特种设备使用标志、维护保养信息、定期检验标志、应急救援标识等；
（二）按照规定设置住宅电梯安全管理机构或者配备安全管理人员，定期组织人员进行安全教育和技能培训；
（三）建立住宅电梯安全管理制度、安全技术档案，制定事故应急救援专项预案，每半年至少进行一次事故应急演练；
（四）对住宅电梯进行经常性维护保养和定期自行检查，并作出记录；
（五）保持住宅电梯应急救援通道畅通，对住宅电梯紧急报警装置、通话装置、空气调节装置、断电自动平层装置、运行监测和视频监控设施等进行定期校验、检修，并作出记录，确保其正常使用、有效运行；
（六）设立二十四小时应急救援电话并确保实时有效应答，住宅电梯出现故障、发生异常情况或者发生困人故障时，应当立即通知维护保养单位排除故障、实施救援；
（七）住宅电梯临时停用的，及时公示停用原因和相关处理措施，采取必要的安全防护措施；
（八）按照规定安装摩托车、电动自行车、电动摩托车等进入住宅电梯的阻止装置；
（九）住宅电梯轿厢内设置的商业广告播放的声音、亮度要适宜，不得遮挡电梯安全相关信息、影响电梯使用安全；
（十）法律、法规和安全技术规范规定的其他安全职责。
住宅电梯非因维护保养、故障等安全原因，不得限制业主乘用或者擅自停用。
现有在用住宅电梯机房、井道、轿厢内应当实现移动通信网络信号有效覆盖。
分项义务 · 「住宅电梯使用单位应当保障电梯处于安全和适宜运行的状态，依法履行下列职责：」
-/
def check_d66c86b18850_7 := review .obligation 10
theorem rule_d66c86b18850_7 (xs : List Item) :
    check_d66c86b18850_7 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_d66c86b18850_7 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_d66c86b18850_7 (List.replicate 10 .yes) = .clear := by decide
example : check_d66c86b18850_7 (List.replicate 10 .unknown) = .pending := by decide
example : check_d66c86b18850_7 (List.replicate 9 .no) = .wrongCount := by decide

/- 《亳州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4a2d452e75
原文
第八条　住宅电梯乘用人应当遵守电梯安全使用规定，不得有下列行为：
（一）超过额定载重量使用住宅电梯；
（二）采用扒、撬等非正常手段开启住宅电梯层门、轿厢门，长时间阻挡电梯关门；
（三）拆除、损坏住宅电梯各类标志标识、电梯部件及其他附属设施；
（四）使用住宅电梯运载电动自行车、电动摩托车或者其蓄电池、摩托车（轮椅车、小型儿童车除外）；
（五）在住宅电梯轿厢内蹦跳、打闹、吸烟；
（六）其他危及住宅电梯安全运行的行为。
分项禁止 · 「住宅电梯乘用人应当遵守电梯安全使用规定，不得有下列行为：」
-/
def check_d66c86b18850_8 := review .prohibition 6
theorem rule_d66c86b18850_8 (xs : List Item) :
    check_d66c86b18850_8 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_d66c86b18850_8 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_d66c86b18850_8 (List.replicate 6 .no) = .clear := by decide
example : check_d66c86b18850_8 (List.replicate 6 .unknown) = .pending := by decide
example : check_d66c86b18850_8 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《亳州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507619810e4
原文
第二条　本条例适用于本市行政区域内的城市建成区，县级人民政府所在地的镇（街道）建成区以及县级以上人民政府确定实行城市化管理的其他区域。
地域和事项 · 「本条例适用于本市行政区域内的城市建成区，县级人民政府所在地的镇（街道）建成区以及县级以上人民政府确定实行城市化管理的其他区域。」
-/
def domain_ba2e2f132241_2 : Domain := ⟨"安徽省", "亳州市", "的城市建成区，县级人民政府所在地的镇（街道）建成区以及县级以上人民政府确定实行城市化管理的其他区域", false⟩
def check_ba2e2f132241_2 := route domain_ba2e2f132241_2
theorem rule_ba2e2f132241_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ba2e2f132241_2 p c fact other = .included ↔ territory domain_ba2e2f132241_2 p c ∧
    fact domain_ba2e2f132241_2.subject = .yes ∧ (domain_ba2e2f132241_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ba2e2f132241_2 p c fact other
example : check_ba2e2f132241_2 "安徽省" "亳州市" (fun _ => .yes) .no = .included := by decide
example : check_ba2e2f132241_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ba2e2f132241_2 "安徽省" "亳州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《亳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507babc10ec
原文
第二十六条　有下列情形之一的，有关单位或个人可以先行采取扶正、砍伐树木或者临时占用城市绿地等措施消除险情，但是，应当及时报告城市绿化行政主管部门和绿地管理单位：
（一）因不可抗力造成树木倾倒并危及管线、交通设施、建（构）筑物安全；
（二）因抢险救灾、突发事件处置等紧急情况；
（三）法律、法规规定的其他情形。
列举情形之一 · 「有下列情形之一的，有关单位或个人可以先行采取扶正、砍伐树木或者临时占用城市绿地等措施消除险情，但是，应当及时报告城市绿化行政主管部门和绿地管理单位：」
-/
def check_cf94f0279985_26 := review .alternative 3
theorem rule_cf94f0279985_26 (xs : List Item) :
    check_cf94f0279985_26 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_cf94f0279985_26 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_cf94f0279985_26 (List.replicate 3 .no) = .clear := by decide
example : check_cf94f0279985_26 (List.replicate 3 .unknown) = .pending := by decide
example : check_cf94f0279985_26 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《亳州市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560aef4893e8f
原文
第二条　本条例适用于本市行政区域内城市建成区道路交通秩序管理活动。
本条例所称城市道路是指城市建成区供车辆、行人通行的，具备一定技术条件的道路、桥梁及其附属设施，以及虽在单位管辖范围但允许社会机动车通行的地方，包括广场、公共停车场、开放式居住区等用于公众通行的场所。
城市建成区的具体范围由市、县（区）人民政府根据实际建设情况规定。
地域和事项 · 「本条例适用于本市行政区域内城市建成区道路交通秩序管理活动。」
-/
def domain_cec91aac5cfd_2 : Domain := ⟨"安徽省", "亳州市", "城市建成区道路交通秩序管理活动", false⟩
def check_cec91aac5cfd_2 := route domain_cec91aac5cfd_2
theorem rule_cec91aac5cfd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cec91aac5cfd_2 p c fact other = .included ↔ territory domain_cec91aac5cfd_2 p c ∧
    fact domain_cec91aac5cfd_2.subject = .yes ∧ (domain_cec91aac5cfd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cec91aac5cfd_2 p c fact other
example : check_cec91aac5cfd_2 "安徽省" "亳州市" (fun _ => .yes) .no = .included := by decide
example : check_cec91aac5cfd_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cec91aac5cfd_2 "安徽省" "亳州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《亳州市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560aef4893e8f
原文
第十六条　驾驶自行车、电动自行车、残疾人机动轮椅车等非机动车在城市道路上行驶，应当遵守下列规定：
（一）不得在非机动车上加装不符合相关标准的动力装置，影响行驶安全；
（二）不得在非机动车上加装不符合安全技术标准的棚架、遮雨（阳）篷、挡风板等改变外形结构的装置，影响行驶安全；
（三）不得有闯红灯、逆向行驶、醉酒驾驶或者以手持方式使用通讯工具等妨碍安全驾驶的行为；
（四）残疾人机动轮椅车应当由下肢残障的残疾人驾驶，不得另载他人，不得改变车辆用途；
（五）与行人混合通行的道路上应当注意避让行人；
（六）遇行人正在通过人行横道时，停车让行；行经没有交通信号的城市道路，遇行人横过道路时，主动避让；
（七）法律、法规规定的其他通行规定。
分项义务 · 「驾驶自行车、电动自行车、残疾人机动轮椅车等非机动车在城市道路上行驶，应当遵守下列规定：」
-/
def check_cec91aac5cfd_16 := review .obligation 7
theorem rule_cec91aac5cfd_16 (xs : List Item) :
    check_cec91aac5cfd_16 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_cec91aac5cfd_16 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_cec91aac5cfd_16 (List.replicate 7 .yes) = .clear := by decide
example : check_cec91aac5cfd_16 (List.replicate 7 .unknown) = .pending := by decide
example : check_cec91aac5cfd_16 (List.replicate 6 .no) = .wrongCount := by decide

/- 《亳州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932d640f14136c
原文
第二条　本条例适用于本市行政区域内居家养老服务以及相关扶持保障、监督管理等活动。
本条例所称居家养老服务，是指以家庭成员承担赡养、扶养义务为基础，以社区（村）服务为依托，以社会保障制度为支撑，由政府基本公共服务、企业事业单位和社会组织社会化服务、基层群众性自治组织和志愿者公益性互助服务等共同组成，为居家老年人提供的养老服务。
居家养老服务主要包括以下内容：
（一）日间托养、短期照护、助餐、助浴、助洁、助行、助医、代办等生活照料服务；
（二）家庭护理、健康管理、医疗康复等健康护理服务；
（三）探访关爱、生活陪伴、情绪疏导、心理咨询等精神慰藉服务；
（四）文化娱乐、体育健身、教育培训等文化体育服务；
（五）安全防护、紧急救援、消防培训、识骗防诈等安全保障服务；
（六）法律咨询、公证、人民调解、权益保护等法律服务；
（七）国家和省、市确定的其他居家养老服务。
地域和事项 · 「本条例适用于本市行政区域内居家养老服务以及相关扶持保障、监督管理等活动。」
-/
def domain_6008dd937911_2 : Domain := ⟨"安徽省", "亳州市", "居家养老服务以及相关扶持保障、监督管理等活动", false⟩
def check_6008dd937911_2 := route domain_6008dd937911_2
theorem rule_6008dd937911_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6008dd937911_2 p c fact other = .included ↔ territory domain_6008dd937911_2 p c ∧
    fact domain_6008dd937911_2.subject = .yes ∧ (domain_6008dd937911_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6008dd937911_2 p c fact other
example : check_6008dd937911_2 "安徽省" "亳州市" (fun _ => .yes) .no = .included := by decide
example : check_6008dd937911_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6008dd937911_2 "安徽省" "亳州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《亳州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08507f38a2ae3
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作。
本条例所称文明行为，是指遵守宪法和法律、法规，符合社会主义道德要求，体现社会主义核心价值观，维护公序良俗，引领社会风尚，推动社会文明进步的行为。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作。」
-/
def domain_6f4199595f01_2 : Domain := ⟨"安徽省", "亳州市", "的文明行为促进工作", false⟩
def check_6f4199595f01_2 := route domain_6f4199595f01_2
theorem rule_6f4199595f01_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6f4199595f01_2 p c fact other = .included ↔ territory domain_6f4199595f01_2 p c ∧
    fact domain_6f4199595f01_2.subject = .yes ∧ (domain_6f4199595f01_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6f4199595f01_2 p c fact other
example : check_6f4199595f01_2 "安徽省" "亳州市" (fun _ => .yes) .no = .included := by decide
example : check_6f4199595f01_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6f4199595f01_2 "安徽省" "亳州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《亳州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08507f38a2ae3
原文
第九条　在维护公共秩序方面，应当遵守下列行为规范：
（一）言行举止文明，不大声喧哗，不在公共座椅上躺卧；
（二）等候服务依次排队，有序礼让；
（三）在营销宣传、装饰装修、办理喜事丧事、娱乐健身等活动时，合理使用场地、设施、设备，不影响他人工作、学习和生活；
（四）在公共场所和公共交通工具内控制手机、音响及其他电子设备音量；
（五）文明上网，理性表达，拒绝网络暴力，抵制网络谣言和不良信息，不信谣、不传谣；
（六）文明旅游，尊重当地风俗习惯，保护生态环境、文物古迹和风景名胜等旅游资源；
（七）文明就医，尊重医护人员，遵守各项诊疗服务制度，通过合法途径解决医疗纠纷；
（八）其他维护公共秩序的文明行为规范。
分项义务 · 「在维护公共秩序方面，应当遵守下列行为规范：」
-/
def check_6f4199595f01_9 := review .obligation 8
theorem rule_6f4199595f01_9 (xs : List Item) :
    check_6f4199595f01_9 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_6f4199595f01_9 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_6f4199595f01_9 (List.replicate 8 .yes) = .clear := by decide
example : check_6f4199595f01_9 (List.replicate 8 .unknown) = .pending := by decide
example : check_6f4199595f01_9 (List.replicate 7 .no) = .wrongCount := by decide

/- 《亳州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08507f38a2ae3
原文
第十条　在维护交通安全秩序方面，应当遵守下列行为规范：
（一）按照道路交通标志、标线、信号灯指示通行，服从交警指挥；
（二）驾驶车辆自觉礼让行人，低速通过积水路段，规范使用灯光和喇叭，在拥堵缓行路段互相礼让、有序通行，不占应急通道，主动避让执行任务的特种车辆，不以手持方式使用电话，驾乘人员不向车外抛物、吐痰；
（三）驾驶非机动车在非机动车道内行驶，没有非机动车道时靠道路右侧行驶，在道路路口按照交通信号通行，不逆向行驶、乱穿马路、违规载人载物，不违规加装车篷等影响交通安全的设施，按规定佩戴头盔；
（四）行人在人行道内行走，没有人行道的靠路边行走；通过路口按照交通信号灯指示通行，不闯红灯、乱穿马路、翻越隔离设施；
（五）乘坐公共交通工具遵守乘车秩序，不占残疾人、孕妇、老年人座椅，主动为有需要的乘客让座；
（六）规范有序停放车辆，不占用、堵塞疏散通道、安全出口、消防车道和无障碍设施，临时停放车辆不妨碍其他车辆和行人正常通行；
（七）不在车行道内兜售物品、散发广告宣传品；
（八）其他维护交通安全秩序的文明行为规范。
分项义务 · 「在维护交通安全秩序方面，应当遵守下列行为规范：」
-/
def check_6f4199595f01_10 := review .obligation 8
theorem rule_6f4199595f01_10 (xs : List Item) :
    check_6f4199595f01_10 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_6f4199595f01_10 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_6f4199595f01_10 (List.replicate 8 .yes) = .clear := by decide
example : check_6f4199595f01_10 (List.replicate 8 .unknown) = .pending := by decide
example : check_6f4199595f01_10 (List.replicate 7 .no) = .wrongCount := by decide

/- 《亳州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08507f38a2ae3
原文
第十一条　在维护公共卫生方面，应当遵守下列行为规范：
（一）维护公共场所干净整洁，爱护公共卫生设施，不随地吐痰、便溺，不乱扔垃圾、倾倒污水；
（二）不在禁止吸烟的场所吸烟；
（三）在公共场所咳嗽、打喷嚏时遮掩口鼻，患有感冒等传染性呼吸道疾病外出时采取必要的防范措施；遇有重大疫情等突发事件，配合人民政府采取的应急处置措施；
（四）不违反规定露天焚烧秸秆、落叶、垃圾等产生烟尘污染的物质；
（五）不违反规定露天烧烤、燃放烟花爆竹、排放油烟、倾倒油污剩菜饭；
（六）不违反规定在饮用水水源保护区、景观河道等水域内游泳、洗涤、捕鱼、倾倒生活垃圾和其他废弃物等；
（七）不非法猎捕、交易、运输、食用野生动物及其制品；
（八）其他维护公共卫生的文明行为规范。
分项义务 · 「在维护公共卫生方面，应当遵守下列行为规范：」
-/
def check_6f4199595f01_11 := review .obligation 8
theorem rule_6f4199595f01_11 (xs : List Item) :
    check_6f4199595f01_11 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_6f4199595f01_11 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_6f4199595f01_11 (List.replicate 8 .yes) = .clear := by decide
example : check_6f4199595f01_11 (List.replicate 8 .unknown) = .pending := by decide
example : check_6f4199595f01_11 (List.replicate 7 .no) = .wrongCount := by decide

/- 《亳州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08507f38a2ae3
原文
第十二条　在维护社区秩序方面，应当遵守下列行为规范：
（一）不占用公用设施、公共区域，不乱贴乱画、私搭乱建、私拉乱接管线，不侵占、损毁公共绿地；
（二）规范有序停放车辆，在指定位置充电；
（三）控制家庭室内活动噪声，避免干扰他人生活；
（四）禁止从建筑物中抛掷物品；
（五）其他维护社区秩序的文明行为规范。
分项义务 · 「在维护社区秩序方面，应当遵守下列行为规范：」
-/
def check_6f4199595f01_12 := review .obligation 5
theorem rule_6f4199595f01_12 (xs : List Item) :
    check_6f4199595f01_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_6f4199595f01_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_6f4199595f01_12 (List.replicate 5 .yes) = .clear := by decide
example : check_6f4199595f01_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_6f4199595f01_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《亳州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08508593b2aee
原文
第二条　本条例适用于本市行政区域内的爱国卫生工作以及相关监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内的爱国卫生工作以及相关监督管理活动。」
-/
def domain_10f7a59474f3_2 : Domain := ⟨"安徽省", "亳州市", "的爱国卫生工作以及相关监督管理活动", false⟩
def check_10f7a59474f3_2 := route domain_10f7a59474f3_2
theorem rule_10f7a59474f3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_10f7a59474f3_2 p c fact other = .included ↔ territory domain_10f7a59474f3_2 p c ∧
    fact domain_10f7a59474f3_2.subject = .yes ∧ (domain_10f7a59474f3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_10f7a59474f3_2 p c fact other
example : check_10f7a59474f3_2 "安徽省" "亳州市" (fun _ => .yes) .no = .included := by decide
example : check_10f7a59474f3_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_10f7a59474f3_2 "安徽省" "亳州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《亳州市餐饮业油烟污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81f461867d4
原文
第二条　本规定适用于本市行政区域内餐饮业油烟污染防治及其监督管理活动。
本规定所称餐饮业，是指在一定场所，经现场即时加工制作（包含烹饪、调制等），并通过现场或者网络交易等方式向消费者提供食品的服务行业，包括餐饮服务企业、个体工商户、单位食堂等餐饮业经营者提供的餐饮服务。
地域和事项 · 「本规定适用于本市行政区域内餐饮业油烟污染防治及其监督管理活动。」
-/
def domain_4f72969ad21d_2 : Domain := ⟨"安徽省", "亳州市", "餐饮业油烟污染防治及其监督管理活动", false⟩
def check_4f72969ad21d_2 := route domain_4f72969ad21d_2
theorem rule_4f72969ad21d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4f72969ad21d_2 p c fact other = .included ↔ territory domain_4f72969ad21d_2 p c ∧
    fact domain_4f72969ad21d_2.subject = .yes ∧ (domain_4f72969ad21d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4f72969ad21d_2 p c fact other
example : check_4f72969ad21d_2 "安徽省" "亳州市" (fun _ => .yes) .no = .included := by decide
example : check_4f72969ad21d_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4f72969ad21d_2 "安徽省" "亳州市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
