import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《西藏自治区促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861606d3ea04a1
原文节选
第十条（节选）　县级以上人民政府支持企业发展的科技、商务等其他专项资金，应当向符合条件的中小企业倾斜，重点扶持中小企业技术创新、经营创新、服务创新以及循环经济、节能减排和清洁生产等。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f0133d5db50e_10 : Rule :=
  ⟨"县级以上人民政府支持企业发展的科技、商务等其他专项资金，", "本分句依上下文确定的适用主体", "", "向符合条件的中小企业倾斜，重点扶持中小企业技术创新、经营创新、服务创新以及循环经济、节能减排和清洁生产等", .duty⟩
theorem rule_f0133d5db50e_10 (e : Evidence) :
    review check_f0133d5db50e_10 e = outcome check_f0133d5db50e_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0133d5db50e_10.context = .yes ∧ e.party check_f0133d5db50e_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0133d5db50e_10.action = .yes ∧ qualification check_f0133d5db50e_10 e = .yes :=
  review_iff check_f0133d5db50e_10 e
example : tests check_f0133d5db50e_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第九条（节选）　任何组织或者个人不得利用宗教危害国家安全、扰乱社会秩序、破坏民族团结、干预正常生产生活、损害公民身心健康，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_72b689561d53_9 : Rule :=
  ⟨"本条适用范围与共同条件", "任何组织或者个人", "", "利用宗教危害国家安全、扰乱社会秩序、破坏民族团结、干预正常生产生活、损害公民身心健康", .ban⟩
theorem rule_72b689561d53_9 (e : Evidence) :
    review check_72b689561d53_9 e = outcome check_72b689561d53_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_72b689561d53_9.context = .yes ∧ e.party check_72b689561d53_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_72b689561d53_9.action = .yes ∧ qualification check_72b689561d53_9 e = .yes :=
  review_iff check_72b689561d53_9 e
example : tests check_72b689561d53_9 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第四十七条（节选）　选民或者代表对于代表候选人，可以投赞成票，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_758e72528b0c_47 : Rule :=
  ⟨"选民或者代表对于代表候选人，", "本分句依上下文确定的适用主体", "", "投赞成票", .choice⟩
theorem rule_758e72528b0c_47 (e : Evidence) :
    review check_758e72528b0c_47 e = outcome check_758e72528b0c_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_758e72528b0c_47.context = .yes ∧ e.party check_758e72528b0c_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_758e72528b0c_47.action = .yes ∧ qualification check_758e72528b0c_47 e = .yes :=
  review_iff check_758e72528b0c_47 e
example : tests check_758e72528b0c_47 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西藏自治区实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866cb152591
原文节选
第九条（节选）　自治区行政区域内的国家机关、企业事业单位和其他组织以及个体工商户和个人等统计调查对象，应当依法真实、准确、完整、及时地提供统计调查资料和国民经济核算资料，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e43192586c54_9 : Rule :=
  ⟨"自治区行政区域内的国家机关、企业事业单位和其他组织以及个体工商户和个人等统计调查对象，", "本分句依上下文确定的适用主体", "依法", "真实、准确、完整、及时地提供统计调查资料和国民经济核算资料", .duty⟩
theorem rule_e43192586c54_9 (e : Evidence) :
    review check_e43192586c54_9 e = outcome check_e43192586c54_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_e43192586c54_9.context = .yes ∧ e.party check_e43192586c54_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e43192586c54_9.action = .yes ∧ qualification check_e43192586c54_9 e = .yes :=
  review_iff check_e43192586c54_9 e
example : tests check_e43192586c54_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbe259c45548
原文节选
第二十一条（节选）　任何组织或者个人发现网络产品、服务含有危害未成年人身心健康、可能诱发未成年人犯罪的信息，有权向网信、公安等部门举报。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b7d1c1323c52_21 : Rule :=
  ⟨"任何组织或者个人发现网络产品、服务含有危害未成年人身心健康、可能诱发未成年人犯罪的信息，", "本分句依上下文确定的适用主体", "", "向网信、公安等部门举报", .right⟩
theorem rule_b7d1c1323c52_21 (e : Evidence) :
    review check_b7d1c1323c52_21 e = outcome check_b7d1c1323c52_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7d1c1323c52_21.context = .yes ∧ e.party check_b7d1c1323c52_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7d1c1323c52_21.action = .yes ∧ qualification check_b7d1c1323c52_21 e = .yes :=
  review_iff check_b7d1c1323c52_21 e
example : tests check_b7d1c1323c52_21 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《西藏自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faf20e3bd5
原文节选
第三十四条（节选）　利用志愿者组织或者志愿者的名义、标识进行营利性活动的组织和个人，志愿者组织和志愿者有权劝阻、制止，并要求相关部门予以处理，并追究其法律责任。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4981980315b6_34 : Rule :=
  ⟨"利用志愿者组织或者志愿者的名义、标识进行营利性活动的组织和个人，志愿者组织和志愿者", "本分句依上下文确定的适用主体", "", "劝阻、制止，并要求相关部门予以处理，并追究其法律责任", .right⟩
theorem rule_4981980315b6_34 (e : Evidence) :
    review check_4981980315b6_34 e = outcome check_4981980315b6_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_4981980315b6_34.context = .yes ∧ e.party check_4981980315b6_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4981980315b6_34.action = .yes ∧ qualification check_4981980315b6_34 e = .yes :=
  review_iff check_4981980315b6_34 e
example : tests check_4981980315b6_34 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第三十二条（节选）　按照前款规定申请办理临时进关审批手续的，应当提交设备进关申请表、提货单，并有可用的无线电频率。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0bb85db506d1_32 : Rule :=
  ⟨"按照前款规定申请办理临时进关审批手续的，", "本分句依上下文确定的适用主体", "", "提交设备进关申请表、提货单，并有可用的无线电频率", .duty⟩
theorem rule_0bb85db506d1_32 (e : Evidence) :
    review check_0bb85db506d1_32 e = outcome check_0bb85db506d1_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_0bb85db506d1_32.context = .yes ∧ e.party check_0bb85db506d1_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0bb85db506d1_32.action = .yes ∧ qualification check_0bb85db506d1_32 e = .yes :=
  review_iff check_0bb85db506d1_32 e
example : tests check_0bb85db506d1_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab6301e016d6
原文节选
第二十九条（节选）　按照前款规定办理身份信息登记的，负责登记的单位应当将登记的人员信息报送辖区公安派出所。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_485bb695aa8b_29 : Rule :=
  ⟨"按照前款规定办理身份信息登记的", "负责登记的单位", "", "将登记的人员信息报送辖区公安派出所", .duty⟩
theorem rule_485bb695aa8b_29 (e : Evidence) :
    review check_485bb695aa8b_29 e = outcome check_485bb695aa8b_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_485bb695aa8b_29.context = .yes ∧ e.party check_485bb695aa8b_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_485bb695aa8b_29.action = .yes ∧ qualification check_485bb695aa8b_29 e = .yes :=
  review_iff check_485bb695aa8b_29 e
example : tests check_485bb695aa8b_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801b914433c
原文节选
第十一条（节选）　财政监督检查组进行检查时有权查阅被监督检查单位有关的文件和资料。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0ca0e597db78_11 : Rule :=
  ⟨"财政监督检查组进行检查时", "本分句依上下文确定的适用主体", "", "查阅被监督检查单位有关的文件和资料", .right⟩
theorem rule_0ca0e597db78_11 (e : Evidence) :
    review check_0ca0e597db78_11 e = outcome check_0ca0e597db78_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ca0e597db78_11.context = .yes ∧ e.party check_0ca0e597db78_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ca0e597db78_11.action = .yes ∧ qualification check_0ca0e597db78_11 e = .yes :=
  review_iff check_0ca0e597db78_11 e
example : tests check_0ca0e597db78_11 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文节选
第五十条（节选）　机动车驾驶员培训机构应当在备案地开展培训业务，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0ee86020247a_50 : Rule :=
  ⟨"本条适用范围与共同条件", "机动车驾驶员培训机构", "", "在备案地开展培训业务", .duty⟩
theorem rule_0ee86020247a_50 (e : Evidence) :
    review check_0ee86020247a_50 e = outcome check_0ee86020247a_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ee86020247a_50.context = .yes ∧ e.party check_0ee86020247a_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ee86020247a_50.action = .yes ∧ qualification check_0ee86020247a_50 e = .yes :=
  review_iff check_0ee86020247a_50 e
example : tests check_0ee86020247a_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文节选
第四十三条（节选）　经营快递业务的企业，应当按照快递业务经营许可证的许可范围和有效期经营快递业务，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0d2d1d5d9e34_43 : Rule :=
  ⟨"经营快递业务的企业，", "本分句依上下文确定的适用主体", "", "按照快递业务经营许可证的许可范围和有效期经营快递业务", .duty⟩
theorem rule_0d2d1d5d9e34_43 (e : Evidence) :
    review check_0d2d1d5d9e34_43 e = outcome check_0d2d1d5d9e34_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d2d1d5d9e34_43.context = .yes ∧ e.party check_0d2d1d5d9e34_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d2d1d5d9e34_43.action = .yes ∧ qualification check_0d2d1d5d9e34_43 e = .yes :=
  review_iff check_0d2d1d5d9e34_43 e
example : tests check_0d2d1d5d9e34_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
