import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《重庆市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f
原文节选
第十条（节选）　常委会举行会议，一般在会议举行的七日前，将会议时间、地点、主要建议议题通知常委会组成人员和列席人员，会议文件应当及时送达常委会组成人员。
履行时间限定核对
-/
def check_e4757f3902c2_10 : Rule :=
  ⟨"常委会举行会议，一般在会议举行的七日前，将会议时间、地点、主要建议议题通知常委会组成人员和列席人员，会议文件应当", "送达常委会组成人员", .timely, none⟩
theorem rule_e4757f3902c2_10 (e : Evidence) :
    review check_e4757f3902c2_10 e = .met ↔ fulfilled check_e4757f3902c2_10 e :=
  met_iff check_e4757f3902c2_10 e
example : tests check_e4757f3902c2_10 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第二十六条（节选）　因管道、杆线、电缆、护栏及检查井（孔）等设施缺损、移位、下沉等影响公路通行安全的，所有权人应当及时修复、更新或者拆除。
履行时间限定核对
-/
def check_bd6e978d743a_26 : Rule :=
  ⟨"因管道、杆线、电缆、护栏及检查井（孔）等设施缺损、移位、下沉等影响公路通行安全的，所有权人应当", "修复、更新或者拆除", .timely, none⟩
theorem rule_bd6e978d743a_26 (e : Evidence) :
    review check_bd6e978d743a_26 e = .met ↔ fulfilled check_bd6e978d743a_26 e :=
  met_iff check_bd6e978d743a_26 e
example : tests check_bd6e978d743a_26 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第二十七条（节选）　因公路建设、养护管理需要，在公路、公路用地范围内设置的各类设施、标志标线等，其所有权人应当主动配合，
履行方式限定核对
-/
def check_bd6e978d743a_27 : Rule :=
  ⟨"因公路建设、养护管理需要，在公路、公路用地范围内设置的各类设施、标志标线等，其所有权人应当", "配合", .proactive, none⟩
theorem rule_bd6e978d743a_27 (e : Evidence) :
    review check_bd6e978d743a_27 e = .met ↔ fulfilled check_bd6e978d743a_27 e :=
  met_iff check_bd6e978d743a_27 e
example : tests check_bd6e978d743a_27 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
原文节选
第三十五条（节选）　养犬人将放弃饲养的犬只送至犬只收容留检场所的，应当书面申明放弃饲养，
履行方式限定核对
-/
def check_94ba3c592b64_35 : Rule :=
  ⟨"养犬人将放弃饲养的犬只送至犬只收容留检场所的，应当", "申明放弃饲养", .written, none⟩
theorem rule_94ba3c592b64_35 (e : Evidence) :
    review check_94ba3c592b64_35 e = .met ↔ fulfilled check_94ba3c592b64_35 e :=
  met_iff check_94ba3c592b64_35 e
example : tests check_94ba3c592b64_35 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .met, .pending] := by rfl

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文节选
第十二条（节选）　区县（自治县）房屋征收部门提出审查意见前应当书面征求拟征收范围内房屋所有权人的意见。
履行方式限定核对
-/
def check_5ece454ddfa6_12 : Rule :=
  ⟨"区县（自治县）房屋征收部门提出审查意见前应当", "征求拟征收范围内房屋所有权人的意见", .written, none⟩
theorem rule_5ece454ddfa6_12 (e : Evidence) :
    review check_5ece454ddfa6_12 e = .met ↔ fulfilled check_5ece454ddfa6_12 e :=
  met_iff check_5ece454ddfa6_12 e
example : tests check_5ece454ddfa6_12 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .met, .pending] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第四十六条（节选）　代表被采取限制人身自由的措施时，应当主动表明其代表身份，
履行方式限定核对
-/
def check_a75e051f3c19_46 : Rule :=
  ⟨"代表被采取限制人身自由的措施时，应当", "表明其代表身份", .proactive, none⟩
theorem rule_a75e051f3c19_46 (e : Evidence) :
    review check_a75e051f3c19_46 e = .met ↔ fulfilled check_a75e051f3c19_46 e :=
  met_iff check_a75e051f3c19_46 e
example : tests check_a75e051f3c19_46 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第五十八条（节选）　库区及移民安置区的建设项目，应当优先吸收符合条件的移民就业。
履行方式限定核对
-/
def check_540e00300e52_58 : Rule :=
  ⟨"库区及移民安置区的建设项目，应当", "吸收符合条件的移民就业", .priority, none⟩
theorem rule_540e00300e52_58 (e : Evidence) :
    review check_540e00300e52_58 e = .met ↔ fulfilled check_540e00300e52_58 e :=
  met_iff check_540e00300e52_58 e
example : tests check_540e00300e52_58 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市宪法宣誓实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016699f10ca7064e
原文节选
第二条（节选）　本市各级人民代表大会及县级以上各级人民代表大会常务委员会选举、通过、决定任命、任命的国家工作人员，本市各级人民政府、监察委员会、人民法院、人民检察院和县级以上人民政府各部门任命的国家工作人员，在就职时应当公开进行宪法宣誓。
履行方式限定核对
-/
def check_72b4d846507d_2 : Rule :=
  ⟨"本市各级人民代表大会及县级以上各级人民代表大会常务委员会选举、通过、决定任命、任命的国家工作人员，本市各级人民政府、监察委员会、人民法院、人民检察院和县级以上人民政府各部门任命的国家工作人员，在就职时应当", "进行宪法宣誓", .publicly, none⟩
theorem rule_72b4d846507d_2 (e : Evidence) :
    review check_72b4d846507d_2 e = .met ↔ fulfilled check_72b4d846507d_2 e :=
  met_iff check_72b4d846507d_2 e
example : tests check_72b4d846507d_2 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文节选
第三十五条（节选）　机动车辆应当主动避让正在进行清扫作业的环境卫生工作人员。
履行方式限定核对
-/
def check_2d3be3925d68_35 : Rule :=
  ⟨"机动车辆应当", "避让正在进行清扫作业的环境卫生工作人员", .proactive, none⟩
theorem rule_2d3be3925d68_35 (e : Evidence) :
    review check_2d3be3925d68_35 e = .met ↔ fulfilled check_2d3be3925d68_35 e :=
  met_iff check_2d3be3925d68_35 e
example : tests check_2d3be3925d68_35 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5c4ab60652
原文节选
第十条（节选）　对具备可再生能源应用条件的新建（改建、扩建）建筑或者既有建筑节能改造项目，应当优先采用可再生能源。
履行方式限定核对
-/
def check_16d9b2888cc0_10 : Rule :=
  ⟨"对具备可再生能源应用条件的新建（改建、扩建）建筑或者既有建筑节能改造项目，应当", "采用可再生能源", .priority, none⟩
theorem rule_16d9b2888cc0_10 (e : Evidence) :
    review check_16d9b2888cc0_10 e = .met ↔ fulfilled check_16d9b2888cc0_10 e :=
  met_iff check_16d9b2888cc0_10 e
example : tests check_16d9b2888cc0_10 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5c4ab60652
原文节选
第二十八条（节选）　民用建筑所有权人、使用人或其委托的物业服务单位应当定期对建筑物用能系统进行维护、检修、监测及更新置换，
履行时间限定核对
-/
def check_16d9b2888cc0_28 : Rule :=
  ⟨"民用建筑所有权人、使用人或其委托的物业服务单位应当", "对建筑物用能系统进行维护、检修、监测及更新置换", .periodic, none⟩
theorem rule_16d9b2888cc0_28 (e : Evidence) :
    review check_16d9b2888cc0_28 e = .met ↔ fulfilled check_16d9b2888cc0_28 e :=
  met_iff check_16d9b2888cc0_28 e
example : tests check_16d9b2888cc0_28 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第五十五条（节选）　国有资金占控股或者主导地位的依法不进行招标、邀请招标的项目，项目单位应当公开发包的方式、项目单位及法定代表人名称，
履行方式限定核对
-/
def check_52e643524797_55 : Rule :=
  ⟨"国有资金占控股或者主导地位的依法不进行招标、邀请招标的项目，项目单位应当", "发包的方式、项目单位及法定代表人名称", .publicly, none⟩
theorem rule_52e643524797_55 (e : Evidence) :
    review check_52e643524797_55 e = .met ↔ fulfilled check_52e643524797_55 e :=
  met_iff check_52e643524797_55 e
example : tests check_52e643524797_55 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128762272340a
原文节选
第十二条（节选）　本市各级国家机关、各类用人单位，在招收、招聘、录用人员时，在同等条件下，应当优先招收、招聘、录用少数民族公民。
履行方式限定核对
-/
def check_e64bb3ae9cd4_12 : Rule :=
  ⟨"本市各级国家机关、各类用人单位，在招收、招聘、录用人员时，在同等条件下，应当", "招收、招聘、录用少数民族公民", .priority, none⟩
theorem rule_e64bb3ae9cd4_12 (e : Evidence) :
    review check_e64bb3ae9cd4_12 e = .met ↔ fulfilled check_e64bb3ae9cd4_12 e :=
  met_iff check_e64bb3ae9cd4_12 e
example : tests check_e64bb3ae9cd4_12 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文节选
第四十五条（节选）　在民用机场电磁环境保护区域内修建电气化铁路、高速公路，架设高压输电线路、通信线缆，设置产生电磁辐射的设备、设施，或者从事其他可能影响民航通信安全的建设活动，有关主管部门在办理审批手续时，应当书面征求民用航空管理部门和机场管理机构的意见。
履行方式限定核对
-/
def check_aeaff8dfa986_45 : Rule :=
  ⟨"在民用机场电磁环境保护区域内修建电气化铁路、高速公路，架设高压输电线路、通信线缆，设置产生电磁辐射的设备、设施，或者从事其他可能影响民航通信安全的建设活动，有关主管部门在办理审批手续时，应当", "征求民用航空管理部门和机场管理机构的意见", .written, none⟩
theorem rule_aeaff8dfa986_45 (e : Evidence) :
    review check_aeaff8dfa986_45 e = .met ↔ fulfilled check_aeaff8dfa986_45 e :=
  met_iff check_aeaff8dfa986_45 e
example : tests check_aeaff8dfa986_45 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .met, .pending] := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第五十九条（节选）　本市建立健全民营经济组织投诉举报处理机制，依托政务服务平台、政务服务便民热线等渠道，对民营经济组织提出的投诉、举报予以及时处理，办理结果应当及时向民营经济组织反馈。
履行时间限定核对
-/
def check_b9136bcbbbc2_59 : Rule :=
  ⟨"本市建立健全民营经济组织投诉举报处理机制，依托政务服务平台、政务服务便民热线等渠道，对民营经济组织提出的投诉、举报予以及时处理，办理结果应当", "向民营经济组织反馈", .timely, none⟩
theorem rule_b9136bcbbbc2_59 (e : Evidence) :
    review check_b9136bcbbbc2_59 e = .met ↔ fulfilled check_b9136bcbbbc2_59 e :=
  met_iff check_b9136bcbbbc2_59 e
example : tests check_b9136bcbbbc2_59 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第三十九条（节选）　餐厨垃圾的处置情况应当如实记录。
履行方式限定核对
-/
def check_a2ce1adef102_39 : Rule :=
  ⟨"餐厨垃圾的处置情况应当", "记录", .truthful, none⟩
theorem rule_a2ce1adef102_39 (e : Evidence) :
    review check_a2ce1adef102_39 e = .met ↔ fulfilled check_a2ce1adef102_39 e :=
  met_iff check_a2ce1adef102_39 e
example : tests check_a2ce1adef102_39 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .met] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第二十一条（节选）　子女或者其他亲属经老年人同意借用老年人房屋的，到约定期限应当及时归还。
履行时间限定核对
-/
def check_829fc067c267_21 : Rule :=
  ⟨"子女或者其他亲属经老年人同意借用老年人房屋的，到约定期限应当", "归还", .timely, none⟩
theorem rule_829fc067c267_21 (e : Evidence) :
    review check_829fc067c267_21 e = .met ↔ fulfilled check_829fc067c267_21 e :=
  met_iff check_829fc067c267_21 e
example : tests check_829fc067c267_21 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第二十九条（节选）　市、区县（自治县）人民政府在实施公共租赁住房等住房保障制度或者进行危旧房屋改造时，对符合条件的老年人，应当优先安排。
履行方式限定核对
-/
def check_829fc067c267_29 : Rule :=
  ⟨"市、区县（自治县）人民政府在实施公共租赁住房等住房保障制度或者进行危旧房屋改造时，对符合条件的老年人，应当", "安排", .priority, none⟩
theorem rule_829fc067c267_29 (e : Evidence) :
    review check_829fc067c267_29 e = .met ↔ fulfilled check_829fc067c267_29 e :=
  met_iff check_829fc067c267_29 e
example : tests check_829fc067c267_29 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市遗体和人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a
原文节选
第十六条（节选）　办理遗体或者人体器官捐献登记后，捐献人有权变更登记内容或者撤销登记，登记机构应当及时予以办理。
履行时间限定核对
-/
def check_68808a260b78_16 : Rule :=
  ⟨"办理遗体或者人体器官捐献登记后，捐献人有权变更登记内容或者撤销登记，登记机构应当", "予以办理", .timely, none⟩
theorem rule_68808a260b78_16 (e : Evidence) :
    review check_68808a260b78_16 e = .met ↔ fulfilled check_68808a260b78_16 e :=
  met_iff check_68808a260b78_16 e
example : tests check_68808a260b78_16 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文节选
第二十五条（节选）　铁路运输企业发现所有权人、使用人或者管理人拒绝采取安全措施或者未做好日常管护和后续清理及回收工作的，应当及时向所在地区县（自治县）人民政府报告，
履行时间限定核对
-/
def check_a86ce9b2de09_25 : Rule :=
  ⟨"铁路运输企业发现所有权人、使用人或者管理人拒绝采取安全措施或者未做好日常管护和后续清理及回收工作的，应当", "向所在地区县（自治县）人民政府报告", .timely, none⟩
theorem rule_a86ce9b2de09_25 (e : Evidence) :
    review check_a86ce9b2de09_25 e = .met ↔ fulfilled check_a86ce9b2de09_25 e :=
  met_iff check_a86ce9b2de09_25 e
example : tests check_a86ce9b2de09_25 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
