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

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文
第三十五条　向常务委员会提出地方性法规案，应当同时提交地方性法规草案文本及其说明，并提交必要的参考资料。修改地方性法规的，还应当提交修改前后的对照文本。地方性法规草案的说明应当包括下列内容：
（一）制定或者修改法规的必要性、可行性；
（二）制定或者修改法规的依据和过程；
（三）法规调整规范的主要内容和重要制度创新；
（四）涉及合法性问题的相关意见；
（五）起草过程中对重大分歧意见的协调处理情况；
（六）新设行政许可、行政处罚、行政强制措施的内容；
（七）其他应当说明的问题。
列入常务委员会会议议程的地方性法规案，除特殊情况外，常务委员会办公室应当在会议举行的七日前将法规草案发给常务委员会组成人员。
常务委员会会议审议地方性法规案时，应当邀请有关的市人大代表列席会议。
分项义务 · 「地方性法规草案的说明应当包括下列内容：」
-/
def check_b6c931c2d55c_35 := review .obligation 7
theorem rule_b6c931c2d55c_35 (xs : List Item) :
    check_b6c931c2d55c_35 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_b6c931c2d55c_35 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_b6c931c2d55c_35 (List.replicate 7 .yes) = .clear := by decide
example : check_b6c931c2d55c_35 (List.replicate 7 .unknown) = .pending := by decide
example : check_b6c931c2d55c_35 (List.replicate 6 .no) = .wrongCount := by decide

/- 《广元市剑门蜀道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7555c2661cd3
原文
第二十一条　剑门蜀道保护实行责任人制度。所有人或者使用人为保护责任人；权属不明确的，由县（区）人民政府明确保护责任人，或者所在地乡（镇）人民政府、街道办事处为保护责任人。
县（区）人民政府应当对保护责任人进行公告公示，接受社会监督。
保护责任人应当履行下列责任：
（一）开展日常巡查、保养、维护；
（二）采取防火、防盗、防损坏等安全措施；
（三）发现重大险情或者隐患，立即向所在地乡（镇）人民政府、街道办事处报告并采取相应抢救保护措施；
（四）配合有关部门进行监督检查、维修、宣传；
（五）法律法规规定的其他责任。
分项义务 · 「保护责任人应当履行下列责任：」
-/
def check_d683bfa29475_21 := review .obligation 5
theorem rule_d683bfa29475_21 (xs : List Item) :
    check_d683bfa29475_21 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d683bfa29475_21 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d683bfa29475_21 (List.replicate 5 .yes) = .clear := by decide
example : check_d683bfa29475_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_d683bfa29475_21 (List.replicate 4 .no) = .wrongCount := by decide

/- 《广元市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b320e5de1974
原文
第二十六条　城市树木修剪应当执行相关标准和技术规范。有下列情形之一的，城市园林绿地养护管理责任人应当及时修剪：
（一）因树木生长严重影响通行、通风、采光、居住安全的；
（二）遮蔽城市道路照明设施，遮挡交通信号灯、交通标志标线或者监控设备的；
（三）影响架空线、管线、交通设施等公共设施使用安全或者交通秩序管理的；
（四）树木自身养护需要。
因不可抗力等紧急情况致使树木危及公共安全的，有关单位可以先行修剪，并及时报告养护管理责任人。
列举情形之一 · 「有下列情形之一的，城市园林绿地养护管理责任人应当及时修剪：」
-/
def check_861956b7227f_26 := review .alternative 4
theorem rule_861956b7227f_26 (xs : List Item) :
    check_861956b7227f_26 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_861956b7227f_26 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_861956b7227f_26 (List.replicate 4 .no) = .clear := by decide
example : check_861956b7227f_26 (List.replicate 4 .unknown) = .pending := by decide
example : check_861956b7227f_26 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《广元市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b320e5de1974
原文
第二十九条　移植、砍伐的城市树木有下列情形之一的，住房城乡建设主管部门应当组织专家对移植或者砍伐的必要性和可行性进行论证，并征求社会公众意见或者组织听证：
（一）胸径五十厘米以上大树；
（二）胸径二十厘米以上大树砍伐五株以上或者移植十五株以上；
（三）城市道路、公园绿地胸径十厘米以上树木砍伐三十株或者移植五十株以上；
（四）城市道路、公园绿地以外胸径十厘米以上树木砍伐五十株或者移植一百株以上；
（五）历史文化街区、重要滨水景观风貌区和城市公园重要景观树木。
城市道路改造要制定对原有行道树妥善保留的实施方案，不得盲目更换树种、随意砍伐和移植行道树。
列举情形之一 · 「移植、砍伐的城市树木有下列情形之一的，住房城乡建设主管部门应当组织专家对移植或者砍伐的必要性和可行性进行论证，并征求社会公众意见或者组织听证：」
-/
def check_861956b7227f_29 := review .alternative 5
theorem rule_861956b7227f_29 (xs : List Item) :
    check_861956b7227f_29 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_861956b7227f_29 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_861956b7227f_29 (List.replicate 5 .no) = .clear := by decide
example : check_861956b7227f_29 (List.replicate 5 .unknown) = .pending := by decide
example : check_861956b7227f_29 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《广元市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b320e5de1974
原文
第三十条　需要移植、砍伐城市树木的，应当遵守下列规定：
（一）公园绿地、广场用地、道路附属绿地一处移植不足五十株、砍伐树木不足三十株的，或者移植、砍伐胸径十厘米以下的，应当经住房城乡建设主管部门审批；
（二）公园绿地、广场用地、道路附属绿地一处砍伐胸径十厘米以上树木三十株以上或者移植五十株以上的，由住房城乡建设主管部门提出审核意见，报同级人民政府批准；
（三）居住区附属绿地因涉及安全等公共利益需要移植砍伐树木的，应当依法征求业主意见，并报送住房城乡建设主管部门审批；
（四）公园绿地、广场用地、道路附属绿地、居住区附属绿地以外的其他绿地中的树木移植或者砍伐，在征得权属单位及主管部门同意后，由住房城乡建设主管部门审批。
移植或者砍伐前款规定树木的，同一建设项目及其附属工程为一处，应当按照规划确定的范围一次性报批。
因不可抗力等紧急情况致使树木危及公共安全的，城市园林绿地养护管理责任人或者有关单位可以先行移植或者砍伐，并及时报告住房城乡建设主管部门和管理单位。
分项义务 · 「需要移植、砍伐城市树木的，应当遵守下列规定：」
-/
def check_861956b7227f_30 := review .obligation 4
theorem rule_861956b7227f_30 (xs : List Item) :
    check_861956b7227f_30 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_861956b7227f_30 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_861956b7227f_30 (List.replicate 4 .yes) = .clear := by decide
example : check_861956b7227f_30 (List.replicate 4 .unknown) = .pending := by decide
example : check_861956b7227f_30 (List.replicate 3 .no) = .wrongCount := by decide

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文
第二条　本条例适用于本市行政区域内城市建成区以及其他实行城市化管理的区域，具体范围由市、县（区）人民政府划定公布。
地域和事项 · 「本条例适用于本市行政区域内城市建成区以及其他实行城市化管理的区域，具体范围由市、县（区）人民政府划定公布。」
-/
def domain_76ff025e8a28_2 : Domain := ⟨"四川省", "广元市", "城市建成区以及其他实行城市化管理的区域，具体范围由市、县（区）人民政府划定公布", false⟩
def check_76ff025e8a28_2 := route domain_76ff025e8a28_2
theorem rule_76ff025e8a28_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_76ff025e8a28_2 p c fact other = .included ↔ territory domain_76ff025e8a28_2 p c ∧
    fact domain_76ff025e8a28_2.subject = .yes ∧ (domain_76ff025e8a28_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_76ff025e8a28_2 p c fact other
example : check_76ff025e8a28_2 "四川省" "广元市" (fun _ => .yes) .no = .included := by decide
example : check_76ff025e8a28_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_76ff025e8a28_2 "四川省" "广元市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文
第二十九条　储备土地、闲置用地、待建用地、施工工地应设置围墙、围挡。容貌应当符合下列要求：
（一）保持围墙、围挡整洁、安全，破损、污脏的应当及时修缮、更换；
（二）工地围墙、围挡设置符合有关规定；
（三）围墙、围挡设置警示标识标语，完善照明设施，不得涂绘、张贴有违公序良俗的标语、图画。
分项义务 · 「容貌应当符合下列要求：」
-/
def check_76ff025e8a28_29 := review .obligation 3
theorem rule_76ff025e8a28_29 (xs : List Item) :
    check_76ff025e8a28_29 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_76ff025e8a28_29 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_76ff025e8a28_29 (List.replicate 3 .yes) = .clear := by decide
example : check_76ff025e8a28_29 (List.replicate 3 .unknown) = .pending := by decide
example : check_76ff025e8a28_29 (List.replicate 2 .no) = .wrongCount := by decide

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文
第三十四条　养犬人携犬出户，应当遵守下列规定：
（一）将犬只装入犬笼、犬袋或者由完全民事行为能力人使用犬绳牵领；
（二）为犬只拴挂犬牌；
（三）及时清除犬只排泄物。
分项义务 · 「养犬人携犬出户，应当遵守下列规定：」
-/
def check_76ff025e8a28_34 := review .obligation 3
theorem rule_76ff025e8a28_34 (xs : List Item) :
    check_76ff025e8a28_34 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_76ff025e8a28_34 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_76ff025e8a28_34 (List.replicate 3 .yes) = .clear := by decide
example : check_76ff025e8a28_34 (List.replicate 3 .unknown) = .pending := by decide
example : check_76ff025e8a28_34 (List.replicate 2 .no) = .wrongCount := by decide

/- 《广元市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427205ce606f
原文
第二条　本条例适用于本市行政区域内的文明行为促进及其相关工作。
本条例所称文明行为，是指体现社会主义核心价值观，恪守社会主义道德，传承中华民族传统美德，维护公序良俗，尊重他人合法权利，推动社会文明进步的行为。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进及其相关工作。」
-/
def domain_b4f5e94db980_2 : Domain := ⟨"四川省", "广元市", "的文明行为促进及其相关工作", false⟩
def check_b4f5e94db980_2 := route domain_b4f5e94db980_2
theorem rule_b4f5e94db980_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b4f5e94db980_2 p c fact other = .included ↔ territory domain_b4f5e94db980_2 p c ∧
    fact domain_b4f5e94db980_2.subject = .yes ∧ (domain_b4f5e94db980_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b4f5e94db980_2 p c fact other
example : check_b4f5e94db980_2 "四川省" "广元市" (fun _ => .yes) .no = .included := by decide
example : check_b4f5e94db980_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b4f5e94db980_2 "四川省" "广元市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广元市白龙湖亭子湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427203e753e3
原文
第十条　市人民政府确定的湖区（风景名胜区）管理机构，依法履行下列职责：
（一）宣传和贯彻湖区保护有关法律、法规；
（二）协助相关部门编制白龙湖湖区总体规划、控制性详细规划，编制亭子湖湖区总体规划、控制性详细规划，协调编制湖区各类专项规划、修建性详细规划、重大单项工程规划，按法定程序报批各类规划；
（三）指导、监督湖区总体规划、详细规划及各类专项规划的实施；
（四）制定白龙湖、亭子湖保护管理措施报市人民政府批准后实施；
（五）设置湖区标识、标牌；
（六）统筹协调市级有关主管部门开展湖区环境保护、安全生产、水土保持等联合执法；
（七）统筹协调湖区渔业发展规划、捕捞管理、船舶管理以及水质监测预警工作；
（八）建立健全湖区保护管理制度；
（九）对湖区资源统筹进行普查、登记、建档；
（十）法律法规规定的其他职责。
县区湖区管理机构按照市湖区（风景名胜区）管理机构和县区人民政府的要求做好湖区保护工作。
分项义务 · 「市人民政府确定的湖区（风景名胜区）管理机构，依法履行下列职责：」
-/
def check_4ee2f5f66ba0_10 := review .obligation 10
theorem rule_4ee2f5f66ba0_10 (xs : List Item) :
    check_4ee2f5f66ba0_10 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_4ee2f5f66ba0_10 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_4ee2f5f66ba0_10 (List.replicate 10 .yes) = .clear := by decide
example : check_4ee2f5f66ba0_10 (List.replicate 10 .unknown) = .pending := by decide
example : check_4ee2f5f66ba0_10 (List.replicate 9 .no) = .wrongCount := by decide

/- 《广元市红色革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769287848f211e
原文
第十九条　不可移动红色革命遗址遗迹保护责任人应当履行下列责任：
（一）组织开展日常巡查；
（二）落实防火、防盗、防灾等安全措施；
（三）组织对红色革命遗址遗迹进行保养、修缮、环境整治；
（四）法律法规规定的其他责任。
分项义务 · 「不可移动红色革命遗址遗迹保护责任人应当履行下列责任：」
-/
def check_51abef99a56e_19 := review .obligation 4
theorem rule_51abef99a56e_19 (xs : List Item) :
    check_51abef99a56e_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_51abef99a56e_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_51abef99a56e_19 (List.replicate 4 .yes) = .clear := by decide
example : check_51abef99a56e_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_51abef99a56e_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《广元市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e
原文
第二条　本条例适用于本市行政区域内的集中式饮用水水源地保护。
本条例所称集中式饮用水水源地是指进入输水管网送到用户和具有一定取水规模（供水人口大于1000人或日供水规模大于100吨）的在用、备用和规划并经依法批准的饮用水水源保护区。
地域和事项 · 「本条例适用于本市行政区域内的集中式饮用水水源地保护。」
-/
def domain_8c227f46cd81_2 : Domain := ⟨"四川省", "广元市", "的集中式饮用水水源地保护", false⟩
def check_8c227f46cd81_2 := route domain_8c227f46cd81_2
theorem rule_8c227f46cd81_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8c227f46cd81_2 p c fact other = .included ↔ territory domain_8c227f46cd81_2 p c ∧
    fact domain_8c227f46cd81_2.subject = .yes ∧ (domain_8c227f46cd81_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8c227f46cd81_2 p c fact other
example : check_8c227f46cd81_2 "四川省" "广元市" (fun _ => .yes) .no = .included := by decide
example : check_8c227f46cd81_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8c227f46cd81_2 "四川省" "广元市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广元市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e
原文
第二十条　地表水饮用水水源二级保护区内，除遵守本条例第十九条规定外，还应当遵守下列规定：
（一）禁止新建、改建、扩建排放污染物的建设项目，已建成的排放污染物的建设项目由市、县区人民政府责令拆除或者关闭；
（二）禁止设立装卸垃圾、粪便、油类和有毒物品的码头；
（三）法律、法规禁止的其他行为。
分项义务 · 「地表水饮用水水源二级保护区内，除遵守本条例第十九条规定外，还应当遵守下列规定：」
-/
def check_8c227f46cd81_20 := review .obligation 3
theorem rule_8c227f46cd81_20 (xs : List Item) :
    check_8c227f46cd81_20 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_8c227f46cd81_20 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_8c227f46cd81_20 (List.replicate 3 .yes) = .clear := by decide
example : check_8c227f46cd81_20 (List.replicate 3 .unknown) = .pending := by decide
example : check_8c227f46cd81_20 (List.replicate 2 .no) = .wrongCount := by decide

/- 《广元市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e
原文
第二十二条　地下水饮用水水源保护区内，应当遵守下列规定：
（一）禁止使用农药；
（二）禁止建设规模化的畜禽养殖场（小区）；
（三）法律、法规禁止的其他行为。
分项义务 · 「地下水饮用水水源保护区内，应当遵守下列规定：」
-/
def check_8c227f46cd81_22 := review .obligation 3
theorem rule_8c227f46cd81_22 (xs : List Item) :
    check_8c227f46cd81_22 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_8c227f46cd81_22 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_8c227f46cd81_22 (List.replicate 3 .yes) = .clear := by decide
example : check_8c227f46cd81_22 (List.replicate 3 .unknown) = .pending := by decide
example : check_8c227f46cd81_22 (List.replicate 2 .no) = .wrongCount := by decide

/- 《广元市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e
原文
第二十六条　市、县区人民政府应当履行下列职责：
（一）明确保护管理机构，全面落实管理责任；
（二）建立饮用水水源保护协调机制，实现有关职能部门保护协调工作常态化；
（三）建立联合执法机制，确立牵头部门，发挥执法主体作用，强化执法效果；
（四）建立应急处置机制，制定应急预案，开展应急演练，提升应急能力；
（五）建立安全巡查制度；
（六）合理布局、调整保护区及上游地区的产业结构，加强生态保护和污染防治；
（七）加强备用水源和应急水源规划建设；
（八）法律、法规规定的其他职责。
分项义务 · 「市、县区人民政府应当履行下列职责：」
-/
def check_8c227f46cd81_26 := review .obligation 8
theorem rule_8c227f46cd81_26 (xs : List Item) :
    check_8c227f46cd81_26 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_8c227f46cd81_26 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_8c227f46cd81_26 (List.replicate 8 .yes) = .clear := by decide
example : check_8c227f46cd81_26 (List.replicate 8 .unknown) = .pending := by decide
example : check_8c227f46cd81_26 (List.replicate 7 .no) = .wrongCount := by decide

/- 《广元市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e
原文
第二十七条　市、县区人民政府生态环境主管部门应当履行下列职责：
（一）编制饮用水水源保护区污染防治规划，经同级人民政府批准后实施；
（二）开展饮用水水源保护区水环境质量监测和评估，建立饮用水水源水质监测档案，定期发布饮用水水源水质信息；
（三）依法对影响饮用水水源安全的污染物排放行为及时进行查处，负责饮用水水源保护区河道及库区排污口整治，确保饮用水水源保护区水质安全；
（四）组织协调有关部门开展保护区的污染防治；
（五）监督指导保护区管理机构工作；
（六）法律、法规规定的其他职责。
分项义务 · 「市、县区人民政府生态环境主管部门应当履行下列职责：」
-/
def check_8c227f46cd81_27 := review .obligation 6
theorem rule_8c227f46cd81_27 (xs : List Item) :
    check_8c227f46cd81_27 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_8c227f46cd81_27 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_8c227f46cd81_27 (List.replicate 6 .yes) = .clear := by decide
example : check_8c227f46cd81_27 (List.replicate 6 .unknown) = .pending := by decide
example : check_8c227f46cd81_27 (List.replicate 5 .no) = .wrongCount := by decide

/- 《广元市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e
原文
第二十八条　市、县区人民政府水利主管部门应当履行下列职责：
（一）加强饮用水水源地的水土保持工作，做好监测和预防监督；
（二）对饮用水水源保护区水域内采砂、砂石加工、涉水项目建设等行为进行监督管理；
（三）对饮用水水源保护区河道、库区内的违法构（建）筑物依法拆除；
（四）加强地下水资源的监测监管，防止地下水过量开采对水资源造成破坏；
（五）法律、法规规定的其他职责。
分项义务 · 「市、县区人民政府水利主管部门应当履行下列职责：」
-/
def check_8c227f46cd81_28 := review .obligation 5
theorem rule_8c227f46cd81_28 (xs : List Item) :
    check_8c227f46cd81_28 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_8c227f46cd81_28 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_8c227f46cd81_28 (List.replicate 5 .yes) = .clear := by decide
example : check_8c227f46cd81_28 (List.replicate 5 .unknown) = .pending := by decide
example : check_8c227f46cd81_28 (List.replicate 4 .no) = .wrongCount := by decide

/- 《广元市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e
原文
第二十九条　市、县区人民政府农业农村主管部门应当履行下列职责：
（一）指导监督保护区内的农业生产活动，支持发展生态农业；
（二）负责保护区内渔业活动和水产养殖的监督管理，依法对电鱼、毒鱼、炸鱼等违法行为予以查处；
（三）组织有关部门对保护区及汇水区域的农业面源污染和耕地污染进行综合防治，防止农药、化肥、农膜、畜禽粪便及废水等污染饮用水水源；
（四）法律、法规规定的其他职责。
分项义务 · 「市、县区人民政府农业农村主管部门应当履行下列职责：」
-/
def check_8c227f46cd81_29 := review .obligation 4
theorem rule_8c227f46cd81_29 (xs : List Item) :
    check_8c227f46cd81_29 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_8c227f46cd81_29 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_8c227f46cd81_29 (List.replicate 4 .yes) = .clear := by decide
example : check_8c227f46cd81_29 (List.replicate 4 .unknown) = .pending := by decide
example : check_8c227f46cd81_29 (List.replicate 3 .no) = .wrongCount := by decide

/- 《广元市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e
原文
第三十条　市、县区人民政府住房建设主管部门应当履行下列职责：
（一）制定供水规划，确定备用水源；
（二）严格控制饮用水水源保护区内的项目建设；
（三）加强饮用水水源保护区内施工项目的现场管理，控制各类污染，防止建设项目污染饮用水水源；
（四）加强饮用水水源保护区上游沿河、沿库的城镇生活污水集中处理设施及配套管网规划和建设，确保正常运转；
（五）法律、法规规定的其他职责。
分项义务 · 「市、县区人民政府住房建设主管部门应当履行下列职责：」
-/
def check_8c227f46cd81_30 := review .obligation 5
theorem rule_8c227f46cd81_30 (xs : List Item) :
    check_8c227f46cd81_30 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_8c227f46cd81_30 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_8c227f46cd81_30 (List.replicate 5 .yes) = .clear := by decide
example : check_8c227f46cd81_30 (List.replicate 5 .unknown) = .pending := by decide
example : check_8c227f46cd81_30 (List.replicate 4 .no) = .wrongCount := by decide

/- 《广元市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e
原文
第三十一条　市、县区人民政府卫生健康主管部门应当履行下列职责：
（一）负责饮用水水源保护区及其上游区域卫生防疫工作；
（二）参与饮用水水源保护区的划定、饮用水水源污染突发事故预防及应急处置；
（三）法律法规规定的其他职责。
分项义务 · 「市、县区人民政府卫生健康主管部门应当履行下列职责：」
-/
def check_8c227f46cd81_31 := review .obligation 3
theorem rule_8c227f46cd81_31 (xs : List Item) :
    check_8c227f46cd81_31 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_8c227f46cd81_31 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_8c227f46cd81_31 (List.replicate 3 .yes) = .clear := by decide
example : check_8c227f46cd81_31 (List.replicate 3 .unknown) = .pending := by decide
example : check_8c227f46cd81_31 (List.replicate 2 .no) = .wrongCount := by decide

/- 《广元市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e
原文
第三十二条　市、县区人民政府林业主管部门应当履行下列职责：
（一）对饮用水水源保护区内的林木、花卉苗木等农药化肥施用情况进行监督管理；
（二）负责饮用水水源保护区内及其上游区域水源地涵养林建设，加强自然植被、湿地的保护和管理；
（三）法律、法规规定的其他职责。
分项义务 · 「市、县区人民政府林业主管部门应当履行下列职责：」
-/
def check_8c227f46cd81_32 := review .obligation 3
theorem rule_8c227f46cd81_32 (xs : List Item) :
    check_8c227f46cd81_32 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_8c227f46cd81_32 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_8c227f46cd81_32 (List.replicate 3 .yes) = .clear := by decide
example : check_8c227f46cd81_32 (List.replicate 3 .unknown) = .pending := by decide
example : check_8c227f46cd81_32 (List.replicate 2 .no) = .wrongCount := by decide

/- 《广元市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e
原文
第三十三条　市、县区人民政府公安机关应当履行下列职责：
（一）建立饮用水水源地道路交通管制制度，对饮用水水源保护区内通行的装载危险化学品、危险废弃物车辆实行交通管控；
（二）在饮用水水源保护区划定禁止装载危险化学品、危险废弃物车辆通行的区域，设置禁行标志；
（三）对故意损毁、盗窃饮用水水源地相关设施设备的行为依法予以查处；
（四）法律、法规规定的其他职责。
分项义务 · 「市、县区人民政府公安机关应当履行下列职责：」
-/
def check_8c227f46cd81_33 := review .obligation 4
theorem rule_8c227f46cd81_33 (xs : List Item) :
    check_8c227f46cd81_33 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_8c227f46cd81_33 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_8c227f46cd81_33 (List.replicate 4 .yes) = .clear := by decide
example : check_8c227f46cd81_33 (List.replicate 4 .unknown) = .pending := by decide
example : check_8c227f46cd81_33 (List.replicate 3 .no) = .wrongCount := by decide

/- 《广元市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e
原文
第三十四条　市、县区人民政府交通运输主管部门应当履行下列职责：
（一）在穿越饮用水水源保护区的主要道路、桥梁建设减速装置、防护隔离设施和事故应急处置设施；
（二）建立饮用水水源保护区航道交通管制制度、交通运输风险源管理制度及航道巡查制度，设置航道警示标志；
（三）监督饮用水水源地船舶、码头污染防治工作；
（四）法律、法规规定的其他职责。
分项义务 · 「市、县区人民政府交通运输主管部门应当履行下列职责：」
-/
def check_8c227f46cd81_34 := review .obligation 4
theorem rule_8c227f46cd81_34 (xs : List Item) :
    check_8c227f46cd81_34 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_8c227f46cd81_34 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_8c227f46cd81_34 (List.replicate 4 .yes) = .clear := by decide
example : check_8c227f46cd81_34 (List.replicate 4 .unknown) = .pending := by decide
example : check_8c227f46cd81_34 (List.replicate 3 .no) = .wrongCount := by decide

/- 《广元市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e
原文
第三十五条　市、县区人民政府自然资源主管部门应当履行下列职责：
（一）将饮用水水源地保护纳入土地利用总体规划、城乡规划和矿产资源总体规划，严格控制饮用水水源保护区内的规划；
（二）按照保护要求严格饮用水水源保护区内建设项目用地审批，办理用地预审及土地供应等手续前，应当征求生态环境等部门的意见；
（三）依法查处饮用水水源保护区内的矿产勘查、开采等违法行为；
（四）法律、法规规定的其他职责。
分项义务 · 「市、县区人民政府自然资源主管部门应当履行下列职责：」
-/
def check_8c227f46cd81_35 := review .obligation 4
theorem rule_8c227f46cd81_35 (xs : List Item) :
    check_8c227f46cd81_35 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_8c227f46cd81_35 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_8c227f46cd81_35 (List.replicate 4 .yes) = .clear := by decide
example : check_8c227f46cd81_35 (List.replicate 4 .unknown) = .pending := by decide
example : check_8c227f46cd81_35 (List.replicate 3 .no) = .wrongCount := by decide

/- 《广元市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e
原文
第三十六条　市、县区饮用水水源保护区管理机构应当履行下列职责：
（一）制定并组织实施饮用水水源保护区保护规划和各项管理制度，统一管理饮用水水源保护区；
（二）按照国家《饮用水水源保护区划分技术规范》，编制保护区划定和调整方案；
（三）配合生态环境、水利等主管部门和供水单位合理布设水质水量监测点，配合开展饮用水水源地的水质监测和评估工作；
（四）负责保护区内隔离设施、监控设施和标志标牌等保护设施的建设管理，对一级保护区实行封闭式管理；
（五）开展保护区内的日常巡查，制止污染水源、损坏取水设施的行为，发现问题及时向相关部门报告；
（六）做好饮用水水源地保护法律、法规的宣传教育；
（七）编制应急预案，组织取水、供水企业设置应急物资储备库，储备应急物资，组织开展应急演练；
（八）法律、法规规定的其他职责。
分项义务 · 「市、县区饮用水水源保护区管理机构应当履行下列职责：」
-/
def check_8c227f46cd81_36 := review .obligation 8
theorem rule_8c227f46cd81_36 (xs : List Item) :
    check_8c227f46cd81_36 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_8c227f46cd81_36 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_8c227f46cd81_36 (List.replicate 8 .yes) = .clear := by decide
example : check_8c227f46cd81_36 (List.replicate 8 .unknown) = .pending := by decide
example : check_8c227f46cd81_36 (List.replicate 7 .no) = .wrongCount := by decide

/- 《广元市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e
原文
第三十七条　取水、供水单位应当履行下列职责：
（一）在饮用水水源保护区内进行日常巡查，并进行实时监控，对破坏饮用水水源地安全设施和可能影响水源安全的行为及时制止，并向相关主管部门报告；
（二）建立水质监测体系，实时监测取水口和出厂水水质，定期报送水质监测数据，发现饮用水水源有异常情况的，及时采取有效措施，确保供水安全，并按规定向相关主管部门报告；
（三）编制本单位的取水、供水应急预案，报所在地相关主管部门备案，储备应急物资，定期进行演练；
（四）法律、法规规定的其他职责。
分项义务 · 「取水、供水单位应当履行下列职责：」
-/
def check_8c227f46cd81_37 := review .obligation 4
theorem rule_8c227f46cd81_37 (xs : List Item) :
    check_8c227f46cd81_37 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_8c227f46cd81_37 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_8c227f46cd81_37 (List.replicate 4 .yes) = .clear := by decide
example : check_8c227f46cd81_37 (List.replicate 4 .unknown) = .pending := by decide
example : check_8c227f46cd81_37 (List.replicate 3 .no) = .wrongCount := by decide

end LocalLaw.Supplement
