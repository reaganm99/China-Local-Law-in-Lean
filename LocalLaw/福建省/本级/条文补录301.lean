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

/- 《福建省乡镇人民代表大会主席团工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff1c364056
原文
第四条　乡镇人民代表大会会议期间，主席团履行下列职责：
（一）主持本次人民代表大会会议；
（二）推选常务主席，通过大会日程和执行主席分组名单，决定代表提出议案的截止时间和表决议案办法；
（三）根据代表的审议意见，提出关于本级人民政府工作、财政预算决算和乡镇人民代表大会主席团工作等报告的决议草案，提请大会通过；
（四）提出选举办法草案，提请大会通过；
（五）提出乡镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长的候选人人选，汇总代表联合提名的候选人人选，依法确定正式候选人名单，主持选举；
（六）根据乡镇人民代表大会主席、副主席和其他主席团成员，乡长、副乡长，镇长、副镇长，以及代表提出的辞职请求，提出是否接受其辞职的议案及决定草案，提请大会通过；
（七）提出本届人民代表大会代表资格审查委员会组成人员名单草案，提请大会通过；
（八）提出属于本级人民代表大会职权范围内的议案；
（九）依法处理代表提出的议案、质询案、罢免案；
（十）组织宪法宣誓；
（十一）发布公告；
（十二）其他依法需由主席团讨论决定的事项。
分项义务 · 「乡镇人民代表大会会议期间，主席团履行下列职责：」
-/
def check_69dc0f3d9009_4 := review .obligation 12
theorem rule_69dc0f3d9009_4 (xs : List Item) :
    check_69dc0f3d9009_4 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_69dc0f3d9009_4 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_69dc0f3d9009_4 (List.replicate 12 .yes) = .clear := by decide
example : check_69dc0f3d9009_4 (List.replicate 12 .unknown) = .pending := by decide
example : check_69dc0f3d9009_4 (List.replicate 11 .no) = .wrongCount := by decide

/- 《福建省乡镇人民代表大会主席团工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff1c364056
原文
第五条　乡镇人民代表大会闭会期间，主席团履行下列职责：
（一）组织代表对宪法、法律、法规以及上级人民代表大会及其常务委员会和本级人民代表大会的决议、决定实施情况进行检查；
（二）组织代表听取和讨论本级人民政府的专项工作报告，评议本级人民政府和上级国家机关在乡镇的派出机构的工作；
（三）组织代表对本级预算草案、决算草案、预算执行情况和调整方案草案等进行初步审查；
（四）组织代表开展视察、调研等活动，将视察、调研活动形成的报告转交有关机关、组织研究处理并向代表反馈；
（五）
听取和反映代表对本级人民政府等各方面工作的建议、批评和意见，交由有关机关和组织办理并答复代表，公开办理情况的报告；
（六）建立和完善代表联系原选区选民和人民群众制度，组织代表向原选区选民报告履职情况，听取并反映群众意见；
（七）建立代表履职登记制度，组织代表学习、培训；
（八）做好代表选举、补选和罢免的具体工作；
（九）根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，公布代表名单；
（十）召集下一次的本级人民代表大会会议，提出大会议程草案以及有关名单草案；
（十一）决定下一次的本级人民代表大会会议列席人员和邀请上主席台就座人员名单；
（十二）办理上级人民代表大会常务委员会和本级人民代表大会交办的工作；
（十三）其他依法需由主席团讨论决定的事项。
主席团在乡镇人民代表大会闭会期间的工作，应当向本级人民代表大会报告。
分项义务 · 「乡镇人民代表大会闭会期间，主席团履行下列职责：」
-/
def check_69dc0f3d9009_5 := review .obligation 13
theorem rule_69dc0f3d9009_5 (xs : List Item) :
    check_69dc0f3d9009_5 xs = .unmet ↔ xs.length = 13 ∧ Item.no ∈ xs :=
  finding_iff .obligation 13 xs
example : check_69dc0f3d9009_5 (.no :: List.replicate 12 .unknown) = .unmet := by decide
example : check_69dc0f3d9009_5 (List.replicate 13 .yes) = .clear := by decide
example : check_69dc0f3d9009_5 (List.replicate 13 .unknown) = .pending := by decide
example : check_69dc0f3d9009_5 (List.replicate 12 .no) = .wrongCount := by decide

/- 《福建省街道人大工作委员会工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef503c2f24
原文
第三条　街道人大工作委员会履行下列职责：
（一）协助人民代表大会常务委员会保证宪法、法律、法规以及人民代表大会及其常务委员会的决议、决定在本街道辖区内的遵守和执行；
（二）联系代表，协助进行代表编组，为代表执行代表职务提供服务保障；
（三）组织代表开展视察、调研等活动，将视察、调研活动形成的报告交由人民代表大会常务委员会转交有关机关和组织研究处理；
（四）听取和反映代表的建议、批评和意见，交由人民代表大会常务委员会转交有关机关和组织研究处理，并协助人民代表大会常务委员会做好代表建议、批评和意见督办工作；
（五）建立和完善代表联系原选区选民和人民群众制度，组织代表向原选区选民报告履职情况，听取并反映群众意见；
（六）建立代表履职登记制度，组织代表学习、培训；
（七）办理人民代表大会常务委员会交办的对街道辖区内有关单位依法行政、公正司法的监督工作；
（八）办理人民代表大会常务委员会交办的代表选举、补选和罢免的具体工作；
（九）办理人民代表大会常务委员会交办的其他工作。
分项义务 · 「街道人大工作委员会履行下列职责：」
-/
def check_aa408d0115d7_3 := review .obligation 9
theorem rule_aa408d0115d7_3 (xs : List Item) :
    check_aa408d0115d7_3 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_aa408d0115d7_3 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_aa408d0115d7_3 (List.replicate 9 .yes) = .clear := by decide
example : check_aa408d0115d7_3 (List.replicate 9 .unknown) = .pending := by decide
example : check_aa408d0115d7_3 (List.replicate 8 .no) = .wrongCount := by decide

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文
第八条　自贸试验区工作领导小组负责领导组织、统筹协调自贸试验区建设发展工作。
领导小组的办事机构设在省人民政府商务主管部门，承担领导小组日常工作，履行下列职责：
（一）组织实施《总体方案》，协调推进各项试验任务；
（二）拟定总体发展规划，指导、督促片区和有关部门完善发展规划并落实阶段性改革任务；
（三）指导片区制定有关行政管理制度和政策措施，建立片区联动合作机制；
（四）依法组织国家安全审查、反垄断审查等有关工作；
（五）组织片区开展评估工作；
（六）建立信息发布制度；
（七）领导小组交办的其他事务。
分项义务 · 「领导小组的办事机构设在省人民政府商务主管部门，承担领导小组日常工作，履行下列职责：」
-/
def check_8238a70eabf2_8 := review .obligation 7
theorem rule_8238a70eabf2_8 (xs : List Item) :
    check_8238a70eabf2_8 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_8238a70eabf2_8 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_8238a70eabf2_8 (List.replicate 7 .yes) = .clear := by decide
example : check_8238a70eabf2_8 (List.replicate 7 .unknown) = .pending := by decide
example : check_8238a70eabf2_8 (List.replicate 6 .no) = .wrongCount := by decide

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文
第十条　省人民政府在自贸试验区各片区设立派出机构（以下简称片区管理机构），负责片区具体事务，履行下列职责：
（一）组织落实片区各项试验任务；
（二）组织实施片区发展规划，统筹片区产业布局和重大项目引进与建设；
（三）制定实施片区行政管理制度，组织开展片区内行政许可、行政处罚、公共服务等行政事务；
（四）组织实施片区综合监管工作；
（五）协调有关部门在片区内的行政工作；
（六）做好信息管理、发布工作，为社会提供咨询和服务；
（七）依法行使的其他职责。
分项义务 · 「省人民政府在自贸试验区各片区设立派出机构（以下简称片区管理机构），负责片区具体事务，履行下列职责：」
-/
def check_8238a70eabf2_10 := review .obligation 7
theorem rule_8238a70eabf2_10 (xs : List Item) :
    check_8238a70eabf2_10 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_8238a70eabf2_10 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_8238a70eabf2_10 (List.replicate 7 .yes) = .clear := by decide
example : check_8238a70eabf2_10 (List.replicate 7 .unknown) = .pending := by decide
example : check_8238a70eabf2_10 (List.replicate 6 .no) = .wrongCount := by decide

/- 《福州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3704be534406
原文
第六条　市、县（市、区）人民政府履行下列职责：
（一）将居家养老服务工作纳入本区域国民经济和社会发展规划和政府年度工作计划；
（二）建立与人口老龄化和经济社会发展水平相适应的财政保障机制；
（三）将居家养老服务设施建设用地纳入国土空间规划，统筹规划和建设居家养老服务设施；
（四）加强对居家养老服务工作的统筹协调，完善居家养老服务政策，明确相关部门工作职责，加强监督检查和考核；
（五）培育养老服务产业，完善扶持政策，鼓励和引导社会力量参与居家养老服务工作；
（六）其他居家养老服务相关工作。
分项义务 · 「市、县（市、区）人民政府履行下列职责：」
-/
def check_d74f3835b931_6 := review .obligation 6
theorem rule_d74f3835b931_6 (xs : List Item) :
    check_d74f3835b931_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_d74f3835b931_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_d74f3835b931_6 (List.replicate 6 .yes) = .clear := by decide
example : check_d74f3835b931_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_d74f3835b931_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《福州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3704be534406
原文
第八条　乡（镇）人民政府、街道办事处履行下列职责：
（一）协调和落实辖区内居家养老服务工作；
（二）管理居家养老服务设施；
（三）组织开展独居、孤寡、困难居家老年人定期巡访工作；
（四）指导村民委员会、居民委员会、企业、社会组织和个人开展居家养老服务，并协助做好监督管理工作；
（五）市、县（市、区）人民政府规定的其他职责。
分项义务 · 「乡（镇）人民政府、街道办事处履行下列职责：」
-/
def check_d74f3835b931_8 := review .obligation 5
theorem rule_d74f3835b931_8 (xs : List Item) :
    check_d74f3835b931_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d74f3835b931_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d74f3835b931_8 (List.replicate 5 .yes) = .clear := by decide
example : check_d74f3835b931_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_d74f3835b931_8 (List.replicate 4 .no) = .wrongCount := by decide

/- 《福建省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878aa143642
原文
第七条　专业技术人员接受继续教育应当履行下列义务：
（一）遵守有关继续教育的法律、法规和规定；
（二）服从所在单位继续教育的安排，完成继续教育任务；
（三）接受继续教育后，应按有关规定继续为所在单位服务。
分项义务 · 「专业技术人员接受继续教育应当履行下列义务：」
-/
def check_60835743f05b_7 := review .obligation 3
theorem rule_60835743f05b_7 (xs : List Item) :
    check_60835743f05b_7 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_60835743f05b_7 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_60835743f05b_7 (List.replicate 3 .yes) = .clear := by decide
example : check_60835743f05b_7 (List.replicate 3 .unknown) = .pending := by decide
example : check_60835743f05b_7 (List.replicate 2 .no) = .wrongCount := by decide

/- 《福建省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04618ccd06ffe
原文
第二条　本条例适用于本省行政区域内的专利促进与保护及其相关活动。
地域和事项 · 「本条例适用于本省行政区域内的专利促进与保护及其相关活动。」
-/
def domain_cb3d125c8f0f_2 : Domain := ⟨"福建省", "", "的专利促进与保护及其相关活动", false⟩
def check_cb3d125c8f0f_2 := route domain_cb3d125c8f0f_2
theorem rule_cb3d125c8f0f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cb3d125c8f0f_2 p c fact other = .included ↔ territory domain_cb3d125c8f0f_2 p c ∧
    fact domain_cb3d125c8f0f_2.subject = .yes ∧ (domain_cb3d125c8f0f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cb3d125c8f0f_2 p c fact other
example : check_cb3d125c8f0f_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_cb3d125c8f0f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cb3d125c8f0f_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文
第二条　本省行政区域内义务教育的实施及相关管理活动，适用本条例。
地域和事项 · 「本省行政区域内义务教育的实施及相关管理活动，适用本条例。」
-/
def domain_6d460a97e7f6_2 : Domain := ⟨"福建省", "", "义务教育的实施及相关管理活动", false⟩
def check_6d460a97e7f6_2 := route domain_6d460a97e7f6_2
theorem rule_6d460a97e7f6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6d460a97e7f6_2 p c fact other = .included ↔ territory domain_6d460a97e7f6_2 p c ∧
    fact domain_6d460a97e7f6_2.subject = .yes ∧ (domain_6d460a97e7f6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6d460a97e7f6_2 p c fact other
example : check_6d460a97e7f6_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_6d460a97e7f6_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6d460a97e7f6_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d36fb66643926
原文
第二条　本省行政区域内实施乡村振兴战略的相关活动，适用本条例。
地域和事项 · 「本省行政区域内实施乡村振兴战略的相关活动，适用本条例。」
-/
def domain_08a28d5b3716_2 : Domain := ⟨"福建省", "", "实施乡村振兴战略的相关活动", false⟩
def check_08a28d5b3716_2 := route domain_08a28d5b3716_2
theorem rule_08a28d5b3716_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_08a28d5b3716_2 p c fact other = .included ↔ territory domain_08a28d5b3716_2 p c ∧
    fact domain_08a28d5b3716_2.subject = .yes ∧ (domain_08a28d5b3716_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_08a28d5b3716_2 p c fact other
example : check_08a28d5b3716_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_08a28d5b3716_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_08a28d5b3716_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省交通建设工程质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ec4235410f6
原文
第二条　本省行政区域内交通建设工程质量安全工作，适用本条例。
本条例所称的交通建设工程是指公路、水运及其附属设施的新建、改建、扩建等项目，以及省人民政府确定的其他交通建设工程；本条例所称的质量安全工作是指质量和安全生产及其监督管理工作。
地域和事项 · 「本省行政区域内交通建设工程质量安全工作，适用本条例。」
-/
def domain_88fe87251209_2 : Domain := ⟨"福建省", "", "交通建设工程质量安全工作", false⟩
def check_88fe87251209_2 := route domain_88fe87251209_2
theorem rule_88fe87251209_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_88fe87251209_2 p c fact other = .included ↔ territory domain_88fe87251209_2 p c ∧
    fact domain_88fe87251209_2.subject = .yes ∧ (domain_88fe87251209_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_88fe87251209_2 p c fact other
example : check_88fe87251209_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_88fe87251209_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_88fe87251209_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7c7c3d853bd
原文
第二条　本省行政区域内通过人力资源市场求职、招聘和开展人力资源服务，以及对人力资源市场的培育、服务和监督管理，适用本条例。
地域和事项 · 「本省行政区域内通过人力资源市场求职、招聘和开展人力资源服务，以及对人力资源市场的培育、服务和监督管理，适用本条例。」
-/
def domain_863a85107256_2 : Domain := ⟨"福建省", "", "通过人力资源市场求职、招聘和开展人力资源服务，以及对人力资源市场的培育、服务和监督管理", false⟩
def check_863a85107256_2 := route domain_863a85107256_2
theorem rule_863a85107256_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_863a85107256_2 p c fact other = .included ↔ territory domain_863a85107256_2 p c ∧
    fact domain_863a85107256_2.subject = .yes ∧ (domain_863a85107256_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_863a85107256_2 p c fact other
example : check_863a85107256_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_863a85107256_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_863a85107256_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfaf4ee1019d
原文
第十四条　有下列情形之一的，气象主管机构可以适时组织开展人工影响天气作业：
（一）出现干旱或者预计旱情持续加重的；
（二）可能出现危害农作物的冰雹天气的；
（三）发生森林火灾或者森林长期处于高火险等级时段的；
（四）水库蓄水严重不足的；
（五）重要生态环境保护和修复需要的；
（六）其他需要实施人工影响天气作业的情形。
实施人工影响天气作业，应当具备适宜的天气条件，充分考虑实际需要和作业效果。
列举情形之一 · 「有下列情形之一的，气象主管机构可以适时组织开展人工影响天气作业：」
-/
def check_a6343aa00a7a_14 := review .alternative 6
theorem rule_a6343aa00a7a_14 (xs : List Item) :
    check_a6343aa00a7a_14 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_a6343aa00a7a_14 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_a6343aa00a7a_14 (List.replicate 6 .no) = .clear := by decide
example : check_a6343aa00a7a_14 (List.replicate 6 .unknown) = .pending := by decide
example : check_a6343aa00a7a_14 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文
第十五条　主席团主持省人民代表大会会议，履行下列职责：
（一）领导代表大会各代表团及委员会的工作；
（二）向会议提出议案和决议、决定草案；
（三）组织审议列入会议议程的议案和报告；
（四）听取和审议关于议案和报告审议、审查情况的报告，决定是否将议案和决议、决定草案提请会议表决；
（五）依法提出常务委员会组成人员，省人民政府省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长，专门委员会成员的人选；
（六）主持会议选举和表决，提出选举和表决人选办法草案；
（七）组织宪法宣誓仪式；
（八）决定议案、罢免案、质询案的审议程序和处理意见；
（九）发布公告；
（十）其他应当由主席团处理的事项。
分项义务 · 「主席团主持省人民代表大会会议，履行下列职责：」
-/
def check_5c39907991c8_15 := review .obligation 10
theorem rule_5c39907991c8_15 (xs : List Item) :
    check_5c39907991c8_15 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_5c39907991c8_15 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_5c39907991c8_15 (List.replicate 10 .yes) = .clear := by decide
example : check_5c39907991c8_15 (List.replicate 10 .unknown) = .pending := by decide
example : check_5c39907991c8_15 (List.replicate 9 .no) = .wrongCount := by decide

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文
第十八条　主席团常务主席召集并主持主席团会议，履行下列职责：
（一）对属于主席团职权范围内的事项向主席团提出建议；
（二）根据需要对会议日程安排作必要的调整；
（三）召开代表团团长会议，就议案和报告的重大问题听取各代表团的审议意见，进行讨论，并将讨论的情况和意见向主席团报告；
（四）就重大的专门性问题，召集代表团推选的有关代表进行讨论，并将讨论的情况和意见向主席团报告；
（五）决定会议的其他事项。
分项义务 · 「主席团常务主席召集并主持主席团会议，履行下列职责：」
-/
def check_5c39907991c8_18 := review .obligation 5
theorem rule_5c39907991c8_18 (xs : List Item) :
    check_5c39907991c8_18 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_5c39907991c8_18 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_5c39907991c8_18 (List.replicate 5 .yes) = .clear := by decide
example : check_5c39907991c8_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_5c39907991c8_18 (List.replicate 4 .no) = .wrongCount := by decide

/- 《福建省人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868f925279e
原文
第九条　人民防空工程建设规划应当包括下列内容：
（一）城市总体防护方案，人民防空工程建设总体和分区结构方案，以及人民防空工程之间的连接方案；
（二）城市人民防空工程总体规模、防护标准、配套布局、建设计划；
（三）重要防护目标、公共场所的人民防空工程建设方案；
（四）城市新建居住小区、旧城改造区的人民防空工程建设方案和易地建设人员掩蔽工程方案；
（五）战时人口疏散基地建设方案；
（六）已建人民防空工程加固改造、平时利用方案以及周围地下空间开发利用方案；
（七）降低火灾、疫灾、化学事故等次生灾害程度的应急方案。
分项义务 · 「人民防空工程建设规划应当包括下列内容：」
-/
def check_2dcc2e042df1_9 := review .obligation 7
theorem rule_2dcc2e042df1_9 (xs : List Item) :
    check_2dcc2e042df1_9 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_2dcc2e042df1_9 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_2dcc2e042df1_9 (List.replicate 7 .yes) = .clear := by decide
example : check_2dcc2e042df1_9 (List.replicate 7 .unknown) = .pending := by decide
example : check_2dcc2e042df1_9 (List.replicate 6 .no) = .wrongCount := by decide

/- 《福建省企业职工合法权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286280f8218d
原文
第二条　本条例适用于本省行政区域内的企业以及与这些企业形成劳动关系的职员、固定工、合同工、临时工（以下简称职工）。
地域和事项 · 「本条例适用于本省行政区域内的企业以及与这些企业形成劳动关系的职员、固定工、合同工、临时工（以下简称职工）。」
-/
def domain_f623fb229e98_2 : Domain := ⟨"福建省", "", "的企业以及与这些企业形成劳动关系的职员、固定工、合同工、临时工（以下简称职工）", false⟩
def check_f623fb229e98_2 := route domain_f623fb229e98_2
theorem rule_f623fb229e98_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f623fb229e98_2 p c fact other = .included ↔ territory domain_f623fb229e98_2 p c ∧
    fact domain_f623fb229e98_2.subject = .yes ∧ (domain_f623fb229e98_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f623fb229e98_2 p c fact other
example : check_f623fb229e98_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_f623fb229e98_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f623fb229e98_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省企业集体协商和集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280625b847d2
原文
第二条　本条例适用于本省行政区域内的各类企业。
地域和事项 · 「本条例适用于本省行政区域内的各类企业。」
-/
def domain_4f4d54f4ee91_2 : Domain := ⟨"福建省", "", "的各类企业", false⟩
def check_4f4d54f4ee91_2 := route domain_4f4d54f4ee91_2
theorem rule_4f4d54f4ee91_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4f4d54f4ee91_2 p c fact other = .included ↔ territory domain_4f4d54f4ee91_2 p c ∧
    fact domain_4f4d54f4ee91_2.subject = .yes ∧ (domain_4f4d54f4ee91_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4f4d54f4ee91_2 p c fact other
example : check_4f4d54f4ee91_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_4f4d54f4ee91_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4f4d54f4ee91_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804621985335d5
原文
第二条　本条例适用于本省行政区域内优化营商环境的相关工作。
地域和事项 · 「本条例适用于本省行政区域内优化营商环境的相关工作。」
-/
def domain_4cd3ec951b68_2 : Domain := ⟨"福建省", "", "优化营商环境的相关工作", false⟩
def check_4cd3ec951b68_2 := route domain_4cd3ec951b68_2
theorem rule_4cd3ec951b68_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4cd3ec951b68_2 p c fact other = .included ↔ territory domain_4cd3ec951b68_2 p c ∧
    fact domain_4cd3ec951b68_2.subject = .yes ∧ (domain_4cd3ec951b68_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4cd3ec951b68_2 p c fact other
example : check_4cd3ec951b68_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_4cd3ec951b68_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4cd3ec951b68_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省传统风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2dbee0b5405c
原文
第二条　本省行政区域内传统风貌建筑的保护及其相关活动，适用本条例。
本条例所称的传统风貌建筑，是指未公布为文物、历史建筑，具有一定保护价值和建成历史，能够反映历史文化内涵和地方特色，对整体风貌形成具有价值和意义的建筑物、构筑物，包括古厝城楼、骑楼、土楼寨堡、廊桥古道、店铺作坊、文庙书院、厂房码头以及其他建筑物、构筑物。
地域和事项 · 「本省行政区域内传统风貌建筑的保护及其相关活动，适用本条例。」
-/
def domain_541ff0189d65_2 : Domain := ⟨"福建省", "", "传统风貌建筑的保护及其相关活动", false⟩
def check_541ff0189d65_2 := route domain_541ff0189d65_2
theorem rule_541ff0189d65_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_541ff0189d65_2 p c fact other = .included ↔ territory domain_541ff0189d65_2 p c ∧
    fact domain_541ff0189d65_2.subject = .yes ∧ (domain_541ff0189d65_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_541ff0189d65_2 p c fact other
example : check_541ff0189d65_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_541ff0189d65_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_541ff0189d65_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省促进两岸标准共通条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b43c82f556d05
原文
第二条　本省行政区域内两岸标准共通相关工作，适用本条例。
本条例所称两岸标准共通，是指通过共同选题、共同研制、共同比对或者共同使用等方式，开展的两岸标准化交流与合作。两岸标准共通所形成的标准称为共通标准。
地域和事项 · 「本省行政区域内两岸标准共通相关工作，适用本条例。」
-/
def domain_2447ad7fab9c_2 : Domain := ⟨"福建省", "", "两岸标准共通相关工作", false⟩
def check_2447ad7fab9c_2 := route domain_2447ad7fab9c_2
theorem rule_2447ad7fab9c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2447ad7fab9c_2 p c fact other = .included ↔ territory domain_2447ad7fab9c_2 p c ∧
    fact domain_2447ad7fab9c_2.subject = .yes ∧ (domain_2447ad7fab9c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2447ad7fab9c_2 p c fact other
example : check_2447ad7fab9c_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_2447ad7fab9c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2447ad7fab9c_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省促进公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6dcb09424fe
原文
第二条　本省行政区域内涉及市场公平竞争环境建设、公平竞争行为、公平竞争审查以及相关监督管理工作，适用本条例。
地域和事项 · 「本省行政区域内涉及市场公平竞争环境建设、公平竞争行为、公平竞争审查以及相关监督管理工作，适用本条例。」
-/
def domain_189e56389d61_2 : Domain := ⟨"福建省", "", "涉及市场公平竞争环境建设、公平竞争行为、公平竞争审查以及相关监督管理工作", false⟩
def check_189e56389d61_2 := route domain_189e56389d61_2
theorem rule_189e56389d61_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_189e56389d61_2 p c fact other = .included ↔ territory domain_189e56389d61_2 p c ∧
    fact domain_189e56389d61_2.subject = .yes ∧ (domain_189e56389d61_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_189e56389d61_2 p c fact other
example : check_189e56389d61_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_189e56389d61_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_189e56389d61_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed909b6545b52
原文
第二条　在本省行政区域内从事水泥、预拌混凝土和预拌砂浆生产、销售、运输、使用和管理等活动，适用本条例。
地域和事项 · 「在本省行政区域内从事水泥、预拌混凝土和预拌砂浆生产、销售、运输、使用和管理等活动，适用本条例。」
-/
def domain_c40d9fef15ef_2 : Domain := ⟨"福建省", "", "从事水泥、预拌混凝土和预拌砂浆生产、销售、运输、使用和管理等活动", false⟩
def check_c40d9fef15ef_2 := route domain_c40d9fef15ef_2
theorem rule_c40d9fef15ef_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c40d9fef15ef_2 p c fact other = .included ↔ territory domain_c40d9fef15ef_2 p c ∧
    fact domain_c40d9fef15ef_2.subject = .yes ∧ (domain_c40d9fef15ef_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c40d9fef15ef_2 p c fact other
example : check_c40d9fef15ef_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_c40d9fef15ef_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c40d9fef15ef_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省促进现代物流业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f910b239bc
原文
第二条　在本省行政区域内从事现代物流业规划、建设、管理及物流经营活动，适用本条例。
地域和事项 · 「在本省行政区域内从事现代物流业规划、建设、管理及物流经营活动，适用本条例。」
-/
def domain_63bd457f2811_2 : Domain := ⟨"福建省", "", "从事现代物流业规划、建设、管理及物流经营活动", false⟩
def check_63bd457f2811_2 := route domain_63bd457f2811_2
theorem rule_63bd457f2811_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_63bd457f2811_2 p c fact other = .included ↔ territory domain_63bd457f2811_2 p c ∧
    fact domain_63bd457f2811_2.subject = .yes ∧ (domain_63bd457f2811_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_63bd457f2811_2 p c fact other
example : check_63bd457f2811_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_63bd457f2811_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_63bd457f2811_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
原文
第二条　本省行政区域内的科技成果转化及其相关活动，适用本条例。
本条例所称科技成果转化，是指为提高生产力水平而对科技成果所进行的后续试验、开发、应用、推广直至形成新技术、新工艺、新材料、新产品，发展新产业等活动。
地域和事项 · 「本省行政区域内的科技成果转化及其相关活动，适用本条例。」
-/
def domain_36b1793e431f_2 : Domain := ⟨"福建省", "", "的科技成果转化及其相关活动", false⟩
def check_36b1793e431f_2 := route domain_36b1793e431f_2
theorem rule_36b1793e431f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_36b1793e431f_2 p c fact other = .included ↔ territory domain_36b1793e431f_2 p c ∧
    fact domain_36b1793e431f_2.subject = .yes ∧ (domain_36b1793e431f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_36b1793e431f_2 p c fact other
example : check_36b1793e431f_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_36b1793e431f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_36b1793e431f_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省促进闽台农业合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802852d4420
原文
第二条　在本省行政区域内从事闽台农业合作，适用本条例。本条例所称农业是指种植业、林业、畜牧业和渔业等产业，包括与其直接相关的产前、产中、产后服务。
地域和事项 · 「在本省行政区域内从事闽台农业合作，适用本条例。」
-/
def domain_ef0f175013c2_2 : Domain := ⟨"福建省", "", "从事闽台农业合作", false⟩
def check_ef0f175013c2_2 := route domain_ef0f175013c2_2
theorem rule_ef0f175013c2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ef0f175013c2_2 p c fact other = .included ↔ territory domain_ef0f175013c2_2 p c ∧
    fact domain_ef0f175013c2_2.subject = .yes ∧ (domain_ef0f175013c2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ef0f175013c2_2 p c fact other
example : check_ef0f175013c2_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_ef0f175013c2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ef0f175013c2_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省促进闽台职业教育合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff842b40be
原文
第二条　在本省行政区域内从事闽台职业教育合作及其相关活动，适用本条例。
地域和事项 · 「在本省行政区域内从事闽台职业教育合作及其相关活动，适用本条例。」
-/
def domain_52a10519b3e4_2 : Domain := ⟨"福建省", "", "从事闽台职业教育合作及其相关活动", false⟩
def check_52a10519b3e4_2 := route domain_52a10519b3e4_2
theorem rule_52a10519b3e4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_52a10519b3e4_2 p c fact other = .included ↔ territory domain_52a10519b3e4_2 p c ∧
    fact domain_52a10519b3e4_2.subject = .yes ∧ (domain_52a10519b3e4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_52a10519b3e4_2 p c fact other
example : check_52a10519b3e4_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_52a10519b3e4_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_52a10519b3e4_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省促进首台（套）技术装备推广应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f08aa998963b6
原文
第二条　本条例适用于本省行政区域内首台（套）技术装备的研制和推广应用。
本条例所称的首台（套）技术装备，是指经过技术、工艺或者应用等创新，其品种、规格或者技术参数等有较大突破，具有自主知识产权且处于推广应用初期，经省人民政府工业和信息化部门评定的国内先进的装备产品，包括首台（套）或者首批次成套设备、整机设备以及核心部件、控制系统等。
地域和事项 · 「本条例适用于本省行政区域内首台（套）技术装备的研制和推广应用。」
-/
def domain_adacbab48a8b_2 : Domain := ⟨"福建省", "", "首台（套）技术装备的研制和推广应用", false⟩
def check_adacbab48a8b_2 := route domain_adacbab48a8b_2
theorem rule_adacbab48a8b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_adacbab48a8b_2 p c fact other = .included ↔ territory domain_adacbab48a8b_2 p c ∧
    fact domain_adacbab48a8b_2.subject = .yes ∧ (domain_adacbab48a8b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_adacbab48a8b_2 p c fact other
example : check_adacbab48a8b_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_adacbab48a8b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_adacbab48a8b_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804611eced351a
原文
第二条　本省行政区域内全民健身活动的组织、服务、保障以及设施的规划、建设、使用和管理，适用本条例。
地域和事项 · 「本省行政区域内全民健身活动的组织、服务、保障以及设施的规划、建设、使用和管理，适用本条例。」
-/
def domain_5c63d7728e3c_2 : Domain := ⟨"福建省", "", "全民健身活动的组织、服务、保障以及设施的规划、建设、使用和管理", false⟩
def check_5c63d7728e3c_2 := route domain_5c63d7728e3c_2
theorem rule_5c63d7728e3c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5c63d7728e3c_2 p c fact other = .included ↔ territory domain_5c63d7728e3c_2 p c ∧
    fact domain_5c63d7728e3c_2.subject = .yes ∧ (domain_5c63d7728e3c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5c63d7728e3c_2 p c fact other
example : check_5c63d7728e3c_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_5c63d7728e3c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5c63d7728e3c_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804611eced351a
原文
第三十条　全民健身设施管理责任单位应当履行下列职责：
（一）配备和使用符合国家安全、环保和卫生要求的健身设施，在醒目位置标明使用方法与注意事项；
（二）建立健全健身设施维护管理制度，定期维修和保养；
（三）制定应急预案，依法配备具有急救技能的安全管理人员；
（四）遇到公共卫生事件或者其他突发事件，启动应急预案，及时暂停或者取消聚集性赛事和活动，并依法服从所在地人民政府统一指挥；
（五）负责更换因严重破损无法使用、超过产品保质期的全民健身设施；确有经济困难的，由县级以上地方人民政府根据需要给予统筹解决。
分项义务 · 「全民健身设施管理责任单位应当履行下列职责：」
-/
def check_5c63d7728e3c_30 := review .obligation 5
theorem rule_5c63d7728e3c_30 (xs : List Item) :
    check_5c63d7728e3c_30 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_5c63d7728e3c_30 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_5c63d7728e3c_30 (List.replicate 5 .yes) = .clear := by decide
example : check_5c63d7728e3c_30 (List.replicate 5 .unknown) = .pending := by decide
example : check_5c63d7728e3c_30 (List.replicate 4 .no) = .wrongCount := by decide

/- 《福建省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b1a38a3dad
原文
第二条　本条例适用于本省行政区域内公共文化服务及其保障活动。
本条例所称公共文化服务，是指由政府主导、社会力量参与，以满足公民基本文化需求为主要目的而提供的公共文化设施、文化产品、文化活动以及其他相关服务。
地域和事项 · 「本条例适用于本省行政区域内公共文化服务及其保障活动。」
-/
def domain_21e41f5ac9d3_2 : Domain := ⟨"福建省", "", "公共文化服务及其保障活动", false⟩
def check_21e41f5ac9d3_2 := route domain_21e41f5ac9d3_2
theorem rule_21e41f5ac9d3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_21e41f5ac9d3_2 p c fact other = .included ↔ territory domain_21e41f5ac9d3_2 p c ∧
    fact domain_21e41f5ac9d3_2.subject = .yes ∧ (domain_21e41f5ac9d3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_21e41f5ac9d3_2 p c fact other
example : check_21e41f5ac9d3_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_21e41f5ac9d3_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_21e41f5ac9d3_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db4bcf5aa3556
原文
第二条　本省行政区域内军事设施的保护及其相关活动，适用本条例。
地域和事项 · 「本省行政区域内军事设施的保护及其相关活动，适用本条例。」
-/
def domain_491f1fac0240_2 : Domain := ⟨"福建省", "", "军事设施的保护及其相关活动", false⟩
def check_491f1fac0240_2 := route domain_491f1fac0240_2
theorem rule_491f1fac0240_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_491f1fac0240_2 p c fact other = .included ↔ territory domain_491f1fac0240_2 p c ∧
    fact domain_491f1fac0240_2.subject = .yes ∧ (domain_491f1fac0240_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_491f1fac0240_2 p c fact other
example : check_491f1fac0240_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_491f1fac0240_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_491f1fac0240_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966639b9c174a6
原文
第二条　在本省行政区域内从事农业机械生产、销售、使用、维修、科研、培训、推广、管理的单位或者个人，适用本条例。
本条例所称的农业机械，是指用于农业生产及其产品初加工等相关农事活动的机械、设备。
地域和事项 · 「在本省行政区域内从事农业机械生产、销售、使用、维修、科研、培训、推广、管理的单位或者个人，适用本条例。」
-/
def domain_258f51bbffcd_2 : Domain := ⟨"福建省", "", "从事农业机械生产、销售、使用、维修、科研、培训、推广、管理的单位或者个人", false⟩
def check_258f51bbffcd_2 := route domain_258f51bbffcd_2
theorem rule_258f51bbffcd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_258f51bbffcd_2 p c fact other = .included ↔ territory domain_258f51bbffcd_2 p c ∧
    fact domain_258f51bbffcd_2.subject = .yes ∧ (domain_258f51bbffcd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_258f51bbffcd_2 p c fact other
example : check_258f51bbffcd_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_258f51bbffcd_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_258f51bbffcd_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f544a33571
原文
第二条　本省行政区域内农民专业合作社的设立、生产经营以及相关的管理、扶持、服务等活动，适用本条例。
地域和事项 · 「本省行政区域内农民专业合作社的设立、生产经营以及相关的管理、扶持、服务等活动，适用本条例。」
-/
def domain_a8884e08eb54_2 : Domain := ⟨"福建省", "", "农民专业合作社的设立、生产经营以及相关的管理、扶持、服务等活动", false⟩
def check_a8884e08eb54_2 := route domain_a8884e08eb54_2
theorem rule_a8884e08eb54_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a8884e08eb54_2 p c fact other = .included ↔ territory domain_a8884e08eb54_2 p c ∧
    fact domain_a8884e08eb54_2.subject = .yes ∧ (domain_a8884e08eb54_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a8884e08eb54_2 p c fact other
example : check_a8884e08eb54_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_a8884e08eb54_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a8884e08eb54_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省初级卫生保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff3e3a407b
原文
第二条　本条例适用于本省行政区域内的机关、团体、企业事业单位、个体经济组织、群众自治组织和城乡居民。
地域和事项 · 「本条例适用于本省行政区域内的机关、团体、企业事业单位、个体经济组织、群众自治组织和城乡居民。」
-/
def domain_476a402fd75c_2 : Domain := ⟨"福建省", "", "的机关、团体、企业事业单位、个体经济组织、群众自治组织和城乡居民", false⟩
def check_476a402fd75c_2 := route domain_476a402fd75c_2
theorem rule_476a402fd75c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_476a402fd75c_2 p c fact other = .included ↔ territory domain_476a402fd75c_2 p c ∧
    fact domain_476a402fd75c_2.subject = .yes ∧ (domain_476a402fd75c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_476a402fd75c_2 p c fact other
example : check_476a402fd75c_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_476a402fd75c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_476a402fd75c_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省华侨历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db43932325326
原文
第二条　本省行政区域内华侨历史文化遗存的调查认定、保护管理和传承利用等活动，适用本条例。
地域和事项 · 「本省行政区域内华侨历史文化遗存的调查认定、保护管理和传承利用等活动，适用本条例。」
-/
def domain_b7c73e090ffa_2 : Domain := ⟨"福建省", "", "华侨历史文化遗存的调查认定、保护管理和传承利用等活动", false⟩
def check_b7c73e090ffa_2 := route domain_b7c73e090ffa_2
theorem rule_b7c73e090ffa_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b7c73e090ffa_2 p c fact other = .included ↔ territory domain_b7c73e090ffa_2 p c ∧
    fact domain_b7c73e090ffa_2.subject = .yes ∧ (domain_b7c73e090ffa_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b7c73e090ffa_2 p c fact other
example : check_b7c73e090ffa_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_b7c73e090ffa_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b7c73e090ffa_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文
第十八条　历史文化名城、街区、名镇、名村和传统村落保护规划应当包括下列内容：
（一）保护的原则、内容和范围；
（二）保护措施、开发强度和建设控制要求；
（三）传统格局、历史风貌和传统文化生态保护要求；
（四）历史文化街区、名镇、名村和传统村落的核心保护范围、建设控制地带及其保护要求；
（五）改善基础设施、公共服务设施、生产生活环境的规划要求和措施；
（六）规划分期实施方案；
（七）规划实施保障措施。
历史文化名城、街区、名镇、名村和传统村落保护范围内具有不可移动文物、历史建筑以及非物质文化遗产的，规划还应当对其保护提出具体要求。
分项义务 · 「历史文化名城、街区、名镇、名村和传统村落保护规划应当包括下列内容：」
-/
def check_87beb5c038b7_18 := review .obligation 7
theorem rule_87beb5c038b7_18 (xs : List Item) :
    check_87beb5c038b7_18 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_87beb5c038b7_18 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_87beb5c038b7_18 (List.replicate 7 .yes) = .clear := by decide
example : check_87beb5c038b7_18 (List.replicate 7 .unknown) = .pending := by decide
example : check_87beb5c038b7_18 (List.replicate 6 .no) = .wrongCount := by decide

/- 《福建省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979ca0582a6bdc
原文
第二条　本省行政区域内反走私综合治理工作，适用本条例。
地域和事项 · 「本省行政区域内反走私综合治理工作，适用本条例。」
-/
def domain_3f50f37c1f6e_2 : Domain := ⟨"福建省", "", "反走私综合治理工作", false⟩
def check_3f50f37c1f6e_2 := route domain_3f50f37c1f6e_2
theorem rule_3f50f37c1f6e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3f50f37c1f6e_2 p c fact other = .included ↔ territory domain_3f50f37c1f6e_2 p c ∧
    fact domain_3f50f37c1f6e_2.subject = .yes ∧ (domain_3f50f37c1f6e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3f50f37c1f6e_2 p c fact other
example : check_3f50f37c1f6e_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_3f50f37c1f6e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3f50f37c1f6e_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979ca0582a6bdc
原文
第五条　各有关部门应当依法履行下列职责：
（一）海关、海警、公安机关按照各自职责，依法查处走私违法犯罪行为；
（二）市场监督管理部门按照职责查处无合法来源证明进口货物、物品的经营行为；
（三）海洋渔业、林业、农业农村等部门按照各自职责负责查处无合法来源证明的进口野生动植物及其制品、种子等货物、物品的经营行为；
（四）药品监督管理部门负责查处无合法来源证明进口药品、医疗器械和化妆品的经营行为；
（五）海关、海警、公安、市场监督管理等部门按照各自职责查处无合法、齐全手续成品油的经营行为；
（六）烟草专卖部门负责查处无合法来源证明进口烟草专卖品和电子烟等新型烟草制品的经营行为；
（七）生态环境部门负责协助相关部门对查获的走私固体废物采取符合生态环境保护要求的方式进行资源化利用或者无害化处置；
（八）发展改革部门负责对涉嫌走私和无合法来源证明进口货物、物品中价格不明、价格有争议的货物、物品进行价格认定。
商务、交通运输、海事、应急管理、自然资源、财政、邮政管理、税务等有关部门，按照各自职责，做好反走私综合治理工作。
分项义务 · 「各有关部门应当依法履行下列职责：」
-/
def check_3f50f37c1f6e_5 := review .obligation 8
theorem rule_3f50f37c1f6e_5 (xs : List Item) :
    check_3f50f37c1f6e_5 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_3f50f37c1f6e_5 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_3f50f37c1f6e_5 (List.replicate 8 .yes) = .clear := by decide
example : check_3f50f37c1f6e_5 (List.replicate 8 .unknown) = .pending := by decide
example : check_3f50f37c1f6e_5 (List.replicate 7 .no) = .wrongCount := by decide

/- 《福建省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547b132a539e
原文
第二条　本省行政区域内的反间谍工作，适用本条例。
地域和事项 · 「本省行政区域内的反间谍工作，适用本条例。」
-/
def domain_d97fede34703_2 : Domain := ⟨"福建省", "", "的反间谍工作", false⟩
def check_d97fede34703_2 := route domain_d97fede34703_2
theorem rule_d97fede34703_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d97fede34703_2 p c fact other = .included ↔ territory domain_d97fede34703_2 p c ∧
    fact domain_d97fede34703_2.subject = .yes ∧ (domain_d97fede34703_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d97fede34703_2 p c fact other
example : check_d97fede34703_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_d97fede34703_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d97fede34703_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省台湾船舶停泊点管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016545f89fc202cf
原文
第七条　台湾船舶泊港期间，船上人员应当遵守下列规定：
（一）不得擅自调整泊位；
（二）不得悬挂、显示有损于祖国统一的标志；
（三）不得擅自启用电台；
（四）不得向港内倾倒污物；
（五）不得携带危禁物品上岸；
（六）不得扰乱港口治安秩序和从事违法犯罪活动；
（七）不得擅自接大陆人员登船；
（八）船上必须留有足以保证安全的船员值班。
分项义务 · 「台湾船舶泊港期间，船上人员应当遵守下列规定：」
-/
def check_bc1610477d42_7 := review .obligation 8
theorem rule_bc1610477d42_7 (xs : List Item) :
    check_bc1610477d42_7 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_bc1610477d42_7 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_bc1610477d42_7 (List.replicate 8 .yes) = .clear := by decide
example : check_bc1610477d42_7 (List.replicate 8 .unknown) = .pending := by decide
example : check_bc1610477d42_7 (List.replicate 7 .no) = .wrongCount := by decide

/- 《福建省国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128113f3351b0
原文
第二条　本省行政区域内国防动员的准备、实施及相关活动，适用本条例。
地域和事项 · 「本省行政区域内国防动员的准备、实施及相关活动，适用本条例。」
-/
def domain_d3a595e3c30e_2 : Domain := ⟨"福建省", "", "国防动员的准备、实施及相关活动", false⟩
def check_d3a595e3c30e_2 := route domain_d3a595e3c30e_2
theorem rule_d3a595e3c30e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d3a595e3c30e_2 p c fact other = .included ↔ territory domain_d3a595e3c30e_2 p c ∧
    fact domain_d3a595e3c30e_2.subject = .yes ∧ (domain_d3a595e3c30e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d3a595e3c30e_2 p c fact other
example : check_d3a595e3c30e_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_d3a595e3c30e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d3a595e3c30e_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128113f3351b0
原文
第九条　县级以上国防动员委员会履行下列职责：
（一）建立健全国防动员工作制度；
（二）组织、指导、协调本行政区域内的人民武装动员、政治动员、国民经济动员、交通战备动员、人民防空动员、装备科技动员、信息动员、支前动员和国防教育等工作；
（三）组织编制国防动员计划和实施预案；
（四）检查评估国防动员计划和实施预案的落实情况；
（五）组织、协调国防动员专业保障队伍建设；
（六）组织、协调国防动员潜力统计调查工作；
（七）接受上级国防动员委员会的指导，并完成部署的各项工作；
（八）法律、法规规定的其他职责。
分项义务 · 「县级以上国防动员委员会履行下列职责：」
-/
def check_d3a595e3c30e_9 := review .obligation 8
theorem rule_d3a595e3c30e_9 (xs : List Item) :
    check_d3a595e3c30e_9 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_d3a595e3c30e_9 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_d3a595e3c30e_9 (List.replicate 8 .yes) = .clear := by decide
example : check_d3a595e3c30e_9 (List.replicate 8 .unknown) = .pending := by decide
example : check_d3a595e3c30e_9 (List.replicate 7 .no) = .wrongCount := by decide

/- 《福建省土地登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801a8f1432d
原文
第十二条　有下列情形之一的，登记部门应当暂缓登记：
（一）非法转让土地使用权及其他违法用地，尚未依法处理的；
（二）土地权属有争议的，尚未解决的；
（三）因拆除、自然坍塌以及其他原因造成地上建筑物和其他附着物灭失后未重新使用土地的。
暂缓登记情形消除后，登记部门应予核准登记。
列举情形之一 · 「有下列情形之一的，登记部门应当暂缓登记：」
-/
def check_2e6325da2d62_12 := review .alternative 3
theorem rule_2e6325da2d62_12 (xs : List Item) :
    check_2e6325da2d62_12 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_2e6325da2d62_12 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_2e6325da2d62_12 (List.replicate 3 .no) = .clear := by decide
example : check_2e6325da2d62_12 (List.replicate 3 .unknown) = .pending := by decide
example : check_2e6325da2d62_12 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《福建省土地登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801a8f1432d
原文
第十四条　有下列情形之一的，登记部门可以决定撤销全部或部分已核准的登记事项：
（一）当事人在申请登记时隐瞒真实情况或以伪造有关证件等欺骗手段获准登记的；
（二）核准登记事项错误或不当的。
撤销核准登记的决定应当书面通知当事人。当事人对撤销核准登记决定不服的，可以依法申请行政复议或向人民法院提起行政诉讼。
列举情形之一 · 「有下列情形之一的，登记部门可以决定撤销全部或部分已核准的登记事项：」
-/
def check_2e6325da2d62_14 := review .alternative 2
theorem rule_2e6325da2d62_14 (xs : List Item) :
    check_2e6325da2d62_14 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_2e6325da2d62_14 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_2e6325da2d62_14 (List.replicate 2 .no) = .clear := by decide
example : check_2e6325da2d62_14 (List.replicate 2 .unknown) = .pending := by decide
example : check_2e6325da2d62_14 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《福建省土地登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801a8f1432d
原文
第二十一条　申请初始登记，应当提交下列文件：
（一）土地登记申请书；
（二）身份证件；
（三）土地权属来源证明文件。
分项义务 · 「申请初始登记，应当提交下列文件：」
-/
def check_2e6325da2d62_21 := review .obligation 3
theorem rule_2e6325da2d62_21 (xs : List Item) :
    check_2e6325da2d62_21 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_2e6325da2d62_21 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_2e6325da2d62_21 (List.replicate 3 .yes) = .clear := by decide
example : check_2e6325da2d62_21 (List.replicate 3 .unknown) = .pending := by decide
example : check_2e6325da2d62_21 (List.replicate 2 .no) = .wrongCount := by decide

/- 《福建省土地登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801a8f1432d
原文
第三十二条　因处分抵押财产而取得土地使用权的，土地登记的申请人应当提交下列文件：
（一）土地使用权抵押合同；
（二）处分财产的证明文件；
（三）有关土地税费的缴纳凭据。
分项义务 · 「因处分抵押财产而取得土地使用权的，土地登记的申请人应当提交下列文件：」
-/
def check_2e6325da2d62_32 := review .obligation 3
theorem rule_2e6325da2d62_32 (xs : List Item) :
    check_2e6325da2d62_32 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_2e6325da2d62_32 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_2e6325da2d62_32 (List.replicate 3 .yes) = .clear := by decide
example : check_2e6325da2d62_32 (List.replicate 3 .unknown) = .pending := by decide
example : check_2e6325da2d62_32 (List.replicate 2 .no) = .wrongCount := by decide

/- 《福建省土地登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801a8f1432d
原文
第四十二条　有下列情形之一的，由登记部门收缴土地权利证书，没收非法所得，并处以非法所得二至三倍的罚款：
（一）利用土地权利证书进行诈骗或牟取不正当利益的；
（二）非法印制、出售、伪造土地权利证书的。
实施前款所列行为构成犯罪的，由司法机关依法追究刑事责任。
列举情形之一 · 「有下列情形之一的，由登记部门收缴土地权利证书，没收非法所得，并处以非法所得二至三倍的罚款：」
-/
def check_2e6325da2d62_42 := review .alternative 2
theorem rule_2e6325da2d62_42 (xs : List Item) :
    check_2e6325da2d62_42 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_2e6325da2d62_42 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_2e6325da2d62_42 (List.replicate 2 .no) = .clear := by decide
example : check_2e6325da2d62_42 (List.replicate 2 .unknown) = .pending := by decide
example : check_2e6325da2d62_42 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《福建省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bc29707841
原文
第二条　在本省行政区域内从事土壤污染防治及相关活动，适用本条例。
本条例所称土壤污染，是指因人为因素导致某种物质进入陆地表层土壤，引起土壤化学、物理、生物等方面特性的改变，影响土壤功能和有效利用，危害公众健康或者破坏生态环境的现象。
地域和事项 · 「在本省行政区域内从事土壤污染防治及相关活动，适用本条例。」
-/
def domain_6460a94dc013_2 : Domain := ⟨"福建省", "", "从事土壤污染防治及相关活动", false⟩
def check_6460a94dc013_2 := route domain_6460a94dc013_2
theorem rule_6460a94dc013_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6460a94dc013_2 p c fact other = .included ↔ territory domain_6460a94dc013_2 p c ∧
    fact domain_6460a94dc013_2.subject = .yes ∧ (domain_6460a94dc013_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6460a94dc013_2 p c fact other
example : check_6460a94dc013_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_6460a94dc013_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6460a94dc013_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181614a137c05ae
原文
第二条　本省行政区域内地方金融组织及其活动和监督管理，以及金融风险防范、化解与处置工作，适用本条例。
地域和事项 · 「本省行政区域内地方金融组织及其活动和监督管理，以及金融风险防范、化解与处置工作，适用本条例。」
-/
def domain_1559be5bd051_2 : Domain := ⟨"福建省", "", "地方金融组织及其活动和监督管理，以及金融风险防范、化解与处置工作", false⟩
def check_1559be5bd051_2 := route domain_1559be5bd051_2
theorem rule_1559be5bd051_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1559be5bd051_2 p c fact other = .included ↔ territory domain_1559be5bd051_2 p c ∧
    fact domain_1559be5bd051_2.subject = .yes ∧ (domain_1559be5bd051_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1559be5bd051_2 p c fact other
example : check_1559be5bd051_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_1559be5bd051_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1559be5bd051_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文
第二条　在本省行政区域内从事城乡供水活动和使用城乡供水及相关监督管理，适用本条例。
本条例所称城乡供水，包括城镇供水和农村集中供水。
地域和事项 · 「在本省行政区域内从事城乡供水活动和使用城乡供水及相关监督管理，适用本条例。」
-/
def domain_0188c5294eeb_2 : Domain := ⟨"福建省", "", "从事城乡供水活动和使用城乡供水及相关监督管理", false⟩
def check_0188c5294eeb_2 := route domain_0188c5294eeb_2
theorem rule_0188c5294eeb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0188c5294eeb_2 p c fact other = .included ↔ territory domain_0188c5294eeb_2 p c ∧
    fact domain_0188c5294eeb_2.subject = .yes ∧ (domain_0188c5294eeb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0188c5294eeb_2 p c fact other
example : check_0188c5294eeb_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_0188c5294eeb_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0188c5294eeb_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文
第三十五条　城镇供水单位有下列行为之一的，设区的市、县级人民政府供水主管部门应当终止特许经营协议，并组织实施临时管理：
（一）不按照规定提供供水服务，严重损害用户权益的；
（二）擅自转让、出租特许经营权的；
（三）转让或者违反特许经营协议约定擅自抵押保障供水的设施、设备的；
（四）存在重大安全隐患且拒不整改的；
（五）擅自停业、歇业的；
（六）违反特许经营协议，严重影响公共利益的其他情形。
实施临时管理期间，被收回特许经营许可证的供水单位应当接受临时管理，保障正常供水。
列举情形之一 · 「城镇供水单位有下列行为之一的，设区的市、县级人民政府供水主管部门应当终止特许经营协议，并组织实施临时管理：」
-/
def check_0188c5294eeb_35 := review .alternative 6
theorem rule_0188c5294eeb_35 (xs : List Item) :
    check_0188c5294eeb_35 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_0188c5294eeb_35 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_0188c5294eeb_35 (List.replicate 6 .no) = .clear := by decide
example : check_0188c5294eeb_35 (List.replicate 6 .unknown) = .pending := by decide
example : check_0188c5294eeb_35 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文
第五十五条　供水单位应当遵守下列规定：
（一）保障稳定、不间断供水；
（二）供水水质符合国家和地方生活饮用水卫生标准；
（三）按照规定设置供水管网水压测试点，并保证供水管网压力符合城乡供水水压标准；
（四）按时准确抄表，提供安全、便捷、高效的水费结算服务；
（五）安装的结算水表符合国家计量规定，并定期检定、维修和更换；
（六）建立经营服务信息公开制度，公开水质、水价等相关信息，接受公众监督；
（七）建立投诉、查询热线和投诉处理机制，及时答复、处理用户反映的问题；
（八）法律、法规规定的其他义务。
分项义务 · 「供水单位应当遵守下列规定：」
-/
def check_0188c5294eeb_55 := review .obligation 8
theorem rule_0188c5294eeb_55 (xs : List Item) :
    check_0188c5294eeb_55 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_0188c5294eeb_55 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_0188c5294eeb_55 (List.replicate 8 .yes) = .clear := by decide
example : check_0188c5294eeb_55 (List.replicate 8 .unknown) = .pending := by decide
example : check_0188c5294eeb_55 (List.replicate 7 .no) = .wrongCount := by decide

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文
第二条　本省行政区域内城乡生活垃圾的源头减量、投放、收集、运输、处置以及相关设施的规划建设等管理活动，适用本条例。
本条例所称生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废弃物以及法律、行政法规规定视为生活垃圾的固体废弃物。
地域和事项 · 「本省行政区域内城乡生活垃圾的源头减量、投放、收集、运输、处置以及相关设施的规划建设等管理活动，适用本条例。」
-/
def domain_d29a035b8004_2 : Domain := ⟨"福建省", "", "城乡生活垃圾的源头减量、投放、收集、运输、处置以及相关设施的规划建设等管理活动", false⟩
def check_d29a035b8004_2 := route domain_d29a035b8004_2
theorem rule_d29a035b8004_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d29a035b8004_2 p c fact other = .included ↔ territory domain_d29a035b8004_2 p c ∧
    fact domain_d29a035b8004_2.subject = .yes ∧ (domain_d29a035b8004_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d29a035b8004_2 p c fact other
example : check_d29a035b8004_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_d29a035b8004_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d29a035b8004_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文
第三十七条　收集、运输单位应当遵守下列规定：
（一）配备符合要求的专用车辆以及人员，车辆应当密闭、整洁、完好，有明显的标识；
（二）按时分类收集生活垃圾并分类运输至规定的转运站或者处置场所，不得混装混运，不得将危险废物、医疗废物、工业废物、建筑垃圾等混入生活垃圾；
（三）运输过程中不得随意倾倒、丢弃、遗撒、滴漏；
（四）保持生活垃圾收集设施和周边环境干净整洁；
（五）建立管理台账，记录生活垃圾来源、种类、数量、去向等，并定期向所在地的县（市、区）人民政府城乡生活垃圾监督管理部门备案；
（六）制定生活垃圾分类收集、运输应急方案，报所在地的县（市、区）人民政府城乡生活垃圾监督管理部门备案。
分项义务 · 「收集、运输单位应当遵守下列规定：」
-/
def check_d29a035b8004_37 := review .obligation 6
theorem rule_d29a035b8004_37 (xs : List Item) :
    check_d29a035b8004_37 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_d29a035b8004_37 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_d29a035b8004_37 (List.replicate 6 .yes) = .clear := by decide
example : check_d29a035b8004_37 (List.replicate 6 .unknown) = .pending := by decide
example : check_d29a035b8004_37 (List.replicate 5 .no) = .wrongCount := by decide

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文
第四十条　处置单位应当遵守下列规定：
（一）按照规定的分类标准接收生活垃圾；
（二）严格按照各项工程技术规范、操作规程和污染控制标准处置生活垃圾，及时处理处置过程中产生的废水、废气、废渣等；
（三）建立处理台账，记录每日生活垃圾的运输单位、种类、数量，并定期向所在地的县（市、区）人民政府城乡生活垃圾监督管理部门报送数据；
（四）建立健全环境信息公开制度，定期公开生活垃圾处置设施主要污染物排放数据、环境检测等信息；
（五）制定应对设施故障、事故等突发事件的应急方案，报所在地的县（市、区）人民政府城乡生活垃圾监督管理部门备案；
（六）国家和本省有关生活垃圾处置的其他规定。
分项义务 · 「处置单位应当遵守下列规定：」
-/
def check_d29a035b8004_40 := review .obligation 6
theorem rule_d29a035b8004_40 (xs : List Item) :
    check_d29a035b8004_40 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_d29a035b8004_40 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_d29a035b8004_40 (List.replicate 6 .yes) = .clear := by decide
example : check_d29a035b8004_40 (List.replicate 6 .unknown) = .pending := by decide
example : check_d29a035b8004_40 (List.replicate 5 .no) = .wrongCount := by decide

/- 《福建省城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046c39b0b7887
原文
第十条　建设施工单位在施工现场作业应当遵守下列规定：
（一）在批准用地范围内作业；
（二）按规定设置临时围墙，临街建筑工程应封闭施工；
（三）破路施工应围遮，设置安全标志，并按规定时间和标准修复；
（四）建筑垃圾和工程渣土必须按照市容环境卫生行政主管部门指定的地点卸放，建筑废水须经处理后排放；
（五）工程竣工时必须拆除临时设施、清除物料并平整场地。
分项义务 · 「建设施工单位在施工现场作业应当遵守下列规定：」
-/
def check_a67a2579b4a4_10 := review .obligation 5
theorem rule_a67a2579b4a4_10 (xs : List Item) :
    check_a67a2579b4a4_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_a67a2579b4a4_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_a67a2579b4a4_10 (List.replicate 5 .yes) = .clear := by decide
example : check_a67a2579b4a4_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_a67a2579b4a4_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《福建省城市建设监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800aaba420c
原文
第三条　本条例适用于本省行政区域内按行政建制设立的市、镇。
地域和事项 · 「本条例适用于本省行政区域内按行政建制设立的市、镇。」
-/
def domain_f3cf5c86687a_3 : Domain := ⟨"福建省", "", "按行政建制设立的市、镇", false⟩
def check_f3cf5c86687a_3 := route domain_f3cf5c86687a_3
theorem rule_f3cf5c86687a_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f3cf5c86687a_3 p c fact other = .included ↔ territory domain_f3cf5c86687a_3 p c ∧
    fact domain_f3cf5c86687a_3.subject = .yes ∧ (domain_f3cf5c86687a_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_f3cf5c86687a_3 p c fact other
example : check_f3cf5c86687a_3 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_f3cf5c86687a_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f3cf5c86687a_3 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省城市房屋产权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe11c03f2b
原文
第八条　有下列情形之一的，当事人双方或者多方应当共同申请房屋产权登记：
(一)买卖；
(二)交换；
(三)赠与(不含遗赠)；
(四)抵押、典当；
(五)分割、合并；
(六)法律、法规规定的其他情形。
前款所列情形，当事人一方申请，其他方无正当理由不申请的，登记部门可以受理一方当事人的申请，经审核符合登记条件的，可直接为其登记。
商品房产权登记申请可以由房地产开发企业代办。
列举情形之一 · 「有下列情形之一的，当事人双方或者多方应当共同申请房屋产权登记：」
-/
def check_ce545c71258e_8 := review .alternative 6
theorem rule_ce545c71258e_8 (xs : List Item) :
    check_ce545c71258e_8 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_ce545c71258e_8 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_ce545c71258e_8 (List.replicate 6 .no) = .clear := by decide
example : check_ce545c71258e_8 (List.replicate 6 .unknown) = .pending := by decide
example : check_ce545c71258e_8 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《福建省城市房屋产权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe11c03f2b
原文
第九条　有下列情形之一的，房屋产权由登记部门直接代为登记：
(一)由登记部门依法代管的房屋；
(二)经人民法院判决为无主、没收的房屋；
(三)法律、法规规定的其他情形。
依前款规定代为登记的房屋产权不发给房屋产权证书。
列举情形之一 · 「有下列情形之一的，房屋产权由登记部门直接代为登记：」
-/
def check_ce545c71258e_9 := review .alternative 3
theorem rule_ce545c71258e_9 (xs : List Item) :
    check_ce545c71258e_9 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_ce545c71258e_9 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_ce545c71258e_9 (List.replicate 3 .no) = .clear := by decide
example : check_ce545c71258e_9 (List.replicate 3 .unknown) = .pending := by decide
example : check_ce545c71258e_9 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《福建省城市房屋产权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe11c03f2b
原文
第二十八条　抵押城市房屋的，应当向房屋所在地登记部门办理抵押登记。
申请房屋抵押登记，应当提交下列文件：
(一)土地权属证明；
(二)房屋产权证书；
(三)抵押合同、协议；
(四)法律、法规规定的其他有关文件。
分项义务 · 「申请房屋抵押登记，应当提交下列文件：」
-/
def check_ce545c71258e_28 := review .obligation 4
theorem rule_ce545c71258e_28 (xs : List Item) :
    check_ce545c71258e_28 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_ce545c71258e_28 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_ce545c71258e_28 (List.replicate 4 .yes) = .clear := by decide
example : check_ce545c71258e_28 (List.replicate 4 .unknown) = .pending := by decide
example : check_ce545c71258e_28 (List.replicate 3 .no) = .wrongCount := by decide

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文
第二条　本条例适用于本省行政区域内的城镇各类企业及其职工（以下简称企业和职工）和城镇个体劳动者。
地域和事项 · 「本条例适用于本省行政区域内的城镇各类企业及其职工（以下简称企业和职工）和城镇个体劳动者。」
-/
def domain_ba140424a521_2 : Domain := ⟨"福建省", "", "的城镇各类企业及其职工（以下简称企业和职工）和城镇个体劳动者", false⟩
def check_ba140424a521_2 := route domain_ba140424a521_2
theorem rule_ba140424a521_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ba140424a521_2 p c fact other = .included ↔ territory domain_ba140424a521_2 p c ∧
    fact domain_ba140424a521_2.subject = .yes ∧ (domain_ba140424a521_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ba140424a521_2 p c fact other
example : check_ba140424a521_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_ba140424a521_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ba140424a521_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9f7d017f0a7b
原文
第三条　本条例适用于本省行政区域内基本农田保护区的划定、保护和监督管理。
地域和事项 · 「本条例适用于本省行政区域内基本农田保护区的划定、保护和监督管理。」
-/
def domain_bd5961d96c6d_3 : Domain := ⟨"福建省", "", "基本农田保护区的划定、保护和监督管理", false⟩
def check_bd5961d96c6d_3 := route domain_bd5961d96c6d_3
theorem rule_bd5961d96c6d_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bd5961d96c6d_3 p c fact other = .included ↔ territory domain_bd5961d96c6d_3 p c ∧
    fact domain_bd5961d96c6d_3.subject = .yes ∧ (domain_bd5961d96c6d_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_bd5961d96c6d_3 p c fact other
example : check_bd5961d96c6d_3 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_bd5961d96c6d_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bd5961d96c6d_3 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文
第四条　多元化解纠纷应当遵循下列原则：
（一）尊重当事人意愿；
（二）遵守法律法规，尊重公序良俗，坚持公平公正；
（三）高效快捷，便民利民；
（四）和解、调解优先；
（五）预防与化解相结合。
分项义务 · 「多元化解纠纷应当遵循下列原则：」
-/
def check_9f21feb486e4_4 := review .obligation 5
theorem rule_9f21feb486e4_4 (xs : List Item) :
    check_9f21feb486e4_4 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_9f21feb486e4_4 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_9f21feb486e4_4 (List.replicate 5 .yes) = .clear := by decide
example : check_9f21feb486e4_4 (List.replicate 5 .unknown) = .pending := by decide
example : check_9f21feb486e4_4 (List.replicate 4 .no) = .wrongCount := by decide

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文
第二条　本条例适用于本省行政区域内的大气污染防治及其监督管理。
地域和事项 · 「本条例适用于本省行政区域内的大气污染防治及其监督管理。」
-/
def domain_451fcd34a361_2 : Domain := ⟨"福建省", "", "的大气污染防治及其监督管理", false⟩
def check_451fcd34a361_2 := route domain_451fcd34a361_2
theorem rule_451fcd34a361_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_451fcd34a361_2 p c fact other = .included ↔ territory domain_451fcd34a361_2 p c ∧
    fact domain_451fcd34a361_2.subject = .yes ∧ (domain_451fcd34a361_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_451fcd34a361_2 p c fact other
example : check_451fcd34a361_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_451fcd34a361_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_451fcd34a361_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文
第五十八条　机动车排放检验机构应当遵守下列规定：
（一）依法通过检验检测机构资质认定，使用经依法检定合格的机动车排放检验设备、按照规定的检测方法、技术规范和排放标准进行检验；
（二）不得伪造排放检验结果或者通过安装作弊软件、更换车辆上线检测等弄虚作假的方式出具虚假排放检验报告；
（三）不得以任何形式经营或者参与经营机动车排放维修等可能影响公正性的业务；
（四）法律、法规规定应当遵守的其他规定。
生态环境主管部门、地方认证监督管理部门应当对机动车排放检验机构的排放检验情况进行监督检查。
分项义务 · 「机动车排放检验机构应当遵守下列规定：」
-/
def check_451fcd34a361_58 := review .obligation 4
theorem rule_451fcd34a361_58 (xs : List Item) :
    check_451fcd34a361_58 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_451fcd34a361_58 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_451fcd34a361_58 (List.replicate 4 .yes) = .clear := by decide
example : check_451fcd34a361_58 (List.replicate 4 .unknown) = .pending := by decide
example : check_451fcd34a361_58 (List.replicate 3 .no) = .wrongCount := by decide

/- 《福建省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f87152390c
原文
第二条　本省行政区域内奖励和保护见义勇为人员，适用本条例。
地域和事项 · 「本省行政区域内奖励和保护见义勇为人员，适用本条例。」
-/
def domain_0f8ef197873c_2 : Domain := ⟨"福建省", "", "奖励和保护见义勇为人员", false⟩
def check_0f8ef197873c_2 := route domain_0f8ef197873c_2
theorem rule_0f8ef197873c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0f8ef197873c_2 p c fact other = .included ↔ territory domain_0f8ef197873c_2 p c ∧
    fact domain_0f8ef197873c_2.subject = .yes ∧ (domain_0f8ef197873c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0f8ef197873c_2 p c fact other
example : check_0f8ef197873c_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_0f8ef197873c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0f8ef197873c_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718711c594629a
原文
第二条　本省行政区域内的国家机关、企业、事业单位、社会团体、个体经济组织以及其他社会组织等用人单位及其女职工，适用本条例。
法律、法规另有规定的，从其规定。
地域及另有规定 · 「本省行政区域内的国家机关、企业、事业单位、社会团体、个体经济组织以及其他社会组织等用人单位及其女职工，适用本条例。法律、法规另有规定的，从其规定。」
-/
def domain_6c1afcf18f76_2 : Domain := ⟨"福建省", "", "的国家机关、企业、事业单位、社会团体、个体经济组织以及其他社会组织等用人单位及其女职工", true⟩
def check_6c1afcf18f76_2 := route domain_6c1afcf18f76_2
theorem rule_6c1afcf18f76_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6c1afcf18f76_2 p c fact other = .included ↔ territory domain_6c1afcf18f76_2 p c ∧
    fact domain_6c1afcf18f76_2.subject = .yes ∧ (domain_6c1afcf18f76_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6c1afcf18f76_2 p c fact other
example : check_6c1afcf18f76_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_6c1afcf18f76_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6c1afcf18f76_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide
example : check_6c1afcf18f76_2 "福建省" "" (fun _ => .yes) .yes = .refer := by decide
example : check_6c1afcf18f76_2 "福建省" "" (fun _ => .yes) .unknown = .unconfirmed := by decide

/- 《福建省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f08997f453e1b
原文
第六条　县级以上地方人民政府负责妇女儿童工作的机构履行下列职责：
（一）组织宣传男女平等基本国策以及保障妇女权益的法律、法规、规章和其他规范性文件，检查督促有关法律、法规、规章和其他规范性文件的贯彻实施；
（二）参与涉及妇女权益保障的地方性法规、政府规章和其他规范性文件的制定或者修改；
（三）组织、协调、指导有关部门做好妇女权益保障工作，督促有关部门依法查处侵害妇女权益的行为；
（四）其他有关职责。
县级以上地方人民政府有关部门应当在各自职责范围内，做好妇女权益保障工作。
村（居）民委员会应当协助乡（镇）人民政府、街道办事处做好妇女权益保障工作。
分项义务 · 「县级以上地方人民政府负责妇女儿童工作的机构履行下列职责：」
-/
def check_6b6067f62677_6 := review .obligation 4
theorem rule_6b6067f62677_6 (xs : List Item) :
    check_6b6067f62677_6 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_6b6067f62677_6 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_6b6067f62677_6 (List.replicate 4 .yes) = .clear := by decide
example : check_6b6067f62677_6 (List.replicate 4 .unknown) = .pending := by decide
example : check_6b6067f62677_6 (List.replicate 3 .no) = .wrongCount := by decide

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文
第四十一条　中小学校发现学生有下列情形之一，应当予以制止，确有必要的，可以依照法律、法规和有关规定实施教育惩戒：
（一）扰乱课堂秩序、学校教育教学秩序的；
（二）吸烟、饮酒、文身或者言行违反学生守则的；
（三）实施有害自己或者他人身心健康的危险行为的；
（四）打骂同学、老师，欺凌同学或者侵害他人合法权益的；
（五）其他违反校规校纪的行为。
学校和学校主管部门应当支持、监督教师正当履行职责。教师因实施教育惩戒与学生及其监护人发生纠纷，学校应当及时处理，教师无过错的，不得给予处分或者其他不利处理。
列举情形之一 · 「中小学校发现学生有下列情形之一，应当予以制止，确有必要的，可以依照法律、法规和有关规定实施教育惩戒：」
-/
def check_b5496b09eb24_41 := review .alternative 5
theorem rule_b5496b09eb24_41 (xs : List Item) :
    check_b5496b09eb24_41 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_b5496b09eb24_41 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_b5496b09eb24_41 (List.replicate 5 .no) = .clear := by decide
example : check_b5496b09eb24_41 (List.replicate 5 .unknown) = .pending := by decide
example : check_b5496b09eb24_41 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文
第三十八条　人员密集场所的经营或者管理单位，应当遵守下列规定：
（一）不得擅自改变建筑物主体和承重结构；
（二）设置符合紧急疏散和应急救援需要且标志明显的安全出口、疏散通道，确保畅通并进行安全提示；
（三）配备符合国家标准或者行业标准的消防、通讯、广播、照明等应急设施和器材，并保持完好有效；
（四）禁止在门窗上设置影响逃生和救援的障碍物；
（五）禁止违法、违规存放易燃易爆物品、危险化学品、放射性物品等危险物品；
（六）制定应急救援预案，配备应急救援人员；
（七）根据设施的承载负荷或者核定的人数控制人员进入，必要时引导人员疏散；
（八）法律、法规有关安全保障的其他规定。
分项义务 · 「人员密集场所的经营或者管理单位，应当遵守下列规定：」
-/
def check_9fd29a9da5cc_38 := review .obligation 8
theorem rule_9fd29a9da5cc_38 (xs : List Item) :
    check_9fd29a9da5cc_38 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_9fd29a9da5cc_38 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_9fd29a9da5cc_38 (List.replicate 8 .yes) = .clear := by decide
example : check_9fd29a9da5cc_38 (List.replicate 8 .unknown) = .pending := by decide
example : check_9fd29a9da5cc_38 (List.replicate 7 .no) = .wrongCount := by decide

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文
第四十条　生产经营单位从业人员应当履行下列义务：
（一）严格落实岗位安全责任，遵守本单位的安全生产规章制度和操作规程，服从管理，正确佩戴和使用劳动防护用品；
（二）接受安全生产教育和培训；
（三）及时报告生产安全事故隐患和其他不安全因素；
（四）配合生产安全事故调查，如实提供有关情况；
（五）法律、法规规定的其他义务。
分项义务 · 「生产经营单位从业人员应当履行下列义务：」
-/
def check_9fd29a9da5cc_40 := review .obligation 5
theorem rule_9fd29a9da5cc_40 (xs : List Item) :
    check_9fd29a9da5cc_40 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_9fd29a9da5cc_40 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_9fd29a9da5cc_40 (List.replicate 5 .yes) = .clear := by decide
example : check_9fd29a9da5cc_40 (List.replicate 5 .unknown) = .pending := by decide
example : check_9fd29a9da5cc_40 (List.replicate 4 .no) = .wrongCount := by decide

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文
第五十六条　地方各级人民政府应当建立应急救援体系，组织制定本行政区域生产安全事故应急救援预案，预案应当包括下列内容：
（一）应急救援的指挥和协调机构、有关部门或者机构及相关人员在应急救援中的职责和分工；
（二）应急救援队伍及其人员、装备、经费保障；
（三）应急救援预案启动程序、应急救援预案的演练；
（四）事故报告、紧急处置、人员疏散、工程抢险、医疗急救、通信与信息保障、信息发布等应急救援保障措施方案；
（五）其他有关事项。
县级以上地方人民政府应急管理部门负责本行政区域内应急预案的综合协调管理。
分项义务 · 「地方各级人民政府应当建立应急救援体系，组织制定本行政区域生产安全事故应急救援预案，预案应当包括下列内容：」
-/
def check_9fd29a9da5cc_56 := review .obligation 5
theorem rule_9fd29a9da5cc_56 (xs : List Item) :
    check_9fd29a9da5cc_56 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_9fd29a9da5cc_56 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_9fd29a9da5cc_56 (List.replicate 5 .yes) = .clear := by decide
example : check_9fd29a9da5cc_56 (List.replicate 5 .unknown) = .pending := by decide
example : check_9fd29a9da5cc_56 (List.replicate 4 .no) = .wrongCount := by decide

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文
第二条　本省行政区域内的宗教事务及其相关管理活动，适用本条例。
地域和事项 · 「本省行政区域内的宗教事务及其相关管理活动，适用本条例。」
-/
def domain_ac423f2b220e_2 : Domain := ⟨"福建省", "", "的宗教事务及其相关管理活动", false⟩
def check_ac423f2b220e_2 := route domain_ac423f2b220e_2
theorem rule_ac423f2b220e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ac423f2b220e_2 p c fact other = .included ↔ territory domain_ac423f2b220e_2 p c ∧
    fact domain_ac423f2b220e_2.subject = .yes ∧ (domain_ac423f2b220e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ac423f2b220e_2 p c fact other
example : check_ac423f2b220e_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_ac423f2b220e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ac423f2b220e_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文
第二十五条　宗教活动场所管理组织应当履行下列职责：
（一）宣传宪法、法律、法规和宗教政策，开展社会主义核心价值观宣传教育，继承和弘扬中华优秀传统文化，团结教育引导信教公民爱国爱教、正信正行；
（二）建立健全并落实人员、财务、资产、会计、治安、消防、文物保护、卫生防疫、食品安全、环境保护等管理制度；
（三）安排本场所的教务活动和日常事务，维护本场所的合法权益和正常秩序；
（四）管理和培训宗教教职人员和其他人员；
（五）管理本场所资产，定期公布收支情况；
（六）负责本场所的建设和绿化，以及建筑、设施、文物、古树名木的修缮或者保护；
（七）依法管理本场所的其他事务。
分项义务 · 「宗教活动场所管理组织应当履行下列职责：」
-/
def check_ac423f2b220e_25 := review .obligation 7
theorem rule_ac423f2b220e_25 (xs : List Item) :
    check_ac423f2b220e_25 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_ac423f2b220e_25 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_ac423f2b220e_25 (List.replicate 7 .yes) = .clear := by decide
example : check_ac423f2b220e_25 (List.replicate 7 .unknown) = .pending := by decide
example : check_ac423f2b220e_25 (List.replicate 6 .no) = .wrongCount := by decide

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文
第三十七条　宗教教职人员有下列情形之一的，宗教团体应当到原备案部门办理注销备案手续，收回其宗教教职人员证书，并予以公布：
（一）被宗教团体解除宗教教职人员身份；
（二）因违反法律、法规、规章情节严重，被宗教事务部门建议解除宗教教职人员身份；
（三）放弃或者因其他原因丧失宗教教职人员资格。
未取得或者已丧失宗教教职人员资格的，不得以宗教教职人员的身份从事活动。
列举情形之一 · 「宗教教职人员有下列情形之一的，宗教团体应当到原备案部门办理注销备案手续，收回其宗教教职人员证书，并予以公布：」
-/
def check_ac423f2b220e_37 := review .alternative 3
theorem rule_ac423f2b220e_37 (xs : List Item) :
    check_ac423f2b220e_37 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_ac423f2b220e_37 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_ac423f2b220e_37 (List.replicate 3 .no) = .clear := by decide
example : check_ac423f2b220e_37 (List.replicate 3 .unknown) = .pending := by decide
example : check_ac423f2b220e_37 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《福建省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed53847e60d19
原文
第六条　代表应当履行下列义务：
（一）模范地遵守宪法和法律、法规，保守国家秘密，在自己参加的生产、工作和社会活动中，协助宪法和法律、法规的实施；
（二）按时出席本级人民代表大会会议，认真审议各项议案、报告和其他议题，发表意见，参加选举和表决，遵守会议纪律，做好会议期间的各项工作；
（三）带头宣传贯彻本级人民代表大会会议精神；
（四）积极参加统一组织的视察、专题调研、执法检查等履职活动；
（五）加强履职学习和调查研究，不断提高履职能力；
（六）与原选区选民或者原选举单位和人民群众保持密切联系，听取和反映他们的意见和要求，努力为人民服务；
（七）带头践行社会主义核心价值观，铸牢中华民族共同体意识，自觉遵守社会公德，廉洁自律，公道正派，勤勉尽责；
（八）法律、法规规定的其他义务。
分项义务 · 「代表应当履行下列义务：」
-/
def check_79188b42c64e_6 := review .obligation 8
theorem rule_79188b42c64e_6 (xs : List Item) :
    check_79188b42c64e_6 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_79188b42c64e_6 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_79188b42c64e_6 (List.replicate 8 .yes) = .clear := by decide
example : check_79188b42c64e_6 (List.replicate 8 .unknown) = .pending := by decide
example : check_79188b42c64e_6 (List.replicate 7 .no) = .wrongCount := by decide

/- 《福建省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed53847e60d19
原文
第四十七条　代表有下列情形之一的，其代表资格终止：
（一）地方各级人民代表大会代表迁出或者调离本行政区域的；
（二）辞职或者责令辞职被接受的；
（三）未经批准两次不出席本级人民代表大会会议的；
（四）被罢免的；
（五）丧失中华人民共和国国籍的；
（六）依照法律被剥夺政治权利的；
（七）丧失行为能力的。
代表去世的，其代表资格自然终止。
列举情形之一 · 「代表有下列情形之一的，其代表资格终止：」
-/
def check_79188b42c64e_47 := review .alternative 7
theorem rule_79188b42c64e_47 (xs : List Item) :
    check_79188b42c64e_47 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_79188b42c64e_47 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_79188b42c64e_47 (List.replicate 7 .no) = .clear := by decide
example : check_79188b42c64e_47 (List.replicate 7 .unknown) = .pending := by decide
example : check_79188b42c64e_47 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文
第二条　本省行政区域内开展反恐怖主义工作，适用本办法。
地域和事项 · 「本省行政区域内开展反恐怖主义工作，适用本办法。」
-/
def domain_9a3a72d2880f_2 : Domain := ⟨"福建省", "", "开展反恐怖主义工作", false⟩
def check_9a3a72d2880f_2 := route domain_9a3a72d2880f_2
theorem rule_9a3a72d2880f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9a3a72d2880f_2 p c fact other = .included ↔ territory domain_9a3a72d2880f_2 p c ∧
    fact domain_9a3a72d2880f_2.subject = .yes ∧ (domain_9a3a72d2880f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9a3a72d2880f_2 p c fact other
example : check_9a3a72d2880f_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_9a3a72d2880f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9a3a72d2880f_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d31d3860
原文
第二十五条　省、设区的市以及台湾同胞投资相对集中的县（市、区）人民政府可以设立台商投诉、求助协调机构。台商投诉、求助协调机构履行下列职责：
（一）对投诉事项进行调查，提出处理建议；
（二）组织、协调、督促有关部门处理投诉事项；
（三）对求助事项提供帮助。
分项义务 · 「台商投诉、求助协调机构履行下列职责：」
-/
def check_c72ec35c080a_25 := review .obligation 3
theorem rule_c72ec35c080a_25 (xs : List Item) :
    check_c72ec35c080a_25 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_c72ec35c080a_25 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_c72ec35c080a_25 (List.replicate 3 .yes) = .clear := by decide
example : check_c72ec35c080a_25 (List.replicate 3 .unknown) = .pending := by decide
example : check_c72ec35c080a_25 (List.replicate 2 .no) = .wrongCount := by decide

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文
第三十一条　国有建设用地使用权出让前，城市、县人民政府城乡规划主管部门应当依据控制性详细规划、规划管理技术规定，出具拟出让地块的规划条件，并附建设用地规划红线图，作为国有建设用地使用权出让合同的组成部分。需要建设单位编制修建性详细规划的，应当在规划条件中予以明确。
建设用地规划条件应当包括下列内容：
(一)建设用地的位置、范围、性质、面积以及建筑面积、建筑密度、容积率、绿地率、建筑界线、建筑退让、建筑高度控制、停车场(库)设置、停车泊位、主要出入口、地下空间开发利用；
(二)必须配置的公共设施和市政基础设施以及物业服务用房；
(三)有关法律、法规、规章规定的其他事项以及有关规范、标准规定的强制性内容和要求。
分项义务 · 「建设用地规划条件应当包括下列内容：」
-/
def check_8bb9819fece5_31 := review .obligation 3
theorem rule_8bb9819fece5_31 (xs : List Item) :
    check_8bb9819fece5_31 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_8bb9819fece5_31 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_8bb9819fece5_31 (List.replicate 3 .yes) = .clear := by decide
example : check_8bb9819fece5_31 (List.replicate 3 .unknown) = .pending := by decide
example : check_8bb9819fece5_31 (List.replicate 2 .no) = .wrongCount := by decide

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文
第六十七条　未取得建设工程规划许可证进行建设或者未按照建设工程规划许可证的规定进行建设的，由城市、县人民政府城乡规划主管部门责令停止建设；尚可采取改正措施消除对规划实施影响的，限期改正，处建设工程造价百分之五以上百分之十以下的罚款；无法采取改正措施消除影响的，限期拆除，不能拆除的，没收实物或者违法收入，可以并处建设工程造价百分之十以下的罚款；造成他人损失的，应当赔偿损失。
有下列情形之一，认定为无法采取改正措施消除对规划实施影响的违法建设：
(一)违反本办法第二十四条规定进行建设的；
(二)擅自占用地下工程或者压占城市管线、永久性测量标志进行建设的；
(三)影响国家和省重点工程项目建设的；
(四)对文物保护、风景名胜区保护造成严重影响的；
(五)其他无法采取改正措施消除对规划实施影响的。
可以采取改正措施消除对规划实施的影响的违法建设，是指前款规定情形以外，经改建或者采取其他改正措施可以达到城乡规划要求的违法建设。
列举情形之一 · 「有下列情形之一，认定为无法采取改正措施消除对规划实施影响的违法建设：」
-/
def check_8bb9819fece5_67 := review .alternative 5
theorem rule_8bb9819fece5_67 (xs : List Item) :
    check_8bb9819fece5_67 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_8bb9819fece5_67 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_8bb9819fece5_67 (List.replicate 5 .no) = .clear := by decide
example : check_8bb9819fece5_67 (List.replicate 5 .unknown) = .pending := by decide
example : check_8bb9819fece5_67 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文
第四十六条　消费者权益保护委员会依法履行下列职责：
（一）开展保护消费者合法权益的法律、法规和消费知识的宣传；
（二）对商品和服务的质量、价格、售后服务和消费者的意见进行调查、比较、分析并公布结果，为消费者提供消费信息和咨询服务；
（三）参与有关行政管理部门组织的涉及保护消费者权益的监督检查活动；
（四）根据消费者投诉情况，不定期发布消费警示；
（五）通过新闻媒体对损害消费者合法权益的行为进行披露；
（六）对国家机关及其工作人员不依法处理侵害消费者合法权益的行为进行查询，必要时可以要求有关部门组织听证；
（七）受理消费者的投诉，对投诉事项进行调查、调解；
（八）支持消费者对损害消费者权益的行为提起诉讼；
（九）就保护消费者合法权益的问题，协助相关行业组织制定行业规范；
（十）法律、法规规定的其他职能。
保护消费者权益涉及二个部门以上的，消费者权益保护委员会应当提请相关部门在各自职责范围内依法处理。
分项义务 · 「消费者权益保护委员会依法履行下列职责：」
-/
def check_daa5c4dc28a9_46 := review .obligation 10
theorem rule_daa5c4dc28a9_46 (xs : List Item) :
    check_daa5c4dc28a9_46 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_daa5c4dc28a9_46 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_daa5c4dc28a9_46 (List.replicate 10 .yes) = .clear := by decide
example : check_daa5c4dc28a9_46 (List.replicate 10 .unknown) = .pending := by decide
example : check_daa5c4dc28a9_46 (List.replicate 9 .no) = .wrongCount := by decide

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文
第五十九条　经营者提供商品有下列情形之一的，应当按照消费者的要求予以更换或者退货：
（一）合同约定或者经营者承诺更换、退货的；
（二）经检测或者依法鉴定为不合格商品的；
（三）国家未做规定，经营者未明示不实行售后服务的商品发生质量问题，经营者拒绝修理或者半年之内经两次修理仍不能正常使用的；
（四）商品在国家规定、合同约定或者经营者承诺的保修期内发生质量问题，经营者拒绝修理或者不具备修理能力又不委托他人修理的。
消费者为修理、更换、退货而支付的运输费、交通费、误工费等合理费用，由经营者承担。
列举情形之一 · 「经营者提供商品有下列情形之一的，应当按照消费者的要求予以更换或者退货：」
-/
def check_daa5c4dc28a9_59 := review .alternative 4
theorem rule_daa5c4dc28a9_59 (xs : List Item) :
    check_daa5c4dc28a9_59 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_daa5c4dc28a9_59 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_daa5c4dc28a9_59 (List.replicate 4 .no) = .clear := by decide
example : check_daa5c4dc28a9_59 (List.replicate 4 .unknown) = .pending := by decide
example : check_daa5c4dc28a9_59 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文
第二十五条　从事捕捞作业及其辅助活动的船舶应当具备下列条件：
（一） 核定渔业船名；
（二） 登记船籍港；
（三） 取得相应渔业船舶证书；
（四）法律、法规规定的其他条件。
从事其他渔业生产活动的船舶，按照国家和本省的有关规定执行。
分项义务 · 「从事捕捞作业及其辅助活动的船舶应当具备下列条件：」
-/
def check_8324ad2d5752_25 := review .obligation 4
theorem rule_8324ad2d5752_25 (xs : List Item) :
    check_8324ad2d5752_25 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_8324ad2d5752_25 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_8324ad2d5752_25 (List.replicate 4 .yes) = .clear := by decide
example : check_8324ad2d5752_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_8324ad2d5752_25 (List.replicate 3 .no) = .wrongCount := by decide

/- 《福建省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef05a52ed8
原文
第十三条　有下列情形之一的，主管机关可以变更集会、游行、示威的时间、地点、路线：
（一）交通高峰期内的；
（二）重大节日或国事活动期间的；
（三）在大型群众性政治、经济、文化活动期间，举行集会、游行、示威将影响其正常进行的；
（四）其他将对交通秩序和社会秩序造成严重影响的。
主管机关在决定许可后，变更集会、游行、示威的时间、地点、路线的，应及时通知集会、游行、示威的负责人。
列举情形之一 · 「有下列情形之一的，主管机关可以变更集会、游行、示威的时间、地点、路线：」
-/
def check_1f0192212018_13 := review .alternative 4
theorem rule_1f0192212018_13 (xs : List Item) :
    check_1f0192212018_13 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_1f0192212018_13 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_1f0192212018_13 (List.replicate 4 .no) = .clear := by decide
example : check_1f0192212018_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_1f0192212018_13 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《福建省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef05a52ed8
原文
第十九条　游行、示威队伍行进中遇有下列情形之一的，人民警察现场负责人可以临时改变队伍的行进路线：
（一）行进路线上发生重大交通事故，一时难以排除的；
（二）本地区发生重大自然灾害或者意外事件，影响游行、示威正常进行的；
（三）有关法律、法规规定的其他情况。
临时改变行进路线时，人民警察现场负责人应当及时通知游行、示威的负责人。
列举情形之一 · 「游行、示威队伍行进中遇有下列情形之一的，人民警察现场负责人可以临时改变队伍的行进路线：」
-/
def check_1f0192212018_19 := review .alternative 3
theorem rule_1f0192212018_19 (xs : List Item) :
    check_1f0192212018_19 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_1f0192212018_19 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_1f0192212018_19 (List.replicate 3 .no) = .clear := by decide
example : check_1f0192212018_19 (List.replicate 3 .unknown) = .pending := by decide
example : check_1f0192212018_19 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《福建省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249905357086
原文
第二条　本省行政区域内家庭教育的实施、指导、服务等活动，适用本条例。
本条例所称家庭教育，是指父母或者其他监护人对未成年人的正面教育引导和积极影响。
地域和事项 · 「本省行政区域内家庭教育的实施、指导、服务等活动，适用本条例。」
-/
def domain_a6192947366f_2 : Domain := ⟨"福建省", "", "家庭教育的实施、指导、服务等活动", false⟩
def check_a6192947366f_2 := route domain_a6192947366f_2
theorem rule_a6192947366f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a6192947366f_2 p c fact other = .included ↔ territory domain_a6192947366f_2 p c ∧
    fact domain_a6192947366f_2.subject = .yes ∧ (domain_a6192947366f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a6192947366f_2 p c fact other
example : check_a6192947366f_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_a6192947366f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a6192947366f_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249905357086
原文
第十三条　父母或者其他监护人应当与未成年人共同生活，履行家庭教育责任。
父母或者其他监护人因外出务工或者其他正当原因不能与未成年人共同生活的，应当履行下列义务：
（一）将监护职责委托给有监护能力的其他成年人，委托时应当听取未成年人的意见并做好心理疏导；
（二）及时将监护职责委托情况、外出地点和联系方式等信息告知未成年人所在地的居民委员会、村民委员会和就读学校；
（三）与未成年人所在地的居民委员会、村民委员会、就读学校、受托人保持经常联系交流，了解掌握未成年人的生活、学习和身心健康状况；
（四）与未成年人保持日常沟通联系，至少每周一次，并定期与未成年人团聚；
（五）法律、法规规定的其他义务。
分项义务 · 「父母或者其他监护人因外出务工或者其他正当原因不能与未成年人共同生活的，应当履行下列义务：」
-/
def check_a6192947366f_13 := review .obligation 5
theorem rule_a6192947366f_13 (xs : List Item) :
    check_a6192947366f_13 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_a6192947366f_13 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_a6192947366f_13 (List.replicate 5 .yes) = .clear := by decide
example : check_a6192947366f_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_a6192947366f_13 (List.replicate 4 .no) = .wrongCount := by decide

/- 《福建省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed530ca793849
原文
第八条　区（市、县）、街道成立居民委员会选举指导组。区（市、县）指导组由同级党委、人大常委会、政府及有关部门人员组成。街道指导组由党工委、人大工委、街道办事处及有关部门人员组成，受区（市、县）指导组领导。
区（市、县）、街道指导组履行下列职责：
（一）宣传和执行《中华人民共和国城市居民委员会组织法》及有关法律、法规和政策；
（二）部署、指导和监督居民委员会选举工作，协助居民选举委员会依法对居民委员会成员候选人资格和所得票数符合当选要求者的资格进行审查确认；
（三）组织培训选举工作人员；
（四）统筹协调处理选举工作中的有关申诉；
（五）制定选举工作指导方案，指导和督促居民选举委员会确定、公布居民委员会选举方式、选举日等事项；
（六）总结交流换届选举工作经验；
（七）指导建立健全选举工作档案。
分项义务 · 「区（市、县）、街道指导组履行下列职责：」
-/
def check_0e1c11fbaba7_8 := review .obligation 7
theorem rule_0e1c11fbaba7_8 (xs : List Item) :
    check_0e1c11fbaba7_8 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_0e1c11fbaba7_8 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_0e1c11fbaba7_8 (List.replicate 7 .yes) = .clear := by decide
example : check_0e1c11fbaba7_8 (List.replicate 7 .unknown) = .pending := by decide
example : check_0e1c11fbaba7_8 (List.replicate 6 .no) = .wrongCount := by decide

/- 《福建省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed530ca793849
原文
第十条　居民选举委员会履行下列职责：
（一）遵守有关法律、法规和政策，倾听居民意见，解答有关选举咨询；
（二）制定选举工作方案；
（三）研究确定并培训工作人员；
（四）公布选举方式、投票方式和日程安排；
（五）组织选民登记，审查选民资格，公布选民名单，发放参选证；
（六）主持候选人提名工作，审查候选人资格，公布候选人名单，组织候选人与居民见面；
（七）采取全体有选举权的居民或者每户派代表选举方式的，办理委托投票手续，公布委托人和受委托人名单；
（八）制作或者领取选票，制作票箱，布置选举场地；
（九）组织投票，确认选举是否有效，宣布并上报投票结果，公布当选名单；
（十）建立选举工作档案；
（十一）受理申诉，处理选举纠纷；
（十二）主持居民委员会的工作移交；
（十三）办理选举工作中的其他事项。
居民选举委员会的任期，自推选组成之日起，至新一届居民委员会选举产生并与上一届居民委员会完成工作移交后终止。
分项义务 · 「居民选举委员会履行下列职责：」
-/
def check_0e1c11fbaba7_10 := review .obligation 13
theorem rule_0e1c11fbaba7_10 (xs : List Item) :
    check_0e1c11fbaba7_10 xs = .unmet ↔ xs.length = 13 ∧ Item.no ∈ xs :=
  finding_iff .obligation 13 xs
example : check_0e1c11fbaba7_10 (.no :: List.replicate 12 .unknown) = .unmet := by decide
example : check_0e1c11fbaba7_10 (List.replicate 13 .yes) = .clear := by decide
example : check_0e1c11fbaba7_10 (List.replicate 13 .unknown) = .pending := by decide
example : check_0e1c11fbaba7_10 (List.replicate 12 .no) = .wrongCount := by decide

/- 《福建省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed530ca793849
原文
第三十四条　居民委员会成员在任职期间有下列情形之一的，其职务自行终止：
（一）丧失行为能力的；
（二）被判处刑罚的；
（三）被依法宣告失踪、死亡或者自然死亡的；
（四）连续两次被居民会议或者居民代表会议评议不称职的；
（五）无正当理由，连续六个月以上不履行职务的。
居民委员会成员职务终止的，居民委员会应当向全体居民公告；属于前款第三项至第五项情形，经居民会议或者居民代表会议确认后公告。居民委员会不公告的，由街道办事处督促居民委员会公告。
列举情形之一 · 「居民委员会成员在任职期间有下列情形之一的，其职务自行终止：」
-/
def check_0e1c11fbaba7_34 := review .alternative 5
theorem rule_0e1c11fbaba7_34 (xs : List Item) :
    check_0e1c11fbaba7_34 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_0e1c11fbaba7_34 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_0e1c11fbaba7_34 (List.replicate 5 .no) = .clear := by decide
example : check_0e1c11fbaba7_34 (List.replicate 5 .unknown) = .pending := by decide
example : check_0e1c11fbaba7_34 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《福建省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f7ec572f7
原文
第二条　本省行政区域内实施工会劳动法律监督，适用本条例。
本条例所称工会劳动法律监督，是指工会依法对用人单位遵守劳动法律法规、维护职工合法权益情况实施的有组织的群众性监督。
地域和事项 · 「本省行政区域内实施工会劳动法律监督，适用本条例。」
-/
def domain_65c6174df4a3_2 : Domain := ⟨"福建省", "", "实施工会劳动法律监督", false⟩
def check_65c6174df4a3_2 := route domain_65c6174df4a3_2
theorem rule_65c6174df4a3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_65c6174df4a3_2 p c fact other = .included ↔ territory domain_65c6174df4a3_2 p c ∧
    fact domain_65c6174df4a3_2.subject = .yes ∧ (domain_65c6174df4a3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_65c6174df4a3_2 p c fact other
example : check_65c6174df4a3_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_65c6174df4a3_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_65c6174df4a3_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f7ec572f7
原文
第十二条　地方总工会劳动法律监督委员会履行下列职责：
（一）制定工会劳动法律监督工作计划；
（二）培训工会劳动法律监督员；
（三）对本辖区内遵守劳动法律法规情况实施监督，指导行业工会、基层工会的劳动法律监督工作；
（四）根据本条例的规定，向用人单位或者提请本级工会向同级人民政府人力资源和社会保障等有关部门发出相关文书。
分项义务 · 「地方总工会劳动法律监督委员会履行下列职责：」
-/
def check_65c6174df4a3_12 := review .obligation 4
theorem rule_65c6174df4a3_12 (xs : List Item) :
    check_65c6174df4a3_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_65c6174df4a3_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_65c6174df4a3_12 (List.replicate 4 .yes) = .clear := by decide
example : check_65c6174df4a3_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_65c6174df4a3_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《福建省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f7ec572f7
原文
第十三条　行业工会、基层工会劳动法律监督委员会履行下列职责：
（一）受本级工会委派，参与行业或者用人单位安全生产、劳动报酬、工作时间、休息休假、职业病防治、保险福利、职工培训、劳动纪律等规章制度的制定、修改或者重大事项的决定；
（二）对本行业或者用人单位遵守劳动法律法规情况实施监督；
（三）发生劳动纠纷时，组织、参与用人单位和职工的协商解决；
（四）根据本条例的规定，向用人单位发出相关文书。
分项义务 · 「行业工会、基层工会劳动法律监督委员会履行下列职责：」
-/
def check_65c6174df4a3_13 := review .obligation 4
theorem rule_65c6174df4a3_13 (xs : List Item) :
    check_65c6174df4a3_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_65c6174df4a3_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_65c6174df4a3_13 (List.replicate 4 .yes) = .clear := by decide
example : check_65c6174df4a3_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_65c6174df4a3_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《福建省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f7ec572f7
原文
第十五条　工会劳动法律监督员应当具备下列条件：
（一）熟悉劳动法律法规规章和政策；
（二）具有履行职责所需的能力；
（三）热爱本职工作，责任心强；
（四）热心维护职工合法权益；
（五）奉公守法、清正廉洁。
工会劳动法律监督员应当经过县级以上地方总工会培训、考核，并取得《工会劳动法律监督员证》。
分项义务 · 「工会劳动法律监督员应当具备下列条件：」
-/
def check_65c6174df4a3_15 := review .obligation 5
theorem rule_65c6174df4a3_15 (xs : List Item) :
    check_65c6174df4a3_15 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_65c6174df4a3_15 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_65c6174df4a3_15 (List.replicate 5 .yes) = .clear := by decide
example : check_65c6174df4a3_15 (List.replicate 5 .unknown) = .pending := by decide
example : check_65c6174df4a3_15 (List.replicate 4 .no) = .wrongCount := by decide

/- 《福建省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280bb19b4c84
原文
第十五条　发生危及广播电视设施安全的突发事件时，广播电视设施管理单位应当采取下列措施：
（一）立即抢修受损广播电视设施；
（二）组织实施应急预案；
（三）其他必要措施。
分项义务 · 「发生危及广播电视设施安全的突发事件时，广播电视设施管理单位应当采取下列措施：」
-/
def check_568a48b678f6_15 := review .obligation 3
theorem rule_568a48b678f6_15 (xs : List Item) :
    check_568a48b678f6_15 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_568a48b678f6_15 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_568a48b678f6_15 (List.replicate 3 .yes) = .clear := by decide
example : check_568a48b678f6_15 (List.replicate 3 .unknown) = .pending := by decide
example : check_568a48b678f6_15 (List.replicate 2 .no) = .wrongCount := by decide

/- 《福建省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280bb19b4c84
原文
第十六条　发生危及广播电视设施安全的突发事件时，县级以上地方人民政府及其有关部门应当采取下列措施：
（一）消除危险源，控制事态发展；
（二）迅速组织抢修受损广播电视设施；
（三）排除妨碍，限制通行，保证抢修通道畅通；
（四）调集物资、人员、交通工具及相关设备，支援抢险；
（五）其他必要措施。
分项义务 · 「发生危及广播电视设施安全的突发事件时，县级以上地方人民政府及其有关部门应当采取下列措施：」
-/
def check_568a48b678f6_16 := review .obligation 5
theorem rule_568a48b678f6_16 (xs : List Item) :
    check_568a48b678f6_16 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_568a48b678f6_16 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_568a48b678f6_16 (List.replicate 5 .yes) = .clear := by decide
example : check_568a48b678f6_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_568a48b678f6_16 (List.replicate 4 .no) = .wrongCount := by decide

/- 《福建省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286160db207c
原文
第二条　本条例适用于本省行政区域内的征兵工作。
地域和事项 · 「本条例适用于本省行政区域内的征兵工作。」
-/
def domain_39a786f2b6fd_2 : Domain := ⟨"福建省", "", "的征兵工作", false⟩
def check_39a786f2b6fd_2 := route domain_39a786f2b6fd_2
theorem rule_39a786f2b6fd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_39a786f2b6fd_2 p c fact other = .included ↔ territory domain_39a786f2b6fd_2 p c ∧
    fact domain_39a786f2b6fd_2.subject = .yes ∧ (domain_39a786f2b6fd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_39a786f2b6fd_2 p c fact other
example : check_39a786f2b6fd_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_39a786f2b6fd_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_39a786f2b6fd_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
