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

/- 《成都市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153091a54334d
原文
第二十五条　电动自行车、电动摩托车以及电力驱动三轮车等车辆及其蓄电池的停放和充电应当遵守下列规定：
（一）禁止在建筑物的公共门厅、疏散通道、安全出口、楼梯间停放或者充电；
（二）禁止进入电梯轿厢；
（三）禁止违反安全用电要求私拉乱接电线、插座充电；
（四）禁止在住宅区建筑和公共建筑的室内区域停放或者充电，但按照有关标准设置的集中停放、充电场所除外；
（五）法律、法规的其他禁止性规定。
镇人民政府、街道办事处应当指导村（居）民委员会加强对电动自行车、电动摩托车以及电力驱动三轮车等安全停放、规范充电的宣传引导，协助做好隐患排查工作。
电动汽车停放及充电，应当遵守国家和四川省、本市有关消防安全要求。
分项义务 · 「电动自行车、电动摩托车以及电力驱动三轮车等车辆及其蓄电池的停放和充电应当遵守下列规定：」
-/
def check_1fe73089caaf_25 := review .obligation 5
theorem rule_1fe73089caaf_25 (xs : List Item) :
    check_1fe73089caaf_25 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_1fe73089caaf_25 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_1fe73089caaf_25 (List.replicate 5 .yes) = .clear := by decide
example : check_1fe73089caaf_25 (List.replicate 5 .unknown) = .pending := by decide
example : check_1fe73089caaf_25 (List.replicate 4 .no) = .wrongCount := by decide

/- 《成都市清真食品管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881863b3abd
原文
第五条　生产、经营清真食品的，应当具备下列条件：
（一）企业的主要经营管理者中至少有一名是食用清真食品的少数民族人员，企业的采购、制作、仓库管理、屠宰等主要岗位的从业人员当中有一定比例的食用清真食品的少数民族人员，个体工商户的业主是食用清真食品的少数民族人员；
（二）用于生产、加工清真食品的原辅料或者制成品以及牛、羊等畜禽的屠宰，应当符合食用清真食品的少数民族风俗习惯；
（三）用于生产、加工、计量、包装、贮存、运输、销售清真食品的用具、器皿、设备等以及生产、经营场地应当保证专用；
（四）在非专营清真食品的区域内，清真食品的摊位、柜台应当与清真禁忌食品或者物品的摊位、柜台保持适当距离或者设置明显有效的隔离设施；
（五）清真食品的生产、加工、包装、标签、产品说明书和广告宣传等制作的图案、字样、内容应当符合食用清真食品的少数民族风俗习惯；
（六）法律、法规规定的其他条件。
前款第一项规定中的食用清真食品的少数民族从业人员比例，由区（市）县民族事务行政主管部门根据清真食品产品的性质和生产经营规模具体确定。
分项义务 · 「生产、经营清真食品的，应当具备下列条件：」
-/
def check_9deddc531d50_5 := review .obligation 6
theorem rule_9deddc531d50_5 (xs : List Item) :
    check_9deddc531d50_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_9deddc531d50_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_9deddc531d50_5 (List.replicate 6 .yes) = .clear := by decide
example : check_9deddc531d50_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_9deddc531d50_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《成都市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881a7ed3ad9
原文
第十九条　申领烟草专卖零售许可证的企业、个人应当具备下列条件：
（一）有固定的经营场所；
（二）符合当地烟草制品零售经营点布局的要求；
（三）企业的经营资金不少于五万元；城镇个人的经营资金不少于五千元；农村个人的经营资金不少于三千元；
（四）国务院烟草专卖行政主管部门规定的其他条件。
对于优抚对象、残疾人、下岗职工等人员，发证机关可以适当放宽前款第一、二、三项规定的条件。
分项义务 · 「申领烟草专卖零售许可证的企业、个人应当具备下列条件：」
-/
def check_ccabcc784b16_19 := review .obligation 4
theorem rule_ccabcc784b16_19 (xs : List Item) :
    check_ccabcc784b16_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_ccabcc784b16_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_ccabcc784b16_19 (List.replicate 4 .yes) = .clear := by decide
example : check_ccabcc784b16_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_ccabcc784b16_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文
第二条　本条例适用于本市行政区域内的物业管理活动及其监督管理。
地域和事项 · 「本条例适用于本市行政区域内的物业管理活动及其监督管理。」
-/
def domain_82d30cd49249_2 : Domain := ⟨"四川省", "成都市", "的物业管理活动及其监督管理", false⟩
def check_82d30cd49249_2 := route domain_82d30cd49249_2
theorem rule_82d30cd49249_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_82d30cd49249_2 p c fact other = .included ↔ territory domain_82d30cd49249_2 p c ∧
    fact domain_82d30cd49249_2.subject = .yes ∧ (domain_82d30cd49249_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_82d30cd49249_2 p c fact other
example : check_82d30cd49249_2 "四川省" "成都市" (fun _ => .yes) .no = .included := by decide
example : check_82d30cd49249_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_82d30cd49249_2 "四川省" "成都市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文
第八条　镇人民政府、街道办事处应当将物业管理纳入社区治理工作，履行下列职责：
（一）组织、指导、协调、监督本辖区内业主大会的设立和业主委员会选举、换届及规范化运行；
（二）指导、监督业主大会、业主委员会、物业服务人依法履行职责；
（三）建立工作联动机制，协调社区建设与物业管理的关系，接受物业管理各方主体投诉，调解处理物业管理纠纷；
（四）依法组织成立物业管理委员会，指导、监督物业管理委员会依法履行职责；
（五）依照法律、法规规定，统筹协调、监督管理辖区内其他物业管理活动。
居（村）民委员会应当协助镇人民政府、街道办事处和相关部门，依照法律、法规规定做好辖区内物业管理相关工作，并在社区（村）党组织领导下，建立业主委员会和物业服务人协调议事机制。业主大会、业主委员会和物业服务人应当支持、配合居（村）民委员会依法履行职责，接受居（村）民委员会的指导和监督。
分项义务 · 「镇人民政府、街道办事处应当将物业管理纳入社区治理工作，履行下列职责：」
-/
def check_82d30cd49249_8 := review .obligation 5
theorem rule_82d30cd49249_8 (xs : List Item) :
    check_82d30cd49249_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_82d30cd49249_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_82d30cd49249_8 (List.replicate 5 .yes) = .clear := by decide
example : check_82d30cd49249_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_82d30cd49249_8 (List.replicate 4 .no) = .wrongCount := by decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文
第三十七条　业主委员会应当履行下列职责：
（一）执行业主依法作出的共同决定；
（二）督促业主、物业使用人遵守管理规约、履行物业服务合同；
（三）监督物业服务人履行物业服务合同；
（四）配合政府以及有关部门依法实施的应急处置措施和其他管理措施；
（五）拟定涉及业主共同管理事项的制度措施草案并提请业主大会决定；
（六）每半年公布业主委员会成员、候补委员支付物业费、停车服务费等情况；
（七）法律、法规规定以及管理规约约定和业主大会赋予的其他职责。
业主出具业主身份证明材料后，可以查阅、复制业主委员会制作和保管的会议记录和法律、法规规定的应当公开的信息档案资料，业主委员会应当予以配合。
业主委员会应当按照有关要求，积极引导业主遵守互联网信息相关规定，文明互动、理性表达，维护物业管理相关互联网群组的良好网络生态。
分项义务 · 「业主委员会应当履行下列职责：」
-/
def check_82d30cd49249_37 := review .obligation 7
theorem rule_82d30cd49249_37 (xs : List Item) :
    check_82d30cd49249_37 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_82d30cd49249_37 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_82d30cd49249_37 (List.replicate 7 .yes) = .clear := by decide
example : check_82d30cd49249_37 (List.replicate 7 .unknown) = .pending := by decide
example : check_82d30cd49249_37 (List.replicate 6 .no) = .wrongCount := by decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文
第四十一条　有下列情形之一的，专有部分面积占比百分之十以上的业主且人数占比百分之十以上的业主向物业所在地镇人民政府、街道办事处提出书面申请，镇人民政府、街道办事处应当及时组建物业管理委员会：
（一）新建物业管理区域自首套房交付之日起超过三个月，仍不具备召开首次业主大会会议条件的；
（二）物业管理区域符合设立业主大会情形但是尚未设立业主大会的；
（三）业主委员会任期届满仍未能选举产生新一届业主委员会的；
（四）因业主委员会成员缺额、在任期内无法履职，且未能重新选举，导致业主委员会无法正常履职的。
镇人民政府、街道办事处应当为物业管理委员会开展工作提供必要的经费保障。物业管理委员会有权使用业主委员会用房。
物业管理委员会组建、职责、运行的具体办法，由市人民政府另行制定。
列举情形之一 · 「有下列情形之一的，专有部分面积占比百分之十以上的业主且人数占比百分之十以上的业主向物业所在地镇人民政府、街道办事处提出书面申请，镇人民政府、街道办事处应当及时组建物业管理委员会：」
-/
def check_82d30cd49249_41 := review .alternative 4
theorem rule_82d30cd49249_41 (xs : List Item) :
    check_82d30cd49249_41 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_82d30cd49249_41 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_82d30cd49249_41 (List.replicate 4 .no) = .clear := by decide
example : check_82d30cd49249_41 (List.replicate 4 .unknown) = .pending := by decide
example : check_82d30cd49249_41 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文
第四十二条　物业管理委员会应当依法履行下列职责：
（一）符合本条例第四十一条第一款第一项情形的，组织业主监督前期物业服务合同的履行和监督临时管理规约的执行，调解物业管理纠纷等；
（二）符合本条例第四十一条第一款第二项情形的，组织成立业主大会；
（三）符合本条例第四十一条第一款第三项、第四项情形的，组织召开业主大会会议，选举新一届业主委员会；
（四）未成立业主大会或者未能选举产生业主委员会的，临时代为履行业主委员会的职责；根据业主共同决定，代表业主与业主依法共同决定选聘、续聘的物业服务人签订、续订物业服务合同及补充协议。
物业管理委员会应当依法履行职责，接受镇人民政府、街道办事处的监督管理，其作出的决定违反法律、法规规定的，该决定事项涉及的区（市）县相关主管部门或者镇人民政府、街道办事处应当责令限期改正或者依法撤销，并通告全体业主。
分项义务 · 「物业管理委员会应当依法履行下列职责：」
-/
def check_82d30cd49249_42 := review .obligation 4
theorem rule_82d30cd49249_42 (xs : List Item) :
    check_82d30cd49249_42 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_82d30cd49249_42 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_82d30cd49249_42 (List.replicate 4 .yes) = .clear := by decide
example : check_82d30cd49249_42 (List.replicate 4 .unknown) = .pending := by decide
example : check_82d30cd49249_42 (List.replicate 3 .no) = .wrongCount := by decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文
第四十九条　物业服务人应当按照物业服务合同约定配备服务力量，向物业管理区域派驻物业服务项目负责人和其他必要的工作人员。
物业服务项目负责人只能在一个物业服务项目任职，但物业服务合同另有约定的除外。物业服务项目有下列情形之一的，应当录入项目负责人信用档案：
（一）骗取、挪用或者侵占建筑物及其附属设施的维修资金的；
（二）擅自改变物业管理区域内共用部位、共用设施设备用途的；
（三）擅自决定占用、挖掘物业管理区域内道路、场地的；
（四）擅自利用物业管理区域内共用部位、共用设施设备进行经营的；
（五）因管理失职造成人员伤害、财产损失等重大责任事故的；
（六）被有关部门认定乱收费或者收费不规范且未改正的；
（七）其他严重损害业主权益的。
发现存在前款规定情形之一的，镇人民政府、街道办事处、相关部门应当进行核查，并在物业管理区域公示核查结果。经核查认定属实的，物业服务人应当解除物业服务项目负责人职务。
住建主管部门应当加强物业服务职业队伍建设，记录项目负责人在本市的执业情况，开展职业评价。
列举情形之一 · 「物业服务项目有下列情形之一的，应当录入项目负责人信用档案：」
-/
def check_82d30cd49249_49 := review .alternative 7
theorem rule_82d30cd49249_49 (xs : List Item) :
    check_82d30cd49249_49 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_82d30cd49249_49 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_82d30cd49249_49 (List.replicate 7 .no) = .clear := by decide
example : check_82d30cd49249_49 (List.replicate 7 .unknown) = .pending := by decide
example : check_82d30cd49249_49 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文
第五十五条　新建住宅物业，建设单位在房屋销售前，应当通过招投标方式选聘前期物业服务人。
含有住宅的物业总建筑面积五万平方米以上的，应当采用公开招投标方式选聘前期物业服务人；含有住宅的物业总建筑面积三万平方米以上，不满五万平方米的，可以采用邀请招投标方式选聘前期物业服务人。
有下列情形之一的，可以采用协议方式选聘前期物业服务人：
（一）因保密或者涉及国家安全事项有特别要求；
（二）住宅物业房屋总建筑面积低于三万平方米；
（三）投标人少于三个。
符合前款第一项规定的，建设单位应当提交有关部门的证明资料，并向区（市）县住建主管部门备案；符合前款第二项或者第三项规定的，应当报区（市）县住建主管部门批准。
列举情形之一 · 「有下列情形之一的，可以采用协议方式选聘前期物业服务人：」
-/
def check_82d30cd49249_55 := review .alternative 3
theorem rule_82d30cd49249_55 (xs : List Item) :
    check_82d30cd49249_55 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_82d30cd49249_55 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_82d30cd49249_55 (List.replicate 3 .no) = .clear := by decide
example : check_82d30cd49249_55 (List.replicate 3 .unknown) = .pending := by decide
example : check_82d30cd49249_55 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文
第二条　本条例适用于本市行政区域内生活垃圾源头减量、投放、收集、运输、处理、资源化利用及其监督管理等活动。
本条例所称生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物。
工业固体废物、危险废物、建筑垃圾、农业固体废物、园林绿化垃圾、动物尸骸、粪便、市政污泥等，按照其他有关法律、法规、规章的规定进行管理。
地域和事项 · 「本条例适用于本市行政区域内生活垃圾源头减量、投放、收集、运输、处理、资源化利用及其监督管理等活动。」
-/
def domain_2a90d6335968_2 : Domain := ⟨"四川省", "成都市", "生活垃圾源头减量、投放、收集、运输、处理、资源化利用及其监督管理等活动", false⟩
def check_2a90d6335968_2 := route domain_2a90d6335968_2
theorem rule_2a90d6335968_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2a90d6335968_2 p c fact other = .included ↔ territory domain_2a90d6335968_2 p c ∧
    fact domain_2a90d6335968_2.subject = .yes ∧ (domain_2a90d6335968_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2a90d6335968_2 p c fact other
example : check_2a90d6335968_2 "四川省" "成都市" (fun _ => .yes) .no = .included := by decide
example : check_2a90d6335968_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2a90d6335968_2 "四川省" "成都市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文
第三十一条　管理责任人应当履行下列义务：
（一）建立责任区生活垃圾分类投放日常管理制度，并公告不同类别生活垃圾的投放时间、地点、方式等；
（二）开展生活垃圾分类知识宣传，张贴宣传生活垃圾分类标准、指南、方法的图文资料；
（三）指导、监督责任区生活垃圾分类投放；
（四）除可回收物可以直接交售外，有害垃圾、厨余垃圾和其他垃圾应当移交给有相应资质条件的生活垃圾分类收集、运输单位，并签订服务合同；
（五）建立生活垃圾管理台账，记录责任范围内实际产生的生活垃圾种类、数量、运输单位、去向等情况；
（六）保障生活垃圾投放设施的正常使用，并及时维护更换，对生活垃圾投放设施进行卫生清洁和消毒灭杀，防止污染环境。
分项义务 · 「管理责任人应当履行下列义务：」
-/
def check_2a90d6335968_31 := review .obligation 6
theorem rule_2a90d6335968_31 (xs : List Item) :
    check_2a90d6335968_31 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_2a90d6335968_31 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_2a90d6335968_31 (List.replicate 6 .yes) = .clear := by decide
example : check_2a90d6335968_31 (List.replicate 6 .unknown) = .pending := by decide
example : check_2a90d6335968_31 (List.replicate 5 .no) = .wrongCount := by decide

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文
第四十条　生活垃圾收集、运输单位在作业时应当遵守下列规定：
（一）根据服务区域内投放生活垃圾的类别、数量、作业时间等要求，配备相应的作业车辆、设备和作业人员，按规定安装在线监管装置，并向社会公开服务电话、收集时间等；
（二）作业车辆应当标示明显的分类收集、运输标识标志，并保持功能完好、外观整洁；
（三）收集、运输生活垃圾后，将生活垃圾收集容器复位，清洁作业场地；
（四）建立生活垃圾管理台帐，根据区域生活垃圾的产生量确定收集频率、运输线路，记录生活垃圾来源、种类、数量、去向等情况，并报区（市）县城市管理部门；
（五）使用密闭的收集容器、运输工具收集、运输生活垃圾，不得在收集、运输过程中对生活垃圾进行敞开式压缩、分拣、转运，不得随意倾倒、抛撒、堆放或者焚烧生活垃圾；
（六）应当将生活垃圾分类运输至符合规定的转运、处理场所，不得混装混运，不得在运输过程中沿途丢弃、遗撒生活垃圾。
分项义务 · 「生活垃圾收集、运输单位在作业时应当遵守下列规定：」
-/
def check_2a90d6335968_40 := review .obligation 6
theorem rule_2a90d6335968_40 (xs : List Item) :
    check_2a90d6335968_40 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_2a90d6335968_40 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_2a90d6335968_40 (List.replicate 6 .yes) = .clear := by decide
example : check_2a90d6335968_40 (List.replicate 6 .unknown) = .pending := by decide
example : check_2a90d6335968_40 (List.replicate 5 .no) = .wrongCount := by decide

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文
第四十一条　生活垃圾转运设施的运营单位应当遵守下列规定：
（一）按照规定和技术标准分类转运生活垃圾，保持生活垃圾转运设施设备正常运行；
（二）按照规定配备相应的环保设施设备，规范处理生活垃圾转运过程中产生的废气、废渣、噪音、粉尘、污水、渗滤液等，保证各类污染物排放达到国家、省和本市有关标准；
（三）建立污染物排放监测制度，按照国家有关规定安装监测系统及设备、实时监测污染物的排放情况并公开排放数据；
（四）制定应急方案，应对设施故障、事故等突发事件；
（五）法律法规规定的其他义务。
分项义务 · 「生活垃圾转运设施的运营单位应当遵守下列规定：」
-/
def check_2a90d6335968_41 := review .obligation 5
theorem rule_2a90d6335968_41 (xs : List Item) :
    check_2a90d6335968_41 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2a90d6335968_41 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2a90d6335968_41 (List.replicate 5 .yes) = .clear := by decide
example : check_2a90d6335968_41 (List.replicate 5 .unknown) = .pending := by decide
example : check_2a90d6335968_41 (List.replicate 4 .no) = .wrongCount := by decide

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文
第四十八条　生活垃圾处理单位应当遵守下列规定：
（一）按照有关规定接收生活垃圾；
（二）按照有关规定和技术标准分类处理生活垃圾；
（三）保持生活垃圾处理设施设备正常运行；
（四）处理过程中排放的污水、渗滤液、废气、残渣等污染物，应当符合国家、省和本市有关污染物排放标准；
（五）按照国家有关规定，安装在线监测系统等监测设备，实时监测污染物排放情况，并公开污染物排放数据；
（六）制定应急方案，应对设施故障、事故等突发事件；
（七）法律法规规定的其他义务。
分项义务 · 「生活垃圾处理单位应当遵守下列规定：」
-/
def check_2a90d6335968_48 := review .obligation 7
theorem rule_2a90d6335968_48 (xs : List Item) :
    check_2a90d6335968_48 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_2a90d6335968_48 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_2a90d6335968_48 (List.replicate 7 .yes) = .clear := by decide
example : check_2a90d6335968_48 (List.replicate 7 .unknown) = .pending := by decide
example : check_2a90d6335968_48 (List.replicate 6 .no) = .wrongCount := by decide

/- 《成都市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d07880459a
原文
第二条　本条例适用于本市行政区域内的社会急救医疗活动及其监督管理工作。
地域和事项 · 「本条例适用于本市行政区域内的社会急救医疗活动及其监督管理工作。」
-/
def domain_584a32c36a02_2 : Domain := ⟨"四川省", "成都市", "的社会急救医疗活动及其监督管理工作", false⟩
def check_584a32c36a02_2 := route domain_584a32c36a02_2
theorem rule_584a32c36a02_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_584a32c36a02_2 p c fact other = .included ↔ territory domain_584a32c36a02_2 p c ∧
    fact domain_584a32c36a02_2.subject = .yes ∧ (domain_584a32c36a02_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_584a32c36a02_2 p c fact other
example : check_584a32c36a02_2 "四川省" "成都市" (fun _ => .yes) .no = .included := by decide
example : check_584a32c36a02_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_584a32c36a02_2 "四川省" "成都市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《成都市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d07880459a
原文
第十三条　社会急救医疗机构应当履行下列职责：
（一）建立专业化社会急救医疗队伍，配备社会急救医疗通讯系统，实行二十四小时应诊；
（二）接受社会急救医疗指挥机构的指挥、调度、质量控制和业务指导，做好社会急救医疗急救信息的登记、管理和报告工作；
（三）根据相关规定做好120救护车辆、车载设备、器械及急救医疗药品的管理和维护，确保正常使用；
（四）接受所在地人民政府或者卫生健康主管部门的指派，承担重大社会活动社会急救医疗保障任务；
（五）严格执行价格主管部门规定的社会急救医疗服务收费标准，并公示收费项目和收费标准；
（六）建立和执行急救医师、护士岗前和岗位培训教育制度，定期对医务人员开展急救知识和技能的培训；
（七）法律、法规规定的其他职责。
分项义务 · 「社会急救医疗机构应当履行下列职责：」
-/
def check_584a32c36a02_13 := review .obligation 7
theorem rule_584a32c36a02_13 (xs : List Item) :
    check_584a32c36a02_13 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_584a32c36a02_13 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_584a32c36a02_13 (List.replicate 7 .yes) = .clear := by decide
example : check_584a32c36a02_13 (List.replicate 7 .unknown) = .pending := by decide
example : check_584a32c36a02_13 (List.replicate 6 .no) = .wrongCount := by decide

/- 《成都市社区发展治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563fe02d92e73
原文
第二条　本条例适用于本市行政区域内的社区发展治理活动。
前款所称社区发展治理，是指在中国共产党的领导下，坚持以人民为中心的发展思想，坚持将发展与治理一体推进，以城乡社区为基本单元，统筹自治、法治、德治，通过体制机制创新，整合政府、市场、社会等各方资源力量，组织发动居民和其他各类主体广泛参与，建设人人有责、人人尽责、人人享有的社会治理共同体，协调推进高质量发展、高效能治理、高品质生活，实现城市共建共治共享的活动。
地域和事项 · 「本条例适用于本市行政区域内的社区发展治理活动。」
-/
def domain_67152250d4cb_2 : Domain := ⟨"四川省", "成都市", "的社区发展治理活动", false⟩
def check_67152250d4cb_2 := route domain_67152250d4cb_2
theorem rule_67152250d4cb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_67152250d4cb_2 p c fact other = .included ↔ territory domain_67152250d4cb_2 p c ∧
    fact domain_67152250d4cb_2.subject = .yes ∧ (domain_67152250d4cb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_67152250d4cb_2 p c fact other
example : check_67152250d4cb_2 "四川省" "成都市" (fun _ => .yes) .no = .included := by decide
example : check_67152250d4cb_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_67152250d4cb_2 "四川省" "成都市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《成都市社区教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128206da46209
原文
第二条　本条例适用于本市行政区域内的社区教育的组织、服务、监督、管理等活动。
地域和事项 · 「本条例适用于本市行政区域内的社区教育的组织、服务、监督、管理等活动。」
-/
def domain_946588ca726c_2 : Domain := ⟨"四川省", "成都市", "的社区教育的组织、服务、监督、管理等活动", false⟩
def check_946588ca726c_2 := route domain_946588ca726c_2
theorem rule_946588ca726c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_946588ca726c_2 p c fact other = .included ↔ territory domain_946588ca726c_2 p c ∧
    fact domain_946588ca726c_2.subject = .yes ∧ (domain_946588ca726c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_946588ca726c_2 p c fact other
example : check_946588ca726c_2 "四川省" "成都市" (fun _ => .yes) .no = .included := by decide
example : check_946588ca726c_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_946588ca726c_2 "四川省" "成都市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《成都市社区教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128206da46209
原文
第七条　市和区（市）县教育主管部门负责社区教育工作，履行下列职责：
（一）组织编制社区教育发展规划，经本级人民政府批准后实施；
（二）制定社区教育年度工作计划；
（三）指导社区教育机构开展社区教育活动；
（四）开展社区教育工作检查和考核；
（五）负责社区教育经费的监督和管理；
（六）承办社区教育联席会议交办的其他工作。
市和区（市）县其他行政管理部门和群团组织，应当按照各自职责，协同开展社区教育的相关工作。
分项义务 · 「市和区（市）县教育主管部门负责社区教育工作，履行下列职责：」
-/
def check_946588ca726c_7 := review .obligation 6
theorem rule_946588ca726c_7 (xs : List Item) :
    check_946588ca726c_7 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_946588ca726c_7 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_946588ca726c_7 (List.replicate 6 .yes) = .clear := by decide
example : check_946588ca726c_7 (List.replicate 6 .unknown) = .pending := by decide
example : check_946588ca726c_7 (List.replicate 5 .no) = .wrongCount := by decide

/- 《成都市科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde77ac06703a
原文
第二条　本条例适用于本市行政区域内科技创新中心建设的相关活动。
地域和事项 · 「本条例适用于本市行政区域内科技创新中心建设的相关活动。」
-/
def domain_74e310a9e7a9_2 : Domain := ⟨"四川省", "成都市", "科技创新中心建设的相关活动", false⟩
def check_74e310a9e7a9_2 := route domain_74e310a9e7a9_2
theorem rule_74e310a9e7a9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_74e310a9e7a9_2 p c fact other = .included ↔ territory domain_74e310a9e7a9_2 p c ∧
    fact domain_74e310a9e7a9_2.subject = .yes ∧ (domain_74e310a9e7a9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_74e310a9e7a9_2 p c fact other
example : check_74e310a9e7a9_2 "四川省" "成都市" (fun _ => .yes) .no = .included := by decide
example : check_74e310a9e7a9_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_74e310a9e7a9_2 "四川省" "成都市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文
第二条　本条例适用于本市行政区域内从事与绿色建筑相关的规划、设计、建设、运行、改造、拆除等活动，及其监督管理工作。
地域和事项 · 「本条例适用于本市行政区域内从事与绿色建筑相关的规划、设计、建设、运行、改造、拆除等活动，及其监督管理工作。」
-/
def domain_f0914e60044f_2 : Domain := ⟨"四川省", "成都市", "从事与绿色建筑相关的规划、设计、建设、运行、改造、拆除等活动，及其监督管理工作", false⟩
def check_f0914e60044f_2 := route domain_f0914e60044f_2
theorem rule_f0914e60044f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f0914e60044f_2 p c fact other = .included ↔ territory domain_f0914e60044f_2 p c ∧
    fact domain_f0914e60044f_2.subject = .yes ∧ (domain_f0914e60044f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f0914e60044f_2 p c fact other
example : check_f0914e60044f_2 "四川省" "成都市" (fun _ => .yes) .no = .included := by decide
example : check_f0914e60044f_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f0914e60044f_2 "四川省" "成都市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文
第二十八条　绿色建筑运行管理应当符合下列要求：
（一）节能、节水、室内外环境维护等管理制度完备；
（二）建筑节能围护结构完好，节能、节水、能耗监测等设备及系统运行正常；
（三）供暖、通风、空调、照明等共用设施设备的自动监控系统运行正常；
（四）运行过程中产生的废气、污水等污染物达标排放，实行雨污分流，节能、节水指标符合国家、四川省规定，室内温湿度、噪声、采光、空气品质等环境指标达标；
（五）国家、四川省规定的其他绿色建筑运行要求。
分项义务 · 「绿色建筑运行管理应当符合下列要求：」
-/
def check_f0914e60044f_28 := review .obligation 5
theorem rule_f0914e60044f_28 (xs : List Item) :
    check_f0914e60044f_28 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_f0914e60044f_28 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_f0914e60044f_28 (List.replicate 5 .yes) = .clear := by decide
example : check_f0914e60044f_28 (List.replicate 5 .unknown) = .pending := by decide
example : check_f0914e60044f_28 (List.replicate 4 .no) = .wrongCount := by decide

/- 《成都市美丽宜居公园城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142cfc5002
原文
第二条　本条例适用于本市行政区域内美丽宜居公园城市建设工作。
地域和事项 · 「本条例适用于本市行政区域内美丽宜居公园城市建设工作。」
-/
def domain_959632bbfd68_2 : Domain := ⟨"四川省", "成都市", "美丽宜居公园城市建设工作", false⟩
def check_959632bbfd68_2 := route domain_959632bbfd68_2
theorem rule_959632bbfd68_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_959632bbfd68_2 p c fact other = .included ↔ territory domain_959632bbfd68_2 p c ∧
    fact domain_959632bbfd68_2.subject = .yes ∧ (domain_959632bbfd68_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_959632bbfd68_2 p c fact other
example : check_959632bbfd68_2 "四川省" "成都市" (fun _ => .yes) .no = .included := by decide
example : check_959632bbfd68_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_959632bbfd68_2 "四川省" "成都市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文
第二条　本市行政区域内的职业教育及其相关活动，适用本条例。
地域和事项 · 「本市行政区域内的职业教育及其相关活动，适用本条例。」
-/
def domain_76cf1a8fa0d1_2 : Domain := ⟨"四川省", "成都市", "的职业教育及其相关活动", false⟩
def check_76cf1a8fa0d1_2 := route domain_76cf1a8fa0d1_2
theorem rule_76cf1a8fa0d1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_76cf1a8fa0d1_2 p c fact other = .included ↔ territory domain_76cf1a8fa0d1_2 p c ∧
    fact domain_76cf1a8fa0d1_2.subject = .yes ∧ (domain_76cf1a8fa0d1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_76cf1a8fa0d1_2 p c fact other
example : check_76cf1a8fa0d1_2 "四川省" "成都市" (fun _ => .yes) .no = .included := by decide
example : check_76cf1a8fa0d1_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_76cf1a8fa0d1_2 "四川省" "成都市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《成都市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288457213c7f
原文
第十七条　行政执法机关制定规范性文件，应当遵守下列规定：
（一）不得与法律、法规、规章和上级规范性文件相抵触；
（二）不得设定行政处罚、行政强制；
（三）不得设定行政许可、行政事业性收费、集资、登记等项目或者将备案改为许可；
（四）按规定程序制定、发布规范性文件。
分项义务 · 「行政执法机关制定规范性文件，应当遵守下列规定：」
-/
def check_007131cf00a5_17 := review .obligation 4
theorem rule_007131cf00a5_17 (xs : List Item) :
    check_007131cf00a5_17 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_007131cf00a5_17 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_007131cf00a5_17 (List.replicate 4 .yes) = .clear := by decide
example : check_007131cf00a5_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_007131cf00a5_17 (List.replicate 3 .no) = .wrongCount := by decide

/- 《成都市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175640b4d892efb
原文
第二条　本条例适用于本市行政区域内违法建设的预防、制止、查处等治理活动。
地域和事项 · 「本条例适用于本市行政区域内违法建设的预防、制止、查处等治理活动。」
-/
def domain_f71d83d87f9e_2 : Domain := ⟨"四川省", "成都市", "违法建设的预防、制止、查处等治理活动", false⟩
def check_f71d83d87f9e_2 := route domain_f71d83d87f9e_2
theorem rule_f71d83d87f9e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f71d83d87f9e_2 p c fact other = .included ↔ territory domain_f71d83d87f9e_2 p c ∧
    fact domain_f71d83d87f9e_2.subject = .yes ∧ (domain_f71d83d87f9e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f71d83d87f9e_2 p c fact other
example : check_f71d83d87f9e_2 "四川省" "成都市" (fun _ => .yes) .no = .included := by decide
example : check_f71d83d87f9e_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f71d83d87f9e_2 "四川省" "成都市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《成都市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175640b4d892efb
原文
第十八条　对城镇规划区内已经建成的违法建设，无法采取改正措施消除对规划实施影响，又不能拆除的，依法没收实物或者违法收入。
有下列情形之一的，属于前款规定的不能拆除的违法建设：
（一）拆除将影响合法建筑物、构筑物主体结构安全，且无法采取结构安全措施的；
（二）拆除将对公共利益造成重大损害的，或者将严重损害无过错利害关系人合法权益的；
（三）受拆除技术条件和地理环境限制无法实施拆除的；
（四）法律法规规定的其他无法拆除的情形。
对不能拆除的违法建设，查处机关在依法处置前应当会同有关部门加强监管，督促当事人消除安全隐患。
列举情形之一 · 「有下列情形之一的，属于前款规定的不能拆除的违法建设：」
-/
def check_f71d83d87f9e_18 := review .alternative 4
theorem rule_f71d83d87f9e_18 (xs : List Item) :
    check_f71d83d87f9e_18 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_f71d83d87f9e_18 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_f71d83d87f9e_18 (List.replicate 4 .no) = .clear := by decide
example : check_f71d83d87f9e_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_f71d83d87f9e_18 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《成都市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175640b4d892efb
原文
第二十六条　实施强制拆除应当遵循下列规定：
（一）实施强制拆除前组织制定强制拆除预案，必要时进行社会风险评估；
（二）实施强制拆除时，应当提前通知违法建设当事人，违法建设当事人拒不到场的，应当在无利害关系人的见证或者公证机构公证下实施强制拆除；
（三）违法建设当事人未在规定期限内将违法建设内财物搬离的，应当在无利害关系人的见证或者公证机构公证下将财物登记造册、妥善保管，并通知违法建设当事人领取，逾期不领取的，对鲜活物品或者其他不易保管的财物，依法进行拍卖或者变卖，并依法办理提存手续；
（四）全过程记录强制拆除现场情况；
（五）法律法规规定的其他要求。
分项义务 · 「实施强制拆除应当遵循下列规定：」
-/
def check_f71d83d87f9e_26 := review .obligation 5
theorem rule_f71d83d87f9e_26 (xs : List Item) :
    check_f71d83d87f9e_26 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_f71d83d87f9e_26 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_f71d83d87f9e_26 (List.replicate 5 .yes) = .clear := by decide
example : check_f71d83d87f9e_26 (List.replicate 5 .unknown) = .pending := by decide
example : check_f71d83d87f9e_26 (List.replicate 4 .no) = .wrongCount := by decide

/- 《成都市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a758a56b30a31
原文
第二条　本条例适用于本市行政区域内的邮政快递业规划、建设、服务及其监督管理等活动。
地域和事项 · 「本条例适用于本市行政区域内的邮政快递业规划、建设、服务及其监督管理等活动。」
-/
def domain_a05e978f9e4b_2 : Domain := ⟨"四川省", "成都市", "的邮政快递业规划、建设、服务及其监督管理等活动", false⟩
def check_a05e978f9e4b_2 := route domain_a05e978f9e4b_2
theorem rule_a05e978f9e4b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a05e978f9e4b_2 p c fact other = .included ↔ territory domain_a05e978f9e4b_2 p c ∧
    fact domain_a05e978f9e4b_2.subject = .yes ∧ (domain_a05e978f9e4b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a05e978f9e4b_2 p c fact other
example : check_a05e978f9e4b_2 "四川省" "成都市" (fun _ => .yes) .no = .included := by decide
example : check_a05e978f9e4b_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a05e978f9e4b_2 "四川省" "成都市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《成都市都江堰灌区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15714662f43a0
原文
第三十二条　灌区排污口的设置实行严格控制。任何单位和个人拟新建、改建或者扩大入河、入渠、入湖（库）排污口的，应当依法办理环境影响评价并取得相关主管部门同意。
有下列情形之一的，不得设置排污口：
（一）在饮用水水源保护区内；
（二）在省级以上人民政府要求削减排污总量的水域；
（三）可能使水功能区水质达不到水功能区要求的；
（四）直接影响合法取水户用水安全的；
（五）不符合防洪要求的；
（六）其他不符合法律、法规以及国家产业政策规定的。
禁止在无纳污能力的河道新设置排污口，但经依法批准的生活污水处理和采用污染物总量加倍替代的减排项目除外。
列举情形之一 · 「有下列情形之一的，不得设置排污口：」
-/
def check_54ccddac04ca_32 := review .alternative 6
theorem rule_54ccddac04ca_32 (xs : List Item) :
    check_54ccddac04ca_32 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_54ccddac04ca_32 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_54ccddac04ca_32 (List.replicate 6 .no) = .clear := by decide
example : check_54ccddac04ca_32 (List.replicate 6 .unknown) = .pending := by decide
example : check_54ccddac04ca_32 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《成都市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28fe49bc288e
原文
第二条　本条例适用于本市行政区域内非机动车的生产、销售、登记、通行、维修、停放、充换电及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内非机动车的生产、销售、登记、通行、维修、停放、充换电及其监督管理活动。」
-/
def domain_096caa27ca8f_2 : Domain := ⟨"四川省", "成都市", "非机动车的生产、销售、登记、通行、维修、停放、充换电及其监督管理活动", false⟩
def check_096caa27ca8f_2 := route domain_096caa27ca8f_2
theorem rule_096caa27ca8f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_096caa27ca8f_2 p c fact other = .included ↔ territory domain_096caa27ca8f_2 p c ∧
    fact domain_096caa27ca8f_2.subject = .yes ∧ (domain_096caa27ca8f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_096caa27ca8f_2 p c fact other
example : check_096caa27ca8f_2 "四川省" "成都市" (fun _ => .yes) .no = .included := by decide
example : check_096caa27ca8f_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_096caa27ca8f_2 "四川省" "成都市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《成都市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28fe49bc288e
原文
第二十一条　驾驶非机动车上道路行驶，应当遵守下列规定：
（一）确保车辆制动器等安全装置齐全有效；
（二）遵守交通信号，服从交通管理人员的指挥；
（三）不得驾驶加装、改装的非机动车上道路行驶；
（四）不得醉酒驾驶；
（五）在非机动车道内行驶；在没有非机动车道的道路上，靠车行道右侧行驶；
（六）转弯前减速慢行，有转向灯的应当提前开启转向灯；
（七）行经人行横道时减速行驶，遇行人正在通过人行横道的，停车让行；行经没有交通信号的道路时，遇行人横过道路的，应当避让；
（八）不得驶入高速公路、城市快速路、高架道路、上跨桥梁、下穿隧道等机动车道和步行街，以及设置禁止非机动车通行标志的区域；
（九）不得逆向行驶或者驶入人行道；
（十）通过过街人行天桥应当下车推行；
（十一）不得实施以手持方式拨打接听电话、浏览电子设备等妨碍安全驾驶的行为；
（十二）不得牵引动物。
分项义务 · 「驾驶非机动车上道路行驶，应当遵守下列规定：」
-/
def check_096caa27ca8f_21 := review .obligation 12
theorem rule_096caa27ca8f_21 (xs : List Item) :
    check_096caa27ca8f_21 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_096caa27ca8f_21 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_096caa27ca8f_21 (List.replicate 12 .yes) = .clear := by decide
example : check_096caa27ca8f_21 (List.replicate 12 .unknown) = .pending := by decide
example : check_096caa27ca8f_21 (List.replicate 11 .no) = .wrongCount := by decide

/- 《成都市食用农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc5876146
原文
第十九条　本市实行食用农产品市场开办者质量安全责任制度。食用农产品批发市场、超市和集贸市场的开办者，对进入本市场销售的食用农产品的质量安全负管理责任，并履行下列职责：
（一）建立质量安全制度，配备专、兼职食用农产品质量安全管理人员；
（二）建立食用农产品质量安全流通档案；
（三）与销售者签订质量安全责任书，明确质量安全责任；
（四）设立农产品质量安全检测机构或委托农产品质量安全检测机构对销售的食用农产品质量安全进行检测，按规定索取产品检验合格证明，对发现的不合格食用农产品制止销售者出售或转移，并报告农业或工商行政主管部门。
分项义务 · 「食用农产品批发市场、超市和集贸市场的开办者，对进入本市场销售的食用农产品的质量安全负管理责任，并履行下列职责：」
-/
def check_1c42001855f0_19 := review .obligation 4
theorem rule_1c42001855f0_19 (xs : List Item) :
    check_1c42001855f0_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_1c42001855f0_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_1c42001855f0_19 (List.replicate 4 .yes) = .clear := by decide
example : check_1c42001855f0_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_1c42001855f0_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《成都市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570d20134cf1
原文
第二条　本条例适用于本市行政区域内饮用水水源的保护及相关管理活动。
地域和事项 · 「本条例适用于本市行政区域内饮用水水源的保护及相关管理活动。」
-/
def domain_316db6803b46_2 : Domain := ⟨"四川省", "成都市", "饮用水水源的保护及相关管理活动", false⟩
def check_316db6803b46_2 := route domain_316db6803b46_2
theorem rule_316db6803b46_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_316db6803b46_2 p c fact other = .included ↔ territory domain_316db6803b46_2 p c ∧
    fact domain_316db6803b46_2.subject = .yes ∧ (domain_316db6803b46_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_316db6803b46_2 p c fact other
example : check_316db6803b46_2 "四川省" "成都市" (fun _ => .yes) .no = .included := by decide
example : check_316db6803b46_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_316db6803b46_2 "四川省" "成都市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《成都市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570d20134cf1
原文
第二十八条　市和区（市）县生态环境行政主管部门应当履行下列职责：
（一）会同水行政主管部门等相关部门编制饮用水水源保护区环境保护和污染防治规划，经同级人民政府批准后组织实施；
（二）会同发展改革、规划和自然资源、水、卫生健康等有关行政主管部门组织编制饮用水水源保护区划定方案；
（三）组织对本行政区域内饮用水水源保护区的水环境质量进行监测和评估，定期发布饮用水水源水质信息；
（四）对本行政区域内影响饮用水水源水质的污染物排放行为进行调查、处理；
（五）法律、法规规定的其他饮用水水源保护监督管理职责。
分项义务 · 「市和区（市）县生态环境行政主管部门应当履行下列职责：」
-/
def check_316db6803b46_28 := review .obligation 5
theorem rule_316db6803b46_28 (xs : List Item) :
    check_316db6803b46_28 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_316db6803b46_28 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_316db6803b46_28 (List.replicate 5 .yes) = .clear := by decide
example : check_316db6803b46_28 (List.replicate 5 .unknown) = .pending := by decide
example : check_316db6803b46_28 (List.replicate 4 .no) = .wrongCount := by decide

/- 《成都市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570d20134cf1
原文
第二十九条　市和区（市）县水行政主管部门应当履行下列职责：
（一）合理配置水资源，协调做好饮用水水源宏观调控工作；
（二）加强饮用水水源地水土保持工作；
（三）枯水季节或者重大旱情等造成水量不能满足取水要求的，应当优先保证饮用水取水；
（四）法律、法规规定的其他监督管理职责。
分项义务 · 「市和区（市）县水行政主管部门应当履行下列职责：」
-/
def check_316db6803b46_29 := review .obligation 4
theorem rule_316db6803b46_29 (xs : List Item) :
    check_316db6803b46_29 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_316db6803b46_29 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_316db6803b46_29 (List.replicate 4 .yes) = .clear := by decide
example : check_316db6803b46_29 (List.replicate 4 .unknown) = .pending := by decide
example : check_316db6803b46_29 (List.replicate 3 .no) = .wrongCount := by decide

/- 《成都市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570d20134cf1
原文
第三十四条　供水企业应当履行下列义务：
（一）在饮用水水源保护区内进行日常巡查，并设置监控设施、实施实时监测；
（二）发现异常情况，应当采取有效措施并按照有关规定立即向水、生态环境等行政主管部门报告；
（三）编制本单位的应急预案，储备应急物资、建立应急处置机构，定期进行演练。
分项义务 · 「供水企业应当履行下列义务：」
-/
def check_316db6803b46_34 := review .obligation 3
theorem rule_316db6803b46_34 (xs : List Item) :
    check_316db6803b46_34 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_316db6803b46_34 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_316db6803b46_34 (List.replicate 3 .yes) = .clear := by decide
example : check_316db6803b46_34 (List.replicate 3 .unknown) = .pending := by decide
example : check_316db6803b46_34 (List.replicate 2 .no) = .wrongCount := by decide

end LocalLaw.Supplement
