import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《甘肃炳灵寺石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94970872ad4
原文节选
第二十条（节选）　炳灵寺石窟保护管理机构应当科学核定游客承载量并向社会公布。
并列公开核对
-/
def check_7e3216d586dd_20 : Rule := ⟨"炳灵寺石窟保护管理机构", "科学核定游客承载量", .audience "向社会", "公布"⟩
theorem rule_7e3216d586dd_20 (e : Evidence) :
    review check_7e3216d586dd_20 e = .met ↔ fulfilled check_7e3216d586dd_20 e :=
  met_iff check_7e3216d586dd_20 e
example : tests check_7e3216d586dd_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省中小学校安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177051466330610
原文节选
第三十条（节选）　学校组织学生参加研学旅行、春（秋）游、夏（冬）令营等集体外出活动前，应当自行开展安全风险评估、制定安全方案和应急预案，提前拟定活动计划报主管部门备案，并做好学生安全教育，
并列行为核对
-/
def check_a5c6ea98f137_30 : Rule := ⟨"学校组织学生参加研学旅行、春（秋）游、夏（冬）令营等集体外出活动前，", "自行开展安全风险评估、制定安全方案和应急预案，提前拟定活动计划报主管部门备案", .none, "做好学生安全教育"⟩
theorem rule_a5c6ea98f137_30 (e : Evidence) :
    review check_a5c6ea98f137_30 e = .met ↔ fulfilled check_a5c6ea98f137_30 e :=
  met_iff check_a5c6ea98f137_30 e
example : tests check_a5c6ea98f137_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917cd28519739a
原文节选
第九条（节选）　交通运输综合行政执法事项目录应当根据编制依据的变化及时进行动态调整，并向社会公布。
并列公开核对
-/
def check_62c94517d1d2_9 : Rule := ⟨"交通运输综合行政执法事项目录", "根据编制依据的变化及时进行动态调整", .audience "向社会", "公布"⟩
theorem rule_62c94517d1d2_9 (e : Evidence) :
    review check_62c94517d1d2_9 e = .met ↔ fulfilled check_62c94517d1d2_9 e :=
  met_iff check_62c94517d1d2_9 e
example : tests check_62c94517d1d2_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917cd28519739a
原文节选
第十一条（节选）　实施行政处罚及相关执法活动，应当主体适格、权限合法、事实清楚、证据充分、程序正当、适用法律正确，并做到执法文书格式统一、内容完整、表述准确、用语规范。
并列行为核对
-/
def check_62c94517d1d2_11 : Rule := ⟨"实施行政处罚及相关执法活动，", "主体适格、权限合法、事实清楚、证据充分、程序正当、适用法律正确", .none, "做到执法文书格式统一、内容完整、表述准确、用语规范"⟩
theorem rule_62c94517d1d2_11 (e : Evidence) :
    review check_62c94517d1d2_11 e = .met ↔ fulfilled check_62c94517d1d2_11 e :=
  met_iff check_62c94517d1d2_11 e
example : tests check_62c94517d1d2_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bed0d363e6c
原文节选
第九条（节选）　销售者应当建立、执行进货检查验收制度，验明产品的合格证明和其他标识，并采取措施保持销售产品的质量。
并列行为核对
-/
def check_23e5babcda3f_9 : Rule := ⟨"销售者", "建立、执行进货检查验收制度，验明产品的合格证明和其他标识", .none, "采取措施保持销售产品的质量"⟩
theorem rule_23e5babcda3f_9 (e : Evidence) :
    review check_23e5babcda3f_9 e = .met ↔ fulfilled check_23e5babcda3f_9 e :=
  met_iff check_23e5babcda3f_9 e
example : tests check_23e5babcda3f_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca0117af65f0e
原文节选
第四十二条（节选）　实行强制性体育服务标准的体育运动活动场所，应当达到国家规定的强制性服务标准，并配备具有相应执业资格的社会体育指导员。
并列行为核对
-/
def check_646e60b1800d_42 : Rule := ⟨"实行强制性体育服务标准的体育运动活动场所，", "达到国家规定的强制性服务标准", .none, "配备具有相应执业资格的社会体育指导员"⟩
theorem rule_646e60b1800d_42 (e : Evidence) :
    review check_646e60b1800d_42 e = .met ↔ fulfilled check_646e60b1800d_42 e :=
  met_iff check_646e60b1800d_42 e
example : tests check_646e60b1800d_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd976d83c2c
原文节选
第二十三条（节选）　公共图书馆应当按照国家公布的标准、规范对馆藏文献信息进行整理，建立馆藏文献信息目录，并依法向社会公开。
并列依据核对
-/
def check_096982c4a34c_23 : Rule := ⟨"公共图书馆", "按照国家公布的标准、规范对馆藏文献信息进行整理，建立馆藏文献信息目录", .legalBasis "依法", "向社会公开"⟩
theorem rule_096982c4a34c_23 (e : Evidence) :
    review check_096982c4a34c_23 e = .met ↔ fulfilled check_096982c4a34c_23 e :=
  met_iff check_096982c4a34c_23 e
example : tests check_096982c4a34c_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184643b963c13dc
原文节选
第十四条（节选）　农业机械生产者和销售者，应当对其生产、销售的产品质量负责，并按照国家有关规定承担零配件供应和培训等售后服务责任。
并列行为核对
-/
def check_34baffc9cf3a_14 : Rule := ⟨"农业机械生产者和销售者，", "对其生产、销售的产品质量负责", .none, "按照国家有关规定承担零配件供应和培训等售后服务责任"⟩
theorem rule_34baffc9cf3a_14 (e : Evidence) :
    review check_34baffc9cf3a_14 e = .met ↔ fulfilled check_34baffc9cf3a_14 e :=
  met_iff check_34baffc9cf3a_14 e
example : tests check_34baffc9cf3a_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省农村能源条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b23d69742b9f
原文节选
第二十四条（节选）　使用农村能源产品及其设施的单位，应当建立健全并严格遵守有关安全管理、使用制度。
并列行为核对
-/
def check_81a17cc5c82d_24 : Rule := ⟨"使用农村能源产品及其设施的单位，", "建立健全", .none, "严格遵守有关安全管理、使用制度"⟩
theorem rule_81a17cc5c82d_24 (e : Evidence) :
    review check_81a17cc5c82d_24 e = .met ↔ fulfilled check_81a17cc5c82d_24 e :=
  met_iff check_81a17cc5c82d_24 e
example : tests check_81a17cc5c82d_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf933d0b22bbf
原文节选
第十三条（节选）　家庭及成员在家庭生活中，应当培养形成科学健康、物尽其用、防止浪费的良好习惯，按照日常生活实际需要采购、储存和制作食品，并加强对未成年子女的反餐饮浪费家庭教育，
并列行为核对
-/
def check_6576b4bf35c6_13 : Rule := ⟨"家庭及成员在家庭生活中，", "培养形成科学健康、物尽其用、防止浪费的良好习惯，按照日常生活实际需要采购、储存和制作食品", .none, "加强对未成年子女的反餐饮浪费家庭教育"⟩
theorem rule_6576b4bf35c6_13 (e : Evidence) :
    review check_6576b4bf35c6_13 e = .met ↔ fulfilled check_6576b4bf35c6_13 e :=
  met_iff check_6576b4bf35c6_13 e
example : tests check_6576b4bf35c6_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省各级人民代表大会常务委员会监督审计查出问题整改工作办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f837d72fb
原文节选
第三条（节选）　审计工作报告应当全面、客观、真实地反映本级决算草案和预算执行、专项资金、重大政策落实、重点建设项目及国有企业、事业单位财务收支等审计中查出的问题,并对完善政策、加强管理、改进工作等提出建议，
并列行为核对
-/
def check_703e67c27460_3 : Rule := ⟨"审计工作报告", "全面、客观、真实地反映本级决算草案和预算执行、专项资金、重大政策落实、重点建设项目及国有企业、事业单位财务收支等审计中查出的问题,", .none, "对完善政策、加强管理、改进工作等提出建议"⟩
theorem rule_703e67c27460_3 (e : Evidence) :
    review check_703e67c27460_3 e = .met ↔ fulfilled check_703e67c27460_3 e :=
  met_iff check_703e67c27460_3 e
example : tests check_703e67c27460_3 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文节选
第四十四条（节选）　制定机关应当按照处理意见及时办理并反馈相关情况。
并列行为核对
-/
def check_d8449a05defa_44 : Rule := ⟨"制定机关", "按照处理意见及时办理", .none, "反馈相关情况"⟩
theorem rule_d8449a05defa_44 (e : Evidence) :
    review check_d8449a05defa_44 e = .met ↔ fulfilled check_d8449a05defa_44 e :=
  met_iff check_d8449a05defa_44 e
example : tests check_d8449a05defa_44 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3c9a7800eb0
原文节选
第十六条（节选）　房地产转让，应当依照法律、行政法规规定的程序办理，并按照国家要求办理房屋网签手续，
并列行为核对
-/
def check_bd49e22160c2_16 : Rule := ⟨"房地产转让，", "依照法律、行政法规规定的程序办理", .none, "按照国家要求办理房屋网签手续"⟩
theorem rule_bd49e22160c2_16 (e : Evidence) :
    review check_bd49e22160c2_16 e = .met ↔ fulfilled check_bd49e22160c2_16 e :=
  met_iff check_bd49e22160c2_16 e
example : tests check_bd49e22160c2_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3c9a7800eb0
原文节选
第二十二条（节选）　房地产抵押，应当依照法律、行政法规规定的程序办理，并按照国家要求办理房地产抵押登记。
并列行为核对
-/
def check_bd49e22160c2_22 : Rule := ⟨"房地产抵押，", "依照法律、行政法规规定的程序办理", .none, "按照国家要求办理房地产抵押登记"⟩
theorem rule_bd49e22160c2_22 (e : Evidence) :
    review check_bd49e22160c2_22 e = .met ↔ fulfilled check_bd49e22160c2_22 e :=
  met_iff check_bd49e22160c2_22 e
example : tests check_bd49e22160c2_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a0e571457f2f
原文节选
第十一条（节选）　地方各级人民代表大会的代表中，应当依法保证有适当数量的妇女代表，并逐步提高妇女代表的比例。
并列行为核对
-/
def check_572ccde5d809_11 : Rule := ⟨"地方各级人民代表大会的代表中，", "依法保证有适当数量的妇女代表", .none, "逐步提高妇女代表的比例"⟩
theorem rule_572ccde5d809_11 (e : Evidence) :
    review check_572ccde5d809_11 e = .met ↔ fulfilled check_572ccde5d809_11 e :=
  met_iff check_572ccde5d809_11 e
example : tests check_572ccde5d809_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第十九条（节选）　宗教院校招生，应当由完成义务教育的信教公民自愿报名，经宗教团体推荐，通过考试择优录取，并报省宗教事务部门备案。
并列行为核对
-/
def check_4bc68c1b298e_19 : Rule := ⟨"宗教院校招生，", "由完成义务教育的信教公民自愿报名，经宗教团体推荐，通过考试择优录取", .none, "报省宗教事务部门备案"⟩
theorem rule_4bc68c1b298e_19 (e : Evidence) :
    review check_4bc68c1b298e_19 e = .met ↔ fulfilled check_4bc68c1b298e_19 e :=
  met_iff check_4bc68c1b298e_19 e
example : tests check_4bc68c1b298e_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第二十九条（节选）　宗教活动场所、大型露天宗教造像的建设应当符合土地利用总体规划、城乡规划和工程建设、文物保护、消防安全等有关法律、法规，并依法办理相关建设手续。
并列依据核对
-/
def check_4bc68c1b298e_29 : Rule := ⟨"宗教活动场所、大型露天宗教造像的建设", "符合土地利用总体规划、城乡规划和工程建设、文物保护、消防安全等有关法律、法规", .legalBasis "依法", "办理相关建设手续"⟩
theorem rule_4bc68c1b298e_29 (e : Evidence) :
    review check_4bc68c1b298e_29 e = .met ↔ fulfilled check_4bc68c1b298e_29 e :=
  met_iff check_4bc68c1b298e_29 e
example : tests check_4bc68c1b298e_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第六十八条（节选）　为了公共利益需要，征收宗教团体、宗教院校、宗教活动场所房屋的，应当征求作为其业务主管单位的宗教事务部门的意见，并按照国家房屋征收的有关规定执行。
并列行为核对
-/
def check_4bc68c1b298e_68 : Rule := ⟨"为了公共利益需要，征收宗教团体、宗教院校、宗教活动场所房屋的，", "征求作为其业务主管单位的宗教事务部门的意见", .none, "按照国家房屋征收的有关规定执行"⟩
theorem rule_4bc68c1b298e_68 (e : Evidence) :
    review check_4bc68c1b298e_68 e = .met ↔ fulfilled check_4bc68c1b298e_68 e :=
  met_iff check_4bc68c1b298e_68 e
example : tests check_4bc68c1b298e_68 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第十一条（节选）　主任会议调整的听取和审议专项工作报告的年度计划，应当重新印发常务委员会组成人员和本级人民政府、监察委员会、人民法院、人民检察院，并向社会公布。
并列公开核对
-/
def check_e774851a4655_11 : Rule := ⟨"主任会议调整的听取和审议专项工作报告的年度计划，", "重新印发常务委员会组成人员和本级人民政府、监察委员会、人民法院、人民检察院", .audience "向社会", "公布"⟩
theorem rule_e774851a4655_11 (e : Evidence) :
    review check_e774851a4655_11 e = .met ↔ fulfilled check_e774851a4655_11 e :=
  met_iff check_e774851a4655_11 e
example : tests check_e774851a4655_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de106506c2ae6
原文节选
第三十三条（节选）　县（市、区）人民政府应当落实国家乡村振兴战略，依法保障乡村产业发展、乡村公共设施、公益事业建设用地需求，并按照国家规定预留相关建设用地指标。
并列行为核对
-/
def check_b31370d62281_33 : Rule := ⟨"县（市、区）人民政府", "落实国家乡村振兴战略，依法保障乡村产业发展、乡村公共设施、公益事业建设用地需求", .none, "按照国家规定预留相关建设用地指标"⟩
theorem rule_b31370d62281_33 (e : Evidence) :
    review check_b31370d62281_33 e = .met ↔ fulfilled check_b31370d62281_33 e :=
  met_iff check_b31370d62281_33 e
example : tests check_b31370d62281_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846444a6357a38
原文节选
第二十九条（节选）　工会应当监督用人单位依法为职工缴纳社会保险，并督促落实职工各项福利待遇。
并列行为核对
-/
def check_78619d819541_29 : Rule := ⟨"工会", "监督用人单位依法为职工缴纳社会保险", .none, "督促落实职工各项福利待遇"⟩
theorem rule_78619d819541_29 (e : Evidence) :
    review check_78619d819541_29 e = .met ↔ fulfilled check_78619d819541_29 e :=
  met_iff check_78619d819541_29 e
example : tests check_78619d819541_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d8d772be1
原文节选
第四条（节选）　县级以上人民政府及其负责侨务工作的机构，应当协调有关部门做好保护归侨、侨眷合法权益的工作，并组织开展本行政区域内归侨、侨眷权益保护的法律法规执行情况的监督、检查。
并列行为核对
-/
def check_0bada2df6129_4 : Rule := ⟨"县级以上人民政府及其负责侨务工作的机构，", "协调有关部门做好保护归侨、侨眷合法权益的工作", .none, "组织开展本行政区域内归侨、侨眷权益保护的法律法规执行情况的监督、检查"⟩
theorem rule_0bada2df6129_4 (e : Evidence) :
    review check_0bada2df6129_4 e = .met ↔ fulfilled check_0bada2df6129_4 e :=
  met_iff check_0bada2df6129_4 e
example : tests check_0bada2df6129_4 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280580f74723
原文节选
第十二条（节选）　对确诊患有医学上认为不宜生育的严重遗传性疾病的，医师应当说明情况，并提出终止妊娠的医学意见。
并列行为核对
-/
def check_27584b7c4922_12 : Rule := ⟨"对确诊患有医学上认为不宜生育的严重遗传性疾病的，医师", "说明情况", .none, "提出终止妊娠的医学意见"⟩
theorem rule_27584b7c4922_12 (e : Evidence) :
    review check_27584b7c4922_12 e = .met ↔ fulfilled check_27584b7c4922_12 e :=
  met_iff check_27584b7c4922_12 e
example : tests check_27584b7c4922_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文节选
第二十三条（节选）　依法划定的水功能区应当按照保护优先的原则加强统一监督管理，并向社会进行公告。
并列行为核对
-/
def check_0c3c655e3f95_23 : Rule := ⟨"依法划定的水功能区", "按照保护优先的原则加强统一监督管理", .none, "向社会进行公告"⟩
theorem rule_0c3c655e3f95_23 (e : Evidence) :
    review check_0c3c655e3f95_23 e = .met ↔ fulfilled check_0c3c655e3f95_23 e :=
  met_iff check_0c3c655e3f95_23 e
example : tests check_0c3c655e3f95_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f99c143a58
原文节选
第七条（节选）　依照集会游行示威法和本办法的规定需要申请的集会、游行、示威，其负责人必须持居民身份证，在举行日期的五日前到主管机关递交申请书，并填写《集会游行示威登记表》。
并列行为核对
-/
def check_2076942d25df_7 : Rule := ⟨"依照集会游行示威法和本办法的规定需要申请的集会、游行、示威，其负责人", "持居民身份证，在举行日期的五日前到主管机关递交申请书", .none, "填写《集会游行示威登记表》"⟩
theorem rule_2076942d25df_7 (e : Evidence) :
    review check_2076942d25df_7 e = .met ↔ fulfilled check_2076942d25df_7 e :=
  met_iff check_2076942d25df_7 e
example : tests check_2076942d25df_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c96209d290419
原文节选
第四十九条（节选）　政府投资开发的公益性岗位，应当优先安排符合岗位要求的就业困难人员，并按照国家规定给予相应的社会保险补贴及公益性岗位补贴。
并列行为核对
-/
def check_dfe0c77d9a1e_49 : Rule := ⟨"政府投资开发的公益性岗位，", "优先安排符合岗位要求的就业困难人员", .none, "按照国家规定给予相应的社会保险补贴及公益性岗位补贴"⟩
theorem rule_dfe0c77d9a1e_49 (e : Evidence) :
    review check_dfe0c77d9a1e_49 e = .met ↔ fulfilled check_dfe0c77d9a1e_49 e :=
  met_iff check_dfe0c77d9a1e_49 e
example : tests check_dfe0c77d9a1e_49 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8f1149ba0cd4
原文节选
第二十三条（节选）　建设工程勘察、设计单位应当在建设工程施工前，就建设工程勘察文件及审查合格的施工图设计文件向施工单位、监理单位作出详细说明，并参加建设工程主要阶段的技术交底、施工配合、验收和试运行，
并列行为核对
-/
def check_87475d177329_23 : Rule := ⟨"建设工程勘察、设计单位", "在建设工程施工前，就建设工程勘察文件及审查合格的施工图设计文件向施工单位、监理单位作出详细说明", .none, "参加建设工程主要阶段的技术交底、施工配合、验收和试运行"⟩
theorem rule_87475d177329_23 (e : Evidence) :
    review check_87475d177329_23 e = .met ↔ fulfilled check_87475d177329_23 e :=
  met_iff check_87475d177329_23 e
example : tests check_87475d177329_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省建设工程质量和建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150
原文节选
第九条（节选）　在项目开工前应当取得施工现场及毗邻区域地面现状和各类地下管线资料及其他相关资料，并向勘察、设计、施工、监理等单位进行交底；
并列行为核对
-/
def check_40eb5e28222a_9 : Rule := ⟨"在项目开工前", "取得施工现场及毗邻区域地面现状和各类地下管线资料及其他相关资料", .none, "向勘察、设计、施工、监理等单位进行交底"⟩
theorem rule_40eb5e28222a_9 (e : Evidence) :
    review check_40eb5e28222a_9 e = .met ↔ fulfilled check_40eb5e28222a_9 e :=
  met_iff check_40eb5e28222a_9 e
example : tests check_40eb5e28222a_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省建设工程质量和建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150
原文节选
第十七条（节选）　设计单位应当参加设计文件中标注的重点部位和环节的分部分项工程、地基基础分部和主体结构分部工程及单位工程竣工验收，并签署意见；
并列行为核对
-/
def check_40eb5e28222a_17 : Rule := ⟨"设计单位", "参加设计文件中标注的重点部位和环节的分部分项工程、地基基础分部和主体结构分部工程及单位工程竣工验收", .none, "签署意见"⟩
theorem rule_40eb5e28222a_17 (e : Evidence) :
    review check_40eb5e28222a_17 e = .met ↔ fulfilled check_40eb5e28222a_17 e :=
  met_iff check_40eb5e28222a_17 e
example : tests check_40eb5e28222a_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省建设工程质量和建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150
原文节选
第二十七条（节选）　生产、销售及租赁单位所提供的建筑材料、建筑构配件、设备和安全生产防护用品（具）应当具有生产（制造）许可证、产品合格证，并符合有关标准的质量要求，
并列行为核对
-/
def check_40eb5e28222a_27 : Rule := ⟨"生产、销售及租赁单位所提供的建筑材料、建筑构配件、设备和安全生产防护用品（具）", "具有生产（制造）许可证、产品合格证", .none, "符合有关标准的质量要求"⟩
theorem rule_40eb5e28222a_27 (e : Evidence) :
    review check_40eb5e28222a_27 e = .met ↔ fulfilled check_40eb5e28222a_27 e :=
  met_iff check_40eb5e28222a_27 e
example : tests check_40eb5e28222a_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bf4568a3a52
原文节选
第十八条（节选）　建设工程造价中的安全文明施工费、规费、税金应当在总价中单独列项，并按照规定标准计取，
并列行为核对
-/
def check_e2086a87a87f_18 : Rule := ⟨"建设工程造价中的安全文明施工费、规费、税金", "在总价中单独列项", .none, "按照规定标准计取"⟩
theorem rule_e2086a87a87f_18 (e : Evidence) :
    review check_e2086a87a87f_18 e = .met ↔ fulfilled check_e2086a87a87f_18 e :=
  met_iff check_e2086a87a87f_18 e
example : tests check_e2086a87a87f_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddfd889882657
原文节选
第十条（节选）　在技术交易活动中，卖方应当是所提供技术的合法拥有者，并保证其所提供技术的真实性和完整性；
并列行为核对
-/
def check_ee87960ac23f_10 : Rule := ⟨"在技术交易活动中，卖方", "是所提供技术的合法拥有者", .none, "保证其所提供技术的真实性和完整性"⟩
theorem rule_ee87960ac23f_10 (e : Evidence) :
    review check_ee87960ac23f_10 e = .met ↔ fulfilled check_ee87960ac23f_10 e :=
  met_iff check_ee87960ac23f_10 e
example : tests check_ee87960ac23f_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a161d8fc012d94
原文节选
第十条（节选）　在旧城区改建、土地成片开发中，县级以上人民政府应当结合文物普查、专项调查等工作，事先组织进行相关区域内不可移动文物调查，及时开展核定、登记、公布工作，并依法采取保护措施。
并列依据核对
-/
def check_a7cee6142817_10 : Rule := ⟨"在旧城区改建、土地成片开发中，县级以上人民政府", "结合文物普查、专项调查等工作，事先组织进行相关区域内不可移动文物调查，及时开展核定、登记、公布工作", .legalBasis "依法", "采取保护措施"⟩
theorem rule_a7cee6142817_10 (e : Evidence) :
    review check_a7cee6142817_10 e = .met ↔ fulfilled check_a7cee6142817_10 e :=
  met_iff check_a7cee6142817_10 e
example : tests check_a7cee6142817_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a161d8fc012d94
原文节选
第二十九条（节选）　有文物保护单位的参观游览场所，应当从门票等收入中提取一定的比例用于文物保护，并在财政部门的监管下，
并列行为核对
-/
def check_a7cee6142817_29 : Rule := ⟨"有文物保护单位的参观游览场所，", "从门票等收入中提取一定的比例用于文物保护", .none, "在财政部门的监管下"⟩
theorem rule_a7cee6142817_29 (e : Evidence) :
    review check_a7cee6142817_29 e = .met ↔ fulfilled check_a7cee6142817_29 e :=
  met_iff check_a7cee6142817_29 e
example : tests check_a7cee6142817_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199084f8d83270a
原文节选
第二十八条（节选）　开展气候可行性论证，应当使用符合国家气象技术标准的气象资料，按照国家有关标准和技术规范编制气候可行性论证报告并按照国家有关规定评审后使用。
并列行为核对
-/
def check_b51748c5ba90_28 : Rule := ⟨"开展气候可行性论证，", "使用符合国家气象技术标准的气象资料，按照国家有关标准和技术规范编制气候可行性论证报告", .none, "按照国家有关规定评审后使用"⟩
theorem rule_b51748c5ba90_28 (e : Evidence) :
    review check_b51748c5ba90_28 e = .met ↔ fulfilled check_b51748c5ba90_28 e :=
  met_iff check_b51748c5ba90_28 e
example : tests check_b51748c5ba90_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省气象条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b24937572ca5
原文节选
第二十一条（节选）　县级以上气象主管机构所属的气象台站应当严密监测干旱、冰雹、暴雨（雪）、大风、沙尘暴、寒潮、霜冻、低温、高温、雷电、干热风等重大灾害性天气，并将监测信息及时报告当地人民政府。
并列行为核对
-/
def check_5b1655f14cd9_21 : Rule := ⟨"县级以上气象主管机构所属的气象台站", "严密监测干旱、冰雹、暴雨（雪）、大风、沙尘暴、寒潮、霜冻、低温、高温、雷电、干热风等重大灾害性天气", .none, "将监测信息及时报告当地人民政府"⟩
theorem rule_5b1655f14cd9_21 (e : Evidence) :
    review check_5b1655f14cd9_21 e = .met ↔ fulfilled check_5b1655f14cd9_21 e :=
  met_iff check_5b1655f14cd9_21 e
example : tests check_5b1655f14cd9_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省气象条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b24937572ca5
原文节选
第三十条（节选）　广播、电视、报纸、电信等媒体向社会传播气象预报和气象灾害预警信息，必须使用气象主管机构所属的气象台站提供的适时气象信息，并标明发布时间和气象台站的名称。
并列行为核对
-/
def check_5b1655f14cd9_30 : Rule := ⟨"广播、电视、报纸、电信等媒体向社会传播气象预报和气象灾害预警信息，", "使用气象主管机构所属的气象台站提供的适时气象信息", .none, "标明发布时间和气象台站的名称"⟩
theorem rule_5b1655f14cd9_30 (e : Evidence) :
    review check_5b1655f14cd9_30 e = .met ↔ fulfilled check_5b1655f14cd9_30 e :=
  met_iff check_5b1655f14cd9_30 e
example : tests check_5b1655f14cd9_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2330eab5348
原文节选
第十七条（节选）　县级以上气象主管机构及其所属的气象台站应当做好灾害性天气预报、预警和旱涝趋势气候预测，及时向当地人民政府报告，并通报相关防灾减灾机构和其他有关部门。
并列行为核对
-/
def check_fbe069d32dbf_17 : Rule := ⟨"县级以上气象主管机构及其所属的气象台站", "做好灾害性天气预报、预警和旱涝趋势气候预测，及时向当地人民政府报告", .none, "通报相关防灾减灾机构和其他有关部门"⟩
theorem rule_fbe069d32dbf_17 (e : Evidence) :
    review check_fbe069d32dbf_17 e = .met ↔ fulfilled check_fbe069d32dbf_17 e :=
  met_iff check_fbe069d32dbf_17 e
example : tests check_fbe069d32dbf_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042089cae4f6d
原文节选
第二十一条（节选）　对采伐区和集材道应当采取防止水土流失的措施，并在采伐后及时更新造林。
并列行为核对
-/
def check_bf5fd5d5fa35_21 : Rule := ⟨"对采伐区和集材道", "采取防止水土流失的措施", .none, "在采伐后及时更新造林"⟩
theorem rule_bf5fd5d5fa35_21 (e : Evidence) :
    review check_bf5fd5d5fa35_21 e = .met ↔ fulfilled check_bf5fd5d5fa35_21 e :=
  met_iff check_bf5fd5d5fa35_21 e
example : tests check_bf5fd5d5fa35_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042089cae4f6d
原文节选
第二十七条（节选）　生产建设活动中不能综合利用，确需排弃的砂、石、土、矸石、尾矿、废渣等，应当堆放在水土保持方案确定的专门存放地，并采取措施保证不产生新的危害。
并列行为核对
-/
def check_bf5fd5d5fa35_27 : Rule := ⟨"生产建设活动中不能综合利用，确需排弃的砂、石、土、矸石、尾矿、废渣等，", "堆放在水土保持方案确定的专门存放地", .none, "采取措施保证不产生新的危害"⟩
theorem rule_bf5fd5d5fa35_27 (e : Evidence) :
    review check_bf5fd5d5fa35_27 e = .met ↔ fulfilled check_bf5fd5d5fa35_27 e :=
  met_iff check_bf5fd5d5fa35_27 e
example : tests check_bf5fd5d5fa35_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf939b7a62abb
原文节选
第三十一条（节选）　船舶、浮动设施应当按照国家相关要求和标准配备消防、救生等安全设备及通讯、卫生、环保设备，并保证设备正常使用。
并列行为核对
-/
def check_644bd831af48_31 : Rule := ⟨"船舶、浮动设施", "按照国家相关要求和标准配备消防、救生等安全设备及通讯、卫生、环保设备", .none, "保证设备正常使用"⟩
theorem rule_644bd831af48_31 (e : Evidence) :
    review check_644bd831af48_31 e = .met ↔ fulfilled check_644bd831af48_31 e :=
  met_iff check_644bd831af48_31 e
example : tests check_644bd831af48_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04204be1009a6
原文节选
第三十条（节选）　河道采砂应当按照批准的规划进行，并保证防洪、通航、渔业生产安全。
并列行为核对
-/
def check_e2029201b2bb_30 : Rule := ⟨"河道采砂", "按照批准的规划进行", .none, "保证防洪、通航、渔业生产安全"⟩
theorem rule_e2029201b2bb_30 (e : Evidence) :
    review check_e2029201b2bb_30 e = .met ↔ fulfilled check_e2029201b2bb_30 e :=
  met_iff check_e2029201b2bb_30 e
example : tests check_e2029201b2bb_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第十九条（节选）　从事惊险的娱乐行业和高危险体育项目的经营者，应当具备保障消费者人身安全的技术条件、服务设备和必要的救护设施，并制定相应的安全保障制度和应急预案。
并列行为核对
-/
def check_f0d85173c229_19 : Rule := ⟨"从事惊险的娱乐行业和高危险体育项目的经营者，", "具备保障消费者人身安全的技术条件、服务设备和必要的救护设施", .none, "制定相应的安全保障制度和应急预案"⟩
theorem rule_f0d85173c229_19 (e : Evidence) :
    review check_f0d85173c229_19 e = .met ↔ fulfilled check_f0d85173c229_19 e :=
  met_iff check_f0d85173c229_19 e
example : tests check_f0d85173c229_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7e384119b7
原文节选
第四条（节选）　集中式供水单位、二次供水单位、管道分质供水单位（以下统称供水单位）和涉及饮用水卫生安全的产品（以下简称涉水产品）以及现制现售饮用水的生产经营者应当依照法律、法规、国家卫生标准和卫生规范从事相关活动，并接受社会监督。
并列行为核对
-/
def check_793aa82f8cb6_4 : Rule := ⟨"集中式供水单位、二次供水单位、管道分质供水单位（以下统称供水单位）和涉及饮用水卫生安全的产品（以下简称涉水产品）以及现制现售饮用水的生产经营者", "依照法律、法规、国家卫生标准和卫生规范从事相关活动", .none, "接受社会监督"⟩
theorem rule_793aa82f8cb6_4 (e : Evidence) :
    review check_793aa82f8cb6_4 e = .met ↔ fulfilled check_793aa82f8cb6_4 e :=
  met_iff check_793aa82f8cb6_4 e
example : tests check_793aa82f8cb6_4 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7e384119b7
原文节选
第二十五条（节选）　供水单位、现制现售饮用水生产经营者购买涉水产品，应当索取、查验并保存产品检验合格证明和涉水产品卫生许可批准文件等相关资料。
并列行为核对
-/
def check_793aa82f8cb6_25 : Rule := ⟨"供水单位、现制现售饮用水生产经营者购买涉水产品，", "索取、查验", .none, "保存产品检验合格证明和涉水产品卫生许可批准文件等相关资料"⟩
theorem rule_793aa82f8cb6_25 (e : Evidence) :
    review check_793aa82f8cb6_25 e = .met ↔ fulfilled check_793aa82f8cb6_25 e :=
  met_iff check_793aa82f8cb6_25 e
example : tests check_793aa82f8cb6_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省电网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a19cb7dd1465
原文节选
第三十条（节选）　县级以上人民政府工信部门应当对本行政区域内的电网设施保护区进行公告，并按照电力设施保护的规定，
并列行为核对
-/
def check_24a561237054_30 : Rule := ⟨"县级以上人民政府工信部门", "对本行政区域内的电网设施保护区进行公告", .none, "按照电力设施保护的规定"⟩
theorem rule_24a561237054_30 (e : Evidence) :
    review check_24a561237054_30 e = .met ↔ fulfilled check_24a561237054_30 e :=
  met_iff check_24a561237054_30 e
example : tests check_24a561237054_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省石羊河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04205bde309c1
原文节选
第十八条（节选）　流域内新建、改建、扩建的建设项目需要取水的，建设单位应当编制水资源论证报告书和水权转让可行性论证报告书，并在区域用水总量控制指标内，
并列行为核对
-/
def check_ae6cbba6408a_18 : Rule := ⟨"流域内新建、改建、扩建的建设项目需要取水的，建设单位", "编制水资源论证报告书和水权转让可行性论证报告书", .none, "在区域用水总量控制指标内"⟩
theorem rule_ae6cbba6408a_18 (e : Evidence) :
    review check_ae6cbba6408a_18 e = .met ↔ fulfilled check_ae6cbba6408a_18 e :=
  met_iff check_ae6cbba6408a_18 e
example : tests check_ae6cbba6408a_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第六十六条（节选）　县级以上人民政府社会救助管理部门，应当加强对社会救助经办机构和工作人员的业务指导、政策培训、监督检查，并统一工作内容，
并列行为核对
-/
def check_341d47226214_66 : Rule := ⟨"县级以上人民政府社会救助管理部门，", "加强对社会救助经办机构和工作人员的业务指导、政策培训、监督检查", .none, "统一工作内容"⟩
theorem rule_341d47226214_66 (e : Evidence) :
    review check_341d47226214_66 e = .met ↔ fulfilled check_341d47226214_66 e :=
  met_iff check_341d47226214_66 e
example : tests check_341d47226214_66 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省统计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b62fa6b952171
原文节选
第十五条（节选）　各级人民政府、县级以上人民政府统计机构和有关部门的统计调查活动，应当按照统计调查制度组织实施，并执行国家统计标准。
并列行为核对
-/
def check_2072d20e77dd_15 : Rule := ⟨"各级人民政府、县级以上人民政府统计机构和有关部门的统计调查活动，", "按照统计调查制度组织实施", .none, "执行国家统计标准"⟩
theorem rule_2072d20e77dd_15 (e : Evidence) :
    review check_2072d20e77dd_15 e = .met ↔ fulfilled check_2072d20e77dd_15 e :=
  met_iff check_2072d20e77dd_15 e
example : tests check_2072d20e77dd_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0420b8e6b4f91
原文节选
第二十七条（节选）　对轻度退化的草原应当实行季节性休牧，并按照草原退化程度采取综合改良措施，
并列行为核对
-/
def check_5b8b8f54d7cc_27 : Rule := ⟨"对轻度退化的草原", "实行季节性休牧", .none, "按照草原退化程度采取综合改良措施"⟩
theorem rule_5b8b8f54d7cc_27 (e : Evidence) :
    review check_5b8b8f54d7cc_27 e = .met ↔ fulfilled check_5b8b8f54d7cc_27 e :=
  met_iff check_5b8b8f54d7cc_27 e
example : tests check_5b8b8f54d7cc_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181809e38220180a68655fe1570
原文节选
第十五条（节选）　从事道路运输的车辆应当符合国家机动车安全技术标准、国家和本省规定的污染物排放标准和燃料消耗量限值，并按照国家及行业有关规定由道路运输经营者进行车辆维护。
并列行为核对
-/
def check_1e792596ecdc_15 : Rule := ⟨"从事道路运输的车辆", "符合国家机动车安全技术标准、国家和本省规定的污染物排放标准和燃料消耗量限值", .none, "按照国家及行业有关规定由道路运输经营者进行车辆维护"⟩
theorem rule_1e792596ecdc_15 (e : Evidence) :
    review check_1e792596ecdc_15 e = .met ↔ fulfilled check_1e792596ecdc_15 e :=
  met_iff check_1e792596ecdc_15 e
example : tests check_1e792596ecdc_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文节选
第二十一条（节选）　邮政企业、快递企业应当全面落实国家碳达峰碳中和有关规定，建立实行碳管理制度，按照国家和本省邮政管理部门的规定报告碳管理工作信息和数据，并确保真实、完整、准确。
并列行为核对
-/
def check_8bdce6e75612_21 : Rule := ⟨"邮政企业、快递企业", "全面落实国家碳达峰碳中和有关规定，建立实行碳管理制度，按照国家和本省邮政管理部门的规定报告碳管理工作信息和数据", .none, "确保真实、完整、准确"⟩
theorem rule_8bdce6e75612_21 (e : Evidence) :
    review check_8bdce6e75612_21 e = .met ↔ fulfilled check_8bdce6e75612_21 e :=
  met_iff check_8bdce6e75612_21 e
example : tests check_8bdce6e75612_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5
原文节选
第二十五条（节选）　收到书面报告的地震工作主管部门应当进行登记并出具接收凭证。
并列行为核对
-/
def check_6f8d478bc6cb_25 : Rule := ⟨"收到书面报告的地震工作主管部门", "进行登记", .none, "出具接收凭证"⟩
theorem rule_6f8d478bc6cb_25 (e : Evidence) :
    review check_6f8d478bc6cb_25 e = .met ↔ fulfilled check_6f8d478bc6cb_25 e :=
  met_iff check_6f8d478bc6cb_25 e
example : tests check_6f8d478bc6cb_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a93048016615
原文节选
第二十六条（节选）　经认定的代表性传承人名单应当向社会公布，并报上一级人民政府文化和旅游主管部门备案。
并列行为核对
-/
def check_3ff8b573fae6_26 : Rule := ⟨"经认定的代表性传承人名单", "向社会公布", .none, "报上一级人民政府文化和旅游主管部门备案"⟩
theorem rule_3ff8b573fae6_26 (e : Evidence) :
    review check_3ff8b573fae6_26 e = .met ↔ fulfilled check_3ff8b573fae6_26 e :=
  met_iff check_3ff8b573fae6_26 e
example : tests check_3ff8b573fae6_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第四十七条（节选）　县级以上人民政府对本级人大代表、人大常委会组成人员以及人大有关专门委员会就预算执行、预算管理、决算提出的建议、批评和意见，应当认真办理，并在规定期限内答复办理结果。
并列行为核对
-/
def check_82d8b8c1f167_47 : Rule := ⟨"县级以上人民政府对本级人大代表、人大常委会组成人员以及人大有关专门委员会就预算执行、预算管理、决算提出的建议、批评和意见，", "认真办理", .none, "在规定期限内答复办理结果"⟩
theorem rule_82d8b8c1f167_47 (e : Evidence) :
    review check_82d8b8c1f167_47 e = .met ↔ fulfilled check_82d8b8c1f167_47 e :=
  met_iff check_82d8b8c1f167_47 e
example : tests check_82d8b8c1f167_47 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
