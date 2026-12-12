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

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文
第二条　本市行政区域内的住宅物业管理活动及其监督管理，适用本条例。
本条例所称住宅物业管理（以下简称物业管理），是指业主自行或者通过选聘物业服务企业、委托其他管理人，对物业管理区域内的建筑物、构筑物及其配套的设施设备和相关场地进行维修、养护、管理，维护物业管理区域内环境卫生和相关秩序的活动。
地域和事项 · 「本市行政区域内的住宅物业管理活动及其监督管理，适用本条例。」
-/
def domain_59faf37ad97a_2 : Domain := ⟨"江西省", "上饶市", "的住宅物业管理活动及其监督管理", false⟩
def check_59faf37ad97a_2 := route domain_59faf37ad97a_2
theorem rule_59faf37ad97a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_59faf37ad97a_2 p c fact other = .included ↔ territory domain_59faf37ad97a_2 p c ∧
    fact domain_59faf37ad97a_2.subject = .yes ∧ (domain_59faf37ad97a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_59faf37ad97a_2 p c fact other
example : check_59faf37ad97a_2 "江西省" "上饶市" (fun _ => .yes) .no = .included := by decide
example : check_59faf37ad97a_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_59faf37ad97a_2 "江西省" "上饶市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文
第二十二条　业主大会履行下列职责：
（一）制定和修改业主大会议事规则及管理规约；
（二）选举业主委员会或者更换业主委员会成员；
（三）监督业主委员会工作，听取业主委员会的工作报告，改变或者撤销业主委员会不适当的决定；
（四）选聘、解聘物业服务企业；
（五）拟订物业服务内容、标准以及物业服务收费方案；
（六）筹集和使用共用部位、共用设施设备专项维修资金；
（七）依法决定改建、重建建筑物及其附属设施；
（八）依法决定改变共有部分的用途；
（九）决定利用共有部分进行经营以及所得收益的分配和使用；
（十）法律、法规或者管理规约规定的应当由业主共同决定的事项。
分项义务 · 「业主大会履行下列职责：」
-/
def check_59faf37ad97a_22 := review .obligation 10
theorem rule_59faf37ad97a_22 (xs : List Item) :
    check_59faf37ad97a_22 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_59faf37ad97a_22 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_59faf37ad97a_22 (List.replicate 10 .yes) = .clear := by decide
example : check_59faf37ad97a_22 (List.replicate 10 .unknown) = .pending := by decide
example : check_59faf37ad97a_22 (List.replicate 9 .no) = .wrongCount := by decide

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文
第二十七条　业主委员会负责执行业主（代表）大会决定的事项，履行下列职责：
（一）召集业主（代表）大会会议，报告物业管理的实施情况；
（二）代表业主与业主（代表）大会选聘的物业服务企业签订物业服务合同；
（三）及时了解业主、物业使用人的意见和建议，监督和协助物业服务企业履行物业服务合同；
（四）监督专项维修资金的使用；
（五）督促业主按时交纳物业服务费用；
（六）监督管理规约的实施；
（七）调解业主间因物业使用、维护和管理产生的纠纷；
（八）劝阻业主或者物业使用人违法装饰装修房屋；
（九）业主（代表）大会赋予的其他职责。
分项义务 · 「业主委员会负责执行业主（代表）大会决定的事项，履行下列职责：」
-/
def check_59faf37ad97a_27 := review .obligation 9
theorem rule_59faf37ad97a_27 (xs : List Item) :
    check_59faf37ad97a_27 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_59faf37ad97a_27 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_59faf37ad97a_27 (List.replicate 9 .yes) = .clear := by decide
example : check_59faf37ad97a_27 (List.replicate 9 .unknown) = .pending := by decide
example : check_59faf37ad97a_27 (List.replicate 8 .no) = .wrongCount := by decide

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文
第三十三条　业主委员会成员有下列情形之一的，根据业主委员会三分之一以上成员或者百分之二十以上业主提议，由业主（代表）大会或者业主委员会根据业主（代表）大会的授权，决定是否终止其成员资格：
（一）以书面形式向业主（代表）大会或者业主委员会提出辞职的；
（二）本人或者其配偶、直系亲属在本物业管理区域内的物业服务企业任职，或者存在向其销售商品、承揽业务等其他利害关系的；
（三）违法搭建建筑物、构筑物，非法侵占业主共用部位、共用设施设备和场地，以及存在其他损害业主共同利益或者侵害其他业主合法权益行为的；
（四）违规使用业主委员会印章的；
（五）打击、报复、诽谤、陷害有关投诉、举报人的；
（六）泄露业主信息或者将业主信息用于与物业管理无关的活动的；
（七）法律、法规以及管理规约规定的其他情形。
业主（代表）大会、业主委员会未按照前款规定终止相关成员资格的，街道办事处（乡镇人民政府）经调查核实后，应当责令终止。
列举情形之一 · 「业主委员会成员有下列情形之一的，根据业主委员会三分之一以上成员或者百分之二十以上业主提议，由业主（代表）大会或者业主委员会根据业主（代表）大会的授权，决定是否终止其成员资格：」
-/
def check_59faf37ad97a_33 := review .alternative 7
theorem rule_59faf37ad97a_33 (xs : List Item) :
    check_59faf37ad97a_33 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_59faf37ad97a_33 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_59faf37ad97a_33 (List.replicate 7 .no) = .clear := by decide
example : check_59faf37ad97a_33 (List.replicate 7 .unknown) = .pending := by decide
example : check_59faf37ad97a_33 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文
第三十六条　物业管理区域内有下列情形之一的，物业所在地街道办事处（乡镇人民政府）应当组织成立物业管理委员会作为临时机构，代行业主大会、业主委员会职责：
（一）不具备成立业主大会条件的；
（二）具备成立业主大会条件但未成立，经街道办事处（乡镇人民政府）指导后仍不能成立的；
（三）业主委员会不履行职责达三个月以上、无法正常开展工作，需要调整或者重新选举业主委员会，经街道办事处（乡镇人民政府）指导后仍不能选举产生新一届业主委员会的。
物业管理委员会由业主代表以及街道办事处（乡镇人民政府）、住房和城乡建设主管部门、公安机关派出机构、居（村）民委员会派员组成。物业管理委员会的主任由街道办事处（乡镇人民政府）指定人员担任。
列举情形之一 · 「物业管理区域内有下列情形之一的，物业所在地街道办事处（乡镇人民政府）应当组织成立物业管理委员会作为临时机构，代行业主大会、业主委员会职责：」
-/
def check_59faf37ad97a_36 := review .alternative 3
theorem rule_59faf37ad97a_36 (xs : List Item) :
    check_59faf37ad97a_36 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_59faf37ad97a_36 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_59faf37ad97a_36 (List.replicate 3 .no) = .clear := by decide
example : check_59faf37ad97a_36 (List.replicate 3 .unknown) = .pending := by decide
example : check_59faf37ad97a_36 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文
第四十六条　物业服务企业应当按照法律法规规定以及合同约定履行物业维护、管理和服务的义务，不得有下列行为：
（一）擅自改变物业管理区域内公共建筑、物业管理用房以及其他共用部位和共用设施设备的用途；
（二）擅自占用或者擅自允许他人占用物业管理区域内道路、绿地、场地等共用部位和共用设施设备开办停车场、设置广告等经营活动；
（三）骗取、挪用或者侵占住宅专项维修资金；
（四）将全部物业管理一并委托或者转交给其他单位、个人；
（五）物业服务合同终止前，擅自停止物业管理服务；
（六）擅自增加收费项目、提高收费标准或者重复收费；
（七）非法限制业主进出物业管理区域、楼栋，骚扰、恐吓、打击报复业主，擅自停水停电等；
（八）泄露业主信息；
（九）拖欠应承担的园林绿化用水、消防用水、公共照明用电、垃圾清运等费用；
（十）法律、法规和管理规约禁止的其他行为。
物业服务企业有前款规定行为之一的，由住房和城乡建设主管部门录入物业服务企业信用档案。
分项禁止 · 「物业服务企业应当按照法律法规规定以及合同约定履行物业维护、管理和服务的义务，不得有下列行为：」
-/
def check_59faf37ad97a_46 := review .prohibition 10
theorem rule_59faf37ad97a_46 (xs : List Item) :
    check_59faf37ad97a_46 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_59faf37ad97a_46 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_59faf37ad97a_46 (List.replicate 10 .no) = .clear := by decide
example : check_59faf37ad97a_46 (List.replicate 10 .unknown) = .pending := by decide
example : check_59faf37ad97a_46 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文
第六十九条　住房和城乡建设主管部门履行下列职责：
（一）制定物业服务规范和等级标准；
（二）监督新建物业承接查验，物业管理招投标，物业服务合同备案；
（三）拟订住宅专项维修资金缴存、使用制度并监督执行；
（四）指导并监督物业服务企业经营活动，开展物业服务质量的监督和考核；
（五）指导业主大会成立，业主委员会选举和换届；
（六）房屋工程质量验收，管理物业质量保修金，督促建设单位履行保修义务；
（七）负责建设工程消防设计、审查和验收；
（八）负责白蚁防治的监督和管理；
（九）及时处理有关房屋工程质量和物业管理方面的投诉、举报；
（十）依职责查处住宅物业项目建设和物业管理活动中的相关违法行为。
分项义务 · 「住房和城乡建设主管部门履行下列职责：」
-/
def check_59faf37ad97a_69 := review .obligation 10
theorem rule_59faf37ad97a_69 (xs : List Item) :
    check_59faf37ad97a_69 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_59faf37ad97a_69 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_59faf37ad97a_69 (List.replicate 10 .yes) = .clear := by decide
example : check_59faf37ad97a_69 (List.replicate 10 .unknown) = .pending := by decide
example : check_59faf37ad97a_69 (List.replicate 9 .no) = .wrongCount := by decide

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文
第七十条　市、县（市、区）人民政府有关部门履行下列职责：
（一）自然资源主管部门负责对列入住宅小区建设项目规划条件和设计方案的基础设施、配套公共服务等设施的规划审查，查处住宅小区建设项目竣工规划核实前违反规划要求的违法行为；
（二）城市管理部门履行物业管理区域内的城市管理职责，查处物业管理区域内违法搭建建筑物、构筑物，侵占和破坏绿化设施、市政公用设施、环卫设施，以及破坏环境卫生等违法行为；
（三）公安机关负责对物业管理区域内安全防范等设施的监督检查，指导物业管理区域内治安防范工作，加强对业主养犬行为的监督管理，规范物业管理区域内道路停车管理，依法查处物业管理区域内影响公共安全、公共秩序的违法行为；
（四）市场监督管理部门负责物业管理区域内特种设备的安全监察工作，督促特种设备检验检测机构及时出具电梯安全检测意见，查处物业管理区域内提供虚假资料取得工商登记、无照经营、侵害消费者合法权益、价格违法以及餐饮经营油烟排放不达标等违法行为；
（五）消防救援机构负责对物业管理区域内消防设施设备、场所等的监督检查，查处违反消防安全法律法规的行为；
（六）生态环境主管部门负责物业管理区域内环境保护监督管理，按照职能分工依法查处水超标排放等违法行为；
（七）卫生健康主管部门负责物业管理区域内传染病防治、生活饮用水的监督等工作；
（八）人民防空主管部门负责物业管理区域内人防工程建设和维护管理的监督检查，查处侵占、破坏、变相买卖人民防空工程等违法行为；
（九）民政部门负责物业管理区域内社区居家养老服务设施和社区管理服务设施维护管理的监督检查，以及丧事活动管理等工作。
供水、供电、供气、通信、有线电视等专业经营单位以及其他有关部门依法履行相应职责。
分项义务 · 「市、县（市、区）人民政府有关部门履行下列职责：」
-/
def check_59faf37ad97a_70 := review .obligation 9
theorem rule_59faf37ad97a_70 (xs : List Item) :
    check_59faf37ad97a_70 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_59faf37ad97a_70 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_59faf37ad97a_70 (List.replicate 9 .yes) = .clear := by decide
example : check_59faf37ad97a_70 (List.replicate 9 .unknown) = .pending := by decide
example : check_59faf37ad97a_70 (List.replicate 8 .no) = .wrongCount := by decide

/- 《上饶市公共体育设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6d1e57bd14d1
原文
第二条　本市行政区域内公共体育设施的规划、建设、使用、维护和管理，适用本办法。
本办法所称公共体育设施，是指各级人民政府或者社会力量举办的，向公众开放用于开展体育活动的公益性体育场、体育馆、游泳馆、健身中心等的建（构）筑物、场地和设备。
地域和事项 · 「本市行政区域内公共体育设施的规划、建设、使用、维护和管理，适用本办法。」
-/
def domain_1d4c3836d242_2 : Domain := ⟨"江西省", "上饶市", "公共体育设施的规划、建设、使用、维护和管理", false⟩
def check_1d4c3836d242_2 := route domain_1d4c3836d242_2
theorem rule_1d4c3836d242_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1d4c3836d242_2 p c fact other = .included ↔ territory domain_1d4c3836d242_2 p c ∧
    fact domain_1d4c3836d242_2.subject = .yes ∧ (domain_1d4c3836d242_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1d4c3836d242_2 p c fact other
example : check_1d4c3836d242_2 "江西省" "上饶市" (fun _ => .yes) .no = .included := by decide
example : check_1d4c3836d242_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1d4c3836d242_2 "江西省" "上饶市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上饶市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ab58421200d1a
原文
第二条　本条例适用于本市行政区域内历史建筑的保护及其相关管理活动。
本条例所称历史建筑，是指经县级人民政府确定并公布的具有一定保护价值，能够反映本地历史风貌和地方特色，未公布为文物保护单位，也未登记为不可移动文物的建筑物、构筑物。
地域和事项 · 「本条例适用于本市行政区域内历史建筑的保护及其相关管理活动。」
-/
def domain_1df13cb0f7ea_2 : Domain := ⟨"江西省", "上饶市", "历史建筑的保护及其相关管理活动", false⟩
def check_1df13cb0f7ea_2 := route domain_1df13cb0f7ea_2
theorem rule_1df13cb0f7ea_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1df13cb0f7ea_2 p c fact other = .included ↔ territory domain_1df13cb0f7ea_2 p c ∧
    fact domain_1df13cb0f7ea_2.subject = .yes ∧ (domain_1df13cb0f7ea_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1df13cb0f7ea_2 p c fact other
example : check_1df13cb0f7ea_2 "江西省" "上饶市" (fun _ => .yes) .no = .included := by decide
example : check_1df13cb0f7ea_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1df13cb0f7ea_2 "江西省" "上饶市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文
第二十条　城市建筑物、构筑物应当符合下列要求：
（一）新建、改建、扩建的，形体、色彩和风格符合规划；
（二）临街建筑物及其防护、遮阳（雨）篷、空调外机等附属设施的设置，符合城市容貌标准；
（三）外观整洁完好。结构损坏、墙面剥离或者外立面污损的，及时修缮、维护和清洗。
分项义务 · 「城市建筑物、构筑物应当符合下列要求：」
-/
def check_b173d151d448_20 := review .obligation 3
theorem rule_b173d151d448_20 (xs : List Item) :
    check_b173d151d448_20 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_b173d151d448_20 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_b173d151d448_20 (List.replicate 3 .yes) = .clear := by decide
example : check_b173d151d448_20 (List.replicate 3 .unknown) = .pending := by decide
example : check_b173d151d448_20 (List.replicate 2 .no) = .wrongCount := by decide

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文
第二十二条　城市道路应当符合下列要求：
（一）路面平整，附属设施整洁完好，出现破损及时修复；
（二）交通信号灯、标志、标线、护栏、隔离墩、技术监控设备等设施的设置，符合国家标准和道路交通安全的相关规定。
任何单位和个人不得擅自在城市道路范围内设置道闸、路桩、地锁、隔离墩等设施，妨碍车辆和行人通行。
经批准临时占用、挖掘城市道路的，按照批准的时间、范围作业并及时恢复原状。
未经批准，不得在桥梁上架设管线。
分项义务 · 「城市道路应当符合下列要求：」
-/
def check_b173d151d448_22 := review .obligation 2
theorem rule_b173d151d448_22 (xs : List Item) :
    check_b173d151d448_22 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_b173d151d448_22 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_b173d151d448_22 (List.replicate 2 .yes) = .clear := by decide
example : check_b173d151d448_22 (List.replicate 2 .unknown) = .pending := by decide
example : check_b173d151d448_22 (List.replicate 1 .no) = .wrongCount := by decide

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文
第二十四条　管线建设和管理应当符合下列要求：
（一）标识清晰，档案完备；
（二）附属设施隐蔽设置；
（三）出现脱落、断裂、损坏等，及时修复；
（四）不得妨碍城市道路交通、影响城市整体景观；
（五）法律、法规、规章的其他规定。
禁止在地下管线安全范围内堆放物品、挖掘取土、倾倒腐蚀性废液（渣）。
分项义务 · 「管线建设和管理应当符合下列要求：」
-/
def check_b173d151d448_24 := review .obligation 5
theorem rule_b173d151d448_24 (xs : List Item) :
    check_b173d151d448_24 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b173d151d448_24 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b173d151d448_24 (List.replicate 5 .yes) = .clear := by decide
example : check_b173d151d448_24 (List.replicate 5 .unknown) = .pending := by decide
example : check_b173d151d448_24 (List.replicate 4 .no) = .wrongCount := by decide

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文
第二十六条　公共排水设施应当符合下列要求：
（一）井（沟）盖规范、完好，管网完整、通畅；
（二）泵站完好，运行正常，定期维护，及时修复；
（三）及时排放污水、雨后积水。
分项义务 · 「公共排水设施应当符合下列要求：」
-/
def check_b173d151d448_26 := review .obligation 3
theorem rule_b173d151d448_26 (xs : List Item) :
    check_b173d151d448_26 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_b173d151d448_26 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_b173d151d448_26 (List.replicate 3 .yes) = .clear := by decide
example : check_b173d151d448_26 (List.replicate 3 .unknown) = .pending := by decide
example : check_b173d151d448_26 (List.replicate 2 .no) = .wrongCount := by decide

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文
第三十条　城市绿化应当符合下列要求：
（一）设计、建设、管理、养护符合相关规范；
（二）注重景观、生态、游憩、防灾等功能，兼顾城市区域功能和生物多样性；
（三）绿地、绿化隔离带布局合理，与周边环境相协调；
（四）道路两侧及隔离带上种植的树木或者其他植物，与交通设施保持必要的距离，不遮挡路灯、交通信号灯、交通标志，不妨碍安全视距，不影响通行。
分项义务 · 「城市绿化应当符合下列要求：」
-/
def check_b173d151d448_30 := review .obligation 4
theorem rule_b173d151d448_30 (xs : List Item) :
    check_b173d151d448_30 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b173d151d448_30 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b173d151d448_30 (List.replicate 4 .yes) = .clear := by decide
example : check_b173d151d448_30 (List.replicate 4 .unknown) = .pending := by decide
example : check_b173d151d448_30 (List.replicate 3 .no) = .wrongCount := by decide

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文
第四十条　县级以上人民政府城市管理主管部门在不影响消防安全、道路通行和居民生活的前提下，可以划定临时设摊经营区域并公布。
进入临时设摊经营区域摆设摊点的经营者应当符合下列要求：
（一）按照规定的地点、时段、范围经营；
（二）按照规定配备经营设施和卫生设施，保持整洁完好、摆放有序；
（三）按照规定处理废弃物和污水，保持地面清洁；
（四）不得使用高噪声的方法招揽顾客；
（五）使用清洁能源，不得使用易产生油烟的方式进行烧烤；
（六）不得擅自转让、出租摊位。
分项义务 · 「进入临时设摊经营区域摆设摊点的经营者应当符合下列要求：」
-/
def check_b173d151d448_40 := review .obligation 6
theorem rule_b173d151d448_40 (xs : List Item) :
    check_b173d151d448_40 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b173d151d448_40 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b173d151d448_40 (List.replicate 6 .yes) = .clear := by decide
example : check_b173d151d448_40 (List.replicate 6 .unknown) = .pending := by decide
example : check_b173d151d448_40 (List.replicate 5 .no) = .wrongCount := by decide

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文
第四十一条　设置报刊亭、售货亭等亭棚，应当符合下列要求：
（一）按照批准设置、使用，不得亭外经营或者擅自改变用途；
（二）招牌、标志、照明灯光及遮阳篷等附属设施，符合有关规定和技术规范；
（三）保持亭棚内外立面整洁完好。
分项义务 · 「设置报刊亭、售货亭等亭棚，应当符合下列要求：」
-/
def check_b173d151d448_41 := review .obligation 3
theorem rule_b173d151d448_41 (xs : List Item) :
    check_b173d151d448_41 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_b173d151d448_41 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_b173d151d448_41 (List.replicate 3 .yes) = .clear := by decide
example : check_b173d151d448_41 (List.replicate 3 .unknown) = .pending := by decide
example : check_b173d151d448_41 (List.replicate 2 .no) = .wrongCount := by decide

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文
第四十四条　建筑垃圾由具有专业运输资格的企业使用专用车辆运输。建筑垃圾运输应当符合下列要求：
（一）按照规定时段、线路运输；
（二）安装行驶及装卸记录仪或者定位终端设备并保持正常使用；
（三）随车携带建筑垃圾处置核准文件；
（四）采取密闭或者其他措施防止遗撒、飞扬。
运输煤炭、砂石、土方、灰浆等散装、流体物料的，按照前款相关规定执行。
分项义务 · 「建筑垃圾运输应当符合下列要求：」
-/
def check_b173d151d448_44 := review .obligation 4
theorem rule_b173d151d448_44 (xs : List Item) :
    check_b173d151d448_44 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b173d151d448_44 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b173d151d448_44 (List.replicate 4 .yes) = .clear := by decide
example : check_b173d151d448_44 (List.replicate 4 .unknown) = .pending := by decide
example : check_b173d151d448_44 (List.replicate 3 .no) = .wrongCount := by decide

/- 《上饶市弋阳腔保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e54fe0986e7a
原文
第二条　本市行政区域内弋阳腔的保护、传承与发展，适用本条例。
地域和事项 · 「本市行政区域内弋阳腔的保护、传承与发展，适用本条例。」
-/
def domain_40f0c8934f18_2 : Domain := ⟨"江西省", "上饶市", "弋阳腔的保护、传承与发展", false⟩
def check_40f0c8934f18_2 := route domain_40f0c8934f18_2
theorem rule_40f0c8934f18_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_40f0c8934f18_2 p c fact other = .included ↔ territory domain_40f0c8934f18_2 p c ∧
    fact domain_40f0c8934f18_2.subject = .yes ∧ (domain_40f0c8934f18_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_40f0c8934f18_2 p c fact other
example : check_40f0c8934f18_2 "江西省" "上饶市" (fun _ => .yes) .no = .included := by decide
example : check_40f0c8934f18_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_40f0c8934f18_2 "江西省" "上饶市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上饶市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c18375542d9
原文
第二条　本市行政区域内燃气安全管理及其相关活动，适用本条例。
地域和事项 · 「本市行政区域内燃气安全管理及其相关活动，适用本条例。」
-/
def domain_b5f1390bb0a3_2 : Domain := ⟨"江西省", "上饶市", "燃气安全管理及其相关活动", false⟩
def check_b5f1390bb0a3_2 := route domain_b5f1390bb0a3_2
theorem rule_b5f1390bb0a3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b5f1390bb0a3_2 p c fact other = .included ↔ territory domain_b5f1390bb0a3_2 p c ∧
    fact domain_b5f1390bb0a3_2.subject = .yes ∧ (domain_b5f1390bb0a3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b5f1390bb0a3_2 p c fact other
example : check_b5f1390bb0a3_2 "江西省" "上饶市" (fun _ => .yes) .no = .included := by decide
example : check_b5f1390bb0a3_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b5f1390bb0a3_2 "江西省" "上饶市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上饶市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c18375542d9
原文
第十二条　车用燃气经营者在经营活动中应当遵守下列规定：
（一）车载储气瓶组拖车或者槽车在划定的区域内停放；
（二）不得在燃气泄漏、燃气压力异常、附近发生火灾、雷暴天气等危险情况下加气或者卸气；
（三）加气站内车载储气瓶组拖车储气设施的容积、槽车储罐的单罐容积，及其总容积均不得超过核定的标准；
（四）不得为无气瓶使用登记证或者与使用登记信息不一致的气瓶充装燃气；
（五）不得为超期未检、翻新、报废或者存在安全隐患的气瓶充装燃气；
（六）法律、法规的其他规定。
分项义务 · 「车用燃气经营者在经营活动中应当遵守下列规定：」
-/
def check_b5f1390bb0a3_12 := review .obligation 6
theorem rule_b5f1390bb0a3_12 (xs : List Item) :
    check_b5f1390bb0a3_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b5f1390bb0a3_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b5f1390bb0a3_12 (List.replicate 6 .yes) = .clear := by decide
example : check_b5f1390bb0a3_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_b5f1390bb0a3_12 (List.replicate 5 .no) = .wrongCount := by decide

/- 《上饶市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c18375542d9
原文
第十三条　燃气用户应当遵守下列规定：
（一）使用符合国家标准、适配的燃气燃烧器具、气瓶、调压器和连接管，及时更换国家明令淘汰或者使用年限已届满的燃气燃烧器具和连接管；
（二）配合燃气经营者进行安全检查，及时消除安全隐患；
（三）户内设施安装后未经管道燃气经营者通气点火不得擅自使用；
（四）不得使用明火检查泄漏；
（五）不得违反安全用气规定将安装有燃气设施的场所改为卧室、浴室等；
（六）不得在安装燃气计量装置、阀门等燃气设施的房间内堆放易燃易爆物品；
（七）法律、法规和其他有关安全用气的规定。
分项义务 · 「燃气用户应当遵守下列规定：」
-/
def check_b5f1390bb0a3_13 := review .obligation 7
theorem rule_b5f1390bb0a3_13 (xs : List Item) :
    check_b5f1390bb0a3_13 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_b5f1390bb0a3_13 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_b5f1390bb0a3_13 (List.replicate 7 .yes) = .clear := by decide
example : check_b5f1390bb0a3_13 (List.replicate 7 .unknown) = .pending := by decide
example : check_b5f1390bb0a3_13 (List.replicate 6 .no) = .wrongCount := by decide

/- 《上饶市矿区生态修复与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0b454dfa1582
原文
第二条　本市行政区域内矿区生态修复与修复后资源利用及其监督管理等活动，适用本条例。
本条例所称矿区生态修复，是指对因矿产资源开采活动而遭受破坏的矿区生态环境进行治理和恢复的过程。
地域和事项 · 「本市行政区域内矿区生态修复与修复后资源利用及其监督管理等活动，适用本条例。」
-/
def domain_b3860ac16f17_2 : Domain := ⟨"江西省", "上饶市", "矿区生态修复与修复后资源利用及其监督管理等活动", false⟩
def check_b3860ac16f17_2 := route domain_b3860ac16f17_2
theorem rule_b3860ac16f17_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b3860ac16f17_2 p c fact other = .included ↔ territory domain_b3860ac16f17_2 p c ∧
    fact domain_b3860ac16f17_2.subject = .yes ∧ (domain_b3860ac16f17_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b3860ac16f17_2 p c fact other
example : check_b3860ac16f17_2 "江西省" "上饶市" (fun _ => .yes) .no = .included := by decide
example : check_b3860ac16f17_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b3860ac16f17_2 "江西省" "上饶市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文
第三十三条　在道路上驾驶非机动车，应当遵守下列规定：
（一）不得在道路上追逐竞驶、驾驶表演；
（二）驾驶、乘坐电动自行车佩戴安全头盔；
（三）不得以手持方式接打电话、浏览电子设备；
（四）夜间驾驶电动自行车时，开启照明灯光；
（五）行经公交站点，学校、医院出入口等路段时避让行人；
（六）进出道路不得妨碍其他车辆、行人正常通行；
（七）同车道行驶的非机动车，后车与前车保持足以采取紧急制动措施的安全距离；
（八）遇行人横过道路时，停车让行或者主动避让；
（九）法律、法规的其他规定。
分项义务 · 「在道路上驾驶非机动车，应当遵守下列规定：」
-/
def check_5d7f81370d13_33 := review .obligation 9
theorem rule_5d7f81370d13_33 (xs : List Item) :
    check_5d7f81370d13_33 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_5d7f81370d13_33 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_5d7f81370d13_33 (List.replicate 9 .yes) = .clear := by decide
example : check_5d7f81370d13_33 (List.replicate 9 .unknown) = .pending := by decide
example : check_5d7f81370d13_33 (List.replicate 8 .no) = .wrongCount := by decide

end LocalLaw.Supplement
