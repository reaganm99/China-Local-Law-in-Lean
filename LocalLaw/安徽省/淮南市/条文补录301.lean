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

/- 《淮南市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea3fee29b8
原文
第二条　本条例适用于本市行政区域内的中小学校（以下称学校）学生人身伤害事故的预防与教育教学活动期间学生人身伤害事故的处理。
地域和事项 · 「本条例适用于本市行政区域内的中小学校（以下称学校）学生人身伤害事故的预防与教育教学活动期间学生人身伤害事故的处理。」
-/
def domain_328fb01f80c8_2 : Domain := ⟨"安徽省", "淮南市", "的中小学校（以下称学校）学生人身伤害事故的预防与教育教学活动期间学生人身伤害事故的处理", false⟩
def check_328fb01f80c8_2 := route domain_328fb01f80c8_2
theorem rule_328fb01f80c8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_328fb01f80c8_2 p c fact other = .included ↔ territory domain_328fb01f80c8_2 p c ∧
    fact domain_328fb01f80c8_2.subject = .yes ∧ (domain_328fb01f80c8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_328fb01f80c8_2 p c fact other
example : check_328fb01f80c8_2 "安徽省" "淮南市" (fun _ => .yes) .no = .included := by decide
example : check_328fb01f80c8_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_328fb01f80c8_2 "安徽省" "淮南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淮南市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea3fee29b8
原文
第九条　公安机关应当履行下列职责：
（一）指导和监督学校做好安全保卫工作，加强学校及其周边的治安管理，及时制止和查处危害学生人身安全的违法犯罪行为；
（二）协助学校开展治安防范、消防和交通安全知识教育活动；
（三）指导和监督学校做好防火工作，定期对学校进行消防安全监督检查，督促学校消除消防安全隐患；
（四）加强学校周边道路的交通安全管理，依法在学校门前道路设置交通警示和限速标志、施划人行横线；在交通复杂路段的学校上下学时间，部署警力维护道路交通秩序；
（五）加强对校车及驾驶人员的安全管理和监督检查。
分项义务 · 「公安机关应当履行下列职责：」
-/
def check_328fb01f80c8_9 := review .obligation 5
theorem rule_328fb01f80c8_9 (xs : List Item) :
    check_328fb01f80c8_9 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_328fb01f80c8_9 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_328fb01f80c8_9 (List.replicate 5 .yes) = .clear := by decide
example : check_328fb01f80c8_9 (List.replicate 5 .unknown) = .pending := by decide
example : check_328fb01f80c8_9 (List.replicate 4 .no) = .wrongCount := by decide

/- 《淮南市产品质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07605d44c7b
原文
第二条　本条例适用于本市行政区域内产品质量的基础支撑、创新驱动、品牌引领、保障服务、监督管理等促进活动。
地域和事项 · 「本条例适用于本市行政区域内产品质量的基础支撑、创新驱动、品牌引领、保障服务、监督管理等促进活动。」
-/
def domain_59c390957df4_2 : Domain := ⟨"安徽省", "淮南市", "产品质量的基础支撑、创新驱动、品牌引领、保障服务、监督管理等促进活动", false⟩
def check_59c390957df4_2 := route domain_59c390957df4_2
theorem rule_59c390957df4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_59c390957df4_2 p c fact other = .included ↔ territory domain_59c390957df4_2 p c ∧
    fact domain_59c390957df4_2.subject = .yes ∧ (domain_59c390957df4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_59c390957df4_2 p c fact other
example : check_59c390957df4_2 "安徽省" "淮南市" (fun _ => .yes) .no = .included := by decide
example : check_59c390957df4_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_59c390957df4_2 "安徽省" "淮南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淮南市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f
原文
第二条　本条例适用于本市行政区域内的住宅小区物业管理活动及其监管。
本条例所称物业管理，是指业主通过选聘物业服务企业，由业主和物业服务企业按照物业服务合同约定对建筑物、构筑物及配套的设施设备和相关场地进行维修、养护、管理，维护物业管理区域内的环境卫生和相关秩序的活动。
地域和事项 · 「本条例适用于本市行政区域内的住宅小区物业管理活动及其监管。」
-/
def domain_07db8bafcc31_2 : Domain := ⟨"安徽省", "淮南市", "的住宅小区物业管理活动及其监管", false⟩
def check_07db8bafcc31_2 := route domain_07db8bafcc31_2
theorem rule_07db8bafcc31_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_07db8bafcc31_2 p c fact other = .included ↔ territory domain_07db8bafcc31_2 p c ∧
    fact domain_07db8bafcc31_2.subject = .yes ∧ (domain_07db8bafcc31_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_07db8bafcc31_2 p c fact other
example : check_07db8bafcc31_2 "安徽省" "淮南市" (fun _ => .yes) .no = .included := by decide
example : check_07db8bafcc31_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_07db8bafcc31_2 "安徽省" "淮南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淮南市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f
原文
第五条　市住房和城乡建设管理部门负责本市住宅小区物业管理活动的监管工作，履行下列职责：
（一）拟定、制定和宣传物业管理相关政策措施；
（二）制定管理规约、业主大会议事规则等示范文本和技术规范；
（三）指导、监督县区依法开展物业管理相关工作；
（四）指导、监督和管理物业管理招投标活动；
（五）监督、管理建筑物及其附属设施的维修资金（以下简称专项维修资金）；
（六）建立健全物业管理诚信档案制度；
（七）建立统一的物业管理信息系统；
（八）指导和监督本市物业管理协会开展行业自律和服务工作；
（九）监管工程质量保证金；
（十）监督建设单位履行建筑工程质量保修责任；
（十一）受理房屋质量和供水、供气、供热问题的投诉；
（十二）法律、法规规定的其他职责。
分项义务 · 「市住房和城乡建设管理部门负责本市住宅小区物业管理活动的监管工作，履行下列职责：」
-/
def check_07db8bafcc31_5 := review .obligation 12
theorem rule_07db8bafcc31_5 (xs : List Item) :
    check_07db8bafcc31_5 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_07db8bafcc31_5 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_07db8bafcc31_5 (List.replicate 12 .yes) = .clear := by decide
example : check_07db8bafcc31_5 (List.replicate 12 .unknown) = .pending := by decide
example : check_07db8bafcc31_5 (List.replicate 11 .no) = .wrongCount := by decide

/- 《淮南市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f
原文
第六条　县住房和城乡建设管理部门负责本行政区域内住宅小区物业管理活动的监管工作，履行下列职责：
（一）指导、监督街道办事处、乡镇人民政府开展物业管理工作；
（二）负责临时管理规约、物业服务合同、承接查验、业主委员会有关材料备案工作；
（三）指导、监督和管理物业管理招投标活动；
（四）监督、管理专项维修资金；
（五）采集、核查物业服务企业信用信息，建立物业管理诚信档案，并接受查询；
（六）组织业主委员会成员、物业服务从业人员、居（村）民委员会成员等开展物业管理知识培训；
（七）组织推动老旧住宅小区实施市场化物业管理；
（八）监管工程质量保证金；
（九）监督建设单位履行建筑工程质量保修责任；
（十）受理房屋质量和供水、供气、供热问题的投诉；
（十一）法律、法规规定的其他职责。
市辖区住房和城乡建设管理部门应当履行前款第一项至第三项、第五项至第十一项规定的职责。
分项义务 · 「县住房和城乡建设管理部门负责本行政区域内住宅小区物业管理活动的监管工作，履行下列职责：」
-/
def check_07db8bafcc31_6 := review .obligation 11
theorem rule_07db8bafcc31_6 (xs : List Item) :
    check_07db8bafcc31_6 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_07db8bafcc31_6 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_07db8bafcc31_6 (List.replicate 11 .yes) = .clear := by decide
example : check_07db8bafcc31_6 (List.replicate 11 .unknown) = .pending := by decide
example : check_07db8bafcc31_6 (List.replicate 10 .no) = .wrongCount := by decide

/- 《淮南市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f
原文
第十四条　业主委员会是业主大会的执行机构，接受业主大会和业主的监督，履行下列职责：
（一）执行业主大会的决定和决议；
（二）召集业主大会会议，报告业主委员会工作和物业管理实施情况，报告业主大会、业主委员会工作经费和公共收益的分配与使用情况，制作、保存业主大会会议记录；
（三）拟定物业服务企业选聘、续聘、解聘方案并提请业主大会决定，根据业主大会的决定代表业主与物业服务企业订立、解除物业服务合同；
（四）拟定公共收益的使用、管理方案，提请业主大会决定；
（五）及时了解业主、物业使用人、物业服务企业的意见和建议，监督和协助物业服务企业履行物业服务合同；
（六）监督管理规约的实施；
（七）督促业主交纳物业服务费及其他相关费用；
（八）组织和监督专项维修资金的筹集和使用；
（九）调解物业使用、维护和管理等方面的纠纷；
（十）法律、法规规定和业主大会赋予的其他职责。
分项义务 · 「业主委员会是业主大会的执行机构，接受业主大会和业主的监督，履行下列职责：」
-/
def check_07db8bafcc31_14 := review .obligation 10
theorem rule_07db8bafcc31_14 (xs : List Item) :
    check_07db8bafcc31_14 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_07db8bafcc31_14 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_07db8bafcc31_14 (List.replicate 10 .yes) = .clear := by decide
example : check_07db8bafcc31_14 (List.replicate 10 .unknown) = .pending := by decide
example : check_07db8bafcc31_14 (List.replicate 9 .no) = .wrongCount := by decide

/- 《淮南市保护和奖励见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284072c77ff4
原文
第九条　申报见义勇为行为应当提供下列材料：
（一）见义勇为人员的身份证明；
（二）见义勇为事迹材料；
（三）受益人、证人或者相关单位、个人提供的证明。
本市公民在外地见义勇为的，需提供行为发生地见义勇为工作机构或者相关机构出具的证明。
分项义务 · 「申报见义勇为行为应当提供下列材料：」
-/
def check_9043f43d9c55_9 := review .obligation 3
theorem rule_9043f43d9c55_9 (xs : List Item) :
    check_9043f43d9c55_9 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_9043f43d9c55_9 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_9043f43d9c55_9 (List.replicate 3 .yes) = .clear := by decide
example : check_9043f43d9c55_9 (List.replicate 3 .unknown) = .pending := by decide
example : check_9043f43d9c55_9 (List.replicate 2 .no) = .wrongCount := by decide

/- 《淮南市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5052a70d1498
原文
第二十六条　机动车停车场经营管理者应当遵守下列规定：
（一）在停车场出入口的显著位置设置统一的停车场标志、明码标价公示牌，公示经营管理者名称、营业执照、停车服务内容、收费标准和监督电话等；
（二）确保停车标志、标线清晰完整，照明、排水、通风、消防、信息管理系统等设施正常运行；
（三）工作人员佩戴统一标志，负责指挥车辆有序进出和停放；
（四）按照核定或者约定的标准收费，使用税务统一发票；
（五）维护场内车辆停放秩序，协助疏导停车场出入口的交通；
（六）法律、法规规定的其他规范。
分项义务 · 「机动车停车场经营管理者应当遵守下列规定：」
-/
def check_6c355f97f29f_26 := review .obligation 6
theorem rule_6c355f97f29f_26 (xs : List Item) :
    check_6c355f97f29f_26 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_6c355f97f29f_26 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_6c355f97f29f_26 (List.replicate 6 .yes) = .clear := by decide
example : check_6c355f97f29f_26 (List.replicate 6 .unknown) = .pending := by decide
example : check_6c355f97f29f_26 (List.replicate 5 .no) = .wrongCount := by decide

/- 《淮南市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da288cd84850
原文
第二条　本条例适用于本市行政区域内的公共资源交易及其监督管理活动。
本条例所称公共资源交易，是指涉及公共利益、公众安全的具有公有性、公益性的资源交易活动。
地域和事项 · 「本条例适用于本市行政区域内的公共资源交易及其监督管理活动。」
-/
def domain_ce3e65f7da7d_2 : Domain := ⟨"安徽省", "淮南市", "的公共资源交易及其监督管理活动", false⟩
def check_ce3e65f7da7d_2 := route domain_ce3e65f7da7d_2
theorem rule_ce3e65f7da7d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ce3e65f7da7d_2 p c fact other = .included ↔ territory domain_ce3e65f7da7d_2 p c ∧
    fact domain_ce3e65f7da7d_2.subject = .yes ∧ (domain_ce3e65f7da7d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ce3e65f7da7d_2 p c fact other
example : check_ce3e65f7da7d_2 "安徽省" "淮南市" (fun _ => .yes) .no = .included := by decide
example : check_ce3e65f7da7d_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ce3e65f7da7d_2 "安徽省" "淮南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淮南市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dfc9a7152
原文
第十九条　公园管理单位应当履行下列职责：
（一）建立、健全公园管理制度，并接受有关行政主管部门的监督、检查和指导；
（二）加强公园的管理和维护，确保公园内设备、设施及建筑物、构筑物的安全；
（三）加强对植物景观的有效管理，做好园林植物的病虫害防治工作；
（四）实行优质服务，保持整洁的园容园貌和安静优美的游览环境；
（五）妥善保护和管理公园内重要自然景观、文物古迹以及名贵花卉、古树名木和字画、陈设、档案等；
（六）法律法规规定的其他职责。
分项义务 · 「公园管理单位应当履行下列职责：」
-/
def check_418d09fd4e43_19 := review .obligation 6
theorem rule_418d09fd4e43_19 (xs : List Item) :
    check_418d09fd4e43_19 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_418d09fd4e43_19 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_418d09fd4e43_19 (List.replicate 6 .yes) = .clear := by decide
example : check_418d09fd4e43_19 (List.replicate 6 .unknown) = .pending := by decide
example : check_418d09fd4e43_19 (List.replicate 5 .no) = .wrongCount := by decide

/- 《淮南市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dfc9a7152
原文
第二十一条　公园内从事经营活动的经营者应当遵守下列规定：
（一）从业人员佩带服务证上岗，文明经商，礼貌待客；
（二）不得擅自扩大经营面积，搭建经营设施，占用绿地、道路从事经营活动；
（三）商品的陈列、宣传不得影响景观和周围环境，不得对周边环境造成污染；
（四）不得经营低级庸俗项目；
（五）其他有关法律、法规的规定。
分项义务 · 「公园内从事经营活动的经营者应当遵守下列规定：」
-/
def check_418d09fd4e43_21 := review .obligation 5
theorem rule_418d09fd4e43_21 (xs : List Item) :
    check_418d09fd4e43_21 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_418d09fd4e43_21 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_418d09fd4e43_21 (List.replicate 5 .yes) = .clear := by decide
example : check_418d09fd4e43_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_418d09fd4e43_21 (List.replicate 4 .no) = .wrongCount := by decide

/- 《淮南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb247a151a6c
原文
第二十一条　养犬人携带犬只外出应当遵守下列规定：
（一）为犬只挂犬牌；
（二）为犬只束牵引带，牵引带长度不得超过1.5米；
（三）为大型犬只佩戴嘴套；
（四）由完全民事行为能力人牵引；
（五）主动避让老年人、残疾人、孕妇、儿童等人员，在拥挤场合收紧牵引带；
（六）乘坐电梯或者上下楼梯，避开高峰时间，主动避让他人，采取佩戴嘴套或者怀抱、装入犬袋（笼）等有效措施防止犬只伤人；
（七）即时清除犬只粪便。
单位饲养的大型犬、烈性犬应当圈（栓）养。犬只的活动不得超出其使用区域；因登记、免疫、诊疗等正当事由需要户外携带的，应当将犬只装入犬笼。
分项义务 · 「养犬人携带犬只外出应当遵守下列规定：」
-/
def check_78121957ff9c_21 := review .obligation 7
theorem rule_78121957ff9c_21 (xs : List Item) :
    check_78121957ff9c_21 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_78121957ff9c_21 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_78121957ff9c_21 (List.replicate 7 .yes) = .clear := by decide
example : check_78121957ff9c_21 (List.replicate 7 .unknown) = .pending := by decide
example : check_78121957ff9c_21 (List.replicate 6 .no) = .wrongCount := by decide

/- 《淮南市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b84855953404d
原文
第二条　本条例适用于本市行政区域内反餐饮浪费及其宣传教育、监督管理等活动。
地域和事项 · 「本条例适用于本市行政区域内反餐饮浪费及其宣传教育、监督管理等活动。」
-/
def domain_6d7eafdbf981_2 : Domain := ⟨"安徽省", "淮南市", "反餐饮浪费及其宣传教育、监督管理等活动", false⟩
def check_6d7eafdbf981_2 := route domain_6d7eafdbf981_2
theorem rule_6d7eafdbf981_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6d7eafdbf981_2 p c fact other = .included ↔ territory domain_6d7eafdbf981_2 p c ∧
    fact domain_6d7eafdbf981_2.subject = .yes ∧ (domain_6d7eafdbf981_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6d7eafdbf981_2 p c fact other
example : check_6d7eafdbf981_2 "安徽省" "淮南市" (fun _ => .yes) .no = .included := by decide
example : check_6d7eafdbf981_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6d7eafdbf981_2 "安徽省" "淮南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淮南市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca6e600af7
原文
第二条　本条例适用于本市行政区域内地名的命名、更名、销名、使用、标志设置、公共服务及相关管理行为。
地域和事项 · 「本条例适用于本市行政区域内地名的命名、更名、销名、使用、标志设置、公共服务及相关管理行为。」
-/
def domain_d817c29c4d9b_2 : Domain := ⟨"安徽省", "淮南市", "地名的命名、更名、销名、使用、标志设置、公共服务及相关管理行为", false⟩
def check_d817c29c4d9b_2 := route domain_d817c29c4d9b_2
theorem rule_d817c29c4d9b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d817c29c4d9b_2 p c fact other = .included ↔ territory domain_d817c29c4d9b_2 p c ∧
    fact domain_d817c29c4d9b_2.subject = .yes ∧ (domain_d817c29c4d9b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d817c29c4d9b_2 p c fact other
example : check_d817c29c4d9b_2 "安徽省" "淮南市" (fun _ => .yes) .no = .included := by decide
example : check_d817c29c4d9b_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d817c29c4d9b_2 "安徽省" "淮南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淮南市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca6e600af7
原文
第七条　地名命名应当遵守下列规定：
（一）符合城乡规划、地名规划要求，反映当地人文历史、自然地理特征；
（二）符合社会道德风尚；
（三）一地一名、名实相符，一般不冠以"中国"、"中华"、"全国"、"国际"、"世界"等词语，避免使用相似、相近和易混淆的地名；
（四）一般不使用人名、企业名称、商标名称命名地名，禁止使用国家领导人名、外国人名、外国地名及其同音字命名地名；
（五）地名应当由专名和通名两部分组成，不得单独使用专名词组或者通名词组命名地名；
（六）使用规范汉字，符合汉语语法，通俗易懂，不使用生僻字；
（七）本市范围内的行政区划地名、自然地理实体地名、设施地名、纪念地和旅游地地名、城镇道路地名、高层建筑物或者综合性大型建筑群地名的专名不得重名；同一县（区）内的区域地名、居民地的专名不得重名；
（八）社区、建制村等区域名称以及具有地名意义的台、站、港、场等名称，应当与所在地地名相统一。
分项义务 · 「地名命名应当遵守下列规定：」
-/
def check_d817c29c4d9b_7 := review .obligation 8
theorem rule_d817c29c4d9b_7 (xs : List Item) :
    check_d817c29c4d9b_7 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_d817c29c4d9b_7 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_d817c29c4d9b_7 (List.replicate 8 .yes) = .clear := by decide
example : check_d817c29c4d9b_7 (List.replicate 8 .unknown) = .pending := by decide
example : check_d817c29c4d9b_7 (List.replicate 7 .no) = .wrongCount := by decide

/- 《淮南市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca6e600af7
原文
第十四条　有下列情形之一的，应当更名：
（一）行政区划、区域调整需要变更县（区）、乡（镇）、街道办事处、建制村、社区等名称的；
（二）道路发生变化需要变更道路名称的；
（三）道路更名需要变更门牌号的；
（四）社会公众普遍要求更名的；
（五）法律、法规规定的其他应当更名的。
不属于前款规定范围，不是必须更名的，不得更名。
列举情形之一 · 「有下列情形之一的，应当更名：」
-/
def check_d817c29c4d9b_14 := review .alternative 5
theorem rule_d817c29c4d9b_14 (xs : List Item) :
    check_d817c29c4d9b_14 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_d817c29c4d9b_14 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_d817c29c4d9b_14 (List.replicate 5 .no) = .clear := by decide
example : check_d817c29c4d9b_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_d817c29c4d9b_14 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《淮南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7adbf26dd
原文
第二条　本条例适用于本市行政区域内制定、修改和实施城乡规划，以及在规划区内进行各项建设等活动。
本条例所称规划区，是指城市、镇和村庄的建成区以及因城乡建设和发展需要，必须实行规划控制的区域。规划区的具体范围由有关人民政府在组织编制的城市总体规划、镇总体规划、乡规划和村庄规划中，根据城乡经济社会发展水平和统筹城乡发展的需要划定。
地域和事项 · 「本条例适用于本市行政区域内制定、修改和实施城乡规划，以及在规划区内进行各项建设等活动。」
-/
def domain_52f23aa4c87d_2 : Domain := ⟨"安徽省", "淮南市", "制定、修改和实施城乡规划，以及在规划区内进行各项建设等活动", false⟩
def check_52f23aa4c87d_2 := route domain_52f23aa4c87d_2
theorem rule_52f23aa4c87d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_52f23aa4c87d_2 p c fact other = .included ↔ territory domain_52f23aa4c87d_2 p c ∧
    fact domain_52f23aa4c87d_2.subject = .yes ∧ (domain_52f23aa4c87d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_52f23aa4c87d_2 p c fact other
example : check_52f23aa4c87d_2 "安徽省" "淮南市" (fun _ => .yes) .no = .included := by decide
example : check_52f23aa4c87d_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_52f23aa4c87d_2 "安徽省" "淮南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淮南市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a77542eb8
原文
第二条　本条例适用于本市行政区域内的城市供水、城市用水和对其实施监督管理的活动。
本条例所称城市供水，是指供水企业利用公共供水设施向用水单位和个人（以下统称用户）提供生产、生活和其他用水的行为。
本条例所称城市用水，是指用户根据生产、生活等需要使用城市供水的行为。
地域和事项 · 「本条例适用于本市行政区域内的城市供水、城市用水和对其实施监督管理的活动。」
-/
def domain_62594e7cd1ca_2 : Domain := ⟨"安徽省", "淮南市", "的城市供水、城市用水和对其实施监督管理的活动", false⟩
def check_62594e7cd1ca_2 := route domain_62594e7cd1ca_2
theorem rule_62594e7cd1ca_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_62594e7cd1ca_2 p c fact other = .included ↔ territory domain_62594e7cd1ca_2 p c ∧
    fact domain_62594e7cd1ca_2.subject = .yes ∧ (domain_62594e7cd1ca_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_62594e7cd1ca_2 p c fact other
example : check_62594e7cd1ca_2 "安徽省" "淮南市" (fun _ => .yes) .no = .included := by decide
example : check_62594e7cd1ca_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_62594e7cd1ca_2 "安徽省" "淮南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淮南市城市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed020fa7f2d7d
原文
第二十八条　保障性住房由市房地产行政主管部门的管理机构或者委托的物业服务企业进行管理。
管理机构或者受委托的物业服务企业履行下列职责：
（一）对住户入住、退出等进行登记管理；
（二）对住户使用情况进行监督检查；
（三）对房屋以及配套设施加以修缮，保证基本居住条件；
（四）协助有关部门或者单位对住户人口、收入（资产）等状况的调查；
（五）协助有关部门建立、更新和维护住房保障家庭档案以及保障性住房档案；
（六）其他职责。
分项义务 · 「管理机构或者受委托的物业服务企业履行下列职责：」
-/
def check_9e2aeb89dcff_28 := review .obligation 6
theorem rule_9e2aeb89dcff_28 (xs : List Item) :
    check_9e2aeb89dcff_28 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_9e2aeb89dcff_28 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_9e2aeb89dcff_28 (List.replicate 6 .yes) = .clear := by decide
example : check_9e2aeb89dcff_28 (List.replicate 6 .unknown) = .pending := by decide
example : check_9e2aeb89dcff_28 (List.replicate 5 .no) = .wrongCount := by decide

/- 《淮南市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df558a1e31
原文
第十九条　城市建设档案馆库房建设应当遵守下列规定：
（一）选址、设计、建设符合国家规定的建设标准；
（二）配置适宜安全保存档案的专门库房，配备恒温、恒湿、防盗、防火、防光、防渍、防磁、防尘、防有害生物和防污染等必要设施。
分项义务 · 「城市建设档案馆库房建设应当遵守下列规定：」
-/
def check_55060b2510ec_19 := review .obligation 2
theorem rule_55060b2510ec_19 (xs : List Item) :
    check_55060b2510ec_19 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_55060b2510ec_19 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_55060b2510ec_19 (List.replicate 2 .yes) = .clear := by decide
example : check_55060b2510ec_19 (List.replicate 2 .unknown) = .pending := by decide
example : check_55060b2510ec_19 (List.replicate 1 .no) = .wrongCount := by decide

/- 《淮南市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df558a1e31
原文
第二十条　城市建设档案管理应当遵守下列规定：
（一）建立档案资料信息库、目录库，汇编档案综合信息；
（二）需要永久保存的档案，采取光盘、磁盘及其他现代技术手段备份保存和保护；
（三）电子档案的存放，符合信息安全要求，具备载体存放环境，同时进行异地备份。
分项义务 · 「城市建设档案管理应当遵守下列规定：」
-/
def check_55060b2510ec_20 := review .obligation 3
theorem rule_55060b2510ec_20 (xs : List Item) :
    check_55060b2510ec_20 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_55060b2510ec_20 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_55060b2510ec_20 (List.replicate 3 .yes) = .clear := by decide
example : check_55060b2510ec_20 (List.replicate 3 .unknown) = .pending := by decide
example : check_55060b2510ec_20 (List.replicate 2 .no) = .wrongCount := by decide

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文
第八条　市城市管理委员会对城市管理工作进行组织、指导、监督、考核，协调处理城市管理的重大问题，履行下列职责：
（一）制定城市管理工作计划、实施方案和考核标准；
（二）组织城市管理部门联合执法活动；
（三）考核评价城市管理工作；
（四）引导公众参与城市管理工作；
（五）承担市人民政府交办的其他城市管理工作。
市城市管理委员会设立办公室，办公室设在市城市管理行政执法部门，负责城市管理委员会的日常工作。
分项义务 · 「市城市管理委员会对城市管理工作进行组织、指导、监督、考核，协调处理城市管理的重大问题，履行下列职责：」
-/
def check_46977e581c83_8 := review .obligation 5
theorem rule_46977e581c83_8 (xs : List Item) :
    check_46977e581c83_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_46977e581c83_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_46977e581c83_8 (List.replicate 5 .yes) = .clear := by decide
example : check_46977e581c83_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_46977e581c83_8 (List.replicate 4 .no) = .wrongCount := by decide

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文
第三十四条　从事市政设施维护、排水防涝、环境卫生等作业应当遵守下列规定：
（一）作业质量符合国家、行业和地方标准，作业时间、频率符合规定，作业时设立警示标志，减少对道路通行的影响；
（二）作业机具外观整洁，使用状况良好；
（三）作业结束，及时清理现场、恢复原状，不得影响市容环境卫生和道路交通安全。
分项义务 · 「从事市政设施维护、排水防涝、环境卫生等作业应当遵守下列规定：」
-/
def check_46977e581c83_34 := review .obligation 3
theorem rule_46977e581c83_34 (xs : List Item) :
    check_46977e581c83_34 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_46977e581c83_34 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_46977e581c83_34 (List.replicate 3 .yes) = .clear := by decide
example : check_46977e581c83_34 (List.replicate 3 .unknown) = .pending := by decide
example : check_46977e581c83_34 (List.replicate 2 .no) = .wrongCount := by decide

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文
第三十五条　从事城市生活垃圾清扫、收集、运输、处理作业应当遵守下列规定：
（一）按照环境卫生作业标准和规范，在规定的时间内及时清扫、收集、运输、处理城市生活垃圾；
（二）将收集的城市生活垃圾运到规定的处理场所；
（三）清扫、收集、运输城市生活垃圾后，对生活垃圾收集设施及时保洁、复位，清理作业场地，保持生活垃圾收集设施和周边环境的干净整洁；
（四）用于收集、运输城市生活垃圾的车辆做到密闭、完好和整洁；
（五）按照生活垃圾处理标准，倾倒、堆放或者焚烧城市生活垃圾。
分项义务 · 「从事城市生活垃圾清扫、收集、运输、处理作业应当遵守下列规定：」
-/
def check_46977e581c83_35 := review .obligation 5
theorem rule_46977e581c83_35 (xs : List Item) :
    check_46977e581c83_35 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_46977e581c83_35 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_46977e581c83_35 (List.replicate 5 .yes) = .clear := by decide
example : check_46977e581c83_35 (List.replicate 5 .unknown) = .pending := by decide
example : check_46977e581c83_35 (List.replicate 4 .no) = .wrongCount := by decide

/- 《淮南市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66de08050675
原文
第二条　本条例适用于本市行政区域内的城市管理行政执法活动。
本条例所称的城市管理行政执法，是指城市管理行政执法部门在城市管理领域根据法律、法规、规章规定，履行行政处罚、行政强制等行政执法职责的行为。
地域和事项 · 「本条例适用于本市行政区域内的城市管理行政执法活动。」
-/
def domain_d5683fd7101c_2 : Domain := ⟨"安徽省", "淮南市", "的城市管理行政执法活动", false⟩
def check_d5683fd7101c_2 := route domain_d5683fd7101c_2
theorem rule_d5683fd7101c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d5683fd7101c_2 p c fact other = .included ↔ territory domain_d5683fd7101c_2 p c ∧
    fact domain_d5683fd7101c_2.subject = .yes ∧ (domain_d5683fd7101c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d5683fd7101c_2 p c fact other
example : check_d5683fd7101c_2 "安徽省" "淮南市" (fun _ => .yes) .no = .included := by decide
example : check_d5683fd7101c_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d5683fd7101c_2 "安徽省" "淮南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淮南市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66de08050675
原文
第二十二条　城市管理行政执法部门实施先行登记保存，应当当场制作清单并交付当事人。清单应当由城市管理行政执法人员和当事人签名或者盖章。
先行登记保存的清单应当载明下列事项：
（一）当事人姓名或者名称、地址；
（二）先行登记保存的工具和其他物品的名称、种类、规格、数量和表面完好程度；
（三）当事人领回工具和其他物品的条件；
（四）行政执法机关的名称、印章和日期。
分项义务 · 「先行登记保存的清单应当载明下列事项：」
-/
def check_d5683fd7101c_22 := review .obligation 4
theorem rule_d5683fd7101c_22 (xs : List Item) :
    check_d5683fd7101c_22 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d5683fd7101c_22 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d5683fd7101c_22 (List.replicate 4 .yes) = .clear := by decide
example : check_d5683fd7101c_22 (List.replicate 4 .unknown) = .pending := by decide
example : check_d5683fd7101c_22 (List.replicate 3 .no) = .wrongCount := by decide

/- 《淮南市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4177c231d
原文
第二条　本条例适用于本市行政区域内从事学前教育及其管理活动的单位和个人。
地域和事项 · 「本条例适用于本市行政区域内从事学前教育及其管理活动的单位和个人。」
-/
def domain_ce006ee71984_2 : Domain := ⟨"安徽省", "淮南市", "从事学前教育及其管理活动的单位和个人", false⟩
def check_ce006ee71984_2 := route domain_ce006ee71984_2
theorem rule_ce006ee71984_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ce006ee71984_2 p c fact other = .included ↔ territory domain_ce006ee71984_2 p c ∧
    fact domain_ce006ee71984_2.subject = .yes ∧ (domain_ce006ee71984_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ce006ee71984_2 p c fact other
example : check_ce006ee71984_2 "安徽省" "淮南市" (fun _ => .yes) .no = .included := by decide
example : check_ce006ee71984_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ce006ee71984_2 "安徽省" "淮南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淮南市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4177c231d
原文
第九条　学前教育机构的固定场所和配套设施，应当符合下列要求：
（一）办学地点安全，采光、通风条件良好，环境适宜；
（二）房屋、厨房及其配套设施符合房屋安全、消防安全和环境卫生标准；
（三）有符合学前教育设施建设标准的活动室、寝室、卫生间、盥洗室、保健室、办公用房和厨房；
（四）有与其规模相适应并符合安全标准和学龄前儿童年龄特点的户外活动场地、游戏和体育活动设施及器械；
（五）有符合安全、卫生标准和学龄前儿童年龄特点的桌椅、床、玩具、教具、图书、乐器、玩具柜（架）及保证学龄前儿童学习、生活必需的其他设备和用品。
寄宿制学前教育机构应当有隔离室、浴室、教职工值班室。
分项义务 · 「学前教育机构的固定场所和配套设施，应当符合下列要求：」
-/
def check_ce006ee71984_9 := review .obligation 5
theorem rule_ce006ee71984_9 (xs : List Item) :
    check_ce006ee71984_9 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ce006ee71984_9 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ce006ee71984_9 (List.replicate 5 .yes) = .clear := by decide
example : check_ce006ee71984_9 (List.replicate 5 .unknown) = .pending := by decide
example : check_ce006ee71984_9 (List.replicate 4 .no) = .wrongCount := by decide

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文
第二十九条　经批准临时占用或者挖掘城市道路、桥涵的，应当遵守下列规定：
（一）影响道路交通安全、畅通的，经市公安机关交通管理部门同意；确需临时封闭交通的，经市公安机关交通管理部门同意并发布公告后，方可施工；
（二）施工现场设置明显的安全标志和防护设施，并悬挂占用或者挖掘许可证；
（三）严格按照批准的位置、深度、用途和时限占用或者挖掘；
（四）回填土分层夯实，保证质量，不得混入垃圾和其他杂物；
（五）施工中挖掘到地下管线时，立即停止施工，报告有关部门处理；
（六）挖掘施工中发现文物时，立即停止施工，保护现场，报告文物行政部门；
（七）及时清运物件和垃圾，恢复设施原状，保持市容整洁。
分项义务 · 「经批准临时占用或者挖掘城市道路、桥涵的，应当遵守下列规定：」
-/
def check_060a05c4725d_29 := review .obligation 7
theorem rule_060a05c4725d_29 (xs : List Item) :
    check_060a05c4725d_29 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_060a05c4725d_29 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_060a05c4725d_29 (List.replicate 7 .yes) = .clear := by decide
example : check_060a05c4725d_29 (List.replicate 7 .unknown) = .pending := by decide
example : check_060a05c4725d_29 (List.replicate 6 .no) = .wrongCount := by decide

/- 《淮南市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855b8e9e2ecd
原文
第二条　本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。
本条例所称扬尘污染是指工程建设和拆除、预拌混凝土和砂浆生产、物料堆放和运输、城市道路和公路养护保洁、园林绿化、矿产资源开采等活动以及城市建成区内地面裸露产生的颗粒物造成的大气环境污染。
前款所称的物料，包括煤炭、煤矸石、粉煤灰、砂石、灰土、灰浆、灰膏、水泥、建筑垃圾、渣土、工业固体废弃物等易产生粉尘颗粒物的物料。
地域和事项 · 「本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。」
-/
def domain_a2f3a4273e43_2 : Domain := ⟨"安徽省", "淮南市", "扬尘污染防治及其监督管理活动", false⟩
def check_a2f3a4273e43_2 := route domain_a2f3a4273e43_2
theorem rule_a2f3a4273e43_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a2f3a4273e43_2 p c fact other = .included ↔ territory domain_a2f3a4273e43_2 p c ∧
    fact domain_a2f3a4273e43_2.subject = .yes ∧ (domain_a2f3a4273e43_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a2f3a4273e43_2 p c fact other
example : check_a2f3a4273e43_2 "安徽省" "淮南市" (fun _ => .yes) .no = .included := by decide
example : check_a2f3a4273e43_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a2f3a4273e43_2 "安徽省" "淮南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淮南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855ac0e4151c
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作。」
-/
def domain_8331c10064b1_2 : Domain := ⟨"安徽省", "淮南市", "的文明行为促进工作", false⟩
def check_8331c10064b1_2 := route domain_8331c10064b1_2
theorem rule_8331c10064b1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8331c10064b1_2 p c fact other = .included ↔ territory domain_8331c10064b1_2 p c ∧
    fact domain_8331c10064b1_2.subject = .yes ∧ (domain_8331c10064b1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8331c10064b1_2 p c fact other
example : check_8331c10064b1_2 "安徽省" "淮南市" (fun _ => .yes) .no = .included := by decide
example : check_8331c10064b1_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8331c10064b1_2 "安徽省" "淮南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淮南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855ac0e4151c
原文
第五条　市和县、区精神文明建设工作机构具体负责本区域内的文明行为促进工作，履行下列职责：
（一）制订文明行为促进工作规划和计划；
（二）召集和具体承办文明行为促进工作联席会议；
（三）指导、协调相关单位开展文明行为促进工作；
（四）督促、检查和考核文明行为促进工作；
（五）受理并按照规定办理有关建议、投诉。
分项义务 · 「市和县、区精神文明建设工作机构具体负责本区域内的文明行为促进工作，履行下列职责：」
-/
def check_8331c10064b1_5 := review .obligation 5
theorem rule_8331c10064b1_5 (xs : List Item) :
    check_8331c10064b1_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_8331c10064b1_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_8331c10064b1_5 (List.replicate 5 .yes) = .clear := by decide
example : check_8331c10064b1_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_8331c10064b1_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《淮南市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d8b5a5e5e26
原文
第二条　本条例适用于本市行政区域内机动车和非道路移动机械排放污染防治和监督管理。
本条例所称机动车是指以动力装置驱动或者牵引，上道路行驶的供人员乘用或者用于运送物品以及进行工程专项作业的轮式车辆。
本条例所称非道路移动机械是指装配有发动机的移动机械和可运输工业设备。
地域和事项 · 「本条例适用于本市行政区域内机动车和非道路移动机械排放污染防治和监督管理。」
-/
def domain_f7d4b1485ddf_2 : Domain := ⟨"安徽省", "淮南市", "机动车和非道路移动机械排放污染防治和监督管理", false⟩
def check_f7d4b1485ddf_2 := route domain_f7d4b1485ddf_2
theorem rule_f7d4b1485ddf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f7d4b1485ddf_2 p c fact other = .included ↔ territory domain_f7d4b1485ddf_2 p c ∧
    fact domain_f7d4b1485ddf_2.subject = .yes ∧ (domain_f7d4b1485ddf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f7d4b1485ddf_2 p c fact other
example : check_f7d4b1485ddf_2 "安徽省" "淮南市" (fun _ => .yes) .no = .included := by decide
example : check_f7d4b1485ddf_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f7d4b1485ddf_2 "安徽省" "淮南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淮南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0b2fa5688d
原文
第二条　本条例适用于本市行政区域内开发、利用、节约、保护、管理水资源，防治水害的活动。
本条例所称水资源，系指地表水和地下水。
地域和事项 · 「本条例适用于本市行政区域内开发、利用、节约、保护、管理水资源，防治水害的活动。」
-/
def domain_7faa80535d7c_2 : Domain := ⟨"安徽省", "淮南市", "开发、利用、节约、保护、管理水资源，防治水害的活动", false⟩
def check_7faa80535d7c_2 := route domain_7faa80535d7c_2
theorem rule_7faa80535d7c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7faa80535d7c_2 p c fact other = .included ↔ territory domain_7faa80535d7c_2 p c ∧
    fact domain_7faa80535d7c_2.subject = .yes ∧ (domain_7faa80535d7c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7faa80535d7c_2 p c fact other
example : check_7faa80535d7c_2 "安徽省" "淮南市" (fun _ => .yes) .no = .included := by decide
example : check_7faa80535d7c_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7faa80535d7c_2 "安徽省" "淮南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淮南市消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e700105d47c38
原文
第二条　本规定适用于本市行政区域内的消防安全管理工作。
地域和事项 · 「本规定适用于本市行政区域内的消防安全管理工作。」
-/
def domain_27fbc8545fb0_2 : Domain := ⟨"安徽省", "淮南市", "的消防安全管理工作", false⟩
def check_27fbc8545fb0_2 := route domain_27fbc8545fb0_2
theorem rule_27fbc8545fb0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_27fbc8545fb0_2 p c fact other = .included ↔ territory domain_27fbc8545fb0_2 p c ∧
    fact domain_27fbc8545fb0_2.subject = .yes ∧ (domain_27fbc8545fb0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_27fbc8545fb0_2 p c fact other
example : check_27fbc8545fb0_2 "安徽省" "淮南市" (fun _ => .yes) .no = .included := by decide
example : check_27fbc8545fb0_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_27fbc8545fb0_2 "安徽省" "淮南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淮南市淮南牛肉汤产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c454f16c35079
原文
第二条　本条例适用于本市行政区域内淮南牛肉汤的原材料供应、生产经营、食品监管、质量监控、品牌推广、产业支持、文化传承等相关活动。
本条例所称淮南牛肉汤是指依据相关标准，采用牛肉、牛骨、天然香辛料熬制而成的汤料，加入牛肉、粉丝、豆饼、千张等一种或多种食材，配以辣油、牛油等制成的淮南地方特色食品。
地域和事项 · 「本条例适用于本市行政区域内淮南牛肉汤的原材料供应、生产经营、食品监管、质量监控、品牌推广、产业支持、文化传承等相关活动。」
-/
def domain_ee3e9f77467a_2 : Domain := ⟨"安徽省", "淮南市", "淮南牛肉汤的原材料供应、生产经营、食品监管、质量监控、品牌推广、产业支持、文化传承等相关活动", false⟩
def check_ee3e9f77467a_2 := route domain_ee3e9f77467a_2
theorem rule_ee3e9f77467a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ee3e9f77467a_2 p c fact other = .included ↔ territory domain_ee3e9f77467a_2 p c ∧
    fact domain_ee3e9f77467a_2.subject = .yes ∧ (domain_ee3e9f77467a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ee3e9f77467a_2 p c fact other
example : check_ee3e9f77467a_2 "安徽省" "淮南市" (fun _ => .yes) .no = .included := by decide
example : check_ee3e9f77467a_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ee3e9f77467a_2 "安徽省" "淮南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淮南市淮南牛肉汤产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c454f16c35079
原文
第十五条　淮南牛肉汤生产经营主体应当遵守下列规定：
（一）所用原材料、食品添加剂符合国家规定和食品安全要求；
（二）用水符合国家规定的生活饮用水卫生标准；
（三）制作食品时生熟隔离，生产、销售、贮存、运输和装卸食品的容器、工具、设备等，应当安全、无害并保持清洁；
（四）接触食品的包装材料符合食品安全标准；
（五）使用的洗涤剂、消毒剂对人体安全、无害；
（六）依法建立食品安全追溯体系；
（七）安全生产的有关规定和要求；
（八）法律、法规规定的其他要求。
分项义务 · 「淮南牛肉汤生产经营主体应当遵守下列规定：」
-/
def check_ee3e9f77467a_15 := review .obligation 8
theorem rule_ee3e9f77467a_15 (xs : List Item) :
    check_ee3e9f77467a_15 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_ee3e9f77467a_15 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_ee3e9f77467a_15 (List.replicate 8 .yes) = .clear := by decide
example : check_ee3e9f77467a_15 (List.replicate 8 .unknown) = .pending := by decide
example : check_ee3e9f77467a_15 (List.replicate 7 .no) = .wrongCount := by decide

/- 《淮南市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560d14f4e3f26
原文
第二条　本条例适用于本市行政区域内的爱国卫生工作以及相关监督管理活动。
本条例所称爱国卫生工作，是指以改善城乡卫生环境，增强公共卫生意识，减少健康危害，预防和控制疾病，提高城乡居民健康素养，倡导文明健康、绿色环保生活方式为目的的社会性、群众性卫生活动。
地域和事项 · 「本条例适用于本市行政区域内的爱国卫生工作以及相关监督管理活动。」
-/
def domain_0af7a851c4f7_2 : Domain := ⟨"安徽省", "淮南市", "的爱国卫生工作以及相关监督管理活动", false⟩
def check_0af7a851c4f7_2 := route domain_0af7a851c4f7_2
theorem rule_0af7a851c4f7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0af7a851c4f7_2 p c fact other = .included ↔ territory domain_0af7a851c4f7_2 p c ∧
    fact domain_0af7a851c4f7_2.subject = .yes ∧ (domain_0af7a851c4f7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0af7a851c4f7_2 p c fact other
example : check_0af7a851c4f7_2 "安徽省" "淮南市" (fun _ => .yes) .no = .included := by decide
example : check_0af7a851c4f7_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0af7a851c4f7_2 "安徽省" "淮南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淮南市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560d14f4e3f26
原文
第六条　爱卫会应当履行下列职责：
（一）实施爱国卫生工作相关法律、法规；
（二）制定爱国卫生工作规划和年度计划；
（三）组织动员全社会参加爱国卫生活动，开展卫生创建和健康创建活动；
（四）指导、协调、监督、检查和考核爱国卫生工作；
（五）开展爱国卫生工作培训和健康宣传教育活动；
（六）组织开展爱国卫生其他工作。
分项义务 · 「爱卫会应当履行下列职责：」
-/
def check_0af7a851c4f7_6 := review .obligation 6
theorem rule_0af7a851c4f7_6 (xs : List Item) :
    check_0af7a851c4f7_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_0af7a851c4f7_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_0af7a851c4f7_6 (List.replicate 6 .yes) = .clear := by decide
example : check_0af7a851c4f7_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_0af7a851c4f7_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《淮南市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831c005d5660f0
原文
第十三条　乘用人应当遵守电梯安全使用规定，文明乘用电梯，不得实施下列行为：
（一）乘坐超过核定载重量或者明示处于非正常状态下的电梯；
（二）拆除或者破坏电梯安全标识、救援标识、零部件及其附属设施；
（三）采用非正常手段开启电梯层门、轿厢门；
（四）携带易燃、易爆等危险物品或者其他可能影响电梯安全运行的物品；
（五）在电梯内打闹、吸烟、便溺、遗撒垃圾，或者在运行的自动扶梯、自动人行道攀爬、逆行以及在其出入口滞留；
（六）使用载人电梯运载电动摩托车、电动自行车；
（七）其他影响电梯安全运行的行为。
分项禁止 · 「乘用人应当遵守电梯安全使用规定，文明乘用电梯，不得实施下列行为：」
-/
def check_36bb9d6bc32e_13 := review .prohibition 7
theorem rule_36bb9d6bc32e_13 (xs : List Item) :
    check_36bb9d6bc32e_13 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_36bb9d6bc32e_13 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_36bb9d6bc32e_13 (List.replicate 7 .no) = .clear := by decide
example : check_36bb9d6bc32e_13 (List.replicate 7 .unknown) = .pending := by decide
example : check_36bb9d6bc32e_13 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《淮南市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e061710066
原文
第二条　本条例适用于本市行政区域内科技创新的促进及其相关活动。
本条例所称科技创新，是指从事科学研究、技术创新、科技成果转化、科技创新平台建设、科技人才引进培养、科技创新服务等活动。
地域和事项 · 「本条例适用于本市行政区域内科技创新的促进及其相关活动。」
-/
def domain_f6f7d46389e4_2 : Domain := ⟨"安徽省", "淮南市", "科技创新的促进及其相关活动", false⟩
def check_f6f7d46389e4_2 := route domain_f6f7d46389e4_2
theorem rule_f6f7d46389e4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f6f7d46389e4_2 p c fact other = .included ↔ territory domain_f6f7d46389e4_2 p c ∧
    fact domain_f6f7d46389e4_2.subject = .yes ∧ (domain_f6f7d46389e4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f6f7d46389e4_2 p c fact other
example : check_f6f7d46389e4_2 "安徽省" "淮南市" (fun _ => .yes) .no = .included := by decide
example : check_f6f7d46389e4_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f6f7d46389e4_2 "安徽省" "淮南市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淮南市舜耕山风景区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f5fcbdf1dd1
原文
第六条　市林业行政主管部门负责风景区管理工作，履行下列职责：
（一）保护和管理风景区自然资源、人文资源和生态环境；
（二）编制、修订风景区规划，并向社会公布；
（三）加强风景区内的安全管理，建立健全安全管理制度，完善安全管理设施，制定安全应急工作预案，防止各类安全事故发生；
（四）会同有关部门对风景区内的主要景物、文物古迹、古树名木进行调查、鉴定、建档，制定相应保护措施，并组织实施。
分项义务 · 「市林业行政主管部门负责风景区管理工作，履行下列职责：」
-/
def check_3b54be59c4c1_6 := review .obligation 4
theorem rule_3b54be59c4c1_6 (xs : List Item) :
    check_3b54be59c4c1_6 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_3b54be59c4c1_6 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_3b54be59c4c1_6 (List.replicate 4 .yes) = .clear := by decide
example : check_3b54be59c4c1_6 (List.replicate 4 .unknown) = .pending := by decide
example : check_3b54be59c4c1_6 (List.replicate 3 .no) = .wrongCount := by decide

/- 《淮南市舜耕山风景区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f5fcbdf1dd1
原文
第九条　风景区管理机构负责风景区日常管理工作，履行下列职责：
（一）监督风景区范围内的建设活动；
（二）建立健全风景区管理的各项制度，维护风景区的正常秩序，落实安全措施，保持风景区范围内的设备设施完好；
（三）设置风景区的界桩、路标和安全警示标牌；
（四）组织风景区资源状况和生态环境的研究、发掘和保护；
（五）加强森林防火宣传，完善防火设施，制定应急预案，落实防火责任；
（六）加强日常巡查，采用视频图像信息技术等手段，及时发现制止违法行为；
（七）采取植树造林、森林抚育、林业有害生物防治等措施，提高森林覆盖率、森林资源质量和森林景观观赏价值；
（八）配备专职或者兼职护林员，对护林员进行监督和管理；
（九）加强风景区容貌和环境卫生管理，完善环卫设施；
（十）按照批准的规划合理设置经营服务网点；
（十一）法律、法规规定和市人民政府依法授予或者委托行使的其他职权。
分项义务 · 「风景区管理机构负责风景区日常管理工作，履行下列职责：」
-/
def check_3b54be59c4c1_9 := review .obligation 11
theorem rule_3b54be59c4c1_9 (xs : List Item) :
    check_3b54be59c4c1_9 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_3b54be59c4c1_9 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_3b54be59c4c1_9 (List.replicate 11 .yes) = .clear := by decide
example : check_3b54be59c4c1_9 (List.replicate 11 .unknown) = .pending := by decide
example : check_3b54be59c4c1_9 (List.replicate 10 .no) = .wrongCount := by decide

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文
第十二条　上道路行驶的车辆应当遵守下列规定：
（一）号牌、临时通行牌证应当悬挂、粘贴在规定位置，不得遮挡、污损，不得涂描、倒置、折叠、重叠或者有其他妨碍号牌识别的行为；
（二）号牌变形、残缺、褪色及字迹模糊的，应当及时申请换领；
（三）使用机动车号牌专用固封装置；
（四）不得安装影响交通技术监控设备识别的装置；
（五）不得安装、使用妨碍交通安全的光电设备、高音喇叭、大功率音响以及影响其他车辆安全通行的装置；
（六）驾驶室前后窗不得粘贴遮挡驾驶视线的文字、图案以及使用镜面反光遮阳膜，前后窗台不得放置遮挡驾驶视线的物品；
（七）从事工程渣土、垃圾、煤炭等散装物品运输的，应当实施封闭化运输，在车厢尾部及两侧喷涂本车号牌放大三倍以上的反光号码，并保持清晰完整；
（八）从事工程渣土、煤炭、混凝土搅拌、危险化学品运输的，应当按照国家有关规定安装、使用行驶记录仪或者卫星定位系统；
（九）摩托车、电动自行车不得加装伞、棚、载物架等妨碍安全驾驶的装置。
分项义务 · 「上道路行驶的车辆应当遵守下列规定：」
-/
def check_1310f342a142_12 := review .obligation 9
theorem rule_1310f342a142_12 (xs : List Item) :
    check_1310f342a142_12 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_1310f342a142_12 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_1310f342a142_12 (List.replicate 9 .yes) = .clear := by decide
example : check_1310f342a142_12 (List.replicate 9 .unknown) = .pending := by decide
example : check_1310f342a142_12 (List.replicate 8 .no) = .wrongCount := by decide

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文
第二十九条　驾驶人驾驶车辆在道路上行驶时，应当遵守下列规定：
（一）不得拒绝交通警察检查；
（二）驾驶机动车时不得有吸烟、饮食、穿着拖鞋、拨打接听手持电话、收发查看信息、观看电视、配戴耳机以及其他妨碍安全驾驶的行为；
（三）机动车需要借用非机动车道行驶的，车速不得超过每小时三十公里；
（四）不得用全挂车、载运危险物品的机动车牵引车辆；
（五）不得用摩托车和电动自行车牵引、助推其他车辆；
（六）校车、接送员工的单位客车应当在指定地点停靠；
（七）轮式专用机械车应当按照指定的时间和路线行驶；
（八）畜力车、人力客运三轮车、正三轮摩托车和拖拉机不得在市区道路上行驶；但运输农副产品的正三轮摩托车、拖拉机按照公安机关交通管理部门指定的线路、时间行驶的除外；
（九）机动车等待通行信号临时停车时，不得允许乘车人上下车辆；
（十）不得阻碍执行任务的警车、消防车、救护车和工程救险车；
（十一）驾驶机动车进行商业宣传不得妨碍其他车辆通行；
（十二）机动车行经人行横道时，减速行驶；遇行人横过道路时，主动避让。
分项义务 · 「驾驶人驾驶车辆在道路上行驶时，应当遵守下列规定：」
-/
def check_1310f342a142_29 := review .obligation 12
theorem rule_1310f342a142_29 (xs : List Item) :
    check_1310f342a142_29 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_1310f342a142_29 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_1310f342a142_29 (List.replicate 12 .yes) = .clear := by decide
example : check_1310f342a142_29 (List.replicate 12 .unknown) = .pending := by decide
example : check_1310f342a142_29 (List.replicate 11 .no) = .wrongCount := by decide

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文
第三十三条　行人或者乘车人应当遵守下列规定：
（一）不得钻爬、跨越、倚坐道路隔离设施；
（二）不得在车行道上等候、随意行走、拦乘车辆以及实施其他妨碍道路交通安全的行为；
（三）携带动物不得妨碍交通安全。
分项义务 · 「行人或者乘车人应当遵守下列规定：」
-/
def check_1310f342a142_33 := review .obligation 3
theorem rule_1310f342a142_33 (xs : List Item) :
    check_1310f342a142_33 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_1310f342a142_33 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_1310f342a142_33 (List.replicate 3 .yes) = .clear := by decide
example : check_1310f342a142_33 (List.replicate 3 .unknown) = .pending := by decide
example : check_1310f342a142_33 (List.replicate 2 .no) = .wrongCount := by decide

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文
第三十九条　机动车停放应当遵守下列规定：
（一）在道路停车泊位内，按顺行方向依次停放，车身不得超出停车泊位；
（二）在道路上临时停放时，应当按顺行方向，距离道路边缘0.5米以内停放；夜间或者遇雾、雨、雪、烟、霾、冰雹、浮尘、沙尘暴等现象导致能见度较低时，应当同时开启危险报警闪光灯、示廓灯、后尾灯；
（三）不得在城市公共汽车站点、出租汽车停车候客和上下站点及其前后三十米以内的路段停放；
（四）借道进出停车场或者道路停车泊位的，不得妨碍其他车辆或者行人正常通行。
分项义务 · 「机动车停放应当遵守下列规定：」
-/
def check_1310f342a142_39 := review .obligation 4
theorem rule_1310f342a142_39 (xs : List Item) :
    check_1310f342a142_39 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_1310f342a142_39 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_1310f342a142_39 (List.replicate 4 .yes) = .clear := by decide
example : check_1310f342a142_39 (List.replicate 4 .unknown) = .pending := by decide
example : check_1310f342a142_39 (List.replicate 3 .no) = .wrongCount := by decide

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文
第四十条　公共汽车进出停靠站应当遵守下列规定：
（一）在停靠站距离道路边缘0.5米以内单排停靠，上下乘客后立即驶离；
（二）暂时不能进入停靠站的，在最右侧机动车道单排等候进站；
（三）不得在停靠站以外停车上下乘客；
（四）驶离停靠站时，依次单排顺序行驶。
分项义务 · 「公共汽车进出停靠站应当遵守下列规定：」
-/
def check_1310f342a142_40 := review .obligation 4
theorem rule_1310f342a142_40 (xs : List Item) :
    check_1310f342a142_40 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_1310f342a142_40 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_1310f342a142_40 (List.replicate 4 .yes) = .clear := by decide
example : check_1310f342a142_40 (List.replicate 4 .unknown) = .pending := by decide
example : check_1310f342a142_40 (List.replicate 3 .no) = .wrongCount := by decide

end LocalLaw.Supplement
