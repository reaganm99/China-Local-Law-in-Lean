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

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文
第二条　本市行政区域内的住宅物业管理及其监督管理活动，适用本条例。
本条例所称住宅物业管理，是指住宅区内的业主通过选聘物业服务企业，按照物业服务合同约定，对物业服务区域内的建筑物、构筑物及配套的设施设备和相关场地进行维修、养护、管理，维护物业服务区域内的环境卫生和相关秩序的活动。
地域和事项 · 「本市行政区域内的住宅物业管理及其监督管理活动，适用本条例。」
-/
def domain_fce4f4cb8ec2_2 : Domain := ⟨"陕西省", "商洛市", "的住宅物业管理及其监督管理活动", false⟩
def check_fce4f4cb8ec2_2 := route domain_fce4f4cb8ec2_2
theorem rule_fce4f4cb8ec2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fce4f4cb8ec2_2 p c fact other = .included ↔ territory domain_fce4f4cb8ec2_2 p c ∧
    fact domain_fce4f4cb8ec2_2.subject = .yes ∧ (domain_fce4f4cb8ec2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fce4f4cb8ec2_2 p c fact other
example : check_fce4f4cb8ec2_2 "陕西省" "商洛市" (fun _ => .yes) .no = .included := by decide
example : check_fce4f4cb8ec2_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fce4f4cb8ec2_2 "陕西省" "商洛市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文
第十二条　业主应当依法履行下列义务：
（一）遵守管理规约（临时管理规约）、业主大会议事规则以及物业服务区域内治安、环保、消防、公共卫生、动物管理以及物业装饰装修和使用等方面的法律、法规；
（二）执行业主大会、业主委员会或者物业管理委员会依法作出的决定；
（三）依照物业服务合同约定缴纳物业费；
（四）依照规定缴纳维修资金；
（五）配合物业服务企业实施物业服务以及配合物业服务企业执行政府依法实施的应急响应预案和其他管理措施；
（六）法律、法规规定的其他义务。
分项义务 · 「业主应当依法履行下列义务：」
-/
def check_fce4f4cb8ec2_12 := review .obligation 6
theorem rule_fce4f4cb8ec2_12 (xs : List Item) :
    check_fce4f4cb8ec2_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_fce4f4cb8ec2_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_fce4f4cb8ec2_12 (List.replicate 6 .yes) = .clear := by decide
example : check_fce4f4cb8ec2_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_fce4f4cb8ec2_12 (List.replicate 5 .no) = .wrongCount := by decide

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文
第二十四条　业主委员会履行下列职责：
（一）执行业主大会的决定；
（二）召集业主大会会议，报告物业服务合同的实施情况；
（三）代表业主与业主大会选聘的物业服务企业签订物业服务合同；
（四）审核需要业主分摊的费用；
（五）监督管理业主共有收益；
（六）及时了解业主、其他物业使用人的意见和建议，监督和协助物业服务企业履行物业服务合同；
（七）监督管理规约、物业管理制度的遵守和执行；
（八）调解物业使用纠纷；
（九）业主大会赋予的其他职责。
分项义务 · 「业主委员会履行下列职责：」
-/
def check_fce4f4cb8ec2_24 := review .obligation 9
theorem rule_fce4f4cb8ec2_24 (xs : List Item) :
    check_fce4f4cb8ec2_24 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_fce4f4cb8ec2_24 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_fce4f4cb8ec2_24 (List.replicate 9 .yes) = .clear := by decide
example : check_fce4f4cb8ec2_24 (List.replicate 9 .unknown) = .pending := by decide
example : check_fce4f4cb8ec2_24 (List.replicate 8 .no) = .wrongCount := by decide

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文
第二十五条　业主委员会成员不得有下列行为：
（一）接受本物业服务区域的物业服务企业及其利害关系人提供的利益或者财物；
（二）承揽本物业服务区域的物业服务企业的业务或者推荐他人到该物业服务企业工作；
（三）其他可能妨碍公正履行职务或者损害业主利益的行为。
镇人民政府或者街道办事处应当对业主委员会及其成员的履职情况予以监督。对于业主委员会及其成员履职中违反法律、法规的行为，应当及时制止和通报全体业主，并向业主大会提出撤销业主委员会成员资格或者重新选举业主委员会的建议。
分项禁止 · 「业主委员会成员不得有下列行为：」
-/
def check_fce4f4cb8ec2_25 := review .prohibition 3
theorem rule_fce4f4cb8ec2_25 (xs : List Item) :
    check_fce4f4cb8ec2_25 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_fce4f4cb8ec2_25 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_fce4f4cb8ec2_25 (List.replicate 3 .no) = .clear := by decide
example : check_fce4f4cb8ec2_25 (List.replicate 3 .unknown) = .pending := by decide
example : check_fce4f4cb8ec2_25 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文
第七十三条　市物业管理行政主管部门应当履行下列职责：
（一）建立和完善专业化、社会化、市场化、法治化的物业管理机制；
（二）建立全市物业管理行政监督管理综合平台和物业管理行业信用信息平台，定期评定物业服务企业信用等级；
（三）统筹全市住宅专项维修资金监督管理工作；
（四）制定物业服务标准、前期物业管理招标投标、物业服务企业信用管理等配套实施办法；
（五）指导、监督各县（区）开展物业管理行政监管工作；
（六）法律、法规规定的其他职责。
分项义务 · 「市物业管理行政主管部门应当履行下列职责：」
-/
def check_fce4f4cb8ec2_73 := review .obligation 6
theorem rule_fce4f4cb8ec2_73 (xs : List Item) :
    check_fce4f4cb8ec2_73 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_fce4f4cb8ec2_73 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_fce4f4cb8ec2_73 (List.replicate 6 .yes) = .clear := by decide
example : check_fce4f4cb8ec2_73 (List.replicate 6 .unknown) = .pending := by decide
example : check_fce4f4cb8ec2_73 (List.replicate 5 .no) = .wrongCount := by decide

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文
第七十四条　县（区）物业管理行政主管部门应当履行下列职责：
（一）监督前期物业管理招投标活动；
（二）前期物业服务合同、临时管理规约、物业服务合同、项目承接查验、业主委员会的备案；
（三）按照职权划分监督管理住宅专项维修资金；
（四）指导和督促镇人民政府或者街道办事处依法组织成立业主大会；
（五）划分物业服务区域；
（六）组织开展辖区内物业管理项目调查，建立相关物业管理档案；
（七）定期开展物业服务质量检查，征集、考核、评价、汇总、核查和监管物业服务企业及项目负责人的信用信息工作，并接受查询；
（八）指导、服务和监督镇人民政府或者街道办事处协调处理物业管理矛盾纠纷；
（九）定期培训镇人民政府或者街道办事处、居民委员会物业管理相关工作人员和业主委员会组成人员；
（十）法律、法规规定的其他职责。
分项义务 · 「县（区）物业管理行政主管部门应当履行下列职责：」
-/
def check_fce4f4cb8ec2_74 := review .obligation 10
theorem rule_fce4f4cb8ec2_74 (xs : List Item) :
    check_fce4f4cb8ec2_74 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_fce4f4cb8ec2_74 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_fce4f4cb8ec2_74 (List.replicate 10 .yes) = .clear := by decide
example : check_fce4f4cb8ec2_74 (List.replicate 10 .unknown) = .pending := by decide
example : check_fce4f4cb8ec2_74 (List.replicate 9 .no) = .wrongCount := by decide

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文
第七十五条　镇人民政府或者街道办事处应当履行下列职责：
（一）组织、指导和协调本辖区内各物业服务区域业主大会的成立，业主委员会的选举和换届、物业管理委员会的组建；
（二）指导和监督业主大会、业主委员会和物业管理委员会依法履行职责；
（三）建立物业管理矛盾投诉调解机制，调解物业管理矛盾纠纷；
（四）协调和监督老旧小区物业服务管理以及物业服务管理与社区建设之间的关系；
（五）法律、法规规定的其他职责。
分项义务 · 「镇人民政府或者街道办事处应当履行下列职责：」
-/
def check_fce4f4cb8ec2_75 := review .obligation 5
theorem rule_fce4f4cb8ec2_75 (xs : List Item) :
    check_fce4f4cb8ec2_75 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_fce4f4cb8ec2_75 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_fce4f4cb8ec2_75 (List.replicate 5 .yes) = .clear := by decide
example : check_fce4f4cb8ec2_75 (List.replicate 5 .unknown) = .pending := by decide
example : check_fce4f4cb8ec2_75 (List.replicate 4 .no) = .wrongCount := by decide

/- 《商洛市农村居民饮水安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feada332b1a8b
原文
第二条　本市行政区域内从事农村居民饮水安全的水源保护、工程建设管理、供水用水及水质检测监督等相关活动，适用本条例。
地域和事项 · 「本市行政区域内从事农村居民饮水安全的水源保护、工程建设管理、供水用水及水质检测监督等相关活动，适用本条例。」
-/
def domain_fa45f9e20bd7_2 : Domain := ⟨"陕西省", "商洛市", "从事农村居民饮水安全的水源保护、工程建设管理、供水用水及水质检测监督等相关活动", false⟩
def check_fa45f9e20bd7_2 := route domain_fa45f9e20bd7_2
theorem rule_fa45f9e20bd7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fa45f9e20bd7_2 p c fact other = .included ↔ territory domain_fa45f9e20bd7_2 p c ∧
    fact domain_fa45f9e20bd7_2.subject = .yes ∧ (domain_fa45f9e20bd7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fa45f9e20bd7_2 p c fact other
example : check_fa45f9e20bd7_2 "陕西省" "商洛市" (fun _ => .yes) .no = .included := by decide
example : check_fa45f9e20bd7_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fa45f9e20bd7_2 "陕西省" "商洛市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《商洛市农村居民饮水安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feada332b1a8b
原文
第十三条　在农村居民饮水水源二级保护区内，除遵守本条例第十二条的规定外，还禁止下列行为：
（一）新建、改建、扩建排放污染物的建设项目；
（二）堆放化工原料、矿物油类及有毒有害物品；
（三）设置排污口；
（四）擅自凿井取水；
（五）从事规模化畜禽养殖；
（六）从事经营性取土、采石、采砂等活动。
保护区内排放的污水必须达到规定标准，固体废弃物必须及时运出保护区处理；已建成的排放污染物的建设项目，应当拆除或者关闭；从事网箱养殖、旅游等活动的，应当按照规定采取有效措施，防止污染饮水水体。
分项禁止 · 「在农村居民饮水水源二级保护区内，除遵守本条例第十二条的规定外，还禁止下列行为：」
-/
def check_fa45f9e20bd7_13 := review .prohibition 6
theorem rule_fa45f9e20bd7_13 (xs : List Item) :
    check_fa45f9e20bd7_13 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_fa45f9e20bd7_13 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_fa45f9e20bd7_13 (List.replicate 6 .no) = .clear := by decide
example : check_fa45f9e20bd7_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_fa45f9e20bd7_13 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《商洛市农村居民饮水安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feada332b1a8b
原文
第十四条　在饮水水源一级保护区内，除遵守本条例第十二条、第十三条的规定外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）勘探、开采矿产资源；
（三）从事网箱养殖业；
（四）旅游和旅游开发活动；
（五）堆放工业固体废弃物、垃圾、粪便和其他有毒有害物品；
（六）建立墓地和掩埋动物尸体；
（七）游泳、垂钓等可能污染饮水水源的其他行为。
本条例施行前已有的排污口应当限期拆除；已有的旅游设施、采矿设施等污染源应当予以取缔；有害物质应当予以清除；已建成的与供水设施和保护水源无关的建设项目应当拆除或者关闭。
分项禁止 · 「在饮水水源一级保护区内，除遵守本条例第十二条、第十三条的规定外，还禁止下列行为：」
-/
def check_fa45f9e20bd7_14 := review .prohibition 7
theorem rule_fa45f9e20bd7_14 (xs : List Item) :
    check_fa45f9e20bd7_14 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_fa45f9e20bd7_14 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_fa45f9e20bd7_14 (List.replicate 7 .no) = .clear := by decide
example : check_fa45f9e20bd7_14 (List.replicate 7 .unknown) = .pending := by decide
example : check_fa45f9e20bd7_14 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《商洛市农村居民饮水安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feada332b1a8b
原文
第二十六条　公共供水实行特许经营制度。取得特许经营权的供水单位应当具备下列条件：
（一）有稳定的供水水源；
（二）有符合设计要求的供水设施；
（三）供水水质符合国家生活饮用水卫生标准；
（四）有水源水水质和供水水质检测能力；
（五）依法取得取水许可证和卫生许可证；
（六）有合格的从业人员；
（七）有保证安全、稳定供水的规章制度；
（八）符合法律、法规规定的其他条件。
鼓励组建区域性、专业化供水单位，对农村集中饮水安全工程实行统一经营管理。
分项义务 · 「取得特许经营权的供水单位应当具备下列条件：」
-/
def check_fa45f9e20bd7_26 := review .obligation 8
theorem rule_fa45f9e20bd7_26 (xs : List Item) :
    check_fa45f9e20bd7_26 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_fa45f9e20bd7_26 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_fa45f9e20bd7_26 (List.replicate 8 .yes) = .clear := by decide
example : check_fa45f9e20bd7_26 (List.replicate 8 .unknown) = .pending := by decide
example : check_fa45f9e20bd7_26 (List.replicate 7 .no) = .wrongCount := by decide

/- 《商洛市农村居民饮水安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feada332b1a8b
原文
第二十七条　供水单位应当履行下列义务：
（一）供水水量、水质和水压符合国家规定标准，供水安全稳定；
（二）依照核定的价格计量收费；
（三）定期检查、维护供水设施；
（四）设立供水事故抢修电话，并向社会公布；
（五）建立规范的供水档案管理制度；
（六）建立水源水、出厂水、管网末梢水水质定期检测制度，并向市、县（区）人民政府卫生健康部门和水行政主管部门报告检测结果；
（七）接受水行政主管部门、卫生健康、生态环境等部门和用水户的监督。
分项义务 · 「供水单位应当履行下列义务：」
-/
def check_fa45f9e20bd7_27 := review .obligation 7
theorem rule_fa45f9e20bd7_27 (xs : List Item) :
    check_fa45f9e20bd7_27 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_fa45f9e20bd7_27 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_fa45f9e20bd7_27 (List.replicate 7 .yes) = .clear := by decide
example : check_fa45f9e20bd7_27 (List.replicate 7 .unknown) = .pending := by decide
example : check_fa45f9e20bd7_27 (List.replicate 6 .no) = .wrongCount := by decide

/- 《商洛市农村居民饮水安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feada332b1a8b
原文
第二十九条　用水户应当遵守下列规定：
（一）节约用水；
（二）按时交纳水费，不得拖欠或者拒付；
（三）不得擅自改变用水性质；
（四）不得盗用或者擅自向其他单位和个人转供用水；
（五）不得在饮水供水管道上安装其他取水设施；
（六）变更、暂停或者终止用水，应到供水单位办理相关手续；
（七）保证水表的正常使用，管理好入户设施，防止漏水爆管等。
分项义务 · 「用水户应当遵守下列规定：」
-/
def check_fa45f9e20bd7_29 := review .obligation 7
theorem rule_fa45f9e20bd7_29 (xs : List Item) :
    check_fa45f9e20bd7_29 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_fa45f9e20bd7_29 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_fa45f9e20bd7_29 (List.replicate 7 .yes) = .clear := by decide
example : check_fa45f9e20bd7_29 (List.replicate 7 .unknown) = .pending := by decide
example : check_fa45f9e20bd7_29 (List.replicate 6 .no) = .wrongCount := by decide

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文
第二条　本条例适用于本市行政区域内大气污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内大气污染防治及其监督管理活动。」
-/
def domain_b5e6b62656eb_2 : Domain := ⟨"陕西省", "商洛市", "大气污染防治及其监督管理活动", false⟩
def check_b5e6b62656eb_2 := route domain_b5e6b62656eb_2
theorem rule_b5e6b62656eb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b5e6b62656eb_2 p c fact other = .included ↔ territory domain_b5e6b62656eb_2 p c ∧
    fact domain_b5e6b62656eb_2.subject = .yes ∧ (domain_b5e6b62656eb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b5e6b62656eb_2 p c fact other
example : check_b5e6b62656eb_2 "陕西省" "商洛市" (fun _ => .yes) .no = .included := by decide
example : check_b5e6b62656eb_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b5e6b62656eb_2 "陕西省" "商洛市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《商洛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193491d02ef445d
原文
第二条　本市行政区域内的文明行为促进及其相关工作，适用本条例。
本条例所称文明行为，是指遵守宪法、法律和法规，体现社会主义核心价值观，符合社会主义道德和公序良俗要求，推动社会进步的行为。
地域和事项 · 「本市行政区域内的文明行为促进及其相关工作，适用本条例。」
-/
def domain_230b6b215b5e_2 : Domain := ⟨"陕西省", "商洛市", "的文明行为促进及其相关工作", false⟩
def check_230b6b215b5e_2 := route domain_230b6b215b5e_2
theorem rule_230b6b215b5e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_230b6b215b5e_2 p c fact other = .included ↔ territory domain_230b6b215b5e_2 p c ∧
    fact domain_230b6b215b5e_2.subject = .yes ∧ (domain_230b6b215b5e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_230b6b215b5e_2 p c fact other
example : check_230b6b215b5e_2 "陕西省" "商洛市" (fun _ => .yes) .no = .included := by decide
example : check_230b6b215b5e_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_230b6b215b5e_2 "陕西省" "商洛市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《商洛市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada5a687fd1
原文
第二条　本市行政区域内烟花爆竹燃放及其管理活动，适用本条例。
地域和事项 · 「本市行政区域内烟花爆竹燃放及其管理活动，适用本条例。」
-/
def domain_9c05a0e62d30_2 : Domain := ⟨"陕西省", "商洛市", "烟花爆竹燃放及其管理活动", false⟩
def check_9c05a0e62d30_2 := route domain_9c05a0e62d30_2
theorem rule_9c05a0e62d30_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9c05a0e62d30_2 p c fact other = .included ↔ territory domain_9c05a0e62d30_2 p c ∧
    fact domain_9c05a0e62d30_2.subject = .yes ∧ (domain_9c05a0e62d30_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9c05a0e62d30_2 p c fact other
example : check_9c05a0e62d30_2 "陕西省" "商洛市" (fun _ => .yes) .no = .included := by decide
example : check_9c05a0e62d30_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9c05a0e62d30_2 "陕西省" "商洛市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《商洛市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ab208994bb0
原文
第十五条　市、县（区）人民政府应当对陕南民歌代表性传承人给予场所、经费等支持，保障其开展传承传播活动。
鼓励陕南民歌代表性传承人、文艺工作者设立传习所（工作室）开展传承传播活动。
陕南民歌代表性传承人选按照非物质文化遗产代表性项目的代表性传承人认定程序执行。传承人应当履行下列义务：
（一）开展传承活动，培养后继人才；
（二）妥善保存相关的实物、资料；
（三）配合文化主管部门和其他有关部门进行非物质文化遗产调查；
（四）参与非物质文化遗产公益性宣传。
分项义务 · 「传承人应当履行下列义务：」
-/
def check_b5ce8fb7e257_15 := review .obligation 4
theorem rule_b5ce8fb7e257_15 (xs : List Item) :
    check_b5ce8fb7e257_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b5ce8fb7e257_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b5ce8fb7e257_15 (List.replicate 4 .yes) = .clear := by decide
example : check_b5ce8fb7e257_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_b5ce8fb7e257_15 (List.replicate 3 .no) = .wrongCount := by decide

end LocalLaw.Supplement
