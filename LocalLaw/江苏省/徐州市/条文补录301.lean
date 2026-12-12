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

/- 《徐州市云龙湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8564d0939
原文
第十九条　风景区内禁止下列行为：
（一）攀折、钉拴林木，损坏绿地、草坪，或者擅自采摘花草、果实、竹笋；
（二）擅自捕捞水生动植物；
（三）在风景区核心景区内从事规模养殖畜禽或者在云龙湖内从事养殖；
（四）在景物、设施上刻划涂污或者擅自悬挂张贴影响景观的物品；
（五）损坏游览、服务等公共设施；
（六）焚烧物品，露天烧烤，或者在景区山林内使用明火、丢弃火种；
（七）倾倒建筑垃圾、工程渣土或者其他垃圾；
（八）在草坪上搭设帐篷；
（九）店外经营或者擅自摆摊设点；
（十）擅自砌石、挖坑、填土、硬化土地；
（十一）在划定的区域、时段外垂钓、游泳或者在云龙湖水体使用洗涤用品；
（十二）在水体及沿岸清洗车辆、洗刷器具及衣物或者携犬进入云龙湖水体；
（十三）在水域内炸鱼、毒鱼、电鱼；
（十四）其他破坏风景名胜资源，有碍景观，妨碍游览的行为。
分项禁止 · 「风景区内禁止下列行为：」
-/
def check_1cd05361d3a9_19 := review .prohibition 14
theorem rule_1cd05361d3a9_19 (xs : List Item) :
    check_1cd05361d3a9_19 xs = .prohibited ↔ xs.length = 14 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 14 xs
example : check_1cd05361d3a9_19 (.yes :: List.replicate 13 .unknown) = .prohibited := by decide
example : check_1cd05361d3a9_19 (List.replicate 14 .no) = .clear := by decide
example : check_1cd05361d3a9_19 (List.replicate 14 .unknown) = .pending := by decide
example : check_1cd05361d3a9_19 (List.replicate 13 .yes) = .wrongCount := by decide

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文
第二条　本市行政区域内的住宅物业管理及其监督管理活动，适用本条例。
本条例所称住宅物业管理，是指业主自行或者委托物业服务企业、其他管理人，对住宅物业管理区域内的建筑物、构筑物及配套的设施设备和相关场地进行维修、养护、巡查以及其他日常管理，维护环境卫生和相关秩序的活动。
地域和事项 · 「本市行政区域内的住宅物业管理及其监督管理活动，适用本条例。」
-/
def domain_80715d826da0_2 : Domain := ⟨"江苏省", "徐州市", "的住宅物业管理及其监督管理活动", false⟩
def check_80715d826da0_2 := route domain_80715d826da0_2
theorem rule_80715d826da0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_80715d826da0_2 p c fact other = .included ↔ territory domain_80715d826da0_2 p c ∧
    fact domain_80715d826da0_2.subject = .yes ∧ (domain_80715d826da0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_80715d826da0_2 p c fact other
example : check_80715d826da0_2 "江苏省" "徐州市" (fun _ => .yes) .no = .included := by decide
example : check_80715d826da0_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_80715d826da0_2 "江苏省" "徐州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文
第二十二条　业主大会会议分为定期会议和临时会议。
定期会议由业主委员会按照业主大会议事规则的规定组织召开。
有下列情形之一的，业主委员会应当及时组织召开业主大会临时会议：
（一）专有部分面积占比百分之二十以上的业主且人数占比百分之二十以上的业主提议的；
（二）业主委员会认为需要召开业主大会会议就特定事项作出决定的；
（三）法律、法规、业主大会议事规则和管理规约规定的其他情形。
召开业主大会会议，应当于会议召开十五日前通知全体业主，同时报告社区居（村）民委员会。业主委员会应当做好业主大会会议记录，并妥善保存。
业主委员会不按照前款规定组织召开业主大会会议的，由街道办事处（镇人民政府）督促限期组织召开。
列举情形之一 · 「有下列情形之一的，业主委员会应当及时组织召开业主大会临时会议：」
-/
def check_80715d826da0_22 := review .alternative 3
theorem rule_80715d826da0_22 (xs : List Item) :
    check_80715d826da0_22 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_80715d826da0_22 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_80715d826da0_22 (List.replicate 3 .no) = .clear := by decide
example : check_80715d826da0_22 (List.replicate 3 .unknown) = .pending := by decide
example : check_80715d826da0_22 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文
第二十八条　业主委员会应当履行下列职责：
（一）召集业主大会会议，报告住宅物业管理的实施情况、业主委员会履职情况；
（二）执行业主大会决定和决议，维护业主合法权益；
（三）代表业主与业主大会选聘或者续聘的物业服务企业签订物业服务合同；
（四）及时了解业主、物业使用人的意见和建议，监督和协助物业服务企业履行物业服务合同；
（五）督促业主、物业使用人遵守管理规约；
（六）督促业主、物业使用人按时交纳物业费，组织和监督物业专项维修资金的续筹和使用；
（七）法律、法规规定以及业主大会赋予的其他职责。
鼓励业主大会建立业主委员会任中审计和离任审计制度。审计可以委托街道办事处（镇人民政府）组织第三方机构实施，费用可以从共有资金中列支。
分项义务 · 「业主委员会应当履行下列职责：」
-/
def check_80715d826da0_28 := review .obligation 7
theorem rule_80715d826da0_28 (xs : List Item) :
    check_80715d826da0_28 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_80715d826da0_28 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_80715d826da0_28 (List.replicate 7 .yes) = .clear := by decide
example : check_80715d826da0_28 (List.replicate 7 .unknown) = .pending := by decide
example : check_80715d826da0_28 (List.replicate 6 .no) = .wrongCount := by decide

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文
第六十三条　住宅物业管理区域内禁止下列行为：
（一）擅自改变物业的规划用途；
（二）损坏或者擅自改变房屋承重结构、主体结构和门窗位置，扩大承重墙上原有的门窗洞口；
（三）将没有防水功能的房间或者阳台改为卫生间、厨房，或者将卫生间改在下层住户的客厅、厨房、卧室、书房的上方；
（四）违法搭建建筑物、构筑物；
（五）损坏或者擅自占用、改建物业共用部位和配套建筑，损坏或者擅自占用、移装共用设施设备；
（六）存放易燃、易爆、剧毒、放射性物质或者超负重等违反安全规定的物品；
（七）制造超过规定标准的噪声、振动或者影响邻居采光、通风；
（八）任意弃置垃圾、排放污水、抛掷堆放杂物、露天焚烧垃圾；
（九）高空抛物；
（十）侵占绿地、擅自砍伐树木、毁坏绿化和绿化设施；
（十一）擅自摆摊设点、占道经营，无序停放车辆；
（十二）擅自在物业管理区域内悬挂、张贴、涂写、刻画等；
（十三）非法饲养动物、种植植物；
（十四）违反用电安全要求私拉电线和插座为电动自行车充电；
（十五）占用、堵塞、封闭消防通道、疏散通道、安全出口，圈占、遮挡消火栓，损坏消防设施及器材；
（十六）法律、法规和管理规约禁止的其他行为。
有前款所列行为之一的，物业服务企业、业主委员会应当及时劝阻、制止；劝阻、制止无效的，应当及时报告有关主管部门。
有关主管部门、街道办事处（镇人民政府）应当依法依规及时查处住宅物业管理区域内的违法违规行为。
业主大会或者业主委员会对侵害他人合法权益的行为，有权依照法律、法规以及管理规约请求行为人停止侵害、排除妨害、消除危险、恢复原状、赔偿损失。业主委员会对侵害业主共同利益的行为，可以依法向人民法院提起诉讼。
分项禁止 · 「住宅物业管理区域内禁止下列行为：」
-/
def check_80715d826da0_63 := review .prohibition 16
theorem rule_80715d826da0_63 (xs : List Item) :
    check_80715d826da0_63 xs = .prohibited ↔ xs.length = 16 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 16 xs
example : check_80715d826da0_63 (.yes :: List.replicate 15 .unknown) = .prohibited := by decide
example : check_80715d826da0_63 (List.replicate 16 .no) = .clear := by decide
example : check_80715d826da0_63 (List.replicate 16 .unknown) = .pending := by decide
example : check_80715d826da0_63 (List.replicate 15 .yes) = .wrongCount := by decide

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文
第七十二条　市物业管理主管部门履行下列职责：
（一）负责全市住宅物业管理活动的相关政策研究，建立完善住宅物业管理机制；
（二）指导、服务和监督各县（市）、区住宅物业管理的监管工作；
（三）统筹全市物业专项维修资金监管工作；
（四）建立和管理市物业管理公众服务平台；
（五）建立和完善物业服务行业信用管理体系；
（六）制定临时管理规约、管理规约、业主大会议事规则、前期物业服务合同、物业服务合同、承接查验协议等示范文本；
（七）法律、法规规定的其他职责。
分项义务 · 「市物业管理主管部门履行下列职责：」
-/
def check_80715d826da0_72 := review .obligation 7
theorem rule_80715d826da0_72 (xs : List Item) :
    check_80715d826da0_72 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_80715d826da0_72 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_80715d826da0_72 (List.replicate 7 .yes) = .clear := by decide
example : check_80715d826da0_72 (List.replicate 7 .unknown) = .pending := by decide
example : check_80715d826da0_72 (List.replicate 6 .no) = .wrongCount := by decide

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文
第七十三条　县（市）、区物业管理主管部门履行下列职责：
（一）指导、监督街道办事处（镇人民政府）物业管理相关工作；
（二）指导、监督选聘物业服务企业、物业服务企业交接、物业承接查验和物业服务企业履约以及相关的备案工作；
（三）负责指导、监督业主大会、业主委员会筹建、换届以及日常监管工作，建立日常培训和业务指导机制；责令限期改正或者撤销业主大会、业主委员会的违法决定；
（四）负责物业专项维修资金的监督管理；
（五）协调老旧住宅小区整治及推进未建立物业管理的住宅小区转入物业管理；
（六）法律、法规规定的其他职责。
分项义务 · 「县（市）、区物业管理主管部门履行下列职责：」
-/
def check_80715d826da0_73 := review .obligation 6
theorem rule_80715d826da0_73 (xs : List Item) :
    check_80715d826da0_73 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_80715d826da0_73 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_80715d826da0_73 (List.replicate 6 .yes) = .clear := by decide
example : check_80715d826da0_73 (List.replicate 6 .unknown) = .pending := by decide
example : check_80715d826da0_73 (List.replicate 5 .no) = .wrongCount := by decide

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文
第七十四条　街道办事处（镇人民政府）履行下列职责：
（一）具体负责辖区内住宅物业管理工作，完善社区公共服务体系，健全物业管理工作长效机制；
（二）指导、协助和监督辖区内业主大会、业主委员会的筹建、备案、换届以及物业服务企业的选聘、交接等工作；
（三）负责住宅物业管理相关参与主体信用信息的采集；
（四）建立住宅物业管理争议化解机制；
（五）落实住宅物业应急管理机制，制定辖区内物业管理应急预案；
（六）法律、法规规定的其他职责。
分项义务 · 「街道办事处（镇人民政府）履行下列职责：」
-/
def check_80715d826da0_74 := review .obligation 6
theorem rule_80715d826da0_74 (xs : List Item) :
    check_80715d826da0_74 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_80715d826da0_74 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_80715d826da0_74 (List.replicate 6 .yes) = .clear := by decide
example : check_80715d826da0_74 (List.replicate 6 .unknown) = .pending := by decide
example : check_80715d826da0_74 (List.replicate 5 .no) = .wrongCount := by decide

/- 《徐州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a47b1430e75
原文
第三十条　有下列情形之一的，城市管理行政主管部门应当会同公安机关交通管理部门及时调整道路停车泊位的停车时段或者撤除道路停车泊位：
（一）新建或者改建停车场投入使用并可以满足周边二百米范围内停放需求的；
（二）道路停车泊位不符合施划技术标准或者条件的；
（三）经交通影响评价，道路停车泊位影响车辆、行人通行的；
（四）道路需要改建、扩建或者维修、养护的；
（五）市、县（市）、区人民政府规定需要撤除的。
城市管理行政主管部门应当在道路停车泊位撤除十日前向社会公告，并通知道路养护机构恢复道路设施原状。
列举情形之一 · 「有下列情形之一的，城市管理行政主管部门应当会同公安机关交通管理部门及时调整道路停车泊位的停车时段或者撤除道路停车泊位：」
-/
def check_afc6089e8fc8_30 := review .alternative 5
theorem rule_afc6089e8fc8_30 (xs : List Item) :
    check_afc6089e8fc8_30 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_afc6089e8fc8_30 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_afc6089e8fc8_30 (List.replicate 5 .no) = .clear := by decide
example : check_afc6089e8fc8_30 (List.replicate 5 .unknown) = .pending := by decide
example : check_afc6089e8fc8_30 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《徐州市公共体育设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc4f380c9f
原文
第三条　本条例适用于本市行政区域内公共体育设施的规划、建设、使用、维护及其监督管理工作。
地域和事项 · 「本条例适用于本市行政区域内公共体育设施的规划、建设、使用、维护及其监督管理工作。」
-/
def domain_92fbde378dae_3 : Domain := ⟨"江苏省", "徐州市", "公共体育设施的规划、建设、使用、维护及其监督管理工作", false⟩
def check_92fbde378dae_3 := route domain_92fbde378dae_3
theorem rule_92fbde378dae_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_92fbde378dae_3 p c fact other = .included ↔ territory domain_92fbde378dae_3 p c ∧
    fact domain_92fbde378dae_3.subject = .yes ∧ (domain_92fbde378dae_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_92fbde378dae_3 p c fact other
example : check_92fbde378dae_3 "江苏省" "徐州市" (fun _ => .yes) .no = .included := by decide
example : check_92fbde378dae_3 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_92fbde378dae_3 "江苏省" "徐州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《徐州市公共体育设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc4f380c9f
原文
第十二条　公共体育设施管理单位应当遵守下列规定：
（一）建立健全安全管理制度；
（二）公布管理责任人和联系方式；
（三）定期保养、检查，做好记录，对损坏的设施采取保护措施，及时维修，确保使用安全；
（四）发现违法行为及时劝止，劝止无效的，报告相关行政管理部门依法查处。
公园、广场、绿地等公共场所和居民住宅区的管理单位，还应当对配置的公共体育器材在醒目位置标明使用方法、注意事项和安全提示。
分项义务 · 「公共体育设施管理单位应当遵守下列规定：」
-/
def check_92fbde378dae_12 := review .obligation 4
theorem rule_92fbde378dae_12 (xs : List Item) :
    check_92fbde378dae_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_92fbde378dae_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_92fbde378dae_12 (List.replicate 4 .yes) = .clear := by decide
example : check_92fbde378dae_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_92fbde378dae_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《徐州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186580042cd67e9
原文
第十八条　养犬应当遵守下列规定：
（一）大型犬、烈性犬实行圈养或者拴养；
（二）犬只出户时应当佩戴犬牌、束犬链，由完全民事行为能力人牵领；遵守交通法规并主动避让行人和车辆；
（三）犬只在户外排泄的粪便，携犬人应当立即清除；
（四）不得在住宅小区的公用部位养犬；
（五）犬吠影响他人时，养犬人应当采取有效措施予以制止；
（六）不得携犬进入超市、商场（店）、金融经营场所、宾馆、饭店、公园、公共广场、大型农贸市场、机关、学校、幼儿园、医院、展览馆、影剧院、体育场馆、游乐场，以及设有犬只禁入标识的公共场所，经批准进行犬只表演的除外；
（七）不得携犬乘坐除小型出租汽车以外的公共交通工具；携犬乘坐小型出租汽车时，应当征得驾驶人员的同意；
（八）携犬乘坐电梯时，应当为犬只束犬链、戴嘴套，并注意避让他人；
（九）定期对犬只进行狂犬病免疫；
（十）不得虐待、遗弃犬只；
（十一）犬只死亡的，应当及时进行无害化处理；
（十二）履行养犬协议或者养犬责任书规定的其他义务。
盲人、肢体重残人士可以携带导盲犬、扶助犬进入前款第六项所列区域或者乘坐公共交通工具。
市、县（市、区）人民政府或者经其授权的部门，可以确定临时禁止携犬进入的时间和区域，并及时向社会公布。
分项义务 · 「养犬应当遵守下列规定：」
-/
def check_eec5fca10179_18 := review .obligation 12
theorem rule_eec5fca10179_18 (xs : List Item) :
    check_eec5fca10179_18 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_eec5fca10179_18 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_eec5fca10179_18 (List.replicate 12 .yes) = .clear := by decide
example : check_eec5fca10179_18 (List.replicate 12 .unknown) = .pending := by decide
example : check_eec5fca10179_18 (List.replicate 11 .no) = .wrongCount := by decide

/- 《徐州市农村公路保护条例》
https://flk.npc.gov.cn/detail?id=ff808181865494e9018657fe68483d72
原文
第二条　本市行政区域内的农村公路管理、养护等保护工作，适用本条例。
本条例所称农村公路，是指纳入农村公路规划，按照国家和省有关公路工程技术标准修建的县道、乡道、村道及其附属设施。
地域和事项 · 「本市行政区域内的农村公路管理、养护等保护工作，适用本条例。」
-/
def domain_80198ae73d36_2 : Domain := ⟨"江苏省", "徐州市", "的农村公路管理、养护等保护工作", false⟩
def check_80198ae73d36_2 := route domain_80198ae73d36_2
theorem rule_80198ae73d36_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_80198ae73d36_2 p c fact other = .included ↔ territory domain_80198ae73d36_2 p c ∧
    fact domain_80198ae73d36_2.subject = .yes ∧ (domain_80198ae73d36_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_80198ae73d36_2 p c fact other
example : check_80198ae73d36_2 "江苏省" "徐州市" (fun _ => .yes) .no = .included := by decide
example : check_80198ae73d36_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_80198ae73d36_2 "江苏省" "徐州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文
第二条　本市行政区域内出租汽车客运经营及其监督管理，适用本条例。
本条例所称出租汽车包括巡游出租汽车（以下简称巡游车）和网络预约出租汽车（以下简称网约车）。
本条例所称出租汽车客运经营者，是指依法取得出租汽车客运经营许可的巡游出租汽车经营者（以下简称巡游车经营者）、网络预约出租汽车经营者（以下简称网约车平台公司）。
地域和事项 · 「本市行政区域内出租汽车客运经营及其监督管理，适用本条例。」
-/
def domain_c6581baf50d3_2 : Domain := ⟨"江苏省", "徐州市", "出租汽车客运经营及其监督管理", false⟩
def check_c6581baf50d3_2 := route domain_c6581baf50d3_2
theorem rule_c6581baf50d3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c6581baf50d3_2 p c fact other = .included ↔ territory domain_c6581baf50d3_2 p c ∧
    fact domain_c6581baf50d3_2.subject = .yes ∧ (domain_c6581baf50d3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c6581baf50d3_2 p c fact other
example : check_c6581baf50d3_2 "江苏省" "徐州市" (fun _ => .yes) .no = .included := by decide
example : check_c6581baf50d3_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c6581baf50d3_2 "江苏省" "徐州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文
第二十一条　出租汽车客运经营者应当遵守下列规定：
（一）诚信守法，公平竞争，遵守行业管理规定，为乘客提供安全、便捷的出租汽车客运服务；
（二）投保承运人责任险；
（三）实行不定点、不定线运营；
（四）建立健全和落实驾驶员管理制度，定期对驾驶员进行相关的法律法规、职业道德、行业服务规范、安全行车规程等方面的培训；
（五）运营期间，保持车辆技术性能良好；
（六）运营设施设备符合行业服务规范，确保正常使用；
（七）执行规定的计价规则和收费标准，提供合法有效的票据；
（八）建立安全责任制，定期进行安全检查；
（九）及时处理投诉举报或者协助处理投诉举报；
（十）服从政府因突发事件、抢险救灾以及其他应急运输需要而进行的统一调度；
（十一）依法将出租汽车车辆和驾驶员相关数据信息全面、准确地向公安机关等有关部门开放，并配合开展相关工作；
（十二）法律、法规规定的其他要求。
分项义务 · 「出租汽车客运经营者应当遵守下列规定：」
-/
def check_c6581baf50d3_21 := review .obligation 12
theorem rule_c6581baf50d3_21 (xs : List Item) :
    check_c6581baf50d3_21 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_c6581baf50d3_21 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_c6581baf50d3_21 (List.replicate 12 .yes) = .clear := by decide
example : check_c6581baf50d3_21 (List.replicate 12 .unknown) = .pending := by decide
example : check_c6581baf50d3_21 (List.replicate 11 .no) = .wrongCount := by decide

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文
第二十四条　出租汽车乘客应当遵守下列规定：
（一）不得携带易燃、易爆、有毒等危害公共安全的物品乘车；
（二）不得向驾驶员提出违反道路交通安全法律、法规的要求；
（三）不得以暴力等方式干扰驾驶员安全驾驶；
（四）不得在车内吸烟或者向车外抛洒物品，不得破坏车内设施设备；
（五）未经驾驶员同意，不得携带宠物和影响车内卫生的物品乘车，盲人携带有识别标识的导盲犬的除外；
（六）醉酒者或者精神病患者乘车的，应当有陪同或者监护人员；
（七）遵守网络预约或者电召服务规定，按照约定的时间和地点乘车；
（八）按照规定标准支付车费；
（九）法律、法规规定的其他要求。
乘客违反前款第一项、第二项、第三项、第五项、第六项情形之一的，出租汽车驾驶员有权拒绝或者终止提供运营服务。
分项义务 · 「出租汽车乘客应当遵守下列规定：」
-/
def check_c6581baf50d3_24 := review .obligation 9
theorem rule_c6581baf50d3_24 (xs : List Item) :
    check_c6581baf50d3_24 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_c6581baf50d3_24 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_c6581baf50d3_24 (List.replicate 9 .yes) = .clear := by decide
example : check_c6581baf50d3_24 (List.replicate 9 .unknown) = .pending := by decide
example : check_c6581baf50d3_24 (List.replicate 8 .no) = .wrongCount := by decide

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文
第三十一条　巡游车经营者除遵守本条例第二十一条规定外，还应当遵守下列规定：
（一）不得向驾驶员转嫁投资和经营风险，不得利用车辆经营权向驾驶员收取抵押金或者要求垫资、借款等；
（二）依法与驾驶员签订劳动合同或者经营合同；
（三）不得将巡游车交给未经从业资格注册的人员运营；
（四）不得将巡游车委托中介机构代管；
（五）驾驶员有私自转包经营等违法行为的，应当予以纠正。
分项义务 · 「巡游车经营者除遵守本条例第二十一条规定外，还应当遵守下列规定：」
-/
def check_c6581baf50d3_31 := review .obligation 5
theorem rule_c6581baf50d3_31 (xs : List Item) :
    check_c6581baf50d3_31 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c6581baf50d3_31 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c6581baf50d3_31 (List.replicate 5 .yes) = .clear := by decide
example : check_c6581baf50d3_31 (List.replicate 5 .unknown) = .pending := by decide
example : check_c6581baf50d3_31 (List.replicate 4 .no) = .wrongCount := by decide

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文
第三十五条　网约车平台公司除遵守本条例第二十一条规定外，还应当遵守下列规定：
（一）保证提供服务的车辆取得道路运输证，驾驶员取得从业资格证；
（二）保证实际提供服务的车辆、驾驶员，与网络预约的车辆、驾驶员一致；
（三）依法与驾驶员签订多种形式的劳动合同或者服务协议；
（四）在平台注册的车辆和驾驶员的相关信息向服务所在地交通运输主管部门报备；
（五）加强网络数据安全保护和管理，配合有关部门依法调取查阅相关数据信息，不得泄露或者非法向他人提供；
（六）不得为未通过网络预约方式揽客的网约车提供信息对接开展网约车经营服务；
（七）不得利用数据、算法、技术等手段排斥或者限制竞争、侵害驾驶员合法权益以及对巡游车和网约车实行不公平待遇；
（八）不得强制或者变相强制驾驶员，以低于成本的价格提供运营服务，扰乱市场竞争秩序。
分项义务 · 「网约车平台公司除遵守本条例第二十一条规定外，还应当遵守下列规定：」
-/
def check_c6581baf50d3_35 := review .obligation 8
theorem rule_c6581baf50d3_35 (xs : List Item) :
    check_c6581baf50d3_35 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_c6581baf50d3_35 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_c6581baf50d3_35 (List.replicate 8 .yes) = .clear := by decide
example : check_c6581baf50d3_35 (List.replicate 8 .unknown) = .pending := by decide
example : check_c6581baf50d3_35 (List.replicate 7 .no) = .wrongCount := by decide

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文
第三十六条　依托互联网技术、与网约车平台公司合作、面向乘客并匹配供需信息，共同提供网约车服务的第三方聚合平台，应当遵守下列规定：
（一）对接入的网约车平台公司进行核验登记，不得接入未取得经营许可的网约车平台公司；
（二）在移动互联网应用程序显著位置展示接入网约车平台公司的名称、经营许可、投诉举报方式以及服务协议、服务规则等信息；
（三）及时处置运营安全事故，保障驾驶员和乘客合法权益；
（四）不得干预网约车平台公司的计价规则和收入分配规则；
（五）不得直接参与接入的网约车平台公司的车辆调度及驾驶员管理；
（六）及时处理投诉举报或者协助处理投诉举报；
（七）法律、法规规定的其他要求。
分项义务 · 「依托互联网技术、与网约车平台公司合作、面向乘客并匹配供需信息，共同提供网约车服务的第三方聚合平台，应当遵守下列规定：」
-/
def check_c6581baf50d3_36 := review .obligation 7
theorem rule_c6581baf50d3_36 (xs : List Item) :
    check_c6581baf50d3_36 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_c6581baf50d3_36 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_c6581baf50d3_36 (List.replicate 7 .yes) = .clear := by decide
example : check_c6581baf50d3_36 (List.replicate 7 .unknown) = .pending := by decide
example : check_c6581baf50d3_36 (List.replicate 6 .no) = .wrongCount := by decide

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文
第三十七条　网约车驾驶员除遵守本条例第二十二条规定外，还应当遵守下列规定：
（一）约车成功后主动与乘客联系，确认上车时间、地点等信息；
（二）按照网约车平台生成的订单提供运营服务，不得线下约定行程；
（三）不得通过未取得经营许可的网约车平台或者车辆提供运营服务；
（四）不得无正当理由取消订单或者未按照承诺提供预约服务。
分项义务 · 「网约车驾驶员除遵守本条例第二十二条规定外，还应当遵守下列规定：」
-/
def check_c6581baf50d3_37 := review .obligation 4
theorem rule_c6581baf50d3_37 (xs : List Item) :
    check_c6581baf50d3_37 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_c6581baf50d3_37 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_c6581baf50d3_37 (List.replicate 4 .yes) = .clear := by decide
example : check_c6581baf50d3_37 (List.replicate 4 .unknown) = .pending := by decide
example : check_c6581baf50d3_37 (List.replicate 3 .no) = .wrongCount := by decide

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文
第二条　本市行政区域内历史文化名城的规划、保护、利用等活动及其保障监督，适用本条例。
地域和事项 · 「本市行政区域内历史文化名城的规划、保护、利用等活动及其保障监督，适用本条例。」
-/
def domain_ce53811ab09c_2 : Domain := ⟨"江苏省", "徐州市", "历史文化名城的规划、保护、利用等活动及其保障监督", false⟩
def check_ce53811ab09c_2 := route domain_ce53811ab09c_2
theorem rule_ce53811ab09c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ce53811ab09c_2 p c fact other = .included ↔ territory domain_ce53811ab09c_2 p c ∧
    fact domain_ce53811ab09c_2.subject = .yes ∧ (domain_ce53811ab09c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ce53811ab09c_2 p c fact other
example : check_ce53811ab09c_2 "江苏省" "徐州市" (fun _ => .yes) .no = .included := by decide
example : check_ce53811ab09c_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ce53811ab09c_2 "江苏省" "徐州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文
第十八条　历史文化名城、街区、名镇、名村、传统村落保护规划应当包括下列内容：
（一）保护总体目标、保护原则、保护内容、保护范围；
（二）保护措施和建设控制要求；
（三）传统格局和历史风貌保护要求；
（四）城乡历史文化保护传承要求；
（五）历史城区界限，重点保护区范围，历史文化街区、名镇、名村的核心保护范围和建设控制地带；
（六）保护规划分期实施方案和保障措施；
（七）国家和省规定的其他内容。
分项义务 · 「历史文化名城、街区、名镇、名村、传统村落保护规划应当包括下列内容：」
-/
def check_ce53811ab09c_18 := review .obligation 7
theorem rule_ce53811ab09c_18 (xs : List Item) :
    check_ce53811ab09c_18 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_ce53811ab09c_18 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_ce53811ab09c_18 (List.replicate 7 .yes) = .clear := by decide
example : check_ce53811ab09c_18 (List.replicate 7 .unknown) = .pending := by decide
example : check_ce53811ab09c_18 (List.replicate 6 .no) = .wrongCount := by decide

/- 《徐州市地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074594d0f96
原文
第二条　本市行政区域内地下水资源的开发、利用、节约、保护和管理，适用本条例。
地域和事项 · 「本市行政区域内地下水资源的开发、利用、节约、保护和管理，适用本条例。」
-/
def domain_72edbd6f5322_2 : Domain := ⟨"江苏省", "徐州市", "地下水资源的开发、利用、节约、保护和管理", false⟩
def check_72edbd6f5322_2 := route domain_72edbd6f5322_2
theorem rule_72edbd6f5322_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_72edbd6f5322_2 p c fact other = .included ↔ territory domain_72edbd6f5322_2 p c ∧
    fact domain_72edbd6f5322_2.subject = .yes ∧ (domain_72edbd6f5322_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_72edbd6f5322_2 p c fact other
example : check_72edbd6f5322_2 "江苏省" "徐州市" (fun _ => .yes) .no = .included := by decide
example : check_72edbd6f5322_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_72edbd6f5322_2 "江苏省" "徐州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《徐州市地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074594d0f96
原文
第十二条　取得取水许可的单位和个人，应当遵守下列规定：
（一）建立健全取水井档案和用水管理制度；
（二）依照国家技术标准安装取水计量设施，保证计量设施正常运行；
（三）如实填报用水报表；
（四）做好监测地下水水位和水质的日常工作。
分项义务 · 「取得取水许可的单位和个人，应当遵守下列规定：」
-/
def check_72edbd6f5322_12 := review .obligation 4
theorem rule_72edbd6f5322_12 (xs : List Item) :
    check_72edbd6f5322_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_72edbd6f5322_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_72edbd6f5322_12 (List.replicate 4 .yes) = .clear := by decide
example : check_72edbd6f5322_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_72edbd6f5322_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《徐州市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73201daa78c1
原文
第二条　本条例适用于本市行政区域内地名的命名、更名、使用、注销、地名标志的设置以及相关的管理活动。
地域和事项 · 「本条例适用于本市行政区域内地名的命名、更名、使用、注销、地名标志的设置以及相关的管理活动。」
-/
def domain_9d4a8e95732d_2 : Domain := ⟨"江苏省", "徐州市", "地名的命名、更名、使用、注销、地名标志的设置以及相关的管理活动", false⟩
def check_9d4a8e95732d_2 := route domain_9d4a8e95732d_2
theorem rule_9d4a8e95732d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9d4a8e95732d_2 p c fact other = .included ↔ territory domain_9d4a8e95732d_2 p c ∧
    fact domain_9d4a8e95732d_2.subject = .yes ∧ (domain_9d4a8e95732d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9d4a8e95732d_2 p c fact other
example : check_9d4a8e95732d_2 "江苏省" "徐州市" (fun _ => .yes) .no = .included := by decide
example : check_9d4a8e95732d_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9d4a8e95732d_2 "江苏省" "徐州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《徐州市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73201daa78c1
原文
第五条　地名由专名和通名两部分组成。地名的命名应当遵循下列规定：
（一）含义明确、健康，不违背公序良俗；
（二）符合地理实体的实际地域、规模、性质等特征；
（三）使用国家通用语言文字，避免使用生僻字；
（四）一般不以人名作地名，禁止使用国家领导人的名字作地名；
（五）不以外国人名、地名作地名；
（六）不以企业名称或者商标名称作地名；
（七）同一个县（市、区）内的村民委员会、居民委员会所在地名称，同一个建成区内的街路巷名称，同一个建成区内的具有重要地理方位意义的住宅区、楼宇名称，不应重名，并避免同音；
（八）派生地名与主地名相协调；
（九）不以国内著名的自然地理实体、历史文化遗产遗址、超出本行政区域范围的地理实体名称作行政区划专名；
（十）具有重要地理方位意义的交通运输、水利、电力、通信、气象、市政、文化旅游等设施名称，一般应当与所在地地名统一。
法律、行政法规对地名命名规则另有规定的，从其规定。
分项义务 · 「地名的命名应当遵循下列规定：」
-/
def check_9d4a8e95732d_5 := review .obligation 10
theorem rule_9d4a8e95732d_5 (xs : List Item) :
    check_9d4a8e95732d_5 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_9d4a8e95732d_5 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_9d4a8e95732d_5 (List.replicate 10 .yes) = .clear := by decide
example : check_9d4a8e95732d_5 (List.replicate 10 .unknown) = .pending := by decide
example : check_9d4a8e95732d_5 (List.replicate 9 .no) = .wrongCount := by decide

/- 《徐州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d
原文
第二条　本市行政区域内城乡供水、用水及相关活动，适用本条例。
地域和事项 · 「本市行政区域内城乡供水、用水及相关活动，适用本条例。」
-/
def domain_150bbff7aa16_2 : Domain := ⟨"江苏省", "徐州市", "城乡供水、用水及相关活动", false⟩
def check_150bbff7aa16_2 := route domain_150bbff7aa16_2
theorem rule_150bbff7aa16_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_150bbff7aa16_2 p c fact other = .included ↔ territory domain_150bbff7aa16_2 p c ∧
    fact domain_150bbff7aa16_2.subject = .yes ∧ (domain_150bbff7aa16_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_150bbff7aa16_2 p c fact other
example : check_150bbff7aa16_2 "江苏省" "徐州市" (fun _ => .yes) .no = .included := by decide
example : check_150bbff7aa16_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_150bbff7aa16_2 "江苏省" "徐州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《徐州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc2e3f3234d1
原文
第二条　本市行政区域内城乡网格化服务管理以及相关活动，适用本条例。
本条例所称的城乡网格化服务管理，是指在城乡社区以及其他特定管理区域之内统一划分网格，整合各方面力量，配备服务管理人员，综合运用人力资源、科技信息化等多种手段，通过网格提供服务和进行管理的活动。
地域和事项 · 「本市行政区域内城乡网格化服务管理以及相关活动，适用本条例。」
-/
def domain_82a0736ffbda_2 : Domain := ⟨"江苏省", "徐州市", "城乡网格化服务管理以及相关活动", false⟩
def check_82a0736ffbda_2 := route domain_82a0736ffbda_2
theorem rule_82a0736ffbda_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_82a0736ffbda_2 p c fact other = .included ↔ territory domain_82a0736ffbda_2 p c ∧
    fact domain_82a0736ffbda_2.subject = .yes ∧ (domain_82a0736ffbda_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_82a0736ffbda_2 p c fact other
example : check_82a0736ffbda_2 "江苏省" "徐州市" (fun _ => .yes) .no = .included := by decide
example : check_82a0736ffbda_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_82a0736ffbda_2 "江苏省" "徐州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文
第二条　本市行政区域内制定、修改和实施城乡规划，在规划区内进行建设活动及其监督管理，适用本条例。
地域和事项 · 「本市行政区域内制定、修改和实施城乡规划，在规划区内进行建设活动及其监督管理，适用本条例。」
-/
def domain_759c76a728db_2 : Domain := ⟨"江苏省", "徐州市", "制定、修改和实施城乡规划，在规划区内进行建设活动及其监督管理", false⟩
def check_759c76a728db_2 := route domain_759c76a728db_2
theorem rule_759c76a728db_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_759c76a728db_2 p c fact other = .included ↔ territory domain_759c76a728db_2 p c ∧
    fact domain_759c76a728db_2.subject = .yes ∧ (domain_759c76a728db_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_759c76a728db_2 p c fact other
example : check_759c76a728db_2 "江苏省" "徐州市" (fun _ => .yes) .no = .included := by decide
example : check_759c76a728db_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_759c76a728db_2 "江苏省" "徐州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文
第二十三条　城市、镇规划区内以划拨方式提供国有土地使用权的建设项目，建设单位或者个人在报送有关部门批准、核准建设项目前，应当向自然资源和规划主管部门申请核发建设项目选址意见书。
申请核发建设项目选址意见书，应当提交下列材料：
（一）建设项目选址申请书；
（二）批准类建设项目的项目建议书批复文件，核准类建设项目的项目申请报告或者可行性研究报告；
（三）标明拟选址位置的现状地形图；
（四）法律、法规规定的其他材料。
跨县（市）或者由市投资主管部门批准或者核准的建设项目，其选址意见书由市自然资源和规划主管部门核发。法律、法规规定，应当由市级以上自然资源和规划主管部门核发的，从其规定。
建设项目选址意见书的内容，应当包括建设项目的选址位置、用地面积、建设规模和规划要求，附选址位置图。
分项义务 · 「申请核发建设项目选址意见书，应当提交下列材料：」
-/
def check_759c76a728db_23 := review .obligation 4
theorem rule_759c76a728db_23 (xs : List Item) :
    check_759c76a728db_23 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_759c76a728db_23 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_759c76a728db_23 (List.replicate 4 .yes) = .clear := by decide
example : check_759c76a728db_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_759c76a728db_23 (List.replicate 3 .no) = .wrongCount := by decide

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文
第三十条　在村庄规划区内进行建设的，自然资源和规划主管部门应当向建设单位或者个人提供建设用地的有关规划要求。
在村庄规划区内进行乡镇企业、乡村公共设施、公益事业建设和农村村民在农村集体土地上自建住房的，建设单位或者个人应当依法办理乡村建设规划许可证。
乡镇企业、乡村公共设施、公益事业类建设项目申请办理乡村建设规划许可证，应当提交下列材料：
（一）乡村建设规划许可申请书；
（二）建设项目批准、核准、备案文件；
（三）建设项目所在地村民委员会同意建设的书面意见；
（四）建设工程设计方案；
（五）法律、法规规定的其他材料。
农村村民在农村集体土地上自建住房的，应当提交村民委员会签署的书面同意意见、使用土地的有关证明文件、住宅设计图件、四邻意见等材料。
乡村建设规划许可申请由镇人民政府受理并提出审查意见，报上一级人民政府自然资源和规划主管部门核发乡村建设规划许可证。
分项义务 · 「乡镇企业、乡村公共设施、公益事业类建设项目申请办理乡村建设规划许可证，应当提交下列材料：」
-/
def check_759c76a728db_30 := review .obligation 5
theorem rule_759c76a728db_30 (xs : List Item) :
    check_759c76a728db_30 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_759c76a728db_30 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_759c76a728db_30 (List.replicate 5 .yes) = .clear := by decide
example : check_759c76a728db_30 (List.replicate 5 .unknown) = .pending := by decide
example : check_759c76a728db_30 (List.replicate 4 .no) = .wrongCount := by decide

/- 《徐州市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
原文
第五条　市、县（市、区）人民政府应当加强对城市地下空间开发利用管理工作的领导，研究解决重大问题，履行下列职责：
（一）将城市地下空间开发利用纳入国民经济和社会发展规划；
（二）组织开展城市地下空间自然状况、资源条件、权属状况、利用现状、开发利用制约因素等方面的基础调查和资源评估；
（三）督促相关主管部门依法履行城市地下空间开发利用监督管理职责；
（四）将城市地下空间基础调查、资源评估、规划编制、监督管理、信息系统建设维护等所需经费列入本级财政预算；
（五）法律、法规规定和上级人民政府明确的其他职责。
分项义务 · 「市、县（市、区）人民政府应当加强对城市地下空间开发利用管理工作的领导，研究解决重大问题，履行下列职责：」
-/
def check_54790fd5b64a_5 := review .obligation 5
theorem rule_54790fd5b64a_5 (xs : List Item) :
    check_54790fd5b64a_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_54790fd5b64a_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_54790fd5b64a_5 (List.replicate 5 .yes) = .clear := by decide
example : check_54790fd5b64a_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_54790fd5b64a_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《徐州市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
原文
第四十四条　自然人、法人和非法人组织应当按照批准的规划用途使用城市地下空间，确需改变原规划用途的，应当按照法定程序依法办理相关手续。
任何自然人、法人和非法人组织不得实施下列行为：
（一）擅自改变地下建（构）筑物的层数、面积、使用功能或者规划用途；
（二）擅自拆改、变动地下建（构）筑物主体、承重结构；
（三）违法在地下空间内生产、储存、销售易燃易爆、放射性、腐蚀性等危险物品；
（四）违法向地下空间内排入废水、废气或者倾倒生活垃圾、建筑垃圾等废弃物；
（五）损毁城市地下空间各类安全设施、设备；
（六）法律、法规禁止的其他行为。
分项禁止 · 「任何自然人、法人和非法人组织不得实施下列行为：」
-/
def check_54790fd5b64a_44 := review .prohibition 6
theorem rule_54790fd5b64a_44 (xs : List Item) :
    check_54790fd5b64a_44 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_54790fd5b64a_44 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_54790fd5b64a_44 (List.replicate 6 .no) = .clear := by decide
example : check_54790fd5b64a_44 (List.replicate 6 .unknown) = .pending := by decide
example : check_54790fd5b64a_44 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《徐州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92
原文
第二十一条　有下列情形之一的，可以申请大修剪、移植树木：
（一）城市公共基础设施建设需要的；
（二）对人身或者相关设施构成安全威胁的；
（三）严重影响相邻建筑物采光、通风或者行人及车辆通行的；
（四）法律、法规、技术规范等规定的其他情形。
符合前款情形且无移植价值的树木，可以申请砍伐。
列举情形之一 · 「有下列情形之一的，可以申请大修剪、移植树木：」
-/
def check_8d4a2f4ec2d1_21 := review .alternative 4
theorem rule_8d4a2f4ec2d1_21 (xs : List Item) :
    check_8d4a2f4ec2d1_21 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_8d4a2f4ec2d1_21 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_8d4a2f4ec2d1_21 (List.replicate 4 .no) = .clear := by decide
example : check_8d4a2f4ec2d1_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_8d4a2f4ec2d1_21 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文
第二条　本市行政区域内基础教育促进工作，适用本条例。
本条例所称基础教育，包括学前教育、义务教育、普通高中教育和特殊教育。
地域和事项 · 「本市行政区域内基础教育促进工作，适用本条例。」
-/
def domain_66676db82969_2 : Domain := ⟨"江苏省", "徐州市", "基础教育促进工作", false⟩
def check_66676db82969_2 := route domain_66676db82969_2
theorem rule_66676db82969_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_66676db82969_2 p c fact other = .included ↔ territory domain_66676db82969_2 p c ∧
    fact domain_66676db82969_2.subject = .yes ∧ (domain_66676db82969_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_66676db82969_2 p c fact other
example : check_66676db82969_2 "江苏省" "徐州市" (fun _ => .yes) .no = .included := by decide
example : check_66676db82969_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_66676db82969_2 "江苏省" "徐州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文
第十四条　市、县（市）、区机构编制管理机关应当会同教育主管部门，落实城乡统一的中小学教职工编制标准，根据教育发展需要，实行以县级为主、市域调剂、动态调整的教职工编制管理，合理核定教职工编制，动态调整教师总量。
教职工编制核定，应当符合下列规定：
（一）根据暑假后在校生人数每年核定一次中小学教职工编制；
（二）核定编制应当向小规模、寄宿制等学校倾斜，对乡村小规模学校、教学点，可以按照生师比和班师比相结合的方式调配编制；
（三）在年度编制计划内，优先保障紧缺教育教学专业学科教师补充，并安排招聘或者引进音乐、体育、美术、心理健康教育、综合实践等专职教师和校医；
（四）教师自然减员编制指标要用于新增教师，不得挤占、挪用、截留编制或者有编不补。
分项义务 · 「教职工编制核定，应当符合下列规定：」
-/
def check_66676db82969_14 := review .obligation 4
theorem rule_66676db82969_14 (xs : List Item) :
    check_66676db82969_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_66676db82969_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_66676db82969_14 (List.replicate 4 .yes) = .clear := by decide
example : check_66676db82969_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_66676db82969_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《徐州市堤坝管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc4b3e12741a
原文
第三条　本条例适用于本市行政区域内属市、县（市）、区、镇（街道）管理的堤坝。
地域和事项 · 「本条例适用于本市行政区域内属市、县（市）、区、镇（街道）管理的堤坝。」
-/
def domain_84b1cc281337_3 : Domain := ⟨"江苏省", "徐州市", "属市、县（市）、区、镇（街道）管理的堤坝", false⟩
def check_84b1cc281337_3 := route domain_84b1cc281337_3
theorem rule_84b1cc281337_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_84b1cc281337_3 p c fact other = .included ↔ territory domain_84b1cc281337_3 p c ∧
    fact domain_84b1cc281337_3.subject = .yes ∧ (domain_84b1cc281337_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_84b1cc281337_3 p c fact other
example : check_84b1cc281337_3 "江苏省" "徐州市" (fun _ => .yes) .no = .included := by decide
example : check_84b1cc281337_3 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_84b1cc281337_3 "江苏省" "徐州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《徐州市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d419d71336
原文
第二条　本条例适用于本市行政区域内的学前教育。
本条例所称学前教育是指对学龄前儿童实施的保育和教育。
本条例所称学前教育机构是指幼儿园、托儿所以及其他对学龄前儿童实施保育和教育的机构。
本条例所称学前教育设施是指学前教育机构使用的房屋、场地和其他配套设施。
地域和事项 · 「本条例适用于本市行政区域内的学前教育。」
-/
def domain_1c57a82d2139_2 : Domain := ⟨"江苏省", "徐州市", "的学前教育", false⟩
def check_1c57a82d2139_2 := route domain_1c57a82d2139_2
theorem rule_1c57a82d2139_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1c57a82d2139_2 p c fact other = .included ↔ territory domain_1c57a82d2139_2 p c ∧
    fact domain_1c57a82d2139_2.subject = .yes ∧ (domain_1c57a82d2139_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1c57a82d2139_2 p c fact other
example : check_1c57a82d2139_2 "江苏省" "徐州市" (fun _ => .yes) .no = .included := by decide
example : check_1c57a82d2139_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1c57a82d2139_2 "江苏省" "徐州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《徐州市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d419d71336
原文
第十一条　学前教育机构的固定场所和配套设施，应当符合下列要求：
（一）办学地点安全，周围无危险场所、无污染源，采光、通风条件良好，环境适宜；
（二）有符合学前教育设施建设标准的活动室、寝室、卫生间、盥洗室、保健室、办公用房和厨房；
（三）房屋、厨房及其配套设施符合消防安全、房屋安全和卫生标准；
（四）有取暖、降温、供水和必要的消毒等设施；
（五）有与其规模相适应并符合安全要求和学龄前儿童年龄特点的户外活动场地、游戏和体育活动设施及器械；
（六）有符合安全、卫生要求和学龄前儿童年龄特点的桌椅、床、玩具、教具、图书、乐器、玩具柜（架）及保证学龄前儿童学习、生活必需的其他设备和用品。
寄宿制学前教育机构应当有隔离室、浴室、教职工值班室。
分项义务 · 「学前教育机构的固定场所和配套设施，应当符合下列要求：」
-/
def check_1c57a82d2139_11 := review .obligation 6
theorem rule_1c57a82d2139_11 (xs : List Item) :
    check_1c57a82d2139_11 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_1c57a82d2139_11 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_1c57a82d2139_11 (List.replicate 6 .yes) = .clear := by decide
example : check_1c57a82d2139_11 (List.replicate 6 .unknown) = .pending := by decide
example : check_1c57a82d2139_11 (List.replicate 5 .no) = .wrongCount := by decide

/- 《徐州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f
原文
第十六条　生产经营单位的安全生产管理机构以及安全生产管理人员应当履行下列职责：
（一）对安全生产工作实施日常监督管理，督促落实安全生产规章制度和操作规程；
（二）组织开展安全生产风险辨识和评估、生产安全事故应急管理；
（三）督促设施、设备管理者和使用者定期进行安全检测、检验、检查；
（四）督促从业人员依法持证上岗、正确佩戴和使用劳动防护用品；
（五）法律、法规规定的其他职责。
分项义务 · 「生产经营单位的安全生产管理机构以及安全生产管理人员应当履行下列职责：」
-/
def check_5de143724a26_16 := review .obligation 5
theorem rule_5de143724a26_16 (xs : List Item) :
    check_5de143724a26_16 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_5de143724a26_16 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_5de143724a26_16 (List.replicate 5 .yes) = .clear := by decide
example : check_5de143724a26_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_5de143724a26_16 (List.replicate 4 .no) = .wrongCount := by decide

/- 《徐州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f
原文
第二十九条　粉尘爆炸危险场所的安全设施、条件和生产，应当符合下列要求：
（一）干式除尘系统，采用符合国家标准的泄爆、惰化或者抑爆等控爆措施；
（二）对铝镁等金属粉尘及木质粉尘的干式除尘系统，规范设置锁气卸灰装置；
（三）铝镁等金属粉尘应当采用负压方式除尘；其他粉尘受工艺条件限制采用正压吹送时，应当采取可靠的防范点燃源的措施；
（四）粉尘输送管道中存在火花等点火源时，设置火花探测与消除火花的装置；
（五）规范执行粉尘清扫制度，及时清理作业现场积尘；
（六）法律、法规和国家标准、行业标准规定的其他要求。
分项义务 · 「粉尘爆炸危险场所的安全设施、条件和生产，应当符合下列要求：」
-/
def check_5de143724a26_29 := review .obligation 6
theorem rule_5de143724a26_29 (xs : List Item) :
    check_5de143724a26_29 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5de143724a26_29 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5de143724a26_29 (List.replicate 6 .yes) = .clear := by decide
example : check_5de143724a26_29 (List.replicate 6 .unknown) = .pending := by decide
example : check_5de143724a26_29 (List.replicate 5 .no) = .wrongCount := by decide

/- 《徐州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f
原文
第三十五条　负有安全生产监督管理职责的部门应当依法对生产经营单位执行有关安全生产法律、法规和国家标准、行业标准或者地方标准的情况进行监督管理，并履行下列职责：
（一）建立安全生产监督管理和行政执法责任制，根据安全生产管理要求，制定安全生产年度监督检查计划；
（二）指导、监督、检查生产经营单位建立、健全和落实全员安全生产责任制，安全生产规章制度，事故防范、隐患排查和整改制度，重大危险源管理制度；
（三）对生产经营单位的安全生产情况组织检查，并根据检查情况分析安全生产形势，制定并落实有针对性的监督管理措施；
（四）构建安全风险分级管控和隐患排查治理双重预防工作机制，建立健全重大事故隐患挂牌督办机制，督促生产经营单位及时消除重大事故隐患；
（五）按照规定报告事故情况，依法组织或者参与由本级人民政府负责的事故调查处理，指导、协调有关应急救援工作，协助做好事故善后工作，督促落实事故处理的有关决定；
（六）建立安全生产专家库，为安全生产监督管理工作提供咨询、技术等服务；
（七）依法对涉及安全生产的事项实施行政许可和行政处罚；
（八）法律、法规规定的其他安全生产监督管理职责。
分项义务 · 「负有安全生产监督管理职责的部门应当依法对生产经营单位执行有关安全生产法律、法规和国家标准、行业标准或者地方标准的情况进行监督管理，并履行下列职责：」
-/
def check_5de143724a26_35 := review .obligation 8
theorem rule_5de143724a26_35 (xs : List Item) :
    check_5de143724a26_35 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_5de143724a26_35 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_5de143724a26_35 (List.replicate 8 .yes) = .clear := by decide
example : check_5de143724a26_35 (List.replicate 8 .unknown) = .pending := by decide
example : check_5de143724a26_35 (List.replicate 7 .no) = .wrongCount := by decide

/- 《徐州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f
原文
第三十六条　镇人民政府以及街道办事处，开发区管理委员会等地方人民政府派出机构应当履行下列职责：
（一）完善安全生产责任体系；
（二）发挥综合协调职能，督促所属机构按照相应的职责履行安全生产管理职能，指导村民委员会、居民委员会做好安全生产工作；
（三）监督、检查本辖区生产经营单位的安全生产状况，根据有关规定开展安全生产行政执法；
（四）发生生产安全事故时，应当按照规定向负有安全生产监督管理职责的部门和上一级人民政府报告，协助做好事故调查处理工作；
（五）法律、法规规定的其他职责。
分项义务 · 「镇人民政府以及街道办事处，开发区管理委员会等地方人民政府派出机构应当履行下列职责：」
-/
def check_5de143724a26_36 := review .obligation 5
theorem rule_5de143724a26_36 (xs : List Item) :
    check_5de143724a26_36 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_5de143724a26_36 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_5de143724a26_36 (List.replicate 5 .yes) = .clear := by decide
example : check_5de143724a26_36 (List.replicate 5 .unknown) = .pending := by decide
example : check_5de143724a26_36 (List.replicate 4 .no) = .wrongCount := by decide

/- 《徐州市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc520e274d7a
原文
第三条　本市行政区域内的工会劳动法律监督工作，适用本条例。
地域和事项 · 「本市行政区域内的工会劳动法律监督工作，适用本条例。」
-/
def domain_48f8df0f15a1_3 : Domain := ⟨"江苏省", "徐州市", "的工会劳动法律监督工作", false⟩
def check_48f8df0f15a1_3 := route domain_48f8df0f15a1_3
theorem rule_48f8df0f15a1_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_48f8df0f15a1_3 p c fact other = .included ↔ territory domain_48f8df0f15a1_3 p c ∧
    fact domain_48f8df0f15a1_3.subject = .yes ∧ (domain_48f8df0f15a1_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_48f8df0f15a1_3 p c fact other
example : check_48f8df0f15a1_3 "江苏省" "徐州市" (fun _ => .yes) .no = .included := by decide
example : check_48f8df0f15a1_3 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_48f8df0f15a1_3 "江苏省" "徐州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《徐州市市区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc61d6d954c9
原文
第二十一条　场内经营者应当遵守下列规定：
（一）依法办理相关证照，亮照、亮证经营；
（二）遵守农副产品准入制度，履行农副产品安全责任；
（三）使用与经营事项相适应、经检定合格的计量器具；
（四）按照规定建立农副产品进货查验记录制度，并保存进货的原始发票、凭证、产品质量合格证明；
（五）不得销售法律、法规禁止销售的农副产品；
（六）从事动物、动物产品经营或者提供加工服务的，应当符合动物疫病防控以及环境保护的相关要求；
（七）按照保证质量安全的要求销售和贮存食用农产品，并配备与之相适应的销售和贮存设施、设备；
（八）及时清理店铺范围内的垃圾、杂物、积水等，保持店铺卫生整洁、物品摆放整齐，不得乱泼污水、乱倒垃圾；
（九）依法明码标价经营；
（十）消费者要求提供购物凭证的，应当予以提供；
（十一）遵守农贸市场管理制度。
分项义务 · 「场内经营者应当遵守下列规定：」
-/
def check_43566d1db24d_21 := review .obligation 11
theorem rule_43566d1db24d_21 (xs : List Item) :
    check_43566d1db24d_21 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_43566d1db24d_21 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_43566d1db24d_21 (List.replicate 11 .yes) = .clear := by decide
example : check_43566d1db24d_21 (List.replicate 11 .unknown) = .pending := by decide
example : check_43566d1db24d_21 (List.replicate 10 .no) = .wrongCount := by decide

/- 《徐州市市区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc61d6d954c9
原文
第二十四条　市场监督管理、卫生健康、农业农村、城市管理等相关部门应当履行下列职责：
（一）公开市场监管的法律、法规、规章和有关的规范性文件以及本部门及其派出机构的名称、地址、电话等相关信息，并为公众查阅提供方便；
（二）建立“双随机、一公开”、投诉调查等制度，按照各自职责对农贸市场进行监管，定期将监管情况在农贸市场内予以公示。
分项义务 · 「市场监督管理、卫生健康、农业农村、城市管理等相关部门应当履行下列职责：」
-/
def check_43566d1db24d_24 := review .obligation 2
theorem rule_43566d1db24d_24 (xs : List Item) :
    check_43566d1db24d_24 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_43566d1db24d_24 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_43566d1db24d_24 (List.replicate 2 .yes) = .clear := by decide
example : check_43566d1db24d_24 (List.replicate 2 .unknown) = .pending := by decide
example : check_43566d1db24d_24 (List.replicate 1 .no) = .wrongCount := by decide

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
原文
第二十九条　有下列情形之一的，不得设置户外广告设施：
（一）妨碍车辆和行人通行、影响道路交通安全的；
（二）利用城市桥梁、立交桥的；
（三）利用行道树的；
（四）利用透景围墙、护栏、出入口闸门、道路隔离带的；
（五）危及建（构）筑物安全或者利用住宅、危房、违法建（构）筑物的；
（六）封闭、遮挡窗户、通风口或者产生热源等影响消防安全的；
（七）利用建（构）筑物顶部、玻璃幕墙、立柱和门、窗内外侧的；
（八）妨碍他人生产经营或者影响居民生活、影响他人对建（构）筑物使用权益的；
（九）公共空间、建（构）筑物及其他设施未规划户外广告设施的；
（十）法律、法规和容貌标准、技术规范、设置指引规定禁止设置的其他情形。
城市建成区不得设置大型立柱式户外广告设施。
列举情形之一 · 「有下列情形之一的，不得设置户外广告设施：」
-/
def check_8f2932b79cb1_29 := review .alternative 10
theorem rule_8f2932b79cb1_29 (xs : List Item) :
    check_8f2932b79cb1_29 xs = .matched ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 10 xs
example : check_8f2932b79cb1_29 (.yes :: List.replicate 9 .unknown) = .matched := by decide
example : check_8f2932b79cb1_29 (List.replicate 10 .no) = .clear := by decide
example : check_8f2932b79cb1_29 (List.replicate 10 .unknown) = .pending := by decide
example : check_8f2932b79cb1_29 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《徐州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807183a71c1b
原文
第二条　本市行政区域内建筑垃圾产生、收集、贮存、运输、利用、处置及其监督管理等活动，适用本条例。
本条例所称建筑垃圾，是指建设单位、施工单位新建、改建、扩建和拆除各类建筑物、构筑物、管网等，以及居民装饰装修房屋过程中产生的弃土、弃料和其他固体废物，主要分为工程渣土、工程泥浆、工程垃圾、拆除垃圾和装修垃圾等。
建筑垃圾中属于危险废物的，依照相关法律、法规的规定处理。
地域和事项 · 「本市行政区域内建筑垃圾产生、收集、贮存、运输、利用、处置及其监督管理等活动，适用本条例。」
-/
def domain_9489090903e0_2 : Domain := ⟨"江苏省", "徐州市", "建筑垃圾产生、收集、贮存、运输、利用、处置及其监督管理等活动", false⟩
def check_9489090903e0_2 := route domain_9489090903e0_2
theorem rule_9489090903e0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9489090903e0_2 p c fact other = .included ↔ territory domain_9489090903e0_2 p c ∧
    fact domain_9489090903e0_2.subject = .yes ∧ (domain_9489090903e0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9489090903e0_2 p c fact other
example : check_9489090903e0_2 "江苏省" "徐州市" (fun _ => .yes) .no = .included := by decide
example : check_9489090903e0_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9489090903e0_2 "江苏省" "徐州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《徐州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807183a71c1b
原文
第九条　建筑垃圾处置设施、场所应当符合下列规定：
（一）有与处理建筑垃圾规模相适应的分类、分拣、堆放和作业场地，硬化出入口道路；
（二）设置消防、排水、防扬散、防流失、防渗漏、封闭围挡、视频监控以及车辆冲洗等设施；
（三）配备称重、摊铺、碾压、消杀、除尘、照明等设备；
（四）建立健全环境卫生和安全管理制度并有效实施；
（五）编制封场绿化、复垦或者平整方案；
（六）法律、法规规定的其他要求。
建筑垃圾处置设施、场所不得接收生活垃圾、污泥、疏浚底泥、工业固体废物、农业固体废物和危险废物。
分项义务 · 「建筑垃圾处置设施、场所应当符合下列规定：」
-/
def check_9489090903e0_9 := review .obligation 6
theorem rule_9489090903e0_9 (xs : List Item) :
    check_9489090903e0_9 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_9489090903e0_9 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_9489090903e0_9 (List.replicate 6 .yes) = .clear := by decide
example : check_9489090903e0_9 (List.replicate 6 .unknown) = .pending := by decide
example : check_9489090903e0_9 (List.replicate 5 .no) = .wrongCount := by decide

/- 《徐州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807183a71c1b
原文
第十八条　装修垃圾管理责任人应当履行下列义务：
（一）按照规范设置装修垃圾贮存设施、场所，保持整洁，并采取措施防止扬尘污染；
（二）明确装修垃圾投放规范、投放时间、投放地点、监督投诉方式等事项；
（三）督促装修垃圾产生单位和个人按照规定投放，劝阻、制止违法投放行为，对不听劝阻的，及时报告环境卫生主管部门处理；
（四）将装修垃圾委托给经依法核准的建筑垃圾运输单位运输。
装修垃圾管理责任人确因客观条件限制无法设置装修垃圾贮存设施、场所的，应当告知所在地镇人民政府、街道办事处，由镇人民政府、街道办事处负责指定装修垃圾贮存设施、场所。
装修垃圾贮存设施、场所设置规范由市环境卫生主管部门按照环境卫生设施设置标准制定。
分项义务 · 「装修垃圾管理责任人应当履行下列义务：」
-/
def check_9489090903e0_18 := review .obligation 4
theorem rule_9489090903e0_18 (xs : List Item) :
    check_9489090903e0_18 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_9489090903e0_18 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_9489090903e0_18 (List.replicate 4 .yes) = .clear := by decide
example : check_9489090903e0_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_9489090903e0_18 (List.replicate 3 .no) = .wrongCount := by decide

/- 《徐州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807183a71c1b
原文
第二十二条　建筑垃圾综合利用企业处理建筑垃圾，应当遵守下列规定：
（一）在作业区域内按照设计方案、相关技术标准堆放建筑垃圾，不得超高超量堆放；
（二）制定并落实建筑垃圾分类、安全防护、水土保持、扬尘防治、消防安全等管理措施；
（三）建立生产质量管理体系，生产及产出应当符合国家和地方的产业政策、建材革新的有关规定以及产品质量标准。
建筑垃圾综合利用企业不得采用列入国家淘汰名录的技术、工艺和设备生产建筑垃圾综合利用产品。
分项义务 · 「建筑垃圾综合利用企业处理建筑垃圾，应当遵守下列规定：」
-/
def check_9489090903e0_22 := review .obligation 3
theorem rule_9489090903e0_22 (xs : List Item) :
    check_9489090903e0_22 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_9489090903e0_22 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_9489090903e0_22 (List.replicate 3 .yes) = .clear := by decide
example : check_9489090903e0_22 (List.replicate 3 .unknown) = .pending := by decide
example : check_9489090903e0_22 (List.replicate 2 .no) = .wrongCount := by decide

/- 《徐州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541
原文
第二十八条　经营快递业务的企业、快递从业人员应当遵守快递安全、快递服务等法律、法规和有关服务标准的规定，不得有下列行为：
（一）冒领、私拆、隐匿、毁弃、倒卖、扣留快件；
（二）非法检查快件；
（三）故意延误快件投递；
（四）擅自中止提供快件服务；
（五）以抛扔、踩踏等方式暴力分拣快件；
（六）法律、法规禁止的其他行为。
经营快递业务的企业不得相互串通操纵市场价格，损害其他经营快递业务的企业或者快递用户的合法权益；不得冒用他人名称、商标标识和企业标识。
分项禁止 · 「经营快递业务的企业、快递从业人员应当遵守快递安全、快递服务等法律、法规和有关服务标准的规定，不得有下列行为：」
-/
def check_6d93102ff9e3_28 := review .prohibition 6
theorem rule_6d93102ff9e3_28 (xs : List Item) :
    check_6d93102ff9e3_28 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_6d93102ff9e3_28 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_6d93102ff9e3_28 (List.replicate 6 .no) = .clear := by decide
example : check_6d93102ff9e3_28 (List.replicate 6 .unknown) = .pending := by decide
example : check_6d93102ff9e3_28 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
原文
第五条　市房屋安全行政主管部门负责本市房屋使用安全的统一指导和综合监督管理，履行下列职责：
（一）研究房屋使用安全管理工作的相关政策和标准；
（二）负责本市房屋使用安全、白蚁防治、危险房屋治理的监督检查；
（三）建立全市房屋使用安全信息管理平台；
（四）组织编制全市房屋使用安全应急预案；
（五）指导、服务和监督县（市）、区开展房屋使用安全管理工作；
（六）负责全市房屋安全鉴定单位、白蚁防治单位的行业管理；
（七）建立房屋安全鉴定专家库；
（八）法律、法规规定的其他职责。
市房屋安全行政主管部门所属的房屋安全管理机构和白蚁防治管理机构具体负责日常管理工作。
分项义务 · 「市房屋安全行政主管部门负责本市房屋使用安全的统一指导和综合监督管理，履行下列职责：」
-/
def check_63d14417e4a3_5 := review .obligation 8
theorem rule_63d14417e4a3_5 (xs : List Item) :
    check_63d14417e4a3_5 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_63d14417e4a3_5 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_63d14417e4a3_5 (List.replicate 8 .yes) = .clear := by decide
example : check_63d14417e4a3_5 (List.replicate 8 .unknown) = .pending := by decide
example : check_63d14417e4a3_5 (List.replicate 7 .no) = .wrongCount := by decide

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
原文
第六条　县（市）、区房屋安全行政主管部门负责辖区内房屋使用安全的指导和监督管理，履行下列职责：
（一）定期组织房屋使用安全检查，督促开展危险房屋巡查；
（二）组织、督促房屋使用安全责任人进行危险房屋治理，并负责解危备案工作；
（三）组织编制房屋使用安全应急预案，做好房屋使用安全应急处置工作；
（四）依法查处房屋使用安全违法行为；
（五）宣传房屋使用安全和白蚁防治知识；
（六）指导镇人民政府、街道办事处、居（村）民委员会、物业服务企业开展房屋使用安全管理、服务工作；
（七）法律、法规规定的其他职责。
分项义务 · 「县（市）、区房屋安全行政主管部门负责辖区内房屋使用安全的指导和监督管理，履行下列职责：」
-/
def check_63d14417e4a3_6 := review .obligation 7
theorem rule_63d14417e4a3_6 (xs : List Item) :
    check_63d14417e4a3_6 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_63d14417e4a3_6 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_63d14417e4a3_6 (List.replicate 7 .yes) = .clear := by decide
example : check_63d14417e4a3_6 (List.replicate 7 .unknown) = .pending := by decide
example : check_63d14417e4a3_6 (List.replicate 6 .no) = .wrongCount := by decide

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
原文
第十七条　申请房屋结构变动安全许可应当提交下列材料：
（一）行政许可申请书；
（二）申请人身份证明；
（三）房屋权属证明或者其他确认权利的有效证明，非房屋所有权人申请的，应当提交房屋所有权人同意的书面证明；
（四）涉及共有部分的，提交共有人同意的书面证明；
（五）房屋原设计单位或者其他具有相应资质的设计单位出具的房屋结构变动设计方案。
分项义务 · 「申请房屋结构变动安全许可应当提交下列材料：」
-/
def check_63d14417e4a3_17 := review .obligation 5
theorem rule_63d14417e4a3_17 (xs : List Item) :
    check_63d14417e4a3_17 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_63d14417e4a3_17 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_63d14417e4a3_17 (List.replicate 5 .yes) = .clear := by decide
example : check_63d14417e4a3_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_63d14417e4a3_17 (List.replicate 4 .no) = .wrongCount := by decide

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
原文
第二十七条　有下列情形之一，需继续使用房屋的，应当委托房屋安全鉴定单位进行房屋安全鉴定：
（一）超过设计使用年限的；
（二）地基基础或者结构构件出现明显下沉、裂缝、变形、损坏、腐蚀等异常情况的；
（三）因施工、堆物、撞击、爆炸、火灾等造成受损的；
（四）在农村宅基地上自建的房屋用于出租、改变用途，并且涉及公共安全的；
（五）其他需要进行安全鉴定的。
前款第一项、第二项、第四项、第五项鉴定由房屋使用安全责任人委托；第三项鉴定由事故责任人委托，无法确定事故责任人的由房屋使用安全责任人委托。
区分所有权的房屋，需要由房屋使用安全责任人委托鉴定的，由共有人共同委托；无法共同委托的，可以由房屋所在住宅小区业主委员会或者居（村）民委员会委托鉴定。房屋安全鉴定费用可以依法申请使用住宅专项维修资金。
房屋安全行政主管部门或者镇人民政府、街道办事处发现有本条第一款规定情形的房屋，应当及时通知房屋使用安全责任人或者事故责任人按照规定委托鉴定。
列举情形之一 · 「有下列情形之一，需继续使用房屋的，应当委托房屋安全鉴定单位进行房屋安全鉴定：」
-/
def check_63d14417e4a3_27 := review .alternative 5
theorem rule_63d14417e4a3_27 (xs : List Item) :
    check_63d14417e4a3_27 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_63d14417e4a3_27 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_63d14417e4a3_27 (List.replicate 5 .no) = .clear := by decide
example : check_63d14417e4a3_27 (List.replicate 5 .unknown) = .pending := by decide
example : check_63d14417e4a3_27 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《徐州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c
原文
第二条　本市行政区域内的扬尘污染防治及其监督管理，适用本条例。
地域和事项 · 「本市行政区域内的扬尘污染防治及其监督管理，适用本条例。」
-/
def domain_daf7360b461e_2 : Domain := ⟨"江苏省", "徐州市", "的扬尘污染防治及其监督管理", false⟩
def check_daf7360b461e_2 := route domain_daf7360b461e_2
theorem rule_daf7360b461e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_daf7360b461e_2 p c fact other = .included ↔ territory domain_daf7360b461e_2 p c ∧
    fact domain_daf7360b461e_2.subject = .yes ∧ (domain_daf7360b461e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_daf7360b461e_2 p c fact other
example : check_daf7360b461e_2 "江苏省" "徐州市" (fun _ => .yes) .no = .included := by decide
example : check_daf7360b461e_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_daf7360b461e_2 "江苏省" "徐州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《徐州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c
原文
第五条　市、县（市、区）人民政府负责本行政区域内的扬尘污染防治工作，履行下列职责：
（一）制定扬尘污染防治总体方案和年度计划，明确扬尘污染防治的目标和措施；
（二）建立扬尘污染防治统筹协调、长效管理、资金投入保障机制，协调处理扬尘污染防治工作中的重大问题；
（三）将扬尘污染防治工作纳入生态环境保护责任考核，建立健全扬尘污染防治监督检查、责任追究等制度。
开发区等各类园区的管理机构应当建立扬尘污染防治责任制度，协助人民政府有关部门或者按照授权依法做好管理区域内扬尘污染防治工作。
分项义务 · 「市、县（市、区）人民政府负责本行政区域内的扬尘污染防治工作，履行下列职责：」
-/
def check_daf7360b461e_5 := review .obligation 3
theorem rule_daf7360b461e_5 (xs : List Item) :
    check_daf7360b461e_5 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_daf7360b461e_5 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_daf7360b461e_5 (List.replicate 3 .yes) = .clear := by decide
example : check_daf7360b461e_5 (List.replicate 3 .unknown) = .pending := by decide
example : check_daf7360b461e_5 (List.replicate 2 .no) = .wrongCount := by decide

/- 《徐州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c
原文
第十三条　工程建设单位承担扬尘污染防治主体责任，应当采取下列措施：
（一）依法进行环境影响评价的建设项目，落实环境影响评价文件规定的扬尘污染防治措施；
（二）建设项目实行招标投标的，在招标文件中要求投标人制定扬尘污染防治方案，并列入评审内容；
（三）将扬尘污染防治费用作为不可竞争费用列入工程造价；
（四）在施工合同中明确施工单位的扬尘污染防治责任，督促施工单位落实防治措施；
（五）将扬尘污染防治内容纳入工程监理合同，监督监理单位按照法律法规规定和合同约定履行扬尘污染防治监理义务；
（六）对暂时不能开工的建设工地的裸露地面进行覆盖；超过三个月的，应当进行绿化、铺装或者遮盖。
分项义务 · 「工程建设单位承担扬尘污染防治主体责任，应当采取下列措施：」
-/
def check_daf7360b461e_13 := review .obligation 6
theorem rule_daf7360b461e_13 (xs : List Item) :
    check_daf7360b461e_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_daf7360b461e_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_daf7360b461e_13 (List.replicate 6 .yes) = .clear := by decide
example : check_daf7360b461e_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_daf7360b461e_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《徐州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c
原文
第十四条　工程施工单位承担扬尘污染防治直接责任，应当采取下列措施：
（一）遵守建设施工现场环境保护的规定，建立施工扬尘治理责任制；
（二）制定扬尘污染防治方案，其中从事房屋建筑、市政基础设施建设、河道整治以及建筑物拆除等施工单位，应当将方案向负责监督管理的主管部门备案；
（三）按照扬尘污染防治方案，落实扬尘污染防治措施；
（四）在施工工地出入口等显著位置公示扬尘污染防治措施、责任主体及负责人、扬尘监督管理主管部门、举报方式等信息，接受社会监督。
建设单位自行组织施工的，应当承担与施工单位同等的扬尘污染防治责任。
分项义务 · 「工程施工单位承担扬尘污染防治直接责任，应当采取下列措施：」
-/
def check_daf7360b461e_14 := review .obligation 4
theorem rule_daf7360b461e_14 (xs : List Item) :
    check_daf7360b461e_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_daf7360b461e_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_daf7360b461e_14 (List.replicate 4 .yes) = .clear := by decide
example : check_daf7360b461e_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_daf7360b461e_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《徐州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080728cc31c3b
原文
第二十九条　排水设施养护维修单位应当履行下列职责：
（一）建立巡查、检修等制度，按照国家规定对排水设施进行全面检查、维护、清疏，发现管道堵塞、污水外溢或者设施损坏、丢失等排水设施异常情况的，及时采取警示、围蔽、疏通、维修、导流等处理措施；
（二）制定突发事件应急预案，成立应急救援队伍，配备救援器材设备，定期组织演练和培训；
（三）在突发事件发生时启动应急预案，采取防护措施，组织抢修，并及时向排水行政主管部门和有关部门报告；
（四）依法应当履行的其他职责。
分项义务 · 「排水设施养护维修单位应当履行下列职责：」
-/
def check_a5a38bfea25f_29 := review .obligation 4
theorem rule_a5a38bfea25f_29 (xs : List Item) :
    check_a5a38bfea25f_29 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_a5a38bfea25f_29 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_a5a38bfea25f_29 (List.replicate 4 .yes) = .clear := by decide
example : check_a5a38bfea25f_29 (List.replicate 4 .unknown) = .pending := by decide
example : check_a5a38bfea25f_29 (List.replicate 3 .no) = .wrongCount := by decide

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文
第二条　本市行政区域内数据资源管理、流通交易、产业发展与应用、安全与保障等活动，适用本条例。
地域和事项 · 「本市行政区域内数据资源管理、流通交易、产业发展与应用、安全与保障等活动，适用本条例。」
-/
def domain_bbd1aecc70a7_2 : Domain := ⟨"江苏省", "徐州市", "数据资源管理、流通交易、产业发展与应用、安全与保障等活动", false⟩
def check_bbd1aecc70a7_2 := route domain_bbd1aecc70a7_2
theorem rule_bbd1aecc70a7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bbd1aecc70a7_2 p c fact other = .included ↔ territory domain_bbd1aecc70a7_2 p c ∧
    fact domain_bbd1aecc70a7_2.subject = .yes ∧ (domain_bbd1aecc70a7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bbd1aecc70a7_2 p c fact other
example : check_bbd1aecc70a7_2 "江苏省" "徐州市" (fun _ => .yes) .no = .included := by decide
example : check_bbd1aecc70a7_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bbd1aecc70a7_2 "江苏省" "徐州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《徐州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f86f4c70315
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
本条例所称文明行为，是指遵守宪法和法律、法规规定，体现社会主义核心价值观，符合社会主义道德要求，维护公序良俗，引领社会风尚，推动新时代社会文明进步的行为。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_ff3fe3fcde9a_2 : Domain := ⟨"江苏省", "徐州市", "的文明行为促进工作", false⟩
def check_ff3fe3fcde9a_2 := route domain_ff3fe3fcde9a_2
theorem rule_ff3fe3fcde9a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ff3fe3fcde9a_2 p c fact other = .included ↔ territory domain_ff3fe3fcde9a_2 p c ∧
    fact domain_ff3fe3fcde9a_2.subject = .yes ∧ (domain_ff3fe3fcde9a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ff3fe3fcde9a_2 p c fact other
example : check_ff3fe3fcde9a_2 "江苏省" "徐州市" (fun _ => .yes) .no = .included := by decide
example : check_ff3fe3fcde9a_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ff3fe3fcde9a_2 "江苏省" "徐州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文
第二条　本市行政区域内旅游资源保护开发，旅游业发展促进，旅游经营服务，旅游安全保障，旅游者的旅游活动以及相关监督管理，适用本条例。
地域和事项 · 「本市行政区域内旅游资源保护开发，旅游业发展促进，旅游经营服务，旅游安全保障，旅游者的旅游活动以及相关监督管理，适用本条例。」
-/
def domain_fd78f67ece92_2 : Domain := ⟨"江苏省", "徐州市", "旅游资源保护开发，旅游业发展促进，旅游经营服务，旅游安全保障，旅游者的旅游活动以及相关监督管理", false⟩
def check_fd78f67ece92_2 := route domain_fd78f67ece92_2
theorem rule_fd78f67ece92_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fd78f67ece92_2 p c fact other = .included ↔ territory domain_fd78f67ece92_2 p c ∧
    fact domain_fd78f67ece92_2.subject = .yes ∧ (domain_fd78f67ece92_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fd78f67ece92_2 p c fact other
example : check_fd78f67ece92_2 "江苏省" "徐州市" (fun _ => .yes) .no = .included := by decide
example : check_fd78f67ece92_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fd78f67ece92_2 "江苏省" "徐州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《徐州市无偿献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc5889bd7a60
原文
第二十一条　医疗机构应当严格执行血液管理制度，履行下列职责：
（一）科学、合理制定用血计划，并按时向采供血机构申报；
（二）核查采供血机构提供的血液及其成份，保证输血安全；
（三）临床用血应当符合临床输血指征；
（四）倡导患者家属参与互助献血；
（五）法律法规规定的其他职责。
分项义务 · 「医疗机构应当严格执行血液管理制度，履行下列职责：」
-/
def check_5990905d99be_21 := review .obligation 5
theorem rule_5990905d99be_21 (xs : List Item) :
    check_5990905d99be_21 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_5990905d99be_21 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_5990905d99be_21 (List.replicate 5 .yes) = .clear := by decide
example : check_5990905d99be_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_5990905d99be_21 (List.replicate 4 .no) = .wrongCount := by decide

/- 《徐州市景区土地和建筑物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6668f1564
原文
第二条　本条例适用于本市行政区域内景区土地和建筑物的规划、建设、保护、使用和管理。
本条例所称的景区包括风景名胜区、水利风景区以及其他景区。
其他景区名录由市、县（市）、区人民政府确定并向社会公布。
本条例所称的建筑物是指景区内人工建造的场所和物质结构，包括建筑物、构筑物及其他设施。
地域和事项 · 「本条例适用于本市行政区域内景区土地和建筑物的规划、建设、保护、使用和管理。」
-/
def domain_60a15d8de365_2 : Domain := ⟨"江苏省", "徐州市", "景区土地和建筑物的规划、建设、保护、使用和管理", false⟩
def check_60a15d8de365_2 := route domain_60a15d8de365_2
theorem rule_60a15d8de365_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_60a15d8de365_2 p c fact other = .included ↔ territory domain_60a15d8de365_2 p c ∧
    fact domain_60a15d8de365_2.subject = .yes ∧ (domain_60a15d8de365_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_60a15d8de365_2 p c fact other
example : check_60a15d8de365_2 "江苏省" "徐州市" (fun _ => .yes) .no = .included := by decide
example : check_60a15d8de365_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_60a15d8de365_2 "江苏省" "徐州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《徐州市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b731fce8104ad
原文
第二条　本市行政区域内从事档案的收集、整理、保护和利用及其监督管理活动，适用本条例。
本条例所称档案，是指过去和现在的机关、团体、企业事业单位和其他组织以及个人从事经济、政治、文化、社会、生态文明、军事、外事、科技等方面活动直接形成的对国家和社会具有保存价值的各种文字、图表、声像等不同形式的历史记录。
地域和事项 · 「本市行政区域内从事档案的收集、整理、保护和利用及其监督管理活动，适用本条例。」
-/
def domain_e55ba3290d47_2 : Domain := ⟨"江苏省", "徐州市", "从事档案的收集、整理、保护和利用及其监督管理活动", false⟩
def check_e55ba3290d47_2 := route domain_e55ba3290d47_2
theorem rule_e55ba3290d47_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e55ba3290d47_2 p c fact other = .included ↔ territory domain_e55ba3290d47_2 p c ∧
    fact domain_e55ba3290d47_2.subject = .yes ∧ (domain_e55ba3290d47_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e55ba3290d47_2 p c fact other
example : check_e55ba3290d47_2 "江苏省" "徐州市" (fun _ => .yes) .no = .included := by decide
example : check_e55ba3290d47_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e55ba3290d47_2 "江苏省" "徐州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《徐州市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b731fce8104ad
原文
第六条　市、县（市、区）人民政府应当按照国家规范要求建设综合档案馆馆库。综合档案馆馆库未达到规范要求的，本级人民政府应当采取整改措施，限期达到要求。
综合档案馆是地方国家档案馆，依法履行下列职责：
（一）收集和管理本级国家机关、政党、社会团体和其他组织及其所属机构形成的档案，本级分管范围内各历史时期的档案和有关资料；
（二）按照规定整理、保管档案，开展档案信息化建设；
（三）依法向社会开放档案，并采取各种形式研究、开发档案资源，为社会各方面利用档案资源提供服务；
（四）开展档案宣传教育，发挥爱国主义教育和历史文化教育功能；
（五）法律、法规规定的其他职责。
分项义务 · 「综合档案馆是地方国家档案馆，依法履行下列职责：」
-/
def check_e55ba3290d47_6 := review .obligation 5
theorem rule_e55ba3290d47_6 (xs : List Item) :
    check_e55ba3290d47_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_e55ba3290d47_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_e55ba3290d47_6 (List.replicate 5 .yes) = .clear := by decide
example : check_e55ba3290d47_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_e55ba3290d47_6 (List.replicate 4 .no) = .wrongCount := by decide

/- 《徐州市水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073c7830f7e
原文
第二条　本市行政区域内的水路交通运输及其监督管理，适用本条例。
本条例所称水路交通运输，包括航道、港口的规划、建设、养护和保护，港口经营和水路运输经营，水路交通安全管理等活动。
地域和事项 · 「本市行政区域内的水路交通运输及其监督管理，适用本条例。」
-/
def domain_ce61188afabf_2 : Domain := ⟨"江苏省", "徐州市", "的水路交通运输及其监督管理", false⟩
def check_ce61188afabf_2 := route domain_ce61188afabf_2
theorem rule_ce61188afabf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ce61188afabf_2 p c fact other = .included ↔ territory domain_ce61188afabf_2 p c ∧
    fact domain_ce61188afabf_2.subject = .yes ∧ (domain_ce61188afabf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ce61188afabf_2 p c fact other
example : check_ce61188afabf_2 "江苏省" "徐州市" (fun _ => .yes) .no = .included := by decide
example : check_ce61188afabf_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ce61188afabf_2 "江苏省" "徐州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《徐州市水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073c7830f7e
原文
第十六条　拆除与航道有关的工程，施工单位应当及时清除影响航道通航条件的残留物。
确因无法清除残留的水中墩柱等基础顶标高应当符合下列规定：
（一）五级以上航道不得小于航道发展规划技术等级河底标高以下二米；
（二）六级以下航道不得小于航道发展规划技术等级河底标高以下一米。
实际河底标高低于航道发展规划技术等级河底标高的，以实际河底标高为准。
分项义务 · 「确因无法清除残留的水中墩柱等基础顶标高应当符合下列规定：」
-/
def check_ce61188afabf_16 := review .obligation 2
theorem rule_ce61188afabf_16 (xs : List Item) :
    check_ce61188afabf_16 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_ce61188afabf_16 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_ce61188afabf_16 (List.replicate 2 .yes) = .clear := by decide
example : check_ce61188afabf_16 (List.replicate 2 .unknown) = .pending := by decide
example : check_ce61188afabf_16 (List.replicate 1 .no) = .wrongCount := by decide

/- 《徐州市水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073c7830f7e
原文
第十九条　港口经营人不得有下列行为：
（一）超过船舶、车辆载货定额配载货物；
（二）未按照码头泊位性质和功能接靠船舶或者超过码头靠泊等级接靠船舶，但接靠满足相关条件的减载船舶除外。
分项禁止 · 「港口经营人不得有下列行为：」
-/
def check_ce61188afabf_19 := review .prohibition 2
theorem rule_ce61188afabf_19 (xs : List Item) :
    check_ce61188afabf_19 xs = .prohibited ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 2 xs
example : check_ce61188afabf_19 (.yes :: List.replicate 1 .unknown) = .prohibited := by decide
example : check_ce61188afabf_19 (List.replicate 2 .no) = .clear := by decide
example : check_ce61188afabf_19 (List.replicate 2 .unknown) = .pending := by decide
example : check_ce61188afabf_19 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《徐州市河湖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1
原文
第十三条　市、县（市）、区河长湖长主要履行下列职责：
（一）落实上级河长湖长、本级总河长部署的工作；
（二）对所负责河湖进行常规巡查，发现问题的，责成责任单位予以整改；
（三）组织审定所负责河湖的管理保护方案和部门责任清单，并督促实施；
（四）推进建立区域间联防联治机制、部门间协调联动机制，协调跨区域、跨部门的河湖管理和保护工作；
（五）组织开展所负责河湖突出问题专项整治，协调解决整治中出现的问题。
分项义务 · 「市、县（市）、区河长湖长主要履行下列职责：」
-/
def check_1e49854159e3_13 := review .obligation 5
theorem rule_1e49854159e3_13 (xs : List Item) :
    check_1e49854159e3_13 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_1e49854159e3_13 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_1e49854159e3_13 (List.replicate 5 .yes) = .clear := by decide
example : check_1e49854159e3_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_1e49854159e3_13 (List.replicate 4 .no) = .wrongCount := by decide

/- 《徐州市河湖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1
原文
第十四条　镇（街道）河长湖长履行下列职责：
（一）落实上级河长湖长、本级总河长交办工作；
（二）对所负责河湖进行经常性巡查，发现问题的，立即组织整改；
（三）配合做好所负责河湖突出问题专项整治；
（四）对需要由上一级河长湖长或者相关部门解决的问题及时报告。
村级河长湖长可以组织开展河湖日常巡查和保护宣传，督促村民、居民维护河湖清洁，对发现的涉河湖违法行为进行劝阻、报告。
分项义务 · 「镇（街道）河长湖长履行下列职责：」
-/
def check_1e49854159e3_14 := review .obligation 4
theorem rule_1e49854159e3_14 (xs : List Item) :
    check_1e49854159e3_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_1e49854159e3_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_1e49854159e3_14 (List.replicate 4 .yes) = .clear := by decide
example : check_1e49854159e3_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_1e49854159e3_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文
第二条　本条例适用于本市行政区域内的防火、灭火和相关应急救援工作。
地域和事项 · 「本条例适用于本市行政区域内的防火、灭火和相关应急救援工作。」
-/
def domain_87418de26d2b_2 : Domain := ⟨"江苏省", "徐州市", "的防火、灭火和相关应急救援工作", false⟩
def check_87418de26d2b_2 := route domain_87418de26d2b_2
theorem rule_87418de26d2b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_87418de26d2b_2 p c fact other = .included ↔ territory domain_87418de26d2b_2 p c ∧
    fact domain_87418de26d2b_2.subject = .yes ∧ (domain_87418de26d2b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_87418de26d2b_2 p c fact other
example : check_87418de26d2b_2 "江苏省" "徐州市" (fun _ => .yes) .no = .included := by decide
example : check_87418de26d2b_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_87418de26d2b_2 "江苏省" "徐州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文
第四条　市、县（市）、区人民政府消防救援机构履行下列工作职责：
（一）负责所属国家综合性消防救援队伍建设、管理和指挥调度；
（二）按照规定负责政府专职消防救援队伍人员管理、力量调度、现场指挥和执勤训练，对单位专职消防队和志愿消防队进行业务指导；
（三）组织开展城乡综合性消防救援，按照规定参与森林、内河火灾扑救和抢险救援、特种灾害事故救援；
（四）依法承担消防安全综合监督管理职责，组织开展火灾预防、消防监督执法、消防宣传教育以及火灾事故调查处理相关工作；
（五）法律、法规、规章规定的其他工作职责。
公安派出所按照国家、省和市的规定负责日常消防监督检查、消防安全宣传教育以及其他消防安全工作。
市、县（市）、区人民政府有关部门应当按照管行业必须管安全、管业务必须管安全、管生产经营必须管安全的要求，在各自职责范围内做好本行业、本领域的消防安全工作。
分项义务 · 「市、县（市）、区人民政府消防救援机构履行下列工作职责：」
-/
def check_87418de26d2b_4 := review .obligation 5
theorem rule_87418de26d2b_4 (xs : List Item) :
    check_87418de26d2b_4 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_87418de26d2b_4 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_87418de26d2b_4 (List.replicate 5 .yes) = .clear := by decide
example : check_87418de26d2b_4 (List.replicate 5 .unknown) = .pending := by decide
example : check_87418de26d2b_4 (List.replicate 4 .no) = .wrongCount := by decide

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文
第二十三条　淮海战役红色资源保护责任人应当履行下列职责：
（一）落实分类分级保护要求；
（二）开展保养、维护和修缮、修复；
（三）采取日常巡查、防火、防盗、防损坏等安全措施；
（四）发现重大险情或者隐患，立即向有关部门和单位报告并采取相应抢救保护措施；
（五）配合有关部门和单位进行监督检查、维修、宣传；
（六）法律、法规规定的其他职责。
分项义务 · 「淮海战役红色资源保护责任人应当履行下列职责：」
-/
def check_735915ceab09_23 := review .obligation 6
theorem rule_735915ceab09_23 (xs : List Item) :
    check_735915ceab09_23 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_735915ceab09_23 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_735915ceab09_23 (List.replicate 6 .yes) = .clear := by decide
example : check_735915ceab09_23 (List.replicate 6 .unknown) = .pending := by decide
example : check_735915ceab09_23 (List.replicate 5 .no) = .wrongCount := by decide

/- 《徐州市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cad1680b3b
原文
第十七条　禁止吸烟的公共场所的所在单位应当履行下列职责：
（一）建立健全公共场所禁止吸烟的管理责任制度；
（二）在禁止吸烟的公共场所设置明显统一的禁止吸烟标志；
（三）做好公共场所禁止吸烟的宣传教育工作；
（四）负责禁止吸烟的公共场所的日常管理工作。
分项义务 · 「禁止吸烟的公共场所的所在单位应当履行下列职责：」
-/
def check_e049e6c4dd10_17 := review .obligation 4
theorem rule_e049e6c4dd10_17 (xs : List Item) :
    check_e049e6c4dd10_17 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e049e6c4dd10_17 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e049e6c4dd10_17 (List.replicate 4 .yes) = .clear := by decide
example : check_e049e6c4dd10_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_e049e6c4dd10_17 (List.replicate 3 .no) = .wrongCount := by decide

/- 《徐州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160
原文
第二条　本市行政区域内生活垃圾的源头减量、投放、收集、运输、处置、资源化利用及其监督管理等活动，适用本条例。
本条例所称的生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物。
地域和事项 · 「本市行政区域内生活垃圾的源头减量、投放、收集、运输、处置、资源化利用及其监督管理等活动，适用本条例。」
-/
def domain_ccf36245318f_2 : Domain := ⟨"江苏省", "徐州市", "生活垃圾的源头减量、投放、收集、运输、处置、资源化利用及其监督管理等活动", false⟩
def check_ccf36245318f_2 := route domain_ccf36245318f_2
theorem rule_ccf36245318f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ccf36245318f_2 p c fact other = .included ↔ territory domain_ccf36245318f_2 p c ∧
    fact domain_ccf36245318f_2.subject = .yes ∧ (domain_ccf36245318f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ccf36245318f_2 p c fact other
example : check_ccf36245318f_2 "江苏省" "徐州市" (fun _ => .yes) .no = .included := by decide
example : check_ccf36245318f_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ccf36245318f_2 "江苏省" "徐州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《徐州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160
原文
第二十四条　管理责任人应当履行下列义务：
（一）建立生活垃圾分类投放日常管理制度，公示生活垃圾的投放地点、投放方式等分类投放要求；
（二）按照相关规范设置生活垃圾分类收集容器、收集设施并保持生活垃圾分类收集容器、收集设施完好及周边环境整洁；
（三）开展生活垃圾分类宣传，对生活垃圾分类投放行为进行指导、监督；
（四）督促投放人准确分类并投入指定的生活垃圾分类收集容器或者收集场所；
（五）劝告、制止不符合生活垃圾分类投放规定的行为，对仍不按照规定分类投放的，报告环境卫生主管部门处理；
（六）将责任区内生活垃圾的种类、数量、运输单位等情况录入生活垃圾管理信息系统；
（七）将已分类的生活垃圾分别交由具备条件的单位收集、运输；
（八）法律、法规规定的其他义务。
分项义务 · 「管理责任人应当履行下列义务：」
-/
def check_ccf36245318f_24 := review .obligation 8
theorem rule_ccf36245318f_24 (xs : List Item) :
    check_ccf36245318f_24 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_ccf36245318f_24 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_ccf36245318f_24 (List.replicate 8 .yes) = .clear := by decide
example : check_ccf36245318f_24 (List.replicate 8 .unknown) = .pending := by decide
example : check_ccf36245318f_24 (List.replicate 7 .no) = .wrongCount := by decide

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文
第二条　本市行政区域内电梯的制造、安装、改造、修理、销售、使用、维护保养、检验、检测及其监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内电梯的制造、安装、改造、修理、销售、使用、维护保养、检验、检测及其监督管理活动，适用本条例。」
-/
def domain_5df0436db855_2 : Domain := ⟨"江苏省", "徐州市", "电梯的制造、安装、改造、修理、销售、使用、维护保养、检验、检测及其监督管理活动", false⟩
def check_5df0436db855_2 := route domain_5df0436db855_2
theorem rule_5df0436db855_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5df0436db855_2 p c fact other = .included ↔ territory domain_5df0436db855_2 p c ∧
    fact domain_5df0436db855_2.subject = .yes ∧ (domain_5df0436db855_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5df0436db855_2 p c fact other
example : check_5df0436db855_2 "江苏省" "徐州市" (fun _ => .yes) .no = .included := by decide
example : check_5df0436db855_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5df0436db855_2 "江苏省" "徐州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文
第九条　建设工程安装电梯的，建设单位应当履行下列义务：
（一）委托具有相应资质的单位设计涉及使用电梯的建筑结构，并符合电梯井道、导轨支架预埋以及急救等电梯安装、使用的特殊要求；
（二）选购符合安全技术规范要求的电梯，保证电梯的选型、配置及备用电源的要求与建筑结构、使用需求相适应，保障安全、急救、消防、无障碍通行等功能；
（三）将电梯制造、维护保养、销售单位信用情况以及产品性能、售后服务能力、质量保证承诺、应急救援能力等作为电梯采购和招标的条件。
分项义务 · 「建设工程安装电梯的，建设单位应当履行下列义务：」
-/
def check_5df0436db855_9 := review .obligation 3
theorem rule_5df0436db855_9 (xs : List Item) :
    check_5df0436db855_9 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_5df0436db855_9 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_5df0436db855_9 (List.replicate 3 .yes) = .clear := by decide
example : check_5df0436db855_9 (List.replicate 3 .unknown) = .pending := by decide
example : check_5df0436db855_9 (List.replicate 2 .no) = .wrongCount := by decide

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文
第二十五条　乘客应当遵守电梯安全注意事项，服从有关工作人员的指挥，不得实施下列行为：
（一）违反电梯安全警示标志操作电梯；
（二）采用非安全手段开启电梯层门；
（三）拆除、破坏电梯的安全警示标志、特种设备使用标志、统一应急救援标识、报警装置和电梯零部件；
（四）其他影响电梯安全运行的行为。
学龄前儿童应当在成年人陪同下乘用电梯。
分项禁止 · 「乘客应当遵守电梯安全注意事项，服从有关工作人员的指挥，不得实施下列行为：」
-/
def check_5df0436db855_25 := review .prohibition 4
theorem rule_5df0436db855_25 (xs : List Item) :
    check_5df0436db855_25 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_5df0436db855_25 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_5df0436db855_25 (List.replicate 4 .no) = .clear := by decide
example : check_5df0436db855_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_5df0436db855_25 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《徐州市老年教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd75711c3f
原文
第二条　本条例适用于本市行政区域内的老年教育。
本条例所称老年教育，是指对六十周岁以上公民实施的非学历教育。
本条例所称老年教育机构，是指面向社会招生，以老年人为受教育主体，从事非学历教育的老年学校（大学）等组织。
地域和事项 · 「本条例适用于本市行政区域内的老年教育。」
-/
def domain_b254fc823888_2 : Domain := ⟨"江苏省", "徐州市", "的老年教育", false⟩
def check_b254fc823888_2 := route domain_b254fc823888_2
theorem rule_b254fc823888_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b254fc823888_2 p c fact other = .included ↔ territory domain_b254fc823888_2 p c ∧
    fact domain_b254fc823888_2.subject = .yes ∧ (domain_b254fc823888_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b254fc823888_2 p c fact other
example : check_b254fc823888_2 "江苏省" "徐州市" (fun _ => .yes) .no = .included := by decide
example : check_b254fc823888_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b254fc823888_2 "江苏省" "徐州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《徐州市老年教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd75711c3f
原文
第十条　设立老年教育机构应当具备下列条件：
（一）有组织机构和章程；
（二）有教学和工作人员；
（三）有教学场所及设施、设备等；
（四）有办学经费来源。
老年教育机构的名称应当注明老年字样。
分项义务 · 「设立老年教育机构应当具备下列条件：」
-/
def check_b254fc823888_10 := review .obligation 4
theorem rule_b254fc823888_10 (xs : List Item) :
    check_b254fc823888_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b254fc823888_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b254fc823888_10 (List.replicate 4 .yes) = .clear := by decide
example : check_b254fc823888_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_b254fc823888_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《徐州市老年教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd75711c3f
原文
第十六条　老年教育机构应当履行下列义务：
（一）贯彻执行《中华人民共和国教育法》、《中华人民共和国老年人权益保障法》及其他有关法律、法规；
（二）接受相关部门的管理、指导，接受学员及社会各界的监督；
（三）依据老年人的心理、生理特点，合理配置教育资源和教育设施；
（四）执行教育规划与教学计划，保证教学质量；
（五）选编教材内容应当健康向上；
（六）维护学员、教学和工作人员的合法权益；
（七）探索老年教育的规律、内容和方法；
（八）向物价部门办理收费许可证，公示收费项目和收费标准。
分项义务 · 「老年教育机构应当履行下列义务：」
-/
def check_b254fc823888_16 := review .obligation 8
theorem rule_b254fc823888_16 (xs : List Item) :
    check_b254fc823888_16 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_b254fc823888_16 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_b254fc823888_16 (List.replicate 8 .yes) = .clear := by decide
example : check_b254fc823888_16 (List.replicate 8 .unknown) = .pending := by decide
example : check_b254fc823888_16 (List.replicate 7 .no) = .wrongCount := by decide

/- 《徐州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6529fce00b6
原文
第二条　本市行政区域内的节约用水及其监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内的节约用水及其监督管理活动，适用本条例。」
-/
def domain_0ff0dd7d5023_2 : Domain := ⟨"江苏省", "徐州市", "的节约用水及其监督管理活动", false⟩
def check_0ff0dd7d5023_2 := route domain_0ff0dd7d5023_2
theorem rule_0ff0dd7d5023_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0ff0dd7d5023_2 p c fact other = .included ↔ territory domain_0ff0dd7d5023_2 p c ∧
    fact domain_0ff0dd7d5023_2.subject = .yes ∧ (domain_0ff0dd7d5023_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0ff0dd7d5023_2 p c fact other
example : check_0ff0dd7d5023_2 "江苏省" "徐州市" (fun _ => .yes) .no = .included := by decide
example : check_0ff0dd7d5023_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0ff0dd7d5023_2 "江苏省" "徐州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《徐州市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4153c1332
原文
第二条　本条例适用于本市行政区域内的行政执法监督工作。
本条例所称行政执法，是指行政机关及法律、法规授权组织，为实施法律、法规、规章而制定规范性文件或者针对特定的行政管理相对人作出的具体行政行为。
本条例所称行政执法监督，是指上级行政机关对下级行政机关，各级行政机关对所属工作机构的行政执法工作进行督促、检查、指导、处理的活动。
行政监察、审计机关从事的监督活动，依照有关监察、审计的法律法规执行。
地域和事项 · 「本条例适用于本市行政区域内的行政执法监督工作。」
-/
def domain_e3947e19bafc_2 : Domain := ⟨"江苏省", "徐州市", "的行政执法监督工作", false⟩
def check_e3947e19bafc_2 := route domain_e3947e19bafc_2
theorem rule_e3947e19bafc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e3947e19bafc_2 p c fact other = .included ↔ territory domain_e3947e19bafc_2 p c ∧
    fact domain_e3947e19bafc_2.subject = .yes ∧ (domain_e3947e19bafc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e3947e19bafc_2 p c fact other
example : check_e3947e19bafc_2 "江苏省" "徐州市" (fun _ => .yes) .no = .included := by decide
example : check_e3947e19bafc_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e3947e19bafc_2 "江苏省" "徐州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《徐州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
原文
第二十七条　市交通运输主管部门履行下列职责：
（一）制定轨道交通服务规范；
（二）制定轨道交通乘客守则；
（三）制定并组织实施轨道交通沿线各站点公交线路接驳换乘方案；
（四）对轨道交通服务质量进行监督和考核，并向社会公布；
（五）监督轨道交通经营单位履行安全运营责任；
（六）受理公众对轨道交通经营单位的投诉；
（七）依法查处轨道交通运营管理中的违法行为；
（八）法律、法规规定的其他职责。
分项义务 · 「市交通运输主管部门履行下列职责：」
-/
def check_9394495c249c_27 := review .obligation 8
theorem rule_9394495c249c_27 (xs : List Item) :
    check_9394495c249c_27 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_9394495c249c_27 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_9394495c249c_27 (List.replicate 8 .yes) = .clear := by decide
example : check_9394495c249c_27 (List.replicate 8 .unknown) = .pending := by decide
example : check_9394495c249c_27 (List.replicate 7 .no) = .wrongCount := by decide

/- 《徐州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
原文
第二十八条　轨道交通经营单位应当建立健全运营管理制度，履行下列职责：
（一）保障轨道交通运营安全；
（二）执行轨道交通服务规范，保证客运服务质量；
（三）对轨道交通设施进行维护、保养和定期检查；
（四）按照规定对从业人员进行教育、培训、审查、考核；
（五）按照规定设置各类安全、消防等引导标识，设置安全、消防、防汛、防爆、防护监视、救援等器材和设备，定期检查、维护，保持出入口、通道畅通；
（六）落实卫生管理措施，保持车站、车厢等公共场所整洁卫生；
（七）按照生态环境保护标准，采取防噪声、防振动措施，降低列车运营时对周边环境的影响；
（八）维护车站和列车内秩序，及时制止违法、违规行为；
（九）使用安全监控设施，应当保护乘客的隐私；
（十）向社会公布服务热线和平台，受理咨询和投诉，并依法处理；
（十一）法律、法规规定的其他职责。
轨道交通经营单位应当设置安全检查设施，按照有关标准和操作规范，对乘客及其携带的物品进行安全检查。乘客拒不配合的，轨道交通经营单位可以拒绝其进站乘车，并报告公安机关。
分项义务 · 「轨道交通经营单位应当建立健全运营管理制度，履行下列职责：」
-/
def check_9394495c249c_28 := review .obligation 11
theorem rule_9394495c249c_28 (xs : List Item) :
    check_9394495c249c_28 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_9394495c249c_28 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_9394495c249c_28 (List.replicate 11 .yes) = .clear := by decide
example : check_9394495c249c_28 (List.replicate 11 .unknown) = .pending := by decide
example : check_9394495c249c_28 (List.replicate 10 .no) = .wrongCount := by decide

/- 《徐州市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807214c50f65
原文
第十七条　骆马湖湖区禁止下列行为：
（一）新设排污口；
（二）偷排、漏排水污染物；
（三）在水体清洗装贮过油类、有毒污染物的船舶、车辆或者容器；
（四）向水体倾倒船舶垃圾或者排放船舶的残油、废油；
（五）向水体排放、倾倒油类、酸液、碱液、剧毒废液、工业废渣、城镇垃圾、可溶性剧毒废渣或者在湖滩地、堤防、护堤地堆放、贮存固体废物和其他污染物；
（六）设置住家船或者水上餐饮设施；
（七）圈圩养殖，未经批准从事网围、网箱养殖，或者违反规定投饵养殖；
（八）未依法取得捕捞许可证擅自进行捕捞，在骆马湖国家级水产种质资源保护区等禁捕区内进行捕捞，或者使用炸鱼、毒鱼、电鱼等破坏渔业资源和渔业水域生态环境的方法进行捕捞；
（九）围湖造地；
（十）非法开采砂石；
（十一）未经批准采伐、移植水源涵养林、护岸林或者破坏护坡护岸植被；
（十二）非法建设建筑物、构筑物；
（十三）乘船、筏、艇等进入水体垂钓，或者在禁钓区垂钓；
（十四）法律、法规规定的其他危害水环境的行为。
市人民政府、相关县级人民政府应当划定禁钓区，并向社会公布。
分项禁止 · 「骆马湖湖区禁止下列行为：」
-/
def check_1933e621584d_17 := review .prohibition 14
theorem rule_1933e621584d_17 (xs : List Item) :
    check_1933e621584d_17 xs = .prohibited ↔ xs.length = 14 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 14 xs
example : check_1933e621584d_17 (.yes :: List.replicate 13 .unknown) = .prohibited := by decide
example : check_1933e621584d_17 (List.replicate 14 .no) = .clear := by decide
example : check_1933e621584d_17 (List.replicate 14 .unknown) = .pending := by decide
example : check_1933e621584d_17 (List.replicate 13 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
