import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《贵州省森林林木林地流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad737734f79
原文节选
第三十条（节选）　未办理登记手续的，当事人应当向县级以上人民政府不动产登记机构提出申请，依法办理登记。
分句条件义务
-/
def check_99079c04de67_30 : Branch := ⟨.d, "未办理登记手续的", "当事人", "向县级以上人民政府不动产登记机构提出申请，依法办理登记", ""⟩
theorem rule_99079c04de67_30 (e) :
    evaluate check_99079c04de67_30 e = .opposed ↔ Violated check_99079c04de67_30 e :=
  conflict_iff _ _
example : tests check_99079c04de67_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d636934736
原文节选
第二十六条（节选）　有关行政主管部门审查项目时，应当通知林业主管部门参加，并在项目竣工时通知林业主管部门共同参与验收。
条件下的两项义务
-/
def check_ac5a545a3520_26 : Branch := ⟨.dd, "有关行政主管部门审查项目时", "", "通知林业主管部门参加", "在项目竣工时通知林业主管部门共同参与验收"⟩
theorem rule_ac5a545a3520_26 (e) :
    evaluate check_ac5a545a3520_26 e = .opposed ↔ Violated check_ac5a545a3520_26 e :=
  conflict_iff _ _
example : tests check_ac5a545a3520_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d636934736
原文节选
第二十九条（节选）　任何单位和个人不得破坏和侵占森林防火通道、标志、宣传碑（牌）、瞭望台（塔）、隔离带等设施设备，不得干扰依法设置的森林防火专用电台频率的正常使用。
两项禁止
-/
def check_ac5a545a3520_29 : Branch := ⟨.bb, "", "任何单位和个人", "破坏和侵占森林防火通道、标志、宣传碑（牌）、瞭望台（塔）、隔离带等设施设备", "干扰依法设置的森林防火专用电台频率的正常使用"⟩
theorem rule_ac5a545a3520_29 (e) :
    evaluate check_ac5a545a3520_29 e = .opposed ↔ Violated check_ac5a545a3520_29 e :=
  conflict_iff _ _
example : tests check_ac5a545a3520_29 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵州省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c349a90424
原文节选
第四十条（节选）　残疾人就医时，医疗机构应当对凭残疾人证挂号、缴费、化验、取药、住院、治疗和护理等的残疾人予以优先，并按照相关规定减免费用。
条件下的两项义务
-/
def check_0cb752a9e8f6_40 : Branch := ⟨.dd, "残疾人就医时", "医疗机构", "对凭残疾人证挂号、缴费、化验、取药、住院、治疗和护理等的残疾人予以优先", "按照相关规定减免费用"⟩
theorem rule_0cb752a9e8f6_40 (e) :
    evaluate check_0cb752a9e8f6_40 e = .opposed ↔ Violated check_0cb752a9e8f6_40 e :=
  conflict_iff _ _
example : tests check_0cb752a9e8f6_40 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7cf349d0535
原文节选
第二十条（节选）　委托民办学校承担普惠性学前教育、义务教育或者其他公共教育任务的，应当根据当地相关教育阶段的委托协议，拨付相应的教育经费。
分句条件义务
-/
def check_eaf112ff735c_20 : Branch := ⟨.d, "委托民办学校承担普惠性学前教育、义务教育或者其他公共教育任务的", "", "根据当地相关教育阶段的委托协议，拨付相应的教育经费", ""⟩
theorem rule_eaf112ff735c_20 (e) :
    evaluate check_eaf112ff735c_20 e = .opposed ↔ Violated check_eaf112ff735c_20 e :=
  conflict_iff _ _
example : tests check_eaf112ff735c_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7cf349d0535
原文节选
第二十五条（节选）　民办学校终止时，应当依照国家有关法律、法规的规定进行清算，处置资产、清偿债务。
分句条件义务
-/
def check_eaf112ff735c_25 : Branch := ⟨.d, "民办学校终止时", "", "依照国家有关法律、法规的规定进行清算，处置资产、清偿债务", ""⟩
theorem rule_eaf112ff735c_25 (e) :
    evaluate check_eaf112ff735c_25 e = .opposed ↔ Violated check_eaf112ff735c_25 e :=
  conflict_iff _ _
example : tests check_eaf112ff735c_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省民族乡保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b75056e72
原文节选
第二十六条（节选）　在选拔民族乡领导干部时，应当注重选拔建立民族乡的少数民族干部和其他少数民族干部。
分句条件义务
-/
def check_ed8ac5f24ffd_26 : Branch := ⟨.d, "在选拔民族乡领导干部时", "", "注重选拔建立民族乡的少数民族干部和其他少数民族干部", ""⟩
theorem rule_ed8ac5f24ffd_26 (e) :
    evaluate check_ed8ac5f24ffd_26 e = .opposed ↔ Violated check_ed8ac5f24ffd_26 e :=
  conflict_iff _ _
example : tests check_ed8ac5f24ffd_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe9429f2edf
原文节选
第二十三条（节选）　国家机关办公建筑和大型公共建筑节能改造工程完工后，应当经能效测评机构进行能效测评；
分句条件义务
-/
def check_0149c14be79d_23 : Branch := ⟨.d, "国家机关办公建筑和大型公共建筑节能改造工程完工后", "", "经能效测评机构进行能效测评", ""⟩
theorem rule_0149c14be79d_23 (e) :
    evaluate check_0149c14be79d_23 e = .opposed ↔ Violated check_0149c14be79d_23 e :=
  conflict_iff _ _
example : tests check_0149c14be79d_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文节选
第十三条（节选）　发生影响机场安全运营情况的，应当立即报告机场管理机构。
分句条件义务
-/
def check_c16980c9bd82_13 : Branch := ⟨.d, "发生影响机场安全运营情况的", "", "立即报告机场管理机构", ""⟩
theorem rule_c16980c9bd82_13 (e) :
    evaluate check_c16980c9bd82_13 e = .opposed ↔ Violated check_c16980c9bd82_13 e :=
  conflict_iff _ _
example : tests check_c16980c9bd82_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文节选
第五十一条（节选）　不能及时消除的，应当及时报机场所在地地方无线电管理机构依法处理。
分句条件义务
-/
def check_c16980c9bd82_51 : Branch := ⟨.d, "不能及时消除的", "", "及时报机场所在地地方无线电管理机构依法处理", ""⟩
theorem rule_c16980c9bd82_51 (e) :
    evaluate check_c16980c9bd82_51 e = .opposed ↔ Violated check_c16980c9bd82_51 e :=
  conflict_iff _ _
example : tests check_c16980c9bd82_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第五十八条（节选）　因国家利益、社会公共利益需要改变政策承诺、合同约定的，应当依照法定权限和程序进行，并对民营经济组织因此受到的损失予以补偿。
条件下的两项义务
-/
def check_8717252db81a_58 : Branch := ⟨.dd, "因国家利益、社会公共利益需要改变政策承诺、合同约定的", "", "依照法定权限和程序进行", "对民营经济组织因此受到的损失予以补偿"⟩
theorem rule_8717252db81a_58 (e) :
    evaluate check_8717252db81a_58 e = .opposed ↔ Violated check_8717252db81a_58 e :=
  conflict_iff _ _
example : tests check_8717252db81a_58 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4c0ee416c2
原文节选
第二十九条（节选）　任何单位和个人不得违反国家规定发表或者向他人提供涉及国家秘密的气象资料，不得向未经批准的境外组织和个人提供气象探测场所和气象资料。
两项禁止
-/
def check_f284913e1242_29 : Branch := ⟨.bb, "", "任何单位和个人", "违反国家规定发表或者向他人提供涉及国家秘密的气象资料", "向未经批准的境外组织和个人提供气象探测场所和气象资料"⟩
theorem rule_f284913e1242_29 (e) :
    evaluate check_f284913e1242_29 e = .opposed ↔ Violated check_f284913e1242_29 e :=
  conflict_iff _ _
example : tests check_f284913e1242_29 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵州省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae26c8414fb
原文节选
第十六条（节选）　确因国家发展战略和国计民生需要建设的，应当进行科学论证，并依照《中华人民共和国水土保持法》的规定办理审批手续。
条件下的两项义务
-/
def check_3fbbf88a4ed3_16 : Branch := ⟨.dd, "确因国家发展战略和国计民生需要建设的", "", "进行科学论证", "依照《中华人民共和国水土保持法》的规定办理审批手续"⟩
theorem rule_3fbbf88a4ed3_16 (e) :
    evaluate check_3fbbf88a4ed3_16 e = .opposed ↔ Violated check_3fbbf88a4ed3_16 e :=
  conflict_iff _ _
example : tests check_3fbbf88a4ed3_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae26c8414fb
原文节选
第十九条（节选）　主体工程投产使用前，生产建设单位应当自主开展水土保持设施验收，并将水土保持设施验收材料报水土保持方案审批机关备案。
条件下的两项义务
-/
def check_3fbbf88a4ed3_19 : Branch := ⟨.dd, "主体工程投产使用前", "生产建设单位", "自主开展水土保持设施验收", "将水土保持设施验收材料报水土保持方案审批机关备案"⟩
theorem rule_3fbbf88a4ed3_19 (e) :
    evaluate check_3fbbf88a4ed3_19 e = .opposed ↔ Violated check_3fbbf88a4ed3_19 e :=
  conflict_iff _ _
example : tests check_3fbbf88a4ed3_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第三十四条（节选）　多层地下水的含水层水质差异较大的，应当分层开采；
分句条件义务
-/
def check_065fd24002b8_34 : Branch := ⟨.d, "多层地下水的含水层水质差异较大的", "", "分层开采", ""⟩
theorem rule_065fd24002b8_34 (e) :
    evaluate check_065fd24002b8_34 e = .opposed ↔ Violated check_065fd24002b8_34 e :=
  conflict_iff _ _
example : tests check_065fd24002b8_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ae1a94050bc
原文节选
第二十七条（节选）　超采地下水或者使用地下水源热泵系统的，应当进行人工回灌，并不得造成地下水污染。
条件下的义务与禁止
-/
def check_1f2bc661ef49_27 : Branch := ⟨.db, "超采地下水或者使用地下水源热泵系统的", "", "进行人工回灌", "造成地下水污染"⟩
theorem rule_1f2bc661ef49_27 (e) :
    evaluate check_1f2bc661ef49_27 e = .opposed ↔ Violated check_1f2bc661ef49_27 e :=
  conflict_iff _ _
example : tests check_1f2bc661ef49_27 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae027b65ee1
原文节选
第十七条（节选）　从事水路运输业务、船舶管理业务的经营者歇业的，应当告知所在地的县级以上人民政府交通运输主管部门，并依法办理歇业手续。
条件下的两项义务
-/
def check_0b4121f8d584_17 : Branch := ⟨.dd, "从事水路运输业务、船舶管理业务的经营者歇业的", "", "告知所在地的县级以上人民政府交通运输主管部门", "依法办理歇业手续"⟩
theorem rule_0b4121f8d584_17 (e) :
    evaluate check_0b4121f8d584_17 e = .opposed ↔ Violated check_0b4121f8d584_17 e :=
  conflict_iff _ _
example : tests check_0b4121f8d584_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae027b65ee1
原文节选
第十八条（节选）　涉及跨省际通行的，应当征求毗邻省、自治区、直辖市人民政府交通运输主管部门的意见。
分句条件义务
-/
def check_0b4121f8d584_18 : Branch := ⟨.d, "涉及跨省际通行的", "", "征求毗邻省、自治区、直辖市人民政府交通运输主管部门的意见", ""⟩
theorem rule_0b4121f8d584_18 (e) :
    evaluate check_0b4121f8d584_18 e = .opposed ↔ Violated check_0b4121f8d584_18 e :=
  conflict_iff _ _
example : tests check_0b4121f8d584_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862f239b6b30ad
原文节选
第二十条（节选）　法律援助人员应当依法恪守职业道德和执业纪律，不得向受援人及其近亲属收取任何财物或者谋取不正当利益。
义务与禁止
-/
def check_be512f61fbd4_20 : Branch := ⟨.db, "", "法律援助人员", "依法恪守职业道德和执业纪律", "向受援人及其近亲属收取任何财物或者谋取不正当利益"⟩
theorem rule_be512f61fbd4_20 (e) :
    evaluate check_be512f61fbd4_20 e = .opposed ↔ Violated check_be512f61fbd4_20 e :=
  conflict_iff _ _
example : tests check_be512f61fbd4_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵州省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fa50ff734c
原文节选
第三十六条（节选）　任何单位和个人不得损毁、破坏测绘地理信息基础设施，不得从事危害测绘地理信息基础设施安全和使用效能的活动。
两项禁止
-/
def check_67148e06e594_36 : Branch := ⟨.bb, "", "任何单位和个人", "损毁、破坏测绘地理信息基础设施", "从事危害测绘地理信息基础设施安全和使用效能的活动"⟩
theorem rule_67148e06e594_36 (e) :
    evaluate check_67148e06e594_36 e = .opposed ↔ Violated check_67148e06e594_36 e :=
  conflict_iff _ _
example : tests check_67148e06e594_36 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文节选
第二十九条（节选）　检查、维护设施设备影响消费者正常使用的，应当按照法律、法规、有关规定或者合同约定期限告知消费者；
分句条件义务
-/
def check_e89378e5bdcf_29 : Branch := ⟨.d, "检查、维护设施设备影响消费者正常使用的", "", "按照法律、法规、有关规定或者合同约定期限告知消费者", ""⟩
theorem rule_e89378e5bdcf_29 (e) :
    evaluate check_e89378e5bdcf_29 e = .opposed ↔ Violated check_e89378e5bdcf_29 e :=
  conflict_iff _ _
example : tests check_e89378e5bdcf_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文节选
第三十八条（节选）　家政服务业经营者应当如实提供家政服务人员的身份、健康状况、技能、相关从业经验等信息，不得擅自更换家政服务人员或者降低服务标准。
义务与禁止
-/
def check_e89378e5bdcf_38 : Branch := ⟨.db, "", "家政服务业经营者", "如实提供家政服务人员的身份、健康状况、技能、相关从业经验等信息", "擅自更换家政服务人员或者降低服务标准"⟩
theorem rule_e89378e5bdcf_38 (e) :
    evaluate check_e89378e5bdcf_38 e = .opposed ↔ Violated check_e89378e5bdcf_38 e :=
  conflict_iff _ _
example : tests check_e89378e5bdcf_38 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文节选
第四十条（节选）　经营者通过网络直播等方式提供商品或者服务的，应当依法履行消费者权益保护相关义务，建立并执行商品进货检查验收制度。
分句条件义务
-/
def check_e89378e5bdcf_40 : Branch := ⟨.d, "经营者通过网络直播等方式提供商品或者服务的", "", "依法履行消费者权益保护相关义务，建立并执行商品进货检查验收制度", ""⟩
theorem rule_e89378e5bdcf_40 (e) :
    evaluate check_e89378e5bdcf_40 e = .opposed ↔ Violated check_e89378e5bdcf_40 e :=
  conflict_iff _ _
example : tests check_e89378e5bdcf_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文节选
第四十六条（节选）　依法需要听证的，应当组织听证。
分句条件义务
-/
def check_e89378e5bdcf_46 : Branch := ⟨.d, "依法需要听证的", "", "组织听证", ""⟩
theorem rule_e89378e5bdcf_46 (e) :
    evaluate check_e89378e5bdcf_46 e = .opposed ↔ Violated check_e89378e5bdcf_46 e :=
  conflict_iff _ _
example : tests check_e89378e5bdcf_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文节选
第五十一条（节选）　消费者组织不得从事商品经营和营利性服务，不得以收取费用或者其他牟取利益的方式向消费者推荐商品和服务。
两项禁止
-/
def check_e89378e5bdcf_51 : Branch := ⟨.bb, "", "消费者组织", "从事商品经营和营利性服务", "以收取费用或者其他牟取利益的方式向消费者推荐商品和服务"⟩
theorem rule_e89378e5bdcf_51 (e) :
    evaluate check_e89378e5bdcf_51 e = .opposed ↔ Violated check_e89378e5bdcf_51 e :=
  conflict_iff _ _
example : tests check_e89378e5bdcf_51 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第十条（节选）　消防宣传月期间，各级人民政府及有关部门应当依法组织开展消防安全常识普及、消防安全培训、消防演练等活动，增强公众自防自救能力。
分句条件义务
-/
def check_662daf1c56b6_10 : Branch := ⟨.d, "消防宣传月期间", "各级人民政府及有关部门", "依法组织开展消防安全常识普及、消防安全培训、消防演练等活动，增强公众自防自救能力", ""⟩
theorem rule_662daf1c56b6_10 (e) :
    evaluate check_662daf1c56b6_10 e = .opposed ↔ Violated check_662daf1c56b6_10 e :=
  conflict_iff _ _
example : tests check_662daf1c56b6_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第二十一条（节选）　同一建筑物由两个以上单位管理或者使用的，应当明确各方的消防安全责任，并确定责任人对共用的疏散通道、安全出口、建筑消防设施和消防车通道进行统一管理。
条件下的两项义务
-/
def check_662daf1c56b6_21 : Branch := ⟨.dd, "同一建筑物由两个以上单位管理或者使用的", "", "明确各方的消防安全责任", "确定责任人对共用的疏散通道、安全出口、建筑消防设施和消防车通道进行统一管理"⟩
theorem rule_662daf1c56b6_21 (e) :
    evaluate check_662daf1c56b6_21 e = .opposed ↔ Violated check_662daf1c56b6_21 e :=
  conflict_iff _ _
example : tests check_662daf1c56b6_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第三十四条（节选）　变更名称、主要负责人的，应当申请变更消防安全检查的有关事项。
分句条件义务
-/
def check_662daf1c56b6_34 : Branch := ⟨.d, "变更名称、主要负责人的", "", "申请变更消防安全检查的有关事项", ""⟩
theorem rule_662daf1c56b6_34 (e) :
    evaluate check_662daf1c56b6_34 e = .opposed ↔ Violated check_662daf1c56b6_34 e :=
  conflict_iff _ _
example : tests check_662daf1c56b6_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第三十九条（节选）　无法设置或者改造的，应当加强对管理区域内电动自行车、电动摩托车、电动轻便摩托车停放、充电行为的消防安全管理。
分句条件义务
-/
def check_662daf1c56b6_39 : Branch := ⟨.d, "无法设置或者改造的", "", "加强对管理区域内电动自行车、电动摩托车、电动轻便摩托车停放、充电行为的消防安全管理", ""⟩
theorem rule_662daf1c56b6_39 (e) :
    evaluate check_662daf1c56b6_39 e = .opposed ↔ Violated check_662daf1c56b6_39 e :=
  conflict_iff _ _
example : tests check_662daf1c56b6_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第六十条（节选）　不及时消除隐患可能严重威胁公共安全的，消防救援机构应当依照规定对危险部位或者场所采取临时查封措施。
分句条件义务
-/
def check_662daf1c56b6_60 : Branch := ⟨.d, "不及时消除隐患可能严重威胁公共安全的", "消防救援机构", "依照规定对危险部位或者场所采取临时查封措施", ""⟩
theorem rule_662daf1c56b6_60 (e) :
    evaluate check_662daf1c56b6_60 e = .opposed ↔ Violated check_662daf1c56b6_60 e :=
  conflict_iff _ _
example : tests check_662daf1c56b6_60 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb883a26173c
原文节选
第二十二条（节选）　建设单位在报批建设项目环境影响报告书前，应当征求所在地县级以上人民政府渔业行政主管部门的意见；
分句条件义务
-/
def check_b1f26de35566_22 : Branch := ⟨.d, "建设单位在报批建设项目环境影响报告书前", "", "征求所在地县级以上人民政府渔业行政主管部门的意见", ""⟩
theorem rule_b1f26de35566_22 (e) :
    evaluate check_b1f26de35566_22 e = .opposed ↔ Violated check_b1f26de35566_22 e :=
  conflict_iff _ _
example : tests check_b1f26de35566_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adc7d1b5e9c
原文节选
第十七条（节选）　省人民政府林业行政主管部门收到申请后，应当会同有关部门组织湿地保护专家组进行论证并提出意见；
分句条件义务
-/
def check_e9596a42e5c3_17 : Branch := ⟨.d, "省人民政府林业行政主管部门收到申请后", "", "会同有关部门组织湿地保护专家组进行论证并提出意见", ""⟩
theorem rule_e9596a42e5c3_17 (e) :
    evaluate check_e9596a42e5c3_17 e = .opposed ↔ Violated check_e9596a42e5c3_17 e :=
  conflict_iff _ _
example : tests check_e9596a42e5c3_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文节选
第十二条（节选）　总建筑面积在十万平方米以上的，不得低于六十平方米。
分句条件禁止
-/
def check_6294190bf7d2_12 : Branch := ⟨.b, "总建筑面积在十万平方米以上的", "", "低于六十平方米", ""⟩
theorem rule_6294190bf7d2_12 (e) :
    evaluate check_6294190bf7d2_12 e = .opposed ↔ Violated check_6294190bf7d2_12 e :=
  conflict_iff _ _
example : tests check_6294190bf7d2_12 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文节选
第五十一条（节选）　住宅物业的建设单位办理商品房预售许可或者现房销售备案前，应当通过公共资源交易平台或者其他公开招标的方式选聘物业服务人；
分句条件义务
-/
def check_6294190bf7d2_51 : Branch := ⟨.d, "住宅物业的建设单位办理商品房预售许可或者现房销售备案前", "", "通过公共资源交易平台或者其他公开招标的方式选聘物业服务人", ""⟩
theorem rule_6294190bf7d2_51 (e) :
    evaluate check_6294190bf7d2_51 e = .opposed ↔ Violated check_6294190bf7d2_51 e :=
  conflict_iff _ _
example : tests check_6294190bf7d2_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文节选
第六十条（节选）　造成业主损失的，应当依法赔偿损失。
分句条件义务
-/
def check_6294190bf7d2_60 : Branch := ⟨.d, "造成业主损失的", "", "依法赔偿损失", ""⟩
theorem rule_6294190bf7d2_60 (e) :
    evaluate check_6294190bf7d2_60 e = .opposed ↔ Violated check_6294190bf7d2_60 e :=
  conflict_iff _ _
example : tests check_6294190bf7d2_60 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文节选
第六十八条（节选）　业主、物业使用人装饰装修房屋的，应当事先告知物业服务人，并配合物业服务人必要的现场检查。
条件下的两项义务
-/
def check_6294190bf7d2_68 : Branch := ⟨.dd, "业主、物业使用人装饰装修房屋的", "", "事先告知物业服务人", "配合物业服务人必要的现场检查"⟩
theorem rule_6294190bf7d2_68 (e) :
    evaluate check_6294190bf7d2_68 e = .opposed ↔ Violated check_6294190bf7d2_68 e :=
  conflict_iff _ _
example : tests check_6294190bf7d2_68 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0d4f11084
原文节选
第三十条（节选）　给患者健康造成损害的，应当依法赔偿；
分句条件义务
-/
def check_fc22918bcd9f_30 : Branch := ⟨.d, "给患者健康造成损害的", "", "依法赔偿", ""⟩
theorem rule_fc22918bcd9f_30 (e) :
    evaluate check_fc22918bcd9f_30 e = .opposed ↔ Violated check_fc22918bcd9f_30 e :=
  conflict_iff _ _
example : tests check_fc22918bcd9f_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文节选
第五十三条（节选）　尚未建立统一的生态环境信息公开平台的，应当通过企业网站、厂区进出口显示屏、公告展板等方式向社会公开相关生态环境信息。
分句条件义务
-/
def check_99ecb89ee271_53 : Branch := ⟨.d, "尚未建立统一的生态环境信息公开平台的", "", "通过企业网站、厂区进出口显示屏、公告展板等方式向社会公开相关生态环境信息", ""⟩
theorem rule_99ecb89ee271_53 (e) :
    evaluate check_99ecb89ee271_53 e = .opposed ↔ Violated check_99ecb89ee271_53 e :=
  conflict_iff _ _
example : tests check_99ecb89ee271_53 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文节选
第五十九条（节选）　生态环境主管部门和其他负有生态环境保护监督管理职责的部门在受理举报后，应当依照有关法律、法规规定调查核实举报的事项，并将调查情况和处理结果告知举报人。
条件下的两项义务
-/
def check_99ecb89ee271_59 : Branch := ⟨.dd, "生态环境主管部门和其他负有生态环境保护监督管理职责的部门在受理举报后", "", "依照有关法律、法规规定调查核实举报的事项", "将调查情况和处理结果告知举报人"⟩
theorem rule_99ecb89ee271_59 (e) :
    evaluate check_99ecb89ee271_59 e = .opposed ↔ Violated check_99ecb89ee271_59 e :=
  conflict_iff _ _
example : tests check_99ecb89ee271_59 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d92f3b1813
原文节选
第十条（节选）　清洗消毒后，应当经具备法定资质的检测机构水质检验合格。
分句条件义务
-/
def check_801b24a25628_10 : Branch := ⟨.d, "清洗消毒后", "", "经具备法定资质的检测机构水质检验合格", ""⟩
theorem rule_801b24a25628_10 (e) :
    evaluate check_801b24a25628_10 e = .opposed ↔ Violated check_801b24a25628_10 e :=
  conflict_iff _ _
example : tests check_801b24a25628_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文节选
第二十三条（节选）　对可能危及乘客安全的，应当立即停止电梯的运行；
分句条件义务
-/
def check_66b9ba44518c_23 : Branch := ⟨.d, "对可能危及乘客安全的", "", "立即停止电梯的运行", ""⟩
theorem rule_66b9ba44518c_23 (e) :
    evaluate check_66b9ba44518c_23 e = .opposed ↔ Violated check_66b9ba44518c_23 e :=
  conflict_iff _ _
example : tests check_66b9ba44518c_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文节选
第三十四条（节选）　电梯维护保养单位与电梯使用单位终止电梯维护保养合同后，应当将所保管的电梯技术资料移交电梯使用单位，并不得设置障碍妨碍电梯正常运行和维护保养。
条件下的义务与禁止
-/
def check_66b9ba44518c_34 : Branch := ⟨.db, "电梯维护保养单位与电梯使用单位终止电梯维护保养合同后", "", "将所保管的电梯技术资料移交电梯使用单位", "设置障碍妨碍电梯正常运行和维护保养"⟩
theorem rule_66b9ba44518c_34 (e) :
    evaluate check_66b9ba44518c_34 e = .opposed ↔ Violated check_66b9ba44518c_34 e :=
  conflict_iff _ _
example : tests check_66b9ba44518c_34 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文节选
第三十七条（节选）　电梯使用单位接到电梯维护保养单位发出的暂停使用通知后，应当立即停止使用，并设置警示标志。
条件下的两项义务
-/
def check_66b9ba44518c_37 : Branch := ⟨.dd, "电梯使用单位接到电梯维护保养单位发出的暂停使用通知后", "", "立即停止使用", "设置警示标志"⟩
theorem rule_66b9ba44518c_37 (e) :
    evaluate check_66b9ba44518c_37 e = .opposed ↔ Violated check_66b9ba44518c_37 e :=
  conflict_iff _ _
example : tests check_66b9ba44518c_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文节选
第十五条（节选）　畜禽定点屠宰场（点）不再从事畜禽屠宰活动的，应当向市州人民政府申请注销畜禽定点屠宰证书，并交回标志牌。
条件下的两项义务
-/
def check_a05095de9da9_15 : Branch := ⟨.dd, "畜禽定点屠宰场（点）不再从事畜禽屠宰活动的", "", "向市州人民政府申请注销畜禽定点屠宰证书", "交回标志牌"⟩
theorem rule_a05095de9da9_15 (e) :
    evaluate check_a05095de9da9_15 e = .opposed ↔ Violated check_a05095de9da9_15 e :=
  conflict_iff _ _
example : tests check_a05095de9da9_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文节选
第二十条（节选）　屠宰的种猪、晚阉猪、种公羊、种公牛、淘汰奶牛等产品出场（点）时，应当在肉品品质检验合格证上标明相关信息；
分句条件义务
-/
def check_a05095de9da9_20 : Branch := ⟨.d, "屠宰的种猪、晚阉猪、种公羊、种公牛、淘汰奶牛等产品出场（点）时", "", "在肉品品质检验合格证上标明相关信息", ""⟩
theorem rule_a05095de9da9_20 (e) :
    evaluate check_a05095de9da9_20 e = .opposed ↔ Violated check_a05095de9da9_20 e :=
  conflict_iff _ _
example : tests check_a05095de9da9_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省畜禽遗传资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196143e131f20dd
原文节选
第二十四条（节选）　县级以上人民政府农业农村主管部门进行监督检查时，有关单位和个人应当配合，不得拒绝、阻挠。
条件下的义务与禁止
-/
def check_41498039b0bb_24 : Branch := ⟨.db, "县级以上人民政府农业农村主管部门进行监督检查时", "有关单位和个人", "配合", "拒绝、阻挠"⟩
theorem rule_41498039b0bb_24 (e) :
    evaluate check_41498039b0bb_24 e = .opposed ↔ Violated check_41498039b0bb_24 e :=
  conflict_iff _ _
example : tests check_41498039b0bb_24 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f849e498235c
原文节选
第十二条（节选）　经审核符合国土空间规划的，应当依法纳入拟建管道所在地的国土空间规划。
分句条件义务
-/
def check_6e85c9b5517a_12 : Branch := ⟨.d, "经审核符合国土空间规划的", "", "依法纳入拟建管道所在地的国土空间规划", ""⟩
theorem rule_6e85c9b5517a_12 (e) :
    evaluate check_6e85c9b5517a_12 e = .opposed ↔ Violated check_6e85c9b5517a_12 e :=
  conflict_iff _ _
example : tests check_6e85c9b5517a_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f849e498235c
原文节选
第十八条（节选）　确需管道改建、搬迁或者增加防护设施的，县级以上人民政府应当与管道企业协商确定补偿方案。
分句条件义务
-/
def check_6e85c9b5517a_18 : Branch := ⟨.d, "确需管道改建、搬迁或者增加防护设施的", "县级以上人民政府", "与管道企业协商确定补偿方案", ""⟩
theorem rule_6e85c9b5517a_18 (e) :
    evaluate check_6e85c9b5517a_18 e = .opposed ↔ Violated check_6e85c9b5517a_18 e :=
  conflict_iff _ _
example : tests check_6e85c9b5517a_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f849e498235c
原文节选
第二十条（节选）　管道标志毁损或者显示不清晰的，应当及时修复或者更新。
分句条件义务
-/
def check_6e85c9b5517a_20 : Branch := ⟨.d, "管道标志毁损或者显示不清晰的", "", "及时修复或者更新", ""⟩
theorem rule_6e85c9b5517a_20 (e) :
    evaluate check_6e85c9b5517a_20 e = .opposed ↔ Violated check_6e85c9b5517a_20 e :=
  conflict_iff _ _
example : tests check_6e85c9b5517a_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f849e498235c
原文节选
第二十七条（节选）　县级人民政府管道保护主管部门接到施工单位依法提出的施工作业申请后，应当组织施工单位与管道企业协商确定施工作业方案，并签订安全防护协议；
条件下的两项义务
-/
def check_6e85c9b5517a_27 : Branch := ⟨.dd, "县级人民政府管道保护主管部门接到施工单位依法提出的施工作业申请后", "", "组织施工单位与管道企业协商确定施工作业方案", "签订安全防护协议"⟩
theorem rule_6e85c9b5517a_27 (e) :
    evaluate check_6e85c9b5517a_27 e = .opposed ↔ Violated check_6e85c9b5517a_27 e :=
  conflict_iff _ _
example : tests check_6e85c9b5517a_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文节选
第二十条（节选）　矿业权被收回的，应当依法给予公平、合理的补偿。
分句条件义务
-/
def check_7d8b127ab40a_20 : Branch := ⟨.d, "矿业权被收回的", "", "依法给予公平、合理的补偿", ""⟩
theorem rule_7d8b127ab40a_20 (e) :
    evaluate check_7d8b127ab40a_20 e = .opposed ↔ Violated check_7d8b127ab40a_20 e :=
  conflict_iff _ _
example : tests check_7d8b127ab40a_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文节选
第二十六条（节选）　未取得许可证的，不得进行勘查、开采作业。
分句条件禁止
-/
def check_7d8b127ab40a_26 : Branch := ⟨.b, "未取得许可证的", "", "进行勘查、开采作业", ""⟩
theorem rule_7d8b127ab40a_26 (e) :
    evaluate check_7d8b127ab40a_26 e = .opposed ↔ Violated check_7d8b127ab40a_26 e :=
  conflict_iff _ _
example : tests check_7d8b127ab40a_26 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文节选
第三十条（节选）　确需变更设计文件和安全设施设计的，应当按照国家和省有关规定办理。
分句条件义务
-/
def check_7d8b127ab40a_30 : Branch := ⟨.d, "确需变更设计文件和安全设施设计的", "", "按照国家和省有关规定办理", ""⟩
theorem rule_7d8b127ab40a_30 (e) :
    evaluate check_7d8b127ab40a_30 e = .opposed ↔ Violated check_7d8b127ab40a_30 e :=
  conflict_iff _ _
example : tests check_7d8b127ab40a_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文节选
第十四条（节选）　国家机关、法律法规授权的具有管理公共事务职能的组织应当按照全国公共信用信息基础目录将相关信息纳入公共信用信息，不得擅自扩大纳入范围。
义务与禁止
-/
def check_12718b360098_14 : Branch := ⟨.db, "", "国家机关、法律法规授权的具有管理公共事务职能的组织", "按照全国公共信用信息基础目录将相关信息纳入公共信用信息", "擅自扩大纳入范围"⟩
theorem rule_12718b360098_14 (e) :
    evaluate check_12718b360098_14 e = .opposed ↔ Violated check_12718b360098_14 e :=
  conflict_iff _ _
example : tests check_12718b360098_14 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文节选
第十八条（节选）　未经本人同意，不得采集。
分句条件禁止
-/
def check_12718b360098_18 : Branch := ⟨.b, "未经本人同意", "", "采集", ""⟩
theorem rule_12718b360098_18 (e) :
    evaluate check_12718b360098_18 e = .opposed ↔ Violated check_12718b360098_18 e :=
  conflict_iff _ _
example : tests check_12718b360098_18 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2d72f31d73f7
原文节选
第三十七条（节选）　销售戒毒药品的，应当在有资质的戒毒所、医院和药店销售，并报省公安机关备案。
条件下的两项义务
-/
def check_e776f1680922_37 : Branch := ⟨.dd, "销售戒毒药品的", "", "在有资质的戒毒所、医院和药店销售", "报省公安机关备案"⟩
theorem rule_e776f1680922_37 (e) :
    evaluate check_e776f1680922_37 e = .opposed ↔ Violated check_e776f1680922_37 e :=
  conflict_iff _ _
example : tests check_e776f1680922_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d7a7c1cde
原文节选
第二十九条（节选）　粮食经营者应当严格执行国家有关粮食质量安全标准和价格等规定，不得有扰乱市场经济秩序、损害消费者合法权益等行为。
义务与禁止
-/
def check_4955515a8833_29 : Branch := ⟨.db, "", "粮食经营者", "严格执行国家有关粮食质量安全标准和价格等规定", "有扰乱市场经济秩序、损害消费者合法权益等行为"⟩
theorem rule_4955515a8833_29 (e) :
    evaluate check_4955515a8833_29 e = .opposed ↔ Violated check_4955515a8833_29 e :=
  conflict_iff _ _
example : tests check_4955515a8833_29 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵州省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a1586151307
原文节选
第七条（节选）　任何单位或者个人不得侵害精神障碍患者的人格尊严、人身和财产安全，不得歧视、侮辱精神障碍患者及其家庭成员。
两项禁止
-/
def check_5022c4c628c6_7 : Branch := ⟨.bb, "", "任何单位或者个人", "侵害精神障碍患者的人格尊严、人身和财产安全", "歧视、侮辱精神障碍患者及其家庭成员"⟩
theorem rule_5022c4c628c6_7 (e) :
    evaluate check_5022c4c628c6_7 e = .opposed ↔ Violated check_5022c4c628c6_7 e :=
  conflict_iff _ _
example : tests check_5022c4c628c6_7 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵州省绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c27d91ca9
原文节选
第三十条（节选）　单位和个人不得损坏城市树木花草和绿化设施，不得擅自砍伐城市树木。
两项禁止
-/
def check_e9f8a6ff89a5_30 : Branch := ⟨.bb, "", "单位和个人", "损坏城市树木花草和绿化设施", "擅自砍伐城市树木"⟩
theorem rule_e9f8a6ff89a5_30 (e) :
    evaluate check_e9f8a6ff89a5_30 e = .opposed ↔ Violated check_e9f8a6ff89a5_30 e :=
  conflict_iff _ _
example : tests check_e9f8a6ff89a5_30 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵州省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e3cf54ea6
原文节选
第二十二条（节选）　县级以上人民政府在制定城市总体规划、控制性详细规划时，应当按照人均用地不少于0.1平方米的标准，分区域和级别规划设置养老服务设施。
分句条件义务
-/
def check_cf0eaed83d48_22 : Branch := ⟨.d, "县级以上人民政府在制定城市总体规划、控制性详细规划时", "", "按照人均用地不少于0.1平方米的标准，分区域和级别规划设置养老服务设施", ""⟩
theorem rule_cf0eaed83d48_22 (e) :
    evaluate check_cf0eaed83d48_22 e = .opposed ↔ Violated check_cf0eaed83d48_22 e :=
  conflict_iff _ _
example : tests check_cf0eaed83d48_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省自然灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae2eba7a0a20
原文节选
第五十一条（节选）　自然灾害得到控制或者消除后，灾害发生地人民政府应当按照有关规定解除应急响应，并向社会公布。
条件下的两项义务
-/
def check_46c6e8b741f1_51 : Branch := ⟨.dd, "自然灾害得到控制或者消除后", "灾害发生地人民政府", "按照有关规定解除应急响应", "向社会公布"⟩
theorem rule_46c6e8b741f1_51 (e) :
    evaluate check_46c6e8b741f1_51 e = .opposed ↔ Violated check_46c6e8b741f1_51 e :=
  conflict_iff _ _
example : tests check_46c6e8b741f1_51 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32909a719eb
原文节选
第十二条（节选）　用水单位应当加强节水设施运行维护管理，不得擅自停止使用节水设施。
义务与禁止
-/
def check_ee156d4894e9_12 : Branch := ⟨.db, "", "用水单位", "加强节水设施运行维护管理", "擅自停止使用节水设施"⟩
theorem rule_ee156d4894e9_12 (e) :
    evaluate check_ee156d4894e9_12 e = .opposed ↔ Violated check_ee156d4894e9_12 e :=
  conflict_iff _ _
example : tests check_ee156d4894e9_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵州省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ced66cfba6c82
原文节选
第十一条（节选）　不属于本街道职权范围内的，应当向县级人大常委会报告并按照有关规定办理。
分句条件义务
-/
def check_50b3d0a9dc2a_11 : Branch := ⟨.d, "不属于本街道职权范围内的", "", "向县级人大常委会报告并按照有关规定办理", ""⟩
theorem rule_50b3d0a9dc2a_11 (e) :
    evaluate check_50b3d0a9dc2a_11 e = .opposed ↔ Violated check_50b3d0a9dc2a_11 e :=
  conflict_iff _ _
example : tests check_50b3d0a9dc2a_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cdce3f0de6
原文节选
第十三条（节选）　对不予确认为见义勇为的，见义勇为确认机构应当作出不予确认的书面决定，并通知申请人、举荐人。
条件下的两项义务
-/
def check_fd11b7e61055_13 : Branch := ⟨.dd, "对不予确认为见义勇为的", "见义勇为确认机构", "作出不予确认的书面决定", "通知申请人、举荐人"⟩
theorem rule_fd11b7e61055_13 (e) :
    evaluate check_fd11b7e61055_13 e = .opposed ↔ Violated check_fd11b7e61055_13 e :=
  conflict_iff _ _
example : tests check_fd11b7e61055_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cdce3f0de6
原文节选
第十九条（节选）　医疗机构和医务人员应当及时组织抢救和治疗，不得拒绝、推诿或者拖延。
义务与禁止
-/
def check_fd11b7e61055_19 : Branch := ⟨.db, "", "医疗机构和医务人员", "及时组织抢救和治疗", "拒绝、推诿或者拖延"⟩
theorem rule_fd11b7e61055_19 (e) :
    evaluate check_fd11b7e61055_19 e = .opposed ↔ Violated check_fd11b7e61055_19 e :=
  conflict_iff _ _
example : tests check_fd11b7e61055_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵州省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cdce3f0de6
原文节选
第二十四条（节选）　见义勇为致残人员不能从事原工作的，用人单位应当根据实际情况调整其工作岗位，并不得降低原薪酬待遇；
条件下的义务与禁止
-/
def check_fd11b7e61055_24 : Branch := ⟨.db, "见义勇为致残人员不能从事原工作的", "用人单位", "根据实际情况调整其工作岗位", "降低原薪酬待遇"⟩
theorem rule_fd11b7e61055_24 (e) :
    evaluate check_fd11b7e61055_24 e = .opposed ↔ Violated check_fd11b7e61055_24 e :=
  conflict_iff _ _
example : tests check_fd11b7e61055_24 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cdce3f0de6
原文节选
第二十八条（节选）　申请从事个体经营、自主创业的，市场监督管理、税务等有关部门应当依法优先办理证照，有关费用依法给予减免。
分句条件义务
-/
def check_fd11b7e61055_28 : Branch := ⟨.d, "申请从事个体经营、自主创业的", "市场监督管理、税务等有关部门", "依法优先办理证照，有关费用依法给予减免", ""⟩
theorem rule_fd11b7e61055_28 (e) :
    evaluate check_fd11b7e61055_28 e = .opposed ↔ Violated check_fd11b7e61055_28 e :=
  conflict_iff _ _
example : tests check_fd11b7e61055_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d071a1cbd
原文节选
第十三条（节选）　经营者按照量值结算时，应当确保零售商品净含量的准确，不得将其他异物计入商品净含量。
条件下的义务与禁止
-/
def check_ecb8dece76b6_13 : Branch := ⟨.db, "经营者按照量值结算时", "", "确保零售商品净含量的准确", "将其他异物计入商品净含量"⟩
theorem rule_ecb8dece76b6_13 (e) :
    evaluate check_ecb8dece76b6_13 e = .opposed ↔ Violated check_ecb8dece76b6_13 e :=
  conflict_iff _ _
example : tests check_ecb8dece76b6_13 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d071a1cbd
原文节选
第十六条（节选）　商品交易现场计量的，应当明示计量器具操作过程和量值；
分句条件义务
-/
def check_ecb8dece76b6_16 : Branch := ⟨.d, "商品交易现场计量的", "", "明示计量器具操作过程和量值", ""⟩
theorem rule_ecb8dece76b6_16 (e) :
    evaluate check_ecb8dece76b6_16 e = .opposed ↔ Violated check_ecb8dece76b6_16 e :=
  conflict_iff _ _
example : tests check_ecb8dece76b6_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d071a1cbd
原文节选
第十八条（节选）　计量检定机构或者校准机构应当按照批准的项目和规定的区域开展计量检定、校准业务，不得对未经检定、校准的项目出具相关的证书、报告、结论和数据。
义务与禁止
-/
def check_ecb8dece76b6_18 : Branch := ⟨.db, "", "计量检定机构或者校准机构", "按照批准的项目和规定的区域开展计量检定、校准业务", "对未经检定、校准的项目出具相关的证书、报告、结论和数据"⟩
theorem rule_ecb8dece76b6_18 (e) :
    evaluate check_ecb8dece76b6_18 e = .opposed ↔ Violated check_ecb8dece76b6_18 e :=
  conflict_iff _ _
example : tests check_ecb8dece76b6_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第五十六条（节选）　城乡建设、旅游发展中涉及文化遗产的，应当依法加强保护和管理，不得对文化遗产造成损害。
条件下的义务与禁止
-/
def check_346715be7abf_56 : Branch := ⟨.db, "城乡建设、旅游发展中涉及文化遗产的", "", "依法加强保护和管理", "对文化遗产造成损害"⟩
theorem rule_346715be7abf_56 (e) :
    evaluate check_346715be7abf_56 e = .opposed ↔ Violated check_346715be7abf_56 e :=
  conflict_iff _ _
example : tests check_346715be7abf_56 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第十二条（节选）　任何单位或者个人不得擅自改变机动车已登记结构、构造或者特征，不得使用擅自改变已登记结构、构造或者特征的机动车；
两项禁止
-/
def check_38af5d638033_12 : Branch := ⟨.bb, "", "任何单位或者个人", "擅自改变机动车已登记结构、构造或者特征", "使用擅自改变已登记结构、构造或者特征的机动车"⟩
theorem rule_38af5d638033_12 (e) :
    evaluate check_38af5d638033_12 e = .opposed ↔ Violated check_38af5d638033_12 e :=
  conflict_iff _ _
example : tests check_38af5d638033_12 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第二十条（节选）　机关、企业事业单位、社会团体以及其他组织应当按照规划和标准建设停车场或者配置专门的场地停放车辆，不得占用单位外的道路停放车辆。
义务与禁止
-/
def check_38af5d638033_20 : Branch := ⟨.db, "", "机关、企业事业单位、社会团体以及其他组织", "按照规划和标准建设停车场或者配置专门的场地停放车辆", "占用单位外的道路停放车辆"⟩
theorem rule_38af5d638033_20 (e) :
    evaluate check_38af5d638033_20 e = .opposed ↔ Violated check_38af5d638033_20 e :=
  conflict_iff _ _
example : tests check_38af5d638033_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第二十四条（节选）　当事人无法及时清除的，公安机关交通管理部门应当通知城市道路主管部门予以清除。
分句条件义务
-/
def check_38af5d638033_24 : Branch := ⟨.d, "当事人无法及时清除的", "公安机关交通管理部门", "通知城市道路主管部门予以清除", ""⟩
theorem rule_38af5d638033_24 (e) :
    evaluate check_38af5d638033_24 e = .opposed ↔ Violated check_38af5d638033_24 e :=
  conflict_iff _ _
example : tests check_38af5d638033_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第三十九条（节选）　设有道路限速标志的，应当在道路限速标志前1000米处设置明显的警示标志。
分句条件义务
-/
def check_38af5d638033_39 : Branch := ⟨.d, "设有道路限速标志的", "", "在道路限速标志前1000米处设置明显的警示标志", ""⟩
theorem rule_38af5d638033_39 (e) :
    evaluate check_38af5d638033_39 e = .opposed ↔ Violated check_38af5d638033_39 e :=
  conflict_iff _ _
example : tests check_38af5d638033_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61
原文节选
第三十八条（节选）　快递企业不得经营由邮政企业专营的信件寄递业务，不得寄递国家机关公文。
两项禁止
-/
def check_9f258ebe6e1e_38 : Branch := ⟨.bb, "", "快递企业", "经营由邮政企业专营的信件寄递业务", "寄递国家机关公文"⟩
theorem rule_9f258ebe6e1e_38 (e) :
    evaluate check_9f258ebe6e1e_38 e = .opposed ↔ Violated check_9f258ebe6e1e_38 e :=
  conflict_iff _ _
example : tests check_9f258ebe6e1e_38 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵州省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117ec9357d72
原文节选
第十七条（节选）　涉及省重点保护野生动物的，应当征求省人民政府野生动物保护主管部门意见。
分句条件义务
-/
def check_e5c89c2fbe26_17 : Branch := ⟨.d, "涉及省重点保护野生动物的", "", "征求省人民政府野生动物保护主管部门意见", ""⟩
theorem rule_e5c89c2fbe26_17 (e) :
    evaluate check_e5c89c2fbe26_17 e = .opposed ↔ Violated check_e5c89c2fbe26_17 e :=
  conflict_iff _ _
example : tests check_e5c89c2fbe26_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省长征国家文化公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017ce913fb633634
原文节选
第十三条（节选）　可移动长征遗存中已经认定为文物的，该文物的收藏单位应当建立健全管理制度，并报相应的文物主管部门备案。
条件下的两项义务
-/
def check_19b0f537fac5_13 : Branch := ⟨.dd, "可移动长征遗存中已经认定为文物的", "该文物的收藏单位", "建立健全管理制度", "报相应的文物主管部门备案"⟩
theorem rule_19b0f537fac5_13 (e) :
    evaluate check_19b0f537fac5_13 e = .opposed ↔ Violated check_19b0f537fac5_13 e :=
  conflict_iff _ _
example : tests check_19b0f537fac5_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf86a960549f
原文节选
第二十八条（节选）　无法清除的，应当采取相应的补救措施。
分句条件义务
-/
def check_a817a50ad380_28 : Branch := ⟨.d, "无法清除的", "", "采取相应的补救措施", ""⟩
theorem rule_a817a50ad380_28 (e) :
    evaluate check_a817a50ad380_28 e = .opposed ↔ Violated check_a817a50ad380_28 e :=
  conflict_iff _ _
example : tests check_a817a50ad380_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf86a960549f
原文节选
第三十三条（节选）　紧急防汛期结束后，应当及时归还；
分句条件义务
-/
def check_a817a50ad380_33 : Branch := ⟨.d, "紧急防汛期结束后", "", "及时归还", ""⟩
theorem rule_a817a50ad380_33 (e) :
    evaluate check_a817a50ad380_33 e = .opposed ↔ Violated check_a817a50ad380_33 e :=
  conflict_iff _ _
example : tests check_a817a50ad380_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf8414875427
原文节选
第三十条（节选）　特别重大地震灾害发生后，省人民政府应当配合国务院有关部门编制地震灾后恢复重建规划；
分句条件义务
-/
def check_b1002372d816_30 : Branch := ⟨.d, "特别重大地震灾害发生后", "省人民政府", "配合国务院有关部门编制地震灾后恢复重建规划", ""⟩
theorem rule_b1002372d816_30 (e) :
    evaluate check_b1002372d816_30 e = .opposed ↔ Violated check_b1002372d816_30 e :=
  conflict_iff _ _
example : tests check_b1002372d816_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b
原文节选
第三十四条（节选）　发现保护规划未能有效实施的，应当及时纠正、处理。
分句条件义务
-/
def check_7fb59c48724e_34 : Branch := ⟨.d, "发现保护规划未能有效实施的", "", "及时纠正、处理", ""⟩
theorem rule_7fb59c48724e_34 (e) :
    evaluate check_7fb59c48724e_34 e = .opposed ↔ Violated check_7fb59c48724e_34 e :=
  conflict_iff _ _
example : tests check_7fb59c48724e_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a444a6d2a
原文节选
第十二条（节选）　各级人民政府应当合理确定预算收入的预期目标，不得向预算收入征收部门和单位下达收入指标。
义务与禁止
-/
def check_143ab9313683_12 : Branch := ⟨.db, "", "各级人民政府", "合理确定预算收入的预期目标", "向预算收入征收部门和单位下达收入指标"⟩
theorem rule_143ab9313683_12 (e) :
    evaluate check_143ab9313683_12 e = .opposed ↔ Violated check_143ab9313683_12 e :=
  conflict_iff _ _
example : tests check_143ab9313683_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵州省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cd0b830da3
原文节选
第二十四条（节选）　符合毕业条件的，原学校应当颁发毕业证书；
分句条件义务
-/
def check_6cdc7d1cd61b_24 : Branch := ⟨.d, "符合毕业条件的", "原学校", "颁发毕业证书", ""⟩
theorem rule_6cdc7d1cd61b_24 (e) :
    evaluate check_6cdc7d1cd61b_24 e = .opposed ↔ Violated check_6cdc7d1cd61b_24 e :=
  conflict_iff _ _
example : tests check_6cdc7d1cd61b_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cd0b830da3
原文节选
第二十七条（节选）　依法进行查询的单位和个人应当对相关记录信息予以保密，不得进行公开引用。
义务与禁止
-/
def check_6cdc7d1cd61b_27 : Branch := ⟨.db, "", "依法进行查询的单位和个人", "对相关记录信息予以保密", "进行公开引用"⟩
theorem rule_6cdc7d1cd61b_27 (e) :
    evaluate check_6cdc7d1cd61b_27 e = .opposed ↔ Violated check_6cdc7d1cd61b_27 e :=
  conflict_iff _ _
example : tests check_6cdc7d1cd61b_27 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文节选
第十七条（节选）　已经建设的，应当按照风景名胜区规划，逐步迁出。
分句条件义务
-/
def check_5398ec2875e1_17 : Branch := ⟨.d, "已经建设的", "", "按照风景名胜区规划，逐步迁出", ""⟩
theorem rule_5398ec2875e1_17 (e) :
    evaluate check_5398ec2875e1_17 e = .opposed ↔ Violated check_5398ec2875e1_17 e :=
  conflict_iff _ _
example : tests check_5398ec2875e1_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文节选
第十八条（节选）　任何单位和个人不得围填堵塞水面，不得超过水环境容量使用水体。
两项禁止
-/
def check_5398ec2875e1_18 : Branch := ⟨.bb, "", "任何单位和个人", "围填堵塞水面", "超过水环境容量使用水体"⟩
theorem rule_5398ec2875e1_18 (e) :
    evaluate check_5398ec2875e1_18 e = .opposed ↔ Violated check_5398ec2875e1_18 e :=
  conflict_iff _ _
example : tests check_5398ec2875e1_18 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文节选
第二十条（节选）　经批准在风景名胜区进行建设活动的，建设单位、施工单位必须采取有效措施保护周围景物、林草、植被、水体和地形地貌，不得造成污染和破坏。
条件下的义务与禁止
-/
def check_5398ec2875e1_20 : Branch := ⟨.db, "经批准在风景名胜区进行建设活动的", "建设单位、施工单位", "采取有效措施保护周围景物、林草、植被、水体和地形地貌", "造成污染和破坏"⟩
theorem rule_5398ec2875e1_20 (e) :
    evaluate check_5398ec2875e1_20 e = .opposed ↔ Violated check_5398ec2875e1_20 e :=
  conflict_iff _ _
example : tests check_5398ec2875e1_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第三十二条（节选）　对不符合规定条件的，应当书面说明理由。
分句条件义务
-/
def check_fe71c29d6ed8_32 : Branch := ⟨.d, "对不符合规定条件的", "", "书面说明理由", ""⟩
theorem rule_fe71c29d6ed8_32 (e) :
    evaluate check_fe71c29d6ed8_32 e = .opposed ↔ Violated check_fe71c29d6ed8_32 e :=
  conflict_iff _ _
example : tests check_fe71c29d6ed8_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c637a7976fb6
原文节选
第十六条（节选）　网络交易第三方平台提供者发现入网食盐经营者有违法行为的，应当及时制止并立即报告所在地县级人民政府市场监管部门；
分句条件义务
-/
def check_573fc46674df_16 : Branch := ⟨.d, "网络交易第三方平台提供者发现入网食盐经营者有违法行为的", "", "及时制止并立即报告所在地县级人民政府市场监管部门", ""⟩
theorem rule_573fc46674df_16 (e) :
    evaluate check_573fc46674df_16 e = .opposed ↔ Violated check_573fc46674df_16 e :=
  conflict_iff _ _
example : tests check_573fc46674df_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第二十二条（节选）　高速公路经营者发现拒交、逃交、少交车辆通行费的，应当及时报告高速公路管理机构，并配合高速公路管理机构对其进行查处。
条件下的两项义务
-/
def check_286b61528f3a_22 : Branch := ⟨.dd, "高速公路经营者发现拒交、逃交、少交车辆通行费的", "", "及时报告高速公路管理机构", "配合高速公路管理机构对其进行查处"⟩
theorem rule_286b61528f3a_22 (e) :
    evaluate check_286b61528f3a_22 e = .opposed ↔ Violated check_286b61528f3a_22 e :=
  conflict_iff _ _
example : tests check_286b61528f3a_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第三十六条（节选）　建设单位申请进行涉路施工活动的，应当按照《公路安全保护条例》的规定提交申请材料；
分句条件义务
-/
def check_286b61528f3a_36 : Branch := ⟨.d, "建设单位申请进行涉路施工活动的", "", "按照《公路安全保护条例》的规定提交申请材料", ""⟩
theorem rule_286b61528f3a_36 (e) :
    evaluate check_286b61528f3a_36 e = .opposed ↔ Violated check_286b61528f3a_36 e :=
  conflict_iff _ _
example : tests check_286b61528f3a_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第四十条（节选）　高速公路管理机构组织实施车辆清障救援时，被清障救援车辆当事人应当配合；
分句条件义务
-/
def check_286b61528f3a_40 : Branch := ⟨.d, "高速公路管理机构组织实施车辆清障救援时", "被清障救援车辆当事人", "配合", ""⟩
theorem rule_286b61528f3a_40 (e) :
    evaluate check_286b61528f3a_40 e = .opposed ↔ Violated check_286b61528f3a_40 e :=
  conflict_iff _ _
example : tests check_286b61528f3a_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第四十五条（节选）　难以移动的，车辆驾驶人应当在来车方向一百五十米外设置警示标志，持续开启危险报警闪光灯并且迅速报警。
分句条件义务
-/
def check_286b61528f3a_45 : Branch := ⟨.d, "难以移动的", "车辆驾驶人", "在来车方向一百五十米外设置警示标志，持续开启危险报警闪光灯并且迅速报警", ""⟩
theorem rule_286b61528f3a_45 (e) :
    evaluate check_286b61528f3a_45 e = .opposed ↔ Violated check_286b61528f3a_45 e :=
  conflict_iff _ _
example : tests check_286b61528f3a_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第五十一条（节选）　已投入使用的高速公路的相关场所、设施未建设或者不完善的，应当予以建设或者完善。
分句条件义务
-/
def check_286b61528f3a_51 : Branch := ⟨.d, "已投入使用的高速公路的相关场所、设施未建设或者不完善的", "", "予以建设或者完善", ""⟩
theorem rule_286b61528f3a_51 (e) :
    evaluate check_286b61528f3a_51 e = .opposed ↔ Violated check_286b61528f3a_51 e :=
  conflict_iff _ _
example : tests check_286b61528f3a_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第五十三条（节选）　高速公路管理机构依法扣押车辆、工具的，应当当场出具凭证，并告知当事人在规定期限内到高速公路管理机构接受处理。
条件下的两项义务
-/
def check_286b61528f3a_53 : Branch := ⟨.dd, "高速公路管理机构依法扣押车辆、工具的", "", "当场出具凭证", "告知当事人在规定期限内到高速公路管理机构接受处理"⟩
theorem rule_286b61528f3a_53 (e) :
    evaluate check_286b61528f3a_53 e = .opposed ↔ Violated check_286b61528f3a_53 e :=
  conflict_iff _ _
example : tests check_286b61528f3a_53 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省黔中水利枢纽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad81f595e5c
原文节选
第七条（节选）　有关部门收到举报后，应当依法调查处理。
分句条件义务
-/
def check_707974229dac_7 : Branch := ⟨.d, "有关部门收到举报后", "", "依法调查处理", ""⟩
theorem rule_707974229dac_7 (e) :
    evaluate check_707974229dac_7 e = .opposed ↔ Violated check_707974229dac_7 e :=
  conflict_iff _ _
example : tests check_707974229dac_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
